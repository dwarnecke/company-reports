$revenue = [decimal]17311.953
$segments = @(
    [pscustomobject]@{ Name = 'Northeast'; Current = [decimal]1242.515; Prior = [decimal]1068.199; Profit = [decimal]293.867 },
    [pscustomobject]@{ Name = 'Southeast'; Current = [decimal]2959.063; Prior = [decimal]2880.882; Profit = [decimal]560.480 },
    [pscustomobject]@{ Name = 'Florida'; Current = [decimal]4264.540; Prior = [decimal]4706.048; Profit = [decimal]821.646 },
    [pscustomobject]@{ Name = 'Midwest'; Current = [decimal]2727.733; Prior = [decimal]2590.309; Profit = [decimal]539.061 },
    [pscustomobject]@{ Name = 'Texas'; Current = [decimal]1675.539; Prior = [decimal]2140.699; Profit = [decimal]162.179 },
    [pscustomobject]@{ Name = 'West'; Current = [decimal]3876.804; Prior = [decimal]3933.430; Profit = [decimal]378.997 },
    [pscustomobject]@{ Name = 'Financial Services'; Current = [decimal]388.667; Prior = [decimal]432.994; Profit = [decimal]158.030 }
)

$test = [decimal]10 / [decimal]4
Write-Output "Decimal test: $test"
foreach ($segment in $segments) {
    $share = $segment.Current / $revenue
    $growth = ($segment.Current / $segment.Prior) - [decimal]1
    $margin = $segment.Profit / $segment.Current
    Write-Output ("{0}: share={1:P4}; growth={2:P4}; margin={3:P4}" -f $segment.Name, $share, $growth, $margin)
}

$probabilities = @([decimal]0.20, [decimal]0.48, [decimal]0.18, [decimal]0.13, [decimal]0.01)
$values = @([decimal]113.05, [decimal]91.65, [decimal]78.48, [decimal]48.74, [decimal]4.84)
$weighted = [decimal]0
for ($i = 0; $i -lt $probabilities.Count; $i++) {
    $weighted += $probabilities[$i] * $values[$i]
}
Write-Output "Displayed-value weighted fair value: $weighted"
