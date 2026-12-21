$base = 3.4348d
$marketToday = 70d
$marketPeriod10 = 94d
$history = @(
    @{ Start=4.6421d; Finish=5.8023d; Years=2; Name='2020–22' }
    @{ Start=5.8023d; Finish=3.4674d; Years=3; Name='2022–25 GAAP' }
    @{ Start=4.4868d; Finish=3.4674d; Years=2; Name='2023–25 GAAP' }
)
$outcomes = @(
    @{ ID='A'; P5=4.1d; P10=4.7d; Probability=0.45d }
    @{ ID='B'; P5=5.2d; P10=6.3d; Probability=0.25d }
    @{ ID='C'; P5=2.7d; P10=2.9d; Probability=0.15d }
    @{ ID='D'; Probability=0.15d }
)
function Get-AnnualGrowth([decimal]$start, [decimal]$finish, [int]$years) {
    $low = 0d
    $high = 2d
    for ($iteration = 0; $iteration -lt 75; $iteration++) {
        $factor = ($low + $high) / 2d
        $trial = $start
        for ($year = 0; $year -lt $years; $year++) {
            $trial *= $factor
        }
        if ($trial -lt $finish) {
            $low = $factor
        } else {
            $high = $factor
        }
    }
    return (($low + $high) / 2d - 1d)
}
$known = Get-AnnualGrowth 100d 121d 2
if ([decimal]::Round($known, 12) -ne 0.10d) { throw 'Annual growth check failed.' }
$probability = 0d
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    if ($outcome.ContainsKey('P5')) {
        '{0}: P0–5 {1:P2}; P0–10 {2:P2}; P5–10 {3:P2}; P10 share {4:P2}' -f $outcome.ID,(Get-AnnualGrowth $base $outcome.P5 5),(Get-AnnualGrowth $base $outcome.P10 10),(Get-AnnualGrowth $outcome.P5 $outcome.P10 5),($outcome.P10/$marketPeriod10)
    }
}
if ($probability -ne 1d) { throw 'Probabilities must sum to one.' }
'Probability {0:P0}; current market share {1:P2}; market growth {2:P2}' -f $probability,($base/$marketToday),(Get-AnnualGrowth $marketToday $marketPeriod10 10)
foreach ($period in $history) {
    '{0} annual growth {1:P2}' -f $period.Name,(Get-AnnualGrowth $period.Start $period.Finish $period.Years)
}
