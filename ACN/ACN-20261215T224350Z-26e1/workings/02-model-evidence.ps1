$ErrorActionPreference = 'Stop'
$companyPaidTax = [decimal[]]@(2.386620,2.471554,2.638118)
$companyPretaxIncome = [decimal[]]@(9.699323,10.270393,11.372215)
$accentureUk = 700d
$cognizantUk = 616d
$accOffshore = 275d
$cogOffshore = 216d
$FY26OperatingProfitAdjusted = 11.713501d
$historicalAdjustedTax = .249d
$FY26CapitalForModel = 33.29978425d
$FY25WithoutCashMinimum = 25.184d
$FY25Revenue = 69.672977d
$FY26AnnualRevenue = 74.183445d
$previousDebtOnly = 29.590612d
$minimum = .05d
$preliminary = 230.999893d
$final = 229.457598d

if (121d / (1.10d * 1.10d) -ne 100d) { throw 'Decimal check failed' }
for ($i=0; $i -lt 3; $i++) {
    "Fiscal 20{0} normalized-reference cash tax %: {1:F4}" -f (24+$i),(100d*$companyPaidTax[$i]/$companyPretaxIncome[$i])
}
"Listed premium UK {0:F4}%; offshore {1:F4}%." -f (100d*($accentureUk/$cognizantUk-1d)),(100d*($accOffshore/$cogOffshore-1d))
$nopat = $FY26OperatingProfitAdjusted * (1d-$historicalAdjustedTax)
"FY26 research ROIC {0:F4}%; operating cash inclusive {1:F4}%." -f (
    100d*$nopat/(($previousDebtOnly+$FY25WithoutCashMinimum)/2d)),(
    100d*$nopat/(($FY26CapitalForModel+$FY25WithoutCashMinimum+$minimum*$FY25Revenue)/2d))
"Pricing change per share: {0:F4}" -f ($final-$preliminary)
