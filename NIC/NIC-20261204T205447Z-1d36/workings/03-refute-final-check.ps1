param([string]$RecomputeScript = (Join-Path $PSScriptRoot '03-refute-recompute.ps1'))

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$expectedWeighted = 128.36d
$published = @(
    [pscustomobject]@{ Id = 'A'; Name = 'Regional Compounder'; Probability = 0.55d; Value = 148.77d }
    [pscustomobject]@{ Id = 'B'; Name = 'Repeat Acquirer'; Probability = 0.25d; Value = 140.54d }
    [pscustomobject]@{ Id = 'C'; Name = 'Franchise Erosion'; Probability = 0.15d; Value = 75.98d }
    [pscustomobject]@{ Id = 'D'; Name = 'Forced Resolution'; Probability = 0.05d; Value = 0.00d }
)
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$rerun = @{}
foreach ($line in & $RecomputeScript -Mode Final) {
    if ($line -match '^value\|3\.0+\|') {
        $fields = $line.Split('|')
        $rerun[$fields[2]] = [decimal]::Parse($fields[3], $culture)
    }
}

$items = foreach ($row in $published) {
    if (!$rerun.ContainsKey($row.Id) -or [decimal]::Round($rerun[$row.Id], 2) -ne $row.Value) {
        throw "Published value differs from independently recomputed outcome $($row.Id)."
    }
    $quotedName = ConvertTo-Json $row.Name -Compress
    $probability = $row.Probability.ToString('0.00', $culture)
    $value = $row.Value.ToString('0.00', $culture)
    '  {"name": ' + $quotedName + ', "probability": ' + $probability + ', "fair_value": ' + $value + '}'
}
$json = "[`n" + ($items -join ",`n") + "`n]"
$readBack = ConvertFrom-Json -InputObject $json
if ($published.Count -ne $readBack.Count -or $published.Count -ne $rerun.Count) { throw 'An outcome is missing.' }
$probabilitySum = 0d
$weighted = 0d
for ($index = 0; $index -lt $readBack.Count; $index++) {
    $item = $readBack[$index]
    $printed = $published[$index]
    if (($item.PSObject.Properties.Name -join '|') -ne 'name|probability|fair_value') { throw 'Unexpected JSON keys.' }
    if ($item.name -ne $printed.Name -or [decimal]$item.probability -ne $printed.Probability -or [decimal]$item.fair_value -ne $printed.Value) {
        throw 'JSON values differ from the publication table.'
    }
    if ($printed.Probability % 0.05d -ne 0d) { throw 'Unexpected probability step.' }
    $probabilitySum += [decimal]$item.probability
    $weighted += [decimal]$item.probability * [decimal]$item.fair_value
}
if ([math]::Abs($probabilitySum - 1d) -gt 0.000000001d) { throw 'Probabilities do not sum to one.' }
if ([decimal]::Round($weighted, 2) -ne $expectedWeighted) { throw 'Weighted value does not match the publication table.' }
'Probability sum ' + $probabilitySum.ToString('0.00', $culture)
'Weighted value from printed values ' + $weighted.ToString('0.0000', $culture)
'Rounded weighted value ' + $expectedWeighted.ToString('0.00', $culture)
$json

