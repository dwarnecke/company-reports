$ErrorActionPreference = 'Stop'

# Render the CSV exports from 02-model-dcf.ps1 for review, without recalculating the DCF.
$operating = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$valuations = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$screen = Import-Csv (Join-Path $PSScriptRoot '02-model-screen.csv')

function Number($value, [string]$format='0') { return ([decimal]$value).ToString($format, [cultureinfo]::InvariantCulture) }

$lines = @(
    foreach ($id in 'A','B','C','D') {
        "### $id"
        ''
        '| P | Compression / power / other | EBIT / margin | Interest / cash tax | Book / owner net | D&A / capex | Change WC / other investment | Net borrowing | Owner CF | PV |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $operating | Where-Object ID -eq $id) {
            $cells = @(
                $row.Period
                "$(Number $row.Compression) / $(Number $row.Power) / $(Number $row.Other)"
                "$(Number $row.EBIT) / $(Number $row.Margin '0.0%')"
                "$(Number $row.Interest) / $(Number $row.CashTax)"
                "$(Number $row.BookNet) / $(Number $row.OwnerNet)"
                "$(Number $row.DA) / $(Number $row.Capex)"
                "$(Number $row.WCInvestment) / $(Number $row.OtherInvestment)"
                (Number $row.Borrowing)
                (Number $row.OwnerCash)
                (Number $row.PVCash)
            )
            '| ' + ($cells -join ' | ') + ' |'
        }
        ''
    }
    '### Balance sheet'
    ''
    '| P | A assets / debt / equity | B assets / debt / equity | C assets / debt / equity | D assets / debt / equity |'
    '|---:|---:|---:|---:|---:|'
    foreach ($period in 1..10) {
        $cells = @($period) + @(foreach ($row in $operating | Where-Object Period -eq $period) {
            "$(Number $row.Assets) / $(Number $row.Debt) / $(Number $row.Equity)"
        })
        '| ' + ($cells -join ' | ') + ' |'
    }
    ''
    '### Terminal and present values'
    ''
    '| ID | Terminal sales / EBIT / NOPAT | Interest / net income | Net investment / borrowing | Owner CF / terminal value | PV periods / perpetuity / finite tax | Equity |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($v in $terminal | Where-Object ID -ne 'E') {
        "| $($v.ID) | $(Number $v.TerminalSales) / $(Number $v.TerminalEBIT) / $(Number $v.NOPAT) | $(Number $v.TerminalInterest) / $(Number $v.TerminalNet) | $(Number $v.TerminalInvestment) / $(Number $v.TerminalBorrowing) | $(Number $v.TerminalCash) / $(Number $v.TerminalValue) | $(Number $v.PvCash) / $(Number $v.PvTerminal) / $(Number $v.PvTailTaxShield) | $(Number $v.EquityValue) |"
    }
    ''
    '### Sensitivities and outcome values'
    ''
    '| ID | Probability | Base | Raw | -100bp | +100bp | No borrowing | No fade |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($v in $valuations) {
        $cells = @($v.ID,$v.Probability) + @('Base','Raw','Minus100','Plus100','NoBorrowing','NoFade' | ForEach-Object { Number $v.$_ '0.00' })
        '| ' + ($cells -join ' | ') + ' |'
    }
    ''
    '### Ranked screening values'
    ''
    '| Input | Low assumption value per share | High assumption value per share |'
    '|---|---:|---:|'
    foreach ($v in $screen) { "| $($v.Name) | $(Number $v.ValueLow '0.00') | $(Number $v.ValueHigh '0.00') |" }
)
$lines | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '02-model-schedules.md')
$lines
