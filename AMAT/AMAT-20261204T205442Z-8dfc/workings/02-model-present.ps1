[CmdletBinding()]
param([ValidateSet('Initial','Final')][string]$Edition = 'Final')
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$Path = $PSScriptRoot
$Rows = Import-Csv -LiteralPath (Join-Path $Path "02-model-$Edition-schedules.csv")
$Terminal = Import-Csv -LiteralPath (Join-Path $Path "02-model-$Edition-terminal.csv")
$Tests = Import-Csv -LiteralPath (Join-Path $Path "02-model-$Edition-ranges.csv")
$Sensitivities = Import-Csv -LiteralPath (Join-Path $Path "02-model-$Edition-sensitivities.csv")

function Num([decimal]$Number) { return ('{0:0.00}' -f $Number) }
function Pct([decimal]$Number) { return ('{0:0.0%}' -f $Number) }

$Document = [System.Collections.Generic.List[string]]::new()
$Document.Add('# AMAT forecast schedules')
$Document.Add('')
$Document.Add('USD billions except percentages and per-share values. Each period ends December 4.')
$Document.Add('')
foreach ($Case in $Terminal) {
    $Document.Add("### $($Case.Id) - $($Case.Name)")
    $Document.Add('')
    $Document.Add('| P | Systems / AGS / Other | Sales | EBIT % | Interest / tax | Net income | D&A / capex | WC / other investment | Net borrow | Owner CF | Operating capital / debt / equity |')
    $Document.Add('|---:|---|---:|---:|---|---:|---|---|---:|---:|---|')
    foreach ($Row in $Rows | Where-Object Id -eq $Case.Id) {
        $Document.Add(('| {0} | {1}/{2}/{3} | {4} | {5} | {6}/{7} | {8} | {9}/{10} | {11}/{12} | {13} | {14} | {15}/{16}/{17} |' -f
            $Row.Year,(Num $Row.Systems),(Num $Row.Service),(Num $Row.Other),(Num $Row.Revenue),(Pct $Row.Margin),
            (Num $Row.Interest),(Num $Row.Tax),(Num $Row.NetIncome),(Num $Row.DandA),(Num $Row.Capex),
            (Num $Row.WCI),(Num $Row.OtherInvestment),(Num $Row.NetBorrow),(Num $Row.Owner),
            (Num $Row.InvestedCapital),(Num $Row.Debt),(Num $Row.Equity)))
    }
    $Document.Add('')
}
$Document.Add('| ID | P11 sales | EBIT | Interest | NOPAT | NI | Net investment | Borrow | Owner CF | Terminal value | PV flows | PV terminal | Raw $/share |')
$Document.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($Case in $Terminal) {
    $Document.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} |' -f
        $Case.Id,(Num $Case.TerminalRevenue),(Num $Case.TerminalEBIT),(Num $Case.TerminalInterest),
        (Num $Case.TerminalNOPAT),(Num $Case.TerminalNetIncome),(Num $Case.TerminalInvestment),
        (Num $Case.TerminalBorrow),(Num $Case.TerminalOwner),(Num $Case.TerminalValue),
        (Num $Case.PVFlows),(Num $Case.PVTerminal),(Num $Case.Unfloored)))
}
$Document.Add('')
$Document.Add('| Assumption | Base | Low input | High input | Value at low | Value at high |')
$Document.Add('|---|---:|---:|---:|---:|---:|')
foreach ($Test in $Tests) {
    $Document.Add(('| {0} | {1} | {2} | {3} | {4} | {5} |' -f
        $Test.Assumption,$Test.Base,$Test.Low,$Test.High,(Num $Test.LowWeighted),(Num $Test.HighWeighted)))
}
$Document.Add('')
$Document.Add('| ID | Rate -100 bp | Rate +100 bp | No borrowing | Pre-fade |')
$Document.Add('|---|---:|---:|---:|---:|')
foreach ($Case in $Sensitivities) {
    $Document.Add(('| {0} | {1} | {2} | {3} | {4} |' -f $Case.Id,
        (Num $Case.Minus100),(Num $Case.Plus100),(Num $Case.NoBorrow),(Num $Case.Frozen)))
}
$Destination = Join-Path $Path "02-model-$Edition-tables.md"
[IO.File]::WriteAllLines($Destination,$Document,(New-Object Text.UTF8Encoding($false)))
$Document

