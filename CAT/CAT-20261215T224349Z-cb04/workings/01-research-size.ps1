$ErrorActionPreference = 'Stop'

# Rounded USD billions, external revenue. Columns: construction, resources including rail,
# power generation, other power, and finance plus net corporate/other revenue.
$startingRevenue = [decimal]77.773
$history = @(
    @{Label = '2012 to 2025'; Start = 65.875; End = 67.589; Years = 13}
    @{Label = '2016 to 2025'; Start = 38.537; End = 67.589; Years = 9}
    @{Label = '2019 to 2025'; Start = 53.800; End = 67.589; Years = 6}
    @{Label = '2023 to 2025'; Start = 67.060; End = 67.589; Years = 2}
)
$drivers = @(
    @{ID = 'A'; P5 = @(37,21,20,15,5); P10 = @(46,26,27,19,6); P5CycleDrag = 8; ShareNumerator = 55; OEMMarket = 345; DataTwh = 1400; CatTwh = 35; Probability = 0.40}
    @{ID = 'B'; P5 = @(41,23,31,17,5); P10 = @(51,31,50,24,7); P5CycleDrag = 9; ShareNumerator = 64; OEMMarket = 365; DataTwh = 1900; CatTwh = 150; Probability = 0.30}
    @{ID = 'C'; P5 = @(34,19,12,14,4); P10 = @(42,25,19,19,5); P5CycleDrag = 8; ShareNumerator = 49; OEMMarket = 330; DataTwh = 950; CatTwh = 9; Probability = 0.20}
    @{ID = 'D'; P5 = @(33,18,18,15,4); P10 = @(36,20,22,19,4); P5CycleDrag = 8; ShareNumerator = 36; OEMMarket = 345; DataTwh = 1400; CatTwh = 28; Probability = 0.09}
)
$defaultProbability = [decimal]0.01
$growthTolerance = [decimal]0.0000001
$hoursPerYear = [decimal]8760
$averageSiteLoadFactor = [decimal]0.60

function Get-CompoundGrowth([decimal]$start, [decimal]$end, [int]$years) {
    [decimal]$low = 0
    [decimal]$high = 3
    while (($high - $low) -gt $growthTolerance) {
        $factor = ($low + $high) / 2
        [decimal]$compounded = 1
        for ($year = 0; $year -lt $years; $year++) { $compounded *= $factor }
        if ($compounded * $start -lt $end) { $low = $factor } else { $high = $factor }
    }
    ($low + $high) / 2 - 1
}

function Get-Total([object[]]$items) {
    [decimal]$total = 0
    foreach ($item in $items) { $total += [decimal]$item }
    $total
}

if ([math]::Abs([decimal]((Get-CompoundGrowth 100 121 2) - [decimal]0.10)) -gt [decimal]0.000001) {
    throw 'Known compound-growth check failed.'
}
Write-Output 'Known compound-growth check passed (100 to 121 in two years = 10% per year).'

$probability = $defaultProbability
$drivers | ForEach-Object {
    $probability += [decimal]$_.Probability
    $p5 = Get-Total $_.P5
    $p10 = Get-Total $_.P10
    [pscustomobject]@{
        ID = $_.ID
        P5 = $p5
        P10 = $p10
        P5CycleDrag = $_.P5CycleDrag
        GrowthP5 = '{0:P2}' -f (Get-CompoundGrowth $startingRevenue $p5 5)
        GrowthP10 = '{0:P2}' -f (Get-CompoundGrowth $startingRevenue $p10 10)
        GrowthP5to10 = '{0:P2}' -f (Get-CompoundGrowth $p5 $p10 5)
        ComparableOEMShare = '{0:P1}' -f ([decimal]$_.ShareNumerator / $_.OEMMarket)
        DataCenterEnergyShare = '{0:P1}' -f ([decimal]$_.CatTwh / $_.DataTwh)
        CatOperatingGW = '{0:N1}' -f ([decimal]$_.CatTwh * 1000 / ($hoursPerYear * $averageSiteLoadFactor))
    }
} | Format-Table -AutoSize
if ($probability -ne 1) { throw "Outcome probabilities sum to $probability." }
Write-Output "Outcome probabilities sum to $probability."
$history | ForEach-Object {
    '{0}: {1:P2}' -f $_.Label,(Get-CompoundGrowth $_.Start $_.End $_.Years)
}
