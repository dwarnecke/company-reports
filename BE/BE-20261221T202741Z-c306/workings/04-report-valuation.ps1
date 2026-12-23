$ErrorActionPreference = 'Stop'
$reportDate = [datetime]'2026-12-21'
$treasuryNominal = [decimal]0.0498
$equityRiskPremium = [decimal]0.0462
$equipmentAndInstallationBeta = [decimal]1.6
$serviceAndElectricityBeta = [decimal]0.8
$rateIncrement = [decimal]0.005

$research = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../01-research.md') -Raw -Encoding UTF8
$refute = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../03-refute.md') -Raw -Encoding UTF8
$finalTable = [regex]::Match($refute,'(?ms)^## Final outcome table\s*(.*?)(?=^\*\*Weighted)').Groups[1].Value
$outcomes = [ordered]@{}
$weightedValue = [decimal]0
$probabilitySum = [decimal]0
$dollars = '\$'

function Format-ShareValue([decimal]$amount) {
    if ($amount -lt 5) { return $dollars + ('{0:0.00}' -f $amount) }
    return $dollars + ('{0:0}' -f [Math]::Round($amount,0,[MidpointRounding]::AwayFromZero))
}

foreach ($line in ($finalTable -split '\r?\n')) {
    if ($line -notmatch '^\| ([A-H]) \| (.+?) \| ([\d.]+) \| \$([\d.]+) \|$') { continue }
    $key=$Matches[1]
    $value=[decimal]$Matches[4]
    $probability=[decimal]$Matches[3]
    $outcomes[$key]=[pscustomobject]@{Name=$Matches[2];Probability=$probability;Value=$value}
    $weightedValue+=$probability*$value
    $probabilitySum+=$probability
}
if ($outcomes.Count -ne 8 -or $probabilitySum -ne 1) { throw 'Invalid outcome table.' }
$json=[regex]::Match($refute,'(?ms)^```json\s*(\[.+?\])\s*^```').Groups[1].Value | ConvertFrom-Json
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $row=@($outcomes.Values)[$i]
    if ($row.Name -ne $json[$i].name -or $row.Probability -ne [decimal]$json[$i].probability -or $row.Value -ne [decimal]$json[$i].fair_value) {
        throw "Outcome table and JSON disagree at $i."
    }
}

function Read-StreamRevenue([string]$stream) {
    $pattern='(?m)^\| '+$stream+' \| [^|]+ \| ([\d,.]+) \| [\d,.]+ \|'
    $match=[regex]::Match($research,$pattern)
    if (!$match.Success) { throw "Missing $stream revenue." }
    return [decimal]::Parse($match.Groups[1].Value,[Globalization.CultureInfo]::InvariantCulture)
}

$equipmentAndInstallation=(Read-StreamRevenue 'Product')+(Read-StreamRevenue 'Installation')
$serviceAndElectricity=(Read-StreamRevenue 'Service')+(Read-StreamRevenue 'Electricity')
$estimatedEquityBeta=($equipmentAndInstallation*$equipmentAndInstallationBeta+$serviceAndElectricity*$serviceAndElectricityBeta)/($equipmentAndInstallation+$serviceAndElectricity)
$requiredReturn=$treasuryNominal+$estimatedEquityBeta*$equityRiskPremium
$marketRate=[Math]::Round($requiredReturn/$rateIncrement,0,[MidpointRounding]::AwayFromZero)*$rateIncrement

$outcomeRows = foreach ($row in $outcomes.Values) {
    '| {0} | {1:0.00} | {2} |' -f $row.Name,$row.Probability,(Format-ShareValue $row.Value)
}
$outcomeHeader=@('| Outcome | Probability | Value |','|---|---:|---:|')
$outcomeHeader+$outcomeRows | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-outcomes.md') -Encoding UTF8

$sensitivities = [regex]::Match($refute,'(?ms)^## Sensitivities\s*(.*?)(?=^## Change log)').Groups[1].Value
$sensitivityRows = foreach ($line in ($sensitivities -split '\r?\n')) {
    if ($line -notmatch '^\| ([A-H]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|$') { continue }
    $fields=@($outcomes[$Matches[1]].Name)
    $fields+=@(2..5 | ForEach-Object {Format-ShareValue ([decimal]$Matches[$_])})
    '| ' + ($fields -join ' | ') + ' |'
}
if ($sensitivityRows.Count -ne $outcomes.Count) { throw 'Missing sensitivities.' }
$sensitivityHeader=@(
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |',
    '|---|---:|---:|---:|---:|'
)
$sensitivityHeader+$sensitivityRows | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-sensitivities.md') -Encoding UTF8

'Valuation date {0:yyyy-MM-dd}. Probability sum {1:0.00}.' -f $reportDate,$probabilitySum
'Weighted fair value {0:0.0000}, display {1}.' -f $weightedValue,(Format-ShareValue $weightedValue)
'Market equity beta {0:0.0000}, required return {1:P4}, market rate {2:P1}.' -f $estimatedEquityBeta,$requiredReturn,$marketRate
$outcomeRows
$sensitivityRows
