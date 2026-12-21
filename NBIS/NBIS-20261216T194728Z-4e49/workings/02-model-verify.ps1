$ErrorActionPreference = 'Stop'
$g = [decimal]0.03
$shares = [decimal]0.326197152
$size = [ordered]@{ A = @(30,46); B = @(45,75); C = @(18,16); D = @(8,10); F = @(12,10) }
$valuation = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
$opening = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-opening.csv')
$tolerance = [decimal]0.00000001

foreach ($key in $size.Keys) {
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$key.csv"))
    [decimal]$pv = 0
    foreach ($row in $rows) {
        [decimal]$assets = [decimal]$row.Fixed + [decimal]$row.Working
        [decimal]$claims = [decimal]$row.Debt + [decimal]$row.Equity
        [decimal]$owner = [decimal]$row.NetIncome + [decimal]$row.DandA - [decimal]$row.Capex - [decimal]$row.DeltaWC - [decimal]$row.Other + [decimal]$row.Borrow
        if ([math]::Abs($assets - $claims) -gt $tolerance -or [math]::Abs($owner - [decimal]$row.OwnerCF) -gt $tolerance) {
            throw "Cash-flow or operating balance mismatch for $key period $($row.Period)"
        }
        $pv += [decimal]$row.PV
    }
    $caseValue = $valuation | Where-Object ID -eq $key
    [decimal]$rawCheck = ($pv + [decimal]$caseValue.PVTerminal + [decimal]$opening.Excess) / $shares
    if ([math]::Abs($rawCheck - [decimal]$caseValue.Raw) -gt $tolerance) { throw "PV did not reconcile for $key" }
    $gaps = @(
        ([decimal]$rows[4].Revenue / [decimal]$size[$key][0] - 1)
        ([decimal]$rows[9].Revenue / [decimal]$size[$key][1] - 1)
    )
    if ([math]::Abs($gaps[0]) -gt [decimal]0.25 -or [math]::Abs($gaps[1]) -gt [decimal]0.25) { throw "Size deviation for $key" }
    if ([math]::Abs([decimal]$rows[-1].Growth - $g) -gt [decimal]0.02) { throw "Last year growth for $key outside terminal band" }
    [decimal]$fiscal2027 = ([decimal]$rows[0].Revenue - [decimal]$opening.Q4Revenue * 15 / 92) * 365 / 350
    '{0} {1} periods balanced. P5 / P10 deviations {2:P1} / {3:P1}. FY2027 revenue ${4:N2}bn.' -f $key,$rows.Count,$gaps[0],$gaps[1],$fiscal2027
}
[decimal]$weighted = 0
foreach ($record in $valuation) {
    [decimal]$part = [decimal]$record.Probability * [decimal]$record.Value
    $weighted += $part
    '{0} weighted contribution ${1:N4}' -f $record.ID,$part
}
'Total weighted value ${0:N5}' -f $weighted
