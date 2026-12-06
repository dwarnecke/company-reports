# Runs on the files produced by 04-refute-rebuild.ps1 -Export.
# Damodaran January 2026, after tax and adjusted for leases and R&D.
$benchmarks = @{A=[decimal]'.2772'; B=[decimal]'.2772'; C=[decimal]'.2723'; D=[decimal]'.2635'; E=[decimal]'.2772'}
$constants = Import-Csv ./04-refute-constants.csv
[decimal]$r = $constants.Rate
[decimal]$shares = $constants.Shares

function F($n,[int]$d=2) { ([decimal]$n).ToString("F$d") }
$rows = Import-Csv ./04-refute-schedules.csv
$cases = Import-Csv ./04-refute-values.csv
foreach ($group in ($rows | Group-Object ID)) {
    $p1 = $group.Group[0]; $p6 = $group.Group[5]; $p10 = $group.Group[9]
    $v = $cases | Where-Object ID -eq $group.Name
    $decrease = ($group.Group | Where-Object { [decimal]$_.Borrow -lt 0 } | ForEach-Object { $_.Year }) -join ','
    $x = @($group.Name,(F $p1.Revenue),(F $p1.EBIT),(F $p1.Capex),(F $p1.WCI),(F $p1.OwnerCF),(F $p1.Borrow),
        (F $p6.Revenue),(F $p6.NetI),(F (([decimal]$p6.EBIT-[decimal]$p1.EBIT)/([decimal]$p6.Revenue-[decimal]$p1.Revenue)*100)),
        (F $p10.Revenue),(F $p10.EBIT),(F (([decimal]$p10.EBIT-[decimal]$p6.EBIT)/([decimal]$p10.Revenue-[decimal]$p6.Revenue)*100)),(F ([decimal]$p10.Margin*100)),(F ([decimal]$p10.Growth*100)),
        (F $p10.YT),(F ([decimal]$p10.Hosted+[decimal]$p10.TPU)),(F $p10.Debt),(F $p10.NetI),(F ([decimal]$p6.CapexRatio*100)),(F ([decimal]$p10.CapexRatio*100)),(F ([decimal]$p6.DARatio*100)),(F ([decimal]$p10.DARatio*100)),(F ([decimal]$p6.WCRatio*100)),(F ([decimal]$p10.WCRatio*100)),
        (F $v.NOPAT11),(F $v.NetI11),(F $v.NI11),(F $v.DebtDraw11),(F $v.Flow11),(F $v.TV),(F $v.Unfloored),$decrease)
    $x -join ' | '
}
Import-Csv ./04-refute-sensitivities.csv | ForEach-Object { $row=$_; @($row.ID,(F $row.Minus100),(F $row.Plus100),(F $row.NoNewBorrowing),(F $row.NoNetDebtChange),(F $row.Freeze),(F $row.LiteralFreeze),(F $row.LiteralTerminalNetI)) -join ' | ' }

$old = Import-Csv ./03-model-schedules.csv
$old | Where-Object { $_.ID -eq 'D' -and ($_.Year -in 1,6,10) } | ForEach-Object {
    $_.Year + ' | ' + (($_ | Select-Object Search,YT,Network,Subs,Hosted,TPU,Bets,TAC,COGS,Sales,RD,GA,DA,EBIT,Interest).PSObject.Properties | ForEach-Object { $_.Name + '=' + (F $_.Value) }) -join ' | '
}


foreach ($case in $cases) {
    $hurdle = (1 / $r - 1 / [decimal]$case.R) / (1 / $r - 1 / $benchmarks[$case.ID])
    $case.ID + ': required protected share of incremental after-tax operating earnings ' + (F ($hurdle * 100)) +
        '%, terminal share of equity ' + (F ([decimal]$case.TerminalPV / ([decimal]$case.Unfloored * $shares) * 100)) + '%'
}


