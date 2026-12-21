$ErrorActionPreference = 'Stop'

# Final outcome probabilities and per-share values.
$outcomes = @(
    @{ Name = 'Independent Capacity Supplier'; Probability = [decimal]0.35; FairValue = [decimal]84.63 }
    @{ Name = 'Embedded Workflow Platform'; Probability = [decimal]0.20; FairValue = [decimal]284.74 }
    @{ Name = 'Hyperscaler Insourcing'; Probability = [decimal]0.20; FairValue = [decimal]0 }
    @{ Name = 'Compute Demand Reset'; Probability = [decimal]0.05; FairValue = [decimal]0 }
    @{ Name = 'Creditor Restructuring'; Probability = [decimal]0.15; FairValue = [decimal]0 }
    @{ Name = 'Power Delivery Stall'; Probability = [decimal]0.05; FairValue = [decimal]0 }
)
$companyBorrowingRate = [decimal]0.079
$CommonEquityPremium = [decimal]0.040

function Round-ToHalfPercent([decimal]$Rate) {
    [decimal]::Round($Rate * 200, 0, [MidpointRounding]::AwayFromZero) / 200
}

if ((Round-ToHalfPercent 0.097) -ne [decimal]0.095) { throw 'Rate rounding check failed.' }
$marketRate = Round-ToHalfPercent ($companyBorrowingRate + $CommonEquityPremium)
$probability = [decimal]0
$fairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $fairValue += $outcome.Probability * $outcome.FairValue
}
if ($probability -ne 1) { throw 'Outcome probabilities do not sum to one.' }

'Probabilities: {0:F2}' -f $probability
'Weighted value from final outcome values: {0:F4}; report value: {0:F0}' -f $fairValue
'Market rate: {0:P1}' -f $marketRate
