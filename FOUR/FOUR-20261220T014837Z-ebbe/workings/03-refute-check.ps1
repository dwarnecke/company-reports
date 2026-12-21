$ErrorActionPreference = 'Stop'
$tablesPath=Join-Path $PSScriptRoot '03-refute-tables.md'
$valuePath=Join-Path $PSScriptRoot '03-refute-recomputed.csv'
$terminalPath=Join-Path $PSScriptRoot '03-refute-terminal.csv'
$expectedRate=[decimal]0.096
$expectedGrowth=[decimal]0.035
$terminalSpread=$expectedRate - $expectedGrowth
$riskEquityBridge=[decimal]-252.38
$dilutedShares=[decimal]89.122044
$priorHeadline=[decimal]99.31
$moneyRounding=[MidpointRounding]::AwayFromZero

$tables=Get-Content -Raw -Encoding UTF8 -LiteralPath $tablesPath
$recomputed=@(Import-Csv -LiteralPath $valuePath)
$terminal=@(Import-Csv -LiteralPath $terminalPath)
$jsonMatch=[regex]::Match($tables,'(?s)\x60\x60\x60json\s*(.*?)\s*\x60\x60\x60\s*$')
if (-not $jsonMatch.Success) { throw 'Final JSON block missing.' }
$decoded=ConvertFrom-Json -InputObject $jsonMatch.Groups[1].Value
$array=@($decoded)
$listed=@([regex]::Matches($tables,'(?m)^\| ([A-F]) \| ([A-Za-z ]+) \| (0\.\d\d) \| (\d+\.\d\d) \|\r?$'))
$logs=@([regex]::Matches($tables,'(?m)^\| F1 \| ([A-E]) \| (0\.\d\d) -> (0\.\d\d) \| (\d+\.\d\d) -> (\d+\.\d\d) \|\r?$'))
if ($listed.Count -ne $recomputed.Count -or $array.Count -ne $recomputed.Count -or $logs.Count -ne $terminal.Count) {
    throw "Length mismatch: outcomes=$($recomputed.Count), table=$($listed.Count), JSON=$($array.Count), changes=$($logs.Count), terminals=$($terminal.Count)."
}
$weight=[decimal]0
$priorWeight=[decimal]0
$probabilities=[decimal]0
for ($i=0;$i -lt $recomputed.Count;$i++) {
    $row=$recomputed[$i]
    $line=$listed[$i].Groups
    $item=$array[$i]
    $fair=[decimal]$row.Edited
    $chance=[decimal]$row.Probability
    if ($line[1].Value -cne $row.ID -or $line[2].Value -cne $row.Name -or
        [decimal]$line[3].Value -ne $chance -or [decimal]$line[4].Value -ne $fair -or
        $item.name -cne $row.Name -or [decimal]$item.probability -ne $chance -or [decimal]$item.fair_value -ne $fair) {
        throw "Outcome $($row.ID) differs between schedule, table and JSON."
    }
    if ($item.PSObject.Properties.Count -ne 3) { 
        if (@($item.PSObject.Properties.Name).Count -ne 3) {throw 'JSON row contains an unexpected field.'}
    }
    if ($row.ID -ne 'F') {
        $entry=$logs[$i].Groups
        $legs=$terminal[$i]
        $computed=([decimal]$legs.PVExplicit+[decimal]$legs.PVTerminal+$riskEquityBridge)/$dilutedShares
        $growingComponent=([decimal]$legs.GrowingLeg) / $terminalSpread
        $levelComponent=([decimal]$legs.LevelLeg) / $expectedRate
        $terminalValue=$growingComponent + $levelComponent
        if ($entry[1].Value -ne $row.ID -or [decimal]$entry[2].Value -ne $chance -or
            [decimal]$entry[3].Value -ne $chance -or [decimal]$entry[4].Value -ne [decimal]$row.Prior -or
            [decimal]$entry[5].Value -ne $fair -or [Math]::Round($computed,2,$moneyRounding) -ne $fair -or
            [Math]::Abs($terminalValue-[decimal]$legs.TerminalValue) -gt .000001) {
            throw "Outcome $($row.ID) differs between schedule and change log."
        }
    }
    $probabilities+=$chance
    $weight+=$fair*$chance
    $priorWeight+=[decimal]$row.Prior*$chance
}
$headline=[Math]::Round($weight,2,$moneyRounding)
if ($probabilities -ne 1 -or [Math]::Round($priorWeight,2,$moneyRounding) -ne $priorHeadline -or
    $tables -notmatch ('Weighted fair value: \$'+[regex]::Escape($headline.ToString('F2')))) {
    throw 'Weighted fair value or probability check failed.'
}
[pscustomobject]@{
    ProbabilitySum=$probabilities; PriorWeightedUnrounded=$priorWeight
    RevisedWeightedUnrounded=$weight; RevisedWeightedHeadline=$headline
    WeightedEffect=[Math]::Round($weight-$priorWeight,2,$moneyRounding)
    Checked='Independent values, terminal legs, printed table, change log and exact JSON'
} | Format-List
