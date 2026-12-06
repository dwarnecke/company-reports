$ErrorActionPreference = 'Stop'

# USD thousands, except share counts in thousands and percentages as decimals.
# Cadence FY2025 Form 10-K Item 8 and Q3 2026 Form 10-Q Part I Item 1.
$inputs = [ordered]@{
    Revenue           = @(5296759, 4641264, 4089986, 4691982, 3856645)
    OperatingIncome   = @(1492042, 1350763, 1251225, 1310360, 1028707)
    NetIncome         = @(1108888, 1055484, 1041144, 992483, 720752)
    DA                = @(227828, 196935, 145292, 320159, 163269)
    Capex             = @(141871, 142542, 102337, 163254, 100830)
    SBC               = @(455175, 391219, 325611, 429836, 342011)
    AcquisitionsCash  = @(429538, 737574, 198351, 2143429, 250695)
    IntangiblesCash   = @(0, 0, 166, 6975, 0)
    OperatingCashFlow = @(1728781, 1260551, 1349176, 1414436, 1175286)
    Interest          = @(116541, 75999, 36185, 97124, 87101)
    RD                = @(1768772, 1549093, 1441796, 1577251, 1304190)
    ProductSales      = @(4821589, 4213509, 3834359, 4266901, 3489063)
    ProductCosts      = @(518673, 436600, 331760, 502362, 374672)
    ServicesSales     = @(475170, 427755, 255627, 425081, 367582)
    ServicesCosts     = @(203576, 210902, 103281, 187123, 158823)
}
# Operating asset/liability movements, cash-flow signs. The first five rows
# form the working-capital proxy. The other rows reconcile the broader measure.
$workingCapital = @( 
    @(-274894, -180287, -11748, -84285, -90666),
    @(-91029, -82771, -65895, -172927, -60858),
    @(43382, -81529, 39015, 39812, -14834),
    @(184897, 33676, 5415, -263024, -23237),
    @(69411, 66478, -21583, 148835, 44456),
    @(-18569, 11866, -45784, -38982, 5811),
    @(13551, 23592, 1802, 7295, 14546)
)
$categoryMix = [ordered]@{ EDA = @(70, 71); IP = @(14, 13); SDA = @(16, 16) }
$shareCount = @{ BasicPoint = 274379; BasicQuarter = 273748; DilutedQuarter = 275278 }
$buybacks = [ordered]@{ FY25 = @(925034, 3165); FY24 = @(550026, 1930); FY23 = @(700134, 3145); NineMonths26 = @(800025, 2556) }
$capitalInputs = @{ EquityFY24 = 4673578; EquityFY25 = 5474181; DebtFY24 = 2476183; DebtFY25 = 2480150; CashFY24 = 2644030; CashFY25 = 3001317; TaxRate = [decimal]0.25; Settlement = 128545 }
$liquidity = @{ Cash = 1452020d; Notes = 2500000d; Drawn = 150000d; Facility = 1250000d }
$china = @(680.0d, 680.7d, 505.1d)
$hexagon = @{ Combined9M26 = 4755577d; Combined9M25 = 4073228d; ConsiderationGross = 3123931d; CashAcquired = 154600d; HistoricalRevenue = 280000d }
$beta = @{ ConsiderationNet = 1140000d; HistoricalRevenue = 90000d }

function Get-Trailing([decimal[]] $Values) {
    $Values[0] + $Values[3] - $Values[4]
}
if ((Get-Trailing @(100, 0, 0, 90, 75)) -ne 115 -or ([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Known decimal calculation failed.'
}
$nwc = [decimal[]]::new(5)
$broad = [decimal[]]::new(5)
for ($column = 0; $column -lt 5; $column++) {
    for ($row = 0; $row -lt $workingCapital.Count; $row++) {
        $broad[$column] -= [decimal]$workingCapital[$row][$column]
        if ($row -lt 5) { $nwc[$column] -= [decimal]$workingCapital[$row][$column] }
    }
}
$inputs['WorkingCapital'] = $nwc
$inputs['BroadOperatingAssetsLiabilities'] = $broad
$inputs.GetEnumerator() | ForEach-Object {
    [decimal[]] $v = $_.Value
    '{0,-35} {1,10:N3} {2,10:N3} {3,10:N3} {4,10:N3}' -f $_.Key, ((Get-Trailing $v) / 1000), ($v[0] / 1000), ($v[1] / 1000), ($v[2] / 1000)
}
$categoryMix.GetEnumerator() | ForEach-Object {
    '{0} FY25, FY24 USDm: {1:N3}, {2:N3}' -f $_.Key, ([decimal]$_.Value[0] * [decimal]$inputs.Revenue[0] / 100000), ([decimal]$_.Value[1] * [decimal]$inputs.Revenue[1] / 100000)
}
$buybacks.GetEnumerator() | ForEach-Object { '{0} repurchase USD/share: {1:N2}' -f $_.Key, ([decimal]$_.Value[0] / $_.Value[1]) }
$pointDiluted = [decimal]$shareCount.BasicPoint + $shareCount.DilutedQuarter - $shareCount.BasicQuarter
'Point diluted shares, millions: {0:N3}' -f ($pointDiluted / 1000)
'TTM EBIT/gross interest: {0:N2}x' -f ((Get-Trailing $inputs.OperatingIncome) / (Get-Trailing $inputs.Interest))
'FY25 product gross margin: {0:P1}; service gross margin: {1:P1}' -f (1 - [decimal]$inputs.ProductCosts[0] / $inputs.ProductSales[0]), (1 - [decimal]$inputs.ServicesCosts[0] / $inputs.ServicesSales[0])
$averageCapital = ([decimal]$capitalInputs.EquityFY24 + $capitalInputs.EquityFY25 + $capitalInputs.DebtFY24 + $capitalInputs.DebtFY25 - $capitalInputs.CashFY24 - $capitalInputs.CashFY25) / 2
$normalizedOperatingIncome = [decimal]$inputs.OperatingIncome[0] + $capitalInputs.Settlement
'FY25 reported and settlement-adjusted return on book operating capital: {0:P1}, {1:P1}' -f ([decimal]$inputs.OperatingIncome[0] * (1 - $capitalInputs.TaxRate) / $averageCapital), ($normalizedOperatingIncome * (1 - $capitalInputs.TaxRate) / $averageCapital)
'Gross principal debt, liquidity and net principal debt, USDm: {0:N3}, {1:N3}, {2:N3}' -f (($liquidity.Notes + $liquidity.Drawn) / 1000), (($liquidity.Cash + $liquidity.Facility - $liquidity.Drawn) / 1000), (($liquidity.Notes + $liquidity.Drawn - $liquidity.Cash) / 1000)
'China TTM revenue USDm and share: {0:N1}, {1:P1}' -f ($china[0] + $china[1] - $china[2]), (($china[0] + $china[1] - $china[2]) * 1000 / (Get-Trailing $inputs.Revenue))
'9M reported and pro forma Hexagon-perimeter revenue growth: {0:P1}, {1:P1}' -f ([decimal]$inputs.Revenue[3] / $inputs.Revenue[4] - 1), ($hexagon.Combined9M26 / $hexagon.Combined9M25 - 1)
'Net consideration / announced historical annual revenue, Hexagon and BETA: {0:N1}x, {1:N1}x' -f (($hexagon.ConsiderationGross - $hexagon.CashAcquired) / $hexagon.HistoricalRevenue), ($beta.ConsiderationNet / $beta.HistoricalRevenue)
