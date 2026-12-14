$ErrorActionPreference = 'Stop'

# Estimate the return investors require before consulting the share quote.
# The Treasury yield supplies time value. A six-point judgment reflects
# market-indexed uranium sales, an up-front mine build and exposure to the
# cost of long-duration capital. Discrete operating and credit events
# already enter the scenario probabilities.
$treasury = [decimal]0.0493
$marketExposurePremium = [decimal]0.060
$rateIncrement = [decimal]0.005
$outcomes = @(
    @{Name='Arrow Mine Plan'; Probability=[decimal]0.55; Value=[decimal]4.33}
    @{Name='PCE Integration'; Probability=[decimal]0.10; Value=[decimal]5.52}
    @{Name='Cost Advantage Lost'; Probability=[decimal]0.15; Value=[decimal]1.80}
    @{Name='Funding Pause'; Probability=[decimal]0.10; Value=[decimal]2.78}
    @{Name='Operating Licence Block'; Probability=[decimal]0.05; Value=[decimal]0.00}
    @{Name='Creditor Restructuring'; Probability=[decimal]0.05; Value=[decimal]0.00}
)
if ([math]::Round([decimal]0.102 / $rateIncrement) * $rateIncrement -ne [decimal]0.100) {
    throw 'Known rate rounding check failed.'
}
$marketRate = [math]::Round(($treasury + $marketExposurePremium) / $rateIncrement) * $rateIncrement
$weightedValue = [decimal]0
$weights = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
    $weights += $outcome.Probability
}
if ($weights -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
'Market rate {0:P1}, scenario-weighted value {1:F5} or {1:F2} per share.' -f $marketRate,$weightedValue
