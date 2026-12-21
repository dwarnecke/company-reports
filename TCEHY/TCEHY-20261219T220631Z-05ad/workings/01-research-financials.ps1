$ErrorActionPreference = 'Stop'
$cnyPerUsd = [decimal]6.70269
$cnyPerHkd = [decimal]0.85591
$cnyPerEur = [decimal]7.16222

# RMB millions. Columns are FY25, FY24, FY23, FY22, 9M26 and 9M25.
$filed = [ordered]@{
    Revenue              = @(751766, 660257, 609015, 554552, 608579, 557395)
    GrossProfit          = @(422593, 349246, 293109, 238746, 345609, 314304)
    OperatingProfit      = @(241562, 208099, 160074, 110827, 193798, 181224)
    NetIncome            = @(229801, 196467, 118048, 188709, 182508, 170712)
    ParentNetIncome      = @(224842, 194073, 115216, 188243, 177727, 166582)
    DepreciationPPE      = @(26580, 21141, 19908, 21724, 29882, 18668)
    DepreciationLeases   = @(6219, 6191, 6397, 6720, 4881, 4581)
    Amortisation         = @(33229, 28881, 32703, 32772, 21221, 24676)
    ReportedCapex        = @(79198, 76760, 23893, 18014, 166153, 59566)
    OperatingSBC         = @(31859, 23424, 22782, 26248, 20228, 24649)
    EquitySettledSBC     = @(25660, 20702, 21073, 24949, 16500, 19738)
    ResearchExpense      = @(85747, 70686, 64078, 61401, 82182, 61983)
    OperatingCashFlow   = @(303052, 258521, 221962, 146091, 156713, 236577)
    InterestExpense     = @(13456, 12447, 11885, 9985, 10018, 10133)
    MediaAmortisation    = @(30323, 26166, 0, 0, 18741, 22510)
}
$annualCash = [ordered]@{
    CashPPE                         = @(87482, 62927, 21008, 22679)
    CashIntangibles                 = @(25399, 26394, 26042, 27645)
    AcquisitionCashNet              = @(11541, 7847, 7633, 12267)
    AssociateAcquisitionsCash       = @(24637, 1967, 5625, 11602)
}
$workingCapitalCash = @(
    ,@(-1242, -89, 17007, 13741, -18745, -331, 6143)
    ,@(-1048, 20, 2632, 10872, -6765, -363, 16533)
    ,@(-1010, 1882, 5469, 8044, 1349, -322, 3821)
    ,@(4336, -1201, -5840, -6518, -4851, 2239, -6637)
)
# Inventory, A/R, current and non-current prepayments, A/P, other current accruals,
# other current taxes, current and non-current deferred revenue. Sep26 and Sep25.
$workingCapitalBalances = @(
    ,@(727, 50062, 160469, 162901, 199176, 92438, 5474, 129400, 1994)
    ,@(550, 52357, 103016, 24556, 128749, 83354, 4601, 122039, 3852)
)
# Segment FY25, FY24, nine months 2026, nine months 2025 and FY25 gross profit.
$segments = [ordered]@{
    VAS = @(369281, 319168, 292850, 279361, 222296)
    Marketing = @(144973, 121374, 124785, 103857, 83389)
    FinTechBusiness = @(229435, 211956, 183826, 168617, 116616)
    Others = @(8077, 7759, 7118, 5560, 292)
}
$recentCapital = [ordered]@{
    Cash = 231717
    TermDepositsAndOthers = 294010
    BankBorrowings = 380101
    Notes = 159328
    DebtDueWithinYear = 88722
    Leases = 20210
    ListedInvestments = 505400
    UnlistedInvestments = 397200
    ComputePrepaymentQ3 = 86000
    ComputeInfraOperatingCostQ3 = 19991
    ComputeInfraOperatingCostQ3Prior = 8623
    NewNotesCny = 26000
}
# HKD billions and million shares, including only issuer repurchases.
$buybacks = @(
    ,@(49.4, 152.2057)
    ,@(112.00338392644, 307.2385)
    ,@(80.03629957820, 153.4150)
    ,@(7.03225951704, 15.8676)
)
$latestIssuedMillions = [decimal]9090.558139
$q3IssuedMillions = [decimal]9092.605595
$q3WeightedBasicMillions = [decimal]9011
$q3DilutionAdjustmentMillions = [decimal]114
$q3WeightedDilutedPriorMillions = [decimal]9232
$cashCapexQuarterlyCnyBillion = @(22.4, 37.0, 59.3, 65.1)
$cashContentQuarterlyCnyBillion = @(8.1, 5.9, 5.0, 4.6)
$ttmGamesCnyBillion = @(38.2, 45.4, 47.3, 47.6, 21.1, 18.8, 18.6, 18.9)
$financialAssets = @{ FY24Listed = 569.8; FY24Unlisted = 335.6; FY25Listed = 672.7; FY25Unlisted = 363.1; FY25Return = 29.738 }

function Convert-CnyMillion([decimal]$amount) { $amount / $cnyPerUsd / [decimal]1000 }
function Convert-HkdBillion([decimal]$amount) { $amount * $cnyPerHkd / $cnyPerUsd }
function Format-Usd([decimal]$amount) { '{0:N2}' -f (Convert-CnyMillion $amount) }
function Get-Ttm($row) { [decimal]$row[0] + [decimal]$row[4] - [decimal]$row[5] }
function Get-WorkingCapital($row) {
    [decimal]$row[0] + [decimal]$row[1] + [decimal]$row[2] + [decimal]$row[3] -
        [decimal]$row[4] - [decimal]$row[5] - [decimal]$row[6] - [decimal]$row[7] - [decimal]$row[8]
}
if ((Convert-CnyMillion 6702.69) -ne [decimal]1 -or (Get-Ttm @(10, 0, 0, 0, 8, 6)) -ne [decimal]12) {
    throw 'Known FX or trailing-year test failed.'
}
$filed['DA'] = @(0..5 | ForEach-Object {
    [decimal]$filed.DepreciationPPE[$_] + [decimal]$filed.DepreciationLeases[$_] + [decimal]$filed.Amortisation[$_]
})
'USD billions | TTM FY25 FY24 FY23 FY22 | trailing calculation inputs FY25/9M26/9M25 in CNYm'
foreach ($entry in $filed.GetEnumerator()) {
    if ($entry.Key -eq 'MediaAmortisation') {
        "{0}: {1} {2} {3} undisclosed undisclosed | {4}/{5}/{6}" -f $entry.Key, (Format-Usd (Get-Ttm $entry.Value)), (Format-Usd $entry.Value[0]), (Format-Usd $entry.Value[1]), $entry.Value[0], $entry.Value[4], $entry.Value[5]
        continue
    }
    $row = $entry.Value
    $usd = @((Get-Ttm $row), $row[0], $row[1], $row[2], $row[3]) | ForEach-Object { Format-Usd $_ }
    "{0}: {1} | {2}/{3}/{4}" -f $entry.Key, ($usd -join ' '), $row[0], $row[4], $row[5]
}
foreach ($entry in $annualCash.GetEnumerator()) {
    "{0}: {1}" -f $entry.Key, (($entry.Value | ForEach-Object { Format-Usd $_ }) -join ' ')
}
$workingCapitalTtm = (Get-WorkingCapital $workingCapitalBalances[0]) - (Get-WorkingCapital $workingCapitalBalances[1])
"WorkingCapitalInvestmentTTMProxy: {0} (CNYm {1})" -f (Format-Usd $workingCapitalTtm), $workingCapitalTtm
$workingCapitalCash | ForEach-Object {
    $investment = [decimal]0
    foreach ($item in $_) { $investment -= [decimal]$item }
    "AnnualWorkingCapitalInvestment: {0} (CNYm {1})" -f (Format-Usd $investment), $investment
}
foreach ($entry in $segments.GetEnumerator()) {
    $row = $entry.Value
    "{0}: FY25 {1}; FY24 {2}; TTM {3}; FY25 gross {4}; FY25 margin {5:P1}" -f $entry.Key,
        (Format-Usd $row[0]), (Format-Usd $row[1]), (Format-Usd ($row[0] + $row[2] - $row[3])),
        (Format-Usd $row[4]), ([decimal]$row[4] / [decimal]$row[0])
}
foreach ($entry in $recentCapital.GetEnumerator()) {
    "{0}: {1}" -f $entry.Key, (Format-Usd $entry.Value)
}
"Unallocated expenses, FY25: {0}" -f (Format-Usd ($filed.OperatingProfit[0] - $filed.GrossProfit[0]))
"TTM operating profit / gross interest: {0:N2}x" -f ((Get-Ttm $filed.OperatingProfit) / (Get-Ttm $filed.InterestExpense))
"Current diluted approximation (million): {0:N2}; Q3 prior diluted: {1:N2}" -f ($latestIssuedMillions - ($q3IssuedMillions - $q3WeightedBasicMillions) + $q3DilutionAdjustmentMillions), $q3WeightedDilutedPriorMillions
foreach ($row in $buybacks) {
    'Buybacks total ${0:N2}bn, ${1:N2} per share' -f (Convert-HkdBillion $row[0]), ((Convert-HkdBillion $row[0]) * [decimal]1000 / [decimal]$row[1])
}
function Add-Decimal($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    $sum
}
"TTM cash capex and content, USD bn: {0:N2} and {1:N2}" -f ((Add-Decimal $cashCapexQuarterlyCnyBillion) / $cnyPerUsd), ((Add-Decimal $cashContentQuarterlyCnyBillion) / $cnyPerUsd)
"TTM domestic and international games, USD bn: {0:N2} and {1:N2}" -f ((Add-Decimal $ttmGamesCnyBillion[0..3]) / $cnyPerUsd), ((Add-Decimal $ttmGamesCnyBillion[4..7]) / $cnyPerUsd)
$portfolioBalance = (Add-Decimal @($financialAssets.FY24Listed, $financialAssets.FY24Unlisted, $financialAssets.FY25Listed, $financialAssets.FY25Unlisted)) / [decimal]2
"FY25 accounting return / average indicated portfolio: {0:P2}" -f ([decimal]$financialAssets.FY25Return / $portfolioBalance)
"Ubisoft announced amount, USD bn: {0:N3}" -f ([decimal]0.448 * $cnyPerEur / $cnyPerUsd)
