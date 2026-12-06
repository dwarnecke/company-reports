$ErrorActionPreference = 'Stop'
$culture = [System.Globalization.CultureInfo]::InvariantCulture

function Show-Values($Values) {
    $display = foreach ($item in $Values) {
        [decimal]::Parse($item, $culture).ToString('0.0', $culture)
    }
    return $display -join ' / '
}

$tables = foreach ($id in 'A','B','C','D','E') {
    $rows = Import-Csv (Join-Path $PSScriptRoot "02-model-outcome-$id.csv")
    "### $id"
    ''
    '| P | Users / net price | Incretin / legacy / onc. / imm. / neuro. / other | Revenue | COGS / R&D / SG&A / other cost | EBIT % | Interest / tax | Net income |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        $units = Show-Values @($row.Users, $row.NetPrice)
        $sales = Show-Values @($row.Incretin, $row.Legacy, $row.Oncology, $row.Immunology, $row.Neuroscience, $row.Other)
        $costs = Show-Values @($row.COGS, $row.InternalRD, $row.Selling, $row.RiskCost)
        $margin = Show-Values @([decimal]$row.Margin * 100)
        $charges = Show-Values @($row.Interest, $row.Taxes)
        "| $($row.Period) | $units | $sales | $(Show-Values $row.Revenue) | $costs | $margin | $charges | $(Show-Values $row.NetIncome) |"
    }
    ''
    '| P | D&A / capex / change in WC / external | Borrowing | Owner cash | PV | PP&E and software / IP / WC | Capital | Debt / operating equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        $cashCosts = Show-Values @($row.DA, $row.Capex, $row.DeltaWC, $row.External)
        $assets = Show-Values @($row.PlantSoftware, $row.IntangibleIP, $row.WorkingCapital)
        $funding = Show-Values @($row.DebtClose, $row.OperatingEquity)
        "| $($row.Period) | $cashCosts | $(Show-Values $row.NetBorrowing) | $(Show-Values $row.OwnerCF) | $(Show-Values $row.PV) | $assets | $(Show-Values $row.Capital) | $funding |"
    }
    ''
}
$tables | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
Write-Output 'Wrote 02-model-schedules.md.'
