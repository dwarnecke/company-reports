$ErrorActionPreference = 'Stop'
$probabilities = @(0.45d, 0.20d, 0.15d, 0.10d, 0.05d, 0.03d, 0.02d)
$values = @(50.63d, 4.94d, 104.30d, 68.54d, 43.37d, 16.23d, 0d)
$close = 42.05d
$segmentRows = @(
    [pscustomobject]@{Name='Exploration and production'; Current=3366.2d; Prior=3177.8d; Income=1064.9d}
    [pscustomobject]@{Name='Midstream'; Current=715.2d; Prior=639.6d; Income=278.3d}
)

if ([math]::Round(100d / (1.10d * 1.10d), 6) -ne 82.644628d) { throw 'Known-value decimal check failed.' }
[decimal]$weighted = 0d
[decimal]$probabilityTotal = 0d
for ($i=0; $i -lt $values.Count; $i++) {
    $weighted += $values[$i]*$probabilities[$i]
    $probabilityTotal += $probabilities[$i]
}
if ($probabilityTotal -ne 1d -or $weighted -ne 48.9259d) { throw 'Final outcome table reconciliation failed.' }
'Weighted fair value {0:F4}, display {1:F0}, close display {2:F0}' -f $weighted,$weighted,$close
$combinedSegmentSales = $segmentRows[0].Current+$segmentRows[1].Current
foreach ($row in $segmentRows) {
    '{0}: share {1:P1}, growth {2:P1}, margin {3:P1}' -f $row.Name,($row.Current/$combinedSegmentSales),($row.Current/$row.Prior-1d),($row.Income/$row.Current)
}
