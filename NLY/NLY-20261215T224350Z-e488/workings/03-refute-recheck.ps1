$ErrorActionPreference = 'Stop'

# Final report data. Cross-check main outcomes, change log, and JSON against the independent engine.
$orderedIds = @('A','B','C','D','E')
$tableNames = @('Portfolio Reinvestment','Institutional Expansion','Funding Retrenchment','Collateral Default','Guarantee Retrenchment')
$tableProbabilities = @(0.60d,0.20d,0.10d,0.05d,0.05d)
$tableValues = @(18.27d,21.01d,9.66d,1.09d,13.95d)
$expectedWeighted = 16.88d
$changedRows = @(
    @(1,'A',18.25d,18.27d), @(1,'B',20.99d,21.01d), @(1,'C',9.64d,9.65d), @(1,'E',13.93d,13.95d),
    @(2,'A',18.27d,18.27d), @(2,'B',21.01d,21.01d), @(2,'C',9.65d,9.66d), @(2,'D',1.09d,1.09d), @(2,'E',13.95d,13.95d),
    @(3,'A',18.27d,18.27d), @(3,'B',21.01d,21.01d), @(3,'C',9.66d,9.66d), @(3,'E',13.95d,13.95d)
)

. (Join-Path $PSScriptRoot '03-refute-recompute.ps1') | Out-Null
$jsonPath = Join-Path $PSScriptRoot '03-refute-outcomes.json'
$jsonText = Get-Content -LiteralPath $jsonPath -Raw
$jsonRows = $jsonText | ConvertFrom-Json
if ($jsonText.TrimStart()[0] -ne '[' -or $jsonRows.Count -ne $orderedIds.Count) { throw 'Final JSON must be a five-row array.' }
$totalProbability = 0d
$weightedFromTable = 0d
for ($i = 0; $i -lt $orderedIds.Count; $i++) {
    $id = $orderedIds[$i]
    $row = $jsonRows[$i]
    $p = [decimal]$row.probability
    $value = [decimal]$row.fair_value
    $step = if ($p -lt 0.10d) { 0.01d } else { 0.05d }
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -cne $tableNames[$i] -or $p -ne $tableProbabilities[$i] -or $value -ne $tableValues[$i]) { throw "$id final JSON and table differ." }
    if ($p % $step -ne 0d -or $p -ne $outcomes[$id].P -or $value -ne [math]::Round($final.Cases[$id].Value,2)) { throw "$id probability or value failed the recheck." }
    $totalProbability += $p
    $weightedFromTable += $p * $value
}
$stageValues = foreach ($stage in 0..3) { Get-ReconstructedPortfolio $stage $rate }
foreach ($row in $changedRows) {
    $stage,$id,$before,$after = $row
    $old = $stageValues[$stage-1].Cases[$id].Value
    $new = $stageValues[$stage].Cases[$id].Value
    if ($old -eq $new -or [math]::Round($old,2) -ne $before -or [math]::Round($new,2) -ne $after) { throw "F$stage $id change-log row does not tie." }
}
foreach ($stage in 1..3) {
    foreach ($id in $orderedIds) {
        $changed = $stageValues[$stage-1].Cases[$id].Value -ne $stageValues[$stage].Cases[$id].Value
        $logged = @($changedRows | Where-Object { $_[0] -eq $stage -and $_[1] -eq $id }).Count
        if ($changed -ne ($logged -eq 1) -or $logged -gt 1) { throw "F$stage $id change-log coverage is incorrect." }
    }
}
if ([math]::Abs($totalProbability - 1d) -gt 0.000000001d -or [math]::Round($weightedFromTable,2) -ne $expectedWeighted) { throw 'Final weighted value or probability failed the recheck.' }
'Checked JSON, all five rows, all 13 monetary changes, probability sum {0:F9}, and weighted fair value {1:F2} (unrounded printed-row total {2:F3}).' -f $totalProbability, $expectedWeighted, $weightedFromTable
