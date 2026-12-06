Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$scheduleTolerance = [decimal]0.000000001
$shareCount = [decimal]0.533847720
$excessAssets = [decimal]0.4114936413
$names = [ordered]@{
    A = 'Franchise Repair'
    B = 'Commerce Breakout'
    C = 'Core Displacement'
    D = 'Merchant Displacement'
    E = 'Platform Fracture'
    F = 'Financial Restructuring'
}
$expectedChanges = @{
    C = @{ Before = [decimal]25.04; After = [decimal]25.54 }
    E = @{ Before = [decimal]11.65; After = [decimal]11.99 }
}
$caseSource = Join-Path $PSScriptRoot '03-refute-corrected-values.csv'
$originalSource = Join-Path $PSScriptRoot '03-refute-rebuilt-values.csv'
$scheduleSource = Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv'
$format = [System.Globalization.CultureInfo]::InvariantCulture
$probabilityTotal = [decimal]0
$weightedTotal = [decimal]0
$beforeTotal = [decimal]0
$changed = 0
$before = Import-Csv $originalSource
$after = Import-Csv $caseSource
$schedule = Import-Csv $scheduleSource
$jsonRows = [System.Collections.Generic.List[string]]::new()
if ($after.Count -ne $names.Count -or $schedule.Count -ne 50) { throw 'Missing or duplicate rows.' }
if ([decimal]1 / [decimal]1.25 -ne [decimal]0.8) { throw 'Decimal arithmetic check failed.' }

foreach ($row in $schedule) {
    if ([math]::Abs([decimal]$row.Assets - [decimal]$row.Liabilities - [decimal]$row.Equity) -gt $scheduleTolerance) {
        throw "Operating balance sheet out of balance at $($row.ID) period $($row.Period)."
    }
    $ocf = [decimal]$row.NI + [decimal]$row.DA - [decimal]$row.Capex - [decimal]$row.WCInvestment - [decimal]$row.Other + [decimal]$row.Borrowing
    if ([math]::Abs($ocf - [decimal]$row.OCF) -gt $scheduleTolerance) {
        throw "Owner cash flow out of balance at $($row.ID) period $($row.Period)."
    }
}

$printRows = foreach ($id in $names.Keys) {
    $current = $after | Where-Object ID -eq $id
    $original = $before | Where-Object ID -eq $id
    $probability = [decimal]$current.Probability
    $probabilityStep = if ($probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($probability % $probabilityStep -ne 0 -or $probability -ne [decimal]$original.Probability) {
        throw "Invalid or unlogged probability for $id."
    }
    $oldValue = [decimal]::Round([decimal]$original.Fair, 2)
    $newValue = [decimal]::Round([decimal]$current.Fair, 2)
    if ($id -ne 'F') {
        $terminalInvestment = [decimal]0.0325 / [decimal]$current.R * [decimal]$current.NOPAT
        if ([math]::Abs($terminalInvestment - [decimal]$current.TerminalInvestment) -gt $scheduleTolerance) {
            throw "Terminal reinvestment mismatch for $id."
        }
        $pvForecast = [decimal]0
        foreach ($period in ($schedule | Where-Object ID -eq $id)) { $pvForecast += [decimal]$period.PV }
        $unfloored = ($pvForecast + [decimal]$current.PVTerminal + $excessAssets) / $shareCount
        if ([math]::Abs($unfloored - [decimal]$current.Raw) -gt $scheduleTolerance) { throw "Value mismatch for $id." }
    }
    if ([math]::Max([decimal]0, [decimal]$current.Raw) -ne [decimal]$current.Fair) {
        throw "Equity floor mismatch for $id."
    }
    if ($oldValue -ne $newValue) {
        if (!$expectedChanges.ContainsKey($id) -or $expectedChanges[$id].Before -ne $oldValue -or $expectedChanges[$id].After -ne $newValue) {
            throw "Unlogged valuation change for $id."
        }
        $changed++
    }
    $probabilityTotal += $probability
    $beforeTotal += $probability * $oldValue
    $weightedTotal += $probability * $newValue
    $jsonRows.Add(('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $names[$id], $probability.ToString('0.00', $format), $newValue.ToString('0.00', $format)))
    [pscustomobject]@{ ID = $id; Name = $names[$id]; Probability = $probability; FairValue = $newValue }
}
if ([math]::Abs($probabilityTotal - [decimal]1) -gt $scheduleTolerance -or $changed -ne $expectedChanges.Count) {
    throw 'Probability sum or change log mismatch.'
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $printRows.Count) { throw 'JSON array length mismatch.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $keys = ($parsed[$i].psobject.Properties.Name | Sort-Object) -join ','
    if ($keys -cne 'fair_value,name,probability' -or $parsed[$i].name -cne $printRows[$i].Name -or
        [decimal]$parsed[$i].probability -ne $printRows[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne $printRows[$i].FairValue) { throw 'JSON table mismatch.' }
}
$printRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-outcome-table.csv') -NoTypeInformation
$printRows | Format-Table
'Probability sum {0}; printed-row weighted value {1}; prior {2}; change {3}' -f $probabilityTotal, $weightedTotal, $beforeTotal, ($weightedTotal - $beforeTotal)
$json
