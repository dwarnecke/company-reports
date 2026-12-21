$ErrorActionPreference = 'Stop'

# USDm; finance leases included in funded debt. ROIC uses the same 550 operating/unavailable reserve.
$past = @(
    @{ FY=2022; Equity=19123d; Debt=1073d; Liquidity=18220d; EBIT=9420d },
    @{ FY=2023; Equity=13854d; Debt=575d; Liquidity=13281d; EBIT=-4239d },
    @{ FY=2024; Equity=10901d; Debt=62d; Liquidity=9519d; EBIT=-3945d },
    @{ FY=2025; Equity=8650d; Debt=635d; Liquidity=8135d; EBIT=-3074d }
)
$reserve = 550d
$permanentTax = 0.24d
$historicalResults = foreach ($period in $past) {
    $capital = $period.Equity+$period.Debt-$period.Liquidity+$reserve
    # Current operating losses generate no immediate operating tax shield.
    $nopat = $period.EBIT
    if ($nopat -gt 0d) { $nopat *= (1d-$permanentTax) }
    "FY$($period.FY) ending capital $capital, NOPAT $nopat, ending-capital ROIC $('{0:P1}' -f ($nopat/$capital))"
}

function M($n) { '{0:F0}' -f [decimal]$n }
function P($n) { '{0:P1}' -f [decimal]$n }
function Pair($a,$b) { "$(M $a)/$(M $b)" }
$report = foreach ($id in 'A','B','C','D','E') {
    $s = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedule.csv"))
    "### $id"
    ''
    '| P | Covid / flu / combo / RSV | Onc / rare / other | Revenue | COGS / R&D / SG&A | EBIT (margin) | Interest / tax / NI | D&A / capex / WC / other inv. | Net borrowing / claim | Owner CF |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $s) {
        $onc = [decimal]$row.Mel+[decimal]$row.Lung
        "| $($row.P) | $(M $row.Covid)/$(M $row.Flu)/$(M $row.Combo)/$(M $row.RSV) | $(M $onc)/$(M $row.Rare)/$(M $row.Other) | $(M $row.Revenue) | $(M $row.COGS)/$(M $row.RD)/$(M $row.SGA) | $(M $row.EBIT) ($(P $row.Margin)) | $(M $row.Interest)/$(M $row.Taxes)/$(M $row.NI) | $(M $row.DA)/$(M $row.Capex)/$(M $row.WC)/$(M $row.OtherInv) | $(Pair $row.Borrow $row.Legal) | $(M $row.Owner) |"
    }
    ''
    '| Closing balance / period | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($column in 'NWC','PPE','Intangible','Capital','Debt','Equity','NOL','SBC') {
        $values = foreach ($row in $s) { M $row.$column }
        "| $column | $($values -join ' | ') |"
    }
    ''
}
$report | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$historicalResults
$summary = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
foreach ($row in $summary) {
    "$($row.ID): PV explicit $(M $row.PVOwner), PV terminal $(M $row.PVTV), PV finite NOL $(M $row.NOLShield), Excess $(M $row.Excess), terminal NOPAT $(M $row.TermNopat), NI $(M $row.TermNI), investment $(M $row.TermInvestment), borrowing $(M $row.TermBorrow), L $(P $row.TermL), OCF $(M $row.TermOwner), size deviations $(P $row.Size5Variance)/$(P $row.Size10Variance)"
}
