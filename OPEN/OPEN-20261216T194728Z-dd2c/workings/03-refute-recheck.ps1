param([string]$RunFile = '03-refute-Final.json')
$ErrorActionPreference = 'Stop'
$run = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot $RunFile) | ConvertFrom-Json
$results = @($run.Results)
$rounding = [MidpointRounding]::AwayFromZero
$publishedSum = 0d
$weights = 0d
$rows = @()
$expected = @('A','B','C','D','E')
for ($index = 0; $index -lt $results.Count; $index++) {
    $row = $results[$index]
    $probability = [decimal]$row.Weight
    $encodedPrice = [decimal]::Round([decimal]$row.PerShare,2,$rounding)
    if ($row.Id -ne $expected[$index] -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Missing or unordered outcome.' }
    if ($probability -ne [decimal]::Round($probability,2) -or
        ($probability -ge .10d -and $probability % .05d -ne 0d)) { throw 'Disallowed probability increment.' }
    $weights += $probability
    $publishedSum += $probability*$encodedPrice
    $rows += ('  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $row.Name,$probability,$encodedPrice)
}
if ($results.Count -ne 5 -or [Math]::Abs([decimal]($weights-1d)) -gt .000000001d) { throw 'Failed weight control.' }
$published = [decimal]::Round($publishedSum,2,$rounding)
$exact = [decimal]::Round([decimal]$run.Weighted,2,$rounding)
if ($published -ne $exact) { throw 'The published values do not reproduce fair value to the cent.' }
$encoded = "[`n" + ($rows -join ",`n") + "`n]"
$reparsed = [object[]](ConvertFrom-Json -InputObject $encoded)
if ($reparsed.Count -ne $results.Count) { throw 'The encoded outcome count differs from the table.' }
for ($index = 0; $index -lt $reparsed.Count; $index++) {
    $row = $reparsed[$index]
    if ((($row.PSObject.Properties | ForEach-Object Name) -join ',') -ne 'name,probability,fair_value' -or
        $row.name -ne $results[$index].Name -or
        [decimal]$row.probability -ne [decimal]$results[$index].Weight -or
        [decimal]$row.fair_value -ne [decimal]::Round([decimal]$results[$index].PerShare,2,$rounding)) {
        throw 'The encoded object does not match the outcome table.'
    }
}
$encoded | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json')
'Unrounded weighted: {0:N8}; printed-table weighted: {1:N8}; to the cent: {2:N2}; probability sum: {3:N9}' -f $run.Weighted,$publishedSum,$published,$weights
$encoded
