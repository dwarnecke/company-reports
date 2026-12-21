$ErrorActionPreference = 'Stop'
# Record the market-return judgment before checking the stock quote.
$adobeNormalizedBorrowingCost = [decimal]0.054
$commonResidualClaimAllowance = [decimal]0.04
$roundingStep = [decimal]0.005
$weightedRows = @(
    @{ Probability=[decimal]0.50; Value=[decimal]363.24 },
    @{ Probability=[decimal]0.25; Value=[decimal]559.39 },
    @{ Probability=[decimal]0.25; Value=[decimal]192.51 }
)

if ([decimal]121/([decimal]1.10*[decimal]1.10) -ne 100) { throw 'Decimal check failed' }
$marketRate = [math]::Round(($adobeNormalizedBorrowingCost+$commonResidualClaimAllowance)/$roundingStep,0,[MidpointRounding]::AwayFromZero)*$roundingStep
[decimal]$weighted = 0
[decimal]$probabilities = 0
foreach ($row in $weightedRows) {
    $weighted += $row.Probability*$row.Value
    $probabilities += $row.Probability
}
if ($probabilities -ne 1) { throw 'Probability check failed' }
'Market return {0:P1}; sum of printed outcomes {1:F3}; report value {2:F0}' -f $marketRate,$weighted,$weighted
