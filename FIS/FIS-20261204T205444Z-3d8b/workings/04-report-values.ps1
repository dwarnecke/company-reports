$ErrorActionPreference = 'Stop'
$outcomeFile = Join-Path $PSScriptRoot '03-refute-validated-outcomes.json'
$consolidatedRevenue = [decimal]10677
$segments = @(
    [pscustomobject]@{ Name = 'Banking Solutions'; Revenue = [decimal]7285; PriorRevenue = [decimal]6892 }
    [pscustomobject]@{ Name = 'Capital Market Solutions'; Revenue = [decimal]3196; PriorRevenue = [decimal]2979 }
)

$check = [decimal]0.55 * [decimal]74.14
if ($check -ne [decimal]40.777) { throw 'Known decimal multiplication failed.' }

$probabilityTotal = [decimal]0
$weightedValue = [decimal]0
$outcomes = Get-Content -LiteralPath $outcomeFile -Raw | ConvertFrom-Json
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $probabilityTotal += $probability
    $weightedValue += $probability * $value
    [pscustomobject]@{
        Outcome = $outcome.name
        Probability = $probability
        RecordedValue = $value
        ReportValue = if ($value -lt 5) { $value.ToString('F2') } else { [decimal]::Round($value, 0).ToString('F0') }
    }
}
if ($probabilityTotal -ne 1 -or [decimal]::Round($weightedValue, 2) -ne [decimal]70.58) {
    throw 'Final outcome table does not reconcile.'
}
"Probability total: $probabilityTotal"
"Weighted fair value: $weightedValue"
"Report weighted fair value: $([decimal]::Round($weightedValue, 0))"

foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueSharePct = [decimal]100 * $segment.Revenue / $consolidatedRevenue
        RevenueGrowthPct = [decimal]100 * ($segment.Revenue / $segment.PriorRevenue - 1)
    } | Format-List
}
