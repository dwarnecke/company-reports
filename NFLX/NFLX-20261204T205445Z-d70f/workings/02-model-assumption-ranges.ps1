param([switch]$SaveTable)
$ErrorActionPreference = 'Stop'
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
# P10 perturbations unless a level is specified. All common shifts are screened once.
$ranges = @(
    @{ Name='Content'; Low=-0.035d; High=0.055d; Basis='P10 cash-content share of sales: greater slate reuse to higher recent cash intensity and rights pressure' },
    @{ Name='Price'; Low=-0.12d; High=0.08d; Basis='P10 effective tier-price index: material down-tier/region mix and substitution to repeat price power in mature markets' },
    @{ Name='Accounts'; Low=-0.12d; High=0.10d; Basis='P10 paid accounts: materially weaker net adds or more sustained wins from household and partner conversion' },
    @{ Name='Direct'; Low=-0.015d; High=0.025d; Basis='P10 non-content share of subscription sales: lower delivery and payment costs to more rights participation and compliance costs' },
    @{ Name='Overheads'; Low=-0.020d; High=0.024d; Basis='P10 combined marketing, tech and G&A share: successful fixed-cost scaling to sticky platform and ad sales overhead' },
    @{ Name='G'; Low=0.0225d; High=0.039d; Basis='Terminal nominal growth: roughly price-only through a mature nominal GDP ceiling' },
    @{ Name='MoatReturn'; Low=0.13d; High=0.23d; Basis='New-capital return, level, A/B only: entertainment and cable benchmarks to a discounted own 33.6% book result' },
    @{ Name='AdYield'; Low=-0.30d; High=0.25d; Basis='P10 net advertising yield allowing weaker auction prices/fill or stronger demand within each outcome' },
    @{ Name='Capex'; Low=-0.004d; High=0.007d; Basis='P10 PP&E capex share: historic low physical intensity through more production campuses and delivery infrastructure' },
    @{ Name='DA'; Low=-0.003d; High=0.004d; Basis='P10 non-content D&A share: historic low intensity through higher studio assets and shorter technology lives' },
    @{ Name='WC'; Low=-0.020d; High=0.025d; Basis='P10 ordinary WC balance ratio: subscriber prepayments through ad/wholesale receivable mix' },
    @{ Name='Cash'; Low=1.7d; High=3.5d; Basis='Minimum operating cash level, USDbn: about one month of content cash through one month of operating expense' },
    @{ Name='Other'; Low=-0.025d; High=0.055d; Basis='Other operating cash investment per dollar of sales growth: lease runoff and smaller tax deposits through larger advances' },
    @{ Name='Tax'; Low=-0.025d; High=0.030d; Basis='P10 tax-rate shift: sustained deductions and credits through reduced benefits and higher blended rates' },
    @{ Name='Borrow'; Low=-0.005d; High=0.014d; Basis='Refinancing spread at P5 onward: close to July issue and modestly higher for agency migration or a spread shock' },
    @{ Name='ERecovery'; Low=3.5d; High=6.5d; Basis='Stabilized annual stressed after-tax unlevered cash flow, level in USDbn, compared with recent normalized FCF and distressed retrenchment' }
)

$base = & $model -SummaryOnly
$results = foreach ($range in $ranges) {
    $first = & $model -SummaryOnly -Assumption $range.Name -Change $range.Low
    $last = & $model -SummaryOnly -Assumption $range.Name -Change $range.High
    [pscustomobject]@{
        Assumption=$range.Name; Low=$range.Low; High=$range.High; WeightedLow=$first.Weighted; WeightedHigh=$last.Weighted
        Span=[math]::Abs($last.Weighted-$first.Weighted); Basis=$range.Basis
    }
}
$sorted = $results | Sort-Object Span -Descending
$lines = @(
    '## One-at-a-time weighted sensitivity screen'; ''
    ('Base weighted equity value per share {0:F6}' -f $base.Weighted); ''
    '| Assumption | Low input | High input | Value at low | Value at high | Span | Range basis |'
    '|---|---:|---:|---:|---:|---:|---|'
    foreach ($row in $sorted) {
        '| {0} | {1} | {2} | {3:F4} | {4:F4} | {5:F4} | {6} |' -f $row.Assumption,$row.Low,$row.High,$row.WeightedLow,$row.WeightedHigh,$row.Span,$row.Basis
    }
)
$lines
if ($SaveTable) { $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-screen.md') -Encoding UTF8 }

