Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# USD thousands. Columns are FY2019 through FY2022.
# LPL 2020 and 2022 Forms 10-K, Item 8. Use recast 2020 cash-flow components from FY2022.
$years = @(2019,2020,2021,2022)
$revenue = @(5624856,5871640,7720830,8600825)
$pretax = @(741835,626073,601329,1111653)
$interest = @(130001,105765,104414,126234)
$netIncome = @(559880,472640,459866,845702)
$propertyDA = @(95779,109732,151428,199817)
$intangibleAmortization = @(65334,67358,79260,87560)
$capex = @(156389,155532,215987,306596)
$stockPay = @(32864,33975,44175,52608)
$deals = @(25853,30556,245913,56458)
$loanForgiveness = @(92502,113126,151427,179529)
$cashMovements = @(
    @{ Components=@(-20602,-7180,-235499,-52365,-16848,-12855,-1446,-62670,-6398,107927,15822,8462,87210,-12861,2318,7); Loan=235499 }
    @{ Components=@(28475,-57372,-219813,-18480,16072,-126641,256977,-2259,12710,-6585,137142,-1967); Loan=219813 }
    @{ Components=@(-174236,-4764,-526677,-140021,-8732,-136182,177703,80376,29771,12390,211819,-2227); Loan=526677 }
    @{ Components=@(17254,46227,-341872,-107588,-73,-148263,982705,-22367,-19087,50664,183381,-2574); Loan=341872 }
)
$cycles = @(
    @{ Name='2019-20'; MarketPeak=3386.15; MarketTrough=2237.40; ClientPeak=764.4; ClientTrough=669.9; FocusPeak=388153.64; FocusTrough=361954.09; VolumePeak=1771096807512; VolumeTrough=2773109114496 }
    @{ Name='2021-22'; MarketPeak=4796.56; MarketTrough=3577.03; ClientPeak=1206.4; ClientTrough=1038.4; FocusPeak=398543.90; FocusTrough=421262.60; VolumePeak=2874893079386; VolumeTrough=2980822029407 }
)
$crisisHistory = @(
    @{ Year=2007; Revenue=2716574; OperatingExpenses=2485246; NetIncome=61069; DA=78748; Capex=71294; SBC=2160; Acquisitions=88689; BoughtIntangibles=3444; Movements=@(-85024,-52508,-37109,-3771,3648,-6103,22257,112103,17570,16442,13750,475,8432,2031) }
    @{ Year=2008; Revenue=3116349; OperatingExpenses=2905652; NetIncome=45496; DA=100462; Capex=62812; SBC=4859; Acquisitions=13258; BoughtIntangibles=0; Movements=@(114833,-71247,423,2542,8434,-6687,27287,56334,-26191,-26257,26628,1633,-4239,-8927) }
    @{ Year=2009; Revenue=2749505; OperatingExpenses=2575716; NetIncome=47520; DA=108296; Capex=8313; SBC=8124; Acquisitions=0; BoughtIntangibles=0; Movements=@(38268,59500,-50937,-3832,-4346,-8061,-28664,30932,-3517,9713,-236,11945,9186,93) }
)

function Get-Change ([decimal]$start, [decimal]$end) { return $end / $start - 1 }
if ((Get-Change 4 3) -ne [decimal]-0.25) { throw 'The percentage-change check failed.' }

$margins = @(for ($column = 0; $column -lt $years.Count; $column++) {
    ([decimal]$pretax[$column] + [decimal]$interest[$column]) / [decimal]$revenue[$column]
})
Write-Output '| FY | Revenue | EBIT | Net income | D&A | Capex | Working-capital cash investment | Adviser loans, included | SBC | Acquisitions net of cash | Loan forgiveness | EBIT margin |'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
for ($column = 0; $column -lt $years.Count; $column++) {
    $workingCapital = [decimal]0
    foreach ($movement in $cashMovements[$column].Components) { $workingCapital -= [decimal]$movement }
    $ebit = [decimal]$pretax[$column] + [decimal]$interest[$column]
    $totalDA = [decimal]$propertyDA[$column] + [decimal]$intangibleAmortization[$column]
    $values = @($revenue[$column], $ebit, $netIncome[$column], $totalDA, $capex[$column],
        $workingCapital, $cashMovements[$column].Loan, $stockPay[$column], $deals[$column], $loanForgiveness[$column])
    $inMillions = $values | ForEach-Object { '{0:N1}' -f ([decimal]$_ / 1000) }
    Write-Output ('| {0} | {1} | {2:P1} |' -f $years[$column], ($inMillions -join ' | '), $margins[$column])
}
Write-Output ('2019-20 average EBIT margin: {0:P1}' -f (($margins[0] + $margins[1]) / 2))
Write-Output ('2021-22 average EBIT margin: {0:P1}' -f (($margins[2] + $margins[3]) / 2))
foreach ($cycle in $cycles) {
    $price = Get-Change $cycle.MarketPeak $cycle.MarketTrough
    $assets = Get-Change $cycle.ClientPeak $cycle.ClientTrough
    $industry = Get-Change $cycle.FocusPeak $cycle.FocusTrough
    $volume = Get-Change $cycle.VolumePeak $cycle.VolumeTrough
    Write-Output ('{0} | index {1:P1} | assets {2:P1} | industry revenue {3:P1} | volume {4:P1}' -f $cycle.Name,$price,$assets,$industry,$volume)
}

# IPO prospectus, MD&A and consolidated statements F-32 to F-33.
# Exclude segregated cash movements to align with the modern presentation.
$crisisMargins = [decimal]0
Write-Output '| FY | Net revenue | EBIT | Net income | D&A | Capex | Working-capital cash investment | SBC | Acquisitions | Separately purchased intangibles | EBIT margin |'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($year in $crisisHistory) {
    $operatingIncome = [decimal]$year.Revenue - [decimal]$year.OperatingExpenses
    $workingCapital = [decimal]0
    foreach ($movement in $year.Movements) { $workingCapital -= [decimal]$movement }
    $margin = $operatingIncome / [decimal]$year.Revenue
    $crisisMargins += $margin
    $values = @($year.Revenue, $operatingIncome, $year.NetIncome, $year.DA, $year.Capex,
        $workingCapital, $year.SBC, $year.Acquisitions, $year.BoughtIntangibles)
    $inMillions = $values | ForEach-Object { '{0:N1}' -f ([decimal]$_ / 1000) }
    Write-Output ('| {0} | {1} | {2:P1} |' -f $year.Year, ($inMillions -join ' | '), $margin)
}
Write-Output ('2007-09 average EBIT margin: {0:P1}' -f ($crisisMargins / $crisisHistory.Count))
