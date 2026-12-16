$ErrorActionPreference = 'Stop'
$annual = [ordered]@{
    Sales = 70329, 53108, 59540
    GrossProfit = 3409, 3393, 4845
    SGA = 2113, 1776, 1715
    NetIncome = 843, 1188, 2337
    ParentNetIncome = 816, 1137, 2243
    DA = 703, 468, 451
    Capex = 1723, 1376, 1122
    SBC = 73, 65, 69
    AcquisitionsNetCash = 4201, 0, 0
    AffiliateInvestment = 72, 61, 136
    OtherInvestmentPayments = 2995, 1285, 69
    OtherInvestmentProceeds = 2753, 887, 49
    CFO = 844, 1900, 3308
    GrossInterest = 628, 471, 516
}
$interim = @{
    Sales = 69706, 46567
    GrossProfit = 3779, 2398
    SGA = 1742, 1476
    NetIncome = 1129, 755
    ParentNetIncome = 1064, 721
    DA = 742, 477
    Capex = 1163, 1185
    SBC = 70, 54
    AcquisitionsNetCash = 105, 4116
    AffiliateInvestment = 56, 69
    OtherInvestmentPayments = 1155, 2471
    OtherInvestmentProceeds = 1596, 1237
    CFO = -2302, -503
    GrossInterest = 586, 412
}
# Signed cash flow from receivables, inventory, supplier advances, payables, customer advances, and margin deposits.
$workingCapital = [ordered]@{
    FY2025 = -469, -700, 22, 153, -58, -79
    FY2024 = 169, 96, 207, -538, 51, 36
    FY2023 = 256, 1518, -121, -939, -140, 173
    YTD2026 = -209, -3559, -386, 575, -330, -379
    YTD2025 = -35, -799, -281, -48, -310, -28
    FY2022 = -206, -269, -14, 67, 175, -242
    FY2021 = -530, -1301, -48, 1633, 32, 252
    FY2020 = -255, -2298, -162, 155, -11, -502
    FY2019 = -257, 504, -100, -455, 15, 63
    FY2018 = -110, -1107, 41, 336, 22, -106
    FY2017 = 95, -130, 172, 50, 11, -5
    FY2016 = -131, -269, 38, 560, 36, 199
    FY2015 = -97, 314, -397, -95, 22, -154
    FY2014 = 108, -161, 21, 267, 78, -22
    FY2013 = 148, 238, -216, 430, 309, 57
}
$repurchases = @(@(600, 5407861), @(1100, 12150763), @(551, 6749341), @(249, 1966107))
$equity = [decimal]17802
$debt = [decimal]16746
$cash = [decimal]524
$yearEndCash = [decimal]1135
$yearEndDebt = [decimal]14051
$yearEndEquity = [decimal]17369
$taxRate = [decimal]0.25
$proFormaSales = [decimal[]](93932, 89507)
$shares = 192143784
$dilution = 1759199
$operatingMeasures = [decimal[]](1533, 1911, 1269, 2034, 2072, 1412)
$longTermInstruments = [ordered]@{ '2027'=1290; '2028'=2713; '2029'=795; '2030'=646; '2031'=2152; '2032'=306; '2033'=496; '2034'=792; '2035'=644; '2036'=694; 'Other'=217; 'Hedge adjustment'=-470 }

function Get-Trailing([decimal]$Fiscal, [decimal]$Recent, [decimal]$Previous) {
    $Fiscal + $Recent - $Previous
}
if ((Get-Trailing 10 6 4) -ne 12 -or ([decimal]1 / 4) -ne [decimal]0.25) {
    throw 'Known calculation failed.'
}
$ttm = @{}
foreach ($key in $annual.Keys) {
    $values = $annual[$key]
    $quarters = $interim[$key]
    $ttm[$key] = Get-Trailing $values[0] $quarters[0] $quarters[1]
    '{0} | {1} | {2} | {3} | {4}' -f $key, $ttm[$key], $values[0], $values[1], $values[2]
}
$investment = @{}
foreach ($year in $workingCapital.Keys) {
    [decimal]$sum = 0
    foreach ($cashFlow in $workingCapital[$year]) { $sum -= [decimal]$cashFlow }
    $investment[$year] = $sum
    "Operating WC investment $year = $sum"
}
'TTM WC investment = {0}' -f (Get-Trailing $investment.FY2025 $investment.YTD2026 $investment.YTD2025)
$operatingIncome = $ttm.GrossProfit - $ttm.SGA
'Operating income TTM/FY25/FY24/FY23 = {0:N0} / {1:N0} / {2:N0} / {3:N0}' -f $operatingIncome, ($annual.GrossProfit[0]-$annual.SGA[0]), ($annual.GrossProfit[1]-$annual.SGA[1]), ($annual.GrossProfit[2]-$annual.SGA[2])
$ebit = Get-Trailing $operatingMeasures[0] $operatingMeasures[1] $operatingMeasures[2]
$adjustedEbit = Get-Trailing $operatingMeasures[3] $operatingMeasures[4] $operatingMeasures[5]
'EBIT TTM = {0}, adjusted = {1}. Interest coverage operating/EBIT/adjusted = {2:N2}/{3:N2}/{4:N2}' -f $ebit, $adjustedEbit, ($operatingIncome/$ttm.GrossInterest), ($ebit/$ttm.GrossInterest), ($adjustedEbit/$ttm.GrossInterest)
'Net debt = {0:N0}, debt to book debt plus equity (illustrative) = {1:P1}' -f ($debt-$cash), ($debt/($debt+$equity))
$averageCapital = (($debt+$equity-$cash)+($yearEndDebt+$yearEndEquity-$yearEndCash))/2
'Illustrative return on book capital using the average of Dec 2025 and Sep 2026 = {0:P1}' -f ($operatingIncome*(1-$taxRate)/$averageCapital)
'Pro forma FY25 versus FY24 = {0:P2}; TTM versus pro forma FY25 = {1:P2}' -f ($proFormaSales[1]/$proFormaSales[0]-1), ($ttm.Sales/$proFormaSales[1]-1)
'Diluted shares proxy = {0:N0}' -f ($shares+$dilution)
foreach ($row in $repurchases) { 'Average repurchase cost = {0:N2}' -f ([decimal]$row[0]*1000000/[decimal]$row[1]) }
[decimal]$maturities = 0
foreach ($value in $longTermInstruments.Values) { $maturities += $value }
if ($maturities -ne 10275) { throw 'Debt buckets do not reconcile.' }
'Long-term gross carrying maturities = {0:N0}' -f $maturities
