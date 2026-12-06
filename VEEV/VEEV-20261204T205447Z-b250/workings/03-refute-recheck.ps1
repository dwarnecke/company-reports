$ErrorActionPreference = 'Stop'
# Check each printed transition against both full rebuilds, then check their JSON.
$names = [ordered]@{ A='Vault Standardization'; B='Commercial Unbundling'; C='Paid Workflow Automation'; D='Record Portability'; E='Capital Impairment' }
$probs = [decimal[]]@(0.55,0.20,0.15,0.09,0.01)
$prior = [decimal[]]@(212.89,167.81,327.96,107.74,0.00)
$final = [decimal[]]@(212.79,167.71,327.87,107.64,0.00)
$priorSens = @(
    @(245.96,188.93,212.89,213.08), @(191.38,150.71,167.81,160.46),
    @(393.25,281.16,327.96,337.21), @(115.43,101.52,107.74,106.48), @(0.00,0.00,0.00,0.00))
$finalSens = @(
    @(245.86,188.84,212.79,212.98), @(191.29,150.62,167.71,160.37),
    @(393.15,281.06,327.87,337.12), @(115.33,101.43,107.64,106.38), @(0.00,0.00,0.00,0.00))
$oldAudit = @(& (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -ForeignReserve 86)
$newAudit = @(& (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -WriteTables)
$oldAudit | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-original.txt')
$newAudit | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected.txt')
$parsed = ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json'))
$ids = @($names.Keys)
if ($parsed.Count -ne $ids.Count) { throw 'Wrong number of final entries' }
$sumP = [decimal]0
$firstWeighted = [decimal]0
$lastWeighted = [decimal]0
$workings = @('| Outcome | Modeled value | Recomputed before correction | Recomputed after correction |','|---|---:|---:|---:|')
$sensitivities = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |','|---|---:|---:|---:|---:|')
$outcomeTable = @('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$changeLog = @('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---|---|')
for ($i=0; $i -lt $ids.Count; $i++) {
    $id = $ids[$i]
    $p = $probs[$i]
    $pattern = '^' + $id + ' Raw (?<raw>-?[\d.]+) value (?<value>[\d.]+) sens (?<sens>[\d./]+)$'
    $passes = @((@($oldAudit -match $pattern)[0]),(@($newAudit -match $pattern)[0]))
    for($j=0; $j -lt 2; $j++) {
        $match = [regex]::Match($passes[$j],$pattern)
        if (!$match.Success) { throw "Missing $id in audit output" }
        $expected = $prior[$i]
        $expectedSens = $priorSens[$i]
        if ($j -eq 1) {
            $expected = $final[$i]
            $expectedSens = $finalSens[$i]
        }
        if ([decimal]$match.Groups['value'].Value -ne $expected) { throw "Inconsistent headline for $id" }
        $got = $match.Groups['sens'].Value -split '/'
        foreach($k in 0..3) {
            if ([decimal]$got[$k] -ne [decimal]$expectedSens[$k]) { throw "Inconsistent sensitivity for $id" }
        }
    }
    $item = $parsed[$i]
    if (($item.psobject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $item.name -ne $names[$id] -or [decimal]$item.probability -ne $p -or [decimal]$item.fair_value -ne $final[$i]) {
        throw "Inconsistent final JSON entry $id"
    }
    if ($p -ne [math]::Round($p,2) -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0)) { throw 'Invalid probability step' }
    $sumP += $p
    $firstWeighted += $p*$prior[$i]
    $lastWeighted += $p*$final[$i]
    $workings += '| {0} | {1:F2} | {1:F2} | {2:F2} |' -f $id,$prior[$i],$final[$i]
    $outcomeTable += '| {0} | {1} | {2:F2} | {3:F2} |' -f $id,$names[$id],$p,$final[$i]
    if ($prior[$i] -ne $final[$i]) {
        $changeLog += '| F1 | {0} | {1:F2} -> {1:F2} | {2:F2} -> {3:F2} |' -f $id,$p,$prior[$i],$final[$i]
        $s = $finalSens[$i]
        $sensitivities += '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $id,$s[0],$s[1],$s[2],$s[3]
    }
}
if ([math]::Abs($sumP-1) -gt [decimal]0.000000001 -or [math]::Round($lastWeighted,2) -ne [decimal]209.44) { throw 'Final total check failed' }
$printedEffect = [math]::Round($lastWeighted,2)-[math]::Round($firstWeighted,2)
$summary = 'Exact table sums from printed values {0:F4} -> {1:F4}. Final to cents {2:F2}. Effect to cents {3:+0.00;-0.00;0.00}. Probability {4:F9}.' -f
    $firstWeighted,$lastWeighted,$lastWeighted,$printedEffect,$sumP
$tables = @('# Refute recheck','') + $workings + @('') + $sensitivities + @('') + $outcomeTable + @('',$summary,'') + $changeLog
$tables | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-tables.md')
$tables

