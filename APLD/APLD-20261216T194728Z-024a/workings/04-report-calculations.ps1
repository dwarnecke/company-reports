$ErrorActionPreference = 'Stop'
$OutcomeTable = Join-Path $PSScriptRoot '03-refute-outcomes-check.json'
$Segments = @(
    @{ Name = 'HPC Hosting'; Revenue = [decimal]385.304; Prior = [decimal]0; OperatingIncome = [decimal]39.127 }
    @{ Name = 'Data Center Hosting'; Revenue = [decimal]154.403; Prior = [decimal]144.193; OperatingIncome = [decimal]48.337 }
    @{ Name = 'ChronoScale'; Revenue = [decimal]71.604; Prior = [decimal]84.376; OperatingIncome = [decimal](-37.043) }
)

if ([decimal]0.25 * [decimal]8 -ne [decimal]2) {
    throw 'Decimal calculation check failed.'
}

$Outcomes = Get-Content -LiteralPath $OutcomeTable -Raw | ConvertFrom-Json
$Probability = [decimal]0
$WeightedValue = [decimal]0
foreach ($Outcome in $Outcomes) {
    $Probability += [decimal]$Outcome.probability
    $WeightedValue += [decimal]$Outcome.probability * [decimal]$Outcome.fair_value
}
if ($Probability -ne [decimal]1) {
    throw 'Outcome probabilities do not sum to one.'
}
"Probability total: $Probability"
"Weighted fair value per common share: $WeightedValue"

$TotalRevenue = [decimal]0
foreach ($Segment in $Segments) {
    $TotalRevenue += $Segment.Revenue
}
$Segments | ForEach-Object {
    $Growth = $null
    if ($_.Prior -gt 0) {
        $Growth = [decimal]100 * ($_.Revenue / $_.Prior - [decimal]1)
    }
    [pscustomobject]@{
        Segment = $_.Name
        RevenueSharePercent = [decimal]100 * $_.Revenue / $TotalRevenue
        RevenueGrowthPercent = $Growth
        OperatingMarginPercent = [decimal]100 * $_.OperatingIncome / $_.Revenue
    }
} | Format-Table -AutoSize
