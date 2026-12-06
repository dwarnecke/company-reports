# Inputs: qualitative outcome probabilities as of 2026-11-24.
# No operating forecasts are set in the weigh stage.
$outcomes = [ordered]@{
    'O1 AI Reinforcement'       = [decimal]'0.35'
    'O2 Capacity Glut'          = [decimal]'0.30'
    'O3 Regulated Utility'      = [decimal]'0.20'
    'O4 Platform Displacement'  = [decimal]'0.10'
    'O5 Capital Reset'          = [decimal]'0.04'
    'O6 Funding Failure'        = [decimal]'0.01'
}

# Small known decimal-arithmetic check required by the common policy.
$known = [decimal]'0.10' + [decimal]'0.20'
if ($known -ne [decimal]'0.30') {
    throw "Known decimal check failed: expected 0.30, got $known"
}

$sum = [decimal]'0.00'
foreach ($entry in $outcomes.GetEnumerator()) {
    $sum += [decimal]$entry.Value
    '{0,-26} {1:P0}' -f $entry.Key, $entry.Value
}

"Known check: 0.10 + 0.20 = $known"
"Probability sum: $sum"

if ($sum -ne [decimal]'1.00') {
    throw "Probabilities must sum to 1.00; got $sum"
}
