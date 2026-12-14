$ErrorActionPreference = 'Stop'

# Tesla filings. Figures in USD millions, except share counts in millions, GWh, and unit deliveries.
$lines = [ordered]@{
    Revenue = @(94827, 97690, 96773, 78669, 69926)
    AutoSales = @(65821, 72480, 78509, 55573, 49071)
    AutoLeasing = @(1712, 1827, 2120, 1098, 1311)
    Credits = @(1993, 2763, 1790, 639, 1451)
    Services = @(12530, 10534, 8319, 12931, 9159)
    Energy = @(12771, 10086, 6035, 8428, 8934)
    AutoCost = @(57165, 62873, 66389, 46619, 43085)
    AutoSalesCost = @(56267, 61870, 65121, 46052, 42393)
    ServicesCost = @(11599, 9921, 7830, 11203, 8526)
    EnergyCost = @(8969, 7446, 4894, 5882, 6230)
    OperatingIncome = @(4355, 7076, 8891, 2057, 2946)
    InterestExpense = @(338, 350, 156, 263, 253)
    NetIncome = @(3855, 7153, 14974, 2423, 2999)
    CommonIncome = @(3794, 7091, 14997, 2378, 2954)
    DepreciationAmortizationImpairment = @(6148, 5368, 4667, 5061, 4505)
    CashCapex = @(8527, 11342, 8899, 13014, 6134)
    ReceivablesCashEffect = @(-261, -1083, -586, -188, -306)
    InventoryCashEffect = @(-630, 937, -1195, -1976, -416)
    OtherAssetsCashEffect = @(-3181, -3273, -2652, -2846, -2280)
    PayablesOtherLiabilitiesCashEffect = @(4376, 3588, 2605, 7332, 2979)
    DeferredRevenueCashEffect = @(363, 502, 1532, 1746, 825)
    VehicleLeaseInvestment = @(25, 590, 1952, -300, -54)
    SBC = @(2825, 1999, 1812, 3346, 1871)
    ResearchExpense = @(6411, 4540, 3969, 7078, 4628)
    Restructuring = @(494, 684, 0, 0, 332)
    AcquisitionsCash = @(0, 0, 64, 0, 0)
    IntangiblesCashSeparatelyIdentified = @(0, 0, 0, 7, 0)
    StrategicInvestmentCash = @(0, 0, 0, 2002, 0)
    CFO = @(14747, 14923, 13256, 14897, 10934)
}
$historical = @(
    @{Year=2019; Revenue=24578; EBIT=-69; Net=-775; DA=2154; Capex=1432; SBC=898; RnD=1343; Acq=45; Intangibles=5; Lease=764; WC=@(-367,-429,-288,115,646,801,-58,-5)},
    @{Year=2020; Revenue=31536; EBIT=1994; Net=862; DA=2322; Capex=3232; SBC=1734; RnD=1491; Acq=13; Intangibles=10; Lease=1072; WC=@(-652,-422,-251,-344,2102,321,7,495)},
    @{Year=2021; Revenue=53823; EBIT=6523; Net=5644; DA=2911; Capex=6514; SBC=2121; RnD=2593; Acq=0; Intangibles=0; Lease=2114; WC=@(-130,-1709,-271,-1291,4578,793,186,476)},
    @{Year=2022; Revenue=81462; EBIT=13656; Net=12587; DA=3747; Capex=7163; SBC=1560; RnD=3075; Acq=0; Intangibles=9; Lease=1570; WC=@(-1124,-6465,-1417,-2551,6029,1131,155,1904)}
)
$cashAndShort = [decimal]17853 + 27594
$debtAndFinanceLease = [decimal]1387 + 8136
$grossTariffRefund = [decimal]526 + 260
$tariffPassThrough = [decimal]339
$restricted2018 = [decimal]'286.428773'
$restricted2025 = [decimal]'423.743904'
$issuedShares = [decimal]'3952.757946'
$q3Awards = [decimal]301
$lTMDeliveries = [decimal]418227 + 358023 + 480126 + 486532
$q3CashSalesDeliveryProxy = [decimal]486532 - 6911
$fy25Deliveries = [decimal]1636129
$fy24Deliveries = [decimal]1789226
$lTMGWh = [decimal]'14.2' + [decimal]'8.8' + [decimal]'13.5' + [decimal]'13.7'
$fy25GWh = [decimal]'46.7'
$fy24GWh = [decimal]'31.4'
$taxRateProxy = [decimal]'0.21'
$capitalInputs = @(
    @{Period='FY24'; Equity=72913; Minority=767; Debt=8213; Liquid=36563; Bitcoin=1076; SpaceX=0},
    @{Period='FY25'; Equity=82137; Minority=728; Debt=8376; Liquid=44059; Bitcoin=1008; SpaceX=0},
    @{Period='Sep26'; Equity=89289; Minority=600; Debt=9523; Liquid=45447; Bitcoin=962; SpaceX=2865}
)

$check = [decimal]121 / ([decimal]'1.10' * [decimal]'1.10')
if ($check -ne 100) { throw 'Decimal control failed' }
"Decimal control: $check"
$result = [ordered]@{}
foreach ($name in $lines.Keys) {
    $a = $lines[$name]
    $result[$name] = @(([decimal]$a[0] + $a[3] - $a[4]), [decimal]$a[0], [decimal]$a[1], [decimal]$a[2])
}
$result['WorkingCapitalInvestment'] = @()
for ($i = 0; $i -lt 4; $i++) {
    $result['WorkingCapitalInvestment'] += -($result.ReceivablesCashEffect[$i] + $result.InventoryCashEffect[$i] + $result.OtherAssetsCashEffect[$i] + $result.PayablesOtherLiabilitiesCashEffect[$i] + $result.DeferredRevenueCashEffect[$i])
}
'Line | LTM | 2025 | 2024 | 2023'
foreach ($name in $result.Keys) { "$name | " + ($result[$name] -join ' | ') }
foreach ($year in $historical) {
    $wc = [decimal]0
    foreach ($change in $year.WC) { $wc -= [decimal]$change }
    '{0} | Revenue {1} | EBIT {2} | Net {3} | DA {4} | Capex {5} | SBC {6} | R&D {7} | Acq {8} | Intangibles {9} | Lease {10} | WC {11} | EBIT margin {12:P2}' -f $year.Year,$year.Revenue,$year.EBIT,$year.Net,$year.DA,$year.Capex,$year.SBC,$year.RnD,$year.Acq,$year.Intangibles,$year.Lease,$wc,([decimal]$year.EBIT/$year.Revenue)
}
$refund = $grossTariffRefund - $tariffPassThrough
$ebitExRefundAndRestructuring = $result.OperatingIncome[0] - $refund + $result.Restructuring[0]
"Tariff EBIT uplift: $refund; Q3 pre-refund EBIT: $([decimal]718 - $refund); LTM EBIT ex-refund and restructuring: $ebitExRefundAndRestructuring"
'LTM normalized ex-credits EBIT: {0}; interest coverage reported {1:N2}x and normalized pre-credit {2:N2}x' -f ($ebitExRefundAndRestructuring - $result.Credits[0]),($result.OperatingIncome[0]/$result.InterestExpense[0]),(($ebitExRefundAndRestructuring - $result.Credits[0])/$result.InterestExpense[0])
"Cash and short investments: $cashAndShort; debt and finance leases: $debtAndFinanceLease; difference: $($cashAndShort - $debtAndFinanceLease)"
"Issued less both restrictions: $($issuedShares - $restricted2018 - $restricted2025); estimated diluted ex 2025 award: $($issuedShares - $restricted2018 - $restricted2025 + $q3Awards)"
"LTM units: $lTMDeliveries; LTM GWh: $lTMGWh"
'FY25/24 automotive sales revenue per delivery proxies: {0:N2} / {1:N2} thousand; costs {2:N2} / {3:N2} thousand' -f ($result.AutoSales[1]*1000/$fy25Deliveries),($result.AutoSales[2]*1000/$fy24Deliveries),($result.AutoSalesCost[1]*1000/$fy25Deliveries),($result.AutoSalesCost[2]*1000/$fy24Deliveries)
'Q3 sales revenue and tariff-normalized cost per eligible delivery: {0:N2} / {1:N2} thousand' -f ([decimal]20094*1000/$q3CashSalesDeliveryProxy),([decimal](16570+260)*1000/$q3CashSalesDeliveryProxy)
'Energy revenue/GWh proxies FY25/FY24/LTM: {0:N2} / {1:N2} / {2:N2} USD million per GWh' -f ($result.Energy[1]/$fy25GWh),($result.Energy[2]/$fy24GWh),($result.Energy[0]/$lTMGWh)
'Energy gross margins FY25/FY24/LTM adjusted: {0:P2} / {1:P2} / {2:P2}' -f (1-$result.EnergyCost[1]/$result.Energy[1]),(1-$result.EnergyCost[2]/$result.Energy[2]),(1-($result.EnergyCost[0]+526)/($result.Energy[0]+339))
$capital = @()
foreach ($period in $capitalInputs) {
    $capital += [decimal]$period.Equity + $period.Minority + $period.Debt - $period.Liquid - $period.Bitcoin - $period.SpaceX
}
"Invested capital proxies: $($capital -join ', ')"
'ROIC proxy FY25 / LTM: {0:P2} / {1:P2}' -f ($result.OperatingIncome[1]*(1-$taxRateProxy)/(($capital[0]+$capital[1])/2)),($result.OperatingIncome[0]*(1-$taxRateProxy)/(($capital[1]+$capital[2])/2))
