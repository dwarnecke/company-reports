# Presentation-only checks from the corrected schedules recorded in the review.
# USD millions except per-share values and percentages.

$knownA = [decimal]0.1
$knownB = [decimal]0.2
Write-Output ("Known decimal test: {0}" -f ($knownA + $knownB))

$rows = @(
    [pscustomobject]@{ Outcome = 'Repeatable scale'; Period = 'P1'; Revenue = [decimal]4501.8; OwnerCash = [decimal]-2935.1; PV = [decimal]-2683.2 },
    [pscustomobject]@{ Outcome = 'Repeatable scale'; Period = 'P5'; Revenue = [decimal]28900.0; OwnerCash = [decimal]3130.4; PV = [decimal]1998.5 },
    [pscustomobject]@{ Outcome = 'Repeatable scale'; Period = 'P10'; Revenue = [decimal]27142.5; OwnerCash = [decimal]3546.6; PV = [decimal]1445.6 },
    [pscustomobject]@{ Outcome = 'Repeatable scale'; Period = 'Terminal'; Revenue = [decimal]27821.1; OwnerCash = [decimal]3227.6; PV = [decimal]19093.579 },
    [pscustomobject]@{ Outcome = 'Finite buildout'; Period = 'P1'; Revenue = [decimal]3586.5; OwnerCash = [decimal]-2324.7; PV = [decimal]-2125.1 },
    [pscustomobject]@{ Outcome = 'Finite buildout'; Period = 'P5'; Revenue = [decimal]8775.0; OwnerCash = [decimal]-442.7; PV = [decimal]-282.7 },
    [pscustomobject]@{ Outcome = 'Finite buildout'; Period = 'P10'; Revenue = [decimal]7800.0; OwnerCash = [decimal]883.4; PV = [decimal]360.1 },
    [pscustomobject]@{ Outcome = 'Finite buildout'; Period = 'Terminal'; Revenue = [decimal]7917.0; OwnerCash = [decimal]788.5; PV = [decimal]4073.200 },
    [pscustomobject]@{ Outcome = 'Contract reset'; Period = 'P1'; Revenue = [decimal]2408.9; OwnerCash = [decimal]-1623.6; PV = [decimal]-1484.3 },
    [pscustomobject]@{ Outcome = 'Contract reset'; Period = 'P5'; Revenue = [decimal]3250.0; OwnerCash = [decimal]-1703.4; PV = [decimal]-1087.5 },
    [pscustomobject]@{ Outcome = 'Contract reset'; Period = 'P10'; Revenue = [decimal]2169.0; OwnerCash = [decimal]-1256.3; PV = [decimal]-512.1 },
    [pscustomobject]@{ Outcome = 'Contract reset'; Period = 'Terminal'; Revenue = [decimal]2169.0; OwnerCash = [decimal]-1277.9; PV = [decimal]-5547.063 },
    [pscustomobject]@{ Outcome = 'Creditor control'; Period = 'P1'; Revenue = [decimal]1465.1; OwnerCash = [decimal]-1775.4; PV = [decimal]-1623.0 }
)

Write-Output 'Key-year owner-cash margins:'
foreach ($row in $rows) {
    $margin = $row.OwnerCash / $row.Revenue
    Write-Output ("{0} {1}: Revenue={2:F1}; OwnerCash={3:F1}; Margin={4:P2}; PV={5:F3}" -f $row.Outcome, $row.Period, $row.Revenue, $row.OwnerCash, $margin, $row.PV)
}

$outcomes = @(
    [pscustomobject]@{ Probability = [decimal]0.30; Value = [decimal]68.978168174 },
    [pscustomobject]@{ Probability = [decimal]0.43; Value = [decimal]12.469312760 },
    [pscustomobject]@{ Probability = [decimal]0.20; Value = [decimal]0 },
    [pscustomobject]@{ Probability = [decimal]0.07; Value = [decimal]0 }
)

$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}

Write-Output ("Probability total: {0:F12}" -f $probabilityTotal)
Write-Output ("Weighted fair value: {0:F9}" -f $weightedValue)
