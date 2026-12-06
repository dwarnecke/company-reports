$ErrorActionPreference = 'Stop'

# Review outcome table in USD per share.
$outcomes = @(
    @{ Probability=[decimal]'0.40'; Value=[decimal]'93.95' }
    @{ Probability=[decimal]'0.35'; Value=[decimal]'42.20' }
    @{ Probability=[decimal]'0.15'; Value=[decimal]'14.15' }
    @{ Probability=[decimal]'0.09'; Value=[decimal]'81.25' }
    @{ Probability=[decimal]'0.01'; Value=[decimal]'0.00' }
)

# Company-specific return reference, using the trailing cash measure after
# capex and recognized stock pay, over October cash-adjusted invested capital.
$cashFromOperations = [decimal]'4.711'
$capex = [decimal]'0.443'
$stockPay = [decimal]'2.051'
$octoberInvestedCapital = [decimal]'22.291'
$rateIncrement = [decimal]'0.005'

if ([decimal]110 / [decimal]'1.10' -ne 100) {
    throw 'Known calculation did not reproduce'
}
$probability = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probability += $outcome.Probability
    $weightedValue += $outcome.Probability*$outcome.Value
}
if ($probability -ne 1) { throw 'Probability total differs from 1' }
$cashReturn = ($cashFromOperations-$capex-$stockPay)/$octoberInvestedCapital
$marketRate = [math]::Round($cashReturn/$rateIncrement,0)*$rateIncrement
'Weighted fair value before rounding: {0}' -f $weightedValue
'Weighted fair value to nearest dollar: {0}' -f [math]::Round($weightedValue,0)
'Company cash return reference: {0:P8}' -f $cashReturn
'Market rate to nearest half percent: {0:P1}' -f $marketRate
