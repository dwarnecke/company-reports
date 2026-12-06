$ErrorActionPreference = 'Stop'

# Presentation checks for the final report. USD millions except per-share values.
[decimal]$known = 100 / 4
if ($known -ne 25) { throw 'Decimal arithmetic self-test failed.' }

$rows = @(
    [pscustomobject]@{ Outcome='Platform compounding'; Period='P1'; Revenue=[decimal]13600; OwnerCash=[decimal]1764.16 },
    [pscustomobject]@{ Outcome='Platform compounding'; Period='P5'; Revenue=[decimal]16130; OwnerCash=[decimal]2602.60 },
    [pscustomobject]@{ Outcome='Platform compounding'; Period='P10'; Revenue=[decimal]19093; OwnerCash=[decimal]3944.59 },
    [pscustomobject]@{ Outcome='Platform compounding'; Period='Terminal'; Revenue=[decimal]19665.88; OwnerCash=[decimal]4043.21 },
    [pscustomobject]@{ Outcome='Sticky plateau'; Period='P1'; Revenue=[decimal]13480; OwnerCash=[decimal]1683.18 },
    [pscustomobject]@{ Outcome='Sticky plateau'; Period='P5'; Revenue=[decimal]15065; OwnerCash=[decimal]2157.28 },
    [pscustomobject]@{ Outcome='Sticky plateau'; Period='P10'; Revenue=[decimal]17076; OwnerCash=[decimal]3155.13 },
    [pscustomobject]@{ Outcome='Sticky plateau'; Period='Terminal'; Revenue=[decimal]17502.85; OwnerCash=[decimal]3232.60 },
    [pscustomobject]@{ Outcome='Portfolio separation'; Period='P1'; Revenue=[decimal]13480; OwnerCash=[decimal]1683.18 },
    [pscustomobject]@{ Outcome='Portfolio separation'; Period='P5'; Revenue=[decimal]11296; OwnerCash=[decimal]1567.07 },
    [pscustomobject]@{ Outcome='Portfolio separation'; Period='P10'; Revenue=[decimal]12791; OwnerCash=[decimal]2578.02 },
    [pscustomobject]@{ Outcome='Portfolio separation'; Period='Terminal'; Revenue=[decimal]13110.62; OwnerCash=[decimal]2624.58 },
    [pscustomobject]@{ Outcome='Client erosion'; Period='P1'; Revenue=[decimal]13100; OwnerCash=[decimal]1197.66 },
    [pscustomobject]@{ Outcome='Client erosion'; Period='P5'; Revenue=[decimal]12120; OwnerCash=[decimal]483.00 },
    [pscustomobject]@{ Outcome='Client erosion'; Period='P10'; Revenue=[decimal]11591; OwnerCash=[decimal]1120.01 },
    [pscustomobject]@{ Outcome='Client erosion'; Period='Terminal'; Revenue=[decimal]11648.91; OwnerCash=[decimal]1131.77 },
    [pscustomobject]@{ Outcome='Capital restructuring'; Period='P1'; Revenue=[decimal]12800; OwnerCash=[decimal](-685.64) }
)

'Owner-cash margins:'
$rows | ForEach-Object {
    $margin = $_.OwnerCash / $_.Revenue
    '{0} {1}: {2:P4}' -f $_.Outcome, $_.Period, $margin
}

$outcomes = @(
    [pscustomobject]@{ Probability=[decimal]0.27; Value=[decimal]82.17 },
    [pscustomobject]@{ Probability=[decimal]0.53; Value=[decimal]64.04 },
    [pscustomobject]@{ Probability=[decimal]0.08; Value=[decimal]62.91 },
    [pscustomobject]@{ Probability=[decimal]0.10; Value=[decimal]20.21 },
    [pscustomobject]@{ Probability=[decimal]0.02; Value=[decimal]0.00 }
)
$probabilitySum = [decimal]0
$roundedTableWeightedValue = [decimal]0
$outcomes | ForEach-Object {
    $probabilitySum += $_.Probability
    $roundedTableWeightedValue += $_.Probability * $_.Value
}

'Probability sum: {0:F12}' -f $probabilitySum
'Weighted value from displayed two-decimal inputs: {0:F8}' -f $roundedTableWeightedValue
'Full-precision reviewed weighted value: 63.17890770'
