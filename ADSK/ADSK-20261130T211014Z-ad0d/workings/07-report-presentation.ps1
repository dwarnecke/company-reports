$ErrorActionPreference = 'Stop'

# Final outcome values and the latest sensitivities, in USD per share.
$outcomes = @(
    @{ Name='Design Franchise'; Probability=[decimal]0.55; Value=[decimal]197.80; Sensitivities=234.35D,171.24D,178.16D,194.45D }
    @{ Name='Lifecycle Platform'; Probability=[decimal]0.25; Value=[decimal]264.16; Sensitivities=323.46D,222.48D,227.41D,218.07D }
    @{ Name='Seat Compression'; Probability=[decimal]0.10; Value=[decimal]107.94; Sensitivities=124.17D,95.75D,100.08D,96.97D }
    @{ Name='Workflow Displacement'; Probability=[decimal]0.09; Value=[decimal]57.62; Sensitivities=63.62D,52.95D,52.85D,44.56D }
    @{ Name='Creditor Restructuring'; Probability=[decimal]0.01; Value=[decimal]0; Sensitivities=0D,0D,0D,0D }
)
$regularSessionClose = [decimal]241.52 # ChartExchange, ADSK, November 30, 2026 regular session
$normalizedNetIncomeGaps = [decimal]130.263,[decimal]288.683

$factor = [decimal]1
foreach ($year in 1..2) { $factor *= [decimal]1.10 }
if ([decimal]::Round([decimal]100/$factor,6) -ne [decimal]82.644628) { throw 'Decimal check failed.' }

function Format-PerShare([decimal]$Amount) {
    $places = 0
    if ([math]::Abs($Amount) -lt 5) { $places = 2 }
    [decimal]::Round($Amount,$places,[MidpointRounding]::AwayFromZero).ToString('F'+$places,[cultureinfo]::InvariantCulture)
}

$weight = [decimal]0
$probabilities = [decimal]0
foreach ($outcome in $outcomes) {
    $weight += $outcome.Probability*$outcome.Value
    $probabilities += $outcome.Probability
    $sens = foreach ($value in $outcome.Sensitivities) { Format-PerShare $value }
    Write-Output ('{0} | {1:F2} | {2} | {3}' -f $outcome.Name,$outcome.Probability,(Format-PerShare $outcome.Value),($sens -join ' | '))
}
if ($probabilities -ne 1 -or [decimal]::Round($weight,2) -ne [decimal]190.81) { throw 'Outcome table did not reconcile.' }
$higherOutcomes = $outcomes | Where-Object { $_.Value -gt $regularSessionClose } | ForEach-Object { $_.Name }
Write-Output ('Weighted value {0:F4}; displayed {1}; close displayed {2}; outcomes above the close: {3}' -f
    $weight,(Format-PerShare $weight),(Format-PerShare $regularSessionClose),($higherOutcomes -join ', '))
Write-Output ('Consensus gaps displayed in USD millions: {0}' -f (($normalizedNetIncomeGaps | ForEach-Object { [decimal]::Round($_) }) -join ', '))
