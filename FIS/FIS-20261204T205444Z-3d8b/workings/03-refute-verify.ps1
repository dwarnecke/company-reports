$ErrorActionPreference = 'Stop'

function Read-VerifiedCsv([string]$name) {
    Import-Csv -LiteralPath (Join-Path $PSScriptRoot $name)
}
function To-Cents($value) { [decimal]::Round([decimal]$value,2) }
function Format-Value($value) { ([decimal]$value).ToString('0.00',[cultureinfo]::InvariantCulture) }
function Format-Billions($value) { Format-Value ([decimal]$value/[decimal]1000) }
function Get-PrintedWeight($series) {
    $total = [decimal]0
    foreach ($item in $series) { $total += [decimal]$item.Probability * (To-Cents $item.Recomputed) }
    $total
}

if ((To-Cents ([decimal]10.23+[decimal]0.01)) -ne [decimal]10.24) { throw 'Decimal check failed.' }
$stages = [ordered]@{}
foreach ($stage in 'Original','F1','F2','F3') { $stages[$stage] = @(Read-VerifiedCsv "03-refute-$stage-values.csv") }
$oldOutput = Read-VerifiedCsv '02-model-valuation.csv'
$final = $stages.F3
$old = $stages.Original
$ids = @('A','B','C','D','E')

for ($i=0; $i -lt $ids.Count; $i++) {
    if ($old[$i].ID -ne $ids[$i] -or $oldOutput[$i].ID -ne $ids[$i] -or $final[$i].ID -ne $ids[$i]) { throw 'Outcome ID mismatch.' }
    foreach ($fields in @(@('Recomputed','Value'),@('Minus','Minus100'),@('Plus','Plus100'),@('NoBorrow','NoBorrow'),@('Freeze','Freeze'))) {
        if ((To-Cents $old[$i].($fields[0])) -ne (To-Cents $oldOutput[$i].($fields[1]))) { throw "Original reproduction fails at $($ids[$i])." }
    }
}

'| Finding | ID | Probability before -> after | Value before -> after |'
'|---|---|---|---|'
$priorStage = $stages.Original
$changeIDs = [System.Collections.Generic.HashSet[string]]::new()
foreach ($stage in 'F1','F2','F3') {
    $after = $stages[$stage]
    for ($i=0; $i -lt $ids.Count; $i++) {
        $previous = $priorStage[$i]
        $current = $after[$i]
        if ((To-Cents $previous.Recomputed) -ne (To-Cents $current.Recomputed) -or [decimal]$previous.Probability -ne [decimal]$current.Probability) {
            [void]$changeIDs.Add($current.ID)
            "| $stage | $($current.ID) | $(Format-Value $previous.Probability) -> $(Format-Value $current.Probability) | $(Format-Value $previous.Recomputed) -> $(Format-Value $current.Recomputed) |"
        }
    }
    $delta = (Get-PrintedWeight $after) - (Get-PrintedWeight $priorStage)
    "Effect $stage = $delta"
    $priorStage = $after
}

foreach ($id in 'A','B','C','D') {
    $rows = @(Read-VerifiedCsv "03-refute-$id-check.csv")
    if ($rows.Count -ne 10) { throw "Schedule missing rows for $id." }
    $p5 = $rows[4]
    $p10 = $rows[9]
    $incrementalSales = [decimal]$p10.Revenue - [decimal]$p5.Revenue
    $incrementalOperating = ([decimal]$p10.EBIT - [decimal]$p5.EBIT) / $incrementalSales
    $incrementalCashCostBasis = ([decimal]$p10.EBIT + [decimal]$p10.DA - [decimal]$p5.EBIT - [decimal]$p5.DA) / $incrementalSales
    "$id P5–P10 incremental EBIT margin $(Format-Value (100*$incrementalOperating))%, before D&A $(Format-Value (100*$incrementalCashCostBasis))%; P10 versus A is checked using the same cash-expense convention."
    "### $id"
    '| P | Interest / tax / common NI | ΔWC / net borrowing | Owner cash / PV | Net assets / debt / common book equity |'
    '|---:|---|---|---|---|'
    foreach ($row in $rows) {
        $a = @($row.Interest,$row.Tax,$row.Net) | ForEach-Object { Format-Billions $_ }
        $b = @($row.DeltaWC,$row.Borrow) | ForEach-Object { Format-Billions $_ }
        $c = @($row.OwnerCash,$row.PV) | ForEach-Object { Format-Billions $_ }
        $d = @($row.Assets,$row.Debt,$row.CommonEquity) | ForEach-Object { Format-Billions $_ }
        "| $($row.Period) | $($a -join '/') | $($b -join '/') | $($c -join '/') | $($d -join '/') |"
    }
}

foreach ($row in (Read-VerifiedCsv '03-refute-terminal-check.csv')) {
    $expected = [decimal]$row.TerminalNOPAT * [decimal]0.035 / [decimal]$row.R
    if ([math]::Abs($expected-[decimal]$row.TerminalNetInvestment) -gt [decimal]0.000000001) { throw 'Terminal reinvestment check failed.' }
    $figures = @($row.TerminalNOPAT,$row.TerminalInterest,$row.TerminalNI,$row.TerminalNetInvestment,$row.TerminalBorrowing,$row.TerminalOwner,$row.PVExplicit,$row.PVTerminal) | ForEach-Object { Format-Billions $_ }
    "| $($row.ID) | $($figures -join ' | ') |"
}

$totalProb = [decimal]0
$jsonLines = foreach ($x in $final) {
    $prob = [decimal]$x.Probability
    $totalProb += $prob
    if ($prob -ge [decimal]0.10 -and $prob % [decimal]0.05 -ne 0) { throw 'Invalid probability increment.' }
    if ($prob % [decimal]0.01 -ne 0) { throw 'Invalid probability precision.' }
    if ((To-Cents $x.Recomputed) -ne (To-Cents $x.Prior) -and -not $changeIDs.Contains($x.ID)) { throw 'Changed outcome absent from change log.' }
    '  {"name": ' + (ConvertTo-Json -InputObject $x.Name -Compress) + ', "probability": ' + (Format-Value $prob) + ', "fair_value": ' + (Format-Value $x.Recomputed) + '}'
}
if ([math]::Abs($totalProb-1) -gt [decimal]0.000000001) { throw 'Final probabilities fail.' }
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = @((ConvertFrom-Json -InputObject $json))
if ($parsed.Count -ne $final.Count) { throw 'JSON count mismatch.' }
$weightedJson = [decimal]0
for ($i=0; $i -lt $final.Count; $i++) {
    $x = $parsed[$i]
    if (($x.psobject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON schema mismatch.' }
    if ($x.name -ne $final[$i].Name -or [decimal]$x.probability -ne [decimal]$final[$i].Probability -or [decimal]$x.fair_value -ne (To-Cents $final[$i].Recomputed)) { throw 'JSON value mismatch.' }
    $weightedJson += [decimal]$x.probability * [decimal]$x.fair_value
}
if ($weightedJson -ne (Get-PrintedWeight $final)) { throw 'Weighted result mismatch.' }
"Weighted from final printed values = $weightedJson, displayed $(Format-Value $weightedJson)"
$json | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-validated-outcomes.json')
$json
