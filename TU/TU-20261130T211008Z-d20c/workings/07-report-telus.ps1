$ErrorActionPreference = 'Stop'

$reviewPath = Join-Path $PSScriptRoot '..\06-review.md'
$sensitivityFiles = '05-compare.md', '04-refute.md', '03-model.md'
$exchangeRate = 1.4275d
$treasuryYield = 0.0493d
$equityRiskPremium = 0.0441d
$marketReturn = 0.10d
$regularClose = 10.56d
$segmentRevenueTotal = 20506d
$segments = @(
    @{ Name = 'TELUS Technology Solutions'; Latest = 15614d; Prior = 15809d; Income = 3243d }
    @{ Name = 'TELUS Health'; Latest = 2060d; Prior = 1790d; Income = -138d }
    @{ Name = 'TELUS Digital Experience'; Latest = 3882d; Prior = 3724d; Income = -663d }
)
$unallocatedIncome = -79d

function Format-PerShare([decimal] $amount) {
    $places = 0
    if ($amount -gt -5d -and $amount -lt 5d) { $places = 2 }
    [decimal]::Round($amount, $places, [MidpointRounding]::AwayFromZero).ToString("F$places")
}

if (0.25d * 8d + 0.75d * 4d -ne 5d) {
    throw 'Known-answer weighted value check failed.'
}
if ((Format-PerShare 5.50d) -ne '6' -or (Format-PerShare 4.25d) -ne '4.25') {
    throw 'Known-answer per-share display check failed.'
}

$review = Get-Content -LiteralPath $reviewPath -Encoding UTF8 -Raw
$reviewJson = [regex]::Match($review, '(?s)\x60{3}json\s*(\[[\s\S]*?\])\s*\x60{3}')
if (-not $reviewJson.Success) { throw 'Missing final reviewed outcomes.' }
$outcomes = $reviewJson.Groups[1].Value | ConvertFrom-Json
$weighted = 0d
$probabilityTotal = 0d
$lowest = [decimal]::MaxValue
$highest = [decimal]::MinValue

$sensitivityById = @{}
foreach ($file in $sensitivityFiles) {
    $priorDocument = Get-Content -LiteralPath (Join-Path $PSScriptRoot "..\$file") -Encoding UTF8 -Raw
    $section = [regex]::Match($priorDocument, '(?ms)^## Sensitivities\s*\r?\n(?<table>.*?)(?=^## |\z)')
    if (-not $section.Success) { throw "Missing sensitivities in $file." }
    $rows = [regex]::Matches($section.Groups['table'].Value, '(?m)^\|\s*(W\d)\s*\|\s*\$(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\|')
    foreach ($row in $rows) {
        $id = $row.Groups[1].Value
        if (-not $sensitivityById.ContainsKey($id)) {
            $sensitivityById[$id] = @(2..5 | ForEach-Object { [decimal] $row.Groups[$_].Value })
        }
    }
}

for ($index = 0; $index -lt $outcomes.Count; $index++) {
    $outcome = $outcomes[$index]
    $amount = [decimal] $outcome.fair_value
    $probability = [decimal] $outcome.probability
    $probabilityTotal += $probability
    $weighted += $probability * $amount
    if ($amount -lt $lowest) { $lowest = $amount }
    if ($amount -gt $highest) { $highest = $amount }

    $id = 'W' + ($index + 1)
    if (-not $sensitivityById.ContainsKey($id)) { throw "Missing sensitivity row for $id." }
    $sensitivities = $sensitivityById[$id] | ForEach-Object { Format-PerShare $_ }
    '{0}: probability {1:F2}; display {2}; sensitivities {3}' -f $outcome.name, $probability, (Format-PerShare $amount), ($sensitivities -join ' / ')
}
if ($probabilityTotal -ne 1d) { throw 'Probabilities do not sum to one.' }

'Weighted value: {0:F4}, display {1}' -f $weighted, (Format-PerShare $weighted)
'Regular close: {0:F2}, display {1}; in range {2}; above weighted value {3}' -f $regularClose, (Format-PerShare $regularClose), ($regularClose -ge $lowest -and $regularClose -le $highest), ($regularClose -gt $weighted)
'Modeled range for display: {0} to {1}' -f (Format-PerShare $lowest), (Format-PerShare $highest)
'Discount rate {0:F2}%; market return {1:F1}%' -f (100d * ($treasuryYield + $equityRiskPremium)), (100d * $marketReturn)

foreach ($segment in $segments) {
    $share = $segment.Latest / $segmentRevenueTotal * 100d
    $growth = ($segment.Latest / $segment.Prior - 1d) * 100d
    $margin = $segment.Income / $segment.Latest * 100d
    '{0}: revenue share {1:F1}%; growth {2:F1}%; operating income USD {3:F2} million; margin {4:F1}%' -f $segment.Name, $share, $growth, ($segment.Income / $exchangeRate), $margin
}
'Unallocated operating income USD {0:F2} million' -f ($unallocatedIncome / $exchangeRate)

