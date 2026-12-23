$ErrorActionPreference = 'Stop'
$names = [ordered]@{ A='Workshop Recovery'; B='Destination Rollout'; C='Ritual Erosion'; D='Import Squeeze'; E='License Reset'; F='Liquidity Restructuring'; G='Collector Breakout' }
. (Join-Path $PSScriptRoot '03-refute-rebuild.ps1') | Out-Null
$invariant = [Globalization.CultureInfo]::InvariantCulture
$weightedFromTable = [decimal]0
$originalWeighted = [decimal]0
$log = [Collections.Generic.List[string]]::new()
$sensitivities = [Collections.Generic.List[string]]::new()
$outcomes = [Collections.Generic.List[string]]::new()
$jsonRows = [Collections.Generic.List[string]]::new()
foreach ($id in $names.Keys) {
    $row = $result[$id]
    $value = [decimal]$row.Base.ToString('F2',$invariant)
    $prob = [decimal]$row.P.ToString('F2',$invariant)
    $weightedFromTable += $prob * $value
    $originalWeighted += $prob * [decimal]$row.Old
    $outcomes.Add(('| {0} | {1} | {2:F2} | {3:F2} |' -f $id,$names[$id],$prob,$value))
    $jsonRows.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $names[$id],$prob.ToString('F2',$invariant),$value.ToString('F2',$invariant)))
    if ($row.Old.ToString('F2',$invariant) -ne $row.Calendar.ToString('F2',$invariant)) {
        $log.Add(('| F1 | {0} | {1:F2} → {1:F2} | {2:F2} → {3:F2} |' -f $id,$prob,$row.Old,$row.Calendar))
    }
    if ($row.Calendar.ToString('F2',$invariant) -ne $row.Base.ToString('F2',$invariant)) {
        $channelLog = '| F2 | {0} | {1:F2} → {1:F2} | {2:F2} → {3:F2} |' -f $id,$prob,$row.Calendar,$value
    }
    if ($value -ne [decimal]$row.Old) {
        $sensitivities.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} (P{5}) |' -f $id,$row.Low,$row.High,$row.CashOnly,$row.Peak,$row.PeakP))
    }
}
$log.Add($channelLog)
$jsonText = "[`n" + ($jsonRows -join ",`n") + "`n]"
$roundTrip = ConvertFrom-Json -InputObject $jsonText
$jsonProbability = [decimal]0; $jsonValue = [decimal]0
for ($i=0;$i -lt $roundTrip.Count;$i++) {
    $entry = $roundTrip[$i]
    $table = $outcomes[$i].Split('|').Trim()
    if (($entry.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $entry.name -cne $table[2] -or [decimal]$entry.probability -ne [decimal]$table[3] -or
        [decimal]$entry.fair_value -ne [decimal]$table[4]) { throw 'JSON diverges from outcome table.' }
    $jsonProbability += [decimal]$entry.probability
    $jsonValue += ([decimal]$entry.probability) * ([decimal]$entry.fair_value)
}
if ($jsonProbability -ne 1 -or $jsonValue -ne $weightedFromTable -or $sensitivities.Count -ne 6 -or $log.Count -ne 7) { throw 'Corrections do not reconcile.' }
$roundedChanges = [Math]::Round($corr1,2)+[Math]::Round($corr2,2)+[Math]::Round($corrRate,2)
if ([Math]::Round($weightedFromTable,2)-[Math]::Round($originalWeighted,2) -ne [decimal]$roundedChanges) { throw 'Rounded findings do not bridge reported values.' }
$sensHeader = '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
$logHeader = '| Finding | ID | Probability before → after | Value before → after |'
$outcomeHeader = '| ID | Name | Probability | Per-share value |'
$sensHeader,'|---|---:|---:|---:|---:|',$sensitivities,'',$logHeader,'|---|---|---:|---:|',$log,'',('**Weighted fair value ${0:F2} per share**' -f $weightedFromTable),'',$outcomeHeader,'|---|---|---:|---:|',$outcomes,'','```json',$jsonText,'```' | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.md')
'Original, printed values {0:F4}; final, printed values {1:F4}; probabilities {2:F2}; signed effects {3:F6} and {4:F6}' -f $originalWeighted,$weightedFromTable,$jsonProbability,$corr1,$corr2
