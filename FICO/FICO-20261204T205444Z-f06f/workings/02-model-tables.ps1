$ErrorActionPreference = 'Stop'

function Format-Millions([object[]]$Numbers) {
    ($Numbers | ForEach-Object { '{0:0}' -f [decimal]$_ }) -join '/'
}

$table = foreach ($id in 'A','B','C','D') {
    $schedule = Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    "### $id"
    ''
    '| P | Revenue M/O/C/S | Total | Costs Sc/Sw/Corp/SBC | EBIT % | I/T/NI | D/K/W/X | B/FCFE/PV | WC/PPE/Com/Lease | IC/Debt/Equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $schedule) {
        $revenue = Format-Millions @($row.Mortgage,$row.B2B,$row.B2C,$row.Software)
        $costs = Format-Millions @($row.ScoresCost,$row.SoftwareCost,$row.Corporate,$row.SBC)
        $income = Format-Millions @($row.Interest,$row.Tax,$row.NetIncome)
        $investment = Format-Millions @($row.Da,$row.Capex,$row.DeltaWC,$row.OtherReinvest)
        $cash = Format-Millions @($row.NetBorrow,$row.Owner,$row.PV)
        $assets = Format-Millions @($row.WC,$row.PPE,$row.Commissions,$row.LeaseNet)
        $capital = Format-Millions @($row.InvestedCapital,$row.Debt,$row.Equity)
        '| {0} | {1} | {2:0} | {3} | {4:P1} | {5} | {6} | {7} | {8} | {9} |' -f $row.P,$revenue,([decimal]$row.Revenue),$costs,([decimal]$row.Margin),$income,$investment,$cash,$assets,$capital
    }
    ''
    $last = $schedule[-1]
    $cycle = if ([int]$last.P -eq 20) { $schedule | Where-Object { [int]$_.P -ge 13 } } else { $schedule | Where-Object { [int]$_.P -ge 5 } }
    $cycleSales = [decimal]0; $cycleEbit = [decimal]0; $cycleCapex = [decimal]0
    foreach ($row in $cycle) {
        $cycleSales += [decimal]$row.Revenue
        $cycleEbit += [decimal]$row.EBIT
        $cycleCapex += [decimal]$row.Capex
    }
    'P5 {0:N2}; P10 {1:N2}; last growth {2:P3}; last capex/sales {3:P3}; cycle EBIT margin {4:P3}; cycle capex/sales {5:P3}.' -f ([decimal]$schedule[4].Revenue),([decimal]$schedule[9].Revenue),([decimal]$last.Growth),([decimal]$last.Capex/[decimal]$last.Revenue),($cycleEbit/$cycleSales),($cycleCapex/$cycleSales)
    ''
}
$table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-tables.md') -Encoding UTF8
$table
