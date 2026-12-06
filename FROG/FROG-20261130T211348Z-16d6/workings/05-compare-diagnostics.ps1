$ErrorActionPreference = 'Stop'

# USD millions and millions of shares. MarketScreener projected income statements.
$quarterRevenue = [decimal[]]@(184.6,188.5,197.9,210.5,218.6,224.8,234.8,247.2)
$quarterIncome = [decimal[]]@(-7.191,-4.998,-5.029,-3.103,-6.036,4.9,4.5,5.9)
$annualRevenue = [decimal[]]@(681.5,819.2,973.1)
$annualIncome = [decimal[]]@(-12.65,-12.51,21.87)
[decimal]$nineMonthRevenue = 496.919
[decimal]$nineMonthIncome = -5.879
[decimal]$decemberAnnualShare = 0.09

# Published conventions tested only as diagnostics.
[decimal]$simplyRate = 0.0859
[decimal]$simplyTerminalValue = 17300
[decimal]$simplyYearTenFlow = 780.6
[decimal]$filedBasicShares = 124.622515
[decimal]$septemberLiquidity = 880.888
[decimal]$sikuliShares = 131
[decimal]$stockrowRate = 0.09
[decimal]$stockrowGrowth = 0.025
[decimal]$stockrowShares = 121.91
[int]$shortHorizon = 5
[decimal]$viRate = 0.079
[decimal]$viGrowth = 0.04
[decimal]$atlasTreasury = 0.0493
[decimal]$atlasDisplayedBeta = 1.31
[decimal]$atlasPremium = 0.05
[decimal]$atlasRateIncrement = 0.0025
[decimal]$atlasGrowth = 0.025

$auditOutput = . (Join-Path $PSScriptRoot '04-refute-audit.ps1')

function December([decimal]$QuarterAmount) { $QuarterAmount / 3 }
if ((December 90) -ne 30 -or (DiscountFactors ([decimal]0.1) 2)[2] -ne [decimal]1.21) {
    throw 'Known arithmetic check failed'
}

function Write-Consensus([decimal]$Revenue, [decimal]$Income, [string]$Label) {
    '{0} | {1:F6} | {2:F6} | {3:F7}' -f $Label,$Revenue,$Income,($Income/$shares)
}

# E supplies a recovery only. D follows A until a modeled closing in P5.
[decimal]$modeledWeight = 1 - $weights.E
$allRevenue = [decimal[]]@(
    ((December $quarterRevenue[0]) + (Total $quarterRevenue[1..3]) + 2*(December $quarterRevenue[4])),
    ((December $quarterRevenue[4]) + (Total $quarterRevenue[5..7]) + 2*(December ($annualRevenue[2] - (Total $quarterRevenue[5..7]))))
)
$allIncome = [decimal[]]@(
    ((December $quarterIncome[0]) + (Total $quarterIncome[1..3]) + 2*(December $quarterIncome[4])),
    ((December $quarterIncome[4]) + (Total $quarterIncome[5..7]) + 2*(December ($annualIncome[2] - (Total $quarterIncome[5..7]))))
)
'P | Series | Revenue | Net income | EPS'
for ($i = 0; $i -lt 2; $i++) {
    Write-Consensus $allRevenue[$i] $allIncome[$i] "P$($i+1) | Quarterly-aligned consensus"
    $anchor = $fixed.A.Rows[$i]
    [decimal]$weightedRevenue = $weights.D * $anchor.Revenue
    [decimal]$weightedIncome = $weights.D * $anchor.NI
    foreach ($id in @('A','B','C')) {
        $row = $fixed[$id].Rows[$i]
        $weightedRevenue += $weights[$id] * $row.Revenue
        $weightedIncome += $weights[$id] * $row.NI
    }
    Write-Consensus $weightedRevenue $weightedIncome "P$($i+1) | A-D weighted contributions"
    Write-Consensus ($weightedRevenue/$modeledWeight) ($weightedIncome/$modeledWeight) "P$($i+1) | Model conditional on A-D"
    Write-Consensus $anchor.Revenue $anchor.NI "P$($i+1) | Repository Anchor"
    [decimal]$gap = $allIncome[$i] - $anchor.NI
    [decimal]$scale = ($allRevenue[$i] - $anchor.Revenue)*$anchor.NI/$anchor.Revenue
    'P{0} | Gap {1:F6} | Scale {2:F6} | Basis + margin {3:F6}' -f ($i+1),$gap,$scale,($gap-$scale)
}
[decimal]$annualRemaining = 1 - $decemberAnnualShare
Write-Consensus ((December ($annualRevenue[0]-$nineMonthRevenue))+$annualRemaining*$annualRevenue[1]) `
    ((December ($annualIncome[0]-$nineMonthIncome))+$annualRemaining*$annualIncome[1]) 'P1 | Annual consensus alternative'
Write-Consensus ($decemberAnnualShare*$annualRevenue[1]+$annualRemaining*$annualRevenue[2]) `
    ($decemberAnnualShare*$annualIncome[1]+$annualRemaining*$annualIncome[2]) 'P2 | Annual consensus alternative'
'Q4 2028 residual | Revenue {0:F6} | Net income {1:F6}' -f `
    ($annualRevenue[2]-(Total $quarterRevenue[5..7])),($annualIncome[2]-(Total $quarterIncome[5..7]))
'Calendar 2027 quarterly sum | Revenue {0:F6} | Net income {1:F6}' -f `
    (Total $quarterRevenue[1..4]),(Total $quarterIncome[1..4])

function Weighted-Equity($Results) {
    [decimal]$weighted = 0
    foreach ($id in $weights.Keys) { $weighted += $weights[$id] * $Results[$id].Value }
    $weighted
}

function With-PublishedGrowth([decimal]$Rate, [decimal]$Growth) {
    $existing = @{}
    try {
        foreach ($id in $outcomes.Keys) { $existing[$id] = $outcomes[$id].G; $outcomes[$id].G = $Growth }
        AuditValue $Rate $false $true $true $leverage
    } finally {
        foreach ($id in $existing.Keys) { $outcomes[$id].G = $existing[$id] }
    }
}

function With-NoMoat {
    $existing = @{}
    try {
        foreach ($id in @('A','B')) { $existing[$id] = $outcomes[$id].MoatReturn; $outcomes[$id].MoatReturn = [decimal]0 }
        AuditValue $riskRate $false $true $true $leverage
    } finally {
        foreach ($id in $existing.Keys) { $outcomes[$id].MoatReturn = $existing[$id] }
    }
}

function Memo-CompensationPV($Results, [decimal]$Rate, [decimal]$Growth) {
    $factors = DiscountFactors $Rate 10
    [decimal]$weighted = 0
    foreach ($id in @('A','B','C')) {
        [decimal]$pv = 0
        foreach ($row in $Results[$id].Rows) { $pv += $row.SBC / $factors[$row.Period] }
        $pv += $Results[$id].Rows[9].SBC*(1+$Growth)/($Rate-$Growth)/$factors[10]
        $weight = $weights[$id]
        # D contains all of A's standalone cash through closing and in buyer value.
        if ($id -eq 'A') { $weight += $weights.D }
        $weighted += $pv*$weight
    }
    $weighted / $shares
}

function Short-StandaloneValue($Case, $Path, [int]$Horizon, [decimal]$Rate, [decimal]$Growth) {
    $last = $Path.Rows[$Horizon-1]
    $factors = DiscountFactors $Rate 60
    $revenueRecord = [System.Collections.Generic.List[decimal]]::new()
    # Four-year rolling test, with FY2026 revenue below the jurisdiction threshold.
    $revenueRecord.Add($q4Sales + $nineMonthRevenue)
    [decimal]$pv = 0
    foreach ($row in $Path.Rows[0..($Horizon-1)]) {
        $pv += $row.PresentValue
        $revenueRecord.Add($row.Fiscal)
    }
    [decimal]$sales = $last.Revenue*(1+$Growth)
    [decimal]$ebit = $last.EBIT*(1+$Growth)
    $normalizedTax = (LocalTax $sales $ebit $Case.ForeignFloor $effectiveAfterTopUp 0 0).Tax
    $nopat = $ebit-$normalizedTax
    $investment = $nopat*$Growth/$Path.R
    $pv += ($nopat-$investment)/($Rate-$Growth)/$factors[$Horizon]

    [decimal]$israelLeft = $last.TaxIsraelLeft
    [decimal]$stateLeft = $last.TaxStateLeft
    for ($yr = $Horizon+1; $yr -le 60; $yr++) {
        $israelRate = IsraelsRate $true $revenueRecord
        if ($israelLeft -eq 0 -and $stateLeft -eq 0 -and $israelRate -eq $effectiveAfterTopUp) { break }
        if ($yr+2026 -gt 2044) { $stateLeft = 0 }
        $fullTax = (LocalTax $sales $ebit $Case.ForeignFloor $effectiveAfterTopUp 0 0).Tax
        $tempTax = LocalTax $sales $ebit $Case.ForeignFloor $israelRate $stateLeft $israelLeft
        $pv += ($fullTax-$tempTax.Tax)/$factors[$yr]
        $stateLeft -= $tempTax.State
        $israelLeft -= $tempTax.Israel
        $revenueRecord.Add($sales)
        $sales *= 1+$Growth
        $ebit *= 1+$Growth
    }
    [pscustomobject]@{ Value=[math]::Max(($pv+$excessAssets)/$shares,[decimal]0); Nopat=$nopat }
}

function Write-Bridge([string]$Label, [decimal]$From, [decimal]$To) {
    '{0} | effect {1:+0.000000;-0.000000;0.000000} | endpoint {2:F6}' -f $Label,($To-$From),$To
}

function Short-WeightedValue($Results, [decimal]$Rate, [Nullable[decimal]]$PublishedGrowth) {
    # These two outcomes already settle in P5. D's buyer economics are retained.
    [decimal]$weighted = $weights.D*$Results.D.Value + $weights.E*$Results.E.Value
    foreach ($id in @('A','B','C')) {
        $growth = [decimal]$outcomes[$id].G
        if ($null -ne $PublishedGrowth) { $growth = [decimal]$PublishedGrowth }
        $short = Short-StandaloneValue $outcomes[$id] $Results[$id] $shortHorizon $Rate $growth
        $weighted += $short.Value*$weights[$id]
    }
    $weighted
}

$base = Weighted-Equity $fixed
'Corrected weighted value {0:F9}' -f $base
$swDiscount = Weighted-Equity (AuditValue $simplyRate $false $true $true $leverage)
# This inverts the vendor's published Gordon terminal value, with no market price.
$swGrowth = ($simplyTerminalValue*$simplyRate-$simplyYearTenFlow)/($simplyTerminalValue+$simplyYearTenFlow)
$swPath = With-PublishedGrowth $simplyRate $swGrowth
$swRateAndGrowth = Weighted-Equity $swPath
$swSbcBefore = $swRateAndGrowth + (Memo-CompensationPV $swPath $simplyRate $swGrowth)
'Vendor Gordon growth, derived from rounded outputs: {0:P5}' -f $swGrowth
Write-Bridge 'Simply Wall St / discount rate' $base $swDiscount
Write-Bridge 'Simply Wall St / Gordon growth' $swDiscount $swRateAndGrowth
Write-Bridge 'Simply Wall St / memo SBC addback' $swRateAndGrowth $swSbcBefore
Write-Bridge 'Simply Wall St / filed basic denominator proxy' $swSbcBefore ($swSbcBefore*$shares/$filedBasicShares)
Write-Bridge 'Morningstar / terminal return at cost of equity' $base (Weighted-Equity (With-NoMoat))

$roundedCashAdjustment = ($septemberLiquidity-$excessAssets)*$modeledWeight
$sikuliDenominator = $base*$shares/$sikuliShares
Write-Bridge 'Sikuli / denominator' $base $sikuliDenominator
Write-Bridge 'Sikuli / September cash scope' $sikuliDenominator ($sikuliDenominator+$roundedCashAdjustment/$sikuliShares)

$stockrowDiscount = Weighted-Equity (AuditValue $stockrowRate $false $true $true $leverage)
$stockrowRateAndGrowth = Weighted-Equity (With-PublishedGrowth $stockrowRate $stockrowGrowth)
$stockrowCash = $stockrowRateAndGrowth+$roundedCashAdjustment/$shares
Write-Bridge 'stockrow / discount rate' $base $stockrowDiscount
Write-Bridge 'stockrow / Gordon growth' $stockrowDiscount $stockrowRateAndGrowth
Write-Bridge 'stockrow / September cash scope' $stockrowRateAndGrowth $stockrowCash
Write-Bridge 'stockrow / shares' $stockrowCash ($stockrowCash*$shares/$stockrowShares)

$shortValue = Short-WeightedValue $fixed $riskRate $null
$shortAtViRate = Short-WeightedValue (AuditValue $viRate $false $true $true $leverage) $viRate $null
$shortAtViRateAndGrowth = Short-WeightedValue (With-PublishedGrowth $viRate $viGrowth) $viRate $viGrowth
Write-Bridge 'ValueInvesting.io / five-year standalone horizon' $base $shortValue
Write-Bridge 'ValueInvesting.io / selected discount rate' $shortValue $shortAtViRate
Write-Bridge 'ValueInvesting.io / selected Gordon growth' $shortAtViRate $shortAtViRateAndGrowth

$atlasBeta = (2*$atlasDisplayedBeta+1)/3
$atlasRawRate = $atlasTreasury + $atlasPremium*$atlasBeta
# At the stated U.S. inputs, the rounded rate falls within the published corridor.
$atlasRate = [decimal]::Round($atlasRawRate/$atlasRateIncrement,0)*$atlasRateIncrement
$atlasAtRate = Weighted-Equity (AuditValue $atlasRate $false $true $true $leverage)
$atlasAtRateAndGrowth = Weighted-Equity (With-PublishedGrowth $atlasRate $atlasGrowth)
'ATLAS rate proxy: {0:P2}' -f $atlasRate
Write-Bridge 'ATLAS / beta and equity premium convention' $base $atlasAtRate
Write-Bridge 'ATLAS / Gordon growth' $atlasAtRate $atlasAtRateAndGrowth

if ((Weighted-Equity (AuditValue $riskRate $false $true $true $leverage)) -ne $base) {
    throw 'Diagnostics changed the corrected valuation'
}
