param([ValidateSet('Compact','Details','Files')] [string]$Mode = 'Compact')
$ErrorActionPreference = 'Stop'
$model = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Mode Data -Final

function Format-Amounts([decimal[]]$amounts, [int]$places = 0) {
    $pattern = 'F' + $places
    return (($amounts | ForEach-Object { $_.ToString($pattern, [Globalization.CultureInfo]::InvariantCulture) }) -join '/')
}

function Write-ModelSummary {
    'r={0:P2}, g={1:P2}, L={2:P5}, diluted shares={3:N6}m, weighted=${4:N4}' -f $model.Rate,$model.Growth,$model.L,$model.Shares,$model.Weighted
    ''
    '| ID | Probability | Unfloored | Floored | PV owner flows $m | PV terminal $m | P11 sales | P11 EBIT | P11 NOPAT | P11 NI | P11 investment | P11 debt funding | P11 owner flow |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($outcome in $model.Outcomes) {
        if ($outcome.ID -eq 'G') {
            '| {0} | {1:F2} | {2:F2} | {3:F2} | - | - | - | - | - | - | - | - | - |' -f $outcome.ID,$outcome.Prob,$outcome.Raw,$outcome.Value
            continue
        }
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F0} | {5:F0} | {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} | {11:F0} | {12:F0} |' -f
            $outcome.ID,$outcome.Prob,$outcome.Raw,$outcome.Value,$outcome.PVFlow,$outcome.PVTerminal,$outcome.TSales,
            $outcome.TEBIT,$outcome.TNOPAT,$outcome.TNI,$outcome.TInvestment,$outcome.TBorrow,$outcome.TFlow
    }
    ''
    '| ID | Minus 100 bp | Plus 100 bp | Without new borrowing | Pre-fade ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($row in $model.Sensitivities) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $row.ID,$row.Minus100,$row.Plus100,$row.NoNewBorrowing,$row.PreFadeRatios
    }
    ''
    '| ID | Real P5 / P10 sales $m | P10 sales growth | P10 EBIT margin | P10 net investment to common | P11 R | P11 invested NOPAT |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach ($outcome in $model.Outcomes | Where-Object ID -Ne 'G') {
        $row = $outcome.Rows[9]
        '| {0} | {1} | {2:P1} | {3:P1} | {4:F0} | {5:P2} | {6:P2} |' -f $outcome.ID,
            (Format-Amounts @($outcome.Rows[4].RealSales,$row.RealSales)),($row.Sales/$outcome.Rows[8].Sales-1),
            ($row.EBIT/$row.Sales),($row.Capex-$row.DA+$row.WCInv+$row.Other),$outcome.R,$outcome.TReinvestmentRate
    }
}

function Write-CompactSchedules {
    foreach ($outcome in $model.Outcomes | Where-Object ID -Ne 'G') {
        ''
        '### {0} {1}' -f $outcome.ID,$outcome.Name
        ''
        '| P | Oil/gas/wells | Net sales/mid gross/elim. | Up/mid/corp EBIT | Hedge/int/tax/NCI | NI | DD&A/capex/WC/other/borrow | Cash/PV | Op assets/debt/equity |'
        '|--:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $outcome.Rows) {
            '| {0} | {1} | {2} | {3} | {4} | {5:F0} | {6} | {7} | {8} |' -f $row.P,
                (Format-Amounts @($row.Oil,$row.Gas,($row.OilWells+$row.GasWells))),
                (Format-Amounts @($row.Sales,$row.MidSales,$row.Elim)),
                (Format-Amounts @($row.UpEBIT,$row.MidEBIT,$row.CorpEBIT)),
                (Format-Amounts @($row.Hedge,$row.Interest,$row.CashTax,$row.MinorityNI)),$row.NI,
                (Format-Amounts @($row.DA,$row.Capex,$row.WCInv,$row.Other,$row.Borrow)),
                (Format-Amounts @($row.Flow,$row.PV)),
                (Format-Amounts @($row.Assets,($row.ParentDebt+$row.JVDebt),($row.ParentEquity+$row.MinorityEquity)))
        }
    }
}

if ($Mode -eq 'Compact') { Write-CompactSchedules; return }
if ($Mode -eq 'Details') { Write-ModelSummary; return }

$model.Outcomes | ForEach-Object { $_.Rows } |
    Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-forecast.csv')
@('# MTDR valuation and schedules', '', 'USD millions, except rates and prices. See model report for basis and definitions.', '',
    (Write-ModelSummary), (Write-CompactSchedules)) |
    Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
Write-ModelSummary
