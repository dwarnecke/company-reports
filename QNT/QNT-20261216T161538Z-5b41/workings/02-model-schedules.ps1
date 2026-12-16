$ErrorActionPreference = 'Stop'

$dcfOutput = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Detailed -Ranges
$dataLines = @($dcfOutput | Where-Object { $_ -match '^"[A-D]","\d+"' })
$header = $dcfOutput | Where-Object { $_ -match '^"ID","Period"' } | Select-Object -First 1
$rows = @($header) + $dataLines | ConvertFrom-Csv
if (@($rows).Count -ne 60) { throw 'Expected 60 annual forecast rows' }

function Format-Cells($row, [string[]] $properties) {
    $formatted = foreach ($property in $properties) { '{0:F1}' -f ([decimal]$row.$property) }
    return $formatted -join '/'
}

$plans = @('A','B','C','D')
foreach ($id in $plans) {
    Write-Output "### $id annual schedules"
    Write-Output ''
    Write-Output '| P | Revenue and streams | Operating costs | EBIT and margin | Interest/tax/NI | Capex/WC/other/borrowing | Owner CF/PV | Closing operating balances | Debt/equity |'
    Write-Output '|--:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in ($rows | Where-Object ID -EQ $id)) {
        $revenue = '{0:F1} ({1})' -f ([decimal]$row.Revenue),(Format-Cells $row @('Hardware','Committed','Usage','Research','Support'))
        $cost = Format-Cells $row @('Direct','RD','Sales','Admin','SBC','DA')
        $margin = '{0:F1} ({1:P1})' -f ([decimal]$row.EBIT),([decimal]$row.Margin)
        $income = Format-Cells $row @('Interest','Tax','NI')
        $investment = Format-Cells $row @('Capex','WCInvestment','OtherInvestment','Borrow')
        $owner = Format-Cells $row @('OwnerCF','PV')
        $balance = Format-Cells $row @('NetWC','Ppe','Intangibles','CustomerLease','OtherAssets')
        $capital = Format-Cells $row @('Debt','Equity')
        Write-Output ('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} |' -f $row.Period,$revenue,$cost,$margin,$income,$investment,$owner,$balance,$capital)
    }
    Write-Output ''
}
