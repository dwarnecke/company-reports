$ErrorActionPreference = 'Stop'

# Aurora Innovation, Inc. weigh-stage calculations.
# Monetary results are USD millions unless otherwise stated.
# Probabilities and scenario operating assumptions are judgments based on the
# primary evidence identified in the weigh report; they are not market-implied.

function Pct([decimal]$value) {
    return ('{0:N1}%' -f ($value * [decimal]100))
}

# Known arithmetic test required by the analytical policy.
$known = [decimal]3 + [decimal]6 - [decimal]2
if ($known -ne [decimal]7) { throw 'Known arithmetic test failed.' }
Write-Output "Known test: 3 + 6 - 2 = $known"

$probabilities = [ordered]@{
    O1_DaaSStandard = [decimal]0.22
    O2_HybridNetwork = [decimal]0.36
    O3_RouteLimitedNiche = [decimal]0.27
    O4_FundingExit = [decimal]0.15
}

$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ($probabilitySum -ne [decimal]1) {
    throw "Probabilities sum to $probabilitySum, not 1. Revisit judgments."
}
Write-Output ''
Write-Output 'Outcome probabilities'
foreach ($item in $probabilities.GetEnumerator()) {
    Write-Output ("{0}: {1}" -f $item.Key, (Pct $item.Value))
}
Write-Output "Probability sum: $probabilitySum"

# Company-provided unit-economics anchors from the September 2026 Analyst and
# Investor Day: DaaS ~250,000 miles/year at $0.85+/mile; TaaS ~200,000
# miles/year at ~$2/mile including fuel. Truck counts below are outcome inputs.
$daaSMilesPerTruck = [decimal]250000
$daaSPricePerMile = [decimal]0.85
$taaSMilesPerTruck = [decimal]200000
$taaSPricePerMile = [decimal]2.00
$daaSRevenuePerTruck = $daaSMilesPerTruck * $daaSPricePerMile / [decimal]1000000
$taaSRevenuePerTruck = $taaSMilesPerTruck * $taaSPricePerMile / [decimal]1000000

$o1DaaSTrucks2030 = [decimal]30000
$o2DaaSTrucks2030 = [decimal]6000
$o2TaaSTrucks2030 = [decimal]500
$o3DaaSTrucks2030 = [decimal]500
$o3TaaSTrucks2030 = [decimal]500

$o1RevenueAnchor = $o1DaaSTrucks2030 * $daaSRevenuePerTruck
$o2RevenueAnchor = ($o2DaaSTrucks2030 * $daaSRevenuePerTruck) + ($o2TaaSTrucks2030 * $taaSRevenuePerTruck)
$o3RevenueAnchor = ($o3DaaSTrucks2030 * $daaSRevenuePerTruck) + ($o3TaaSTrucks2030 * $taaSRevenuePerTruck)

Write-Output ''
Write-Output 'Revenue anchors from company price/utilization assumptions'
Write-Output ("DaaS revenue/truck: {0:N3}; TaaS revenue/truck: {1:N3}" -f $daaSRevenuePerTruck, $taaSRevenuePerTruck)
Write-Output ("O1: 30,000 DaaS trucks = {0:N1}" -f $o1RevenueAnchor)
Write-Output ("O2: 6,000 DaaS + 500 TaaS trucks = {0:N1}" -f $o2RevenueAnchor)
Write-Output ("O3: 500 DaaS + 500 TaaS trucks = {0:N1}" -f $o3RevenueAnchor)

# Management's 2030 financial architecture: 60% gross margin, SG&A at 7% of
# revenue, revenue equal to 7x R&D, and capex below 1% of revenue. The following
# owner-cash margin is a derived benchmark, not adopted wholesale: a 25% tax
# rate, D&A approximately equal to maintenance capex, and 1% working-capital
# investment are explicit weigh-stage assumptions.
$grossMargin = [decimal]0.60
$sgaMargin = [decimal]0.07
$rAndDMargin = [decimal]1 / [decimal]7
$operatingMargin = $grossMargin - $sgaMargin - $rAndDMargin
$taxRate = [decimal]0.25
$netIncomeMargin = $operatingMargin * ([decimal]1 - $taxRate)
$daMargin = [decimal]0.01
$capexMargin = [decimal]0.01
$workingCapitalMargin = [decimal]0.01
$netBorrowingMargin = [decimal]0
$ownerCashMargin = $netIncomeMargin + $daMargin - $capexMargin - $workingCapitalMargin + $netBorrowingMargin

Write-Output ''
Write-Output 'O1 management-target owner-cash-margin benchmark'
Write-Output ("Operating margin: 60% - 7% - (1/7) = {0}" -f (Pct $operatingMargin))
Write-Output ("Net income margin after 25% tax: {0}" -f (Pct $netIncomeMargin))
Write-Output ("Owner cash margin after D&A 1%, capex 1%, WC 1%, borrowing 0%: {0}" -f (Pct $ownerCashMargin))

# Financing anchors. September 2026 unrestricted liquidity was $1,034m and
# management guided to about $250m of Q4 cash use. Minimum cash is a $500m
# judgment for this funding bridge. Cash deficits are scenario inputs, not
# company guidance, and only size the financing mechanism for the model stage.
$sepLiquidity = [decimal]1034
$q4CashUse = [decimal]250
$yearEndLiquidityBeforeFinancing = $sepLiquidity - $q4CashUse
$minimumCash = [decimal]500

$o1FutureDeficit = [decimal]700 + [decimal]300
$o2FutureDeficit = [decimal]800 + [decimal]600 + [decimal]300
$o3FutureDeficit = [decimal]700 * [decimal]3

$o1NewCapital = $o1FutureDeficit + $minimumCash - $yearEndLiquidityBeforeFinancing
$o2NewCapital = $o2FutureDeficit + $minimumCash - $yearEndLiquidityBeforeFinancing
$o3NewCapital = $o3FutureDeficit + $minimumCash - $yearEndLiquidityBeforeFinancing

Write-Output ''
Write-Output 'Illustrative incremental financing needs'
Write-Output "Liquidity after guided Q4 use, before financing: $yearEndLiquidityBeforeFinancing"
Write-Output "Minimum cash assumption: $minimumCash"
Write-Output "O1 financing anchor: $o1NewCapital"
Write-Output "O2 financing anchor: $o2NewCapital"
Write-Output "O3 financing anchor: $o3NewCapital"
