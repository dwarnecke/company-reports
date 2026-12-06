# Micron Technology (MU) refute-stage independent recomputation
# Units: USD millions except per-share values, rates, and shares (millions).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

# Load only the prior stage's disclosed driver register and constants; all schedules
# below are rebuilt independently and no prior result or schedule row is used.
$null = . "$PSScriptRoot\03-model-dcf.ps1"

function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function DF([decimal]$rate,[int]$period) {
    $factor=[decimal]1
    1..$period | ForEach-Object { $factor *= ([decimal]1+$rate) }
    return $factor
}

# Primary-source baseline inputs.
$baseline=[ordered]@{
    FY2025Revenue=[decimal]37378; M9FY2026Revenue=[decimal]78959; M9FY2025Revenue=[decimal]26063
    FY2025NI=[decimal]8539; M9FY2026NI=[decimal]47268; M9FY2025NI=[decimal]5338
    FY2025DA=[decimal]8352; M9FY2026DA=[decimal]6862; M9FY2025DA=[decimal]6203
    FY2025Capex=[decimal]15857; M9FY2026Capex=[decimal]19602; M9FY2025Capex=[decimal]10199
    FY2025WC=[decimal]666; M9FY2026WC=[decimal]14697; M9FY2025WC=[decimal]618
    FY2026Revenue=[decimal]133188; FY2026NI=[decimal]84969; FY2026DA=[decimal]9503
    FY2026Capex=[decimal]30712; FY2026WC=[decimal]15375; FY2026DebtNet=[decimal]-10043
    FY2026CustomerDeposits=[decimal]12747
}
$ttm=[ordered]@{
    Revenue=$baseline.FY2025Revenue+$baseline.M9FY2026Revenue-$baseline.M9FY2025Revenue
    NI=$baseline.FY2025NI+$baseline.M9FY2026NI-$baseline.M9FY2025NI
    DA=$baseline.FY2025DA+$baseline.M9FY2026DA-$baseline.M9FY2025DA
    Capex=$baseline.FY2025Capex+$baseline.M9FY2026Capex-$baseline.M9FY2025Capex
    WC=$baseline.FY2025WC+$baseline.M9FY2026WC-$baseline.M9FY2025WC
}
$ttmNetBorrow=[decimal]-10395
$ttmOwnerCash=$ttm.NI+$ttm.DA-$ttm.Capex-$ttm.WC+$ttmNetBorrow
$fy26OwnerCashReported=$baseline.FY2026NI+$baseline.FY2026DA-$baseline.FY2026Capex-$baseline.FY2026WC+$baseline.FY2026DebtNet
$fy26OwnerCashPolicy=$fy26OwnerCashReported+$baseline.FY2026CustomerDeposits

# Opening fixed-rate debt. The Principal field below stores each note's net carrying
# amount so the layers sum to the $5,179 opening debt balance; rates are effective rates.
$noteLayers=@(
    [pscustomobject]@{Principal=[decimal]997;Rate=[decimal]0.0277;LastPeriod=6},
    [pscustomobject]@{Principal=[decimal]70;Rate=[decimal]0.0579;LastPeriod=6},
    [pscustomobject]@{Principal=[decimal]175;Rate=[decimal]0.0596;LastPeriod=7},
    [pscustomobject]@{Principal=[decimal]213;Rate=[decimal]0.0601;LastPeriod=7},
    [pscustomobject]@{Principal=[decimal]135;Rate=[decimal]0.0590;LastPeriod=9},
    [pscustomobject]@{Principal=[decimal]219;Rate=[decimal]0.0614;LastPeriod=9},
    [pscustomobject]@{Principal=[decimal]497;Rate=[decimal]0.0341;LastPeriod=10},
    [pscustomobject]@{Principal=[decimal]486;Rate=[decimal]0.0352;LastPeriod=10}
)
$notesPrincipal=[decimal]0; $notesInterest=[decimal]0
foreach($note in $noteLayers){$notesPrincipal += $note.Principal; $notesInterest += $note.Principal*$note.Rate}
$leaseRate=[decimal]0.0471
$leaseOpening=[decimal]2387
$leasePayments=@([decimal]577,[decimal]560,[decimal]500,[decimal]349,[decimal]130)
$legacyRate=($notesInterest+$leaseOpening*$leaseRate)/[decimal]5195

function P1-SegmentRevenue([hashtable]$s,[string]$segment) {
    $q1=$guidedQ1Revenue*($q4SegmentRevenue[$segment]/$q4SegmentTotal)
    $adjust=$segmentQuarterAdjustment[$segment]
    $q2=$q1*([decimal]1+$s.QSeq[0]+$adjust)
    $q3=$q2*([decimal]1+$s.QSeq[1]+$adjust)
    $q4=$q3*([decimal]1+$s.QSeq[2]+$adjust)
    $q1Next=$q4*([decimal]1+$s.QSeq[3]+$adjust)
    return $q1*$remainingFraction+$q2+$q3+$q4+$q1Next*$elapsedFraction
}

function Rebuild-Outcome(
    [string]$id,
    [hashtable]$s,
    [decimal]$excess,
    [bool]$opexFloor,
    [bool]$o3MarginFloor,
    [bool]$weightedTerminalMargin,
    [bool]$fixedDebtLayer
) {
    $rows=@(); $prev=@{}
    foreach($seg in $segments) {$prev[$seg]=[decimal]$baseSegmentRevenue[$seg]}
    $beginPPE=$opening.PPE; $beginAR=$opening.AR; $beginInv=$opening.Inventory; $beginOCA=$opening.OtherCA
    $beginAP=$opening.AP; $beginOCL=$opening.OtherCL; $beginDeposits=$opening.Deposits; $beginDebt=$opening.Debt
    $nol=[decimal]0; $pv=[decimal]0; $leaseBalance=$leaseOpening

    for($i=0;$i -lt 10;$i++) {
        $t=$i+1
        if($s.Contains('FailurePeriod') -and $t -gt [int]$s.FailurePeriod) {
            $rows += [pscustomobject]@{Period=$t;Revenue=[decimal]0;GrossProfit=[decimal]0;Opex=[decimal]0;OpIncome=[decimal]0;Interest=[decimal]0;Tax=[decimal]0;NI=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]0;Borrow=[decimal]0;OCF=[decimal]0;PV=[decimal]0;Debt=[decimal]0;PPE=[decimal]0;AR=[decimal]0;Inventory=[decimal]0;OtherCA=[decimal]0;AP=[decimal]0;OtherCL=[decimal]0;Deposits=[decimal]0;IC=[decimal]0;NOPAT=[decimal]0}
            continue
        }

        $revenue=[decimal]0; $gross=[decimal]0
        foreach($seg in $segments) {
            if($t -eq 1) {
                $segRevenue=P1-SegmentRevenue $s $seg
            } else {
                $fade=[decimal](10-$t)/[decimal]8
                if($fade -lt 0){$fade=[decimal]0}
                $v=$s.Volume[$i]+$segmentVolumeAdjustment[$seg]*$fade
                $a=$s.ASP[$i]+$segmentASPAdjustment[$seg]*$fade
                $segRevenue=$prev[$seg]*([decimal]1+$v)*([decimal]1+$a)
            }
            $segGM=MaxD ([decimal]-0.50) (MinD ([decimal]0.95) ($s.Gross[$i]+$segmentGrossSpread[$seg]))
            $revenue += $segRevenue; $gross += $segRevenue*$segGM; $prev[$seg]=$segRevenue
        }
        if($o3MarginFloor -and $id -eq 'O3' -and $t -eq 1){$gross=$revenue*[decimal]0.8595}

        $opex=$revenue*$s.Opex[$i]
        if($opexFloor -and $t -eq 1 -and @('O1','O2','O3') -contains $id -and $opex -lt [decimal]9240){$opex=[decimal]9240}
        $opIncome=$gross-$opex

        if($fixedDebtLayer) {
            $survivingNotePrincipal=[decimal]0; $survivingNoteInterest=[decimal]0
            foreach($note in $noteLayers){
                if($t -le $note.LastPeriod){
                    $survivingNotePrincipal += $note.Principal
                    $survivingNoteInterest += $note.Principal*$note.Rate
                }
            }
            $activeLease=if($t -le 5){$leaseBalance}else{[decimal]0}
            $legacyDebt=$survivingNotePrincipal+$activeLease
            $newDebt=MaxD ([decimal]0) ($beginDebt-$legacyDebt)
            $interest=$survivingNoteInterest+$activeLease*$leaseRate+$newDebt*$s.Interest[$i]
        } else {$interest=$beginDebt*$s.Interest[$i]}

        $pretax=$opIncome-$interest
        if($pretax -lt 0){$nol += -$pretax; $tax=[decimal]0}
        else {
            $taxable=MaxD ([decimal]0) ($pretax-$nol)
            $nol=MaxD ([decimal]0) ($nol-$pretax)
            $tax=$taxable*$s.Tax[$i]
        }
        $ni=$pretax-$tax
        $da=$revenue*$s.DA[$i]; $capex=$revenue*$s.Capex[$i]
        $endAR=$revenue*$s.AR[$i]; $endInv=$revenue*$s.Inventory[$i]; $endOCA=$revenue*$s.OtherCA[$i]
        $endAP=$revenue*$s.AP[$i]; $endOCL=$revenue*$s.OtherCL[$i]; $endDeposits=$revenue*$s.Deposits[$i]
        $beginNWC=$beginAR+$beginInv+$beginOCA-$beginAP-$beginOCL
        $endNWC=$endAR+$endInv+$endOCA-$endAP-$endOCL
        $wc=$endNWC-$beginNWC; $other=-($endDeposits-$beginDeposits)
        $investment=$capex-$da+$wc+$other; $borrow=$L*$investment
        if($beginDebt+$borrow -lt 0){$borrow=-$beginDebt}
        $endDebt=$beginDebt+$borrow; $endPPE=$beginPPE+$capex-$da
        $ic=$endPPE+$endAR+$endInv+$endOCA-$endAP-$endOCL-$endDeposits
        $ocf=$ni+$da-$capex-$wc-$other+$borrow
        $rowPV=$ocf/(DF $r $t); $pv += $rowPV
        $nopat=$opIncome*([decimal]1-$s.Tax[$i])
        $rows += [pscustomobject]@{Period=$t;Revenue=$revenue;GrossProfit=$gross;Opex=$opex;OpIncome=$opIncome;Interest=$interest;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;Borrow=$borrow;OCF=$ocf;PV=$rowPV;Debt=$endDebt;PPE=$endPPE;AR=$endAR;Inventory=$endInv;OtherCA=$endOCA;AP=$endAP;OtherCL=$endOCL;Deposits=$endDeposits;IC=$ic;NOPAT=$nopat}

        if($fixedDebtLayer -and $t -le 5){
            $leaseInterest=$leaseBalance*$leaseRate
            $leasePrincipal=MinD $leaseBalance ($leasePayments[$i]-$leaseInterest)
            $leaseBalance -= $leasePrincipal
        }
        $beginPPE=$endPPE; $beginAR=$endAR; $beginInv=$endInv; $beginOCA=$endOCA
        $beginAP=$endAP; $beginOCL=$endOCL; $beginDeposits=$endDeposits; $beginDebt=$endDebt
    }

    $terminalPV=[decimal]0; $terminalNOPAT=[decimal]0; $terminalInvestment=[decimal]0
    if(!$s.Contains('FailurePeriod')) {
        $y10=$rows[9]; $terminalRevenue=$y10.Revenue*([decimal]1+$terminalG)
        $gm=if($weightedTerminalMargin){$y10.GrossProfit/$y10.Revenue}else{$s.Gross[9]}
        $opIncome=$terminalRevenue*($gm-$s.Opex[9])
        $interest=$y10.Debt*$s.Interest[9]; $pretax=$opIncome-$interest
        $tax=MaxD ([decimal]0) ($pretax*$s.Tax[9]); $ni=$pretax-$tax
        $da=$terminalRevenue*$s.DA[9]; $capex=$terminalRevenue*$s.Capex[9]
        $ar=$terminalRevenue*$s.AR[9]; $inv=$terminalRevenue*$s.Inventory[9]; $oca=$terminalRevenue*$s.OtherCA[9]
        $ap=$terminalRevenue*$s.AP[9]; $ocl=$terminalRevenue*$s.OtherCL[9]; $dep=$terminalRevenue*$s.Deposits[9]
        $wc=($ar+$inv+$oca-$ap-$ocl)-($y10.AR+$y10.Inventory+$y10.OtherCA-$y10.AP-$y10.OtherCL)
        $other=-($dep-$y10.Deposits); $investment=$capex-$da+$wc+$other; $borrow=$L*$investment
        $ocf=$ni+$da-$capex-$wc-$other+$borrow
        $terminalNOPAT=$opIncome*([decimal]1-$s.Tax[9]); $terminalInvestment=$investment
        $terminalPV=($ocf/($r-$terminalG))/(DF $r 10)
    }
    $unfloored=$pv+$terminalPV+$excess+$valuationDateStub
    return [pscustomobject]@{ID=$id;Rows=$rows;PVExplicit=$pv;PVTerminal=$terminalPV;TerminalNOPAT=$terminalNOPAT;TerminalInvestment=$terminalInvestment;Unfloored=$unfloored;PerShare=(MaxD ([decimal]0) $unfloored)/$shares}
}

function Rebuild-All([decimal]$excess,[bool]$opexFloor,[bool]$o3MarginFloor,[bool]$weightedTerminalMargin,[bool]$fixedDebtLayer) {
    $set=[ordered]@{}; $weighted=[decimal]0
    foreach($e in $scenarios.GetEnumerator()){
        $set[$e.Key]=Rebuild-Outcome $e.Key $e.Value $excess $opexFloor $o3MarginFloor $weightedTerminalMargin $fixedDebtLayer
        $weighted += $e.Value.Probability*$set[$e.Key].PerShare
    }
    return [pscustomobject]@{Set=$set;Weighted=$weighted}
}

$stages=[ordered]@{}
$stages.Base=Rebuild-All ([decimal]40738) $false $false $false $false
$stages.Deposits=Rebuild-All ([decimal]53633) $false $false $false $false
$stages.Opex=Rebuild-All ([decimal]53633) $true $false $false $false
$stages.O3Margin=Rebuild-All ([decimal]53633) $true $true $false $false
$stages.Terminal=Rebuild-All ([decimal]53633) $true $true $true $false
$stages.Interest=Rebuild-All ([decimal]53633) $true $true $true $true

Write-Output "Decimal test: 2 + 3 = $known"
Write-Output "Rate: treasury=$treasury10Y ERP=$impliedERP r=$r probabilitySum=$probabilitySum"
Write-Output "TTM: revenue=$($ttm.Revenue) NI=$($ttm.NI) DA=$($ttm.DA) capex=$($ttm.Capex) WC=$($ttm.WC) netBorrow=$ttmNetBorrow ownerCash=$ttmOwnerCash"
Write-Output "FY2026 owner cash: prior=$fy26OwnerCashReported policyIncludingDeposit=$fy26OwnerCashPolicy"
Write-Output "Opening debt weighted effective rate=$legacyRate"

Write-Output 'Sequential correction effects per share'
$stageNames=@('Base','Deposits','Opex','O3Margin','Terminal','Interest')
$effectRows=@()
for($j=1;$j -lt $stageNames.Count;$j++){
    $before=$stages[$stageNames[$j-1]]; $after=$stages[$stageNames[$j]]
    foreach($id in $scenarios.Keys){
        $effectRows += [pscustomobject]@{Finding=$stageNames[$j];Outcome=$id;Before=$before.Set[$id].PerShare;After=$after.Set[$id].PerShare;Effect=$after.Set[$id].PerShare-$before.Set[$id].PerShare}
    }
    $effectRows += [pscustomobject]@{Finding=$stageNames[$j];Outcome='Weighted';Before=$before.Weighted;After=$after.Weighted;Effect=$after.Weighted-$before.Weighted}
}
$effectRows | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

Write-Output 'Final recomputation'
$finalRows=@()
foreach($id in $scenarios.Keys){
    $finalRows += [pscustomobject]@{Outcome=$id;Modeled=$stages.Base.Set[$id].PerShare;Corrected=$stages.Interest.Set[$id].PerShare;Difference=$stages.Interest.Set[$id].PerShare-$stages.Base.Set[$id].PerShare}
}
$finalRows | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output "Modeled weighted=$($stages.Base.Weighted) corrected weighted=$($stages.Interest.Weighted) change=$($stages.Interest.Weighted-$stages.Base.Weighted)"

# Identity and partition checks on corrected schedules.
$maxBridgeError=[decimal]0; $maxICError=[decimal]0
foreach($id in $scenarios.Keys){
    foreach($row in $stages.Interest.Set[$id].Rows){
        $bridge=$row.NI+$row.DA-$row.Capex-$row.WC-$row.Other+$row.Borrow-$row.OCF
        $ic=$row.PPE+$row.AR+$row.Inventory+$row.OtherCA-$row.AP-$row.OtherCL-$row.Deposits-$row.IC
        $maxBridgeError=MaxD $maxBridgeError ([decimal][math]::Abs([double]$bridge))
        $maxICError=MaxD $maxICError ([decimal][math]::Abs([double]$ic))
    }
}
$o4Late=(($stages.Interest.Set.O4.Rows[6..9] | Measure-Object -Property OCF -Sum).Sum) # printed with exact ratio check below
$o4MarginAvg=[decimal]0
foreach($row in $stages.Interest.Set.O4.Rows[6..9]){$o4MarginAvg += $row.OCF/$row.Revenue}
$o4MarginAvg /= [decimal]4
Write-Output "Checks: maxBridgeError=$maxBridgeError maxICError=$maxICError O4LateMarginAverage=$o4MarginAvg"

# Hold terminal operating ratios at P7 (the last pre-fade year) while retaining
# P10 revenue and the corrected explicit-period cash flows.
function PreFade-Value([string]$id,[hashtable]$s,[pscustomobject]$result){
    if($s.Contains('FailurePeriod')){return $result.PerShare}
    $idx=6; $y10=$result.Rows[9]; $p7=$result.Rows[$idx]
    $terminalRevenue=$y10.Revenue*([decimal]1+$terminalG)
    $gm=$p7.GrossProfit/$p7.Revenue
    $opIncome=$terminalRevenue*($gm-$s.Opex[$idx])
    $interest=$y10.Debt*$s.Interest[$idx]; $pretax=$opIncome-$interest
    $tax=MaxD ([decimal]0) ($pretax*$s.Tax[$idx]); $ni=$pretax-$tax
    $da=$terminalRevenue*$s.DA[$idx]; $capex=$terminalRevenue*$s.Capex[$idx]
    $ar=$terminalRevenue*$s.AR[$idx]; $inv=$terminalRevenue*$s.Inventory[$idx]; $oca=$terminalRevenue*$s.OtherCA[$idx]
    $ap=$terminalRevenue*$s.AP[$idx]; $ocl=$terminalRevenue*$s.OtherCL[$idx]; $dep=$terminalRevenue*$s.Deposits[$idx]
    $wc=($ar+$inv+$oca-$ap-$ocl)-($y10.AR+$y10.Inventory+$y10.OtherCA-$y10.AP-$y10.OtherCL)
    $other=-($dep-$y10.Deposits); $investment=$capex-$da+$wc+$other; $borrow=$L*$investment
    $ocf=$ni+$da-$capex-$wc-$other+$borrow
    $terminalPV=($ocf/($r-$terminalG))/(DF $r 10)
    return (MaxD ([decimal]0) ($result.PVExplicit+$terminalPV+[decimal]53633+$valuationDateStub))/$shares
}
$preFadeRows=@()
foreach($id in $scenarios.Keys){
    $result=$stages.Interest.Set[$id]
    $preFadeRows += [pscustomobject]@{Outcome=$id;CorrectedBase=$result.PerShare;P7RatioTerminal=(PreFade-Value $id $scenarios[$id] $result)}
}
Write-Output 'Corrected P7-ratio terminal sensitivity'
$preFadeRows | Format-Table -AutoSize | Out-String -Width 160 | Write-Output

$partitionCash=@()
foreach($id in $scenarios.Keys){
    $rows=$stages.Interest.Set[$id].Rows
    $late=[decimal]0
    foreach($row in $rows[6..9]){if($row.Revenue -ne 0){$late += $row.OCF/$row.Revenue}}
    $late/=[decimal]4
    $twoNeg=$false
    for($i=0;$i -lt 5;$i++){if($rows[$i].OCF -lt 0 -and $rows[$i+1].OCF -lt 0){$twoNeg=$true}}
    $partitionCash += [pscustomobject]@{Outcome=$id;P7P10AverageOwnerCashMargin=$late;TwoConsecutiveNegativeP1P6=$twoNeg}
}
Write-Output 'Partition cash tests'
$partitionCash | Format-Table -AutoSize | Out-String -Width 160 | Write-Output

# Standalone, unapplied cross-stage diagnostic: force P7-P10 and terminal owner-cash
# margins to the Weigh stage's representative-path margins. There is no primary
# evidence that resolves which judgment is better, so these effects are not combined
# with the corrected value.
$weighLateMargins=@{O1=[decimal]0.18;O2=[decimal]0.11;O3=[decimal]0.08;O4=[decimal]0.04}
$lateMarginSensitivity=@(); $lateMarginWeighted=[decimal]0
foreach($id in @('O1','O2','O3','O4')){
    $result=$stages.Interest.Set[$id]; $target=$weighLateMargins[$id]; $effectPV=[decimal]0
    foreach($row in $result.Rows[6..9]){$effectPV += ($target*$row.Revenue-$row.OCF)/(DF $r $row.Period)}
    $terminalRevenue=$result.Rows[9].Revenue*([decimal]1+$terminalG)
    $targetTerminalPV=(($target*$terminalRevenue)/($r-$terminalG))/(DF $r 10)
    $effectPV += $targetTerminalPV-$result.PVTerminal
    $effectPS=$effectPV/$shares; $lateMarginWeighted += $effectPS*$scenarios[$id].Probability
    $lateMarginSensitivity += [pscustomobject]@{Outcome=$id;ModeledLateMargin=($partitionCash|Where-Object Outcome -eq $id).P7P10AverageOwnerCashMargin;WeighTarget=$target;PerShareEffect=$effectPS}
}
Write-Output 'Unapplied Weigh-stage late-margin diagnostic'
$lateMarginSensitivity | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output "Unapplied late-margin weighted effect=$lateMarginWeighted"

Write-Output 'Corrected explicit-period and terminal present values'
$valueParts=@()
foreach($id in $scenarios.Keys){
    $base=$stages.Base.Set[$id]; $final=$stages.Interest.Set[$id]
    $valueParts += [pscustomobject]@{
        Outcome=$id
        ModeledExplicitPV=$base.PVExplicit
        ModeledTerminalPV=$base.PVTerminal
        CorrectedExplicitPV=$final.PVExplicit
        CorrectedTerminalPV=$final.PVTerminal
        CorrectedProbabilityContribution=$scenarios[$id].Probability*$final.PerShare
    }
}
$valueParts | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

Write-Output 'Period-1 audit'
$p1Audit=@()
foreach($id in $scenarios.Keys){
    $modeled=$stages.Base.Set[$id].Rows[0]; $final=$stages.Interest.Set[$id].Rows[0]
    $p1Audit += [pscustomobject]@{
        Outcome=$id
        Revenue=$final.Revenue
        ModeledGrossMargin=$modeled.GrossProfit/$modeled.Revenue
        CorrectedGrossMargin=$final.GrossProfit/$final.Revenue
        ModeledOpex=$modeled.Opex
        CorrectedOpex=$final.Opex
        Capex=$final.Capex
        DA=$final.DA
        Tax=$final.Tax
    }
}
$p1Audit | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

Write-Output 'Terminal gross-margin audit'
$terminalAudit=@()
foreach($id in @('O1','O2','O3','O4')){
    $y10=$stages.Interest.Set[$id].Rows[9]
    $terminalAudit += [pscustomobject]@{
        Outcome=$id
        ScenarioBaseMargin=$scenarios[$id].Gross[9]
        ScheduledSegmentWeightedMargin=$y10.GrossProfit/$y10.Revenue
        ModeledTerminalPV=$stages.Base.Set[$id].PVTerminal
        CorrectedTerminalPV=$stages.Interest.Set[$id].PVTerminal
    }
}
$terminalAudit | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

$df1=DF $r 1; $df10=DF $r 10
Write-Output "Discount factors: P1=$df1 P10=$df10 P1Discount=$([decimal]1/$df1) P10Discount=$([decimal]1/$df10)"

# Standalone, unapplied diagnostic: cap O1's terminal return on new capital at r.
# This is not combined with the corrected weighted value because the moat objection
# remains unresolved rather than confirmed.
$o1=$stages.Interest.Set.O1
$o1g=[decimal]$terminalG
$o1RequiredInvestment=$o1.TerminalNOPAT*$o1g/$r
$o1OCFReduction=($o1RequiredInvestment-$o1.TerminalInvestment)*([decimal]1-$L)
$o1TVEffect=-$o1OCFReduction/($r-$o1g)
$o1PVEffect=$o1TVEffect/$df10
$o1PerShareEffect=$o1PVEffect/$shares
$o1ReinvestmentRate=$o1.TerminalInvestment/$o1.TerminalNOPAT
$o1ImpliedRONIC=$o1g/$o1ReinvestmentRate
Write-Output "O1 RONIC-at-r diagnostic: NOPAT=$($o1.TerminalNOPAT) currentInvestment=$($o1.TerminalInvestment) reinvestmentRate=$o1ReinvestmentRate impliedRONIC=$o1ImpliedRONIC requiredInvestment=$o1RequiredInvestment OCFReduction=$o1OCFReduction perShareEffect=$o1PerShareEffect weightedEffect=$($o1PerShareEffect*$scenarios.O1.Probability)"
