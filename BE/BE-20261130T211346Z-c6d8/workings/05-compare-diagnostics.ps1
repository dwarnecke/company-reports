$ErrorActionPreference = 'Stop'

# MarketScreener, Forecast Income Statement, accessed 2026-11-30. USD millions.
# Columns follow FY2027, FY2028, Q4 2026, Q4 2027, and Q1 to Q3 2028.
$estimates = [ordered]@{
    Revenue  = [decimal[]]@(7187,10595,1462,2222,2059,2354,2567)
    NI       = [decimal[]]@(1498,2197,317.6,537,389.2,478.6,580.8)
    EBIT     = [decimal[]]@(1627,2651,304.3,547.6,459.3,565,683.2)
    Pretax   = [decimal[]]@(1626,2574,304.9,556.3,468.6,576.4,697.8)
    Interest = [decimal[]]@(33.4,45.14,7.9,7.2,7.9,8,8.05)
}
$publishedFY2027Quarters = @{
    Revenue = [decimal[]]@(1448,1753,1962,2222)
    NI      = [decimal[]]@(284.3,355.4,429.6,537)
}
$quotedFYNet = [decimal[]]@(830.7,1498,2197)
$quotedFYEps = [decimal[]]@(2.664,4.663,6.737)

# C1: Quanta's repeat purchasing across sites, without adding undated contract value to sales.
$repeatDeploymentTransfer = [decimal]0.05
$goingConcernIds = @('A','B','C','D')

# Analyst method diagnostics, keeping Refute's weights and discount rate.
$standardHorizon = 10
$shortExplicitHorizon = 5
$noMoatFadeYears = 1
$morningstarReprintValue = [decimal]102

. (Join-Path $PSScriptRoot '04-refute-rebuild.ps1') | Out-Null

if ([decimal]121/(Discount-Factor ([decimal]0.10) 2) -ne [decimal]100) {
    throw 'Independent discount factor test failed.'
}

function Get-RebasedEstimate([decimal[]]$data) {
    $q4Inferred = $data[1]-(Sum-Decimal $data[4..6])
    return [decimal[]]@(
        ($data[0]-$data[3]/3+$data[2]/3),
        ($data[1]-$q4Inferred/3+$data[3]/3),
        $q4Inferred
    )
}

if ((Get-RebasedEstimate ([decimal[]]@(12,12,3,3,3,3,3)))[1] -ne [decimal]12) {
    throw 'A flat quarterly series should rebase to its original annual total.'
}
$rebased = [ordered]@{}
foreach ($metric in $estimates.Keys) {
    $rebased[$metric] = Get-RebasedEstimate $estimates[$metric]
}

$compareWeights = [ordered]@{}
foreach ($id in $probability.Keys) { $compareWeights[$id] = $probability[$id] }
$compareWeights.A += $repeatDeploymentTransfer
$compareWeights.B -= $repeatDeploymentTransfer
if ((Sum-Decimal $compareWeights.Values) -ne [decimal]1 -or $compareWeights.B -lt 0) {
    throw 'Revised probabilities must be nonnegative and add to one.'
}

function Get-WeightedFinancials($weights,[int]$period) {
    $operatingProbability = [decimal]0
    $revenue = [decimal]0
    $earnings = [decimal]0
    foreach ($id in $goingConcernIds) {
        $row = $corrected[$id].Rows[$period-1]
        $operatingProbability += $weights[$id]
        $revenue += $weights[$id]*$row.Revenue
        $earnings += $weights[$id]*$row.NI
    }
    [pscustomobject]@{
        RevenueContribution=$revenue; EarningsContribution=$earnings
        Revenue=$revenue/$operatingProbability; NI=$earnings/$operatingProbability
        EPS=$earnings/$operatingProbability/$commonShares
    }
}

function Get-ConsensusGap([int]$period,[string]$id) {
    $i = $period-1
    $row = $corrected[$id].Rows[$i]
    $gap = $rebased.NI[$i]-$row.NI
    $scale = ($rebased.Revenue[$i]-$row.Revenue)*$row.NI/$row.Revenue
    $otherNonOperating = $rebased.Pretax[$i]-$rebased.EBIT[$i]+$rebased.Interest[$i]
    [pscustomobject]@{
        Gap=$gap; Scale=$scale; Residual=$gap-$scale
        OtherNonOperatingBeforeTax=$otherNonOperating
        InterestGapBeforeTax=$row.Interest-$rebased.Interest[$i]
    }
}

function Get-UnleveredValue([string]$id,[int]$horizon) {
    # Switch to cash available to all capital providers at the held rate. The claim
    # deduction converts enterprise value to the same common equity denominator.
    $rowSet = $corrected[$id].Rows
    $g = [decimal]$drivers[$id].G
    $taxBalances = @{ Legacy=$openingLosses[0]; Limited=$openingLosses[1]; Credits=$creditPool }
    $pv = [decimal]0
    foreach ($n in 1..$horizon) {
        $row = $rowSet[$n-1]
        $unleveredTax = Estimate-Tax $row.EBIT $taxBalances $n
        $netInvestment = $row.Capex-$row.DA+$row.WcUse+$row.JV
        $pv += ($row.EBIT-$unleveredTax-$netInvestment)/(Discount-Factor $baseRate $n)
    }
    $nopat = $rowSet[$horizon-1].EBIT*(1+$g)*(1-$steadyTax)
    $terminalCash = $nopat-($g/$baseRate)*$nopat
    $terminalPV = $terminalCash/($baseRate-$g)/(Discount-Factor $baseRate $horizon)
    return [math]::Max([decimal]0,($pv+$terminalPV+$startExcess-$fundedPrincipal-$noncontrolling)/$commonShares)
}

function Get-WeightedValue($weights,$values) {
    $weighted = [decimal]0
    foreach ($id in $weights.Keys) { $weighted += $weights[$id]*$values[$id] }
    return $weighted
}

$refuteValues = [ordered]@{}
foreach ($id in $probability.Keys) { $refuteValues[$id] = $corrected[$id].Price }
$refuteFairValue = Get-WeightedValue $probability $refuteValues
$compareFairValue = Get-WeightedValue $compareWeights $refuteValues

'Calendar and earnings diagnostics'
for ($p=1; $p -le 2; $p++) {
    $i = $p-1
    $refuteFinancials = Get-WeightedFinancials $probability $p
    $compareFinancials = Get-WeightedFinancials $compareWeights $p
    'P{0} consensus sales {1:0.000} | NI {2:0.000} | fixed-share EPS {3:0.0000} | EBIT {4:0.000} | pretax {5:0.000} | interest {6:0.000}' -f $p,$rebased.Revenue[$i],$rebased.NI[$i],($rebased.NI[$i]/$commonShares),$rebased.EBIT[$i],$rebased.Pretax[$i],$rebased.Interest[$i]
    '  Refute A-D weighted contribution: sales {0:0.000}, NI {1:0.000}, EPS {2:0.0000} | conditional: sales {3:0.000}, NI {4:0.000}, EPS {5:0.0000}' -f $refuteFinancials.RevenueContribution,$refuteFinancials.EarningsContribution,($refuteFinancials.EarningsContribution/$commonShares),$refuteFinancials.Revenue,$refuteFinancials.NI,$refuteFinancials.EPS
    '  Compare A-D weighted contribution: sales {0:0.000}, NI {1:0.000}, EPS {2:0.0000} | conditional: sales {3:0.000}, NI {4:0.000}, EPS {5:0.0000}' -f $compareFinancials.RevenueContribution,$compareFinancials.EarningsContribution,($compareFinancials.EarningsContribution/$commonShares),$compareFinancials.Revenue,$compareFinancials.NI,$compareFinancials.EPS
    foreach ($id in @('B','A')) {
        $row = $corrected[$id].Rows[$i]
        $gap = Get-ConsensusGap $p $id
        '  {0} sales {1:0.000}, NI {2:0.000}, EPS {3:0.0000}, capex {4:0.000}, NI margin {5:0.00%}; gap {6:0.000}, scale {7:0.000}, combined basis/margin {8:0.000}; estimated pretax other non-op {9:0.000}, pretax financing-interest gap {10:0.000}' -f $id,$row.Revenue,$row.NI,($row.NI/$commonShares),$row.Capex,($row.NI/$row.Revenue),$gap.Gap,$gap.Scale,$gap.Residual,$gap.OtherNonOperatingBeforeTax,$gap.InterestGapBeforeTax
    }
}
foreach ($metric in @('Revenue','NI')) {
    $q = $publishedFY2027Quarters[$metric]
    $quarterTotal = Sum-Decimal $q
    $quarterOnlyP1 = $quarterTotal+$estimates[$metric][2]/3-$q[3]/3
    '{0}: FY27 quarter sum {1:0.000}, fiscal mean {2:0.000}, quarterly-only P1 {3:0.000}, implied Q4 2028 {4:0.000}' -f $metric,$quarterTotal,$estimates[$metric][0],$quarterOnlyP1,$rebased[$metric][2]
}
'FY26–28 implied NI/EPS quotients (millions): {0:0.000}, {1:0.000}, {2:0.000}' -f ($quotedFYNet[0]/$quotedFYEps[0]),($quotedFYNet[1]/$quotedFYEps[1]),($quotedFYNet[2]/$quotedFYEps[2])

'Probability correction and complete sensitivities for reweighted outcomes'
foreach ($id in @('A','B')) {
    $d = $drivers[$id]
    $anchor = $freezeAfter[$id]
    if ($id -eq 'A') { $anchor = $auditedAFadeYear }
    $minus = Rebuild-Path $d ($baseRate-[decimal]0.01) 0 0 $false $true
    $plus = Rebuild-Path $d ($baseRate+[decimal]0.01) 0 0 $false $true
    $noLoans = Rebuild-Path $d $baseRate 0 0 $true $true
    $freeze = Rebuild-Path $d $baseRate 0 $anchor $false $true
    '{0} odds {1:0.00} -> {2:0.00}, value {3:0.000000}; minus 100 {4:0.0000}, plus 100 {5:0.0000}, no new borrowing {6:0.0000}, freeze P{7} {8:0.0000}' -f $id,$probability[$id],$compareWeights[$id],$refuteValues[$id],$minus.Price,$plus.Price,$noLoans.Price,$anchor,$freeze.Price
}
'Refute {0:0.000000} | Compare {1:0.000000} | C1 effect {2:+0.000000;-0.000000;0.000000}' -f $refuteFairValue,$compareFairValue,($compareFairValue-$refuteFairValue)

'Morningstar convention diagnostics using Refute paths and original weights'
$previous = $refuteFairValue
foreach ($horizon in @($standardHorizon,$shortExplicitHorizon,($shortExplicitHorizon+$noMoatFadeYears))) {
    $firmValues = [ordered]@{ E=$refuteValues.E }
    foreach ($id in $goingConcernIds) { $firmValues[$id] = Get-UnleveredValue $id $horizon }
    $value = Get-WeightedValue $probability $firmValues
    'Firm cash through P{0}: {1:0.0000}, step effect {2:+0.0000;-0.0000;0.0000}; difference to $102 reprint {3:+0.0000;-0.0000;0.0000}' -f $horizon,$value,($value-$previous),($morningstarReprintValue-$value)
    $previous = $value
}
