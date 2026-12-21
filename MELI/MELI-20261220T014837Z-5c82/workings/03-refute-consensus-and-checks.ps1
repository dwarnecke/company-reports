$ErrorActionPreference = 'Stop'

# MarketScreener Dec 19 snapshot, projected annual and quarterly income statement.
# USD billions. Nexqual Dec 18 timestamp independently cross-checks FY27 revenue and EPS.
$sharesMillions = 50.696914
$fy27 = @{ Revenue=53.729D; NI=2.617D; Q4Revenue=15.667D; Q4NI=.881D }
$fy28 = @{ Revenue=66.405D; NI=3.629D }
$q426 = @{ Revenue=11.964D; NI=.5046D }
$quarterRemainder = 12D / 92D
# FY25 10-K and Q3 2026 10-Q, Item 7/Item 2 adjusted cash-flow reconciliations.
$cashFlow = @{
    FY25=@{CFO=12.116D; Capex=1.327D; Adjusted=1.481D}
    YTD26=@{CFO=8.687D; Capex=1.215D; Adjusted=.443D}
    YTD25=@{CFO=6.907D; Capex=.900D; Adjusted=.718D}
}
$previousModel = @{
    A=@{P=.40D;V=2600.33D}; B=@{P=.20D;V=3954.81D}; C=@{P=.20D;V=572.76D}
    D=@{P=.10D;V=1367.09D}; E=@{P=.04D;V=1694.27D}; F=@{P=.01D;V=0D}; G=@{P=.05D;V=1647.58D}
}

function Cents($n) { [math]::Round([decimal]$n,2,[MidpointRounding]::AwayFromZero) }
$outcomes = Import-Csv "$PSScriptRoot\03-refute-values.csv"
$annual = Import-Csv "$PSScriptRoot\03-refute-schedules.csv"
$terminal = Import-Csv "$PSScriptRoot\03-refute-terminal.csv"
$json = Get-Content -Raw "$PSScriptRoot\03-refute-outcomes.json" | ConvertFrom-Json
$pByID = @{}
$before=0D; $formula=0D; $final=0D; $pAll=0D; $nonDefaultP=0D
$changes = @(for($i=0;$i -lt $outcomes.Count;$i++) {
    $o=$outcomes[$i]
    $p=[decimal]$o.Probability
    $v=Cents $o.Corrected
    if($json[$i].name -ne $o.Name -or [decimal]$json[$i].probability -ne $p -or [decimal]$json[$i].fair_value -ne $v) { throw "JSON mismatch $($o.ID)" }
    if($previousModel.ContainsKey($o.ID)) {
        $source=$previousModel[$o.ID]
        if((Cents $o.Prior) -ne $source.V) { throw "Independent Model replay failed for $($o.ID)" }
        $before+=$source.P*$source.V
        $formula+=$source.P*$v
        if($source.V -ne $v) { [pscustomobject]@{ Finding='F1'; ID=$o.ID; BeforeP=$source.P; AfterP=$source.P; BeforeValue=$source.V; AfterValue=$v } }
    }
    $final+=$p*$v; $pAll+=$p
    $pByID[$o.ID]=$p
    if($o.ID -ne 'F') { $nonDefaultP+=$p }
    if($o.ID -eq 'A') { [pscustomobject]@{ Finding='F2'; ID=$o.ID; BeforeP=.40D; AfterP=$p; BeforeValue=$v; AfterValue=$v } }
    if($o.ID -eq 'H') { [pscustomobject]@{ Finding='F2'; ID=$o.ID; BeforeP=0D; AfterP=$p; BeforeValue=$null; AfterValue=$v } }
})
if($pAll -ne 1D) { throw "Probabilities are $pAll" }
if($outcomes.Count -ne $json.Count -or $annual.Count -ne 70 -or $terminal.Count -ne 7) { throw 'Incomplete schedules or probabilities.' }

$consensus = @(foreach($period in 1,2) {
    if($period -eq 1) {
        $refRevenue=$fy27.Revenue+$quarterRemainder*($q426.Revenue-$fy27.Q4Revenue)
        $refNI=$fy27.NI+$quarterRemainder*($q426.NI-$fy27.Q4NI)
    } else {
        $q428Revenue=$fy28.Revenue*$fy27.Q4Revenue/$fy27.Revenue
        $q428NI=$fy28.NI*$fy27.Q4NI/$fy27.NI
        $refRevenue=$fy28.Revenue+$quarterRemainder*($fy27.Q4Revenue-$q428Revenue)
        $refNI=$fy28.NI+$quarterRemainder*($fy27.Q4NI-$q428NI)
    }
    [pscustomobject]@{P=$period; Series='Rebased consensus'; Revenue=$refRevenue; NI=$refNI; EPS=$refNI*1000/$sharesMillions}

    $rows=$annual | Where-Object P -eq $period
    $wr=0D; $wn=0D
    foreach($line in $rows){ $wr+=[decimal]$line.Revenue*$pByID[$line.ID]; $wn+=[decimal]$line.NI*$pByID[$line.ID] }
    [pscustomobject]@{P=$period; Series='Weighted model, going concerns'; Revenue=$wr/$nonDefaultP; NI=$wn/$nonDefaultP; EPS=$wn*1000/($nonDefaultP*$sharesMillions)}
    $base=$rows | Where-Object ID -eq 'A'
    [pscustomobject]@{P=$period; Series='A. Scale Converts'; Revenue=[decimal]$base.Revenue; NI=[decimal]$base.NI; EPS=[decimal]$base.NI*1000/$sharesMillions}
})
$consensus | Export-Csv "$PSScriptRoot\03-refute-consensus.csv" -NoTypeInformation
$changes | Sort-Object Finding,ID | Export-Csv "$PSScriptRoot\03-refute-changelog.csv" -NoTypeInformation
$consensus | Format-Table | Out-String -Width 135
'Weighted before {0:N2}, after F1 {1:N2}, final {2:N2}, displayed F1 {3:N2}, displayed F2 {4:N2}, exact printed-row total {5:N5}' -f (Cents $before),(Cents $formula),(Cents $final),((Cents $formula)-(Cents $before)),((Cents $final)-(Cents $formula)),$final
$ttmCFO = $cashFlow.FY25.CFO+$cashFlow.YTD26.CFO-$cashFlow.YTD25.CFO
$ttmCapex = $cashFlow.FY25.Capex+$cashFlow.YTD26.Capex-$cashFlow.YTD25.Capex
$ttmAdjusted = $cashFlow.FY25.Adjusted+$cashFlow.YTD26.Adjusted-$cashFlow.YTD25.Adjusted
'TTM cash flow USD bn, CFO {0:N3}, capex {1:N3}, CFO less capex {2:N3}, issuer-adjusted {3:N3}' -f $ttmCFO,$ttmCapex,($ttmCFO-$ttmCapex),$ttmAdjusted

function Dollars($x) { '{0:0.00;-0.00;0.00}' -f [double]$x }
function Join-Numbers($fields) { ($fields | ForEach-Object { Dollars $_ }) -join '/' }
$tables=@(
    '# Reprinted schedules'
    ''
    '| ID | P10 debt | P11 revenue/EBIT/NOPAT | P11 NI/reinvestment/new debt/owner cash | Original terminal at P10 | Interest bridge at P10 | Corrected terminal at P10 | PV annual owner cash | PV terminal |'
    '|---|---:|---|---|---:|---:|---:|---:|---:|'
    foreach($t in $terminal) {
        '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |' -f $t.ID,(Dollars $t.CloseDebt),(Join-Numbers @($t.TerminalSales,$t.EBIT11,$t.NOPAT11)),(Join-Numbers @($t.NI11,$t.Invest11,$t.Borrow11,$t.FCFE11)),(Dollars $t.NaiveTV),(Dollars $t.TVAdjustment),(Dollars $t.CorrectedTV),(Dollars $t.Explicit),(Dollars $t.PVTerminal)
    }
    ''
    '| H period | Revenue (BR/MX/AR/other) | EBIT / margin | Interest/tax/NI | Capex/D&A/net invest | Borrow/owner cash | PP&E/WC/net credit/other | Debt/equity |'
    '|---:|---|---|---|---|---|---|---|'
    foreach($s in $annual | Where-Object ID -eq 'H') {
        '| {0} | {1} ({2}) | {3} / {4:0.0%} | {5} | {6} | {7} | {8} | {9} |' -f $s.P,(Dollars $s.Revenue),(Join-Numbers @($s.BR,$s.MX,$s.AR,$s.OtherRevenue)),(Dollars $s.EBIT),[double]$s.Margin,(Join-Numbers @($s.Interest,$s.Tax,$s.NI)),(Join-Numbers @($s.Capex,$s.DA,$s.NetInvest)),(Join-Numbers @($s.Borrow,$s.FCFE)),(Join-Numbers @($s.PPE,$s.WC,$s.NetCredit,$s.OtherAssets)),(Join-Numbers @($s.Debt,$s.Equity))
    }
)
$tables | Set-Content -Encoding UTF8 "$PSScriptRoot\03-refute-reprinted-schedules.md"
$tables
