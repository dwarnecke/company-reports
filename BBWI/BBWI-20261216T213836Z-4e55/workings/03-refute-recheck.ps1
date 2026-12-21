$ErrorActionPreference = 'Stop'
$source = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$probability = [decimal]0
$weighted = [decimal]0
$lines = [System.Collections.Generic.List[string]]::new()
foreach ($row in $source) {
    $p = [decimal]$row.Probability
    if ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) { throw "Probability step: $($row.ID)" }
    if ($p -lt [decimal]0.10 -and $p % [decimal]0.01 -ne 0) { throw "Probability step: $($row.ID)" }
    if (!$row.Name -or !$row.ID -or $null -eq $row.Value) { throw 'Incomplete outcome row.' }
    $probability += $p
    $value = [math]::Round([decimal]$row.Value, 2)
    $weighted += $p * $value
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    $lines.Add('  {"name": ' + $name + ', "probability": ' + $p.ToString('0.00',$culture) +
        ', "fair_value": ' + $value.ToString('0.00',$culture) + '}')
}
if ([math]::Abs(1 - $probability) -gt [decimal]0.000000001) { throw 'Probability sum failed.' }
$json = '[' + [Environment]::NewLine + ($lines -join (',' + [Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = (ConvertFrom-Json -InputObject $json)
if ($parsed.Count -ne $source.Count) { throw 'JSON count failed.' }
foreach ($i in 0..($source.Count - 1)) {
    $item = $parsed[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON key check failed.' }
    if ($item.name -ne $source[$i].Name -or [decimal]$item.probability -ne [decimal]$source[$i].Probability -or
        [decimal]$item.fair_value -ne [math]::Round([decimal]$source[$i].Value,2)) { throw 'JSON and table differ.' }
}
'Weighted from printed outcomes = ' + $weighted.ToString('0.00',$culture)
$json

