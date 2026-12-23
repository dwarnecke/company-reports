$ErrorActionPreference = 'Stop'

# Filed dollars in thousands. Each series is FY25, FY24, FY23, 9M FY26, 9M FY25.
$revenue = 529832, 496404, 486114, 353104, 375321
$grossProfit = 295629, 272518, 264392, 201743, 210319
$sga = 229203, 206238, 198992, 162387, 165268
$preTax = 67227, 67141, 66329, 40074, 45678
$netIncome = 52203, 51785, 52805, 29832, 35808
$depreciation = 14952, 14772, 13657, 12025, 11067
$capex = 25545, 19317, 18295, 20821, 12871
$inventoryChange = -11317, -6550, 7102, 1684, -12882
$receivableChange = -5433, -7742, 5870, 6742, 817
$prepaidChange = 3340, -750, 6776, -2990, 903
$payableAccruedChange = 8021, -3480, -11083, -7437, 4014
$giftCardChange = -586, -2298, -1310, -1448, -1680
$deferredRevenueChange = 1147, 427, -2987, -975, 705
$stockCompensation = 2930, 2175, 2089, -225, 2202
$filmInvestment = 272, -513, 1913, 90, 0
$tariffRefundCOGS = 0, 0, 0, 13200, 0
$discreteTaxFY26Q3 = 482
$priorPeriodTaxFY25 = -908
$valuationAllowanceFY23 = -5075
$cashOperations = 65052, 47087, 64310, 36659, 40260
$cashBuybacks = 27735, 31266, 20500, 23648, 17517
$cashDividends = 11533, 11024, 22062, 8602, 8706

# Balance sheet, share awards and credit agreement inputs.
$sharesCover = 11982234
$sharesPrevious = 13257131
$sharesFiscal25 = 12808954
$quarterEpsAwardIncrement = 8955
$quarterEndShares = 12232982
$cashUnrestricted = 9293
$cashRestricted = 402
$quarterCurrentAssets = 117354
$quarterCurrentLiabilities = 78827
$availableRevolver = 39500
$minimumAvailabilityPercent = 0.10
$minimumAvailabilityDollars = 1875
$leaseBook = 129431
$rent = 4920, 37036, 29589, 23433, 18851, 48317
$fixedLeaseCost = 43489, 39792, 36849, 34340, 32337
$refundRetail = 13200
$refundPriorYear = 7000
$taxRateForReturn = 0.25
# FY25 through FY22 equity, cash including restricted, ROU assets and lease debt.
$equity = 155028, 139082, 129662, 119117
$cashForReturn = 26755, 27758, 44327, 42198
$leaseAssets = 121129, 90200, 73443, 71791
$leaseLiabilities = 127298, 96996, 83570, 86516

# Latest two audited segment years, in DTC, Commercial, International Franchising order.
$segmentFY25 = 485956, 38750, 5126
$segmentFY24 = 460325, 31387, 4692
$segmentContribution25 = 125995, 20589, 1351
$overhead25 = 81509

function Format-Millions([double]$Amount) { '{0:N3}' -f ($Amount / 1000) }
function Get-Trailing($Values) { $Values[0] + $Values[3] - $Values[4] }
function Format-Row([string]$Name, $Values) {
    '| {0} | {1} | {2} | {3} | {4} |' -f $Name, (Format-Millions (Get-Trailing $Values)),
        (Format-Millions $Values[0]), (Format-Millions $Values[1]), (Format-Millions $Values[2])
}

$operatingIncome = for ($i = 0; $i -lt $revenue.Count; $i++) { $grossProfit[$i] - $sga[$i] }
$workingCapital = for ($i = 0; $i -lt $revenue.Count; $i++) {
    -($inventoryChange[$i] + $receivableChange[$i] + $prepaidChange[$i] + $payableAccruedChange[$i] +
        $giftCardChange[$i] + $deferredRevenueChange[$i])
}

$financialTable = @(
    '| Line ($m) | Trailing twelve months | FY25 | FY24 | FY23 |'
    '|---|---:|---:|---:|---:|'
    (Format-Row 'Revenue' $revenue)
    (Format-Row 'Operating income (D)' $operatingIncome)
    (Format-Row 'Net income' $netIncome)
    (Format-Row 'D&A' $depreciation)
    (Format-Row 'Cash capex' $capex)
    (Format-Row 'Working-capital investment (D)' $workingCapital)
    (Format-Row 'Share-based compensation' $stockCompensation)
    (Format-Row 'Other reinvestment, net film costs and advances (D)' $filmInvestment)
    (Format-Row 'One-off tariff recovery, estimated retail COGS benefit (S/D)' $tariffRefundCOGS)
    ('| Selected discrete tax items, expense (benefit) (S) | {0} FY26 Q3 item | {1} prior-period tax line | none singled out | {2} UK valuation allowance |' -f (Format-Millions $discreteTaxFY26Q3), (Format-Millions $priorPeriodTaxFY25), (Format-Millions $valuationAllowanceFY23))
    (Format-Row 'Cash flow from operations' $cashOperations)
    (Format-Row 'Cash flow from operations less capex (D)' (0..4 | ForEach-Object { $cashOperations[$_] - $capex[$_] }))
    (Format-Row 'Cash repurchases, financing cash-flow line' $cashBuybacks)
    (Format-Row 'Cash dividends' $cashDividends)
)
$financialTable | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md')
$financialTable

$trailingEbit = Get-Trailing $operatingIncome
$trailingSales = Get-Trailing $revenue
$trailingNetInterest = (Get-Trailing $preTax) - $trailingEbit
$capital = 0..3 | ForEach-Object { $equity[$_] - $cashForReturn[$_] + $leaseLiabilities[$_] - $leaseAssets[$_] }
$returnOnCapital = 0..2 | ForEach-Object {
    $averageCapital = ($capital[$_] + $capital[$_ + 1]) / 2
    100 * $operatingIncome[$_] * (1 - $taxRateForReturn) / $averageCapital
}
$cashPlusLine = $cashUnrestricted + $availableRevolver
$availabilityFloor = [Math]::Max($availableRevolver * $minimumAvailabilityPercent, $minimumAvailabilityDollars)
$dividendsAndRepurchases = (Get-Trailing $cashBuybacks) + (Get-Trailing $cashDividends)
$returns = [ordered]@{
    'Shares, valuation-date proxy' = $sharesCover + $quarterEpsAwardIncrement
    'Share count change since FY24 (%)' = 100 * ($sharesCover / $sharesPrevious - 1)
    'Share count change since FY25 (%)' = 100 * ($sharesCover / $sharesFiscal25 - 1)
    'Shares out change since October 31' = $sharesCover - $quarterEndShares
    'Current ratio' = $quarterCurrentAssets / $quarterCurrentLiabilities
    'Cash plus available line ($m)' = $cashPlusLine / 1000
    'Cash plus line less indicative covenant floor ($m)' = ($cashPlusLine - $availabilityFloor) / 1000
    'Lease payments total ($m)' = ($rent | Measure-Object -Sum).Sum / 1000
    'Lease obligation ($m)' = $leaseBook / 1000
    'LTM net interest income ($m)' = $trailingNetInterest / 1000
    'LTM fixed operating lease cost ($m)' = (Get-Trailing $fixedLeaseCost) / 1000
    'LTM EBIT plus fixed lease cost divided by fixed lease cost (x)' = 1 + $trailingEbit / (Get-Trailing $fixedLeaseCost)
    'Same lease coverage removing entire tariff refund (x)' = 1 + ($trailingEbit - $refundRetail) / (Get-Trailing $fixedLeaseCost)
    'After-tax return on average non-lease book capital FY25 (%)' = $returnOnCapital[0]
    'After-tax return on average non-lease book capital FY24 (%)' = $returnOnCapital[1]
    'After-tax return on average non-lease book capital FY23 (%)' = $returnOnCapital[2]
    'FY25 EBIT margin (%)' = 100 * $operatingIncome[0] / $revenue[0]
    'FY25 vs FY24 incremental EBIT margin (%)' = 100 * ($operatingIncome[0] - $operatingIncome[1]) / ($revenue[0] - $revenue[1])
    'LTM EBIT margin (%)' = 100 * $trailingEbit / $trailingSales
    'LTM EBIT removing prior-year tariff refund ($m)' = ($trailingEbit - $refundPriorYear) / 1000
    'LTM EBIT removing entire tariff refund ($m)' = ($trailingEbit - $refundRetail) / 1000
    'LTM EBIT removing entire tariff refund margin (%)' = 100 * ($trailingEbit - $refundRetail) / $trailingSales
    'LTM distributions including cash-flow buybacks ($m)' = $dividendsAndRepurchases / 1000
    'LTM distributions above CFO less capex ($m)' = ($dividendsAndRepurchases - (Get-Trailing $cashOperations) + (Get-Trailing $capex)) / 1000
    'Segment contribution less overhead FY25 ($m)' = (($segmentContribution25 | Measure-Object -Sum).Sum - $overhead25) / 1000
    'Segment FY25 revenue total ($m)' = ($segmentFY25 | Measure-Object -Sum).Sum / 1000
    'Segment FY24 revenue total ($m)' = ($segmentFY24 | Measure-Object -Sum).Sum / 1000
}
$returns.GetEnumerator() | ForEach-Object { '{0}: {1:N3}' -f $_.Key, $_.Value }
