param([switch]$Save)

$ErrorActionPreference = 'Stop'
$culture = [System.Globalization.CultureInfo]::InvariantCulture

function Format-Fields($Row, [string[]]$Fields, [string]$Format = '0') {
    ($Fields | ForEach-Object { ([decimal]$Row.$_).ToString($Format, $culture) }) -join '/'
}

$lines = foreach ($id in 'A','B','C') {
    $rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    "### $id"
    ''
    '| P | Store/direct/international/wholesale | Sales | Growth | Product/occupancy/selling/marketing/G&A/SBC | EBIT | Margin | Interest/tax | Net income |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        $channels = Format-Fields $row Stores,Direct,International,Wholesale
        $costs = Format-Fields $row Product,Occupancy,Selling,Marketing,GAndA,SBC
        $interestTax = Format-Fields $row Interest,Tax
        $growth = (100 * [decimal]$row.Growth).ToString('0.00', $culture)
        $margin = (100 * [decimal]$row.Margin).ToString('0.00', $culture)
        '| {0} | {1} | {2:F0} | {3}% | {4} | {5:F0} | {6}% | {7} | {8:F0} |' -f $row.Year,$channels,[decimal]$row.Sales,$growth,$costs,[decimal]$row.EBIT,$margin,$interestTax,[decimal]$row.NetIncome
    }
    ''
    '| P | D&A/capex | ΔWC/other investment | Net borrowing | Owner cash flow/PV | AR/stock/prepaids | AP/accrued | PPE | ROU/lease | DTA | Assets/operating liabilities/funded debt/common equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        $capex = Format-Fields $row DA,Capex
        $wc = Format-Fields $row DeltaWC,OtherInvestment '0.0'
        $owner = Format-Fields $row FCFE,PV
        $currentAssets = Format-Fields $row AR,Inventory,Prepaid
        $currentLiabilities = Format-Fields $row AP,Accrued
        $lease = Format-Fields $row ROU,OperatingLease
        $balance = Format-Fields $row Assets,OpLiabilities,Debt,Equity
        '| {0} | {1} | {2} | {3:F1} | {4} | {5} | {6} | {7:F0} | {8} | {9:F0} | {10} |' -f $row.Year,$capex,$wc,[decimal]$row.Borrowing,$owner,$currentAssets,$currentLiabilities,[decimal]$row.PPE,$lease,[decimal]$row.DTA,$balance
    }
    ''
}

if ($Save) {
    $lines | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-tables.md')
}
$lines
