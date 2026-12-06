$ErrorActionPreference = 'Stop'

# Report inputs. Set the market-rate judgment before retrieving the share quote.
# The 5.70% mature borrowing cost is from Performance-Led Portfolio.
$matureBorrowingCost = [decimal]5.70
$equityResidualPremium = [decimal]4.00
# Regular-session quote inserted after the market-rate judgment was calculated.
$reportClose = [decimal]36.27
$totalRevenue = [decimal]46398
# FY2026 revenue, FY2025 revenue and FY2026 operating income, USD millions.
$reportSegments = [ordered]@{
    'North America' = @(20511, 19572, 5362)
    'Europe, Middle East & Africa' = @(12572, 12257, 2418)
    'Greater China' = @(5847, 6586, 1222)
    'Asia Pacific & Latin America' = @(6243, 6251, 1380)
    'Converse' = @(1174, 1692, 17)
}
$globalBrandDivisionOperatingLoss = [decimal]-4607
$corporateOperatingLoss = [decimal]-1995

function Round-Report([decimal]$amount, [int]$digits) {
    [decimal]::Round($amount, $digits, [System.MidpointRounding]::AwayFromZero)
}

function Format-ReportPerShare([decimal]$amount) {
    $invariantCulture = [System.Globalization.CultureInfo]::InvariantCulture
    if ([math]::Abs($amount) -lt 5) {
        return (Round-Report $amount 2).ToString('0.00', $invariantCulture)
    }
    (Round-Report $amount 0).ToString('0', $invariantCulture)
}

if ([decimal]0.35 * [decimal]38.24 -ne [decimal]13.384) { throw 'Decimal control failed.' }
$marketRate = (Round-Report (2 * ($matureBorrowingCost + $equityResidualPremium)) 0) / 2
"Market rate, percent: $marketRate"

. (Join-Path $PSScriptRoot '06-review-check.ps1') | Out-Null
"Weighted fair value as displayed: $(Format-ReportPerShare $reviewPrintedWeighted)"
"Regular-session close as displayed: $(Format-ReportPerShare $reportClose)"
foreach ($reportOutcome in $reviewOutcomes) {
    $reportStress = $reviewStresses[$reportOutcome.ID]
    if ($reportOutcome.ID -eq 'D') { $reportStress = @([decimal]0, [decimal]0, [decimal]0, [decimal]0) }
    $formattedStress = $reportStress | ForEach-Object { Format-ReportPerShare $_ }
    '{0}: {1}, {2}; sensitivities {3}' -f $reportOutcome.Name, $reportOutcome.Probability,
        (Format-ReportPerShare $reportOutcome.FairValue), ($formattedStress -join ', ')
}
"Financial debt share, percent: $(Round-Report (100 * $debtShare) 1)"

$unallocatedOperatingIncome = $globalBrandDivisionOperatingLoss + $corporateOperatingLoss
$consolidatedOperatingIncome = $unallocatedOperatingIncome
foreach ($reportSegmentName in $reportSegments.Keys) {
    $segmentRevenue, $segmentPriorRevenue, $segmentOperatingIncome = $reportSegments[$reportSegmentName]
    $consolidatedOperatingIncome += [decimal]$segmentOperatingIncome
    [pscustomobject]@{
        Segment = $reportSegmentName
        RevenueSharePct = Round-Report (100 * [decimal]$segmentRevenue / $totalRevenue) 1
        GrowthPct = Round-Report (100 * ([decimal]$segmentRevenue / $segmentPriorRevenue - 1)) 1
        OperatingIncomeBillions = Round-Report ([decimal]$segmentOperatingIncome / 1000) 2
        MarginPct = Round-Report (100 * [decimal]$segmentOperatingIncome / $segmentRevenue) 1
    }
}
if ($consolidatedOperatingIncome -ne [decimal]3797) { throw 'Segment operating income does not reconcile.' }
"Unallocated operating income, USD billions: $(Round-Report ($unallocatedOperatingIncome / 1000) 2)"

$reportBaseline = & {
    . (Join-Path $PSScriptRoot '01-research-financials.ps1') | Out-Null
    $baseline | Select-Object -First 4
}
$reportLines = @('Revenue', 'GrossProfit', 'SellingAndAdmin', 'OperatingIncome', 'OperatingMarginPct',
    'NikeReportedEBIT', 'NetIncome', 'DA', 'CashCapex', 'ReceivablesCF', 'InventoryCF', 'OtherAssetsCF',
    'LiabilitiesCF', 'WorkingCapitalInvestment', 'SBC', 'OtherInvestingCF', 'CFO', 'CFOLessCapex',
    'CashBuybacks', 'CashDividends')
foreach ($reportLine in $reportLines) {
    $reportAmounts = foreach ($reportPeriod in $reportBaseline) {
        $amount = [decimal]$reportPeriod.$reportLine
        if ($reportLine -ne 'OperatingMarginPct') { $amount /= 1000 }
        (Round-Report $amount 2).ToString('0.00', [System.Globalization.CultureInfo]::InvariantCulture)
    }
    '{0}: {1}' -f $reportLine, ($reportAmounts -join ' / ')
}
