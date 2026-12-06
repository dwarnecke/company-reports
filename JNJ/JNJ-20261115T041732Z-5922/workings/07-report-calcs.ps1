# JNJ report-stage presentation calculations.
# Inputs are copied from the completed research and review records.

$fyRevenue = [decimal]94193
$imRevenue = [decimal]60401
$imPriorRevenue = [decimal]56964
$mtRevenue = [decimal]33792
$mtPriorRevenue = [decimal]31857

$outcomes = @(
    [pscustomobject]@{ Name='Launch flywheel'; Probability=[decimal]0.24; Value=[decimal]164.94 },
    [pscustomobject]@{ Name='Orderly handoff'; Probability=[decimal]0.47; Value=[decimal]127.70 },
    [pscustomobject]@{ Name='Patent squeeze'; Probability=[decimal]0.17; Value=[decimal]84.05 },
    [pscustomobject]@{ Name='Device stall'; Probability=[decimal]0.09; Value=[decimal]101.30 },
    [pscustomobject]@{ Name='Capital retreat'; Probability=[decimal]0.03; Value=[decimal]56.38 }
)

$weighted = [decimal]0
$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.Value
    $probabilityTotal += $outcome.Probability
}

$quote = [decimal]285.75
$minimumValue = ($outcomes.Value | Measure-Object -Minimum).Minimum
$maximumValue = ($outcomes.Value | Measure-Object -Maximum).Maximum

Write-Output ('Decimal test: 7 / 4 = {0}' -f ([decimal]7/[decimal]4))
Write-Output ('Innovative Medicine: revenue share={0:P4}; growth={1:P4}' -f ($imRevenue/$fyRevenue),(($imRevenue/$imPriorRevenue)-1))
Write-Output ('MedTech: revenue share={0:P4}; growth={1:P4}' -f ($mtRevenue/$fyRevenue),(($mtRevenue/$mtPriorRevenue)-1))
Write-Output ('Probability total={0}; weighted displayed-value result={1}; rounded whole dollar={2}' -f $probabilityTotal,$weighted,[math]::Round([double]$weighted,0))
Write-Output ('Modeled range={0} to {1}; quote={2}; quote minus maximum={3}' -f $minimumValue,$maximumValue,$quote,($quote-$maximumValue))
