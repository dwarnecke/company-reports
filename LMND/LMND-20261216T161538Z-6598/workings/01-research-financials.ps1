param([switch]$WriteTable)

$ErrorActionPreference = 'Stop'
$records = @(
    @{ Name = 'FY2025'; Revenue = 737.9d; Expense = 898.8d; Net = -165.5d; Interest = 17.3d; Investment = 37.8d; Earned = 536.3d; Ceding = 122.7d; OtherRevenue = 41.1d; DA = 15.2d; Capex = 9.4d; SBC = 61.3d; CFO = -16.5d; WC = @(-123.2d,17.0d,105.7d,0.1d,-8.2d,5.0d,122.0d,-4.0d,-50.1d,-27.4d,0.1d,21.5d) }
    @{ Name = 'FY2024'; Revenue = 526.5d; Expense = 730.4d; Net = -202.2d; Interest = 6.2d; Investment = 34.0d; Earned = 370.6d; Ceding = 91.1d; OtherRevenue = 30.8d; DA = 20.0d; Capex = 9.4d; SBC = 64.5d; CFO = -11.4d; WC = @(-90.2d,-32.0d,-57.3d,-3.4d,21.2d,35.8d,101.3d,3.9d,90.8d,24.2d,0.6d,6.2d) }
    @{ Name = 'FY2023'; Revenue = 429.8d; Expense = 659.6d; Net = -236.9d; Interest = 0.4d; Investment = 24.7d; Earned = 315.2d; Ceding = 69.8d; OtherRevenue = 20.1d; DA = 20.0d; Capex = 9.2d; SBC = 59.9d; CFO = -119.1d; WC = @(-50.5d,18.4d,-31.8d,-1.9d,8.9d,6.1d,65.7d,-0.5d,-7.2d,1.7d,4.8d,15.0d) }
    @{ Name = '9M2026'; Revenue = 888.5d; Expense = 1008.1d; Net = -122.9d; Interest = 21.3d; Investment = 29.8d; Earned = 759.4d; Ceding = 61.4d; OtherRevenue = 37.9d; DA = 7.7d; Capex = 13.5d; SBC = 68.9d; CFO = 3.3d; WC = @(-181.0d,32.2d,29.2d,-6.3d,5.2d,18.1d,171.2d,0.5d,-43.7d,-8.0d,11.1d,2.5d) }
    @{ Name = '9M2025'; Revenue = 509.8d; Expense = 650.1d; Net = -143.8d; Interest = 11.9d; Investment = 28.6d; Earned = 356.8d; Ceding = 89.5d; OtherRevenue = 34.9d; DA = 12.6d; Capex = 6.3d; SBC = 42.8d; CFO = -37.2d; WC = @(-108.2d,2.7d,50.2d,-1.3d,3.6d,14.0d,112.9d,0.6d,-17.1d,-15.6d,-4.8d,6.8d) }
)
$software = @('Unquantified', '42.4', '33.0', '23.9')
$rows = [ordered]@{
    Revenue = 'GAAP revenue'; Earned = 'Net earned premium'; Ceding = 'Ceding commission income'; Investment = 'Net investment income'; OtherRevenue = 'Commission and other income'; Operating = 'Operating income proxy before financing interest'; Pretax = 'Filed presentation, pretax loss'; Net = 'GAAP net income (loss)'; DA = 'D&A'; Capex = 'Cash capital expenditures'; WCInvestment = 'Operating working-capital investment'; SBC = 'Expensed SBC'; Interest = 'Financing interest'; CFO = 'GAAP operating cash flow'; CashAfterCapex = 'Operating cash flow less capex'; Software = 'Capitalized internal-use software, filing disclosure'; Acquisitions = 'Separate acquisitions / purchased intangible cash outlays disclosed'
}

$check = 100d * 1.1d * 1.1d
if ($check -ne 121d -or $check -isnot [decimal]) { throw 'Decimal check failed' }
foreach ($record in $records) {
    $record.Pretax = $record.Revenue - $record.Expense
    $record.Operating = $record.Pretax + $record.Interest
    $record.WCInvestment = 0d
    foreach ($movement in $record.WC) { $record.WCInvestment -= $movement }
    $record.CashAfterCapex = $record.CFO - $record.Capex
}
$table = @(
    '| Line ($m) | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
    '|---|---:|---:|---:|---:|'
    foreach ($key in $rows.Keys) {
        if ($key -eq 'Software') { $values = $software }
        elseif ($key -eq 'Acquisitions') { $values = @('0','0','0','0') }
        else {
            $ttm = $records[0][$key] + $records[3][$key] - $records[4][$key]
            $values = @($ttm, $records[0][$key], $records[1][$key], $records[2][$key]) | ForEach-Object { $_.ToString('0.0', [cultureinfo]::InvariantCulture) }
        }
        '| ' + $rows[$key] + ' | ' + ($values -join ' | ') + ' |'
    }
)
if ($WriteTable) { $table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-financials.md') -Encoding UTF8 }
$table
