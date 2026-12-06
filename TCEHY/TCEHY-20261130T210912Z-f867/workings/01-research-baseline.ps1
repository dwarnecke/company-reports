$ErrorActionPreference = 'Stop'

# Currency input. CFETS/PBOC central parity for 30 November 2026.
$CnyPerUsd = [decimal]6.7080

# Tencent FY2025 and FY2024 annual reports and September 2026 HKEX results.
# Monetary inputs are filed CNY millions, except where indicated.
# Columns are FY2025, FY2024, FY2023, 9M2026 and 9M2025.
$Financials = [ordered]@{
    'Revenue'                         = @(751766, 660257, 609015, 608579, 557395)
    'Gross profit'                    = @(422593, 349246, 293109, 345609, 314304)
    'Operating profit'                = @(241562, 208099, 160074, 193798, 181224)
    'Other operating gains (losses)'  = @(-3177, 8002, 4701, 230, -4492)
    'Consolidated net income'         = @(229801, 196467, 118048, 182508, 170712)
    'Net income attributable to parent' = @(224842, 194073, 115216, 177727, 166582)
    'Pre-tax income'                  = @(277249, 241485, 161324, 217850, 205565)
    'Income tax expense'              = @(47448, 45018, 43276, 35342, 34853)
    'Non-IFRS operating profit'       = @(280656, 237811, 191886, 219336, 211138)
    'Non-IFRS parent net income'      = @(259626, 222703, 157688, 202839, 194932)
    'Net investment gains (losses) and others' = @(10168, 4187, -6090, 23169, 6865)
    'Share of associate and JV profit (loss)'  = @(23740, 25176, 5800, -1891, 16908)
    'Depreciation excluding right-of-use'      = @(26580, 21141, 19908, 29882, 18668)
    'Right-of-use depreciation'       = @(6219, 6191, 6397, 4881, 4581)
    'Intangible and land amortisation' = @(33229, 28881, 32703, 21221, 24676)
    'Equity-settled SBC'               = @(25660, 20702, 21073, 16500, 19738)
    'Total SBC in employee expense'   = @(31859, 23424, 22782, 20228, 24649)
    'Research and development expense' = @(85747, 70686, 64078, 82182, 61983)
    'Media content amortisation'      = @(30323, 26166, 30088, 18741, 22510)
    'Acquisition intangible amortisation' = @(6345, 5294, 5019, 4801, 4751)
    'Reported capex'                  = @(79198, 76760, 23893, 166153, 59566)
    'Operating cash flow'             = @(303052, 258521, 221962, 156713, 236577)
}
# Audited cash-flow lines, in FY2025 / FY2024 / FY2023 order.
$AnnualCash = [ordered]@{
    'Physical assets and construction cash purchases/prepayments' = @(87482, 62927, 21008)
    'Intangible asset cash purchases/prepayments'                 = @(25399, 26394, 26042)
    'Land use cash purchases net of refunds'                       = @(-6, 6727, 357)
    'Business combinations cash net of cash acquired'              = @(11541, 7847, 7633)
    'Investments in associates and JVs cash purchases'             = @((24637 + 10), (1967 + 22), (5625 + 25))
    'Management free cash flow'                                    = @(182600, 155300, 167000)
}
# Annual cash effects, in this order: receivables, inventory, prepayments and other
# assets, accounts payable, other payables, other taxes and deferred revenue.
$AnnualWorkingCapital = @(
    @(-1242, -89, 17007, 13741, -18745, -331, 6143),
    @(-1048, 20, 2632, 10872, -6765, -363, 16533),
    @(-1010, 1882, 5469, 8044, 1349, -322, 3821)
)
# LTM balance-sheet proxy, including both current and non-current prepayments
# and deferred revenue. Order is assets (three lines), then signed liabilities
# (accounts payable, other payables, other taxes and deferred revenue).
$WorkingCapitalSep26 = @(50062, 727, (160469 + 162901), -199176, -92438, -5474, (-129400 - 1994))
$WorkingCapitalSep25 = @(52357, 550, (103016 + 24556), -128749, -83354, -4601, (-122039 - 3852))

# Management free cash flow, Q4 2025, Q1 2026, Q2 2026, Q3 2026.
$QuarterFcf = @(34000, 56700, -13800, -69100)
$QuarterCashDetails = [ordered]@{
    'Q3 reported capex'              = 81433
    'Q3 operating cash flow'        = 2600
    'Q3 cash capex'                  = 65100
    'Q3 cash media content'          = 4600
    'Q3 cash lease payments'         = 2000
    'Q3 FCF excluding compute advances' = 16900
    'Q2 FCF excluding compute advances' = 37600
    'Q3 adjusted EBIT excluding new AI products' = 83300
    'Q3 adjusted EBIT'               = 68073
}
# Columns are FY2025 revenue, FY2024 revenue, FY2025 gross profit,
# FY2024 gross profit, 9M2026 revenue, 9M2025 revenue.
$Segments = [ordered]@{
    'VAS'                           = @(369281, 319168, 222296, 181657, 292850, 279361)
    'Marketing Services'            = @(144973, 121374, 83389, 67232, 124785, 103857)
    'FinTech and Business Services' = @(229435, 211956, 116616, 99701, 183826, 168617)
    'Others'                        = @(8077, 7759, 292, 656, 7118, 5560)
}
$ResultsDetail = [ordered]@{
    'FY2025 selling and marketing' = 41727
    'FY2025 general and administrative' = 136127
    'FY2025 Chinese Mainland revenue' = 662119
    'FY2025 total games revenue'    = 241532
    'FY2024 total games revenue'    = 197712
    'FY2025 domestic games revenue' = 164200
    'FY2025 international games revenue' = 77400
    'FY2025 social networks revenue' = 127749
    'FY2024 social networks revenue' = 121456
    'Q3 2026 domestic games revenue' = 47600
    'Q3 2026 international games revenue' = 18900
    'Q3 2026 social networks revenue' = 31800
    'Q3 2026 VAS revenue'       = 98326
    'Q3 2026 VAS gross profit'  = 63017
    'Q3 2026 marketing revenue' = 43049
    'Q3 2026 marketing gross profit' = 22578
    'Q3 2026 FinTech and Business Services revenue' = 63655
    'Q3 2026 FinTech and Business Services gross profit' = 31551
    'FY2025 subsidies and tax rebates' = 4028
    'FY2024 subsidies and tax rebates' = 8689
    '9M2026 FVPL mark gains' = 17873
    '9M2026 disposal and deemed disposal gains' = 7285
    '9M2026 TME audio acquisition gross consideration' = 14000
    '9M2026 TME audio acquisition cash consideration' = 8000
    '9M2026 TME audio acquisition goodwill' = 9200
    'FY2022 revenue' = 554552
    'FY2022 operating profit' = 110827
    'FY2022 parent net income' = 188243
}
$DebtAndAssets = [ordered]@{
    'Sep 2026 cash and equivalents' = 231717
    'Sep 2026 term deposits and other treasury assets' = 294010
    'Sep 2026 borrowings' = 380101
    'Sep 2026 notes payable' = 159328
    'Sep 2026 current borrowings and notes' = 88722
    'Sep 2026 non-current borrowings and notes' = (291379 + 159328)
    'Sep 2026 lease liabilities' = (14587 + 5623)
    'Sep 2026 balance sheet non-controlling interests' = 86363
    'Sep 2026 listed investment fair value' = 505400
    'Sep 2026 unlisted investment carrying value' = 397200
    'Dec 2025 listed investment fair value' = 672700
    'Dec 2025 unlisted investment carrying value' = 363100
    'Dec 2025 gross borrowings and notes' = (250987 + 136746)
    'Dec 2025 net cash' = 107145
    'Dec 2024 gross borrowings and notes' = (199406 + 139209)
    'Dec 2024 net cash' = 76798
    'June 2026 CNY notes 2036' = 11000
    'June 2026 CNY notes 2056' = 4000
    'October 2026 CNY notes 2036' = 20000
    'October 2026 CNY notes 2056' = 6000
}
# Annual maturity buckets include short-term borrowing in the first bucket.
$Fy25BorrowingMaturities = @(42618, 19671, 183771, 4927)
$Fy25NoteMaturities = @(10542, 0, 59880, 66324)
$OctoberUsdNotePrincipal = [decimal]1800
$IssuedSharesOctober = [decimal]9092644829
$OctoberUncancelledBuybacks = [decimal]3759000
$QuarterDilutedSharesMillions = [decimal]9125
$OrdinarySharesPerAdr = [decimal]1
$IndustryFigures = [ordered]@{
    'China games FY2025 industry sales' = 350789
    'China games 1H2026 industry sales' = 188450
    'China 1H2026 major advertising business revenue' = 1037380
    'China 1H2026 internet advertising publishing revenue' = 612100
    'NetEase FY2025 segment revenue' = 92100
    'Alibaba 3Q2026 AI Cloud and Compute revenue' = 60973
    'Kuaishou 3Q2026 online marketing revenue' = 17900
}
$ChinaGameUsersMillionsYr25 = [decimal]683

function Get-DecimalSum {
    param([decimal[]]$Values)
    $Total = [decimal]0
    foreach ($Value in $Values) { $Total += $Value }
    return $Total
}

function Get-UsdBillions {
    param([decimal]$CnyMillions)
    return $CnyMillions / $CnyPerUsd / [decimal]1000
}

function Write-Money {
    param([string]$Label, [decimal]$CnyMillions)
    '{0}: USD {1:N3}bn (CNY {2:N0}m)' -f $Label, (Get-UsdBillions $CnyMillions), $CnyMillions
}

if ((Get-UsdBillions ([decimal]6708)) -ne [decimal]1) { throw 'FX arithmetic check failed.' }
if ((Get-DecimalSum @([decimal]1.25, [decimal]2.75)) -ne [decimal]4) { throw 'Sum check failed.' }
if ($AnnualWorkingCapital.Count -ne 3) { throw 'Expected one working-capital schedule per fiscal year.' }

$Operating = [ordered]@{}
foreach ($Row in $Financials.GetEnumerator()) {
    [decimal[]]$V = $Row.Value
    $Operating[$Row.Key] = @(($V[0] + $V[3] - $V[4]), $V[0], $V[1], $V[2])
}

$Periods = @('LTM Sep 2026', 'FY2025', 'FY2024', 'FY2023')
for ($i = 0; $i -lt $Periods.Count; $i++) {
    ''
    $Periods[$i]
    foreach ($Row in $Operating.GetEnumerator()) { Write-Money $Row.Key $Row.Value[$i] }
    $Da = $Operating['Depreciation excluding right-of-use'][$i] +
          $Operating['Right-of-use depreciation'][$i] +
          $Operating['Intangible and land amortisation'][$i]
    Write-Money 'Total D&A' $Da
    $Ebit = $Operating['Operating profit'][$i] - $Operating['Other operating gains (losses)'][$i]
    Write-Money 'Operating profit excluding net other operating gains (losses)' $Ebit
    'IFRS operating margin: {0:P2}' -f ($Operating['Operating profit'][$i] / $Operating['Revenue'][$i])
    'Effective tax rate: {0:P2}' -f ($Operating['Income tax expense'][$i] / $Operating['Pre-tax income'][$i])

    if ($i -eq 0) {
        $Fcf = Get-DecimalSum $QuarterFcf
        Write-Money 'Management free cash flow, sum of reported rounded quarters' $Fcf
        Write-Money 'Cash capex, media and lease payments combined' ($Operating['Operating cash flow'][$i] - $Fcf)
        $WorkingCapital = (Get-DecimalSum $WorkingCapitalSep26) - (Get-DecimalSum $WorkingCapitalSep25)
        Write-Money 'Balance-sheet working-capital investment proxy' $WorkingCapital
    } else {
        foreach ($Row in $AnnualCash.GetEnumerator()) { Write-Money $Row.Key $Row.Value[$i - 1] }
        $CashReinvestment = [decimal]$AnnualCash['Physical assets and construction cash purchases/prepayments'][$i - 1] +
                            [decimal]$AnnualCash['Intangible asset cash purchases/prepayments'][$i - 1] +
                            [decimal]$AnnualCash['Land use cash purchases net of refunds'][$i - 1]
        Write-Money 'Broad capital and intangible cash investment' $CashReinvestment
        Write-Money 'Cash capex, media and lease payments combined' ($Operating['Operating cash flow'][$i] - $AnnualCash['Management free cash flow'][$i - 1])
        Write-Money 'Cash working-capital investment' (-(Get-DecimalSum $AnnualWorkingCapital[$i - 1]))
    }
}

''
'Segment data'
$SegmentRevenue = [decimal]0
$SegmentGrossProfit = [decimal]0
foreach ($Row in $Segments.GetEnumerator()) {
    $Row.Key
    [decimal[]]$V = $Row.Value
    Write-Money 'FY2025 revenue' $V[0]
    Write-Money 'FY2024 revenue' $V[1]
    Write-Money 'FY2025 gross profit' $V[2]
    Write-Money 'FY2024 gross profit' $V[3]
    Write-Money 'LTM revenue' ($V[0] + $V[4] - $V[5])
    'FY2025 gross margin: {0:P2}; FY2024 gross margin: {1:P2}' -f ($V[2] / $V[0]), ($V[3] / $V[1])
    $SegmentRevenue += $V[0]
    $SegmentGrossProfit += $V[2]
}
if ($SegmentRevenue -ne $Financials['Revenue'][0] -or $SegmentGrossProfit -ne $Financials['Gross profit'][0]) {
    throw 'Segment accounts do not reconcile to the annual report.'
}
$Unallocated = -$ResultsDetail['FY2025 selling and marketing'] - $ResultsDetail['FY2025 general and administrative'] + $Financials['Other operating gains (losses)'][0]
Write-Money 'FY2025 unallocated operating items, net' $Unallocated
if (($SegmentGrossProfit + $Unallocated) -ne $Financials['Operating profit'][0]) { throw 'Operating profit does not reconcile.' }

''
'Other inputs and calculations'
foreach ($Group in @($QuarterCashDetails, $ResultsDetail, $DebtAndAssets, $IndustryFigures)) {
    foreach ($Row in $Group.GetEnumerator()) { Write-Money $Row.Key $Row.Value }
}
$Q3Compute = [decimal]$QuarterCashDetails['Q3 FCF excluding compute advances'] - [decimal]$QuarterFcf[3]
$Q2Compute = [decimal]$QuarterCashDetails['Q2 FCF excluding compute advances'] - [decimal]$QuarterFcf[2]
Write-Money 'Q3 compute advances implied by management FCF bridge' $Q3Compute
Write-Money 'Q2 compute advances implied by management FCF bridge' $Q2Compute
Write-Money 'Q2 and Q3 compute advances' ($Q2Compute + $Q3Compute)
Write-Money 'Q3 operating impact of new AI products on management basis' ([decimal]$QuarterCashDetails['Q3 adjusted EBIT'] - [decimal]$QuarterCashDetails['Q3 adjusted EBIT excluding new AI products'])
$SepGrossDebt = [decimal]$DebtAndAssets['Sep 2026 borrowings'] + [decimal]$DebtAndAssets['Sep 2026 notes payable']
$SepCash = [decimal]$DebtAndAssets['Sep 2026 cash and equivalents'] + [decimal]$DebtAndAssets['Sep 2026 term deposits and other treasury assets']
Write-Money 'September gross debt' $SepGrossDebt
Write-Money 'September qualifying cash and treasury assets' $SepCash
Write-Money 'September net debt' ($SepGrossDebt - $SepCash)
'October new notes, combined CNY and USD principal: USD {0:N3}bn' -f (($OctoberUsdNotePrincipal / [decimal]1000) + (Get-UsdBillions ([decimal]26000)))
$Buckets = @('Within a year', 'One to two years', 'Two to five years', 'Over five years')
for ($i = 0; $i -lt $Buckets.Count; $i++) {
    Write-Money ('FY2025 maturities at carrying value, ' + $Buckets[$i]) ([decimal]$Fy25BorrowingMaturities[$i] + [decimal]$Fy25NoteMaturities[$i])
}
'Quarterly diluted ADR-equivalent count, millions: {0:N3}' -f ($QuarterDilutedSharesMillions / $OrdinarySharesPerAdr)
'October legal issued count, millions: {0:N6}' -f ($IssuedSharesOctober / [decimal]1000000)
'October issued count less uncancelled repurchases, millions: {0:N6}' -f (($IssuedSharesOctober - $OctoberUncancelledBuybacks) / [decimal]1000000)
'FY2025 China games industry revenue per reported user: USD {0:N2}' -f ([decimal]$IndustryFigures['China games FY2025 industry sales'] / $ChinaGameUsersMillionsYr25 / $CnyPerUsd)
