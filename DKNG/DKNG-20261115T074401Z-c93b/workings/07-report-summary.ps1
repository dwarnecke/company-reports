# Stage 07 report-only arithmetic. Inputs are copied from the final reviewed table.
# Dollars per Class A share unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) {
    [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}

if ((D '12.5') * (D '0.8') -ne (D '10.0')) { throw 'Decimal arithmetic self-test failed.' }

$outcomes = @(
    [pscustomobject]@{Name='Hybrid Coexistence'; Probability=D '0.33'; FairValue=D '35.34'},
    [pscustomobject]@{Name='Core Retrenchment'; Probability=D '0.27'; FairValue=D '26.50'},
    [pscustomobject]@{Name='Exchange Breakout'; Probability=D '0.22'; FairValue=D '59.61'},
    [pscustomobject]@{Name='Competitive Squeeze'; Probability=D '0.09'; FairValue=D '7.70'},
    [pscustomobject]@{Name='Regulatory Collision'; Probability=D '0.08'; FairValue=D '0.00'},
    [pscustomobject]@{Name='Capital Restructuring'; Probability=D '0.01'; FairValue=D '0.00'}
)

$probabilitySum = D '0'
$weightedFairValue = D '0'
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedFairValue += $outcome.Probability * $outcome.FairValue
}
if ($probabilitySum -ne (D '1')) { throw 'Probabilities do not sum to one.' }

$quote = D '18.89'
$roundedWeighted = [decimal]::Round($weightedFairValue, 0, [MidpointRounding]::AwayFromZero)
$roundedQuote = [decimal]::Round($quote, 0, [MidpointRounding]::AwayFromZero)
$roundedGap = $roundedWeighted - $roundedQuote

'Arithmetic self-test: passed'
'Probability sum: {0:F9}' -f $probabilitySum
'Weighted fair value from final table: {0:F6}' -f $weightedFairValue
'Report weighted fair value: ${0:F0}' -f $roundedWeighted
'November 13, 2026 close: ${0:F2}; report quote: ${1:F0}' -f $quote,$roundedQuote
'Rounded fair-value less rounded quote: ${0:F0}' -f $roundedGap
'Report outcome values:'
foreach ($outcome in $outcomes) {
    $display = if ($outcome.FairValue -lt (D '5')) {
        '${0:F2}' -f $outcome.FairValue
    } else {
        '${0:F0}' -f ([decimal]::Round($outcome.FairValue, 0, [MidpointRounding]::AwayFromZero))
    }
    '{0} | {1:P0} | {2}' -f $outcome.Name,$outcome.Probability,$display
}
