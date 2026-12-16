$ErrorActionPreference = 'Stop'
$forecasts = Import-Csv "$PSScriptRoot/02-model-schedules.csv"
$terminals = Import-Csv "$PSScriptRoot/02-model-terminal.csv"
$values = Import-Csv "$PSScriptRoot/02-model-values.csv"
$e = $values | Where-Object ID -eq E

function Line($items) {
    '| ' + ($items -join ' | ') + ' |'
}
function Amount($number, [string]$format = 'N1') {
    ([decimal]$number).ToString($format,[Globalization.CultureInfo]::InvariantCulture)
}

$lines = foreach ($id in @('A','B','C','D')) {
    "### $id"
    ''
    '| P | Dedicated | One-Way | Logistics | Fuel + other | Sales | EBIT | EBIT % | Interest | Tax | NI | CF to common |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    $items = $forecasts | Where-Object ID -eq $id
    foreach ($row in $items) {
        Line @($row.P,(Amount $row.Dedicated),(Amount $row.OneWay),(Amount $row.Logistics),(Amount ([decimal]$row.Fuel+[decimal]$row.Other)),(Amount $row.Revenue),(Amount $row.EBIT),(Amount $row.Margin 'P2'),(Amount $row.Interest),(Amount $row.Taxes),(Amount $row.NI),(Amount $row.Owner))
    }
    ''
    '| P | D&A | Capex | Change WC | Deal inv. | Borrow | Claim pay | PV owner CF | End fleet | End net WC | End other op net | End finance debt | End claims | End book equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $items) {
        $other = [decimal]$row.OtherNetOperating+[decimal]$row.LeaseROU-[decimal]$row.OperatingLeaseLiability
        Line @($row.P,(Amount $row.DA),(Amount $row.Capex),(Amount $row.NWCInvestment),(Amount $row.AcquisitionInvestment),(Amount $row.Borrow),(Amount $row.OtherPayments),(Amount $row.PV),(Amount $row.Fleet),(Amount $row.NWC),(Amount $other),(Amount $row.FinancingDebt),(Amount $row.FinancingClaims),(Amount $row.Equity))
    }
    ''
}
$lines += '### Terminal and value bridge','', '| ID | P10 growth | Terminal sales | Terminal EBIT | Terminal NOPAT | Terminal NI | Terminal net investment | Terminal borrowing | Terminal owner CF | Terminal value | PV terminal | PV periods | Added assets | Raw $/share | Floored $/share |','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$lines += foreach ($t in $terminals) {
    $v = $values | Where-Object ID -eq $t.ID
    $last = $forecasts | Where-Object { $_.ID -eq $t.ID -and $_.P -eq '10' }
    Line @($t.ID,(Amount $last.Growth 'P2'),(Amount $t.Revenue),(Amount $t.EBIT),(Amount $t.NOPAT),(Amount $t.NetIncome),(Amount $t.NetInvestment),(Amount $t.Borrow),(Amount $t.Owner),(Amount $t.TerminalValue),(Amount $v.PVTerminal),(Amount $v.PVPeriods),(Amount $v.Excess),(Amount $v.Raw 'N2'),(Amount $v.Value 'N2'))
}
$lines += '',('E proceeds {0}, claims {1}, unfloored residual {2}.' -f (Amount $e.Receipts),(Amount $e.Obligations),(Amount $e.Recovery))
$lines | Set-Content -LiteralPath "$PSScriptRoot/02-model-tables.md" -Encoding UTF8
$lines
