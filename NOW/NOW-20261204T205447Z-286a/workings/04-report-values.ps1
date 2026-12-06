$ErrorActionPreference = 'Stop'
$finalOutcomes = @(
    @{ Name='Embedded Workflows'; Probability=[decimal]0.50; Value=[decimal]84.37 },
    @{ Name='Governance Standard'; Probability=[decimal]0.25; Value=[decimal]171.22 },
    @{ Name='Workflow Displacement'; Probability=[decimal]0.20; Value=[decimal]25.42 },
    @{ Name='Procurement Restriction'; Probability=[decimal]0.04; Value=[decimal]70.30 },
    @{ Name='Balance Sheet Failure'; Probability=[decimal]0.01; Value=[decimal]0.00 }
)
$regularClose = [decimal]84.46

if ([decimal]121 / ([decimal]1.10 * [decimal]1.10) -ne 100) { throw 'Decimal arithmetic check failed' }
$probability = [decimal]0
$weighted = [decimal]0
foreach ($outcome in $finalOutcomes) {
    $probability += $outcome.Probability
    $weighted += $outcome.Probability * $outcome.Value
    $decimalPlaces = if ($outcome.Value -lt 5) { 2 } else { 0 }
    '{0} | {1:P0} | {2}' -f $outcome.Name, $outcome.Probability, $outcome.Value.ToString("F$decimalPlaces")
}
if ($probability -ne 1 -or [decimal]::Round($weighted,2) -ne [decimal]92.89) { throw 'Final outcome table does not reconcile' }
'Weighted value {0:F3}; presentation {0:F0} USD per share' -f $weighted
'December 4 regular close {0:F2}; presentation {0:F0} USD per share' -f $regularClose
