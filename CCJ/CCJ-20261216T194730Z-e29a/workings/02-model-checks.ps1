
$ErrorActionPreference='Stop'
Set-Location -LiteralPath $PSScriptRoot
$rows=Import-Csv -LiteralPath '02-model-annual.csv'
$results=Import-Csv -LiteralPath '02-model-values.csv'
$base=Import-Csv -LiteralPath '02-model-values-before.csv'
$range=Import-Csv -LiteralPath '02-model-range-screen.csv'
foreach($row in $rows) {
    $noa=[decimal]$row.NOA
    $debt=[decimal]$row.Debt
    $equity=[decimal]$row.Equity
    $flow=[decimal]$row.NI+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.DeltaWC-[decimal]$row.OtherInvestment+[decimal]$row.Borrow
    if([math]::Abs($noa-$debt-$equity)-gt [decimal]0.000001 -or [math]::Abs($flow-[decimal]$row.OCF)-gt [decimal]0.000001) {
        throw "Cash or balance identity failed for $($row.ID) period $($row.P)"
    }
}
if ($rows.Count -ne 110 -or $results.Count -ne 12 -or $range.Count -ne 22) { throw 'An output is incomplete' }
$summary=@(
    'All 110 annual balance and owner cash identities checked unrounded'
    foreach ($key in @('Value','Unfloored','Minus100','Plus100','NoBorrow','PreFade')) {
        $sum=[decimal]0
        foreach ($item in $results) { $sum += [decimal]$item.P*[decimal]$item.$key }
        "$key $($sum.ToString('F6'))"
    }
    'A operating drivers by period'
    foreach ($row in $rows | Where-Object ID -eq 'A') {
        $cols=@('Own','InkPounds','Third','FuelUnits','FuelPrice','UraniumCashCost','FuelCashCost','UraniumEBIT','FuelEBIT','Corporate','PEBIT','WEBIT','ParentInterest','WestInterest','ParentTax','WestTax','PDa','WDa','PCap','WCap','PWC','WWC','PPEDebit','OtherNetOperating')
        "$($row.P) "+(($cols | ForEach-Object { ([decimal]$row.$_).ToString('F1') }) -join '/')
    }
    'P1 income bridge variants'
    foreach ($row in $rows | Where-Object { $_.P -eq 1 -and $_.ID -in @('A','G','K') }) {
        $cols=@('Uranium','Fuel','ParentRevenue','PEBIT','WEBIT','ParentInterest','WestInterest','ParentTax','WestTax','Inkai','ParentNI','WestNI','OCF')
        "$($row.ID) "+(($cols | ForEach-Object { ([decimal]$row.$_).ToString('F2') }) -join '/')
    }
)
$summary | Set-Content -LiteralPath '02-model-checks.md' -Encoding utf8
$summary

