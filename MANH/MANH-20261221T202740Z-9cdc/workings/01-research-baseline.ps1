# Manhattan Associates FY2025 10-K, Q3 2026 10-Q, Q3 earnings 8-K and FY2023 10-K.
# Filed dollars in thousands. Financial input order: FY25, FY24, FY23, 9M26, 9M25.
$financials = [ordered]@{
    'Revenue' = @(1081392, 1042352, 928725, 886196, 811003)
    'Cloud subscriptions' = @(408138, 337203, 254612, 378283, 299580)
    'Perpetual software licenses' = @(14819, 15085, 18206, 7791, 12176)
    'Maintenance' = @(129972, 138304, 143936, 90344, 97693)
    'Professional services' = @(503044, 525517, 487869, 393181, 383033)
    'Hardware, net' = @(25419, 26243, 24102, 16597, 18521)
    'Operating income' = @(279800, 261596, 209881, 212163, 212788)
    'Income before tax' = @(285894, 266814, 213671, 219371, 217444)
    'Income tax provision' = @(65946, 48450, 37103, 58380, 49449)
    'Net income' = @(219948, 218364, 176568, 160991, 167995)
    'D&A' = @(6317, 6301, 5752, 5182, 4785)
    'Capex, cash outflow' = @(15457, 8675, 4730, 6099, 10799)
    'Stock-based compensation' = @(111263, 93206, 71571, 90095, 80678)
    'R&D, expensed in EBIT' = @(145062, 137689, 126814, 107654, 106529)
    'Cash from operations' = @(389470, 295003, 246218, 243314, 242420)
    'Cash-flow statement common-stock purchases' = @(315162, 286366, 196047, 356929, 238187)
    'Restructuring expense' = @(2937, 0, 0, 8263, 2937)
    'Unusual health claim, expense (recovery)' = @(-6882, 7002, 0, 0, -658)
}
# Cash-flow contributions below retain filing signs. Other assets can include noncurrent items.
$receivables = @(-3583, -26702, -13084, -54863, -8865)
$otherAssets = @(-14729, -4157, -10925, -13040, -4311)
$accountsPayableAndAccruals = @(-229, 1248, 18123, 16066, -18463)
$deferredRevenue = @(52096, 42187, 27136, 18206, 12271)

$balanceDates = @('FY22','FY23','FY24','FY25','Sep-26')
$totalAssets = @(570178, 673353, 757551, 839388, 750813)
$cash = @(225463, 270741, 266230, 328747, 199449)
$basicOct28 = 58061893
$incrementalQ3DilutiveShares = 525000
$unvestedSep30 = 1562710
$sepCurrentAssets = 512899
$sepCurrentLiabilities = 480095
$sepCurrentDeferredRevenue = 348090
$fy25LeaseCash = 9709
$stockDates = @('FY23','FY24','FY25','9M26')
$programShares = @(1204328, 986555, 1451019, 2162089)
$programDollars = @(166000, 241600, 274500, 325000)
$periodEndShares = @(61566037, 60921191, 59845291, 58061274)

# Geographic inputs are FY25 and FY24 revenue, then FY25 operating income.
$segments = @(
    @('Americas','Supply-chain execution, planning, and omnichannel software and services in North, Latin, and South America.',810426,802486,167571),
    @('EMEA','Same portfolio in Europe, the Middle East, and Africa.',215796,190523,88073),
    @('APAC','Same portfolio in Asia-Pacific.',55170,49343,24156),
    @('Unallocated costs','No separate operating-cost row in the segment reconciliation.',0,0,0)
)

$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [cultureinfo]'en-US'
function Get-Trailing($values) {
    $values[0] + $values[3] - $values[4]
}
function Format-Millions($value) {
    '${0:N3}' -f ($value / 1000)
}
function Write-Table($name, $lines) {
    Set-Content -LiteralPath (Join-Path $PSScriptRoot $name) -Value $lines -Encoding UTF8
    $lines
    ''
}

$financials['Operating working-capital investment (negative = cash source)'] = @(for ($i = 0; $i -lt $cash.Count; $i++) {
    -($receivables[$i] + $otherAssets[$i] + $accountsPayableAndAccruals[$i] + $deferredRevenue[$i])
})

$financialRows = @(
    '| Line, USD millions | TTM Sep. 2026 | FY2025 | FY2024 | FY2023 |'
    '|---|---:|---:|---:|---:|'
    foreach ($key in $financials.Keys) {
        $values = $financials[$key]
        '| {0} | {1} | {2} | {3} | {4} |' -f $key, (Format-Millions (Get-Trailing $values)), (Format-Millions $values[0]), (Format-Millions $values[1]), (Format-Millions $values[2])
    }
    '| Cash acquisitions and separately purchased intangibles | 0 separately reported | 0 separately reported | 0 separately reported | 0 separately reported |'
    '| Capitalized development R&D | None separately disclosed for TTM | 0 | 0 | 0 |'
)
Write-Table '01-research-financials.md' $financialRows

$segmentRows = @(
    '| Segment | What it sells and how it earns | FY2025 revenue | FY2024 revenue | FY2025 operating income |'
    '|---|---|---:|---:|---:|'
    foreach ($segment in $segments) {
        '| {0} | {1} | {2} | {3} | {4} |' -f $segment[0],$segment[1],(Format-Millions $segment[2]),(Format-Millions $segment[3]),(Format-Millions $segment[4])
    }
)
Write-Table '01-research-segments.md' $segmentRows

$capitalRows = @(
    '| Capital allocation metric | FY2023 | FY2024 | FY2025 | 9M 2026 |'
    '|---|---:|---:|---:|---:|'
    '| Buyback program cash, millions | {0} | {1} | {2} | {3} |' -f ($programDollars | ForEach-Object { Format-Millions $_ })
    '| Buyback program shares, millions | {0:N3} | {1:N3} | {2:N3} | {3:N3} |' -f ($programShares | ForEach-Object { $_ / 1e6 })
    '| Average program price, approximately per share | {0:C2} | {1:C2} | {2:C2} | {3:C2} |' -f $(for ($i = 0; $i -lt $stockDates.Count; $i++) { $programDollars[$i] * 1000 / $programShares[$i] })
    '| Basic period-end shares, millions | {0:N3} | {1:N3} | {2:N3} | {3:N3} |' -f ($periodEndShares | ForEach-Object { $_ / 1e6 })
)
Write-Table '01-research-capital-allocation.md' $capitalRows

$metrics = @(
    'TTM EBIT margin: {0:P2}' -f ((Get-Trailing $financials['Operating income']) / (Get-Trailing $financials['Revenue']))
    'TTM reported CFO less capex: {0}' -f (Format-Millions ((Get-Trailing $financials['Cash from operations']) - (Get-Trailing $financials['Capex, cash outflow'])))
    'TTM CFO less capex and SBC: {0}' -f (Format-Millions ((Get-Trailing $financials['Cash from operations']) - (Get-Trailing $financials['Capex, cash outflow']) - (Get-Trailing $financials['Stock-based compensation'])))
    'TTM SBC/revenue: {0:P2}' -f ((Get-Trailing $financials['Stock-based compensation']) / (Get-Trailing $financials['Revenue']))
    'Point diluted proxy: {0:N0}. Gross all-September-unvested-unit sensitivity: {1:N0}.' -f ($basicOct28 + $incrementalQ3DilutiveShares), ($basicOct28 + $unvestedSep30)
    'Period-end basic share count reduction from FY23 through Sep-26: {0:P2}' -f (1 - $periodEndShares[3] / $periodEndShares[0])
    'Sep-26 current ratio: {0:N2}x. Current liabilities excluding current deferred revenue: {1}.' -f ($sepCurrentAssets / $sepCurrentLiabilities), (Format-Millions ($sepCurrentLiabilities - $sepCurrentDeferredRevenue))
    'FY25 cash from operations / cash operating lease payments: {0:N1}x.' -f ($financials['Cash from operations'][0] / $fy25LeaseCash)
    for ($i = 0; $i -le 2; $i++) {
        $incomeColumn = 2 - $i
        $taxRate = $financials['Income tax provision'][$incomeColumn] / $financials['Income before tax'][$incomeColumn]
        $averageAssetsExCash = ($totalAssets[$i] - $cash[$i] + $totalAssets[$i+1] - $cash[$i+1]) / 2
        $return = $financials['Operating income'][$incomeColumn] * (1 - $taxRate) / $averageAssetsExCash
        '{0} after-tax EBIT / average reported assets less cash: {1:P1}. Denominator {2}. Effective tax rate {3:P1}.' -f $balanceDates[$i+1], $return, (Format-Millions $averageAssetsExCash), $taxRate
    }
)
Write-Table '01-research-baseline-metrics.txt' $metrics




