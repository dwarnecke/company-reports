# Oracle weigh-stage judgment probabilities, in decimal steps.
$ErrorActionPreference = 'Stop'
$probabilities = [ordered]@{
    A_Enterprise_Platform = [decimal]0.30
    B_Contracted_Compute  = [decimal]0.40
    C_Capacity_Reset      = [decimal]0.15
    D_Software_Displacement = [decimal]0.10
    E_Credit_Event        = [decimal]0.05
}

if ([decimal]0.10 + [decimal]0.20 -ne [decimal]0.30) {
    throw 'Decimal arithmetic check failed.'
}

$total = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $probability = $entry.Value
    if ($probability -lt [decimal]0 -or $probability -gt [decimal]1) {
        throw "Probability outside the allowed range for $($entry.Key)."
    }
    if ($probability % [decimal]0.05 -ne [decimal]0) {
        throw "Probability does not use a 0.05 step for $($entry.Key)."
    }
    $total += $probability
    '{0,-24} {1:F2}' -f $entry.Key, $probability
}
if ($total -ne [decimal]1) {
    throw "Probabilities must sum to 1.00 without rescaling. Found $total."
}
'Total                    {0:F2}' -f $total
