$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$annual = Import-Csv -LiteralPath '02-model-annual.csv'
$values = Import-Csv -LiteralPath '02-model-values.csv'
$sens = Import-Csv -LiteralPath '02-model-sensitivities.csv'
$screen = Import-Csv -LiteralPath '02-model-screen.csv'
function N($value) { return ([math]::Round([decimal]$value)).ToString('F0') }
function D($value) { return ([math]::Round([decimal]$value, 2)).ToString('F2') }
function P($value) { return ([math]::Round([decimal]$value * 100d, 1)).ToString('F1') + '%' }
function Row([string[]]$columns) { return '| ' + ($columns -join ' | ') + ' |' }

$forecast = foreach ($scenario in $values | Where-Object ID -ne 'A7') {
    "### $($scenario.ID) $($scenario.Name)"
    ''
    '| P | LCE kt / realized $/kg | Sales ES/SP/PCS | Group sales | EBIT consolidated / Windfield | E. margin | Interest / tax / NCI / pref. | NI common | D&A / capex | ΔWC / other | Net debt | Owner CF |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($a in $annual | Where-Object ID -eq $scenario.ID) {
        Row @($a.P, "$(N $a.Tonnes)/$(D $a.Realized)", "$(N $a.EnergySales)/$(N $a.SpecialSales)/$(N $a.PCSSales)",
            (N $a.Sales), "$(N $a.ConsEBIT)/$(N $a.WindEBIT)", (P $a.EBITMargin),
            "$(N $a.Interest)/$(N $a.Tax)/$(N $a.NCI)/$(N $a.Preferred)", (N $a.IncomeCommon),
            "$(N $a.DA)/$(N $a.Capex)", "$(N $a.WCInvestment)/$(N $a.OtherInvestment)", (N $a.NetBorrowing), (N $a.Owner))
    }
    ''
}
$forecast | Set-Content -LiteralPath '02-model-forecasts.md' -Encoding UTF8
$balance = @(
    '| P | A1 | A2 | A3 | A4 | A5 | A6 |'
    '|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($period in 1..10) {
        [string[]]$cells = @($period)
        $cells += $annual | Where-Object {[int]$_.P -eq $period} | ForEach-Object {
            "$(N $_.OWC)/$(N $_.PPandE)/$(N $_.OtherNet)/$(N $_.Debt)/$(N $_.Equity)"
        }
        Row $cells
    }
)
$balance | Set-Content -LiteralPath '02-model-balance.md' -Encoding UTF8
$terminal = @(
    '| ID | P11 Sales | NOPAT | Interest / tax | NI common | Reinvest / borrow | Owner CF | PV explicit / terminal | Unfloored / floored per share |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($v in $values | Where-Object ID -ne 'A7') {
        Row @($v.ID, (N $v.TerminalSales), (N $v.TerminalNOPAT), "$(N $v.TerminalInterest)/$(N $v.TerminalTax)",
            (N $v.TerminalIncome), "$(N $v.TerminalInvestment)/$(N $v.TerminalBorrow)", (N $v.TerminalOwner),
            "$(N $v.PVForecast)/$(N $v.PVTerminal)", "$(D $v.Raw)/$(D $v.Value)")
    }
)
$terminal | Set-Content -LiteralPath '02-model-terminal.md' -Encoding UTF8

$diagnostics = @(
    '| ID | P5 real sales / gap | P10 real sales / gap | P10 sales growth | P10 margin | P10 Capex / DA / ΔWC / Other | SC6 and ES EBIT at P10 |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($v in $values | Where-Object ID -ne 'A7') {
        $a = $annual | Where-Object {$_.ID -eq $v.ID -and $_.P -eq '5'}
        $b = $annual | Where-Object {$_.ID -eq $v.ID -and $_.P -eq '10'}
        Row @($v.ID, "$(N $a.RealSales)/$(P $a.SizeGap)", "$(N $b.RealSales)/$(P $b.SizeGap)",
            (P $b.SalesGrowth), (P $b.EBITMargin), "$(N $b.Capex)/$(N $b.DA)/$(N $b.WCInvestment)/$(N $b.OtherInvestment)",
            "$(N $b.WindEBIT)/$(N $b.ES_EBIT)")
    }
)
$outcomes = @(
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($v in $values) { Row @($v.ID, $v.Name, (P $v.Weight), (D $v.Value)) }
)
$sensitivity = @(
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
    foreach ($s in $sens) { Row @($s.ID, (D $s.Down), (D $s.Up), (D $s.NoBorrow), (D $s.PreFade)) }
)
$rankings = @(
    '| Assumption | Lower | Figure | Upper | Low value | High value | Spread |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($s in $screen) { Row @($s.Assumption, $s.Low, $s.Base, $s.High, (D $s.ValueLow), (D $s.ValueHigh), (D $s.Spread)) }
)
$diagnostics + @('') + $outcomes + @('') + $sensitivity + @('') + $rankings | Set-Content -LiteralPath '02-model-results.md' -Encoding UTF8
Get-Content -LiteralPath '02-model-results.md'

