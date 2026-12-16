$ErrorActionPreference = 'Stop'
$annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-annual.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '03-refute-corrected-terminal.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-working-values.csv')
$sensitivity = Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')

function Format-Row($Cells) { '| ' + ($Cells -join ' | ') + ' |' }
function Get-NumericCells($Row,$Fields,$Format='F2') {
    foreach ($field in $Fields) { ([decimal]$Row.$field).ToString($Format,[cultureinfo]::InvariantCulture) }
}

$display = @(
    '## Revised annual schedules in USD billions'
    ''
    '| ID | P | M / B / I revenue | Revenue | EBIT | Interest | Tax | NI common | D&A | Capex | WC use | Other | Borrow | Owner CF |'
    '|---|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $annual) {
        $segmentSales = (Get-NumericCells $row @('Mat','Build','Intl')) -join ' / '
        Format-Row (@($row.ID,$row.Period,$segmentSales)+@(Get-NumericCells $row @('Revenue','EBIT','Interest','Tax','NI','DDA','Capex','WCUse','Other','Borrow','OwnerCash')))
    }
    ''
    '## Revised operating balance sheets'
    ''
    '| P | A | B | C | E |'
    '|---:|---|---|---|---|'
    foreach ($period in 1..10) {
        $book = $annual | Where-Object Period -eq $period
        $cells = foreach ($entry in $book) { (Get-NumericCells $entry @('Productive','Goodwill','WC','Debt','ComEquity','IC')) -join ' / ' }
        Format-Row (@($period)+$cells)
    }
    ''
    '## Revised terminals'
    ''
    '| ID | Revenue | EBIT | NOPAT | NI | R | NOPAT reinvested | Investment | Borrow | Owner CF | TV | PV of TV | PV of P1-P10 |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $terminal) {
        Format-Row (@($row.ID)+@(Get-NumericCells $row @('Revenue','EBIT','NOPAT','NI'))+@(Get-NumericCells $row @('R','ReinvestRate') 'P2')+@(Get-NumericCells $row @('Invest','Borrow','OwnerCash','TV','PV','ExplicitPV')))
    }
    ''
    '## Sensitivities'
    ''
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $sensitivity) { Format-Row (@($row.ID)+@(Get-NumericCells $row @('Minus','Plus','NoBorrowing','HoldRatios'))) }
    ''
    '## Change log'
    ''
    '| Finding | ID | Probability before -> after | Value before -> after |'
    '|---|---|---|---|'
    foreach ($stage in 1..7) {
        foreach ($row in ($values | Where-Object Stage -eq $stage)) {
            $before = $values | Where-Object { $_.Stage -eq ($stage-1) -and $_.ID -eq $row.ID }
            if ([decimal]$row.Value -ne [decimal]$before.Value -or [decimal]$row.Probability -ne [decimal]$before.Probability) {
                Format-Row @("F$stage",$row.ID,('{0:F2} -> {1:F2}' -f [decimal]$before.Probability,[decimal]$row.Probability),('${0:F2} -> ${1:F2}' -f [decimal]$before.Value,[decimal]$row.Value))
            }
        }
    }
)
$display | Set-Content (Join-Path $PSScriptRoot '03-refute-changed-schedules.md') -Encoding UTF8
$display
