$ErrorActionPreference = 'Stop'

# USD millions except India items (INR crore), rates, and share data.
$reportedRevenue = @(5802.3,4486.8,4246.1,3467.4,2814.9)
$reportedEbit = @(1144.3,555.6,506.5,-1628.3,-2729.5)
$filedEbitda = @(1406.8,978,902.6,842.7,-53.5)
$oldRevenue = @(3399.5,2614.9,2274.8)
$oldProfit = @(536,383.8,399.9)
$earlyRevenue = @(1058.7,1051.6)
$earlyProfit = @(245.2,289.0)
$industryData = @(@(46.6,44.4),@(61.8,55.8),@(74.806,68.825),@(74.806,69.4))
$fy20Revenue = [decimal]4642.1
$fy24UnitEconomics = [ordered]@{ CostOfSales = 2597.2; GrossProfit = 1648.9; SellingAndAdmin = 644.6; ResearchAndDevelopment = 278; Restructuring = 219.8 }
$nufarmHistoricalClosing = @(5.00,2.29,3.27)
$companyRevenueAnchor = [decimal]3889.3 + [decimal]1709.7 - [decimal]2803.2 + [decimal]639
$currentMarket = [decimal]70000
$marketTrend = [decimal]0.02
$throughCycleDrawdown = [decimal]0.10
$receiptTerms = [ordered]@{ EquityDec17 = 1447; TradeSettlementDec15 = 438.37; IPLicenseDec8 = 422.1; BuyerLoanCeiling = 1700; OriginalTotal = 2268 }
$inrPerUsd = [decimal]92.3659
$basicShares = [decimal]155558399
$quarterlyPotentialShares = [decimal]5500000
$historicalShareIncrement = [decimal]354000
$firstRepurchased = 875480
$firstCost = 99999895
$secondRepurchased = 651052
$secondCost = 75000000
$totalDebt = [decimal]4177.7
$cash = [decimal]735.8
$undrawn = [decimal]1661.4
$normalizedEbitda = [decimal](-53.5) + [decimal]671.6
$ttmDA = [decimal]167.1
$ttmInterest = [decimal]274.1
# Outcome rows hold probability, period-5 franchise sales, period-5 remainder,
# period-10 franchise sales, period-10 remainder. All judgments.
$outcomes = [ordered]@{
    A = @(0.45,800,2700,1250,3000)
    B = @(0.20,1400,2800,2200,3350)
    C = @(0.15,350,2350,400,2550)
    D = @(0.15)
    E = @(0.05,800,2850,1250,3200)
}

function Get-CompoundFactor([decimal]$rate, [int]$periods) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $periods; $year++) { $factor *= 1 + $rate }
    return $factor
}

function Get-Growth([decimal]$start, [decimal]$end, [int]$periods) {
    $low = [decimal](-0.99)
    $high = [decimal]1
    $target = $end / $start
    for ($i = 0; $i -lt 65; $i++) {
        $rate = ($low + $high) / 2
        if ((Get-CompoundFactor $rate $periods) -lt $target) { $low = $rate }
        else { $high = $rate }
    }
    return ($low + $high) / 2
}

if ((Get-CompoundFactor 0.1 2) -ne [decimal]1.21 -or
    [decimal]::Round((Get-Growth 100 121 2), 8) -ne [decimal]0.10) {
    throw 'Compounding check failed.'
}

$market10 = $currentMarket * (Get-CompoundFactor $marketTrend 10)
'Current FMC sales proxy: {0:N1}; current market share: {1:P2}; market in P10: {2:N1}' -f $companyRevenueAnchor, ($companyRevenueAnchor / $currentMarket), $market10
'FY22 to FY25 filed sales CAGR: {0:P2}; FY22 to current sales proxy CAGR over 4 years: {1:P2}' -f (Get-Growth $reportedRevenue[0] $reportedRevenue[3] 3), (Get-Growth $reportedRevenue[0] $companyRevenueAnchor 4)
'FY20 to FY22 filed sales CAGR: {0:P2}; reported TTM market share: {1:P2}' -f (Get-Growth $fy20Revenue $reportedRevenue[0] 2), ([decimal]$reportedRevenue[4] / $currentMarket)
foreach ($line in $fy24UnitEconomics.Keys) {
    'FY24 USD per $100 sales, {0}: {1:N2}' -f $line, ([decimal]$fy24UnitEconomics[$line] * 100 / [decimal]$reportedRevenue[2])
}
'Nufarm local share price changes FY22-25 and FY25-26: {0:P2}, {1:P2}' -f ([decimal]$nufarmHistoricalClosing[1] / [decimal]$nufarmHistoricalClosing[0] - 1), ([decimal]$nufarmHistoricalClosing[2] / [decimal]$nufarmHistoricalClosing[1] - 1)
$totalProbability = [decimal]0
foreach ($id in $outcomes.Keys) {
    $row = $outcomes[$id]
    $totalProbability += [decimal]$row[0]
    if ($row.Count -eq 1) { continue }
    $year5 = [decimal]$row[1] + [decimal]$row[2]
    $year10 = [decimal]$row[3] + [decimal]$row[4]
    '{0}: P5 {1:N0}, P5 before cycle {2:N0}, P10 {3:N0}, CAGR 0-5 {4:P2}, CAGR 0-10 {5:P2}, CAGR 5-10 {6:P2}, share P10 {7:P2}' -f $id, $year5, ($year5 / (1 - $throughCycleDrawdown)), $year10, (Get-Growth $companyRevenueAnchor $year5 5), (Get-Growth $companyRevenueAnchor $year10 10), (Get-Growth $year5 $year10 5), ($year10 / $market10)
}
if ($totalProbability -ne [decimal]1) { throw 'Outcome probabilities must sum to 1.' }
"Total probability: $totalProbability"

$operatingMarginSum = [decimal]0
for ($i = 0; $i -lt $reportedRevenue.Count; $i++) {
    $margin = [decimal]$reportedEbit[$i] / [decimal]$reportedRevenue[$i]
    ('Modern operating and adjusted EBITDA margins: {0:P2}, {1:P2}' -f $margin, ([decimal]$filedEbitda[$i] / [decimal]$reportedRevenue[$i]))
    if ($i -lt 4) { $operatingMarginSum += $margin }
}
'FY22-25 average GAAP operating margin: {0:P2}; current normalized EBIT interest cover proxy: {1:N2}x' -f ($operatingMarginSum / 4), (($normalizedEbitda - $ttmDA) / $ttmInterest)
$oldMarginSum = [decimal]0
for ($i = 0; $i -lt $oldRevenue.Count; $i++) {
    $margin = [decimal]$oldProfit[$i] / [decimal]$oldRevenue[$i]
    $oldMarginSum += $margin
    'Old cycle segment operating margin: {0:P2}' -f $margin
}
'Old cycle average: {0:P2}' -f ($oldMarginSum / $oldRevenue.Count)
$earlyPeakMargin = [decimal]$earlyProfit[0] / [decimal]$earlyRevenue[0]
$earlyTroughMargin = [decimal]$earlyProfit[1] / [decimal]$earlyRevenue[1]
'Earlier comparison margins: {0:P2}, {1:P2}, average {2:P2}' -f $earlyPeakMargin, $earlyTroughMargin, (($earlyPeakMargin + $earlyTroughMargin) / 2)
foreach ($pair in $industryData) { 'Market drawdown: {0:P2}' -f ([decimal]$pair[1] / [decimal]$pair[0] - 1) }
foreach ($item in $receiptTerms.Keys) { 'India {0}: USD {1:N2}m (filed INR {2} crore)' -f $item, ([decimal]$receiptTerms[$item] * 10 / $inrPerUsd), $receiptTerms[$item] }
'Buyback averages: USD {0:N2} and USD {1:N2}; September stock issued as percent of pre-issuance basic: {2:P2}' -f ([decimal]$firstCost / $firstRepurchased), ([decimal]$secondCost / $secondRepurchased), ([decimal]30319166 / ($basicShares - 30319166))
'Shares: basic {0:N0}; illustrative diluted {1:N0}; gross upper bound {2:N0}' -f $basicShares, ($basicShares + $historicalShareIncrement), ($basicShares + $quarterlyPotentialShares)
'Net debt {0:N1}; cash plus undrawn revolver {1:N1}; normalized TTM EBITDA proxy {2:N1}' -f ($totalDebt - $cash), ($cash + $undrawn), $normalizedEbitda
