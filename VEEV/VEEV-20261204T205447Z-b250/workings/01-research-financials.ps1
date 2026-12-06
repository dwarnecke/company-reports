$ErrorActionPreference = 'Stop'

# USD thousands. Columns: FY26, FY25, FY24, Oct-26 YTD, Oct-25 YTD.
# Annual 10-K financial statements and Note 15; December 3 8-K Exhibit 99.1.
$financials = [ordered]@{
    Revenue = @(3195311,2746619,2363673,2764347,2359360)
    Subscription = @(2684194,2284659,1901593,2289138,1976449)
    Services = @(511117,461960,462080,475209,382911)
    SubscriptionCost = @(362888,323070,290577,308340,266347)
    ServicesCost = @(419131,376566,386714,379410,302195)
    RAndD = @(767386,693078,629031,658880,568593)
    OperatingIncome = @(916369,691435,429334,850254,670493)
    OtherIncomeNet = @(278139,227946,158689,223259,206478)
    NetIncome = @(908906,714138,525705,838874,664702)
    DAndA = @(37972,39383,32628,33580,29654)
    SBC = @(472703,437350,393733,384913,354444)
    LongTermAssetSpend = @(29131,20519,26196,14015,22102)
    Acquisitions = @(0,0,0,81833,0)
    OperatingCashFlow = @(1415225,1090051,911339,1602565,1308378)
    CommissionsCapitalized = @(20001,17995,10268,12138,11094)
    CommissionsAmortized = @(16423,15528,18177,14728,12173)
    Buybacks = @(169949,0,0,546435,0)
    CommercialSubscriptions = @(1257568,1104888,995803,1047093,930584)
    CommercialServices = @(189307,185302,185981,178822,141727)
    DevelopmentQualitySubscriptions = @(1426626,1179771,905790,1242045,1045865)
    DevelopmentQualityServices = @(321810,276658,276099,296387,241184)
}
# Order: billed and unbilled receivables, prepayments/other assets, AP,
# accruals/other current liabilities, deferred revenue, other long-term liabilities.
# Excludes commissions, taxes and lease liability changes.
$wcCashFlows = @(
    @(-244704,-9848,-33825,6080,2982,213056,2470),
    @(-164572,-4396,-17453,-1961,-1414,227838,246),
    @(-149810,45809,414,-10230,-4249,188164,956),
    @(877755,-23447,-23187,5576,13158,-557924,4947),
    @(701016,-16788,-6810,3190,-3260,-466118,4028)
)
$customerCount = @(1552,1477,1432)
$commercialCustomers = @(767,730,693)
$developmentQualityCustomers = @(1196,1125,1078)
$cashAndInvestments = @(1869028,5858175)
$leaseLiabilities = @(16036,131934)

if ((([decimal]125 + [decimal]50 - [decimal]40) / [decimal]5) -ne [decimal]27) {
    throw 'Known decimal bridge failed.'
}

function Get-Sum($values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}

$financials['WorkingCapitalInvestment'] = @(
    foreach ($period in $wcCashFlows) { -(Get-Sum $period) }
)
$financials['CommercialTotal'] = @(
    for ($i = 0; $i -lt 5; $i++) {
        [decimal]$financials.CommercialSubscriptions[$i] + [decimal]$financials.CommercialServices[$i]
    }
)
$financials['DevelopmentQualityTotal'] = @(
    for ($i = 0; $i -lt 5; $i++) {
        [decimal]$financials.DevelopmentQualitySubscriptions[$i] + [decimal]$financials.DevelopmentQualityServices[$i]
    }
)
$ttm = [ordered]@{}
$rows = foreach ($entry in $financials.GetEnumerator()) {
    $v = $entry.Value
    $total = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    $ttm[$entry.Key] = $total
    '{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5} | {6}' -f $entry.Key, ($total/1000), ([decimal]$v[0]/1000), ([decimal]$v[1]/1000), ([decimal]$v[2]/1000), $v[3], $v[4]
}
'Line | TTM USDm | FY26 USDm | FY25 USDm | FY24 USDm | 9m FY27 USDk | 9m FY26 USDk'
$rows
for ($i = 0; $i -lt 3; $i++) {
    'FY{0}: revenue per ending customer USDk {1:F1}; commercial subscription per customer {2:F1}; R&D and quality subscription per customer {3:F1}; EBIT margin {4:P2}' -f (26-$i), ([decimal]$financials.Revenue[$i]/$customerCount[$i]), ([decimal]$financials.CommercialSubscriptions[$i]/$commercialCustomers[$i]), ([decimal]$financials.DevelopmentQualitySubscriptions[$i]/$developmentQualityCustomers[$i]), ([decimal]$financials.OperatingIncome[$i]/$financials.Revenue[$i])
}
'FY26 / TTM subscription gross margin {0:P2} / {1:P2}' -f (1-[decimal]$financials.SubscriptionCost[0]/$financials.Subscription[0]), (1-$ttm.SubscriptionCost/$ttm.Subscription)
'FY26 / TTM services gross margin {0:P2} / {1:P2}' -f (1-[decimal]$financials.ServicesCost[0]/$financials.Services[0]), (1-$ttm.ServicesCost/$ttm.Services)
$fy26GrossCost = [decimal]$financials.SubscriptionCost[0] + [decimal]$financials.ServicesCost[0]
'FY26 gross cost and profit per ending customer USDk {0:F1} / {1:F1}' -f ($fy26GrossCost/$customerCount[0]), (([decimal]$financials.Revenue[0]-$fy26GrossCost)/$customerCount[0])
'TTM operating margin {0:P2}; SBC / revenue {1:P2}' -f ($ttm.OperatingIncome/$ttm.Revenue), ($ttm.SBC/$ttm.Revenue)
'Cash and investments USDm {0:F3}; leases USDm {1:F3}' -f ((Get-Sum $cashAndInvestments)/1000), ((Get-Sum $leaseLiabilities)/1000)
'FY24 to FY26 incremental EBIT over incremental sales {0:P2}' -f (([decimal]$financials.OperatingIncome[0]-$financials.OperatingIncome[2])/([decimal]$financials.Revenue[0]-$financials.Revenue[2]))
