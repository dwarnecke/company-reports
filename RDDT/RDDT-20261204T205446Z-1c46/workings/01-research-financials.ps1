param([switch]$WriteTable)

$ErrorActionPreference = 'Stop'
# Reddit FY2025 10-K and Q3 2026 10-Q, statements and Note 3, USD thousands.
# Column order: FY2025, FY2024, FY2023, 9M2026, 9M2025.
$inputs = [ordered]@{
    Revenue = 2202506,1300205,804029,2363273,1476899
    'Advertising revenue' = 2062480,1185456,788782,2233291,1372757
    'Other revenue' = 140026,114749,15247,129982,104142
    'Cost of revenue' = 194216,123595,111011,202362,135498
    'Research and development' = 783145,935152,438346,702053,584260
    'Sales and marketing' = 503863,350579,230175,556760,340011
    'General and administrative' = 279298,451447,164658,225884,206974
    'Operating income (loss)' = 441984,-560568,-140161,676214,210156
    'Other income, net' = 86706,75361,53138,75398,63716
    'Income tax expense (benefit)' = -1031,-931,3801,11519,-4246
    'Net income (loss)' = 529721,-484276,-90824,740093,278118
    'D&A' = 15948,15643,13702,12728,11797
    'Stock-based compensation' = 343180,801646,47598,300594,258002
    'Cash capex' = 6706,6248,9724,3453,3542
    'Cash acquisitions, net' = 0,17137,0,0,0
    'Operating cash flow' = 690875,222068,-75114,937926,424068
}
$receivables = -241356,-104280,-53318,-139278,-138754
$prepaidsAndOther = -37082,-19485,3878,-26020,-23424
$payables = 18166,-570,12470,44964,26940
$accruedAndOther = 90691,59264,12737,14611,33963
$leaseCashFlowBridge = -7224,-2397,-5758,-4388,-5407
$cash = [decimal]1357583
$securities = [decimal]1675849
$yearEndShares = [decimal]190892108
$septemberShares = [decimal]193116334
$octoberClassA = [decimal]146942127
$octoberClassB = [decimal]46151604
$nineMonthRepurchaseCash = [decimal]339959000
$nineMonthRepurchaseShares = [decimal]2193461
$quarterRepurchaseCash = [decimal]100369000
$quarterRepurchaseShares = [decimal]669959
$quarterRevenue = [decimal]894957
$quarterCostOfRevenue = [decimal]75787
$quarterAdRevenue = [decimal]846996
$quarterOperatingIncome = [decimal]261586
$quarterDailyUniquesMillions = [decimal]130.3
$fineGbpMillions = [decimal]14.47
$ecbUsdPerEur = [decimal]1.0801
$ecbGbpPerEur = [decimal]0.83413
$base2022 = [ordered]@{
    Revenue = 666701
    'Advertising revenue' = 652562
    'Other revenue' = 14139
    'Operating income (loss)' = -172162
    'Net income (loss)' = -158550
    'D&A' = 8000
    'Cash capex' = 6233
    'Cash acquisitions, net' = 42196
    'Stock-based compensation' = 55310
    'Operating cash flow' = -94021
}
$workingCapital2022 = 30230,1911,-10905,-21481
$ipoVesting = [decimal]534700
$restructuring2023 = [decimal]8098

function Get-Trailing([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    $FiscalYear + $CurrentYtd - $PriorYtd
}
if ((Get-Trailing 100 80 60) -ne [decimal]120) { throw 'Trailing calculation failed.' }

$inputs['Operating working-capital investment'] = @(for ($index = 0; $index -lt 5; $index++) {
    -([decimal]$receivables[$index] + [decimal]$prepaidsAndOther[$index] +
        [decimal]$payables[$index] + [decimal]$accruedAndOther[$index])
})
$inputs['Lease cash-flow bridge, cash-flow sign'] = $leaseCashFlowBridge
$inputs['Operating cash flow less capex and GAAP SBC'] = @(for ($index = 0; $index -lt 5; $index++) {
    [decimal]$inputs['Operating cash flow'][$index] - [decimal]$inputs['Cash capex'][$index] -
        [decimal]$inputs['Stock-based compensation'][$index]
})
$table = @('| Line (USD millions) | TTM Sep. 2026 | FY2025 | FY2024 | FY2023 |',
    '|---|---:|---:|---:|---:|')
foreach ($row in $inputs.GetEnumerator()) {
    $values = $row.Value
    $ttm = Get-Trailing $values[0] $values[3] $values[4]
    $display = @($ttm, $values[0], $values[1], $values[2]) | ForEach-Object {
        '{0:F3}' -f ([decimal]$_ / 1000)
    }
    $table += '| {0} | {1} |' -f $row.Key, ($display -join ' | ')
}
$table
if ($WriteTable) { $table | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') }

$revenue = $inputs['Revenue']
$income = $inputs['Operating income (loss)']
$ttmRevenue = Get-Trailing $revenue[0] $revenue[3] $revenue[4]
$ttmIncome = Get-Trailing $income[0] $income[3] $income[4]
'TTM EBIT margin: {0:P2}' -f ($ttmIncome / $ttmRevenue)
'FY2025, FY2024, FY2023 EBIT margins:'
for ($index = 0; $index -lt 3; $index++) { '{0:P2}' -f ([decimal]$income[$index] / [decimal]$revenue[$index]) }
'Quarter economics per average daily unique for the quarter:'
'Ad revenue {0:F2}; total revenue {1:F2}; cost of revenue {2:F2}; EBIT {3:F2}' -f (
    $quarterAdRevenue / 1000 / $quarterDailyUniquesMillions), (
    $quarterRevenue / 1000 / $quarterDailyUniquesMillions), (
    $quarterCostOfRevenue / 1000 / $quarterDailyUniquesMillions), (
    $quarterOperatingIncome / 1000 / $quarterDailyUniquesMillions)
'Cash plus marketable securities (USD millions): {0:F3}' -f (($cash + $securities) / 1000)
'October combined shares: {0}' -f ($octoberClassA + $octoberClassB)
'Net basic share growth: {0:P2}' -f (($septemberShares - $yearEndShares) / $yearEndShares)
'Blended buyback cost per share, 9M and Q3: {0:F2} and {1:F2}' -f (
    $nineMonthRepurchaseCash / $nineMonthRepurchaseShares), ($quarterRepurchaseCash / $quarterRepurchaseShares)
'ECB GBP to USD: {0:F8}; ICO penalty USD millions: {1:F3}' -f (
    $ecbUsdPerEur / $ecbGbpPerEur), ($fineGbpMillions * $ecbUsdPerEur / $ecbGbpPerEur)
'Incremental EBIT / incremental revenue, 9M 2026 vs 9M 2025: {0:P2}' -f (
    ([decimal]$income[3] - [decimal]$income[4]) / ([decimal]$revenue[3] - [decimal]$revenue[4]))
'FY2024 margin after isolating filed IPO vesting charge alone: {0:P2}' -f (
    ([decimal]$income[1] + $ipoVesting) / [decimal]$revenue[1])
'FY2023 margin after restructuring charge alone: {0:P2}' -f (
    ([decimal]$income[2] + $restructuring2023) / [decimal]$revenue[2])
'FY2022 supplemental filing data (USD millions):'
foreach ($row in $base2022.GetEnumerator()) {
    '{0}: {1:F3}' -f $row.Key, ([decimal]$row.Value / 1000)
}
$investment2022 = [decimal]0
foreach ($amount in $workingCapital2022) { $investment2022 += [decimal]$amount }
'FY2022 operating working-capital investment (USD millions): {0:F3}' -f ($investment2022 / 1000)
