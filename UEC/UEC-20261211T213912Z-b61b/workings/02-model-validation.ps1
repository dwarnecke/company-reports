$ErrorActionPreference = 'Stop'
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$forecast = @(& $model -Mode Objects)
$beforeResearch = @(& $model -Mode Objects -Initial)
$earlySizes = @{ A=@(102,198); B=@(21.25,18); C=@(187,423); D=@(119,453); E=@(102,513) }
# Eight regular production years, one shoulder and one trough as an illustration of mature normalization.
$volumeFactor = ([decimal]8 + [decimal]0.75 + [decimal]0.35) / 10
$receiptsFactor = ([decimal]8 + [decimal]0.75 * [decimal]0.85 + [decimal]0.35 * [decimal]0.73) / 10
if ([decimal]2 + [decimal]3 -ne [decimal]5) { throw 'Known addition check failed.' }
$pre = [decimal]0
foreach ($s in $beforeResearch) { $pre += $s.Prob * $s.Value }
'Like-for-like weighted value before evidence change: {0:N8}' -f $pre
'Mature cycle illustration: regular units {0:N6}× cycle-average units; regular price {1:N6}× cycle-average realized price.' -f (1/$volumeFactor), ($volumeFactor/$receiptsFactor)
foreach ($v in $forecast) {
    if ($v.Id -eq 'F') { continue }
    $first = $v.Rows[0]
    $last = $v.Rows[-1]
    $comparison = $earlySizes[$v.Id]
    'ID {0}: open op capital {1:N3}, P1 production {2:N6}, P1 cash expenses before DA {3:N3}; P5/10 size deltas {4:P2}/{5:P2}, P7 rev {6:N3}; P-last D&A {7:N2}, capex {8:N2}, change WC {9:N2}, margin {10:P2}, nominal revenue growth {11:P2}, reinvestment/NOPAT {12:P4}' -f $v.Id,$v.OpeningCapital,$first.Produced,($first.Revenue - $first.Ebit - $first.Da),($v.P5 / $comparison[0]-1),($v.P10 / $comparison[1]-1),$v.Rows[6].Revenue,$last.Da,$last.Capex,$last.DeltaWc,$last.Margin,$last.Growth,($v.Reinvestment/$v.Nopat)
    for ($i=0; $i -lt $v.Rows.Count; $i++) {
        $row = $v.Rows[$i]
        $expected = $row.Income + $row.Da - $row.Capex - $row.DeltaWc - $row.Other + $row.Borrow
        if ([Math]::Abs($expected - $row.Ocf) -gt [decimal]0.000001) { throw "Cash-flow verification failed for $($v.Id) period $($row.P)" }
        if ([Math]::Abs($row.Assets - $row.Liabilities - $row.Equity) -gt [decimal]0.000001) { throw "Balance verification failed for $($v.Id) period $($row.P)" }
    }
}
