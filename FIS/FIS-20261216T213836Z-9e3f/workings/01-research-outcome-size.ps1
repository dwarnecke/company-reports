$ErrorActionPreference = 'Stop'

# USD billions. FY25 Article 11 pro forma plus 9M26 less 9M25 ASC 805 pro forma.
$fy2025CombinedRevenue = [decimal]'13.186'
$ytd2026CombinedRevenue = [decimal]'10.181'
$ytd2025CombinedRevenue = [decimal]'9.718'
$fy2023Reported = [decimal]'9.831'
$fy2025Reported = [decimal]'10.677'
$market2023 = [decimal]193
$marketGrowthToToday = [decimal]'0.045'
$marketGrowthAfterToday = [decimal]'0.04'
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]'0.60'; P5 = [decimal]'16.5'; P10 = [decimal]'20.5' }
    @{ Id = 'B'; Probability = [decimal]'0.20'; P5 = [decimal]'18.5'; P10 = [decimal]'25.0' }
    @{ Id = 'C'; Probability = [decimal]'0.15'; P5 = [decimal]'12.5'; P10 = [decimal]'14.0' }
    @{ Id = 'D'; Probability = [decimal]'0.04'; P5 = [decimal]'13.5'; P10 = [decimal]'16.5' }
    @{ Id = 'E'; Probability = [decimal]'0.01' }
)

function Get-CompoundFactor([decimal]$annualFactor, [int]$years) {
    $result = [decimal]1
    for ($year = 1; $year -le $years; $year++) {
        $result *= $annualFactor
    }
    return $result
}

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $target = $end / $start
    $lower = [decimal]0
    $upper = [decimal]3
    for ($iteration = 1; $iteration -le 70; $iteration++) {
        $midpoint = ($lower + $upper) / [decimal]2
        if ((Get-CompoundFactor $midpoint $years) -lt $target) {
            $lower = $midpoint
        } else {
            $upper = $midpoint
        }
    }
    return ($lower + $upper) / [decimal]2 - [decimal]1
}

if ((Get-CompoundFactor ([decimal]'1.05') 2) -ne [decimal]'1.1025') {
    throw 'Decimal compounding failed its known-input check.'
}
$base = $fy2025CombinedRevenue + $ytd2026CombinedRevenue - $ytd2025CombinedRevenue
$marketToday = $market2023 * (Get-CompoundFactor (1 + $marketGrowthToToday) 3)
$marketP10 = $marketToday * (Get-CompoundFactor (1 + $marketGrowthAfterToday) 10)

'Comparable revenue {0:N3} | Today market {1:N2} | P10 market {2:N2} | Today share {3:P2}' -f $base, $marketToday, $marketP10, ($base / $marketToday)
'FY23 to FY25 reported revenue CAGR {0:P2}; combined nine-month GAAP growth {1:P2}' -f (Get-AnnualGrowth $fy2023Reported $fy2025Reported 2), ($ytd2026CombinedRevenue / $ytd2025CombinedRevenue - 1)
'ID | P5 revenue | P10 revenue | CAGR today-P5 | CAGR P5-P10 | CAGR today-P10 | P10 share'
$total = [decimal]0
foreach ($outcome in $outcomes) {
    $total += $outcome.Probability
    if ($outcome.ContainsKey('P5')) {
        $firstFive = Get-AnnualGrowth $base $outcome.P5 5
        $lastFive = Get-AnnualGrowth $outcome.P5 $outcome.P10 5
        $tenYears = Get-AnnualGrowth $base $outcome.P10 10
        '{0} | {1:N1} | {2:N1} | {3:P2} | {4:P2} | {5:P2} | {6:P2}' -f $outcome.Id, $outcome.P5, $outcome.P10, $firstFive, $lastFive, $tenYears, ($outcome.P10 / $marketP10)
    }
}
if ($total -ne [decimal]1) {
    throw "Probabilities total $total rather than 1."
}
'Total probability {0:N2}' -f $total
