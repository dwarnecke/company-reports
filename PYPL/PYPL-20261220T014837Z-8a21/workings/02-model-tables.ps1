$ErrorActionPreference = 'Stop'

# This formats the PowerShell DCF outputs without rounding the underlying CSV data.
$yearly = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-results.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
$constants = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-constants.csv') | Select-Object -First 1
$invariant = [Globalization.CultureInfo]::InvariantCulture

function Format-Number {
    param($Value, [string]$Format = '0.00')
    ([double]$Value).ToString($Format,$invariant)
}

function Format-Fields {
    param($InputObject,[string[]]$Properties)
    ($Properties | ForEach-Object { Format-Number $InputObject.$_ }) -join '/'
}

$scheduleMarkdown = foreach ($case in $values | Where-Object ID -ne G) {
    $end = $terminal | Where-Object ID -eq $case.ID
    "### $($case.ID). $($case.Name)"
    ''
    "PV of years 1–10 **`$$(Format-Number $end.ExplicitPV)bn**, PV of terminal **`$$(Format-Number $end.TerminalPV)bn**, equity including excess assets **`$$(Format-Number $end.EquityValue)bn** and **`$$(Format-Number $case.PerShare) a share**."
    ''
    '| P | Checkout R/C | PSP R/C | CFS R/C | Sales | Opex/SBC/D&A | EBIT / % | Int./tax/NI | Capex/WC/other/net inv. | Borrow/OCF/PV | Assets/op. liab./debt/equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $yearly | Where-Object ID -eq $case.ID) {
        $columns = @(
            $row.Period
            (Format-Fields $row Checkout,CheckoutContribution)
            (Format-Fields $row PSP,PSPContribution)
            (Format-Fields $row Consumer,ConsumerContribution)
            (Format-Number $row.Revenue)
            (Format-Fields $row CashOpex,SBC,DA)
            ('{0}/{1}%' -f (Format-Number $row.EBIT), (Format-Number (100*[double]$row.Margin) '0.0'))
            ('{0}/{1}/{2}' -f (Format-Number ([double]$row.Interest-[double]$row.OpInterest)), (Format-Number $row.Tax), (Format-Number $row.NI))
            (Format-Fields $row Capex,WCInvestment,OtherReinvestment,NetInvestment)
            (Format-Fields $row NewDebt,OwnerCF,PV)
            (Format-Fields $row Assets,OpLiabs,Debt,Equity)
        )
        '| ' + ($columns -join ' | ') + ' |'
    }
    ''
}
$scheduleMarkdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8

$terminalMarkdown = @(
    '| ID | Revenue | EBIT | NOPAT | Net income | Net investment | Net borrowing | Owner CF | Terminal value | g/R |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $terminal) {
        $columns = foreach ($property in 'TerminalRevenue','TerminalEBIT','TerminalNOPAT','TerminalNI','TerminalReinvestment','TerminalBorrowing','TerminalCF','TerminalValue') {
            Format-Number $row.$property
        }
        '| {0} | {1} | {2}% |' -f $row.ID, ($columns -join ' | '),(Format-Number (100*[double]$row.ReinvestmentFraction))
    }
)
$terminalMarkdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.md') -Encoding UTF8

$comparisonMarkdown = @(
    '| ID | P5 built / research | Gap | P10 built / research | Gap | P10 revenue growth | P10 EBIT margin | P3 margin loss vs no-cycle |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($case in $values | Where-Object ID -ne G) {
        '| {0} | {1}/{2} | {3}% | {4}/{5} | {6}% | {7}% | {8}% | {9} pp |' -f $case.ID,
            (Format-Number $case.P5),(Format-Number ([double]$case.P5/(1+[double]$case.P5Gap)) '0'),(Format-Number (100*[double]$case.P5Gap) '0.0'),
            (Format-Number $case.P10),(Format-Number ([double]$case.P10/(1+[double]$case.P10Gap)) '0'),(Format-Number (100*[double]$case.P10Gap) '0.0'),
            (Format-Number (100*[double]$case.P10Growth)),(Format-Number (100*[double]$case.P10Margin)),(Format-Number (100*[double]$case.P3CycleMarginLoss))
    }
    ''
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($case in $values) {
        '| {0} | {1} | {2} | {3} | {4} |' -f $case.ID,(Format-Number $case.AtRMinus100),(Format-Number $case.AtRPlus100),(Format-Number $case.NoNewBorrowing),(Format-Number $case.PeakRatios)
    }
    ''
    '| ID | Name | Probability | Per-share value |'
    '|---|---|---:|---:|'
    foreach ($case in $values) {
        '| {0} | {1} | {2} | {3} |' -f $case.ID,$case.Name,(Format-Number $case.Probability),(Format-Number $case.PerShare)
    }
    '| | Probability weighted | 1.00 | {0} |' -f (Format-Number $constants.WeightedPerShare)
)
$comparisonMarkdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-comparisons.md') -Encoding UTF8

$scheduleMarkdown
$terminalMarkdown
$comparisonMarkdown
