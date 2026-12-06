# All company inputs are USD millions. Sources: Broadcom FY20 and FY22 Forms 10-K,
# statements of operations and cash flows, and FY25 Form 10-K for FY23–24.
$ErrorActionPreference = 'Stop'
[decimal[]]$revenue = @(20848,22597,23888,27450,33203,35819,51574)
[decimal[]]$ebit = @(5135,3444,4014,8519,14225,16207,13463)
[decimal[]]$net = @(12610,2724,2960,6736,11495)
[decimal[]]$dep = @(515,569,570,539,529)
[decimal[]]$amort = @(3566,5239,6335,5502,4455)
[decimal[]]$capex = @(635,432,463,443,424)
[decimal[]]$sbc = @(1227,2185,1976,1704,1533)
[decimal[]]$deals = @(4800,16033,10872,8,246)
[decimal[]]$sale = @(773,957,218,45,0)
[decimal[]]$ar = @(-652,486,981,210,-870)
[decimal[]]$inv = @(417,250,-31,-294,-627)
[decimal[]]$ap = @(-325,-42,-3,243,-79)
[decimal[]]$employee = @(6,-294,217,186,136)
[decimal[]]$otherCurrent = @(369,-283,331,-177,222)
[decimal[]]$otherLong = @(-641,-301,-402,-295,-436)
[decimal[]]$grossInvestments = @(249,5,0,0,200)
[decimal[]]$margins = @(0..6 | ForEach-Object { $ebit[$_] / $revenue[$_] })
for ($i=0; $i -lt 5; $i++) {
    [pscustomobject]@{
        FiscalYear = 2018 + $i
        Revenue = $revenue[$i]
        EBIT = $ebit[$i]
        NetIncome = $net[$i]
        DA = $dep[$i] + $amort[$i]
        Capex = $capex[$i]
        WCUse = -($ar[$i]+$inv[$i]+$ap[$i]+$employee[$i]+$otherCurrent[$i])
        OtherLongTermUse = -$otherLong[$i]
        SBC = $sbc[$i]
        AcquisitionNetCash = $deals[$i]
        DivestitureCash = $sale[$i]
        GrossFinancialInvestment = $grossInvestments[$i]
    } | ConvertTo-Csv -NoTypeInformation | Select-Object -Skip 1
}
'Annual EBIT margins FY18 to FY24: ' + (($margins | ForEach-Object { '{0:P2}' -f $_ }) -join ', ')
'2018–2021 mean EBIT margin: {0:P2}' -f (($margins[0]+$margins[1]+$margins[2]+$margins[3]) / 4)
'2022–2024 mean EBIT margin: {0:P2}' -f (($margins[4]+$margins[5]+$margins[6]) / 3)
'Industry 2018–2019: {0:P2}' -f (([decimal]412.1 / [decimal]468.8)-1)
'Industry 2022–2023: {0:P2}' -f (([decimal]526.8 / [decimal]574.1)-1)
'Broadcom semiconductor 2018–2019: {0:P2}' -f (([decimal]17441 / [decimal]19068)-1)
'Micron gross capex 2022–2023: {0:P2}' -f (([decimal]7.68 / [decimal]12.07)-1)
'Diluted common share proxy, millions: {0:N3}' -f ([decimal]4773.629865 + 121)
'Net principal debt, USD millions, before short-term investments: {0:N0}' -f ([decimal]61079 - 23975)
'Disclosed backstop maxima, USD billions, arithmetic sum: {0:N0}' -f ([decimal]29 + 43)
