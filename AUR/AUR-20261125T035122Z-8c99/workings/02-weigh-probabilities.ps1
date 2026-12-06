# Aurora Innovation weigh-stage probability audit.
# Probabilities are judgment inputs. This script verifies only arithmetic and
# deliberately contains no operating or valuation assumptions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs
$outcomes = [ordered]@{
    O1_DurablePlatform = [decimal]0.25
    O2_CompetitiveSupplier = [decimal]0.35
    O3_StalledNiche = [decimal]0.25
    O4_RestructuringFailure = [decimal]0.15
}

# Known decimal-arithmetic check.
$knownCheck = [decimal]0.20 + [decimal]0.30 + [decimal]0.50
if ($knownCheck -ne [decimal]1.00) {
    throw 'Decimal arithmetic check failed.'
}

$probabilityTotal = [decimal]0
foreach ($probability in $outcomes.Values) {
    if ($probability -lt [decimal]0 -or $probability -gt [decimal]1) {
        throw 'An outcome probability is outside the interval from zero to one.'
    }
    $probabilityTotal += $probability
}

if ($probabilityTotal -ne [decimal]1.00) {
    throw "Outcome probabilities sum to $probabilityTotal rather than 1.00."
}

"Decimal arithmetic check: 0.20 + 0.30 + 0.50 = $knownCheck"
""
"Outcome probability audit:"
foreach ($outcome in $outcomes.GetEnumerator()) {
    [pscustomobject]@{
        Outcome = $outcome.Key
        Probability = $outcome.Value
    }
}
"Total probability: $probabilityTotal"
