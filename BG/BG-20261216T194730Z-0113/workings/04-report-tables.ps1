$ErrorActionPreference = 'Stop'
$final = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.csv') | ConvertFrom-Csv
$segments = @(
    [pscustomobject]@{ Name = 'Soybean Processing and Refining'; Sales = [decimal]36313; Prior = [decimal]31930; EBIT = [decimal]1225 }
    [pscustomobject]@{ Name = 'Softseed Processing and Refining'; Sales = [decimal]11252; Prior = [decimal]6951; EBIT = [decimal]521 }
    [pscustomobject]@{ Name = 'Other Oilseeds Processing and Refining'; Sales = [decimal]4633; Prior = [decimal]4151; EBIT = [decimal]118 }
    [pscustomobject]@{ Name = 'Grain Merchandising and Milling'; Sales = [decimal]18128; Prior = [decimal]10073; EBIT = [decimal]465 }
)
[decimal]$companySales = 70329
[decimal]$known = [decimal]0.25 * [decimal]12 + [decimal]0.75 * [decimal]8
if ($known -ne [decimal]9) { throw 'Known weighted-value calculation failed.' }
$final | Format-Table -AutoSize | Out-String | Write-Output
$parsed = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
[decimal]$weighted = 0
[decimal]$probabilities = 0
foreach ($outcome in $parsed) {
    $probabilities += [decimal]$outcome.probability
    $weighted += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($probabilities -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
"Weighted value: $weighted"
$segmentRows = foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Name
        Share = $segment.Sales / $companySales
        Growth = $segment.Sales / $segment.Prior - [decimal]1
        Margin = $segment.EBIT / $segment.Sales
        EBIT = $segment.EBIT
    }
}
$segmentRows | Format-Table -AutoSize | Out-String | Write-Output
$table = @(
    '| Outcome | Probability | Value |'
    '|---|---:|---:|'
    foreach ($outcome in $parsed) {
        $shownValue = if ([decimal]$outcome.fair_value -lt 5) { '{0:N2}' -f [decimal]$outcome.fair_value } else { '{0:N0}' -f [decimal]$outcome.fair_value }
        '| {0} | {1:P0} | \${2} |' -f $outcome.name, [decimal]$outcome.probability, $shownValue
    }
    ''
    '| Segment | Revenue share | Growth | Margin |'
    '|---|---:|---:|---:|'
    foreach ($segment in $segmentRows) {
        '| {0} | {1:P1} | {2:P1} | {3:P1} |' -f $segment.Segment, $segment.Share, $segment.Growth, $segment.Margin
    }
)
Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Value $table -Encoding utf8
