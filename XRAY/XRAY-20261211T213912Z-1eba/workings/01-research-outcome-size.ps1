$ErrorActionPreference = 'Stop'
# USD billions. Period zero is the latest filed trailing year.
$groupToday = 3.575d
$wellspectToday = 0.351d
$marketToday = 28.2d
$marketYear10 = 44d
$base2023 = 3.965d
$base2025 = 3.680d
$base2019 = 4.029d
$peerAlign2019 = 2.407d
$peerAlign2025 = 4.035d
$outcomes = @(
    @{ID='A'; Year5Dental=3.67d; Year5Wellspect=0.48d; Year10Dental=4.63d; Year10Wellspect=0.62d; Probability=0.40d},
    @{ID='B'; Year5Dental=2.77d; Year5Wellspect=0.48d; Year10Dental=3.03d; Year10Wellspect=0.62d; Probability=0.40d},
    @{ID='C'; Year5Dental=2.85d; Year5Wellspect=0d; Year10Dental=3.15d; Year10Wellspect=0d; Probability=0.15d}
)
$defaultProbability = 0.05d

function Get-AnnualGrowth([decimal]$start, [decimal]$end, [int]$years) {
    $ratio = $end / $start
    $lower = [decimal]0
    $upper = [decimal]2
    for ($iteration = 0; $iteration -lt 55; $iteration++) {
        $factor = ($lower + $upper) / 2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $years; $year++) {
            $compounded *= $factor
        }
        if ($compounded -lt $ratio) {
            $lower = $factor
        } else {
            $upper = $factor
        }
    }
    return ($upper + $lower) / 2 - 1
}
$knownGrowth = Get-AnnualGrowth 100 121 2
if ($knownGrowth -lt 0.09999999d -or $knownGrowth -gt 0.10000001d) {
    throw 'Known compound-growth calculation failed.'
}
$probability = $defaultProbability
foreach ($outcome in $outcomes) {
    $year5 = $outcome.Year5Dental + $outcome.Year5Wellspect
    $year10 = $outcome.Year10Dental + $outcome.Year10Wellspect
    $probability += $outcome.Probability
    '{0}: Year 5 {1:N2} ({2:P2}); year 10 {3:N2} ({4:P2}); year 5–10 {5:P2}; year 10 dental share {6:P2}' -f
        $outcome.ID, $year5, (Get-AnnualGrowth $groupToday $year5 5), $year10,
        (Get-AnnualGrowth $groupToday $year10 10), (Get-AnnualGrowth $year5 $year10 5),
        ($outcome.Year10Dental / $marketYear10)
}
if ($probability -ne 1d) { throw 'Outcome probabilities do not sum to one.' }
'Probability total: {0}' -f $probability
'Dental share today: {0:P2}' -f (($groupToday - $wellspectToday) / $marketToday)
'Market annual growth: {0:P2}' -f (Get-AnnualGrowth $marketToday $marketYear10 10)
'XRAY FY2023–FY2025 annual growth: {0:P2}' -f (Get-AnnualGrowth $base2023 $base2025 2)
'XRAY FY2019–FY2025 annual growth: {0:P2}' -f (Get-AnnualGrowth $base2019 $base2025 6)
'Align FY2019–FY2025 annual growth: {0:P2}' -f (Get-AnnualGrowth $peerAlign2019 $peerAlign2025 6)
