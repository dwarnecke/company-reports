$ErrorActionPreference = 'Stop'
$rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$opening = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-opening.csv')
$screen = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-screen.csv')

function Format-Decimals($Fields) {
    $(foreach ($field in $Fields) { '{0:F0}' -f [decimal]$field }) -join '/'
}

$output = @(
    '# Valuation schedules'
    ''
    'USD millions except per share. In sequence: H&W / Household / Lifestyle / International; COGS / SG&A / ads / R&D / integration; interest / tax / NCI; D&A / capex / WC investment / net borrowing; cash / trade WC / PP&E / intangible assets; net invested capital / debt / common equity.'
    ''
    foreach ($scenario in $values | Where-Object ID -ne 'F') {
        "### $($scenario.ID) $($scenario.Name)"
        ''
        '| P | Segment sales | Sales | Operating costs | EBIT | Margin | Interest, tax, NCI | Common NI | D&A, capex, WC, borrow | Owner CF | PV | Cash, WC, PP&E, intangibles | Capital, debt, common |'
        '|---:|---|---:|---|---:|---:|---|---:|---|---:|---:|---|---|'
        foreach ($row in $rows | Where-Object ID -eq $scenario.ID) {
            $sales = Format-Decimals @($row.HealthWellness,$row.Household,$row.Lifestyle,$row.International)
            $costs = Format-Decimals @($row.COGS,$row.SGA,$row.Advertising,$row.RD,$row.Integration)
            $below = Format-Decimals @($row.Interest,$row.Tax,$row.IncomeNCI)
            $conversion = Format-Decimals @($row.DA,$row.Capex,$row.WCInvestment,$row.Borrowing)
            $assets = Format-Decimals @($row.Cash,$row.TradeWC,$row.PPE,$row.Intangibles)
            $capital = Format-Decimals @($row.InvestedCapital,$row.Debt,$row.CommonEquity)
            '| {0} | {1} | {2:F0} | {3} | {4:F0} | {5:P1} | {6} | {7:F0} | {8} | {9:F0} | {10:F0} | {11} | {12} |' -f
                $row.Year,$sales,[decimal]$row.Sales,$costs,[decimal]$row.EBIT,[decimal]$row.Margin,$below,
                [decimal]$row.NetIncome,$conversion,[decimal]$row.OwnerCash,[decimal]$row.PV,$assets,$capital
        }
        ''
    }
    '### Terminal and valuation'
    ''
    '| ID | Sales 5/10 | Margin 10 | Growth 10 | P11 sales | P11 EBIT | NOPAT | Interest | Common NI | Investment | Borrow | Owner CF | TV | PV flows | PV TV | Value |'
    '|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $values | Where-Object ID -ne 'F') {
        '| {0} | {1} | {2:P2} | {3:P2} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} | {13:F0} | {14:F0} | {15:F2} |' -f
            $row.ID,(Format-Decimals @($row.P5Sales,$row.P10Sales)),[decimal]$row.P10Margin,[decimal]$row.P10Growth,
            [decimal]$row.TerminalSales,[decimal]$row.TerminalEBIT,[decimal]$row.TerminalNOPAT,[decimal]$row.TerminalInterest,
            [decimal]$row.TerminalNI,[decimal]$row.TerminalInvestment,[decimal]$row.TerminalBorrowing,[decimal]$row.TerminalCash,
            [decimal]$row.TerminalValue,[decimal]$row.PVExplicit,[decimal]$row.PVTerminal,[decimal]$row.Value
    }
    ''
    '| ID | Probability | Unfloored | Valued | r-100 bp | r+100 bp | No borrowing | P5 ratios held |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $values) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} |' -f
            $row.ID,[decimal]$row.Probability,[decimal]$row.Unfloored,[decimal]$row.Value,
            [decimal]$row.Minus100,[decimal]$row.Plus100,[decimal]$row.NoBorrow,[decimal]$row.HoldRatios
    }
    ''
    '| Driver | Low | High | At low | At high |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $screen) {
        '| {0} | {1} | {2} | {3:F2} | {4:F2} |' -f $row.Driver,$row.Low,$row.High,[decimal]$row.LowValue,[decimal]$row.HighValue
    }
    ''
    "Opening cash $($opening.Cash), trade working capital $($opening.Nwc), PP&E $($opening.PPE), intangibles $($opening.Intangibles), common equity $($opening.Common)."
)
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-tables.md') -Encoding UTF8
$output
