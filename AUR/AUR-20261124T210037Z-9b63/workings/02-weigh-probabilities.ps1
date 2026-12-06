# Inputs: scenario probabilities. Stage Weigh sets no operating or valuation figures.
$probabilities = [ordered]@{
    "A Scaled moat"          = [decimal]'0.25'
    "B Open competition"     = [decimal]'0.35'
    "C Industrial reset"     = [decimal]'0.20'
    "D Safety reversal"      = [decimal]'0.10'
    "E Funding failure"      = [decimal]'0.10'
}

# Small known check before the report calculation.
$known = [decimal]'0.10' + [decimal]'0.20'
if ($known -ne [decimal]'0.30') {
    throw "Decimal arithmetic check failed."
}

$total = [decimal]'0.00'
foreach ($entry in $probabilities.GetEnumerator()) {
    $total += $entry.Value
    "{0}: {1:N2}" -f $entry.Key, $entry.Value
}

"Known decimal check: {0:N2}" -f $known
"Probability total: {0:N2}" -f $total

if ($total -ne [decimal]'1.00') {
    throw "Scenario probabilities do not sum to 1.00."
}
