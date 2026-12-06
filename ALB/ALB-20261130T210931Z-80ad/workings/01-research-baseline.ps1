# Amounts in USD thousands, except share counts and conversion ratios.
# Sources: Albemarle FY2025 10-K statements and Notes 12, 19, 25;
# FY2023 10-K statements for FY2021-22; Q3 2026 10-Q statements and Notes 6, 9, 13, 18.
[decimal]$thousand = 1000
[decimal[]]$workingCapital2025 = 47315, 212351, 4027, 144208, -16063, -36753
[decimal[]]$workingCapital2024 = 555218, 1055036, 244987, -462839, -399398, -140099
[decimal[]]$workingCapital2023 = -350655, -353564, -171870, -315220, 31809, 253518
[decimal[]]$workingCapital2022 = -786121, -1609642, -104655, 816194, 470878, -201356
[decimal[]]$workingCapital2021 = -49295, -127401, 17411, 126563, 17376, 127068

# Row columns: FY2025, 9M2026, 9M2025, FY2024, FY2023, FY2022, FY2021.
# Working-capital changes below use the cash flow sign.
$inputs = [ordered]@{
    Revenue                 = [decimal[]](5142733, 4725141, 3714702, 5377526, 9617203, 7320104, 3327957)
    OperatingIncome         = [decimal[]](-367084, 834610, -149698, -1776545, 251881, 2470061, 798434)
    NetIncomeConsolidated   = [decimal[]](-465210, 1144856, -63450, -1135477, 1670543, 2815131, 199942)
    NetIncomeParent         = [decimal[]](-510628, 1095805, -96449, -1179449, 1573476, 2689816, 123672)
    NetIncomeCommon         = [decimal[]](-677378, 970747, -221512, -1316096, 1573476, 2689816, 123672)
    DandA                   = [decimal[]](658678, 482010, 494968, 588638, 429944, 300841, 254000)
    Capex                   = [decimal[]](589801, 250781, 434416, 1680529, 2154542, 1261646, 953667)
    SBC                     = [decimal[]](36627, 25295, 27281, 33062, 38957, 31390, 18818)
    ResearchExpense         = [decimal[]](51398, 21010, 39217, 86720, 85725, 71981, 54026)
    CashAcquisitions        = [decimal[]](0, 0, 0, 0, 426228, 162239, 0)
    CashEquityInvestments   = [decimal[]](239, 178, 180, 270, 1200, 706, 6488)
    CashFromOperations      = [decimal[]](1282267, 1462037, 893782, 687876, 1326583, 1907849, 344257)
    EquityMethodIncome      = [decimal[]](243744, 453207, 203184, 715433, 1854082, 772275, 95770)
    AffiliateDividends      = [decimal[]](93739, 368414, 89048, 358933, 2000862, 801239, 78391)
    MinorityDividendsPaid   = [decimal[]](18169, 56069, 18169, 37194, 105631, 44208, 96136)
    EnergyStorageSales      = [decimal[]](2710035, 3286644, 1950976, 3015121, 7078998, 4660945, 1067430)
    SpecialtiesSales        = [decimal[]](1366435, 1170508, 1017534, 1325983, 1482425, 1759587, 1424197)
}
[decimal]$workingCapitalCash9M2026 = -135859
[decimal]$workingCapitalCash9M2025 = 46478
[decimal]$prefCount = 2299769
[decimal]$lowConversion = 7.618
[decimal]$highConversion = 9.140
[decimal]$commonCount = 118009849
[decimal]$incrementalAwards = 536000
[decimal]$cash = 1845999
[decimal]$currentLongTermDebt = 74602
[decimal]$noncurrentDebt = 1806750
[decimal]$shortTermDebt = 6581
[decimal]$customerPrepayment2025 = 350000
# Source: Q3 2026 earnings presentation slides 8-9 and 22; May 2026 Modeling Deep Dive slide 28.
[decimal]$fy2025SalesVolumeKtLce = 235
[decimal]$q32026SalesVolumeKtLce = 56
[decimal]$q32026EnergyStorageSales = 1118795
[decimal]$q32026EnergyStorageAdjustedEbitda = 560000
[decimal]$fy2025EnergyStorageCashCost = 1805000
[decimal]$q12026EnergyStorageCashCost = 370000
[decimal]$q12026SalesVolumeKtLce = 53
[decimal[]]$energyStorageAdjustedEbitda = 697215, 1834619, 530157
[decimal[]]$specialtiesAdjustedEbitda = 275739, 292578, 207187

# Segment row columns: sales, cost of goods sold, SG&A, other segment items, D&A.
$segments2025 = [ordered]@{
    EnergyStorage = [decimal[]](2710035, 2084515, 185773, 7785, 497903)
    Specialties   = [decimal[]](1366435, 948295, 87981, 9002, 105390)
    Ketjen        = [decimal[]](1066263, 819323, 95809, 26962, 46504)
}

# Check the sign and units of a known trailing calculation before using the bridge.
[decimal]$knownTrailing = (100000 + 90000 - 75000) / $thousand
if ($knownTrailing -ne [decimal]115) { throw 'Trailing bridge check failed.' }

function Sum-Decimal([decimal[]]$values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += $value }
    $total
}

$inputs['WorkingCapitalInvestment'] = [decimal[]](
    -(Sum-Decimal $workingCapital2025),
    -$workingCapitalCash9M2026,
    -$workingCapitalCash9M2025,
    -(Sum-Decimal $workingCapital2024),
    -(Sum-Decimal $workingCapital2023),
    -(Sum-Decimal $workingCapital2022),
    -(Sum-Decimal $workingCapital2021)
)

'USD millions (source amounts were in USD thousands)'
$results = foreach ($line in $inputs.GetEnumerator()) {
    $row = $line.Value
    [pscustomobject]@{
        Line = $line.Key
        TTM = ($row[0] + $row[1] - $row[2]) / $thousand
        FY2025 = $row[0] / $thousand
        NineMonths2026 = $row[1] / $thousand
        NineMonths2025 = $row[2] / $thousand
        FY2024 = $row[3] / $thousand
        FY2023 = $row[4] / $thousand
        FY2022 = $row[5] / $thousand
        FY2021 = $row[6] / $thousand
    }
}
$results | Format-Table -AutoSize

[decimal]$ttmCfo = $inputs.CashFromOperations[0] + $inputs.CashFromOperations[1] - $inputs.CashFromOperations[2]
[decimal]$ttmCapex = $inputs.Capex[0] + $inputs.Capex[1] - $inputs.Capex[2]
[decimal]$ttmCorporateAndOther = ($inputs.Revenue[0] + $inputs.Revenue[1] - $inputs.Revenue[2]) -
    ($inputs.EnergyStorageSales[0] + $inputs.EnergyStorageSales[1] - $inputs.EnergyStorageSales[2]) -
    ($inputs.SpecialtiesSales[0] + $inputs.SpecialtiesSales[1] - $inputs.SpecialtiesSales[2])

'Reported cash flow diagnostics in USD millions'
'FY2025 CFO less customer prepayment: {0}' -f (($inputs.CashFromOperations[0] - $customerPrepayment2025) / $thousand)
'TTM CFO less capex: {0}' -f (($ttmCfo - $ttmCapex) / $thousand)
'TTM corporate and other revenue on current presentation: {0}' -f ($ttmCorporateAndOther / $thousand)
'TTM Energy Storage adjusted EBITDA: {0}' -f (($energyStorageAdjustedEbitda[0] + $energyStorageAdjustedEbitda[1] - $energyStorageAdjustedEbitda[2]) / $thousand)
'TTM Specialties adjusted EBITDA: {0}' -f (($specialtiesAdjustedEbitda[0] + $specialtiesAdjustedEbitda[1] - $specialtiesAdjustedEbitda[2]) / $thousand)

'FY2025 segment operating income proxies in USD millions'
[decimal]$totalProxy = 0
foreach ($segment in $segments2025.GetEnumerator()) {
    $row = $segment.Value
    [decimal]$proxy = $row[0] - $row[1] - $row[2] - $row[3] - $row[4]
    $totalProxy += $proxy
    '{0}: {1}; proxy margin: {2:P2}' -f $segment.Key, ($proxy / $thousand), ($proxy / $row[0])
}
'Unallocated costs and GAAP adjustments (residual): {0}' -f (($inputs.OperatingIncome[0] - $totalProxy) / $thousand)

'Energy Storage unit diagnostics. Volumes are rounded in the disclosures.'
'FY2025 realized revenue per kg LCE: {0:N2}' -f ($inputs.EnergyStorageSales[0] / $fy2025SalesVolumeKtLce / $thousand)
'FY2025 illustrative cash cost per kg LCE: {0:N2}' -f ($fy2025EnergyStorageCashCost / $fy2025SalesVolumeKtLce / $thousand)
'Q1 2026 illustrative cash cost per kg LCE: {0:N2}' -f ($q12026EnergyStorageCashCost / $q12026SalesVolumeKtLce / $thousand)
'Q3 2026 realized revenue per kg LCE: {0:N2}' -f ($q32026EnergyStorageSales / $q32026SalesVolumeKtLce / $thousand)
'Q3 2026 adjusted EBITDA per kg LCE: {0:N2}' -f ($q32026EnergyStorageAdjustedEbitda / $q32026SalesVolumeKtLce / $thousand)

'Capital structure at latest disclosures'
[decimal]$carryingDebt = $currentLongTermDebt + $noncurrentDebt + $shortTermDebt
'Debt carrying value in USD millions: {0}' -f ($carryingDebt / $thousand)
'Debt less cash in USD millions: {0}' -f (($carryingDebt - $cash) / $thousand)
'Preferred common equivalent range: {0} to {1}' -f ($prefCount * $lowConversion), ($prefCount * $highConversion)
'Point-in-time diluted proxy range: {0} to {1}' -f ($commonCount + $incrementalAwards + $prefCount * $lowConversion), ($commonCount + $incrementalAwards + $prefCount * $highConversion)
