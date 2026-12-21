# This writer uses the checked outputs built in 02-model-dcf.ps1.
function Format-Money ($amount) { '{0:0.0}' -f $amount }
function Format-Value ($amount) { '{0:0.00}' -f $amount }
function Format-Percent ($amount) { '{0:0.0}%' -f (100*$amount) }
function Format-Amounts ($amounts) { ($amounts | ForEach-Object { Format-Money $_ }) -join '/' }

$scheduleLines = @(
    '# Alphabet annual forecast schedules'
    ''
    'Amounts are USD billions. Every period ends December 19. Values are displayed to one decimal, with computations using unrounded inputs.'
    ''
    'Segment groups list Services, Cloud, Other Bets, and unallocated where applicable. Investment and income to common are attributable to the parent. Balance-sheet totals consolidate operating assets, liabilities and debt and exclude the separately valued nonoperating portfolio.'
    ''
)
$valuationLines = @('# Alphabet valuation', '', '| ID | P5 revenue | P10 revenue | Last margin | Last growth | Terminal NOPAT | Terminal NI | Terminal net investment | Terminal borrowing | Terminal owner CF | Stage PV | Terminal PV | Equity/share |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($base in $baseModels) {
    $case=$Scenarios[$base.ID]
    $scheduleLines += "## $($base.ID) $($base.Name)"
    $scheduleLines += ''
    $scheduleLines += "Period-5/10 revenue is $(Format-Money $base.P5)/$(Format-Money $base.P10), compared with research sizing of $($case.Target5)/$($case.Target10)."
    $scheduleLines += ''
    $scheduleLines += '| P | Revenue S/C/B | EBIT S/C/B/shared | Margin | R&D/SBC | Interest/tax/preferred | Common NI | Capex/D&A/WC investment/other | Borrowing | Owner CF/PV | Op assets/liabilities/debt/equity |'
    $scheduleLines += '|---:|---|---|---:|---|---|---:|---|---:|---|---|'
    foreach ($row in $base.Rows) {
        $scheduleLines += "| $($row.Year) | $(Format-Amounts @($row.Services,$row.Cloud,$row.Bets)) | $(Format-Amounts @($row.ServicesEbit,$row.CloudEbit,$row.BetsEbit,$row.SharedEbit)) | $(Format-Percent $row.OM) | $(Format-Amounts @($row.RnD,$row.SBC)) | $(Format-Amounts @($row.Interest,$row.Tax,$row.Preferred)) | $(Format-Money $row.NI) | $(Format-Amounts @($row.Capex,$row.DA,$row.WC,$row.Other)) | $(Format-Money $row.Borrow) | $(Format-Amounts @($row.OC,$row.PV)) | $(Format-Amounts @($row.OpAssets,$row.OpLiab,$row.EndDebt,$row.FundingEquity)) |"
    }
    $scheduleLines += ''
    $scheduleLines += '| Period | Search | YouTube ads | Network | Consumer | GCP core | AI hosting | Workspace | TPU systems | Operating cash | Receivables | Inventory | Prepayments/other | PP&E | CIP included in PP&E | Intangibles | ROU | Operating leases | Cash tax | Segment capex | Segment D&A |'
    $scheduleLines += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $base.Rows) {
        $numbers=@($row.Search,$row.Video,$row.Network,$row.Consumer,$row.Core,$row.AI,$row.Workspace,$row.Systems,$row.CashReserve,$row.AR,$row.Inventory,$row.OtherOpAssets,$row.PPE,$row.CIP,$row.Intangible,$row.ROU,$row.LeaseLiab,$row.CashTax)
        $segmentCapital=Format-Amounts @($SegmentNames | ForEach-Object { $row.CapitalBySegment[$_] })
        $segmentDAndA=Format-Amounts @($SegmentNames | ForEach-Object { $row.DepreciationBySegment[$_] })
        $scheduleLines += "| $($row.Year) | $(($numbers | ForEach-Object { Format-Money $_ }) -join ' | ') | $segmentCapital | $segmentDAndA |"
    }
    $scheduleLines += ''
    $valuationLines += "| $($base.ID) | $(Format-Money $base.P5) | $(Format-Money $base.P10) | $(Format-Percent $base.Last.OM) | $(Format-Percent $base.Last.Growth) | $(Format-Money $base.TerminalNopat) | $(Format-Money $base.TerminalNI) | $(Format-Money $base.TerminalInvestment) | $(Format-Money $base.TerminalBorrow) | $(Format-Money $base.TerminalOC) | $(Format-Money $base.StagePV) | $(Format-Money $base.TerminalPV) | $(Format-Value $base.PerShare) |"
}
$scheduleLines += '## B07 Commitment Default'
$scheduleLines += ''
$scheduleLines += "Year $($Default.Years) recovery proceeds $(Format-Money $proceeds), priority claims $(Format-Money $claims), residual common recovery $(Format-Value $recovery), unfloored PV per share $(Format-Value $defUnfloored), equity PV after floor $(Format-Value $defValue)."
$valuationLines += ''
$valuationLines += '| ID | r - 100 bp | r + 100 bp | No net new borrowing | Peak ratios | Peak begins |'
$valuationLines += '|---|---:|---:|---:|---:|---:|'
foreach ($s in $sensitivities) {
    $valuationLines += "| $($s.ID) | $(Format-Value $s.Minus100) | $(Format-Value $s.Plus100) | $(Format-Value $s.NoBorrow) | $(Format-Value $s.Peak) | $($s.PeakPeriod) |"
}
$defMinus=[math]::Max(0.0,$recovery/[math]::Pow(1+$DiscountRate-.01,$Default.Years)/$Shares)
$defPlus=[math]::Max(0.0,$recovery/[math]::Pow(1+$DiscountRate+.01,$Default.Years)/$Shares)
$valuationLines += "| B07 | $(Format-Value $defMinus) | $(Format-Value $defPlus) | $(Format-Value $defValue) | N/A | N/A |"
$valuationLines += ''
$valuationLines += '| ID | Name | Probability | Per share |'
$valuationLines += '|---|---|---:|---:|'
foreach ($base in $baseModels) { $valuationLines += "| $($base.ID) | $($base.Name) | $($base.Probability) | $(Format-Value $base.PerShare) |" }
$valuationLines += "| B07 | Commitment Default | $($Default.Probability) | $(Format-Value $defValue) |"
$valuationLines += "| Total | | $probability | $(Format-Value $fairValue) |"

Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Value $scheduleLines -Encoding UTF8
Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.md') -Value $valuationLines -Encoding UTF8
$valuationLines
