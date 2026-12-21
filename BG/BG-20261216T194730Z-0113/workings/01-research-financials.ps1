$ErrorActionPreference = 'Stop'
$inputs = [ordered]@{
    Sales = @(70329, 53108, 59540, 69706, 46567)
    GrossProfit = @(3409, 3393, 4845, 3779, 2398)
    Sga = @(2113, 1776, 1715, 1742, 1476)
    TotalEbit = @(1533, 1792, 3333, 1911, 1269)
    InterestExpense = @(628, 471, 516, 586, 412)
    NetIncome = @(843, 1188, 2337, 1129, 755)
    ParentNetIncome = @(816, 1137, 2243, 1064, 721)
    Da = @(703, 468, 451, 742, 477)
    Capex = @(1723, 1376, 1122, 1163, 1185)
    Sbc = @(73, 65, 69, 70, 54)
    BusinessAcquisitions = @(4201, 0, 0, 105, 4116)
    InvestmentPurchases = @(2995, 1285, 69, 1155, 2471)
    InvestmentProceeds = @(2753, 887, 49, 1596, 1237)
    AffiliateInvestment = @(72, 61, 136, 56, 69)
    OperatingCash = @(844, 1900, 3308, -2302, -503)
    ReceivablesCash = @(-469, 169, 256, -209, -35)
    InventoryCash = @(-700, 96, 1518, -3559, -799)
    SupplierAdvancesCash = @(22, 207, -121, -386, -281)
    PayablesAccrualsCash = @(153, -538, -939, 575, -48)
    SalesAdvancesCash = @(-58, 51, -140, -330, -310)
    MarginDepositsCash = @(-79, 36, 173, -379, -28)
}
$pointInTimeBasic = [decimal]192143784
$latestQuarterDilutiveAwards = [decimal]1759199
$cash = [decimal]524
$debt = [decimal]16746
$availableLines = [decimal]8515
$commercialPaper = [decimal]2073
$shortTermDebt = [decimal]6471
$currentLongTermDebt = [decimal]1331
$drawnExtendedRevolver = [decimal]1150
$buybacks = @(@(1100, 12150763), @(551, 6749341), @(249, 1966107), @(2500, 26417080))
$fy25SegmentSales = @(36313, 11252, 4633, 18128, 3)
$fy25SegmentEbit = @(1225, 521, 118, 465, -796)
$nineMonth26SegmentSales = @(33065, 12301, 3782, 20555, 3)
$nineMonth25SegmentSales = @(25268, 6707, 3442, 11146, 4)
$earlierYears = [ordered]@{
    '2014' = @{ Sales = 57161; Gross = 2621; Sga = 1691; Income = 517; Da = 607; Sbc = 49; Capex = 839; Mna = 39; Affiliate = 57; Invest = 196; Cfo = 1399; WcCash = @(108, -161, 21, -100, 367, 78, -22) }
    '2015' = @{ Sales = 43455; Gross = 2693; Sga = 1435; Income = 790; Da = 545; Sbc = 46; Capex = 649; Mna = 347; Affiliate = 167; Invest = 235; Cfo = 610; WcCash = @(-97, 314, -397, -88, -7, 22, -154) }
    '2016' = @{ Sales = 42679; Gross = 2410; Sga = 1286; Income = 767; Da = 547; Sbc = 44; Capex = 784; Mna = 34; Affiliate = 40; Invest = 553; Cfo = 1904; WcCash = @(-131, -269, 38, 708, -148, 36, 199) }
    '2017' = @{ Sales = 45794; Gross = 1764; Sga = 1445; Income = 174; Da = 609; Sbc = 29; Capex = 662; Mna = 369; Affiliate = 126; Invest = 944; Cfo = 1006; WcCash = @(95, -130, 172, 25, 25, 11, -5) }
    '2018' = @{ Sales = 45743; Gross = 2266; Sga = 1423; Income = 287; Da = 622; Sbc = 46; Capex = 493; Mna = 981; Affiliate = 4; Invest = 1184; Cfo = -1264; WcCash = @(-110, -1107, 41, 335, 1, 22, -106) }
    '2019' = @{ Sales = 41140; Gross = 542; Sga = 1351; Income = -1291; Da = 548; Sbc = 39; Capex = 524; Mna = 0; Affiliate = 39; Invest = 393; Cfo = -808; WcCash = @(-257, 504, -100, -498, 43, 15, 63) }
    '2020' = @{ Sales = 41404; Gross = 2785; Sga = 1358; Income = 1165; Da = 435; Sbc = 71; Capex = 365; Mna = 0; Affiliate = 14; Invest = 337; Cfo = -3536; WcCash = @(-255, -2298, -162, 97, 58, -11, -502) }
    '2021' = @{ Sales = 59152; Gross = 3363; Sga = 1234; Income = 2167; Da = 424; Sbc = 61; Capex = 399; Mna = 0; Affiliate = 46; Invest = 308; Cfo = -2894; WcCash = @(-530, -1301, -48, 1633, 32, 252) }
    '2022' = @{ Sales = 67232; Gross = 3682; Sga = 1369; Income = 1678; Da = 408; Sbc = 65; Capex = 555; Mna = 0; Affiliate = 55; Invest = 321; Cfo = -5549; WcCash = @(-206, -269, -14, 67, 175, -242) }
}
$cnhTermLoanMaximum = [decimal]4000
$cnhPerDollar = [decimal]6.7040
$soyNineMonthProcessed = [decimal]34.026
$soyIndustrialFixed = [decimal]820
$soyIndustrialVariable = [decimal]472
$metricTonsPerBushel = [decimal]0.0272155422

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal arithmetic check failed.' }
$results = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $values = $inputs[$line]
    $results[$line] = @(([decimal]$values[0] + $values[3] - $values[4]), [decimal]$values[0], [decimal]$values[1], [decimal]$values[2])
}
$results.OperatingIncome = @(foreach ($index in 0..3) { $results.GrossProfit[$index] - $results.Sga[$index] })
$results.WorkingCapital = @(foreach ($index in 0..3) {
    -($results.ReceivablesCash[$index] + $results.InventoryCash[$index] + $results.SupplierAdvancesCash[$index] +
        $results.PayablesAccrualsCash[$index] + $results.SalesAdvancesCash[$index] + $results.MarginDepositsCash[$index])
})
$results.CfoLessCapex = @(foreach ($index in 0..3) { $results.OperatingCash[$index] - $results.Capex[$index] })
'USD millions, TTM September 2026 / FY25 / FY24 / FY23'
foreach ($line in $results.Keys) { '{0}: {1}' -f $line, ($results[$line] -join ' / ') }
'Diluted share proxy: {0}' -f ($pointInTimeBasic + $latestQuarterDilutiveAwards)
'Debt net of cash: {0}' -f ($debt - $cash)
'Cash and committed lines excluding CP backing: {0}' -f ($cash + $availableLines - $commercialPaper)
'Current debt excluding CP: {0}' -f ($shortTermDebt + $currentLongTermDebt - $commercialPaper)
'Current debt excluding CP and October-extended draw: {0}' -f ($shortTermDebt + $currentLongTermDebt - $commercialPaper - $drawnExtendedRevolver)
'TTM operating income coverage: {0:F2}x' -f ($results.OperatingIncome[0] / $results.InterestExpense[0])
'TTM management EBIT coverage: {0:F2}x' -f ($results.TotalEbit[0] / $results.InterestExpense[0])
foreach ($buyback in $buybacks) { 'Buyback cost: ${0:F2}' -f ([decimal]$buyback[0] * 1000000 / $buyback[1]) }
foreach ($index in 0..3) {
    'Segment {0}, FY25 reported margin {1:P2}, TTM sales ${2}m' -f ($index + 1),
        ([decimal]$fy25SegmentEbit[$index] / $fy25SegmentSales[$index]),
        ($fy25SegmentSales[$index] + $nineMonth26SegmentSales[$index] - $nineMonth25SegmentSales[$index])
}
'CNH term loan commitment, USD millions at December 16 spot: {0:F0}' -f ($cnhTermLoanMaximum / $cnhPerDollar)
'Soy segment industrial costs per bushel of processed volume, variable / all cash industrial: ${0:F2} / ${1:F2}' -f
    ($soyIndustrialVariable / $soyNineMonthProcessed * $metricTonsPerBushel),
    (($soyIndustrialVariable + $soyIndustrialFixed) / $soyNineMonthProcessed * $metricTonsPerBushel)
'Year | Sales | Operating income | Net income | D&A | Capex | Working capital | SBC | Acquisitions | Affiliate payments | Investment payments | Operating cash'
foreach ($year in $earlierYears.Keys) {
    $line = $earlierYears[$year]
    $workingCapital = [decimal]0
    foreach ($cashFlow in $line.WcCash) { $workingCapital -= [decimal]$cashFlow }
    @($year, $line.Sales, ([decimal]$line.Gross - $line.Sga), $line.Income, $line.Da, $line.Capex,
        $workingCapital, $line.Sbc, $line.Mna, $line.Affiliate, $line.Invest, $line.Cfo) -join ' | '
}
