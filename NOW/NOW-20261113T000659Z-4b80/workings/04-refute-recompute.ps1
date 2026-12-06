# Independent refutation recomputation for ServiceNow (NOW), valuation date 2026-11-12.
# USD millions except per-share amounts. Material arithmetic uses [decimal].

$ErrorActionPreference = 'Stop'

function Dec([string]$x) { [decimal]$x }
function D([string[]]$x) { @($x | ForEach-Object { [decimal]$_ }) }
function Pct([decimal]$x) { [math]::Round(100 * $x, 4) }
function R2([decimal]$x) { [math]::Round($x, 2) }
function R4([decimal]$x) { [math]::Round($x, 4) }
function Factor([decimal]$rate, [int]$n) {
    $f = [decimal]1
    foreach ($unused in 1..$n) { $f *= (1 + $rate) }
    $f
}

# Known decimal test.
$known = ((Dec '100') + (Dec '50') - (Dec '25')) / (Dec '5')
if ($known -ne 25) { throw 'Decimal arithmetic test failed.' }

# Primary-source inputs independently re-entered from the saved research/model documents.
$treasury = Dec '0.0510'
$erp = Dec '0.0441'
$r = $treasury + $erp
$g = Dec '0.0375'
$shares = Dec '1045.986'
$excessLiquid = Dec '5461'
$strategic = Dec '2050'
$unsupportedPostDateCash = (Dec '4368') * (Dec '43') / (Dec '92') * (Dec '1700') / (Dec '15431')
$oldExcess = $excessLiquid + $strategic + $unsupportedPostDateCash
$correctExcess = $excessLiquid + $strategic

$openNwc = Dec '-3196'
$openFixed = Dec '6518'
$openOther = Dec '9787'
$openIc = $openNwc + $openFixed + $openOther
$openDebt = Dec '7524'
$L = $openDebt / $openIc

$q4Sub = Dec '4250'; $q4Ps = Dec '118'; $fy26Sub = Dec '15785'; $fy26Ps = Dec '445'
$q4FutureDays = Dec '49'; $q4Days = Dec '92'; $fy27Days = Dec '316'; $yearDays = Dec '365'
$interestRates = D @('0.0416932472089314194577352472','0.0435','0.0475','0.0510','0.0550','0.0550','0.0550','0.0550','0.0550','0.0550')
$taxRates = D @('0.25','0.24','0.23','0.23','0.23','0.23','0.23','0.23','0.23','0.23')

$cases = @(
    [pscustomobject]@{ Id='O1'; Name='Control Layer'; P=Dec '0.22'; TerminalNiMargin=Dec '0.23';
        SG=D @('0.20','0.20','0.19','0.18','0.15','0.12','0.09','0.07','0.06','0.055'); PG=D @('0.25','0.20','0.18','0.16','0.12','0.10','0.08','0.06','0.05','0.04');
        OCF=D @('0.13','0.14','0.16'); DA=D @('0.08','0.07','0.06','0.05','0.045','0.0425','0.041','0.04','0.04','0.04');
        Capex=D @('0.03','0.03','0.03','0.0325','0.035','0.0375','0.04','0.04','0.04','0.04'); WC=D @('0.01','0.009','0.008','0.007','0.006','0.005','0.005','0.005','0.005','0.005');
        Other=D @('0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02') },
    [pscustomobject]@{ Id='O2'; Name='Workflow Compounder'; P=Dec '0.48'; TerminalNiMargin=Dec '0.19';
        SG=D @('0.174','0.174','0.174','0.174','0.13','0.10','0.08','0.065','0.055','0.05'); PG=D @('0.18','0.16','0.14','0.12','0.09','0.07','0.06','0.05','0.04','0.04');
        OCF=D @('0.11','0.12','0.13'); DA=D @('0.08','0.07','0.06','0.05','0.045','0.042','0.04','0.038','0.036','0.035');
        Capex=D @('0.03','0.03','0.03','0.031','0.032','0.033','0.034','0.035','0.035','0.035'); WC=D @('0.008','0.008','0.007','0.007','0.006','0.005','0.005','0.005','0.005','0.005');
        Other=D @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015') },
    [pscustomobject]@{ Id='O3'; Name='Suite Compression'; P=Dec '0.19'; TerminalNiMargin=Dec '0.13';
        SG=D @('0.11','0.11','0.10','0.09','0.07','0.055','0.045','0.04','0.0375','0.035'); PG=D @('0.08','0.08','0.06','0.05','0.04','0.03','0.03','0.03','0.03','0.03');
        OCF=D @('0.09','0.08','0.08'); DA=D @('0.075','0.065','0.055','0.048','0.042','0.038','0.036','0.035','0.035','0.035');
        Capex=D @('0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04','0.04'); WC=D @('0.015','0.012','0.01','0.008','0.007','0.006','0.005','0.005','0.005','0.005');
        Other=D @('0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025','0.025') },
    [pscustomobject]@{ Id='O4'; Name='Acquisition Overreach'; P=Dec '0.08'; TerminalNiMargin=Dec '0.16';
        SG=D @('0.12','0.12','0.11','0.10','0.08','0.065','0.055','0.05','0.0475','0.045'); PG=D @('0.20','0.15','0.12','0.10','0.08','0.06','0.05','0.04','0.04','0.04');
        OCF=D @('0.06','0.07','0.09'); DA=D @('0.09','0.08','0.07','0.063','0.057','0.052','0.049','0.047','0.046','0.045');
        Capex=D @('0.035','0.035','0.035','0.0375','0.04','0.0425','0.045','0.045','0.045','0.045'); WC=D @('0.01','0.01','0.009','0.008','0.007','0.006','0.005','0.005','0.005','0.005');
        Other=D @('0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03') },
    [pscustomobject]@{ Id='O5'; Name='Federal Restriction'; P=Dec '0.03'; TerminalNiMargin=Dec '0.17';
        SG=D @('-0.05','-0.02','0.07','0.08','0.07','0.06','0.055','0.05','0.0475','0.045'); PG=D @('-0.10','-0.05','0.05','0.07','0.06','0.05','0.045','0.04','0.04','0.04');
        OCF=D @('0.07','0.08','0.11'); DA=D @('0.08','0.07','0.06','0.05','0.045','0.04','0.038','0.036','0.035','0.035');
        Capex=D @('0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035'); WC=D @('-0.01','-0.005','0.005','0.01','0.008','0.007','0.006','0.005','0.005','0.005');
        Other=D @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01') }
)

function Rebuild([object]$case, [bool]$holdPreFade = $false) {
    $sub = $q4Sub * $q4FutureDays / $q4Days + $fy26Sub * (1 + $case.SG[0]) * $fy27Days / $yearDays
    $ps = $q4Ps * $q4FutureDays / $q4Days + $fy26Ps * (1 + $case.PG[0]) * $fy27Days / $yearDays
    $debt = $openDebt; $nwc = $openNwc; $fixed = $openFixed; $other = $openOther
    $year3NiMargin = [decimal]0; $rows = @()

    foreach ($i in 0..9) {
        $ratioIndex = if ($holdPreFade -and $i -ge 4) { 3 } else { $i }
        if ($i -gt 0) { $sub *= (1 + $case.SG[$ratioIndex]); $ps *= (1 + $case.PG[$ratioIndex]) }
        $revenue = $sub + $ps
        $interest = $debt * $interestRates[$i]
        $taxRate = if ($holdPreFade -and $i -ge 4) { $taxRates[3] } else { $taxRates[$i] }
        $netInvMargin = $case.Capex[$ratioIndex] - $case.DA[$ratioIndex] + $case.WC[$ratioIndex] + $case.Other[$ratioIndex]
        if ($i -lt 3) {
            $niMargin = $case.OCF[$i] + (1 - $L) * $netInvMargin
            if ($i -eq 2) { $year3NiMargin = $niMargin }
            $opMargin = $niMargin / (1 - $taxRate) + $interest / $revenue
        } elseif ($holdPreFade -and $i -ge 4) {
            $opMargin = $rows[3].OpMargin
        } else {
            $progress = [decimal](($i + 1) - 3) / 7
            $niMargin = $year3NiMargin + ($case.TerminalNiMargin - $year3NiMargin) * $progress
            $opMargin = $niMargin / (1 - $taxRate) + $interest / $revenue
        }
        $opIncome = $revenue * $opMargin
        $pretax = $opIncome - $interest
        $tax = $pretax * $taxRate
        $ni = $pretax - $tax
        $da = $revenue * $case.DA[$ratioIndex]
        $capex = $revenue * $case.Capex[$ratioIndex]
        $wcInv = $revenue * $case.WC[$ratioIndex]
        $otherInv = $revenue * $case.Other[$ratioIndex]
        $netInv = $capex - $da + $wcInv + $otherInv
        $netBorrow = $L * $netInv
        $fcfe = $ni + $da - $capex - $wcInv - $otherInv + $netBorrow
        $nwc += $wcInv; $fixed += $capex - $da; $other += $otherInv; $debt += $netBorrow
        $ic = $nwc + $fixed + $other
        $rows += [pscustomobject]@{ Year=$i+1; Revenue=$revenue; OpMargin=$opMargin; OpIncome=$opIncome; Interest=$interest;
            TaxRate=$taxRate; NI=$ni; DA=$da; Capex=$capex; WC=$wcInv; Other=$otherInv; NetInv=$netInv;
            NetBorrow=$netBorrow; FCFE=$fcfe; NWC=$nwc; Fixed=$fixed; OtherNet=$other; IC=$ic; Debt=$debt }
    }
    $rows
}

function Value([object[]]$rows, [bool]$stableTerminal, [decimal]$excess) {
    $pvExplicit = [decimal]0
    foreach ($row in $rows) { $pvExplicit += $row.FCFE / (Factor $r $row.Year) }
    $y10 = $rows[-1]
    $revenue11 = $y10.Revenue * (1 + $g)
    $opIncome11 = $revenue11 * $y10.OpMargin
    $interest11 = $y10.Debt * $interestRates[-1]
    $pretax11 = $opIncome11 - $interest11
    $ni11 = $pretax11 * (1 - $y10.TaxRate)
    $da11 = $revenue11 * ($y10.DA / $y10.Revenue)
    $capex11 = $revenue11 * ($y10.Capex / $y10.Revenue)
    $wc11 = $revenue11 * ($y10.WC / $y10.Revenue)
    if ($stableTerminal) {
        # Gordon consistency requires IC11 = IC10*(1+g), debt11 = debt10*(1+g).
        $netInv11 = $g * $y10.IC
        $other11 = $netInv11 - ($capex11 - $da11 + $wc11)
    } else {
        $other11 = $revenue11 * ($y10.Other / $y10.Revenue)
        $netInv11 = $capex11 - $da11 + $wc11 + $other11
    }
    $netBorrow11 = $L * $netInv11
    $fcfe11 = $ni11 - (1 - $L) * $netInv11
    $tv10 = $fcfe11 / ($r - $g)
    $pvTerminal = $tv10 / (Factor $r 10)
    $perShare = ($pvExplicit + $pvTerminal + $excess) / $shares
    $debtGrowth = $netBorrow11 / $y10.Debt
    $nopat10 = $y10.OpIncome * (1 - $y10.TaxRate)
    $nopat11 = $opIncome11 * (1 - $y10.TaxRate)
    $incrementalRonic = ($nopat11 - $nopat10) / $netInv11
    [pscustomobject]@{ PVExplicit=$pvExplicit; Revenue11=$revenue11; NI11=$ni11; NetInv11=$netInv11; Other11=$other11;
        NetBorrow11=$netBorrow11; FCFE11=$fcfe11; TV10=$tv10; PVTerminal=$pvTerminal; PerShare=$perShare;
        DebtGrowth=$debtGrowth; IncrementalRonic=$incrementalRonic; IC10=$y10.IC; Debt10=$y10.Debt }
}

function Value-RecursiveTerminal([object[]]$rows, [decimal]$excess) {
    # Preserve every stated terminal operating ratio. Because opening terminal debt/revenue is not
    # at its steady-state ratio, value the transition explicitly instead of applying Gordon at t=10.
    $pvExplicit = [decimal]0
    foreach ($row in $rows) { $pvExplicit += $row.FCFE / (Factor $r $row.Year) }
    $y10 = $rows[-1]
    $revenue = $y10.Revenue
    $debt = $y10.Debt
    $netInvMargin = $y10.NetInv / $y10.Revenue
    $tailAt10 = [decimal]0
    $tailDiscount = [decimal]1
    $first = $null
    $lastPvAt10 = [decimal]0
    foreach ($n in 1..500) {
        $revenue *= (1 + $g)
        $interest = $debt * $interestRates[-1]
        $opIncome = $revenue * $y10.OpMargin
        $ni = ($opIncome - $interest) * (1 - $y10.TaxRate)
        $netInv = $revenue * $netInvMargin
        $netBorrow = $L * $netInv
        $fcfe = $ni - (1 - $L) * $netInv
        $tailDiscount *= (1 + $r)
        $lastPvAt10 = $fcfe / $tailDiscount
        $tailAt10 += $lastPvAt10
        if ($n -eq 1) {
            $nopat10 = $y10.OpIncome * (1 - $y10.TaxRate)
            $nopat11 = $opIncome * (1 - $y10.TaxRate)
            $first = [pscustomobject]@{ Revenue=$revenue; NI=$ni; NetInv=$netInv; NetBorrow=$netBorrow; FCFE=$fcfe;
                DebtGrowth=($netBorrow/$debt); IncrementalRonic=(($nopat11-$nopat10)/$netInv) }
        }
        $debt += $netBorrow
    }
    $pvTerminal = $tailAt10 / (Factor $r 10)
    $tailRatio = (1 + $g) / (1 + $r)
    $tailBoundPerShare = [math]::Abs($lastPvAt10) * $tailRatio / (1 - $tailRatio) / (Factor $r 10) / $shares
    [pscustomobject]@{ PVExplicit=$pvExplicit; Revenue11=$first.Revenue; NI11=$first.NI; NetInv11=$first.NetInv;
        NetBorrow11=$first.NetBorrow; FCFE11=$first.FCFE; TV10=$tailAt10; PVTerminal=$pvTerminal;
        PerShare=(($pvExplicit+$pvTerminal+$excess)/$shares); DebtGrowth=$first.DebtGrowth;
        IncrementalRonic=$first.IncrementalRonic; IC10=$y10.IC; Debt10=$y10.Debt; TailBoundPerShare=$tailBoundPerShare }
}

# Recompute reported TTM bridge from FY25 + 9M26 - 9M25.
$ttm = [pscustomobject]@{
    Revenue=((Dec '13278') + (Dec '11863') - (Dec '9710'))
    NI=((Dec '1748') + (Dec '1044') - (Dec '1347'))
    DA=((Dec '738') + (Dec '1055') - (Dec '526'))
    Capex=((Dec '868') + (Dec '346') - (Dec '630'))
    WC=(-(Dec '29') + (Dec '1254') - (Dec '797'))
}
$ttmOwnerPreAcq = $ttm.NI + $ttm.DA - $ttm.Capex - $ttm.WC

$modelValues = @{ O1=Dec '127.33'; O2=Dec '96.17'; O3=Dec '45.86'; O4=Dec '58.06'; O5=Dec '48.44' }
$modelHoldValues = @{ O1=Dec '149.71'; O2=Dec '114.35'; O3=Dec '44.10'; O4=Dec '52.63'; O5=Dec '42.54' }
$results = @()
$maxBsError = [decimal]0
foreach ($case in $cases) {
    $rows = @(Rebuild $case)
    foreach ($row in $rows) {
        $bsError = [math]::Abs($row.IC - ($row.NWC + $row.Fixed + $row.OtherNet))
        $leverageError = [math]::Abs($row.Debt - $L * $row.IC)
        if ($bsError -gt $maxBsError) { $maxBsError = $bsError }
        if ($leverageError -gt $maxBsError) { $maxBsError = $leverageError }
    }
    $old = Value $rows $false $oldExcess
    $stableOldAssets = Value-RecursiveTerminal $rows $oldExcess
    $correct = Value-RecursiveTerminal $rows $correctExcess
    $holdRows = @(Rebuild $case $true)
    $holdOld = Value $holdRows $false $oldExcess
    $holdCorrect = Value-RecursiveTerminal $holdRows $correctExcess
    $y1 = $rows[0]
    $results += [pscustomobject]@{ Id=$case.Id; Name=$case.Name; P=$case.P; Rows=$rows; Y1=$y1; Old=$old; StableOldAssets=$stableOldAssets; Correct=$correct; HoldOld=$holdOld; HoldCorrect=$holdCorrect }
}

$probSum = ($cases | ForEach-Object { $_.P } | Measure-Object -Sum).Sum
$oldWeighted = [decimal]0; $independentOldWeighted = [decimal]0; $stableWeighted = [decimal]0; $correctFiveWeighted = [decimal]0
foreach ($x in $results) {
    $oldWeighted += $x.P * $modelValues[$x.Id]
    $independentOldWeighted += $x.P * $x.Old.PerShare
    $stableWeighted += $x.P * $x.StableOldAssets.PerShare
    $correctFiveWeighted += $x.P * $x.Correct.PerShare
}

# O5 is an overlapping cross-cutting federal condition. Preserve the prior 3% evidence judgment,
# place it inside every operating outcome, and move O5's commercial-core branch to O2.
$o2 = $results | Where-Object Id -eq 'O2'
$o5 = $results | Where-Object Id -eq 'O5'
$federalLoss = $o2.Correct.PerShare - $o5.Correct.PerShare
$conditionalLoss = (Dec '0.03') * $federalLoss
$newProb = @{ O1=Dec '0.22'; O2=Dec '0.51'; O3=Dec '0.19'; O4=Dec '0.08' }
$newWeighted = [decimal]0
foreach ($x in ($results | Where-Object Id -ne 'O5')) {
    $x | Add-Member -NotePropertyName FinalPerShare -NotePropertyValue ($x.Correct.PerShare - $conditionalLoss)
    $newWeighted += $newProb[$x.Id] * $x.FinalPerShare
}

"Known decimal check: $known PASS"
"TTM | Revenue=$($ttm.Revenue) | NI=$($ttm.NI) | DA=$($ttm.DA) | Capex=$($ttm.Capex) | WC=$($ttm.WC) | OwnerCashPreAcq=$ttmOwnerPreAcq"
"Rate | Treasury=$treasury | ERP=$erp | r=$r | ProbabilitySum=$probSum"
"Capital | OpeningIC=$openIc | Debt=$openDebt | L=$(R4 $L) | OldExcess=$(R2 $oldExcess) | CorrectExcess=$(R2 $correctExcess)"
"Maximum annual balance/leverage identity error: $maxBsError"
""
"OUTCOME RECOMPUTATION"
foreach ($x in $results) {
    $termEffect = $x.StableOldAssets.PerShare - $x.Old.PerShare
    $cashEffect = $x.Correct.PerShare - $x.StableOldAssets.PerShare
    "{0} | Model={1} | IndependentOriginal={2} | StableTerminal={3} | CorrectStandalone={4} | R1={5} | R2={6}" -f $x.Id,(R2 $modelValues[$x.Id]),(R2 $x.Old.PerShare),(R2 $x.StableOldAssets.PerShare),(R2 $x.Correct.PerShare),(R2 $termEffect),(R2 $cashEffect)
    "  PreFadeHold | Model={0} | IndependentOriginal={1} | Correct={2} | CorrectMinusCentral={3}" -f (R2 $modelHoldValues[$x.Id]),(R2 $x.HoldOld.PerShare),(R2 $x.HoldCorrect.PerShare),(R2 ($x.HoldCorrect.PerShare-$x.Correct.PerShare))
    "  Terminal | IC10={0} | NetInv11={1} | DebtGrowth11={2}% vs g={3}% | GordonTV10={4} | RecursiveTV10={5} | IncrementalRONIC={6}% | TailBound/share={7}" -f (R2 $x.Correct.IC10),(R2 $x.Correct.NetInv11),(Pct $x.Correct.DebtGrowth),(Pct $g),(R2 $x.Old.TV10),(R2 $x.Correct.TV10),(Pct $x.Correct.IncrementalRonic),$x.Correct.TailBoundPerShare
    "  Period1 | Revenue={0} | OpMargin={1}% | CapexMargin={2}% | DAMargin={3}% | Tax={4}%" -f (R2 $x.Y1.Revenue),(Pct $x.Y1.OpMargin),(Pct ($x.Y1.Capex/$x.Y1.Revenue)),(Pct ($x.Y1.DA/$x.Y1.Revenue)),(Pct $x.Y1.TaxRate)
}
""
"WEIGHTED"
"ModelRoundedWeighted=$(R2 $oldWeighted) | IndependentOriginal=$(R2 $independentOldWeighted) | StableTerminal=$(R2 $stableWeighted) | CorrectFiveOutcome=$(R2 $correctFiveWeighted)"
"FederalLossO2MinusO5=$(R2 $federalLoss) | 3pctConditionalLoss=$(R2 $conditionalLoss)"
foreach ($x in ($results | Where-Object Id -ne 'O5')) {
    "Final {0} | P={1}% | Standalone={2} | FederalConditionEffect={3} | Final={4}" -f $x.Id,(Pct $newProb[$x.Id]),(R2 $x.Correct.PerShare),(R2 (-$conditionalLoss)),(R2 $x.FinalPerShare)
}
"FinalWeighted=$(R2 $newWeighted) | FourOutcomeProbabilitySum=$(($newProb.Values | Measure-Object -Sum).Sum)"
"R1WeightedEffect=$(R2 ($stableWeighted-$independentOldWeighted)) | R2WeightedEffect=$(R2 ($correctFiveWeighted-$stableWeighted)) | R3WeightedEffect=$(R2 ($newWeighted-$correctFiveWeighted)) | TotalVsIndependentOriginal=$(R2 ($newWeighted-$independentOldWeighted))"
