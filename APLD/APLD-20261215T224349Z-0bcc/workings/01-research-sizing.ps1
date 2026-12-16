$ErrorActionPreference = 'Stop'

# USD billions and GW unless otherwise specified. Periods end 2031-12-15 and 2036-12-15.
[decimal]$baseRevenue = 0.872252
[decimal]$fiscal24Revenue = 0.165575
[decimal]$fiscal25Revenue = 0.228569
[decimal]$fiscal26Revenue = 0.611311
[decimal]$marketToday = 50
[decimal]$marketPeriod10 = 200
[decimal]$liveToday = 0.275
[decimal]$contractedToday = 1.560
# Period inputs: billable GW, $m/MW-year base rent, legacy revenue, other group revenue.
$paths = @(
    @{ ID = 'A'; Probability = [decimal]0.25; Period5 = @(3.20,1.68,0.15,0.42); Period10 = @(5.00,1.79,0.10,0.60) }
    @{ ID = 'B'; Probability = [decimal]0.40; Period5 = @(1.85,1.64,0.15,0.27); Period10 = @(2.35,1.74,0.10,0.35) }
    @{ ID = 'C'; Probability = [decimal]0.15; Period5 = @(1.55,1.47,0.12,0.22); Period10 = @(2.10,1.63,0.10,0.30) }
    @{ ID = 'D'; Probability = [decimal]0.15; Period5 = @(1.10,1.58,0.12,0.16); Period10 = @(1.65,1.67,0.10,0.23) }
)
[decimal]$defaultProbability = 0.05

function Get-GrowthRate([decimal]$From, [decimal]$To, [int]$Years) {
    [decimal]$minimum = -1
    [decimal]$maximum = 1 + $To / $From
    for ($iteration = 0; $iteration -lt 70; $iteration++) {
        $middle = ($minimum + $maximum) / 2
        [decimal]$multiple = 1
        for ($year = 0; $year -lt $Years; $year++) {
            $multiple *= (1 + $middle)
        }
        if ($multiple * $From -gt $To) { $maximum = $middle }
        else { $minimum = $middle }
    }
    ($minimum + $maximum) / 2
}

$knownRate = Get-GrowthRate 100 121 2
if ($knownRate -lt [decimal]0.099999 -or $knownRate -gt [decimal]0.100001) {
    throw 'Known calculation failed: 100 to 121 in two years must be 10% per year.'
}
'Historical FY24 to FY26 {0:P2}; FY25 growth {1:P2}; FY26 growth {2:P2}' -f (Get-GrowthRate $fiscal24Revenue $fiscal26Revenue 2),($fiscal25Revenue/$fiscal24Revenue-1),($fiscal26Revenue/$fiscal25Revenue-1)
'Market share today: live {0:P3}; signed {1:P3}' -f ($liveToday/$marketToday),($contractedToday/$marketToday)
[decimal]$probabilityTotal = $defaultProbability
foreach ($path in $paths) {
    $probabilityTotal += $path.Probability
    $mw5,$rent5,$legacy5,$ancillary5 = $path.Period5
    $mw10,$rent10,$legacy10,$ancillary10 = $path.Period10
    $revenue5 = [decimal]$mw5 * [decimal]$rent5 + [decimal]$legacy5 + [decimal]$ancillary5
    $revenue10 = [decimal]$mw10 * [decimal]$rent10 + [decimal]$legacy10 + [decimal]$ancillary10
    $growth5 = Get-GrowthRate $baseRevenue $revenue5 5
    $growth10 = Get-GrowthRate $baseRevenue $revenue10 10
    $growthLate = Get-GrowthRate $revenue5 $revenue10 5
    '{0} | P5 {1:N3} | P10 {2:N3} | CAGR 0-5 {3:P2} | 0-10 {4:P2} | 5-10 {5:P2} | P10 share {6:P3}' -f $path.ID,$revenue5,$revenue10,$growth5,$growth10,$growthLate,([decimal]$mw10/$marketPeriod10)
}
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
'Probability total {0:N2}' -f $probabilityTotal
