$ErrorActionPreference = 'Stop'

# All prices are in USD per tonne; volumes are in thousands of tonnes LCE.
[decimal]$exarOwnership = 0.448
[decimal]$ppgOwnership = 0.33
[decimal]$currentGlobalKt = 1600
[decimal]$currentSpot = 12000
[decimal]$currentExarShipmentsKt = 39.509
[decimal]$currentExarLtmRevenueM = 618.322
[decimal]$fy2023ExarRevenueM = 34.521
[decimal]$fy2024ExarRevenueM = 197.685
[decimal]$fy2025ExarRevenueM = 271.467
$scenarios = @(
    @{ Id='A'; P=[decimal]0.45; Exar2=44; Exar4=52; Peak=40000; Trough=8000;  Exar5=62; Ppg5=0;  Price5=13000; Exar10=80; Ppg10=45;  Price10=15000; Market10=3500 }
    @{ Id='B'; P=[decimal]0.25; Exar2=40; Exar4=43; Peak=35000; Trough=7000;  Exar5=46; Ppg5=0;  Price5=9000;  Exar10=49; Ppg10=0;   Price10=10000; Market10=3100 }
    @{ Id='C'; P=[decimal]0.15; Exar2=48; Exar4=68; Peak=50000; Trough=10000; Exar5=78; Ppg5=22; Price5=18000; Exar10=83; Ppg10=125; Price10=21000; Market10=4500 }
    @{ Id='D'; P=[decimal]0.07; Exar2=25; Exar4=25; Peak=40000; Trough=8000;  Exar5=25; Ppg5=0;  Price5=13000; Exar10=25; Ppg10=40;  Price10=15000; Market10=3500 }
    @{ Id='E'; P=[decimal]0.05; Exar2=39; Exar4=39; Peak=40000; Trough=8000;  Exar5=39; Ppg5=0;  Price5=13000; Exar10=39; Ppg10=0;   Price10=15000; Market10=3500 }
    @{ Id='F'; P=[decimal]0.03 }
)

function Get-AnnualGrowth {
    param([decimal]$Ratio, [int]$Years)
    [decimal]$low = -0.99
    [decimal]$high = 10
    for ($step = 0; $step -lt 90; $step++) {
        [decimal]$rate = ($low + $high) / 2
        [decimal]$factor = 1
        for ($year = 0; $year -lt $Years; $year++) {
            $factor *= 1 + $rate
        }
        if ($factor -lt $Ratio) { $low = $rate } else { $high = $rate }
    }
    return ($low + $high) / 2
}

if ([decimal]::Round((Get-AnnualGrowth -Ratio 1.21 -Years 2), 12) -ne [decimal]0.10) {
    throw 'Expected 10% annual growth over two years for a 1.21 multiple.'
}

[decimal]$totalProbability = 0
[decimal]$baseRevenue = $exarOwnership * $currentExarLtmRevenueM
[decimal]$currentAttributable = $exarOwnership * $currentExarShipmentsKt
'Current economic revenue M={0:N3}; current gross/attributable volume shares={1:P2}/{2:P2}; spot market B={3:N2}' -f $baseRevenue, ($currentExarShipmentsKt / $currentGlobalKt), ($currentAttributable / $currentGlobalKt), ($currentGlobalKt * $currentSpot / 1000000)
'Historical FY23-25 sales CAGR={0:P2}; FY24-25 change={1:P2}; FY25 versus LTM change={2:P2}' -f (Get-AnnualGrowth -Ratio ($fy2025ExarRevenueM / $fy2023ExarRevenueM) -Years 2), ($fy2025ExarRevenueM / $fy2024ExarRevenueM - 1), ($currentExarLtmRevenueM / $fy2025ExarRevenueM - 1)
foreach ($scenario in $scenarios) {
    $totalProbability += $scenario.P
    if (-not $scenario.ContainsKey('Exar5')) { continue }
    [decimal]$attributable5 = $scenario.Exar5 * $exarOwnership + $scenario.Ppg5 * $ppgOwnership
    [decimal]$attributable10 = $scenario.Exar10 * $exarOwnership + $scenario.Ppg10 * $ppgOwnership
    [decimal]$gross5 = [decimal]$scenario.Exar5 + $scenario.Ppg5
    [decimal]$gross10 = [decimal]$scenario.Exar10 + $scenario.Ppg10
    [decimal]$revenue5 = $attributable5 * $scenario.Price5 / 1000
    [decimal]$revenue10 = $attributable10 * $scenario.Price10 / 1000
    [decimal]$marketValue10 = [decimal]$scenario.Market10 * $scenario.Price10 / 1000000
    '{0}: P5 attributable/gross M={1:N1}/{2:N1}, CAGR {3:P1}; P10 attributable/gross M={4:N1}/{5:N1}, CAGR {6:P1}; P5-P10 CAGR {7:P1}; P10 volume share attrib/gross {8:P2}/{9:P2}; market B={10:N1}' -f $scenario.Id, $revenue5, ($gross5 * $scenario.Price5 / 1000), (Get-AnnualGrowth -Ratio ($revenue5 / $baseRevenue) -Years 5), $revenue10, ($gross10 * $scenario.Price10 / 1000), (Get-AnnualGrowth -Ratio ($revenue10 / $baseRevenue) -Years 10), (Get-AnnualGrowth -Ratio ($revenue10 / $revenue5) -Years 5), ($attributable10 / $scenario.Market10), ($gross10 / $scenario.Market10), $marketValue10
    '{0}: illustrative phase-of-cycle P2/P4 attributable revenue M={1:N1}/{2:N1}; industry benchmark revenue change at 40% market volume growth={3:P1}' -f $scenario.Id, ($exarOwnership * $scenario.Exar2 * $scenario.Peak / 1000), ($exarOwnership * $scenario.Exar4 * $scenario.Trough / 1000), ([decimal]1.40 * $scenario.Trough / $scenario.Peak - 1)
}
if ($totalProbability -ne 1) { throw "Probabilities sum to $totalProbability." }
"Total probability = $totalProbability"
