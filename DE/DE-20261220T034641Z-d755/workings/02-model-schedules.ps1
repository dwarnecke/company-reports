[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$annualFile = '02-model-annual.csv'
$terminalFile = '02-model-terminal.csv'
$recoveryFile = '02-model-recovery.csv'
$collateralFile = '02-model-collateral.csv'
$outcomesFile = '02-model-outcomes.csv'
$sensitivitiesFile = '02-model-sensitivities.csv'
$historicalFile = '02-model-historical.csv'
$outputFile = '02-model-schedules.md'
$markdown = New-Object 'Collections.Generic.List[string]'
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot $annualFile)
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot $terminalFile)
$recovery = Import-Csv -LiteralPath (Join-Path $PSScriptRoot $recoveryFile)
$collateral = Import-Csv -LiteralPath (Join-Path $PSScriptRoot $collateralFile)
$outcomes = Import-Csv -LiteralPath (Join-Path $PSScriptRoot $outcomesFile)
$sensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot $sensitivitiesFile)
$historical = Import-Csv -LiteralPath (Join-Path $PSScriptRoot $historicalFile)

foreach ($outcome in $outcomes | Where-Object ID -ne F) {
    $id = $outcome.ID
    $rows = @($annual | Where-Object ID -eq $id)
    $t = $terminal | Where-Object ID -eq $id
    $markdown.Add(('### {0}. {1} | {2:C2} per share' -f $id,$outcome.Name,[double]$outcome.PerShare))
    $markdown.Add('')
    $markdown.Add('| P | PPA / SAT / CF / FS revenue | PPA / SAT / CF / FS operating profit | Group sales | EBIT | Interest / book tax / NI | Capex / D&A | WC / other investment | Net investment / net debt raised | Owner CF / PV | Op assets / op liabilities | Debt / op equity |')
    $markdown.Add('|--:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($y in $rows) {
        $fields = @(
            $y.Period,
            ('{0:F2} / {1:F2} / {2:F2} / {3:F2}' -f [double]$y.PPA,[double]$y.SAT,[double]$y.CF,[double]$y.FS),
            ('{0:F2} / {1:F2} / {2:F2} / {3:F2}' -f [double]$y.PpaProfit,[double]$y.SatProfit,[double]$y.CfProfit,[double]$y.FsOp),
            ('{0:F2}' -f [double]$y.Revenue),
            ('{0:F2}' -f [double]$y.EBIT),
            ('{0:F2} / {1:F2} / {2:F2}' -f [double]$y.FinancingInterest,[double]$y.BookTax,[double]$y.NetIncome),
            ('{0:F2} / {1:F2}' -f [double]$y.Capex,[double]$y.DA),
            ('{0:F2} / {1:F2}' -f [double]$y.WCInvestment,[double]$y.Other),
            ('{0:F2} / {1:F2}' -f [double]$y.NetInvestment,[double]$y.NetBorrowing),
            ('{0:F2} / {1:F2}' -f [double]$y.OwnerCF,[double]$y.PV),
            ('{0:F2} / {1:F2}' -f [double]$y.Assets,[double]$y.OpLiabilities),
            ('{0:F2} / {1:F2}' -f [double]$y.Debt,[double]$y.Equity)
        )
        $markdown.Add('| ' + ($fields -join ' | ') + ' |')
    }
    $markdown.Add('')
    $first = $rows[0]; $five = $rows[4]; $six = $rows[5]; $eight = $rows[7]; $last = $rows[9]
    $meanEq = ($rows[0..7] | ForEach-Object {[double]$_.EquipmentMargin} | Measure-Object -Average).Average
    $meanGroup = ($rows[0..7] | ForEach-Object {[double]$_.Margin} | Measure-Object -Average).Average
    $markdown.Add(('Checks (D). Revenue P5/P10 {0:F2}/{1:F2}, gaps to research {2:P1}/{3:P1}. P10 growth {4:P2}, group margin {5:P2}, equipment margin {6:P2}, P1-8 average group/equipment margin {7:P2}/{8:P2}. P6-8 sales decline equipment/PPA {9:P1}/{10:P1}, equipment margin decline {11:F1} points. P10 capex/D&A/R&D {12:F2}/{13:F2}/{14:F2}.' -f [double]$five.Revenue,[double]$last.Revenue,[double]$t.SizeGap5,[double]$t.SizeGap10,[double]$last.Growth,[double]$last.Margin,[double]$last.EquipmentMargin,$meanGroup,$meanEq,(1-[double]$eight.EquipmentSales/[double]$six.EquipmentSales),(1-[double]$eight.PPA/[double]$six.PPA),(100*([double]$six.EquipmentMargin-[double]$eight.EquipmentMargin)),[double]$last.Capex,[double]$last.DA,[double]$last.RnD))
    $markdown.Add('')
}
$markdown.Add('### Terminal and valuation bridge')
$markdown.Add('')
$markdown.Add('| ID | Revenue / EBIT | Interest / NOPAT / NI | Capex / D&A | WC / other | Net investment / net borrowing | Owner CF | PV P1-10 | PV terminal | Per share |')
$markdown.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($t in $terminal) {
    $markdown.Add(('| {0} | {1:F2} / {2:F2} | {3:F2} / {4:F2} / {5:F2} | {6:F2} / {7:F2} | {8:F2} / {9:F2} | {10:F2} / {11:F2} | {12:F2} | {13:F2} | {14:F2} | {15:C2} |' -f $t.ID,[double]$t.TerminalRevenue,[double]$t.TerminalEBIT,[double]$t.TerminalInterest,[double]$t.TerminalNOPAT,[double]$t.TerminalIncome,[double]$t.TerminalCapex,[double]$t.TerminalDA,[double]$t.TerminalWC,[double]$t.TerminalOther,[double]$t.TerminalInvestment,[double]$t.TerminalBorrowing,[double]$t.TerminalOwnerCF,[double]$t.PVProjection,[double]$t.PVTerminal,[double]$t.PerShare))
}
$markdown.Add('')
$markdown.Add('### F. Funding Restructuring')
$markdown.Add('')
$markdown.Add('| Asset | Book | Haircut | Recovered |')
$markdown.Add('|---|---:|---:|---:|')
foreach ($line in $collateral) {
    $markdown.Add(('| {0} | {1:F2} | {2:P0} | {3:F2} |' -f $line.Asset,[double]$line.Book,[double]$line.Haircut,[double]$line.Recovered))
}
$markdown.Add('')
$markdown.Add(('Liquidation asset proceeds {0:F2}, pledged priority {1:F2}, liquidation residual {2:F2}, industrial transfer bid {3:F2}, finance recovery {4:F2}, transfer residual {5:F2}, unfloored PV {6:F2}, value per share {7:C2}.' -f [double]$recovery.Gross,[double]$recovery.PledgedPriority,[double]$recovery.Liquidation,[double]$recovery.IndustrialSale,[double]$recovery.FinanceRecovery,[double]$recovery.Transfer,[double]$recovery.UnflooredPV,[double]$recovery.PerShare))
$markdown.Add('')
$markdown.Add('### Historical ROIC and taxes')
$markdown.Add('')
$markdown.Add('| FY | Avg. invested capital | NOPAT | ROIC | Effective tax | Cash tax |')
$markdown.Add('|---|---:|---:|---:|---:|---:|')
foreach ($h in $historical) {
    $markdown.Add(('| {0} | {1:F2} | {2:F2} | {3:P2} | {4:P2} | {5:P2} |' -f $h.FY,[double]$h.AvgCapital,[double]$h.NormalNOPAT,[double]$h.ROC,[double]$h.EffectiveTax,[double]$h.CashTax))
}
$markdown.Add('')
$markdown.Add('### Sensitivities')
$markdown.Add('')
$markdown.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak |')
$markdown.Add('|---|---:|---:|---:|---:|')
foreach ($s in $sensitivities) {
    $markdown.Add(('| {0} | {1:C2} | {2:C2} | {3:C2} | {4:C2} |' -f $s.ID,[double]$s.Minus100bp,[double]$s.Plus100bp,[double]$s.NoNewBorrowing,[double]$s.PeakRatios))
}
$markdown.Add('')
$markdown.Add('### Outcome table')
$markdown.Add('')
$markdown.Add('| ID | Name | Probability | Per share |')
$markdown.Add('|---|---|---:|---:|')
foreach ($o in $outcomes) {
    $markdown.Add(('| {0} | {1} | {2:F2} | {3:C2} |' -f $o.ID,$o.Name,[double]$o.Probability,[double]$o.PerShare))
}
$weighted = ($outcomes | ForEach-Object {[double]$_.Probability*[double]$_.PerShare} | Measure-Object -Sum).Sum
$markdown.Add(('| | Probability weighted | 1.00 | {0:C2} |' -f $weighted))
$markdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot $outputFile) -Encoding UTF8
$markdown
