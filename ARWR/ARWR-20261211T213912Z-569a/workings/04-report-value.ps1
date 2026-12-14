$ErrorActionPreference = 'Stop'

# December 11, 2026 completed regular session, Stock Analysis historical Close column.
$regularClose = 46.85d
$marketRequiredReturn = 0.11d
$outcomePath = Join-Path (Split-Path -Parent $PSScriptRoot) '03-refute.md'
$published = Get-Content -LiteralPath $outcomePath -Encoding UTF8 -Raw
$matchesInReport = [regex]::Matches($published, '(?s)\x60\x60\x60json\s*(\[[^\x60]*\])\s*\x60\x60\x60')
if ($matchesInReport.Count -lt 1) { throw 'Final outcome table not found.' }

# Parse numbers directly as decimals from the JSON to preserve the printed inputs.
$finalJson = $matchesInReport[$matchesInReport.Count-1].Groups[1].Value
$outcomeFields = [regex]::Matches($finalJson, '"name":\s*"([^"]+)",\s*"probability":\s*(\d+\.\d+),\s*"fair_value":\s*(\d+\.\d+)')
$rules = [Globalization.CultureInfo]::InvariantCulture

function Format-SharePrice([decimal]$Value) {
    $precision = if ($Value -lt 5d) { 2 } else { 0 }
    $rounded = [Math]::Round($Value, $precision, [MidpointRounding]::AwayFromZero)
    '\$' + $rounded.ToString("F$precision", $rules)
}

if ((0.25d * 8d + 0.75d * 4d) -ne 5d -or (Format-SharePrice 18.50d) -ne '\$19') { throw 'Known calculation failed.' }
if ($outcomeFields.Count -ne 6) { throw 'Expected six final outcomes.' }
$weighted = 0d
$sum = 0d
$min = [decimal]::MaxValue
$max = 0d
'| Outcome | Probability | Value |'
'|---|---:|---:|'
foreach ($field in $outcomeFields) {
    $name = $field.Groups[1].Value
    $probability = [decimal]::Parse($field.Groups[2].Value, $rules)
    $fairValue = [decimal]::Parse($field.Groups[3].Value, $rules)
    $sum += $probability
    $weighted += $probability * $fairValue
    $min = [Math]::Min($min, $fairValue)
    $max = [Math]::Max($max, $fairValue)
    '| {0} | {1} | {2} |' -f $name, $probability.ToString('P0',$rules), (Format-SharePrice $fairValue)
}
if ($sum -ne 1d -or $weighted -ne 11.1613d) { throw 'Weighted value check failed.' }
''
'Weighted value from final inputs: {0}. Display: {1}.' -f $weighted,(Format-SharePrice $weighted)
'Close: {0:0.00}. Display: {1}. Market required return: {2:P1}.' -f $regularClose,(Format-SharePrice $regularClose),$marketRequiredReturn
'Close is inside outcome range: {0}.' -f ($regularClose -ge $min -and $regularClose -le $max)
''
'| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
'|---|---:|---:|---:|---:|'
# These are the values printed in the final sensitivity table.
$rowPattern = '(?m)^\|\s*([ABCRLD])\s*\|\s*\$(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|'
$sensitivities = [regex]::Matches($published,$rowPattern)
if ($sensitivities.Count -ne $outcomeFields.Count) { throw 'Sensitivity count differs from final outcomes.' }
for ($i = 0; $i -lt $sensitivities.Count; $i++) {
    $row = $sensitivities[$i]
    $formatted = @(foreach ($column in 2..5) { Format-SharePrice ([decimal]::Parse($row.Groups[$column].Value,$rules)) })
    '| {0} | {1} | {2} | {3} | {4} |' -f $outcomeFields[$i].Groups[1].Value,$formatted[0],$formatted[1],$formatted[2],$formatted[3]
}

