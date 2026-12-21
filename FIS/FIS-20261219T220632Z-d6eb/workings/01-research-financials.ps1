# USD millions unless indicated. 2025 10-K pp. 52, 55, 94-96 and Q3 2026 10-Q pp. 3, 7, 30-31.
$annual = [ordered]@{
    Revenue = @(10677, 10127, 9831)
    OperatingIncome = @(1741, 1709, 1447)
    NetIncome = @(385, 1453, -6648)
    NetIncomeFIS = @(382, 1450, -6655)
    DA = @(1883, 1737, 1744)
    PPE = @(154, 97, 115)
    Software = @(835, 720, 665)
    FinancedCapex = @(185, 187, 53)
    SBC = @(181, 186, 120)
    Acquisitions = @(573, 514, 202)
    OperatingCash = @(2608, 2175, 2078)
    GrossInterest = @(391, 351, 713)
    NetInterest = @(367, 250, 621)
    CashInterest = @(401, 396, 696)
}
$nineMonths = @{
    Revenue = @(10126, 7865)
    OperatingIncome = @(1590, 1212)
    NetIncome = @(2956, -126)
    NetIncomeFIS = @(2954, -128)
    DA = @(1969, 1415)
    PPE = @(142, 135)
    Software = @(657, 530)
    FinancedCapex = @(287, 141)
    SBC = @(146, 136)
    Acquisitions = @(7859, 574)
    OperatingCash = @(2183, 1850)
    NetInterest = @(596, 279)
    CashInterest = @(619, 334)
}
# Signed cash flow bridge, with contract cost investments identified separately.
$wcAnnual = @(
    @(-246, 44, 14, -135, -469, 64, 218),
    @(-94, -84, 2, -205, -509, 31, 72),
    @(341, 0, -3, -155, -418, 29, 91)
)
$wcNineMonths = @(
    @(-76, 39, 3, -169, -292, -88, -238),
    @(59, 50, 4, -1, -304, -37, -101)
)
$basicShares = [decimal]515470244
$estimatedDilution = [decimal]1000000
$reportedDebt = [decimal]20769
$cash = [decimal]740
$repurchases = @(@(500, 9), @(4000, 54), @(1300, 18), @(93, 1.9))
$bankingYears = @([decimal]6743, [decimal]6892, [decimal]7285)
$capitalYears = @([decimal]2766, [decimal]2979, [decimal]3196)

# Additional accounting and historical calculations, USD millions unless otherwise shown.
$fy25 = @{ Equity = 13902; Debt = 13082; Cash = 599; Investment = 3681; EBIT = 1741; Tax = 265; PretaxBeforeEquity = 1176 }
$fy24 = @{ Equity = 15700; Debt = 11290; Cash = 834; Investment = 3858 }
$legacy2025Revenue = [decimal]10677
$combined2025Revenue = [decimal]13186
$nineMonths2025 = [decimal]7865
$nineMonths2025ProForma = [decimal]9718
$nineMonths2026ProForma = [decimal]10181
$nineMonths2026Reported = [decimal]10126
$nineMonthsActualIssuer = [decimal]1920
$q3Issuer = [decimal]662
$issuerReportedTransactionFloorBillions = [decimal]40
$capital2026 = [decimal]2456
$bank2026 = [decimal]7405
$capitalRecurring = [decimal]1829
$bankRecurring = [decimal]6285
$otherRecurring = [decimal]240
$issuer2025Ebitda = [decimal]1100
$issuerConsideration = [decimal]13473

# Historical FIS consolidated populations. 2010 10-K and 2021 10-K statements.
$cycleFinancials = [ordered]@{
    '2008' = @(3359.5, 336.4, 214.8, 439.4, 255.4, 60.7, 178.7, 19.9)
    '2009' = @(3711.1, 285.6, 105.9, 434.0, 212.5, 71.0, 160.0, -435.9)
    '2010' = @(5269.5, 801.1, 404.5, 619.5, 314.0, 58.7, 181.2, 403.2)
    '2019' = @(10333, 503, 298, 2444, 828, 402, 628, 6632)
    '2020' = @(12552, 552, 158, 3714, 1129, 283, 866, 469)
    '2021' = @(13877, 1055, 417, 4015, 1251, 383, 931, 767)
}
$cycleWorkingCapital = @{
    '2008' = @(-39.1, 8.1, -12.7, -62.1, 9.6, -143.5)
    '2009' = @(92.7, 5.3, 30.7, -58.7, 50.3, -106.6)
    '2010' = @(-21.3, -61.8, 8.6, -56.9, -25.3, 80.0)
    '2019' = @(-161, -165, -112, -379, 40, -74)
    '2020' = @(-75, 862, -278, -473, 58, 217)
    '2021' = @(-552, 653, -526, -453, 23, 391)
}
$disposalCashTaxes = [decimal]477
$swapCouponLtm = [decimal]112

function Sum-Decimals ($items) {
    $total = [decimal]0
    foreach ($item in $items) { $total += [decimal]$item }
    $total
}
if ((Sum-Decimals @('0.10','0.20')) -ne [decimal]'0.30') { throw 'Decimal check failed' }
$annual['WorkingCapitalInvestment'] = @($wcAnnual | ForEach-Object { -(Sum-Decimals $_) })
$nineMonths['WorkingCapitalInvestment'] = @($wcNineMonths | ForEach-Object { -(Sum-Decimals $_) })
$annual['ContractCostInvestment'] = @($wcAnnual | ForEach-Object { -[decimal]$_[4] })
$nineMonths['ContractCostInvestment'] = @($wcNineMonths | ForEach-Object { -[decimal]$_[4] })
$ttm = @{}
foreach ($key in $annual.Keys) {
    $years = $annual[$key]
    $interims = $nineMonths[$key]
    $trailing = $null
    if ($interims) {
        $trailing = [decimal]$years[0] + [decimal]$interims[0] - [decimal]$interims[1]
        $ttm[$key] = $trailing
    }
    '| {0} | {1} | {2} | {3} | {4} |' -f $key,$trailing,$years[0],$years[1],$years[2]
}
'Cash capex TTM/2025/2024/2023 = {0}/{1}/{2}/{3}' -f ($ttm.PPE+$ttm.Software),($annual.PPE[0]+$annual.Software[0]),($annual.PPE[1]+$annual.Software[1]),($annual.PPE[2]+$annual.Software[2])
'Total capex TTM/2025/2024/2023 = {0}/{1}/{2}/{3}' -f ($ttm.PPE+$ttm.Software+$ttm.FinancedCapex),($annual.PPE[0]+$annual.Software[0]+$annual.FinancedCapex[0]),($annual.PPE[1]+$annual.Software[1]+$annual.FinancedCapex[1]),($annual.PPE[2]+$annual.Software[2]+$annual.FinancedCapex[2])
'TTM operating income / cash interest = {0:N2}x' -f ($ttm.OperatingIncome/$ttm.CashInterest)
'9M 2026 operating income / net interest = {0:N2}x' -f ([decimal]$nineMonths.OperatingIncome[0]/[decimal]$nineMonths.NetInterest[0])
'TTM operating income / net interest = {0:N2}x' -f ($ttm.OperatingIncome/$ttm.NetInterest)
'Reported net debt = {0}' -f ($reportedDebt-$cash)
'Latest-date diluted shares proxy = {0}' -f ($basicShares+$estimatedDilution)
'Indicative average repurchase prices from rounded inputs, 2023/2024/2025/9M26:'
foreach ($item in $repurchases) { '{0:N2}' -f ([decimal]$item[0]/[decimal]$item[1]) }
'Consolidated historical growth 2024/2025 = {0:P2}/{1:P2}' -f (([decimal]$annual.Revenue[1]/[decimal]$annual.Revenue[2])-1),(([decimal]$annual.Revenue[0]/[decimal]$annual.Revenue[1])-1)
'Banking historical growth 2024/2025 = {0:P2}/{1:P2}' -f (($bankingYears[1]/$bankingYears[0])-1),(($bankingYears[2]/$bankingYears[1])-1)
'Capital Markets historical growth 2024/2025 = {0:P2}/{1:P2}' -f (($capitalYears[1]/$capitalYears[0])-1),(($capitalYears[2]/$capitalYears[1])-1)
'2026 nine-month Banking share of sales = {0:P1}' -f ([decimal]7405/[decimal]10126)
'2026 nine-month cash capex and software share = {0:P2}, {1:P1}' -f ([decimal]799/[decimal]10126),([decimal]657/[decimal]799)
'Legacy software capex shares of annual revenue, 2025/2024/2023:'
for ($index = 0; $index -lt 3; $index++) { '{0:P2}' -f ([decimal]$annual.Software[$index]/[decimal]$annual.Revenue[$index]) }
'2025 banking and capital markets EBITDA margins = {0:P1}/{1:P1}' -f ([decimal]3165/[decimal]7285),([decimal]1657/[decimal]3196)
'2025 banking and capital markets EBITDA less attributable D&A, proxy only = {0}/{1}' -f (3165-740),(1657-426)

$invested25 = [decimal]$fy25.Equity + $fy25.Debt - $fy25.Cash - $fy25.Investment
$invested24 = [decimal]$fy24.Equity + $fy24.Debt - $fy24.Cash - $fy24.Investment
$taxFraction = [decimal]$fy25.Tax / $fy25.PretaxBeforeEquity
$nopat = [decimal]$fy25.EBIT * (1 - $taxFraction)
$combinedLtm = $combined2025Revenue + $nineMonths2026ProForma - $nineMonths2025ProForma
$issuerLtm = ($combined2025Revenue - $legacy2025Revenue) - ($nineMonths2025ProForma - $nineMonths2025) + $nineMonthsActualIssuer + ($nineMonths2026ProForma - $nineMonths2026Reported)
'FY25 book capital at opening/closing {0}/{1}, NOPAT {2:N0}, ROIC {3:P2}' -f $invested24,$invested25,$nopat,($nopat/(($invested25+$invested24)/2))
'Full-scope LTM {0}; issuer component proxy {1}; derived gross slice of USD per transaction at 40bn floor {2:N4}' -f $combinedLtm,$issuerLtm,($issuerLtm/(1000*$issuerReportedTransactionFloorBillions))
'GAAP pro forma 9M growth {0:P2}; current recurring total, bank, capital markets {1:P2}, {2:P2}, {3:P2}' -f (($nineMonths2026ProForma/$nineMonths2025ProForma)-1),(($bankRecurring+$capitalRecurring+$otherRecurring)/$nineMonths2026Reported),($bankRecurring/$bank2026),($capitalRecurring/$capital2026)
'Reported standalone issuer 2026 nine-month pretax margin {0:P2}; Q3 annualized revenue {1}' -f ([decimal]110/$nineMonthsActualIssuer),($q3Issuer*4)
'Historical margins 2008/2009/2010 and through-cycle simple average:'
$historicalMargins = @(([decimal]336.4/[decimal]3359.5),([decimal]285.6/[decimal]3711.1),([decimal]801.1/[decimal]5269.5))
$historicalMargins | ForEach-Object { '{0:P2}' -f $_ }
'{0:P2}' -f ((Sum-Decimals $historicalMargins)/3)
'Historical margins 2019/2020/2021 and through-cycle simple average:'
$recentMargins = @(([decimal]503/10333),([decimal]552/12552),([decimal]1055/13877))
$recentMargins | ForEach-Object { '{0:P2}' -f $_ }
'{0:P2}' -f ((Sum-Decimals $recentMargins)/3)


'FY25 Issuer carveout EBITDA margin {0:P2}; price / historical EBITDA {1:N2}x; gross EBITDA yield {2:P2}' -f ($issuer2025Ebitda/($combined2025Revenue-$legacy2025Revenue)),($issuerConsideration/$issuer2025Ebitda),($issuer2025Ebitda/$issuerConsideration)
'FY25 Issuer revenue and EBITDA dollars per transaction using 40bn floor: {0:N4} and {1:N4}' -f (($combined2025Revenue-$legacy2025Revenue)/(1000*$issuerReportedTransactionFloorBillions)),($issuer2025Ebitda/(1000*$issuerReportedTransactionFloorBillions))

'LTM CFO less cash capex plus Worldpay cash disposition tax: {0}' -f ($ttm.OperatingCash - $ttm.PPE - $ttm.Software + $disposalCashTaxes)
'LTM cash interest coverage inclusive of investing-classified financing swap coupon: {0:N2}x' -f ($ttm.OperatingIncome/($ttm.CashInterest+$swapCouponLtm))
'Year | Revenue | Operating income | Income attributable to FIS | D&A | Cash capex | SBC | Software in capex | Net acquisition cash investment | Working-capital cash investment'
foreach ($year in $cycleFinancials.Keys) {
    $workingCapital = -(Sum-Decimals $cycleWorkingCapital[$year])
    ($year, ($cycleFinancials[$year] -join ' | '), $workingCapital) -join ' | '
}
