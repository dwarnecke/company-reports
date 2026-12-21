$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$rows = Import-Csv -LiteralPath .\02-model-schedules.csv
$values = Import-Csv -LiteralPath .\02-model-values.csv
$sensitivities = Import-Csv -LiteralPath .\02-model-sensitivities.csv
$evidence = Import-Csv -LiteralPath .\02-model-assumptions.csv

function Format-Decimal($Number, [int]$Places = 2) {
    return ([decimal]$Number).ToString("F$Places", [Globalization.CultureInfo]::InvariantCulture)
}
function Format-Pair($A,$B) {
    return ('{0} / {1}' -f (Format-Decimal $A),(Format-Decimal $B))
}
function Format-Triplet($A,$B,$C) {
    return ('{0} / {1} / {2}' -f (Format-Decimal $A),(Format-Decimal $B),(Format-Decimal $C))
}
$sections = foreach ($id in @('A','B','C','D','E')) {
    "### $id"
    ''
    '| P | Oil / gas | E&P / external midstream | EBIT / common EBIT | Interest / book tax / cash tax | Book NI / cash NI | D&A / capex | Change in WC / other investment | Net borrowing | Owner cash flow | Net operating assets / debt / equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows | Where-Object ID -eq $id) {
        $volume = ('{0} / {1}' -f (Format-Decimal $row.Oil 1), (Format-Decimal $row.Gas 3))
        $upstream = [decimal]$row.OilRevenue + [decimal]$row.GasRevenue
        $midstream = [decimal]$row.ExtFees + [decimal]$row.MerchantSales
        $fields = @(
            $row.P
            $volume
            (Format-Pair $upstream $midstream)
            (Format-Pair $row.Ebit $row.CommonEbit)
            (Format-Triplet $row.Interest $row.BookTax $row.CashTax)
            (Format-Pair $row.BookNI $row.CashNI)
            (Format-Pair $row.DDA $row.Capex)
            (Format-Pair $row.DeltaWC $row.OtherInvestment)
            (Format-Decimal $row.Borrowing)
            (Format-Decimal $row.FCFE)
            (Format-Triplet $row.OperatingCapital $row.EndDebt $row.Equity)
        )
        '| ' + ($fields -join ' | ') + ' |'
    }
    ''
    $normal = $rows | Where-Object ID -eq $id
    'EBIT margin % by P1-P10: ' + (($normal | ForEach-Object { Format-Decimal ([decimal]$_.Margin*100) 1 }) -join ', ')
    ''
}
$sections | Set-Content -Encoding UTF8 -LiteralPath .\02-model-schedule-tables.md

'Terminal and outcome summaries'
$values | ConvertTo-Csv -NoTypeInformation
'Sensitivities'
$sensitivities | ConvertTo-Csv -NoTypeInformation
'Ranked evidence tests'
$evidence | ConvertTo-Csv -NoTypeInformation
'Opening and bridge checks'
$rows | Where-Object P -in @('1','3','5','10') | Select-Object ID,P,Wells,Woodford,WTI,GasPrice,Hedge,RealRevenue,Margin,OpenDebt,EndDebt,RefinancePaydown,JVEBITDA,TrappedJV,NetInvestment,FCFE | ConvertTo-Csv -NoTypeInformation
'Maximum stored balance deviation'
($rows | ForEach-Object { [Math]::Abs([decimal]$_.BalanceError) } | Measure-Object -Maximum).Maximum
