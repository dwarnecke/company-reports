$ErrorActionPreference='Stop'
$dir=$PSScriptRoot
$annual=Import-Csv -LiteralPath (Join-Path $dir '02-model-annual.csv')
$terminal=Import-Csv -LiteralPath (Join-Path $dir '02-model-terminal.csv')
$values=Import-Csv -LiteralPath (Join-Path $dir '02-model-values.csv')
$evidence=Import-Csv -LiteralPath (Join-Path $dir '02-model-assumption-ranges.csv')
function F($v) { '{0:F1}' -f [decimal]$v }
function M($v) { '{0:F2}' -f [decimal]$v }
function Pct($v) { '{0:P1}' -f [decimal]$v }
function Row($items) { '| ' + ($items -join ' | ') + ' |' }
$out = @(
    '# Model schedules'
    'USD billions except per-share values, percentages, jobs and seats. Full decimal values are in the CSV files.'
    ''
)
foreach ($case in $values) {
    if ($case.ID -eq 'F') { continue }
    $out += "## $($case.ID) — $($case.Name)"
    $out += ''
    $out += '| P | Sales (direct / partner / subs) | Serving / training / idle | Cash payroll / SBC | Partner fees / other cost | D&A | EBIT / margin | Interest / tax | Net income |'
    $out += '|---|---|---|---|---|---:|---|---|---:|'
    $rows = @($annual | Where-Object ID -EQ $case.ID)
    foreach ($y in $rows) {
        $out += Row @($y.P, "$(F $y.Revenue) ($(F $y.Direct) / $(F $y.Partner) / $(F $y.Subscription))",
            "$(F $y.Serving) / $(F $y.Training) / $(F $y.ConstraintOrIdle)", "$(F $y.Payroll) / $(F $y.SBC)",
            "$(F $y.ChannelFees) / $(F $y.OtherCost)", (F $y.DA), "$(F $y.EBIT) / $(Pct $y.Margin)",
            "$(F $y.Interest) / $(F $y.Taxes)", (F $y.NetIncome))
    }
    $out += ''
    $out += '| P | Capex / ΔWC / other | New borrowing | Owner CF / PV | Op. assets | Op. liabilities | Debt | Op. equity |'
    $out += '|---|---|---:|---|---:|---:|---:|---:|'
    foreach ($y in $rows) {
        $out += Row @($y.P, "$(F $y.Capex) / $(F $y.DWC) / $(F $y.OtherReinvestment)", (F $y.Borrowing),
            "$(F $y.OwnerCF) / $(F $y.PV)", (F $y.OpAssets), (F $y.OpLiabilities), (F $y.Debt), (F $y.Equity))
    }
    $out += ''
}
$out += '## Terminal and equity valuation'
$out += ''
$out += '| ID | P11 sales | EBIT | Interest | NOPAT | Net income | Net investment | Borrowing | Owner CF | TV | TV PV | P1–10 PV | Unfloored per share |'
$out += '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($y in $terminal) {
    $v = $values | Where-Object ID -EQ $y.ID
    $out += Row @($y.ID,(F $y.TerminalRevenue),(F $y.TerminalEBIT),(F $y.TerminalInterest),(F $y.TerminalNOPAT),
        (F $y.TerminalNI),(F $y.TerminalInvestment),(F $y.TerminalBorrowing),(F $y.TerminalOwnerCF),
        (F $y.TerminalValue),(F $y.TerminalPV),(F $v.ExplicitPV),(M $v.Unfloored))
}
$out += ''
$out += '## Sensitivities and weighted values'
$out += ''
$out += '| ID | Initial | Final | Minus 100bp | Plus 100bp | No new debt | Fixed P7 ratios |'
$out += '|---|---:|---:|---:|---:|---:|---:|'
foreach ($v in $values) {
    $out += Row @($v.ID,(M $v.InitialValue),(M $v.Value),(M $v.Down100),(M $v.Up100),(M $v.NoBorrow),(M $v.Hold))
}
$initialWeighted=[decimal]0
$weighted=[decimal]0
foreach ($v in $values) {
    $weighted += [decimal]$v.Probability*[decimal]$v.Value
    $initialWeighted += [decimal]$v.Probability*[decimal]$v.InitialValue
}
$out += ''
$out += "Initial $(M $initialWeighted), final $(M $weighted)"
$out += ''
$out += '| Assumption | Base | Low | High | Weighted low | Weighted high |'
$out += '|---|---:|---:|---:|---:|---:|'
foreach ($e in $evidence) {
    $out += Row @($e.Assumption,$e.Base,$e.Low,$e.High,(M $e.WeightedLow),(M $e.WeightedHigh))
}
$out | Set-Content -LiteralPath (Join-Path $dir '02-model-schedules.md') -Encoding UTF8
$out

