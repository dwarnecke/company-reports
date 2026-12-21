# Render the PowerShell model's verified CSV schedules as Markdown.
$ErrorActionPreference = 'Stop'
$Annual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$Summary = Import-Csv (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$Terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$Culture = [System.Globalization.CultureInfo]::GetCultureInfo('en-US')

function Fmt($Value, $Format = 'N0') {
    ([double]$Value).ToString($Format, $Culture)
}

$Lines = [System.Collections.Generic.List[string]]::new()
foreach ($Case in $Summary | Where-Object { $_.ID -ne 'F' }) {
    $Group = $Annual | Where-Object { $_.ID -eq $Case.ID }
    $Lines.Add(('### {0} - {1} - ${2} per share' -f $Case.ID,$Case.Name,(Fmt $Case.Value 'N2')))
    $Lines.Add('')
    $Lines.Add('| P | Core | Payments | Capital Markets | Corporate | Revenue | Integration | EBIT / margin | Interest | Cash tax | Net income |')
    $Lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($Row in $Group) {
        $Core = '{0}/{1}/{2}' -f (Fmt $Row.CoreRevenue),(Fmt $Row.CoreCosts),(Fmt $Row.CoreCapex)
        $Pay = '{0}/{1}/{2}' -f (Fmt $Row.PaymentsRevenue),(Fmt $Row.PaymentsCosts),(Fmt $Row.PaymentsCapex)
        $Market = '{0}/{1}/{2}' -f (Fmt $Row.MarketsRevenue),(Fmt $Row.MarketsCosts),(Fmt $Row.MarketsCapex)
        $Other = '{0}/{1}/{2}' -f (Fmt $Row.OtherRevenue),(Fmt $Row.CorporateCosts),(Fmt $Row.CorporateCapex)
        $Op = '{0} / {1}' -f (Fmt $Row.EBIT),(Fmt $Row.Margin 'P1')
        $Lines.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} |' -f $Row.Year,$Core,$Pay,$Market,$Other,(Fmt $Row.Revenue),(Fmt $Row.Integration),$Op,(Fmt $Row.Interest),(Fmt $Row.CashTax),(Fmt $Row.NetIncome)))
    }
    $Lines.Add('')
    $Lines.Add('| P | Capex | D&A | WC change | Contract spend | Net investment | Net borrowing | Owner cash | Closing WC | Plant / acquired assets / contract assets | Capital | Debt | Operating equity |')
    $Lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($Row in $Group) {
        $Productive = '{0}/{1}/{2}' -f (Fmt $Row.NetCorePlant),(Fmt $Row.AcquiredIntangibles),(Fmt $Row.DeferredContractCosts)
        $Lines.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} |' -f $Row.Year,(Fmt $Row.Capex),(Fmt $Row.DA),(Fmt $Row.WorkingCapitalInvestment),(Fmt $Row.OtherReinvestment),(Fmt $Row.NetInvestment),(Fmt $Row.NetBorrowing),(Fmt $Row.OwnerCashFlow),(Fmt $Row.WorkingCapital),$Productive,(Fmt $Row.InvestedCapital),(Fmt $Row.Debt),(Fmt $Row.OperatingEquity)))
    }
    $Lines.Add('')
    $T = $Terminal | Where-Object ID -EQ $Case.ID
    $Lines.Add(('P11 revenue {0}, EBIT {1}, NOPAT {2}, interest {3}, tax {4}, net income {5}, net investment {6}, net borrowing {7}, owner cash flow {8}. Terminal value {9}. Present values of explicit flows and terminal value {10} and {11}.' -f (Fmt $T.StableRevenue),(Fmt $T.StableEBIT),(Fmt $T.NOPAT),(Fmt $T.TerminalInterest),(Fmt $T.TerminalTax),(Fmt $T.TerminalNetIncome),(Fmt $T.TerminalInvestment),(Fmt $T.TerminalBorrowing),(Fmt $T.TerminalCash),(Fmt $T.TV),(Fmt $T.PVExplicit),(Fmt $T.PVTV)))
    $Lines.Add('')
}
$Lines.Add('### Sensitivities')
$Lines.Add('')
$Lines.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |')
$Lines.Add('|---|---:|---:|---:|---:|')
foreach ($Case in $Summary) {
    $Peak = ''
    if ($Case.PeakYear) { $Peak = ' (P{0})' -f $Case.PeakYear }
    $Lines.Add(('| {0} | ${1} | ${2} | ${3} | ${4}{5} |' -f $Case.ID,(Fmt $Case.Minus100 'N2'),(Fmt $Case.Plus100 'N2'),(Fmt $Case.NoNewDebt 'N2'),(Fmt $Case.PeakMargin 'N2'),$Peak))
}
$Lines.Add('')
$Lines.Add('### Outcome table')
$Lines.Add('')
$Lines.Add('| ID | Name | Probability | Per-share value |')
$Lines.Add('|---|---|---:|---:|')
$Weighted = 0.0
foreach ($Case in $Summary) {
    $Weighted += [double]$Case.Probability * [double]$Case.Value
    $Lines.Add(('| {0} | {1} | {2} | ${3} |' -f $Case.ID,$Case.Name,(Fmt $Case.Probability 'N2'),(Fmt $Case.Value 'N2')))
}
$Lines.Add(('| | Probability-weighted | 1.00 | ${0} |' -f (Fmt $Weighted 'N2')))
$Report = $Lines -join [Environment]::NewLine
$Report | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
$Report
