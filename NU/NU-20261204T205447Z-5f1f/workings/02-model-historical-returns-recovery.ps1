# USD billions. Nu FY2025 20-F balance sheet, profit and Note 24; FY2025 release
# holding-company capital; Q3 2026 6-K Notes 13, 14, 19, 29 and 30.
$fy24Equity = [decimal]7.647076
$fy25Equity = [decimal]11.321562
$fy24FinancialBills = [decimal]1.178603
$fy25FinancialBills = [decimal]2.529590
$fy25Excess = [decimal]2.000
$fy25OperatingIncomeAsReportedBasis = [decimal]3.872108
$fy25BillInterest = [decimal]0.255926
$fy25TaxExpense = [decimal]0.996747
$fy25Pretax = [decimal]3.868419
$parentDollarYield = [decimal]0.045
$fy24ExcessRange = @([decimal]0, [decimal]2.0)
$q3Assets = [decimal]87.428575
$q3Liabilities = [decimal]73.083638
$q3Nci = [decimal]0.002313
$q3NetCredit = [decimal]34.570951
$q3Dta = [decimal]3.345530
$q3IntangiblesGoodwill = [decimal]1.221478
$creditRunoffHaircut = [decimal]0.30
$securitiesExecution = [decimal]0.90
$resolutionCosts = [decimal]0.45
$shares = [decimal]4.898519048

foreach ($fy24Excess in $fy24ExcessRange) {
    $base = ($fy24Equity + $fy24FinancialBills - $fy24Excess + $fy25Equity +
        $fy25FinancialBills - $fy25Excess) / [decimal]2
    $nopat = ($fy25OperatingIncomeAsReportedBasis+$fy25BillInterest-
        ($fy24Excess+$fy25Excess)/[decimal]2*$parentDollarYield) *
        ([decimal]1-$fy25TaxExpense/$fy25Pretax)
    'FY2025 beginning excess {0:F2}, average operating invested capital {1:F3}, NOPAT {2:F3}, approximate return {3:P2}' -f $fy24Excess,$base,$nopat,($nopat/$base)
}
$creditHaircut = $q3NetCredit*$creditRunoffHaircut
$residual = $q3Assets - $q3Liabilities - $q3Nci - $creditHaircut - $q3Dta -
    $q3IntangiblesGoodwill - $securitiesExecution - $resolutionCosts
'Resolution net credit haircut {0:F3}; raw residual {1:F3}; raw per share {2:F3}; floor {3:F3}' -f $creditHaircut,$residual,($residual/$shares),([math]::Max($residual,[decimal]0)/$shares)

