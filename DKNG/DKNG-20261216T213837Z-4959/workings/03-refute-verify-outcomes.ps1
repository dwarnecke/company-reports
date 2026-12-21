$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$finalTable = @(
    @{ Id='A'; Name='State-Led Gaming'; P=.50d; Value=30.27d; Sens=@(36.34d,25.91d,23.34d,34.94d) },
    @{ Id='B'; Name='Direct Exchange'; P=.25d; Value=51.11d; Sens=@(62.40d,43.03d,38.09d,52.69d) },
    @{ Id='C'; Name='Broker-Led Markets'; P=.15d; Value=24.75d; Sens=@(29.71d,21.18d,18.98d,27.56d) },
    @{ Id='D'; Name='Binding Gaming Limits'; P=.08d; Value=10.68d; Sens=@(12.78d,9.17d,7.95d,10.42d) },
    @{ Id='E'; Name='Creditor Restructuring'; P=.02d; Value=0d; Sens=@(0d,0d,0d,0d) }
)
$original = @(30.24d,51.08d,24.72d,10.47d,0d)
$lossesStage = @(30.24d,51.08d,24.72d,10.65d,0d)
$expectedWeighted = 32.48d
$auditPath = Join-Path $PSScriptRoot '03-refute-recompute.ps1'
$audit = & $auditPath -Stage Corrected -Section Values
$weights = 0d
$weighted = 0d
$originalTotal = 0d
$lossesTotal = 0d
$weightedSens = [decimal[]]@(0,0,0,0)
$jsonRows = @(
    for ($i=0; $i -lt $finalTable.Count; $i++) {
        $row = $finalTable[$i]
        $match = @($audit | Where-Object { $_ -match ('^\| {0} \|' -f $row.Id) })
        if ($match.Count -ne 1) { throw "Missing unique recomputation for $($row.Id)" }
        $cells = $match[0].Split('|') | ForEach-Object { $_.Trim() }
        if ([decimal]::Parse($cells[3],$culture) -ne $row.Value) { throw "Final table differs from recomputation for $($row.Id)" }
        $step = .05d
        if ($row.P -lt .10d) { $step = .01d }
        if ($row.P % $step -ne 0d) { throw "Probability step fails for $($row.Id)" }
        $weights += $row.P
        $weighted += $row.P * $row.Value
        $originalTotal += $row.P * $original[$i]
        $lossesTotal += $row.P * $lossesStage[$i]
        for ($j=0; $j -lt 4; $j++) {
            if ([decimal]::Parse($cells[5+$j],$culture) -ne $row.Sens[$j]) { throw "Sensitivity differs for $($row.Id)" }
            $weightedSens[$j] += $row.P * $row.Sens[$j]
        }
        '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $row.Name,$row.P.ToString('0.00',$culture),$row.Value.ToString('0.00',$culture)
    }
)
if ([math]::Abs($weights-1d) -gt .000000001d -or [decimal]::Round($weighted,2,[MidpointRounding]::AwayFromZero) -ne $expectedWeighted) { throw 'Final printed-weight arithmetic fails.' }
$json = '[' + [Environment]::NewLine + ($jsonRows -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $finalTable.Count) { throw 'Unexpected JSON row count.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $actualKeys = @($parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($actualKeys -join ',') -ne 'fair_value,name,probability') { throw 'JSON properties differ.' }
    if ($parsed[$i].name -ne $finalTable[$i].Name -or [decimal]$parsed[$i].probability -ne $finalTable[$i].P -or [decimal]$parsed[$i].fair_value -ne $finalTable[$i].Value) { throw 'JSON row differs.' }
}
[IO.File]::WriteAllText((Join-Path $PSScriptRoot '03-refute-validated-outcomes.json'),$json)
'Original printed weighted {0:F6}; losses stage {1:F6}; final printed weighted {2:F6}; final reported {3:F2}; sum {4:F10}' -f $originalTotal,$lossesTotal,$weighted,$expectedWeighted,$weights
'Weighted sensitivities {0:F2} / {1:F2} / {2:F2} / {3:F2}' -f $weightedSens[0],$weightedSens[1],$weightedSens[2],$weightedSens[3]
$json
