$ErrorActionPreference = 'Stop'
$json = @'
[
  {"name": "Differentiated Care", "probability": 0.45, "fair_value": 590.50},
  {"name": "Prevention Standard", "probability": 0.20, "fair_value": 856.84},
  {"name": "Formulary Substitution", "probability": 0.25, "fair_value": 360.21},
  {"name": "Early Generics", "probability": 0.07, "fair_value": 277.32},
  {"name": "Safety Restriction", "probability": 0.03, "fair_value": 223.70}
]
'@
$changeLog = @(
    [pscustomobject]@{ Finding='F1'; ID='B'; PBefore=[decimal]0.20; PAfter=[decimal]0.20;
        ValueBefore=[decimal]884.82; ValueAfter=[decimal]856.84 }
)
$expected = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-workings.csv'))
$decoded = ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $expected.Count -or $json.TrimStart()[0] -ne '[') {
    throw 'Outcome count or array format differs.'
}
$namesFound = @{}
$total = [decimal]0
$fairValue = [decimal]0
for ($i = 0; $i -lt $expected.Count; $i++) {
    $row = $expected[$i]
    $entry = $decoded[$i]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') {
        throw "Unexpected keys at row $i."
    }
    if ($namesFound.ContainsKey($entry.name) -or !$row.ID -or !$entry.name) { throw "Duplicate or missing outcome at $i." }
    $namesFound[$entry.name] = $true
    $p = [decimal]$entry.probability
    $price = [decimal]$entry.fair_value
    if ($entry.name -cne $row.Name -or $p -ne [decimal]$row.Probability -or $price -ne [decimal]$row.Final) {
        throw "JSON and case $($row.ID) disagree."
    }
    if ($p % [decimal]0.01 -ne 0 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0)) {
        throw "Probability steps fail for $($row.ID)."
    }
    if ($price -ne [decimal]$row.Modeled) {
        $change = $changeLog | Where-Object ID -eq $row.ID
        if (!$change -or $change.ValueBefore -ne [decimal]$row.Modeled -or $change.ValueAfter -ne $price -or
            $change.PBefore -ne $p -or $change.PAfter -ne $p) {
            throw "Change log fails for $($row.ID)."
        }
    }
    $total += $p
    $fairValue += $p * $price
}
if ([math]::Abs($total - 1) -gt [decimal]0.000000001 -or [decimal]::Round($fairValue, 2) -ne [decimal]553.27) {
    throw "Probability or fair value fails ($total, $fairValue)."
}
Write-Output "JSON shape, all five rows, changes and probability total verified. Printed-price total: $fairValue; fair value 553.27."
