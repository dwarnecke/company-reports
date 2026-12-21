$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$annual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual-final.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-values-final.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal-final.csv')
$sensitivity = Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities-final.csv')
$testedRanges = Import-Csv (Join-Path $PSScriptRoot '02-model-ranges-final.csv')
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Format-Number($Value, [string] $Pattern = '0') {
    if ([string]::IsNullOrEmpty($Value)) { return '—' }
    ([decimal]$Value).ToString($Pattern, $culture)
}

$tables = foreach ($value in $values) {
    $id = $value.ID
    $rows = @($annual | Where-Object ID -eq $id)
    "### $id — $($value.Name)"
    ''
    if (!$rows) { continue }
    '| P | Product | Partner | EBIT | NI | D&A | Capex | ΔWC | Other | Borrowing | Owner CF | Operating BS A/L/D/E |'
    '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|:--|'
    foreach ($row in $rows) {
        $cells = foreach ($field in ('Period','Product','Licensed','EBIT','NI','DA','Capex','DeltaWC','OtherInvest','Borrowing','FCFE')) {
            Format-Number $row.$field
        }
        $balanceCells = foreach ($field in ('OpAssets','OpLiabilities','Debt','Equity')) { Format-Number $row.$field }
        '| ' + ($cells -join ' | ') + ' | ' + ($balanceCells -join '/') + ' |'
    }
    ''
}
$tables | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.md')

$closure = @(
    '| ID | Last revenue | Last growth | Last EBIT margin | P5 vs. Research | P10 vs. Research | Last investment | Terminal investment |'
    '|:--|--:|--:|--:|--:|--:|--:|--:|'
)
foreach ($value in $values) {
    $id = $value.ID
    $rows = @($annual | Where-Object ID -eq $id)
    if (!$rows) { continue }
    $last = $rows[-1]
    $year5 = [decimal]$rows[4].Revenue
    $year10 = [decimal]$rows[9].Revenue
    $bench = $sizeBenchmark[$id]
    $term = $terminal | Where-Object ID -eq $id
    $closure += '| {0} | {1} | {2} | {3} | {4} ({5}) | {6} ({7}) | {8} | {9} |' -f $id,(Format-Number $last.Revenue),(Format-Number $last.Growth 'P1'),(Format-Number $last.Margin 'P1'),(Format-Number $year5),(Format-Number ($year5/$bench[0]-1d) 'P1'),(Format-Number $year10),(Format-Number ($year10/$bench[1]-1d) 'P1'),(Format-Number $last.Invest '0.0'),(Format-Number $term.Investment '0.0')
}
$closure += @(
    ''
    '| ID | Terminal revenue | Terminal EBIT | Terminal NOPAT | Terminal NI | Terminal investment | Terminal owner CF | Terminal PV |'
    '|:--|--:|--:|--:|--:|--:|--:|--:|'
)
foreach ($row in $terminal) {
    $cells = foreach ($field in ('Revenue','EBIT','NOPAT','NI','Investment','FCFE','PV')) { Format-Number $row.$field '0.0' }
    $closure += '| ' + $row.ID + ' | ' + ($cells -join ' | ') + ' |'
}
$closure += @(
    ''
    '| ID | Explicit PV | Terminal PV | Excess assets | Unfloored per share | Per-share value | Realized-path diagnostic |'
    '|:--|--:|--:|--:|--:|--:|--:|'
)
foreach ($value in $values) {
    $cells = foreach ($field in ('Explicit','TerminalPV','Excess','Unfloored','Value','OperationsPV')) { Format-Number $value.$field '0.00' }
    $closure += '| ' + $value.ID + ' | ' + ($cells -join ' | ') + ' |'
}
$closure += @(
    ''
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|:--|--:|--:|--:|--:|'
)
foreach ($row in $sensitivity) {
    $cells = foreach ($field in ('Minus100','Plus100','WithoutNewDebt','PreFade')) { Format-Number $row.$field '0.00' }
    $closure += '| ' + $row.ID + ' | ' + ($cells -join ' | ') + ' |'
}
$closure += @(
    ''
    '| ID | Name | Probability | Per-share value |'
    '|:--|:--|--:|--:|'
)
$weighted = 0d
foreach ($value in $values) {
    $weighted += [decimal]$value.Probability * [decimal]$value.Value
    $closure += '| {0} | {1} | {2} | {3} |' -f $value.ID,$value.Name,(Format-Number $value.Probability '0.00'),(Format-Number $value.Value '0.00')
}
$closure += '| | **Weighted** | **1.00** | **' + (Format-Number $weighted '0.0000') + '** |'
$closure | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-summary-tables.md')

$rangeTable = @('| Assumption | Base | Low | High | Weighted at low | Weighted at high |','|:--|--:|--:|--:|--:|--:|')
foreach ($row in $testedRanges) {
    $cells = foreach ($field in ('Base','Low','High','ValueLow','ValueHigh')) { Format-Number $row.$field '0.0000' }
    $rangeTable += '| ' + $row.Assumption + ' | ' + ($cells -join ' | ') + ' |'
}
$rangeTable | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-tested-ranges.md')
