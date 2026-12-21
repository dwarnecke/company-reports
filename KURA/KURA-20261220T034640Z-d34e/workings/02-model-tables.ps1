$ErrorActionPreference = 'Stop'
$schedules = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedule.csv')
$valuations = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
$path = Join-Path $PSScriptRoot '02-model-annual-schedules.md'
$lines = [System.Collections.Generic.List[string]]::new()

function Format-Numbers($items) {
    ($items | ForEach-Object { '{0:0.0}' -f [double]$_ }) -join '/'
}

$lines.Add('## Annual forecasts and valuation schedules')
$lines.Add('')
$lines.Add('USD millions. Revenue is U.S. AML / solid tumors / territorial royalties / deferred collaboration recognized. Costs are product and royalty costs / Kura-borne cash R&D / cash field and overhead / SBC / Kyowa settlement. Financing cost includes interest, debt fees and lender royalties. Net borrowing includes PIK. Op BS is operating assets / operating liabilities / financial debt / book common equity. Cash is closing operating reserve / illustrative cash after any required owner support. Operating margin uses recurring revenue and excludes deferred releases. All balance sheets balance before rounding.')
$lines.Add('')
foreach ($outcome in ($valuations | Where-Object ID -ne 'F')) {
    $value = $terminal | Where-Object ID -eq $outcome.ID
    $lines.Add("### $($outcome.ID) - $($outcome.Name)")
    $lines.Add('')
    $lines.Add(('Per share ${0:0.00}. Explicit PV {1:0.0}, terminal PV {2:0.0}, excess assets {3:0.0}, unfloored equity {4:0.0}. Modeled owner support {5:0.0}.' -f [double]$outcome.Price,[double]$value.PVExplicit,[double]$value.PVTerminal,[double]$value.Excess,[double]$value.RawEquity,[double]$value.OwnerSupport))
    $lines.Add('')
    $lines.Add('| P | Revenue | Costs | EBIT / op. margin | Fin. / tax / NI | Capex / D&A / Change in WC / other | Net debt / owner CF | Op BS A/L/D/E | Cash reserve/memo |')
    $lines.Add('|---:|---|---|---|---|---|---|---|---|')
    foreach ($row in ($schedules | Where-Object ID -eq $outcome.ID)) {
        $revenue = Format-Numbers @($row.USAML,$row.Solid,$row.Royalty,$row.CollaborationRelease)
        $cost = Format-Numbers @($row.COGS,$row.RD,([double]$row.CashField+[double]$row.CashOverhead),$row.SBC,$row.KyowaCharge)
        $ebit = '{0:0.0}/{1:0.0}%' -f [double]$row.EBIT, (100*[double]$row.OperatingMargin)
        $finance = Format-Numbers @(([double]$row.Interest+[double]$row.LoanFees+[double]$row.LenderRoyalty),$row.Tax,$row.NetIncome)
        $investment = Format-Numbers @($row.Capex,$row.DA,$row.WCInvestment,$row.OtherInvestment)
        $flow = Format-Numbers @($row.NetBorrowing,$row.OwnerCash)
        $balance = Format-Numbers @($row.TotalOperatingAssets,$row.TotalOperatingLiabilities,$row.EndingDebt,$row.BookEquity)
        $cash = Format-Numbers @($row.OperatingCash,$row.MemoCash)
        $lines.Add("| $($row.Period) | $revenue | $cost | $ebit | $finance | $investment | $flow | $balance | $cash |")
    }
    $lines.Add('')
}
$lines.Add('### Terminal cash flow')
$lines.Add('')
$lines.Add('| ID | Terminal period | Revenue | NOPAT | Debt interest | NI | Net investment | Net borrowing | Owner cash | TV | PV of TV |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $terminal) {
    $lines.Add(('| {0} | {1} | {2:0.0} | {3:0.0} | {4:0.0} | {5:0.0} | {6:0.0} | {7:0.0} | {8:0.0} | {9:0.0} | {10:0.0} |' -f $row.ID,([int]$row.Periods+1),[double]$row.TerminalRevenue,[double]$row.NOPAT,[double]$row.TerminalInterest,[double]$row.TerminalNetIncome,[double]$row.TerminalInvestment,[double]$row.TerminalBorrowing,[double]$row.TerminalOwnerCash,[double]$row.TerminalValue,[double]$row.PVTerminal))
}
$lines.Add('')
$lines.Add('### Sensitivities and outcome values, per share')
$lines.Add('')
$lines.Add('| ID | Probability | Base | Base - 100 bp | Base + 100 bp | No new borrowing | Peak ratios | Peak starts |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $valuations) {
    $lines.Add(('| {0} | {1:0.00} | {2:0.00} | {3:0.00} | {4:0.00} | {5:0.00} | {6:0.00} | {7} |' -f $row.ID,[double]$row.Probability,[double]$row.Price,[double]$row.Lower,[double]$row.Upper,[double]$row.NoNewDebt,[double]$row.Peak,$row.PeakPeriod))
}
[System.IO.File]::WriteAllLines($path, $lines, [System.Text.UTF8Encoding]::new($false))
$lines
