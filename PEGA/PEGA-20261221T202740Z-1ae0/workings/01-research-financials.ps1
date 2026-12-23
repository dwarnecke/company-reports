$ErrorActionPreference = 'Stop'

# Inputs are USD thousands, except common shares (count or thousands as labeled).
# PEGA 2025 10-K, Item 8 pp. 37-42 and Notes 2, 17, 18 and 20.
# FY2023 cash legal fees from the 2024 10-K, Item 7, Cash Flow supplemental table.
# PEGA September 2026 10-Q, Item 1 pp. 3-8 and Notes 9-10, 14-16, and Item 2.
$history = @(
    [ordered]@{Period='FY2025'; Revenue=1745812; DirectCost=421382; SalesMarketing=578637; Research=312681; GeneralAdmin=148722; Ebit=263100; NetIncome=393437; DA=13699; Capex=14504; Sbc=155239; CommissionAmortization=68573; CashFlow=505227; Litigation=9750; Restructuring=11540; Interest=1285; LegalCash=35484; TaxRelease=175000; Cloud=695902; Maintenance=314593; License=507368; Consulting=227949; Buybacks=499689; CashTax=21630 }
    [ordered]@{Period='FY2024'; Revenue=1497180; DirectCost=390665; SalesMarketing=534780; Research=298074; GeneralAdmin=112848; Ebit=123882; NetIncome=99189; DA=17585; Capex=7712; Sbc=142718; CommissionAmortization=62269; CashFlow=345926; Litigation=32403; Restructuring=4528; Interest=6835; LegalCash=16197; TaxRelease=0; Cloud=558734; Maintenance=323304; License=401869; Consulting=213273; Buybacks=68057; CashTax=82317 }
    [ordered]@{Period='FY2023'; Revenue=1432616; DirectCost=378483; SalesMarketing=559177; Research=295512; GeneralAdmin=96743; Ebit=80954; NetIncome=67808; DA=18746; Capex=16781; Sbc=143352; CommissionAmortization=59461; CashFlow=217785; Litigation=0; Restructuring=21747; Interest=6876; LegalCash=14645; TaxRelease=0; Cloud=461328; Maintenance=331856; License=417726; Consulting=221706; Buybacks=0; CashTax=11664 }
    [ordered]@{Period='9M2026'; Revenue=1244048; DirectCost=318629; SalesMarketing=464765; Research=240526; GeneralAdmin=130925; Ebit=68646; NetIncome=60190; DA=9303; Capex=14474; Sbc=110720; CommissionAmortization=46552; CashFlow=304299; Litigation=16000; Restructuring=4557; Interest=153; LegalCash=32864; TaxRelease=0; Cloud=637890; Maintenance=222498; License=232458; Consulting=151202; Buybacks=432700; CashTax=22609 }
    [ordered]@{Period='9M2025'; Revenue=1241495; DirectCost=317917; SalesMarketing=425329; Research=231826; GeneralAdmin=107724; Ebit=158737; NetIncome=158863; DA=9414; Capex=8485; Sbc=121196; CommissionAmortization=50494; CashFlow=346796; Litigation=0; Restructuring=-38; Interest=1172; LegalCash=15022; TaxRelease=0; Cloud=502415; Maintenance=235288; License=329153; Consulting=174639; Buybacks=394689; CashTax=7993 }
)
$annualOperatingBalanceCashFlows = @(
    ,@(19191,-1253,24635,76707,-64803,-15049)
    ,@(79034,-50005,-7115,48360,-57628,6509)
    ,@(-57602,11360,-8777,45123,-44529,-23581)
)
$interimOperatingBalanceCashFlows = @(64913,5690)
$investmentGains = @(20473,869,10841,-1595,19438)
$basicShares = 163663545
$optionDilution = 3170000
$rsuDilution = 1715000
$septemberCommonShares = 163580
$cash = 202190
$marketableSecurities = 107521
$domesticCashAndSecurities = 101700
$ventureInvestments = 21313
$facility = 200000
$septemberLettersOfCredit = 1700
$taxRateForHistoricalReturn = 0.25
$yearEndEquity = @(130843,353838,585480,787381)
$yearEndBorrowings = @(593609,499368,467470,0)
$yearEndCashAndSecurities = @(297221,423338,739973,425799)

function Format-Millions($Number) {
    if ($null -eq $Number) { return 'ND' }
    return ('{0:N3}' -f ($Number / 1000))
}

for ($index = 0; $index -lt 3; $index++) {
    $history[$index]['WorkingCapital'] = -($annualOperatingBalanceCashFlows[$index] | Measure-Object -Sum).Sum
}
$history[3]['WorkingCapital'] = -$interimOperatingBalanceCashFlows[0]
$history[4]['WorkingCapital'] = -$interimOperatingBalanceCashFlows[1]
for ($index = 0; $index -lt $history.Count; $index++) {
    $history[$index]['InvestmentGain'] = $investmentGains[$index]
}

$ttm = [ordered]@{Period='TTM'}
foreach ($metric in $history[0].Keys) {
    if ($metric -ne 'Period') {
        $ttm[$metric] = $history[0][$metric] + $history[3][$metric] - $history[4][$metric]
    }
}
$displayPeriods = @($ttm) + $history[0..2]
foreach ($period in $displayPeriods + $history[3..4]) {
    $period['GrossProfit'] = $period.Revenue - $period.DirectCost
    $period['Opex'] = $period.GrossProfit - $period.Ebit
    $period['Fcf'] = $period.CashFlow - $period.Capex
    $period['FcfLessSbc'] = $period.Fcf - $period.Sbc
}

$financialRows = [ordered]@{
    Revenue='Revenue'; GrossProfit='Gross profit'; Ebit='Operating income'; NetIncome='Net income'
    DA='Depreciation and intangible amortization'; Capex='Cash capex'; WorkingCapital='Operating-balance investment'
    Sbc='Stock-based compensation'; Research='R&D expensed'; CommissionAmortization='Deferred commission amortization'
    Litigation='Litigation settlements, net, expensed'; Restructuring='Restructuring expense'
    LegalCash='Cash for outside-ordinary-course legal fees'; TaxRelease='One-time deferred tax valuation-allowance release'
    InvestmentGain='Net investment gain (loss), nonoperating'
    Interest='Gross interest expense'; CashTax='Cash income taxes paid, net'; CashFlow='Operating cash flow'
    Fcf='Operating cash flow less capex'; FcfLessSbc='Operating cash flow less capex and expensed SBC'
}
$financialTable = @(
    '| Line ($m) | TTM Sep. 2026 | FY2025 | FY2024 | FY2023 |'
    '|---|---:|---:|---:|---:|'
)
foreach ($metric in $financialRows.Keys) {
    $cells = foreach ($period in $displayPeriods) { Format-Millions $period[$metric] }
    $financialTable += '| ' + $financialRows[$metric] + ' | ' + ($cells -join ' | ') + ' |'
}
$financialTable += '| Cash acquisitions and separately reported purchases of intangibles | None separately reported | None separately reported | None separately reported | None separately reported |'
$financialTable += '| Product R&D capitalized | ND | 0 | 0 | 0 |'
$financialTable | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding UTF8
$financialTable

$segmentDescriptions = [ordered]@{
    Cloud='Pega Cloud (revenue stream)'
    Maintenance='Maintenance (revenue stream)'
    License='Subscription license (revenue stream)'
    Consulting='Consulting (revenue stream)'
}
$segmentTable = @(
    '| Segment or revenue stream | What it sells and how it earns | FY2025 revenue ($m) | FY2024 revenue ($m) | FY2025 operating income ($m) |'
    '|---|---|---:|---:|---:|'
    ('| Enterprise software and services | Single reported segment providing workflow, case management, customer engagement and decisioning | {0} | {1} | {2} |' -f (Format-Millions $history[0].Revenue),(Format-Millions $history[1].Revenue),(Format-Millions $history[0].Ebit))
)
$streamDetails = @{
    Cloud='Hosted platform and software, recognized over the contract term'
    Maintenance='Support and updates, principally for client-managed deployments, recognized over time'
    License='Client-managed software, mainly term licenses, generally recognized on delivery'
    Consulting='Implementation, training and related services, recognized as delivered'
}
foreach ($metric in $segmentDescriptions.Keys) {
    $segmentTable += ('| {0} | {1} | {2} | {3} | ND |' -f $segmentDescriptions[$metric],$streamDetails[$metric],(Format-Millions $history[0][$metric]),(Format-Millions $history[1][$metric]))
}
$segmentTable += ('| Unallocated across streams | Consolidated operating expenses below stream gross profit, already in segment operating income | n/a | n/a | ({0}) |' -f (Format-Millions $history[0].Opex))
$segmentTable | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-segments.md') -Encoding UTF8
$segmentTable

$availableFacility = $facility - $septemberLettersOfCredit
$dilutedShares = $basicShares + $optionDilution + $rsuDilution
'Estimated diluted shares: {0:N0}' -f $dilutedShares
'Cash and securities plus indicative unused facility: ${0:N3}m' -f (($cash + $marketableSecurities + $availableFacility) / 1000)
'Domestic cash and securities plus indicative unused facility: ${0:N3}m' -f (($domesticCashAndSecurities + $availableFacility) / 1000)
'Latest financial assets separately from cash and marketable securities, venture at published fair value: ${0:N3}m' -f ($ventureInvestments / 1000)
'TTM GAAP EBIT/interest: {0:N1}x' -f ($ttm.Ebit / $ttm.Interest)
'FY2024 GAAP EBIT/interest: {0:N1}x' -f ($history[1].Ebit / $history[1].Interest)
'9M 2026 net share reduction: {0:P2}' -f (1 - $septemberCommonShares / 170347)
'FY2025 buybacks / cash flow less capex: {0:P1}' -f ($history[0].Buybacks / $history[0].Fcf)
'9M 2026 buybacks / cash flow less capex: {0:P1}' -f ($history[3].Buybacks / $history[3].Fcf)

$returnTable = @(
    '| Year | Beginning and ending invested capital ($m) | GAAP operating margin | Book ROIC proxy |'
    '|---|---:|---:|---:|'
)
for ($index = 0; $index -lt 3; $index++) {
    $start = $yearEndEquity[$index] + $yearEndBorrowings[$index] - $yearEndCashAndSecurities[$index]
    $end = $yearEndEquity[$index+1] + $yearEndBorrowings[$index+1] - $yearEndCashAndSecurities[$index+1]
    $year = $history[2-$index]
    $roic = $year.Ebit * (1 - $taxRateForHistoricalReturn) / (($start + $end) / 2)
    $returnTable += ('| {0} | {1} to {2} | {3:P2} | {4:P2} |' -f $year.Period,(Format-Millions $start),(Format-Millions $end),($year.Ebit/$year.Revenue),$roic)
}
$returnTable | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-returns.md') -Encoding UTF8
$returnTable
'TTM growth from FY2023, annualized over 2.75 years: {0:P2}' -f ([math]::Pow($ttm.Revenue / $history[2].Revenue, 1/2.75) - 1)
'FY23 to FY25 CAGR: {0:P2}' -f ([math]::Pow($history[0].Revenue / $history[2].Revenue, 1/2) - 1)
'FY25 annual growth: {0:P2}' -f ($history[0].Revenue/$history[1].Revenue - 1)
'TTM operating margin: {0:P2}' -f ($ttm.Ebit / $ttm.Revenue)
'9M operating margins 2025, 2026: {0:P2}, {1:P2}' -f ($history[4].Ebit/$history[4].Revenue),($history[3].Ebit/$history[3].Revenue)
'9M 2026 revenue y/y: {0:P2}' -f ($history[3].Revenue/$history[4].Revenue - 1)
'TTM streams, Cloud, Maintenance, License, Consulting ($m): {0}, {1}, {2}, {3}' -f (Format-Millions $ttm.Cloud),(Format-Millions $ttm.Maintenance),(Format-Millions $ttm.License),(Format-Millions $ttm.Consulting)
