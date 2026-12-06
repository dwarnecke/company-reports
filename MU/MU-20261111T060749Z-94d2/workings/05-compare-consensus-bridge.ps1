# Micron Technology (MU) compare-stage calculations
# Units: USD millions except per-share values, EPS, rates, and shares (millions).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

# Load the Refute-stage corrected schedules and assumptions. Suppress its audit output.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

$corrected = $stages.Interest
$ids = @('O1','O2','O3','O4','O5')

# QDD Research consensus observed 2026-11-10. It reports fiscal-year normalized
# basic EPS. Revenue is reported in USD millions. Net income below is derived by
# rebasing EPS to this run's fixed diluted share count of 1,150 million.
$consensus = [ordered]@{
    FY2027Revenue = [decimal]276194
    FY2028Revenue = [decimal]321250
    FY2029Revenue = [decimal]312216
    FY2027EPS = [decimal]173.76
    FY2028EPS = [decimal]206.08
    FY2029EPS = [decimal]204.20
}

# The model's P1 construction contains the last 22/91 of FQ1, the next three
# quarters, and 69/91 of the following FQ1. With only annual outside consensus
# available, allocate each fiscal-year estimate evenly over its four quarters.
$currentFYWeight = [decimal]3/[decimal]4 + ([decimal]22/[decimal]91)/[decimal]4
$nextFYWeight = ([decimal]69/[decimal]91)/[decimal]4
if ($currentFYWeight + $nextFYWeight -ne [decimal]1) { throw 'Consensus weights do not sum to one' }

$consensusP1Revenue = $currentFYWeight*$consensus.FY2027Revenue + $nextFYWeight*$consensus.FY2028Revenue
$consensusP2Revenue = $currentFYWeight*$consensus.FY2028Revenue + $nextFYWeight*$consensus.FY2029Revenue
$consensusP1EPS = $currentFYWeight*$consensus.FY2027EPS + $nextFYWeight*$consensus.FY2028EPS
$consensusP2EPS = $currentFYWeight*$consensus.FY2028EPS + $nextFYWeight*$consensus.FY2029EPS
$consensusP1NI = $consensusP1EPS*$shares
$consensusP2NI = $consensusP2EPS*$shares

$comparisonRows = @()
foreach ($period in 1..2) {
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    $weightedSBC = [decimal]0
    foreach ($id in $ids) {
        $probability = $scenarios[$id].Probability
        $row = $corrected.Set[$id].Rows[$period-1]
        $weightedRevenue += $probability*$row.Revenue
        $weightedNI += $probability*$row.NI
        $weightedSBC += $probability*$row.Revenue*$scenarios[$id].SBC[$period-1]
    }
    $o3 = $corrected.Set.O3.Rows[$period-1]
    $o3SBC = $o3.Revenue*$scenarios.O3.SBC[$period-1]
    $outsideRevenue = if ($period -eq 1) {$consensusP1Revenue} else {$consensusP2Revenue}
    $outsideNI = if ($period -eq 1) {$consensusP1NI} else {$consensusP2NI}
    $outsideEPS = if ($period -eq 1) {$consensusP1EPS} else {$consensusP2EPS}
    $comparisonRows += [pscustomobject]@{Period=$period;Series='Outside consensus';Revenue=$outsideRevenue;NI=$outsideNI;EPS=$outsideEPS;SBC=[decimal]0}
    $comparisonRows += [pscustomobject]@{Period=$period;Series='Probability-weighted model';Revenue=$weightedRevenue;NI=$weightedNI;EPS=$weightedNI/$shares;SBC=$weightedSBC}
    $comparisonRows += [pscustomobject]@{Period=$period;Series='O3 Managed Reversion';Revenue=$o3.Revenue;NI=$o3.NI;EPS=$o3.NI/$shares;SBC=$o3SBC}
}

# Gap is outside consensus less O3. QDD does not publish an adjustment bridge
# from normalized basic EPS to GAAP attributable net income, so basis is not
# separately computable. For an exact arithmetic identity, no dollars are
# assigned to basis and the margin residual necessarily includes any unknown
# normalization-basis difference. Scale holds O3's net margin constant.
$gapRows = @()
foreach ($period in 1..2) {
    $outside = $comparisonRows | Where-Object {$_.Period -eq $period -and $_.Series -eq 'Outside consensus'}
    $o3 = $comparisonRows | Where-Object {$_.Period -eq $period -and $_.Series -eq 'O3 Managed Reversion'}
    $gap = $outside.NI - $o3.NI
    $basisAssigned = [decimal]0
    $scale = ($outside.Revenue - $o3.Revenue)*($o3.NI/$o3.Revenue)
    $marginResidual = $gap - $basisAssigned - $scale
    if ($gap -ne $basisAssigned + $scale + $marginResidual) { throw "Gap identity failed for period $period" }
    $gapRows += [pscustomobject]@{Period=$period;Gap=$gap;BasisAssigned=$basisAssigned;Scale=$scale;MarginResidual=$marginResidual;O3NetMargin=$o3.NI/$o3.Revenue}
}

function Discount-Factor([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    foreach ($n in 1..$period) { $factor *= ([decimal]1+$rate) }
    return $factor
}

function Revalue-AtRate([decimal]$newRate) {
    $weightedValue = [decimal]0
    $outcomes = @()
    foreach ($id in $ids) {
        $result = $corrected.Set[$id]
        $explicitPV = [decimal]0
        foreach ($row in $result.Rows) {
            $explicitPV += $row.OCF/(Discount-Factor $newRate $row.Period)
        }
        $terminalPV = [decimal]0
        if ($result.PVTerminal -ne 0) {
            # Recover the terminal owner-cash flow from the corrected valuation,
            # then change only the discount convention.
            $terminalOwnerCash = $result.PVTerminal*($r-$terminalG)*(Discount-Factor $r 10)
            $terminalPV = ($terminalOwnerCash/($newRate-$terminalG))/(Discount-Factor $newRate 10)
        }
        $unfloored = $explicitPV+$terminalPV+[decimal]53633+$valuationDateStub
        $perShare = (MaxD ([decimal]0) $unfloored)/$shares
        $weightedValue += $scenarios[$id].Probability*$perShare
        $outcomes += [pscustomobject]@{Outcome=$id;PerShare=$perShare}
    }
    return [pscustomobject]@{Rate=$newRate;Weighted=$weightedValue;Outcomes=$outcomes}
}

$redditRate = Revalue-AtRate ([decimal]0.109)
$ubsRate = Revalue-AtRate ([decimal]0.136)
$fundamentalyticsRate = Revalue-AtRate ([decimal]0.085)

function Revalue-AtTerminalGrowth([decimal]$newGrowth) {
    $weightedValue = [decimal]0
    $outcomes = @()
    foreach ($id in $ids) {
        $result = $corrected.Set[$id]
        $terminalPV = [decimal]0
        if ($result.PVTerminal -ne 0) {
            $s = $scenarios[$id]
            $y10 = $result.Rows[9]
            $terminalRevenue = $y10.Revenue*([decimal]1+$newGrowth)
            $grossMargin = $y10.GrossProfit/$y10.Revenue
            $opIncome = $terminalRevenue*($grossMargin-$s.Opex[9])
            $interest = $y10.Debt*$s.Interest[9]
            $pretax = $opIncome-$interest
            $tax = MaxD ([decimal]0) ($pretax*$s.Tax[9])
            $ni = $pretax-$tax
            $da = $terminalRevenue*$s.DA[9]
            $capex = $terminalRevenue*$s.Capex[9]
            $ar = $terminalRevenue*$s.AR[9]
            $inv = $terminalRevenue*$s.Inventory[9]
            $oca = $terminalRevenue*$s.OtherCA[9]
            $ap = $terminalRevenue*$s.AP[9]
            $ocl = $terminalRevenue*$s.OtherCL[9]
            $dep = $terminalRevenue*$s.Deposits[9]
            $wc = ($ar+$inv+$oca-$ap-$ocl)-($y10.AR+$y10.Inventory+$y10.OtherCA-$y10.AP-$y10.OtherCL)
            $other = -($dep-$y10.Deposits)
            $investment = $capex-$da+$wc+$other
            $borrow = $L*$investment
            $terminalOwnerCash = $ni+$da-$capex-$wc-$other+$borrow
            $terminalPV = ($terminalOwnerCash/($r-$newGrowth))/(Discount-Factor $r 10)
        }
        $unfloored = $result.PVExplicit+$terminalPV+[decimal]53633+$valuationDateStub
        $perShare = (MaxD ([decimal]0) $unfloored)/$shares
        $weightedValue += $scenarios[$id].Probability*$perShare
        $outcomes += [pscustomobject]@{Outcome=$id;PerShare=$perShare}
    }
    return [pscustomobject]@{Growth=$newGrowth;Weighted=$weightedValue;Outcomes=$outcomes}
}

$fundamentalyticsGrowth = Revalue-AtTerminalGrowth ([decimal]0.025)
$fundamentalyticsSharesWeighted = $corrected.Weighted*$shares/[decimal]1131
$fundamentalyticsExcessWeighted = $corrected.Weighted+([decimal]38300-[decimal]53633)/$shares

# Morningstar's no-moat convention is represented only as a terminal diagnostic:
# any terminal return on new capital above r is reduced to r by raising required
# terminal reinvestment. This does not import Morningstar's operating forecasts.
$noMoatWeightedEffect = [decimal]0
$noMoatRows = @()
foreach ($id in $ids) {
    $result = $corrected.Set[$id]
    $effect = [decimal]0
    if ($result.TerminalNOPAT -gt 0 -and $result.TerminalInvestment -gt 0) {
        $ronic = $terminalG/($result.TerminalInvestment/$result.TerminalNOPAT)
        if ($ronic -gt $r) {
            $requiredInvestment = $result.TerminalNOPAT*$terminalG/$r
            $ownerCashReduction = ($requiredInvestment-$result.TerminalInvestment)*([decimal]1-$L)
            $effect = -($ownerCashReduction/($r-$terminalG))/(Discount-Factor $r 10)/$shares
        }
    }
    $noMoatWeightedEffect += $scenarios[$id].Probability*$effect
    $noMoatRows += [pscustomobject]@{Outcome=$id;Effect=$effect}
}

Write-Output "Consensus annual-to-rolling weights: currentFY=$currentFYWeight nextFY=$nextFYWeight sum=$($currentFYWeight+$nextFYWeight)"
Write-Output 'Consensus and model comparison'
$comparisonRows | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
Write-Output 'Consensus less O3 gap decomposition'
$gapRows | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
Write-Output "Corrected weighted value=$($corrected.Weighted)"
Write-Output "Reddit 10.9% rate weighted=$($redditRate.Weighted) effect=$($redditRate.Weighted-$corrected.Weighted)"
$redditRate.Outcomes | ForEach-Object {
    [pscustomobject]@{Outcome=$_.Outcome;ValueAt109=$_.PerShare;Effect=$_.PerShare-$corrected.Set[$_.Outcome].PerShare}
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output "UBS 13.6% rate weighted=$($ubsRate.Weighted) effect=$($ubsRate.Weighted-$corrected.Weighted)"
$ubsRate.Outcomes | ForEach-Object {
    [pscustomobject]@{Outcome=$_.Outcome;ValueAt136=$_.PerShare;Effect=$_.PerShare-$corrected.Set[$_.Outcome].PerShare}
} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output "Fundamentalytics 8.5% rate weighted=$($fundamentalyticsRate.Weighted) effect=$($fundamentalyticsRate.Weighted-$corrected.Weighted)"
Write-Output "Fundamentalytics 2.5% terminal growth weighted=$($fundamentalyticsGrowth.Weighted) effect=$($fundamentalyticsGrowth.Weighted-$corrected.Weighted)"
Write-Output "Fundamentalytics 1,131m shares weighted=$fundamentalyticsSharesWeighted effect=$($fundamentalyticsSharesWeighted-$corrected.Weighted)"
Write-Output "Fundamentalytics 38.3bn excess/net cash weighted=$fundamentalyticsExcessWeighted effect=$($fundamentalyticsExcessWeighted-$corrected.Weighted)"
Write-Output "Morningstar no-moat terminal diagnostic weighted effect=$noMoatWeightedEffect value=$($corrected.Weighted+$noMoatWeightedEffect)"
$noMoatRows | Format-Table -AutoSize | Out-String -Width 160 | Write-Output
