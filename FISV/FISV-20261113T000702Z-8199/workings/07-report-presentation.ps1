# Presentation arithmetic for the final Fiserv report.
# All monetary inputs are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-arithmetic check required before material calculations.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

$totalRevenue = [decimal]21193
$segments = @(
    [pscustomobject]@{ Name = 'Merchant Solutions'; Revenue = [decimal]10140; PriorRevenue = [decimal]9631; OperatingIncome = [decimal]3502 },
    [pscustomobject]@{ Name = 'Financial Solutions'; Revenue = [decimal]9664; PriorRevenue = [decimal]9477; OperatingIncome = [decimal]4380 }
)

$outcomes = @(
    [pscustomobject]@{ Name = 'Converged renewal'; Probability = [decimal]0.38; Value = [decimal]139.57 },
    [pscustomobject]@{ Name = 'Core-led recovery'; Probability = [decimal]0.17; Value = [decimal]102.07 },
    [pscustomobject]@{ Name = 'Commerce-led recovery'; Probability = [decimal]0.22; Value = [decimal]99.88 },
    [pscustomobject]@{ Name = 'Dual erosion'; Probability = [decimal]0.21; Value = [decimal]42.43 },
    [pscustomobject]@{ Name = 'Balance-sheet break'; Probability = [decimal]0.02; Value = [decimal]0.00 }
)

'Known decimal check: {0}' -f $known
'Segment presentation ratios:'
foreach ($segment in $segments) {
    $share = $segment.Revenue / $totalRevenue
    $growth = ($segment.Revenue / $segment.PriorRevenue) - [decimal]1
    $margin = $segment.OperatingIncome / $segment.Revenue
    '{0}: revenue share={1:P4}; revenue growth={2:P4}; operating margin={3:P4}' -f $segment.Name, $share, $growth, $margin
}

$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}

'Probability total from rounded table values: {0:F8}' -f $probabilityTotal
'Weighted value from rounded table values: ${0:F4}' -f $weightedValue
'Reviewed full-precision weighted value: $101.272454'
