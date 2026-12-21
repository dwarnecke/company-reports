$ErrorActionPreference = 'Stop'
$annualRows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$caseRows = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$rangeRows = Import-Csv (Join-Path $PSScriptRoot '02-model-ranges.csv')
$file = Join-Path $PSScriptRoot '02-model-forecasts.md'
$terminalFile = Join-Path $PSScriptRoot '02-model-valuation-tables.md'

$schedule = [System.Collections.Generic.List[string]]::new()
$schedule.Add('# Outcome schedules, USD millions')
$schedule.Add('')
$schedule.Add('Assets net includes acquired and fixed assets and settlement assets net of settlement liabilities. Operating liabilities are deposits and other linked funding. Non-common book equity is $231m throughout. Rounding can move rows by $1m.')
foreach ($group in ($annualRows | Group-Object ID)) {
    $schedule.Add('')
    $schedule.Add(('## Outcome {0}' -f $group.Name))
    $schedule.Add('')
    $schedule.Add('| P | GMV | Revenue | Op margin | Common NI | D&A / capex | WC / other investment | Net borrowing | Owner cash | Assets net / linked liabilities | Debt / common book |')
    $schedule.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
    foreach ($p in $group.Group) {
        $schedule.Add(('| {0} | {1:N0} | {2:N0} | {3:P1} | {4:N0} | {5:N0} / {6:N0} | {7:N0} / {8:N0} | {9:N0} | {10:N0} | {11:N0} / {12:N0} | {13:N0} / {14:N0} |' -f $p.P,[decimal]$p.GMV,[decimal]$p.Revenue,[decimal]$p.Margin,[decimal]$p.CommonIncome,[decimal]$p.DA,[decimal]$p.Capex,[decimal]$p.WCInvestment,[decimal]$p.OtherInvestment,[decimal]$p.Borrow,[decimal]$p.OwnerCash,[decimal]$p.OperatingAssetsNet,[decimal]$p.OperatingLiabilities,[decimal]$p.Debt,[decimal]$p.CommonBook))
    }
}
$schedule.Add('')
$schedule.Add('## Cost checkpoints, USD millions')
$schedule.Add('')
$schedule.Add('| ID/P | Network | Services / ads | Loan / treasury interest | Sale gain | Processing / credit / operating funding | Tech / marketing / service / general ex-SBC | SBC / D&A | EBIT / financing interest / tax / NCI |')
$schedule.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($p in $annualRows) {
    if ($p.P -in @('1','6','10')) {
        $schedule.Add(('| {0}/{1} | {2:N0} | {3:N0} / {4:N0} | {5:N0} / {6:N0} | {7:N0} | {8:N0} / {9:N0} / {10:N0} | {11:N0} / {12:N0} / {13:N0} / {14:N0} | {15:N0} / {16:N0} | {17:N0} / {18:N0} / {19:N0} / {20:N0} |' -f $p.ID,$p.P,[decimal]$p.Network,[decimal]$p.Services,[decimal]$p.Ads,[decimal]$p.LoanInterest,[decimal]$p.TreasuryInterest,[decimal]$p.Gain,[decimal]$p.Processing,[decimal]$p.Credit,[decimal]$p.OperatingFunding,[decimal]$p.Tech,[decimal]$p.Marketing,[decimal]$p.Service,[decimal]$p.General,[decimal]$p.SBC,[decimal]$p.DA,[decimal]$p.OpIncome,[decimal]$p.Interest,[decimal]$p.Tax,[decimal]$p.NciClaim))
    }
}
$schedule | Set-Content $file -Encoding UTF8

$tables = [System.Collections.Generic.List[string]]::new()
$tables.Add('## Terminal valuation')
$tables.Add('')
$tables.Add('| ID | Revenue | EBIT | NOPAT | NI to common | Reinvestment | Borrowing | Owner cash | Terminal value | PV of terminal | PV of periods |')
$tables.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($c in $caseRows | Where-Object ID -ne 'F') {
    $tables.Add(('| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:N0} | {10:N0} |' -f $c.ID,[decimal]$c.TerminalRevenue,[decimal]$c.TerminalEbit,[decimal]$c.TerminalNop,[decimal]$c.TerminalCommon,[decimal]$c.TerminalInvestment,[decimal]$c.TerminalBorrowing,[decimal]$c.TerminalOwner,[decimal]$c.TerminalValue,[decimal]$c.PVTerminal,[decimal]$c.PVPeriods))
}

$tables.Add('')
$tables.Add('## Rate and policy sensitivities, USD per share')
$tables.Add('')
$tables.Add('| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Ratios held at period 6 |')
$tables.Add('|---|---:|---:|---:|---:|')
foreach ($c in $caseRows) {
    $tables.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $c.ID,[decimal]$c.LowerRate,[decimal]$c.HigherRate,[decimal]$c.NoBorrow,[decimal]$c.HoldRatios))
}
$tables.Add('')
$tables.Add('## Outcomes, USD per share')
$tables.Add('')
$tables.Add('| ID | Name | Probability | Unfloored | Value |')
$tables.Add('|---|---|---:|---:|---:|')
$total = [decimal]0
foreach ($c in $caseRows) {
    $total += [decimal]$c.Value * [decimal]$c.Probability
    $tables.Add(('| {0} | {1} | {2:P0} | {3:F2} | {4:F2} |' -f $c.ID,$c.Name,[decimal]$c.Probability,[decimal]$c.Unfloored,[decimal]$c.Value))
}
$tables.Add(('| | Probability-weighted | 100% | | **{0:F2}** |' -f $total))
$tables.Add('')
$tables.Add('## Single-input tests, weighted USD per share')
$tables.Add('')
$tables.Add('| Assumption | Base | Input low | Input high | Weighted at low | Weighted at high | Spread |')
$tables.Add('|---|---:|---:|---:|---:|---:|---:|')
foreach ($r in $rangeRows) {
    $tables.Add(('| {0} | {1} | {2} | {3} | {4:F2} | {5:F2} | {6:F2} |' -f $r.Assumption,$r.Base,$r.Low,$r.High,[decimal]$r.WeightedLow,[decimal]$r.WeightedHigh,[decimal]$r.Spread))
}
$tables | Set-Content $terminalFile -Encoding UTF8
$tables
'Forecast table saved with {0} annual rows.' -f $annualRows.Count
