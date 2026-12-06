$ErrorActionPreference = 'Stop'
$summary = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary.csv')
$schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$before = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-summary-before-evidence.csv')
$ranges = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-screen-before-evidence.csv')

function Format-Number($value, [string]$format = '0.0') {
    ([decimal]$value).ToString($format,[Globalization.CultureInfo]::InvariantCulture)
}

function Join-Numbers($values) {
    (@($values | ForEach-Object { Format-Number $_ }) -join ' / ')
}

$markdown = foreach ($case in $summary) {
    "### $($case.ID) - $($case.Name)"
    ''
    if ($case.ID -eq 'E') {
        'Period-4 recovery only. See the claims and realization bridge in the analysis.'
    } else {
        '| P | Hardware / Cloud / Services | Direct / R&D / Selling / G&A / SBC | D&A | EBIT % | Int. / Grant / Tax / NI | Capex / WC change / Other / Net debt | FCFE | Op. assets / Op. liabilities / Debt / Equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in ($schedule | Where-Object ID -eq $case.ID)) {
            $direct = [decimal]$row.HardwareCost + [decimal]$row.CloudCost + [decimal]$row.ServicesCost
            '| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |' -f $row.Year,
                (Join-Numbers @($row.Hardware,$row.Cloud,$row.Services)),
                (Join-Numbers @($direct,$row.Research,$row.Selling,$row.Admin,$row.SBC)),
                (Format-Number $row.DA), (Format-Number ([decimal]$row.Margin * 100)),
                (Join-Numbers @($row.Interest,$row.Grant,$row.Tax,$row.NI)),
                (Join-Numbers @($row.Capex,$row.ChangeWC,$row.Other,$row.NetDebt)),
                (Format-Number $row.FCFE), (Join-Numbers @($row.OpAssets,$row.OpLiabilities,$row.Debt,$row.Equity))
        }
    }
    ''
}
$markdown | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')

$valuation = @(
    '| ID | P5 Rev | P10 Rev | Last g | Terminal revenue | Terminal EBIT | NOPAT | NI | Investment | New debt | FCFE | TV | PV annual FCFE | PV TV | Excess | Unfloored/share | Fair/share | Peak cash need |',
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($case in $summary) {
        '| {0} | {1} |' -f $case.ID, ((@('P5','P10','LastGrowth','TerminalRevenue','TerminalEBIT','TerminalNOPAT','TerminalNI','TerminalInvestment','TerminalBorrowing','TerminalFCFE','TerminalValue','PVFlow','PVTerminal','Excess','Unfloored','Fair','PeakCashNeed') | ForEach-Object {
            $value = $case.$_
            if ($null -eq $value -or $value -eq '') { '-' }
            elseif ($_ -eq 'LastGrowth') { Format-Number ([decimal]$value * 100) }
            elseif ($_ -in 'Unfloored','Fair') { Format-Number $value '0.000' }
            else { Format-Number $value }
        }) -join ' | ')
    }
    ''
    '| ID | Prior fair/share | Final fair/share | Minus 100 bp | Plus 100 bp | No new borrowing | Held ratios |',
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($case in $summary) {
        $old = $before | Where-Object ID -eq $case.ID
        '| {0} | {1} |' -f $case.ID, ((@($old.Fair,$case.Fair,$case.Minus100,$case.Plus100,$case.NoBorrow,$case.HeldRatios) | ForEach-Object { Format-Number $_ '0.000' }) -join ' | ')
    }
    ''
    '| Assumption tested | Low | High | Weighted/share at low | Weighted/share at high | Absolute move |',
    '|---|---:|---:|---:|---:|---:|'
    foreach ($item in $ranges) {
        '| {0} | {1} | {2} | {3} | {4} | {5} |' -f $item.Key,$item.Low,$item.High,(Format-Number $item.WeightedAtLow '0.000'),(Format-Number $item.WeightedAtHigh '0.000'),(Format-Number $item.Swing '0.000')
    }
)
$valuation | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.md')
$valuation
