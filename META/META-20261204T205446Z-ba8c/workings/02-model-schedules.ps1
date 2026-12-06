$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$result = foreach ($id in 'A','B','C','D','E') {
    "### $id"
    ''
    '| P | FoA / RL sales | Group sales | FoA / RL EBIT | Margin | Interest / tax / pref. | NI | D&A / capex | ΔWC / other | Borrow | Claims / escrow | Owner CF | PP&E / WC / other | Debt / equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    $rows = Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    foreach ($row in $rows) {
        $columns = @(
            $row.Period
            ('{0:F1} / {1:F1}' -f [decimal]$row.FoA,[decimal]$row.RL)
            ('{0:F1}' -f [decimal]$row.Revenue)
            ('{0:F1} / {1:F1}' -f [decimal]$row.FoAEBIT,[decimal]$row.RLEBIT)
            ('{0:P1}' -f [decimal]$row.Margin)
            ('{0:F1} / {1:F1} / {2:F1}' -f [decimal]$row.Interest,[decimal]$row.Tax,[decimal]$row.Preferred)
            ('{0:F1}' -f [decimal]$row.NI)
            ('{0:F1} / {1:F1}' -f [decimal]$row.DA,[decimal]$row.Capex)
            ('{0:F1} / {1:F1}' -f [decimal]$row.WCInvestment,[decimal]$row.OtherInv)
            ('{0:F1}' -f [decimal]$row.NetBorrow)
            ('{0:F1} / {1:F1}' -f [decimal]$row.Legacy,[decimal]$row.Escrow)
            ('{0:F1}' -f [decimal]$row.CF)
            ('{0:F1} / {1:F1} / {2:F1}' -f [decimal]$row.PPE,[decimal]$row.NWC,[decimal]$row.Other)
            ('{0:F1} / {1:F1}' -f [decimal]$row.Debt,[decimal]$row.Equity)
        )
        '| ' + ($columns -join ' | ') + ' |'
    }
    ''
}
$result | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$result
