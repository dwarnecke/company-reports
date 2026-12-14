$ErrorActionPreference = 'Stop'

# U.S. Census QFR, quarterly USD million. Industry = motor vehicles and parts manufacturing.
$industry = [ordered]@{
    '2007' = @(@(151137,152368,151676,148494), @(-2091,-199,-3894,-3489))
    '2008' = @(@(140029,130876,118467,111998), @(-3131,-7428,-4101,-12096))
    '2009' = @(@(85165,86728,97581,110878), @(-10272,-5123,-127,310))
    '2012' = @(@(157537,161312,155080,162156), @(7849,7874,6758,5813))
    '2018' = @(@(206384,209900,208797,222373), @(6427,8618,7300,4658))
    '2019' = @(@(211998,218435,220000,204434), @(5544,9097,9926,4949))
    '2020' = @(@(179539,98979,189496,200382), @(3326,-6826,10959,3696))
    '2021' = @(@(188109,183294,171457,195903), @(11215,3915,6726,416))
    '2022' = @(@(197966,209625,212841,220812), @(5430,8249,7547,7431))
    '2023' = @(@(223867,237780,234551,228618), @(10323,9164,9141,3281))
    '2024' = @(@(222952,233309,218015,220570), @(5737,10510,5029,2269))
    '2025' = @(@(208563,223934,228970,220257), @(1081,653,2833,4201))
    '9M25' = @(@(208563,223934,228970), @(1081,653,2833))
    '9M26' = @(@(217727,241042,241511), @(6804,9727,8727))
}
$pairs = [ordered]@{
    'BEA nominal domestic final sales 2007 to 2009' = @('410.271','270.166')
    'BEA nominal domestic final sales 2019 to 2020' = @('591.368','523.311')
    'Census QFR 2Q19 to 2Q20 revenue' = @('218435','98979')
    'Census ACES motor vehicle capex 2007 to 2009' = @('19.4','9.7')
    'GM automotive capex 2019 to 2020' = @('7.5','5.3')
    'U.S. dealer inventory Apr08 to Aug09' = @('160064','96804')
    'U.S. dealer inventory Dec19 to Sep21' = @('232616','146941')
    'World registrations OICA 2019 to 2020' = @('92065258','79668636')
    'CPI first half 2007 to 2009' = @('136.875','134.636')
    'CPI first half 2019 to 2020' = @('147.498','147.253')
}
$year19Sales = [decimal]24578
$year20Sales = [decimal]31536
$year21Sales = [decimal]53823
$year22Sales = [decimal]81462
$year23Sales = [decimal]96773
$year24Sales = [decimal]97690
$year25Sales = [decimal]94827
$referenceShockVolume = [decimal]'0.34'
$referenceShockPrice = [decimal]'0.045'

function Sum-Decimal($values) {
    $subtotal = [decimal]0
    foreach ($value in $values) { $subtotal += [decimal]$value }
    $subtotal
}
$revenues = @{}
foreach ($year in $industry.Keys) {
    $revenue = Sum-Decimal $industry[$year][0]
    $ebit = Sum-Decimal $industry[$year][1]
    $revenues[$year] = $revenue
    '{0}: revenue ${1:N3}bn, EBIT ${2:N3}bn, EBIT margin {3:P2}' -f $year,($revenue/1000),($ebit/1000),($ebit/$revenue)
}
foreach ($name in $pairs.Keys) {
    $from, $to = $pairs[$name]
    '{0}: {1:P2}' -f $name,([decimal]$to/[decimal]$from-1)
}
'QFR annual declines 2007-09 {0:P2}, 2019-20 {1:P2}, 2023-25 {2:P2}. 9M25-26 {3:P2}.' -f ($revenues['2009']/$revenues['2007']-1),($revenues['2020']/$revenues['2019']-1),($revenues['2025']/$revenues['2023']-1),($revenues['9M26']/$revenues['9M25']-1)
'Tesla EBIT margins combined for 2019-22 and 2023-25: {0:P2}, {1:P2}' -f (([decimal](-69+1994+6523+13656))/($year19Sales+$year20Sales+$year21Sales+$year22Sales)),(([decimal](8891+7076+4355))/($year23Sales+$year24Sales+$year25Sales))
'Model auto revenue trough versus no-cycle path: {0:P2}' -f (1-(1-$referenceShockVolume)*(1-$referenceShockPrice))
