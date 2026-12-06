$coreCompounds = [decimal]'0.45'
$adFlywheel = [decimal]'0.15'
$attentionCeiling = [decimal]'0.25'
$moatErosion = [decimal]'0.10'
$restructuring = [decimal]'0.05'

$knownCheck = [decimal]100 / [decimal]4
$probabilitySum = $coreCompounds + $adFlywheel + $attentionCeiling + $moatErosion + $restructuring

Write-Output "Known decimal check (100 / 4): $knownCheck"
Write-Output "Core compounds: $coreCompounds"
Write-Output "Ad flywheel: $adFlywheel"
Write-Output "Attention ceiling: $attentionCeiling"
Write-Output "Moat erosion: $moatErosion"
Write-Output "Restructuring: $restructuring"
Write-Output "Probability sum: $probabilitySum"
