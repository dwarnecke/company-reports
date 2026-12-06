param()
$ErrorActionPreference = 'Stop'

# USD millions, except share values and rates. Source: final Review outcome table.
$outcomes = @(
    @{Name='Qualified Platform'; Probability=[decimal]0.25; Value=[decimal]854.63}
    @{Name='Merchant Supplier'; Probability=[decimal]0.35; Value=[decimal]382.07}
    @{Name='Financing Bottleneck'; Probability=[decimal]0.15; Value=[decimal]175.37}
    @{Name='Accelerator Displacement'; Probability=[decimal]0.15; Value=[decimal]198.45}
    @{Name='Host Migration'; Probability=[decimal]0.08; Value=[decimal]226.58}
    @{Name='Credit Restructuring'; Probability=[decimal]0.02; Value=[decimal]0.00}
)
# AMD FY2025 Form 10-K Note 4, recast segment revenue and segment operating income.
[decimal]$consolidatedRevenue = 34639
$segments = @(
    @{Name='Data Center'; Revenue=[decimal]16635; PriorRevenue=[decimal]12579; EBIT=[decimal]3603}
    @{Name='Client and Gaming'; Revenue=[decimal]14550; PriorRevenue=[decimal]9649; EBIT=[decimal]2855}
    @{Name='Embedded'; Revenue=[decimal]3454; PriorRevenue=[decimal]3557; EBIT=[decimal]1243}
)
[decimal]$unallocatedEBIT = -4007
# Inputs from Review and Research. The market rate is a judgment set before reading the quote.
[decimal]$debt = 7125
[decimal]$investedCapital = 61248
[decimal]$marketRate = 0.10
[decimal]$treasury = 0.0493
[decimal]$equityPremium = 0.0441
# Public.com, Market close price, November 30, 2026 regular session, in USD.
[decimal]$close = 427.78
# Research baseline columns: TTM, FY2025, FY2024, FY2023.
$baseline = [ordered]@{
    Revenue = @(45436,34639,25785,22680)
    GrossProfit = @(24406,17152,12725,10460)
    OperatingIncome = @(8050,3694,1900,401)
    NetIncome = @(7619,4335,1641,854)
    ContinuingIncome = @(7725,4269,1641,854)
    TotalDA = @(3046,3004,3064,3453)
    CoreDA = @(860,750,671,642)
    AcquiredAmortization = @(2186,2254,2393,2811)
    CashCapex = @(2067,974,636,546)
    OperatingWCInvestment = @(4164,2378,2098,3049)
    SBC = @(1999,1638,1407,1384)
    ExpensedRD = @(10058,8091,6456,5872)
    NetCashAcquisitions = @(173,1760,548,131)
    LongTermInvestmentPurchases = @(1152,502,341,11)
    ContinuingOperatingCashFlow = @(8827,6493,3041,1667)
    ContinuingCFOlessCashCapex = @(6760,5519,2405,1121)
    CashAndShortTermInvestments = @(15776,10552,5132,5773)
    DebtPrincipal = @(7125,3250,1750,2500)
}
# Most recent printed sensitivities. Refute A-E and Model F.
$sensitivities = [ordered]@{
    'Qualified Platform' = [decimal[]]@(1037.70,722.16,836.13,891.25)
    'Merchant Supplier' = [decimal[]]@(441.39,335.45,370.11,412.04)
    'Financing Bottleneck' = [decimal[]]@(202.12,154.29,170.88,177.59)
    'Accelerator Displacement' = [decimal[]]@(227.44,175.57,193.45,198.25)
    'Host Migration' = [decimal[]]@(259.43,200.59,221.08,240.88)
    'Credit Restructuring' = [decimal[]]@(0,0,0,0)
}

function Round-Display([decimal]$amount,[int]$places) {
    return [math]::Round($amount,$places,[MidpointRounding]::AwayFromZero)
}

function Format-ShareValue([decimal]$value) {
    if ($value -lt 5) { return '{0:F2}' -f (Round-Display $value 2) }
    return '{0:N0}' -f (Round-Display $value 0)
}

if (([decimal]0.25 * [decimal]80 + [decimal]0.75 * [decimal]20) -ne [decimal]35 -or
    (Round-Display ([decimal]25.785) 2) -ne [decimal]25.79) {
    throw 'Known arithmetic test failed.'
}

[decimal]$weighted = 0
[decimal]$probabilityTotal = 0
foreach ($case in $outcomes) {
    $weighted += $case.Probability*$case.Value
    $probabilityTotal += $case.Probability
    'Outcome {0} | {1:F2} | {2}' -f $case.Name,$case.Probability,(Format-ShareValue $case.Value)
}
if ($probabilityTotal -ne 1 -or (Round-Display $weighted 2) -ne [decimal]421.58) {
    throw 'Published outcome arithmetic differs.'
}
'Weighted calculated {0:F8} | report {1} | quote {2} | debt share {3:P1} | market rate {4:P1} | discount rate {5:P2}' -f $weighted,(Format-ShareValue $weighted),(Format-ShareValue $close),($debt/$investedCapital),$marketRate,($treasury+$equityPremium)
if ($close -le $outcomes[1].Value -or $close -ge $outcomes[0].Value) { throw 'Check the quote range wording.' }

[decimal]$segmentRevenue = 0
[decimal]$segmentOperatingIncome = $unallocatedEBIT
foreach ($line in $segments) {
    $segmentRevenue += $line.Revenue
    $segmentOperatingIncome += $line.EBIT
    'Segment {0} | share {1:P1} | growth {2:P1} | EBIT USD billion {3:F2} | margin {4:P1}' -f $line.Name,($line.Revenue/$consolidatedRevenue),($line.Revenue/$line.PriorRevenue-1),(Round-Display ($line.EBIT/1000) 2),($line.EBIT/$line.Revenue)
}
if ($segmentRevenue -ne $consolidatedRevenue -or $segmentOperatingIncome -ne $baseline.OperatingIncome[1]) {
    throw 'Segment bridge differs.'
}
'Unallocated EBIT USD billion {0:F2}' -f (Round-Display ($unallocatedEBIT/1000) 2)

foreach ($key in $baseline.Keys) {
    $row = $baseline[$key] | ForEach-Object { '{0:F2}' -f (Round-Display ($_/[decimal]1000) 2) }
    'Baseline {0} | {1}' -f $key,($row -join ' | ')
}
foreach ($case in $outcomes) {
    $row = $sensitivities[$case.Name] | ForEach-Object { Format-ShareValue $_ }
    'Sensitivities {0} | {1}' -f $case.Name,($row -join ' | ')
}
