$ErrorActionPreference = 'Stop'

function Number($Value, [int]$Places = 1) {
    return ([decimal]$Value).ToString("F$Places", [cultureinfo]::InvariantCulture)
}

$report = @()
foreach ($id in @('A','B','C','E')) {
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv"))
    $report += "### $id", '', '| P | GEP | Revenue | Op. % | NI | D&A | Capex | WC investment | Other investment | Borrowing | Owner CF | Assets / op. liabilities / debt / equity |', '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|:--|'
    foreach ($row in $rows) {
        $values = @($row.P,(Number $row.GEP 0),(Number $row.Revenue 0),(Number ([decimal]$row.Margin * 100) 1))
        foreach ($field in @('NetIncome','DA','Capex','WCInvestment','OtherInvestment','Borrowing','OwnerCF')) { $values += Number $row.$field 1 }
        $balance = @()
        foreach ($field in @('Assets','OperatingLiabilities','Debt','Equity')) { $balance += Number $row.$field 0 }
        $values += $balance -join ' / '
        $report += '| ' + ($values -join ' | ') + ' |'
    }
    $report += ''
    $report += '| P | Property/pet/auto/Europe/other GEP | Ceded | Ceding comm. | Fees | Portfolio yield | Net loss & LAE | Other ins. | Marketing | Tech + admin | SBC | Interest | Tax |', '|--:|:--|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
    foreach ($row in ($rows | Where-Object { [int]$_.P -in @(1,5,10,20) })) {
        $products = @()
        foreach ($field in @('HomeGEP','PetGEP','AutoGEP','EuropeGEP','OtherGEP')) { $products += Number $row.$field 0 }
        $values = @($row.P, ($products -join ' / '))
        foreach ($field in @('Ceded','CedingCommission','Fees','YieldIncome','LossLAE','OtherInsurance','Marketing')) { $values += Number $row.$field 0 }
        $values += Number ([decimal]$row.Technology + [decimal]$row.GAndA) 0
        foreach ($field in @('SBC','Interest','Tax')) { $values += Number $row.$field 0 }
        $report += '| ' + ($values -join ' | ') + ' |'
    }
    $report += ''
}

$report | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
$report
