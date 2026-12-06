Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: outcome probabilities. Keep valuation assumptions qualitative in this stage.
$probabilities = [ordered]@{
    A = [decimal]'0.40' # Scaled Platform
    B = [decimal]'0.25' # Managed Harvest
    C = [decimal]'0.25' # Contract Impairment
    D = [decimal]'0.07' # Core Migration
    E = [decimal]'0.03' # Financial Restructuring
}

# Small known calculation required by the common policy.
$knownCheck = [decimal]'0.40' + [decimal]'0.25' + [decimal]'0.25' + [decimal]'0.07' + [decimal]'0.03'
if ($knownCheck -ne [decimal]'1.00') {
    throw "Known probability check failed: $knownCheck"
}

$sum = [decimal]'0'
foreach ($probability in $probabilities.Values) {
    if ($probability -lt [decimal]'0' -or $probability -gt [decimal]'1') {
        throw "Probability outside [0,1]: $probability"
    }
    $sum += $probability
}

if ($sum -ne [decimal]'1.00') {
    throw "Outcome probabilities must sum to 1.00; actual sum is $sum"
}

Write-Output "KnownCheck=$knownCheck"
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}={1:N2}" -f $entry.Key, $entry.Value)
}
Write-Output ("ProbabilitySum={0:N2}" -f $sum)
