$ErrorActionPreference = 'Stop'
# All monetary cells in USD millions. Original exports are used only to identify changed rows.
$ids = 'a','b','c','d','e'
$old = @{}
$new = @{}
foreach ($id in $ids) {
    $old[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-case-$id.csv"))
    $new[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-case-$id.csv"))
}
$tolerance = [decimal]0.0000001
$lines = for ($p=0; $p -lt 20; $p++) {
    $values = foreach ($id in $ids) {
        if ($p -ge $new[$id].Count) { '-'; continue }
        $before = $old[$id][$p]
        $after = $new[$id][$p]
        $cash = [decimal]$after.NI + [decimal]$after.Dep - [decimal]$after.Capex - [decimal]$after.DeltaWC - [decimal]$after.Other + [decimal]$after.DeltaDebt
        $balance = [decimal]$after.Assets - [decimal]$after.Liabilities - [decimal]$after.Debt - [decimal]$after.Equity
        if ([math]::Abs($cash - [decimal]$after.OCF) -gt $tolerance -or [math]::Abs($balance) -gt $tolerance) { throw "Cash or balance identity failed at $id P$($p+1)." }
        if ([math]::Abs([decimal]$before.OwnerCF - $cash) -le $tolerance) { '-'; continue }
        '{0:F2}' -f $cash
    }
    if ($values -join '' -ne '-----') {
        '| P{0} | {1} |' -f ($p+1),($values -join ' | ')
    }
}
$lines
foreach ($id in $ids) {
    $rows = $new[$id]
    $p3 = $rows[2]
    $revenue5 = [decimal]$rows[4].Revenue
    $revenue10 = [decimal]$rows[9].Revenue
    $peak = $rows | Sort-Object { [decimal]$_.Debt } -Descending | Select-Object -First 1
    '{0} | P3 interest {1:F6} | P5/P10 nominal revenue {2:F6}/{3:F6} | peak financing debt P{4} {5:F3}' -f $id.ToUpperInvariant(),[decimal]$p3.Interest,$revenue5,$revenue10,$peak.Period,[decimal]$peak.Debt
}
