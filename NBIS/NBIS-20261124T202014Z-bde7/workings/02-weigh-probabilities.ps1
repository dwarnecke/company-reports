Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: probabilities are judgments, expressed as exact decimals.
$probabilities = [ordered]@{
    'O1 Integrated platform' = [decimal]'0.30'
    'O2 Capacity supplier'    = [decimal]'0.45'
    'O3 Buildout stumble'     = [decimal]'0.20'
    'O4 Restructuring'        = [decimal]'0.05'
}

# Small known decimal-arithmetic check required by the common policy.
$knownCheck = [decimal]'0.10' + [decimal]'0.20'
if ($knownCheck -ne [decimal]'0.30') {
    throw "Known decimal check failed: expected 0.30, got $knownCheck"
}

[decimal]$total = [decimal]'0.00'
foreach ($entry in $probabilities.GetEnumerator()) {
    $total += $entry.Value
    '{0,-24} {1:N2}' -f $entry.Key, $entry.Value
}

''
'Known decimal check: {0:N2}' -f $knownCheck
'Probability total:   {0:N2}' -f $total

if ($total -ne [decimal]'1.00') {
    throw "Probabilities do not sum to 1.00: got $total"
}
