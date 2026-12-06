# Veeva weigh-stage outcome probabilities.
# No operating forecast figures are set in this stage.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$probabilities = [ordered]@{
    IntegratedStandard = [decimal]0.25
    DurableSpecialist = [decimal]0.50
    CommercialFracture = [decimal]0.15
    HorizontalBreakout = [decimal]0.05
    SuiteCommoditized = [decimal]0.05
}

if (([decimal]1.2 + [decimal]2.3) -ne [decimal]3.5) {
    throw 'Decimal arithmetic self-check failed.'
}

[decimal]$total = 0
foreach ($entry in $probabilities.GetEnumerator()) {
    $total += $entry.Value
    '{0}: {1:N2}' -f $entry.Key, $entry.Value
}

'Total: {0:N2}' -f $total
if ($total -ne [decimal]1.00) {
    throw "Outcome probabilities sum to $total, not 1.00."
}
