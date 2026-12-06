$ErrorActionPreference = 'Stop'

# USD thousands from the FY2025 10-K and Q3 2026 10-Q, consolidated statements.
# Columns are FY2025, FY2024, FY2023, 9M2026 and 9M2025.
$inputs = [ordered]@{
    NetInterest = @(306473,268065,241516,393260,225579)
    Fees = @(85567,82267,35972,93773,62475)
    Expenses = @(200833,191353,185866,304857,147794)
    Provision = @(4250,3850,4990,9500,3500)
    NetIncome = @(150686,124059,61516,135825,110362)
    DepAmortAccretion = @(14988,16952,18403,4501,10981)
    GrossCapex = @(4092,16919,18567,$null,$null)
    NetCapex = @(1768,16520,18202,10987,1003)
    AccruedAssetsCashFlow = @(-5195,11737,-5343,16608,-2254)
    AccruedLiabilitiesCashFlow = @(3038,-6215,-5236,3157,9829)
    NetLoanInvestment = @(206713,267748,168801,36731,245485)
    SBC = @(7340,6635,6438,12989,5278)
    MortgageServicingRights = @(3771,2750,1540,3944,2226)
    BOLIPurchases = @(0,11500,0,0,0)
    AfsPurchases = @(140392,110336,59734,615344,112035)
    OtherInvestmentPurchases = @(4925,1316,13465,41966,3234)
    NetDepositInflows = @(327087,205884,19045,-77306,207781)
}
$reportedShares = [decimal]20789055
$quarterBasicShares = [decimal]20934161
$quarterDilutedShares = [decimal]21542491
$buybacks = @(@(102662000,653105),@(76561000,646002),@(10134000,92440))
$historicalCycle = @(@(116078,53367,71446),@(129338,62626,80945),@(239961,57920,125737),@(241516,35972,86632),@(268065,82267,155129),@(306473,85567,186957))
# FDIC QBP FRED series QBPQYNTIY and QBPQYTNIY, USD millions.
$industryCycle = @(@(138759.737,69452.363,128753.307,72602.328),@(174315.807,78172.020,174614.737,67595.881))
$ttmInterestOnBorrowings = [decimal]7.606 + [decimal]5.421 - [decimal]5.884
$parent2025Dividends = [decimal]127.500
$parent2025Interest = [decimal]7.587
$quarterEquity = [decimal]2234.240
$quarterIntangibles = [decimal]959.659
$historicalFlows = @(
    @(2019,116078,53367,71446,54988,7311,4392,-2951,9010,5038,57156,2876),
    @(2020,129338,62626,80945,60469,10685,10791,6991,5716,5700,125020,5256),
    @(2021,157955,67364,81122,60652,13857,12791,-10531,1024,7307,76427,4329),
    @(2022,239961,57920,125737,94260,21930,12234,73,-283,7016,731904,2327)
)

$test = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($test,2) -ne [decimal]82.64) { throw 'Decimal calculation check failed.' }
Write-Output "Decimal check: $test (rounds to 82.64)"

$inputs.NetRevenue = @(for ($i = 0; $i -lt 5; $i++) { [decimal]$inputs.NetInterest[$i] + $inputs.Fees[$i] })
$inputs.PreProvision = @(for ($i = 0; $i -lt 5; $i++) { [decimal]$inputs.NetRevenue[$i] - $inputs.Expenses[$i] })
$inputs.Pretax = @(for ($i = 0; $i -lt 5; $i++) { [decimal]$inputs.PreProvision[$i] - $inputs.Provision[$i] })
$inputs.AccrualInvestment = @(for ($i = 0; $i -lt 5; $i++) { -([decimal]$inputs.AccruedAssetsCashFlow[$i] + $inputs.AccruedLiabilitiesCashFlow[$i]) })
foreach ($line in $inputs.Keys) {
    $amounts = $inputs[$line]
    $trailing = if ($null -ne $amounts[3]) { ([decimal]$amounts[0] + $amounts[3] - $amounts[4]) / 1000 } else { 'N/D' }
    '{0} | {1} | {2} | {3} | {4}' -f $line,$trailing,([decimal]$amounts[0]/1000),([decimal]$amounts[1]/1000),([decimal]$amounts[2]/1000)
}

Write-Output ('Point-in-time diluted shares proxy: {0}' -f ($reportedShares + $quarterDilutedShares - $quarterBasicShares))
foreach ($period in $buybacks) {
    Write-Output ('Average repurchase price: {0:F2}' -f ([decimal]$period[0] / $period[1]))
}
$cycleMargins = foreach ($period in $historicalCycle) {
    $revenue = [decimal]$period[0] + $period[1]
    [decimal]$period[2] / $revenue
}
Write-Output ('Pretax margins 2019, 2020, 2022, 2023, 2024 and 2025: {0:P2}, {1:P2}, {2:P2}, {3:P2}, {4:P2}, {5:P2}' -f $cycleMargins)
Write-Output ('Average pretax margin 2019-20: {0:P2}' -f (($cycleMargins[0] + $cycleMargins[1])/2))
Write-Output ('Average pretax margin 2022-24: {0:P2}' -f (($cycleMargins[2] + $cycleMargins[3] + $cycleMargins[4])/3))
foreach ($cycle in $industryCycle) {
    $peak = [decimal]$cycle[0] + [decimal]$cycle[1]
    $trough = [decimal]$cycle[2] + [decimal]$cycle[3]
    Write-Output ('Sector revenue peak {0:F3}bn, trough {1:F3}bn, change {2:P2}' -f ($peak/1000),($trough/1000),($trough/$peak-1))
}
Write-Output ('TTM borrowing interest ${0:F3}m, FY25 parent dividends/interest {1:F2}x' -f $ttmInterestOnBorrowings,($parent2025Dividends/$parent2025Interest))
Write-Output ('September TCE ${0:F3}m, consolidated TTM pretax/borrowing-interest proxy {1:F1}x' -f ($quarterEquity-$quarterIntangibles),(([decimal]222.873+$ttmInterestOnBorrowings)/$ttmInterestOnBorrowings))
Write-Output 'Historic year | net revenue | pretax | net income | D&A/accretion | net capex | accrual investment | SBC | loan net investment | mortgage servicing rights (USD millions)'
foreach ($period in $historicalFlows) {
    $accrualInvestment = -([decimal]$period[7] + $period[8]) / 1000
    '{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9}' -f $period[0],(([decimal]$period[1]+$period[2])/1000),([decimal]$period[3]/1000),([decimal]$period[4]/1000),([decimal]$period[5]/1000),([decimal]$period[6]/1000),$accrualInvestment,([decimal]$period[9]/1000),([decimal]$period[10]/1000),([decimal]$period[11]/1000)
}
