# SEC 10-K January 31, 2026 and SEC 10-Q October 31, 2026.
# Inputs in USD thousands, except shares. FY26, FY25, FY24, 9M FY27, revised 9M FY26.
$ErrorActionPreference = 'Stop'
$financials = [ordered]@{
    Incident = @(117730, 60062, 0, 14872, 101556)
    Revenue = @(4812005, 3953624, 3055555, 4439945, 3506630)
    Subscription = @(4564683, 3761480, 2870557, 4224070, 3322418)
    Services = @(247322, 192144, 184998, 215875, 184212)
    EBIT = @(-293292, -116400, -19141, -64588, -286392)
    NetIncome = @(-161165, -12566, 73439, 75705, -201940)
    ParentNetIncome = @(-162502, -15241, 72181, 57936, -201193)
    InterestExpense = @(28021, 26311, 25756, 18172, 20469)
    Depreciation = @(250218, 187952, 126838, 240097, 180883)
    IntangibleAmortization = @(31233, 26004, 18416, 45533, 23061)
    CommissionAmortization = @(449413, 318837, 238901, 320308, 325434)
    SBC = @(1096679, 861391, 648665, 1024712, 802042)
    PPandE = @(302108, 254852, 176529, 384793, 199643)
    SoftwareCash = @(68751, 58969, 49457, 75024, 51496)
    SoftwareTotalRounded = @(120300, 91900, 77900, 125400, 90000)
    AcquisitionCash = @(382268, 310257, 239030, 881376, 380914)
    PurchasedIntangibles = @(0, 0, 11126, 125927, 0)
    StrategicInvestments = @(10767, 19702, 17177, 3400, 10267)
    CFO = @(1612349, 1381727, 1166207, 1786381, 1114480)
    ReceivablesCF = @(-232528, -274219, -217699, 298686, 116196)
    ContractCostsCF = @(-703707, -584484, -371649, -525462, -431660)
    PrepaidsCF = @(-206157, -190232, -102520, -102344, -79440)
    PayablesCF = @(-11267, 84939, -18898, -49718, -9627)
    AccruedCostsCF = @(22587, 218518, 14586, 51943, 19853)
    AccruedPayrollCF = @(61610, 85873, 65102, 105754, 32607)
    LeaseLiabilitiesCF = @(-13692, -15657, -14035, -12376, -8979)
    DeferredRevenueCF = @(1023863, 669264, 696639, 340943, 333675)
}
$historicalBasicShares = [decimal]1013453000
$basicShares = [decimal]1030596521
$q3Dilution = [decimal]26359000
$amountSpentRepurchasing = [decimal]175622000
$sharesRepurchased = [decimal]1920000
$zsBasic = [decimal]164128710  # Zscaler October 31, 2026 10-Q cover, November 25 count
$exchangeRatio = [decimal]1.135

$factor = [decimal]1
foreach ($period in 1..2) { $factor *= [decimal]1.10 }
if (([decimal]121 / $factor) -ne [decimal]100) { throw 'Decimal check failed' }
Write-Output 'Decimal check: 121 discounted twice at 10% = 100'

$financials['TotalDA'] = foreach ($index in 0..4) {
    [decimal]$financials.Depreciation[$index] + $financials.IntangibleAmortization[$index]
}
$financials['CashCapex'] = foreach ($index in 0..4) {
    [decimal]$financials.PPandE[$index] + $financials.SoftwareCash[$index]
}
$financials['WorkingCapitalInvestment'] = foreach ($index in 0..4) {
    $cashEffect = [decimal]0
    foreach ($line in @('ReceivablesCF','ContractCostsCF','PrepaidsCF','PayablesCF','AccruedCostsCF','AccruedPayrollCF','LeaseLiabilitiesCF','DeferredRevenueCF')) {
        $cashEffect += [decimal]$financials[$line][$index]
    }
    -$cashEffect
}
$rows = [ordered]@{}
foreach ($entry in $financials.GetEnumerator()) {
    $value = $entry.Value
    $rows[$entry.Key] = [decimal]$value[0] + [decimal]$value[3] - [decimal]$value[4]
    '{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3}' -f $entry.Key, ($rows[$entry.Key] / 1000), ([decimal]$value[0] / 1000), ([decimal]$value[1] / 1000), ([decimal]$value[2] / 1000)
}
'TTM EBIT / interest = {0:F2}x' -f ($rows.EBIT / $rows.InterestExpense)
'TTM EBITDA / interest = {0:F2}x' -f (($rows.EBIT + $rows.TotalDA) / $rows.InterestExpense)
'TTM CFO less cash capex and reported SBC, USD m = {0:F3}' -f (($rows.CFO - $rows.CashCapex - $rows.SBC) / 1000)
'Average repurchase price, USD = {0:F2}' -f ($amountSpentRepurchasing / $sharesRepurchased)
'Diluted shares proxy, millions = {0:F3}' -f (($basicShares + $q3Dilution) / 1000000)
'Basic share change since Jan 31 = {0:P2}' -f (($basicShares / $historicalBasicShares) - 1)
'Illustrative new shares for ZS basic shares only, millions = {0:F3}' -f ($zsBasic * $exchangeRatio / 1000000)
'Merger share cap at current basic share count, millions, before rounding = {0:F3}' -f (($basicShares * [decimal]0.20 - 1) / 1000000)

'TTM incident-only adjusted EBIT, USD m = {0:F3}' -f (($rows.EBIT + $rows.Incident) / 1000)
'TTM cash-capex and SBC percentages of revenue = {0:P1}, {1:P1}' -f ($rows.CashCapex / $rows.Revenue), ($rows.SBC / $rows.Revenue)
foreach ($year in 0..2) {
    'FY{0} operating cash less capex and expensed SBC, USD m = {1:F3}' -f (26 - $year), (([decimal]$financials.CFO[$year] - $financials.CashCapex[$year] - $financials.SBC[$year]) / 1000)
}
'FY26 subscription and services gross margin = {0:P1}, {1:P1}' -f ([decimal]3548768 / $financials.Subscription[0]), ([decimal]44308 / $financials.Services[0])
'ZS share ownership from basic-count illustration = {0:P1}' -f (($zsBasic * $exchangeRatio) / ($basicShares + $zsBasic * $exchangeRatio))
'Simple pro forma FY27 Q1 operating revenue growth from continuing ZS cohorts = {0:P1}' -f ([decimal]119700 / ([decimal]949326 - 788112))
'TTM operating cash less capex, cash M&A, standalone intangibles, and SBC expense, USD m = {0:F3}' -f (($rows.CFO - $rows.CashCapex - $rows.AcquisitionCash - $rows.PurchasedIntangibles - $rows.SBC) / 1000)
'TTM reported EBIT margin = {0:P1}' -f ($rows.EBIT / $rows.Revenue)
'FY26 subscription and services gross profit, USD m = {0:F3}, {1:F3}' -f (([decimal]$financials.Subscription[0] - 1015915) / 1000), (([decimal]$financials.Services[0] - 203014) / 1000)
'FY27 Q3 share of nine-month operating improvement due to commission estimate = {0:P1}' -f ([decimal]76200 / ([decimal]$financials.EBIT[3] - $financials.EBIT[4]))
