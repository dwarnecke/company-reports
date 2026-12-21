$ErrorActionPreference = 'Stop'

# Market and company revenues in USD billions. Market figures are judgment estimates.
$revenueToday = [decimal]2.525
$vaccineSalesToday = [decimal]2.365
$vaccineMarketToday = [decimal]14
$vaccineMarketPeriod10 = [decimal]20
$restrictedVaccineMarketPeriod10 = [decimal]13
$oncologyMarketToday = [decimal]28
$oncologyMarketPeriod10 = [decimal]45
$melanomaMarketToday = [decimal]3.8
$melanomaMarketPeriod10 = [decimal]6
$allianceEconomicFraction = [decimal]0.5
$fy2023Revenue = [decimal]6.848
$fy2025Revenue = [decimal]1.944
$cases = @(
    @{ ID='A'; P=[decimal]0.40; P5=[decimal[]]@(2.6,1.2,0,0.1); P10=[decimal[]]@(2.9,1.6,0,0.1) },
    @{ ID='B'; P=[decimal]0.30; P5=[decimal[]]@(2.7,3.4,0,0.1); P10=[decimal[]]@(3.1,6.8,0,0.1) },
    @{ ID='C'; P=[decimal]0.15; P5=[decimal[]]@(2.7,0,0,0.1); P10=[decimal[]]@(3.1,0,0,0.1) },
    @{ ID='D'; P=[decimal]0.07; P5=[decimal[]]@(1.25,0,0,0.05); P10=[decimal[]]@(1.45,0,0,0.05) },
    @{ ID='E'; P=[decimal]0.05; P5=[decimal[]]@(2.3,0,0.6,0.1); P10=[decimal[]]@(2.45,0,0.95,0.1) },
    @{ ID='F'; P=[decimal]0.03 }
)

function Get-Cagr([decimal]$Start, [decimal]$End, [int]$Years) {
    if ($Start -le 0 -or $End -le 0 -or $Years -le 0) { throw 'CAGR requires positive inputs.' }
    $target = $End / $Start
    $lower = [decimal]0
    $upper = [decimal]1 + $target
    for ($step = 0; $step -lt 60; $step++) {
        $midpoint = ($lower + $upper) / [decimal]2
        $growthFactor = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) { $growthFactor *= $midpoint }
        if ($growthFactor -gt $target) { $upper = $midpoint } else { $lower = $midpoint }
    }
    ($lower + $upper) / [decimal]2 - [decimal]1
}

if ([decimal]::Round((Get-Cagr 100 121 2), 8) -ne [decimal]0.10) { throw 'Decimal CAGR check failed.' }
$totalProbability = [decimal]0
foreach ($case in $cases) {
    $totalProbability += $case.P
    if ($null -eq $case.P5) { continue }
    $p5 = [decimal]0
    $p10 = [decimal]0
    foreach ($value in $case.P5) { $p5 += $value }
    foreach ($value in $case.P10) { $p10 += $value }
    $vaccineMarket10 = $vaccineMarketPeriod10
    if ($case.ID -eq 'D') { $vaccineMarket10 = $restrictedVaccineMarketPeriod10 }
    [pscustomobject]@{
        Outcome = $case.ID
        P5Revenue = $p5
        P10Revenue = $p10
        P0ToP5 = '{0:P1}' -f (Get-Cagr $revenueToday $p5 5)
        P0ToP10 = '{0:P1}' -f (Get-Cagr $revenueToday $p10 10)
        P5ToP10 = '{0:P1}' -f (Get-Cagr $p5 $p10 5)
        VaccineShareP10 = '{0:P1}' -f ($case.P10[0] / $vaccineMarket10)
    }
}
if ($totalProbability -ne [decimal]1) { throw 'Probabilities must sum to 1.' }
"Probability sum: $totalProbability"
"FY23-25 revenue CAGR: $('{0:P1}' -f (Get-Cagr $fy2023Revenue $fy2025Revenue 2))"
"Respiratory market share proxy today: $('{0:P1}' -f ($vaccineSalesToday / $vaccineMarketToday))"
"Melanoma market today / P10 (USDbn): $melanomaMarketToday / $melanomaMarketPeriod10"
"A melanoma market P10, underlying joint product share: $('{0:P1}' -f ($cases[0].P10[1] / $allianceEconomicFraction / $melanomaMarketPeriod10))"
"Oncology market today / P10 (USDbn): $oncologyMarketToday / $oncologyMarketPeriod10"
"B oncology market P10, underlying joint product share: $('{0:P1}' -f ($cases[1].P10[1] / $allianceEconomicFraction / $oncologyMarketPeriod10))"
