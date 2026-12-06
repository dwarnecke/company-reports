# SEC Berkshire FY25 10-K pp. K-68, K-72 and MD&A; September 2026 10-Q pp. 4, 7, 33 and 51.
# Monetary inputs in USD millions except prices.
$data = [ordered]@{
 Revenue = 371444,371433,364482,301130,277212
 TotalExpense = 318473,315697,321144,257423,236788
 Interest = 5069,5200,5003,3995,3771
 OwnerIncome = 66968,88995,96223,57885,47769
 NetIncome = 67260,89561,97147,58137,47993
 DA = 13476,12855,12486,10693,9927
 Capex = 20927,18976,19409,16137,14725
 ReceivablesOriginatedLoans = -2426,626,-1949,-6988,-5930
 OtherOperatingAssets = -861,-206,98,-4448,-1689
 OtherOperatingLiabilities = 429,-2288,2570,3826,1229
 UnpaidLosses = 3088,2173,2628,582,2589
 DeferredReinsurance = 693,698,375,911,499
 UnearnedPremiums = 432,376,1854,2513,2583
 AcquisitionCash = 1074,396,8604,16205,918
 BuybackCash = 0,2918,9171,13757,0
 OCF = 45969,30592,49196,33914,34777
 InvestmentGainAfterTax = 30737,41558,58873,20851,17243
 EquityImpairmentAfterTax = 8255,0,0,0,3760
}
$classA = [decimal]480476
$classB = [decimal]1403805594
$ratio = [decimal]1500
$priorEquivalent = [decimal]2157335139
$septA = [decimal]481584
$septB = [decimal]1405974025
$q3Buyback = @(
 @{A = 2465; AP = '745578.23'; B = 3131323; BP = '496.24'}
 @{A = 88; AP = '755245.63'; B = 1548314; BP = '503.99'}
 @{A = 1983; AP = '758332.88'; B = 7705322; BP = '506.64'}
)
$buybackTradeCost = [decimal]14409000000
$cashAndBills = [decimal]36034,[decimal]336735,[decimal]4666
$billPayable = [decimal]20500
$debt = [decimal]45767,[decimal]85016
$railOperatingRevenue = [decimal]23350
$railOperatingIncome = [decimal]8055
$railOtherIncome = [decimal]218
$railUnitsThousands = [decimal]9622
$railInterest = [decimal]1098
$utilityPretax = [decimal]2342
$utilityInterest = [decimal]2642

$factor = [decimal]1
1..2 | ForEach-Object { $factor *= [decimal]'1.10' }
if (([decimal]121 / $factor) -ne [decimal]100) { throw 'Decimal smoke test failed' }
$v = [ordered]@{}
foreach ($key in $data.Keys) { $v[$key] = [decimal[]]$data[$key] }
$v['OperatingIncomeProxy'] = @(0..4 | ForEach-Object { $v.Revenue[$_] - $v.TotalExpense[$_] + $v.Interest[$_] })
$v['WorkingCapitalProxy'] = @(0..4 | ForEach-Object { -$v.ReceivablesOriginatedLoans[$_] - $v.OtherOperatingAssets[$_] - $v.OtherOperatingLiabilities[$_] })
$v['InsuranceReserveCashFlow'] = @(0..4 | ForEach-Object { $v.UnpaidLosses[$_] + $v.DeferredReinsurance[$_] + $v.UnearnedPremiums[$_] })
$v['OwnerIncomeExGainsAndImpairments'] = @(0..4 | ForEach-Object { $v.OwnerIncome[$_] - $v.InvestmentGainAfterTax[$_] + $v.EquityImpairmentAfterTax[$_] })
$rows = foreach ($key in $v.Keys) {
 $p = $v[$key]
 [pscustomobject]@{ Line = $key; LTM = $p[0] + $p[3] - $p[4]; FY25 = $p[0]; FY24 = $p[1]; FY23 = $p[2]; '9M26' = $p[3]; '9M25' = $p[4] }
}
$rows | Format-Table -AutoSize | Out-String
[decimal]$buybackSpend = 0
[decimal]$buybackShares = 0
foreach ($month in $q3Buyback) {
 $buybackSpend += $month.A * [decimal]$month.AP + $month.B * [decimal]$month.BP
 $buybackShares += $month.A * $ratio + $month.B
}
$ltmEbit = $v.OperatingIncomeProxy[0] + $v.OperatingIncomeProxy[3] - $v.OperatingIncomeProxy[4]
$ltmInterest = $v.Interest[0] + $v.Interest[3] - $v.Interest[4]
[pscustomobject]@{
 OctoberClassBEquivalent = $classA * $ratio + $classB
 SeptemberClassBEquivalent = $septA * $ratio + $septB
 ChangeSinceYearEndPct = 100 * (($classA * $ratio + $classB) / $priorEquivalent - 1)
 Q3BuybackEquivalentAverageUSD = $buybackSpend / $buybackShares
 NineMonthBuybackEquivalentAverageUSD = $buybackTradeCost / ($priorEquivalent - ($septA * $ratio + $septB))
 SeptemberConsolidatedDebtMillions = $debt[0] + $debt[1]
 SeptemberConsolidatedCashAndBillsNetMillions = $cashAndBills[0] + $cashAndBills[1] + $cashAndBills[2] - $billPayable
 LTMCoverage = $ltmEbit / $ltmInterest
 FY25RailCoverage = ($railOperatingIncome + $railOtherIncome) / $railInterest
 FY25BHECoverage = ($utilityPretax + $utilityInterest) / $utilityInterest
 RailRevenuePerCarUSD = 1000 * $railOperatingRevenue / $railUnitsThousands
 RailOperatingCostPerCarUSD = 1000 * ($railOperatingRevenue - $railOperatingIncome) / $railUnitsThousands
} | Format-List | Out-String


