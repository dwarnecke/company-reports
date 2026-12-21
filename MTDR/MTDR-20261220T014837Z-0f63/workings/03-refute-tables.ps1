$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
# MarketScreener December 18 snapshot, projected income statement annual and quarterly, USDm.
$consensusSales = @(4349,4821,4776)
$consensusProfit = @(832.4,1191,957.5)
$q4Sales = @(1283,1231,(4776-1243-1183-1215))
$q4Profit = @(296.7,278.8,(957.5-261-230.5-242.5))
$quarterFraction = 12 / 92
$valuations = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation.csv')
$original = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.csv')
$all = [System.Collections.Generic.List[string]]::new()
function TableLine([string]$line) { $all.Add($line) }
TableLine '| ID | P | Revenue | EBIT | Cash NI | Common investment | Net borrowing | Owner cash | Present value |'
TableLine '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($v in $valuations | Where-Object ID -ne D) {
    $data = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$($v.ID)-corrected.csv"))
    if ($data.Count -ne 10) { throw 'Expected ten years.' }
    foreach ($p in $data) {
        TableLine ('| {0} | {1} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} |' -f $v.ID,$p.Period,[double]$p.Revenue,[double]$p.EBIT,[double]$p.CashNI,[double]$p.CommonInvestment,[double]$p.CommonBorrowing,[double]$p.OwnerCash,[double]$p.PV)
    }
}
TableLine ''
TableLine '| ID | P11 NOPAT | P11 common NI | Investment | Borrowing | Owner cash | PV P1–10 | PV terminal | $/share |'
TableLine '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($v in $valuations | Where-Object ID -ne D) {
    TableLine ('| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N2} |' -f $v.ID,[double]$v.Nopat,[double]$v.TerminalNI,[double]$v.TerminalNIvest,[double]$v.TerminalBorrow,[double]$v.TerminalCash,[double]$v.ExplicitPV,[double]$v.TerminalPV,[double]$v.Value)
}
TableLine ''
TableLine '| ID | P5 target / rebuild, $m (gap) | P10 target / rebuild, $m (gap) | P1 kBOE/d | P10 margin |'
TableLine '|---|---:|---:|---:|---:|'
foreach ($v in $valuations | Where-Object ID -ne D) {
    $prev = $original | Where-Object ID -eq $v.ID
    TableLine ('| {0} | {1:N0} / {2:N0} ({3:P1}) | {4:N0} / {5:N0} ({6:P1}) | {7:N1} | {8:P1} |' -f $v.ID,[double]$prev.Research5,[double]$v.P5,([double]$v.P5/[double]$prev.Research5-1),[double]$prev.Research10,[double]$v.P10,([double]$v.P10/[double]$prev.Research10-1),[double]$v.P1BOE,[double]$prev.Margin10)
}
TableLine ''
TableLine '| Outcome | Modeled value | Independent baseline rebuild |'
TableLine '|---|---:|---:|'
foreach ($v in $valuations) {
    $prev = $original | Where-Object ID -eq $v.ID
    if ([Math]::Abs([double]$prev.Fair - [double]$v.Rebuilt) -gt 1e-8) { throw "Baseline diff in $($v.ID)" }
    TableLine ('| {0} | {1:N2} | {2:N2} |' -f $v.ID,[double]$prev.Fair,[double]$v.Rebuilt)
}
TableLine ''
TableLine '| Period | Series | Revenue | Net income | EPS |'
TableLine '|---|---|---:|---:|---:|'
foreach ($period in 1..2) {
    $revenueKey = "P${period}Rev"
    $incomeKey = "P${period}Book"
    $providerRevenue = $consensusSales[$period] + $quarterFraction*($q4Sales[$period-1]-$q4Sales[$period])
    $providerIncome = $consensusProfit[$period] + $quarterFraction*($q4Profit[$period-1]-$q4Profit[$period])
    $b = $valuations[0]
    $weightedRevenue = 0.0
    $weightedIncome = 0.0
    foreach ($v in $valuations) {
        $continuingMetrics = if ($period -eq 1 -and $v.ID -eq 'D') { $b } else { $v }
        $weightedRevenue += [double]$v.P * [double]$continuingMetrics.$revenueKey
        $weightedIncome += [double]$v.P * [double]$continuingMetrics.$incomeKey
    }
    TableLine ('| {0} | Re-based consensus | {1:N1} | {2:N1} | {3:N2} |' -f $period,$providerRevenue,$providerIncome,($providerIncome/$shares))
    TableLine ('| {0} | Weighted model | {1:N1} | {2:N1} | {3:N2} |' -f $period,$weightedRevenue,$weightedIncome,($weightedIncome/$shares))
    TableLine ('| {0} | B, Marginal Shale | {1:N1} | {2:N1} | {3:N2} |' -f $period,[double]$b.$revenueKey,[double]$b.$incomeKey,([double]$b.$incomeKey/$shares))
}
TableLine ''
TableLine '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
TableLine '|---|---:|---:|---:|---:|'
foreach ($v in $valuations) { TableLine ('| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} |' -f $v.ID,[double]$v.Minus,[double]$v.Plus,[double]$v.NoBorrow,[double]$v.Peak) }
TableLine ''
TableLine '| Finding | ID | Probability before → after | Value before → after |'
TableLine '|---|---|---:|---:|'
$before = 'Rebuilt'
foreach ($stage in @('F1','F2','F3','F4')) {
    $effect = 0.0
    $entries = foreach ($v in $valuations | Where-Object ID -ne D) {
        $effect += [double]$v.P * ([double]$v.$stage-[double]$v.$before)
        TableLine ('| {0} | {1} | {2:0.00} → {2:0.00} | {3:N3} → {4:N3} |' -f $stage,$v.ID,[double]$v.P,[double]$v.$before,[double]$v.$stage)
    }
    Write-Output ('{0} weighted effect {1:N6}' -f $stage,$effect)
    $before = $stage
}
TableLine ''
TableLine '| ID | Name | Probability | Per-share value |'
TableLine '|---|---|---:|---:|'
$weighted = [decimal]0
$prob = [decimal]0
$json = ConvertFrom-Json -InputObject (Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json'))
foreach ($v in $valuations) {
    $j = @($json | Where-Object name -eq $v.Name)
    if ($j.Count -ne 1 -or [decimal]$j[0].probability -ne [decimal]$v.P -or [decimal]$j[0].fair_value -ne [decimal]$v.Value) { throw 'JSON valuations disagree.' }
    TableLine ('| {0} | {1} | {2:0.00} | ${3:0.00} |' -f $v.ID,$v.Name,[decimal]$v.P,[decimal]$v.Value)
    $weighted += [decimal]$v.P*[decimal]$v.Value
    $prob += [decimal]$v.P
}
if ($prob -ne 1) { throw 'Probabilities must sum to 1.' }
TableLine ''
TableLine ('Weighted fair value **${0:0.00} per share**. Probability check {1:0.00}. Weighted printed products {2:0.0000}.' -f [Math]::Round($weighted,2),$prob,$weighted)
$all | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
$all


