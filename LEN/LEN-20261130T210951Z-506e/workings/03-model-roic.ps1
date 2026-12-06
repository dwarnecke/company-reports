$ErrorActionPreference = 'Stop'
# USD millions. Dates and inputs from Lennar annual filings and D.R. Horton FY2026 Form 10-K.
$operatingMinimum = [decimal]1200
$historical = [ordered]@{
    FY23 = @{ Equity=[decimal]26701.966; Debt=[decimal]2816.482; Cash=[decimal]6474.497; Listed=[decimal]176.198 }
    FY24 = @{ Equity=[decimal]28021.225; Debt=[decimal]2258.283; Cash=[decimal]4909.664; Listed=[decimal]204.777 }
    FY25 = @{ Equity=[decimal]22140.609; Debt=[decimal]4084.686; Cash=[decimal]3756.305; Listed=[decimal]232.372 }
}
$lennarRatios = [ordered]@{
    FY23 = @{ Pretax=[decimal]5202.304; CashTax=[decimal]1864.941 }
    FY24 = @{ EBITProxy=[decimal]4930.984; Pretax=[decimal]5184.908; CashTax=[decimal]790.476; Tax=[decimal]0.2364 }
    FY25 = @{ EBITProxy=[decimal]2828.768; Pretax=[decimal]2813.863; CashTax=[decimal]988.544; Tax=[decimal]0.2535 }
}
$horton = [ordered]@{
    FY25 = @{ Equity=[decimal]24742.2; Notes=[decimal]5965.5; Warehouse=[decimal]1408.3; Cash=[decimal]2985.4; NI=[decimal]3620.9 }
    FY26 = @{ Equity=[decimal]23714.2; Notes=[decimal]6053.9; Warehouse=[decimal]1372; Cash=[decimal]2060.4; NI=[decimal]2937.4 }
}
if (([decimal]75 / ([decimal]100 * [decimal]2)) -ne [decimal]0.375) { throw 'Decimal ratio check failed.' }

$priorCapital = [decimal]0
foreach ($period in $historical.Keys) {
    $row = $historical[$period]
    $taxData = $lennarRatios[$period]
    $capital = $row.Equity + $row.Debt - ($row.Cash - $operatingMinimum) - $row.Listed
    $historicalROIC = $null
    if ($priorCapital -gt 0) {
        $historicalROIC = $taxData.EBITProxy * (1-$taxData.Tax) / (($capital+$priorCapital)/2)
    }
    [pscustomobject]@{
        Company='Lennar'; Period=$period; EndCapital=$capital; ROIC=$historicalROIC; CashTaxRate=$taxData.CashTax/$taxData.Pretax
    } | Format-List
    $priorCapital = $capital
}
$priorCapital = [decimal]0
foreach ($period in $horton.Keys) {
    $row = $horton[$period]
    $capital = $row.Equity + $row.Notes - $row.Warehouse - ($row.Cash-$operatingMinimum)
    # An after-interest benchmark. Use comparable ending capital in both years.
    [pscustomobject]@{
        Company='D.R. Horton'; Period=$period; EndCapital=$capital; NetIncomeToEndingOperatingCapital=$row.NI/$capital
    } | Format-List
}
