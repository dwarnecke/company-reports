$ErrorActionPreference = 'Stop'

# The printed values in the final Review table govern the report.
$outcomes = @(
    @{ Name = 'Differentiated Autonomy'; Probability = [decimal]0.25; Value = [decimal]0.82 }
    @{ Name = 'Competitive Autonomy'; Probability = [decimal]0.35; Value = [decimal]0.00 }
    @{ Name = 'Regional Freight'; Probability = [decimal]0.20; Value = [decimal]0.00 }
    @{ Name = 'Distressed Exit'; Probability = [decimal]0.20; Value = [decimal]0.03 }
)
$regularSessionClose = [decimal]4.18

if ([decimal]0.25 * [decimal]0.80 -ne [decimal]0.20) { throw 'Known weighted contribution failed.' }
$totalProbability = [decimal]0
$fairValue = [decimal]0
$low = $outcomes[0].Value
$high = $low
foreach ($outcome in $outcomes) {
    $totalProbability += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.Value
    $low = [Math]::Min($low,$outcome.Value)
    $high = [Math]::Max($high,$outcome.Value)
}
if ($totalProbability -ne [decimal]1) { throw 'Final probabilities do not sum to one.' }
Write-Output "Probability-weighted value: $fairValue USD per share"
Write-Output "Fair value to cents: $([decimal]::Round($fairValue,2)) USD per share"
Write-Output "Outcome range: $low to $high USD per share"
Write-Output "Regular-session close: $regularSessionClose USD per share. Above outcome range: $($regularSessionClose -gt $high)"
