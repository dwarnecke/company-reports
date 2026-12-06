$ErrorActionPreference = 'Stop'

[decimal]$known = [decimal]1
1..2 | ForEach-Object { $known = $known * ([decimal]1 + [decimal]0.10) }
if ($known -ne [decimal]1.21) { throw 'Known-value decimal test failed.' }

# Load only the disclosed driver register. The audit below rebuilds the schedules
# independently and does not use model_calc.ps1's calculated $results.
$null = . .\model_calc.ps1

function Get-AuditSum($items) {
    [decimal]$answer = 0
    foreach ($item in $items) { $answer = $answer + [decimal]$item }
    return $answer
}

function Get-AuditCagr([decimal]$begin, [decimal]$end, [int]$years) {
    if (($begin -le 0) -or ($end -le 0)) { return [decimal]-1 }
    [decimal]$target = $end / $begin
    [decimal]$low = 0
    [decimal]$high = 3
    for ($iteration=0; $iteration -lt 120; $iteration++) {
        [decimal]$mid = ($low + $high) / 2
        [decimal]$power = 1
        for ($j=0; $j -lt $years; $j++) { $power = $power * $mid }
        if ($power -lt $target) { $low = $mid } else { $high = $mid }
    }
    return (($low + $high) / 2) - 1
}

function Invoke-IndependentScenario([string]$id, [decimal]$auditRate, [decimal]$auditExcess, [bool]$enforceSegmentMoat) {
    $s = $scenarios[$id]
    $fy27 = [decimal[]]@(0,0,0,0,0)
    for ($i=0; $i -lt 5; $i++) { $fy27[$i] = $guideSegments[$i] * $s.Fy27Mult[$i] }
    [decimal]$fy27Total = Get-AuditSum $fy27
    [decimal]$p1 = $fy27Total + ([decimal]90/[decimal]92) * ($s.Q1 * (1 + $s.Q1Growth) - $s.Q1)

    $raw = [decimal[]]@(0,0,0,0,0)
    for ($i=0; $i -lt 5; $i++) { $raw[$i] = $fy27[$i] * (1 + ([decimal]90/[decimal]365) * $s.Growth[$i][0]) }
    [decimal]$scale = $p1 / (Get-AuditSum $raw)
    $seg = @()
    for ($t=0; $t -lt 10; $t++) { $seg += ,([decimal[]]@(0,0,0,0,0)) }
    for ($i=0; $i -lt 5; $i++) { $seg[0][$i] = $raw[$i] * $scale }
    for ($t=1; $t -lt 10; $t++) {
        for ($i=0; $i -lt 5; $i++) { $seg[$t][$i] = $seg[$t-1][$i] * (1 + $s.Growth[$i][$t-1]) }
    }

    $rev=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $ni=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $ocf=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $nopat=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $netReinv=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    [decimal]$factor=1
    [decimal]$pv=0
    [decimal]$runningIC=21764
    [decimal]$runningNwc=-2450
    [decimal]$runningDep=5665
    [decimal]$runningLoan=1647
    [decimal]$runningOther=421
    [decimal]$runningOwner=14794
    [decimal]$maxBalanceError=0

    for ($t=0; $t -lt 10; $t++) {
        $rev[$t] = Get-AuditSum $seg[$t]
        [decimal]$op = $rev[$t] * $s.Op[$t]
        [decimal]$interest = 0
        if ($id -eq 'FD') {
            if ($t -eq 0) { $interest=350 } elseif ($t -eq 1) { $interest=500 } elseif ($t -eq 2) { $interest=800 }
        } else {
            if ($t -eq 0) { $interest=330 } else { $interest=350 }
        }
        [decimal]$preTax = $op - $interest
        [decimal]$tax = 0
        if ($preTax -gt 0) { $tax = $preTax * $s.Tax[$t] }
        $ni[$t] = $preTax - $tax
        [decimal]$da = $rev[$t] * $s.Da[$t]
        [decimal]$capex = $rev[$t] * $s.Capex[$t]
        [decimal]$wc = $rev[$t] * $s.Wc[$t]
        [decimal]$loan = $rev[$t] * $s.Loan[$t]
        [decimal]$other = $rev[$t] * $s.Other[$t]
        $ocf[$t] = $ni[$t] + $da - $capex - $wc - $loan - $other
        $nopat[$t] = $op * (1 - $s.Tax[$t])
        $netReinv[$t] = $capex - $da + $wc + $loan + $other

        $runningIC = $runningIC + $netReinv[$t]
        $runningNwc = $runningNwc + $wc
        $runningDep = $runningDep + $capex - $da
        $runningLoan = $runningLoan + $loan
        $runningOther = $runningOther + $other
        [decimal]$distribution=0
        [decimal]$funding=0
        if ($ocf[$t] -ge 0) { $distribution=$ocf[$t] } else { $funding=-$ocf[$t] }
        $runningOwner = $runningOwner + $ni[$t] - $distribution + $funding
        [decimal]$check = [decimal]2500 + $runningNwc + $runningDep + $runningLoan + [decimal]13981 + $runningOther - [decimal]6970 - $runningOwner
        if ($check -lt 0) { $check = -$check }
        if ($check -gt $maxBalanceError) { $maxBalanceError=$check }

        $factor = $factor * (1 + $auditRate)
        if (($id -ne 'FD') -or ($t -lt 3)) { $pv = $pv + $ocf[$t] / $factor }
    }

    [decimal]$terminalExtra=0
    [decimal]$terminalOcf=0
    [decimal]$terminalReinv=0
    [decimal]$terminalRonic=0
    [decimal]$unfloored=0
    [decimal]$reported=0
    if ($id -eq 'FD') {
        $unfloored = $pv / [decimal]268.236
        if ($unfloored -gt 0) { $reported=$unfloored }
    } else {
        [decimal]$rev11 = $rev[9] * (1 + $s.G)
        [decimal]$op11 = $rev11 * $s.Op[9]
        [decimal]$pretax11 = $op11 - [decimal]350
        [decimal]$tax11=0
        if ($pretax11 -gt 0) { $tax11=$pretax11*$s.Tax[9] }
        [decimal]$ni11=$pretax11-$tax11
        [decimal]$da11=$rev11*$s.Da[9]
        [decimal]$capex11=$rev11*$s.Capex[9]
        [decimal]$wc11=$rev11*$s.Wc[9]
        [decimal]$loan11=$rev11*$s.Loan[9]
        [decimal]$other11=$rev11*$s.Other[9]
        $terminalReinv=$capex11-$da11+$wc11+$loan11+$other11
        $terminalOcf=$ni11+$da11-$capex11-$wc11-$loan11-$other11

        if ($enforceSegmentMoat -and (($id -eq 'PF') -or ($id -eq 'CC'))) {
            [decimal]$nonMoatRevenue10=$rev[9]-$seg[9][0]
            [decimal]$nonMoatNopat10=$nonMoatRevenue10*$s.Op[9]*(1-$s.Tax[9])
            [decimal]$requiredNonMoat=$s.G/$auditRate*$nonMoatNopat10
            [decimal]$genericTerminal=$capex11-$da11+$wc11+$loan11
            [decimal]$assignedNonMoat=$genericTerminal*($nonMoatRevenue10/$rev[9])+$other11
            $terminalExtra=$requiredNonMoat-$assignedNonMoat
            if ($terminalExtra -lt 0) { $terminalExtra=0 }
            $terminalReinv=$terminalReinv+$terminalExtra
            $terminalOcf=$terminalOcf-$terminalExtra
        }
        [decimal]$terminalNopat=$op11*(1-$s.Tax[9])
        if ($terminalReinv -ne 0) { $terminalRonic=($terminalNopat-$nopat[9])/$terminalReinv }
        [decimal]$tv=$terminalOcf/($auditRate-$s.G)
        $unfloored=($pv+$tv/$factor+$auditExcess)/[decimal]268.236
        if ($unfloored -gt 0) { $reported=$unfloored }
    }

    [decimal]$b5=Get-AuditCagr 11597 $seg[4][0] 5
    [decimal]$b10=Get-AuditCagr $seg[4][0] $seg[9][0] 5
    [decimal]$cBase=5296+2641+647
    [decimal]$c5=Get-AuditCagr $cBase ($seg[4][2]+$seg[4][3]+$seg[4][4]) 5
    [decimal]$c10=Get-AuditCagr ($seg[4][2]+$seg[4][3]+$seg[4][4]) ($seg[9][2]+$seg[9][3]+$seg[9][4]) 5
    $p=$partition[$id]
    [bool]$bTest=($b5 -ge .08)-and($b10 -ge .04)-and($p.Customers[4]-gt 8.9)-and($p.Customers[9]-ge$p.Customers[4])-and($p.Retention[2]-ge80)-and($p.Retention[4]-ge80)-and($p.Retention[9]-ge75)
    [int]$adoption=0
    if($p.Pay[4]-gt100 -and $p.Pay[9]-gt100){$adoption++};if($p.Payroll[4]-gt100 -and $p.Payroll[9]-gt100){$adoption++};if($p.Mid[4]-gt100 -and $p.Mid[9]-gt100){$adoption++}
    $bTest=$bTest-and($adoption-ge2)
    [bool]$cTest=($c5-ge.06)-and($c10-ge.03)-and($p.Units[4]-ge39)-and($p.Share[9]-ge$p.Share[4])-and($p.NewShare[4]-gt50)-and($p.CKNet[4]-gt0)
    if($p.Distress[2]-eq1){$assignment='FD'}elseif($bTest-and$cTest){$assignment='PF'}elseif($bTest){$assignment='CC'}elseif($cTest){$assignment='CO'}else{$assignment='CE'}

    return @{
        Value=$reported; Unfloored=$unfloored; P1=$p1; Revenue=$rev; OCF=$ocf; NI=$ni
        MaxBalanceError=$maxBalanceError; TerminalExtra=$terminalExtra; TerminalRonic=$terminalRonic
        Assignment=$assignment; B=$bTest; C=$cTest
    }
}

[decimal]$baselineRevenue=21448
[decimal]$baselineNetIncome=4566
[decimal]$baselineDA=187+659
[decimal]$baselineCapex=175+46
[decimal]$baselineWC=4
[decimal]$baselineLoan=6755-2210-4253
[decimal]$baselineOwner=$baselineNetIncome+$baselineDA-$baselineCapex-$baselineWC-$baselineLoan
"BASELINE|Revenue=$baselineRevenue|NI=$baselineNetIncome|DA=$baselineDA|Capex=$baselineCapex|WC=$baselineWC|Loan=$baselineLoan|Owner=$baselineOwner"

[decimal]$oldRate=[decimal]0.0498+[decimal]0.0420
[decimal]$correctRate=[decimal]0.0498+[decimal]0.0414
[decimal]$knownDividend=[decimal]1.38*[decimal]267.236
[decimal]$knownPostBalanceUses=$knownDividend+[decimal]31
[decimal]$correctExcess=[decimal]4198-$knownPostBalanceUses
"RATE|Old=$oldRate|Correct=$correctRate|KnownUses=$knownPostBalanceUses|CorrectExcess=$correctExcess"

[decimal]$probabilityTotal=0
[decimal]$weightedOld=0
[decimal]$weightedRecomputed=0
[decimal]$weightedRate=0
[decimal]$weightedMoat=0
[decimal]$weightedFinal=0
foreach($id in @('PF','CC','CO','CE','FD')){
    $old=Invoke-IndependentScenario $id $oldRate 4198 $false
    $rateOnly=Invoke-IndependentScenario $id $correctRate 4198 $false
    $moatOnly=Invoke-IndependentScenario $id $correctRate 4198 $true
    $final=Invoke-IndependentScenario $id $correctRate $correctExcess $true
    [decimal]$probability=$scenarios[$id].Probability
    $probabilityTotal=$probabilityTotal+$probability
    $weightedOld=$weightedOld+$probability*$results[$id].PerShare
    $weightedRecomputed=$weightedRecomputed+$probability*$old.Value
    $weightedRate=$weightedRate+$probability*$rateOnly.Value
    $weightedMoat=$weightedMoat+$probability*$moatOnly.Value
    $weightedFinal=$weightedFinal+$probability*$final.Value
    "AUDIT|$id|Modeled=$($results[$id].PerShare)|Recomputed=$($old.Value)|RateOnly=$($rateOnly.Value)|MoatOnly=$($moatOnly.Value)|Final=$($final.Value)|TerminalExtra=$($final.TerminalExtra)|RONIC=$($final.TerminalRonic)|Balance=$($final.MaxBalanceError)|Assign=$($final.Assignment)"
}
"TOTAL|Probability=$probabilityTotal|Modeled=$weightedOld|Recomputed=$weightedRecomputed|RateOnly=$weightedRate|MoatOnly=$weightedMoat|Final=$weightedFinal"
