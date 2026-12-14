# USD thousands unless otherwise specified. Series order: FY25, FY24, FY23, 9M26, 9M25.
$lineItems = [ordered]@{
    Revenue = @(11102600,10588126,9619278,7230628,7461799)
    GrossProfit = @(6284132,6270811,5609405,4138889,4286244)
    EBIT = @(2210615,2505697,2132676,996782,1398325)
    NetIncome = @(1579183,1814616,1550190,715721,992312)
    DA = @(496228,446524,379384,423243,361703)
    SBC = @(62203,90011,93560,73301,37805)
    Capex = @(680802,689232,651865,429738,497602)
    CFO = @(1602477,2272713,2296164,775480,459606)
    Acquisitions = @(0,154146,0,0,0)
    OtherInvestingOutflow = @(8521,5009,658,1939,3737)
    Inventory = @(-188710,-156085,66584,-290100,-517484)
    AR = @(-65755,1626,6580,-46804,-127419)
    PrepaidOther = @(47779,-71789,40587,15191,46697)
    AP = @(45856,-57044,177367,9795,72810)
    AccruedOther = @(98421,193139,-71734,59297,70108)
    AccruedComp = @(-24737,-112110,70327,-20355,-22644)
    GiftCards = @(41253,42410,84315,-46261,-57270)
    OtherNonCurrentAssetCashOutflow = @(70351,73205,53280,43365,37442)
    StoreRevenue = @(5049744,5007872,4410956,3495037,3614617)
    ECommerce = @(4918697,4570446,4311110,2850855,3020733)
    OtherRevenue = @(1134159,1009808,897212,884736,826449)
    Women = @(6995365,6692630,6147372,4591558,4727445)
    Men = @(2663986,2558380,2252753,1766710,1765627)
    AccessoriesOther = @(1443249,1337116,1219153,872360,968727)
    Americas = @(7847044,7928156,0,4686218,5166157)
    China = @(1754799,1361337,0,1405176,1226361)
    RestOfWorld = @(1500757,1298633,0,1139234,1069281)
    AmericasEBIT = @(2560658,3015557,0,1388378,1726213)
    ChinaEBIT = @(701123,509859,0,564514,479141)
    RestOfWorldEBIT = @(345901,314946,0,210360,239056)
    CorporateEBIT = @(-1397067,-1334665,0,-1166470,-1046085)
}
$workingCapitalRows = @('Inventory','AR','PrepaidOther','AP','AccruedOther','AccruedComp','GiftCards')
$nineMonthTariffRefunds = [decimal]219900
$tariffRefundInterest = [decimal]7900
$q3TariffRefund = [decimal]85500
$q3Revenue = [decimal]2343394
$q3Ebit = [decimal]266183
$studioCharge = [decimal]98210
$latestCommon = [decimal]102801615
$exchangeable = [decimal]5115961
$awardIncrement = [decimal]25000
$openingCash = [decimal]1159872
$subsequentBuyback = [decimal]131300
$credit = [decimal]600000
$letters = [decimal]6700
$leaseCurrent = [decimal]345346
$leaseNoncurrent = [decimal]1832172
$fy24Equity = [decimal]4324047
$fy25Equity = [decimal]4961840
$fy24Cash = [decimal]1984336
$fy25Cash = [decimal]1807202
$quarterEquity = [decimal]4715541
$priorQuarterEquity = [decimal]4502023
$priorQuarterCash = [decimal]1035862
$fy25InterestPaid = [decimal]1028
$fy25Tax = [decimal]659784
$fy25Pretax = [decimal]2238967
$nineMonth26Tax = [decimal]312734
$nineMonth25Tax = [decimal]433390
$nineMonth26Pretax = [decimal]1028455
$nineMonth25Pretax = [decimal]1425702
$repurchases = @(@(558652,1482),@(1636879,5147),@(1178349,4964),@(977950,7478),@(131300,1200))

if (([decimal]100 + [decimal]30 - [decimal]20) -ne 110 -or ([decimal]25 / 100) -ne [decimal]0.25) { throw 'Known arithmetic check failed' }
function Get-TrailingTotal($series) {
    [decimal]$series[0] + [decimal]$series[3] - [decimal]$series[4]
}
$workingCapital = foreach ($i in 0..4) {
    [decimal]$sum = 0
    foreach ($row in $workingCapitalRows) { $sum -= [decimal]$lineItems[$row][$i] }
    $sum
}
$lineItems['WorkingCapitalInvestment'] = @($workingCapital)
foreach ($line in $lineItems.GetEnumerator()) {
    '{0,-30} : {1,10} {2,10} {3,10} {4,10}' -f $line.Key, (Get-TrailingTotal $line.Value), $line.Value[0], $line.Value[1], $line.Value[2]
}
$ttmRevenue = Get-TrailingTotal $lineItems.Revenue
$ttmEbit = Get-TrailingTotal $lineItems.EBIT
$ttmTaxRate = ($fy25Tax + $nineMonth26Tax - $nineMonth25Tax) / ($fy25Pretax + $nineMonth26Pretax - $nineMonth25Pretax)
$fy25Capital = (($fy24Equity - $fy24Cash) + ($fy25Equity - $fy25Cash)) / 2
$ttmCapitalProxy = (($priorQuarterEquity - $priorQuarterCash) + ($quarterEquity - $openingCash)) / 2
'TTM / FY25 / FY24 / FY23 EBIT margin: {0:P2}, {1:P2}, {2:P2}, {3:P2}' -f ($ttmEbit / $ttmRevenue), ([decimal]$lineItems.EBIT[0] / $lineItems.Revenue[0]), ([decimal]$lineItems.EBIT[1] / $lineItems.Revenue[1]), ([decimal]$lineItems.EBIT[2] / $lineItems.Revenue[2])
'TTM adjusted EBIT: {0}, {1:P2}; Q3 adjusted: {2}, {3:P2}; FY23 Studio adjusted: {4}' -f ($ttmEbit-$nineMonthTariffRefunds), (($ttmEbit-$nineMonthTariffRefunds)/$ttmRevenue), ($q3Ebit-$q3TariffRefund), (($q3Ebit-$q3TariffRefund)/$q3Revenue), ($lineItems.EBIT[2]+$studioCharge)
'TTM tax rate: {0:P2}; LTM net excluding refunds and interest under illustrative effective tax rate: {1:N0}' -f $ttmTaxRate, ((Get-TrailingTotal $lineItems.NetIncome)-($nineMonthTariffRefunds+$tariffRefundInterest)*(1-$ttmTaxRate))
'FY25 ROIC proxy: {0:P1}; TTM adjusted ROIC proxy: {1:P1}' -f (([decimal]$lineItems.EBIT[0]*(1-$fy25Tax/$fy25Pretax))/$fy25Capital), (($ttmEbit-$nineMonthTariffRefunds)*(1-$ttmTaxRate)/$ttmCapitalProxy)
'Count basic/economic: {0}; estimated diluted: {1}' -f ($latestCommon+$exchangeable), ($latestCommon+$exchangeable+$awardIncrement)
'Unused committed credit: {0}; total leases: {1}; cash pro forma of disclosed later buyback only: {2}' -f ($credit-$letters),($leaseCurrent+$leaseNoncurrent),($openingCash-$subsequentBuyback)
'FY24-end to latest economic-share decline: {0:P2}' -f (1-($latestCommon+$exchangeable)/([decimal]116166000+$exchangeable))
'FY25-end to latest economic-share decline: {0:P2}' -f (1-($latestCommon+$exchangeable)/([decimal]111380000+$exchangeable))
'Buyback cost per share using displayed inputs:'
foreach ($repurchase in $repurchases) { '{0:N2}' -f ([decimal]$repurchase[0]/[decimal]$repurchase[1]) }

'FY25 EBIT / cash interest: {0:N0}x' -f ([decimal]$lineItems.EBIT[0]/$fy25InterestPaid)

