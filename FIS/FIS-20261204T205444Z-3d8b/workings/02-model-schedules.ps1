$ErrorActionPreference = 'Stop'

function Write-Billions($value) { '{0:F2}' -f ([decimal]$value / 1000) }
function Write-Number($value) { '{0:F2}' -f [decimal]$value }

foreach ($id in 'A','B','C','D') {
    $file = Join-Path $PSScriptRoot "02-model-$id-schedule.csv"
    "### $id"
    ""
    '| P | Revenue by line C/L/I/M/O | Revenue | Costs D/S/F/X | EBIT / % | Int. / tax / NI | D&A / capex | WC / other inv. | Borrow | Owner CF / PV | Net assets / debt / common book |'
    '|---:|---|---:|---|---|---|---|---|---:|---|---|'
    foreach ($x in (Import-Csv $file)) {
        $segments = @($x.Core,$x.Legacy,$x.Issuer,$x.Capital,$x.Other) | ForEach-Object { Write-Billions $_ }
        $costs = @($x.Delivery,$x.Commercial,$x.Platform,$x.Programs) | ForEach-Object { Write-Billions $_ }
        $inc = @($x.Interest,$x.Tax,$x.Net) | ForEach-Object { Write-Billions $_ }
        $balance = @($x.NetAssets,$x.Debt,$x.Equity) | ForEach-Object { Write-Billions $_ }
        $margin = '{0:F1}' -f ([decimal]$x.Margin * 100)
        "| $($x.Period) | $($segments -join '/') | $(Write-Billions $x.Revenue) | $($costs -join '/') | $(Write-Billions $x.EBIT)/$margin | $($inc -join '/') | $(Write-Billions $x.DA)/$(Write-Billions $x.Capex) | $(Write-Billions $x.DeltaWC)/$(Write-Billions $x.OtherReinvest) | $(Write-Billions $x.Borrow) | $(Write-Billions $x.OCF)/$(Write-Billions $x.PV) | $($balance -join '/') |"
    }
    ""
}

'| ID | R | g/R | P11 revenue | EBIT | NOPAT | Interest | Net income | Net investment | Net borrowing | Owner CF | PV explicit | PV terminal |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($x in (Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv'))) {
    $figures = @($x.TerminalRevenue,$x.TerminalEBIT,$x.TerminalNOPAT,$x.TerminalInterest,$x.TerminalNet,$x.TerminalInvestment,$x.TerminalBorrow,$x.TerminalOCF,$x.ExplicitPV,$x.TerminalPV) | ForEach-Object { Write-Billions $_ }
    "| $($x.ID) | $(Write-Number ([decimal]$x.Return * 100))% | $(Write-Number ([decimal]$x.ReinvestRate * 100))% | $($figures -join ' | ') |"
}
""
'| ID | Probability | Value | Unfloored | –100 bp | +100 bp | No borrowing | Pre-fade ratios |'
'|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($x in (Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv'))) {
    $figures = @($x.Probability,$x.Value,$x.Raw,$x.Minus100,$x.Plus100,$x.NoBorrow,$x.Freeze) | ForEach-Object { Write-Number $_ }
    "| $($x.ID) | $($figures -join ' | ') |"
}
