param([string] $Path = (Join-Path $PSScriptRoot '02-model-schedules.md'))
$ErrorActionPreference = 'Stop'
$model = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Json | ConvertFrom-Json

function Whole($number) { return ([decimal] $number).ToString('0') }
function Cents($number) { return ([decimal] $number).ToString('0.00') }
$lines = @(
    '# Moderna model schedules'
    ''
    'USD millions except margins and per-share values.'
    ''
    '| ID | P5 revenue | P10 revenue | P10 growth | P10 operating margin | P10 capex | Terminal capex | Terminal NOPAT | Terminal net investment | Terminal owner cash flow | Explicit PV | Terminal PV | Unfloored per share | Floored per share |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($case in $model.Base | Where-Object ID -ne 'E') {
        $p5 = $case.Rows[4]
        $p10 = $case.Rows[9]
        "| $($case.ID) | $(Whole $p5.Revenue) | $(Whole $p10.Revenue) | $(([decimal]$p10.Growth).ToString('P1')) | $(([decimal]$p10.Margin).ToString('P1')) | $(Whole $p10.Capex) | $(Whole $case.TermCapex) | $(Whole $case.TermNOPAT) | $(Whole $case.TermReinvestment) | $(Whole $case.TermFCFE) | $(Whole $case.FlowPV) | $(Whole $case.TerminalPV) | $(Cents $case.Unfloored) | $(Cents $case.PerShare) |"
    }
    foreach ($case in $model.Base | Where-Object ID -ne 'E') {
        ''
        "## $($case.ID) $($case.Name)"
        ''
        '| P | Respiratory / oncology / other revenue | Total | Vaccine / oncology cost | R&D / SG&A | EBIT (margin) | Interest / tax / NI | D&A / capex / WC investment / other | Net debt raised | Owner cash flow | Closing WC / other net op assets | Invested capital | Debt / equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $case.Rows) {
            $otherNetAssets = [decimal] $row.PPE + [decimal] $row.License + [decimal] $row.OtherNOA
            "| $($row.P) | $(Whole $row.Resp) / $(Whole $row.Onc) / $(Whole $row.Other) | $(Whole $row.Revenue) | $(Whole $row.VaxCost) / $(Whole $row.OncCost) | $(Whole $row.RD) / $(Whole $row.SGA) | $(Whole $row.EBIT) ($(([decimal]$row.Margin).ToString('P1'))) | $(Whole $row.Interest) / $(Whole $row.Tax) / $(Whole $row.NI) | $(Whole $row.DA) / $(Whole $row.Capex) / $(Whole $row.DeltaWC) / $(Whole $row.OtherInvest) | $(Whole $row.Borrow) | $(Whole $row.FCFE) | $(Whole $row.WC) / $(Whole $otherNetAssets) | $(Whole $row.Invested) | $(Whole $row.Debt) / $(Whole $row.Equity) |"
        }
    }
    ''
    '## Sensitivities'
    ''
    '| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Ratios held at period 8 |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $model.Sensitivities) {
        "| $($row.ID) | $(Cents $row.Minus100) | $(Cents $row.Plus100) | $(Cents $row.NoNewBorrow) | $(Cents $row.PreFade) |"
    }
    ''
    '## Assumption tests'
    ''
    '| Input | Base | Low | High | Weighted per share at low | Weighted per share at high |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($row in $model.Ranges) {
        "| $($row.Key) | $($row.Base) | $($row.Low) | $($row.High) | $(Cents $row.LowWeighted) | $(Cents $row.HighWeighted) |"
    }
)
$lines | Set-Content -LiteralPath $Path -Encoding UTF8
$lines
