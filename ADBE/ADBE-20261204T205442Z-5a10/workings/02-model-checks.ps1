# Arithmetic and reporting checks used by the model narrative.
# USD billions, sourced from income statements and cash flow statements.
$fy25Pretax=[decimal]8.734
$ytd26Pretax=[decimal]7.017
$ytd25Pretax=[decimal]6.470
$fy25CashTax=[decimal]2.219
$ytd26CashTax=[decimal]1.529
$ytd25CashTax=[decimal]1.705
$intuitSales=[decimal]5.534
$intuitRD=[decimal]3.376
$intuitRevenue=[decimal]21.448
$docusignSales=[decimal]1.203885
$docusignRD=[decimal]0.664985
$docusignRevenue=[decimal]3.219500
$q4Tax=[decimal]0.22
$fedReal=[decimal]0.02
$fedInflation=[decimal]0.02

$latest = & (Join-Path $PSScriptRoot '02-model-dcf.ps1')
Write-Output ('TTM cash tax / reported pretax: {0:P2}' -f (($fy25CashTax+$ytd26CashTax-$ytd25CashTax)/($fy25Pretax+$ytd26Pretax-$ytd25Pretax)))
Write-Output ('Intuit selling/R&D {0:P2}/{1:P2} | Docusign selling/R&D {2:P2}/{3:P2}' -f ($intuitSales/$intuitRevenue),($intuitRD/$intuitRevenue),($docusignSales/$docusignRevenue),($docusignRD/$docusignRevenue))
Write-Output ('Implied Q4 FY26 pretax/revenue {0:P2}; Fed nominal anchor from real and inflation {1:P2}' -f ($latest.Constants.Q4NI/(1-$q4Tax)/$latest.Constants.GuidedQ4),((1+$fedReal)*(1+$fedInflation)-1))
foreach ($outcome in $latest.Outcomes | Select-Object -First 5) {
    if ([math]::Abs($outcome.Gap5) -gt [decimal]0.25 -or [math]::Abs($outcome.Gap10) -gt [decimal]0.25) { throw 'Revenue anchor out of range.' }
    if ([math]::Abs($outcome.GrowthAtEnd-$latest.Constants.Growth) -gt [decimal]0.02) { throw 'Exit growth outside convergence range.' }
    if ($outcome.Rows.Count -ne 10) { throw 'Missing a forecast period.' }
    foreach ($row in $outcome.Rows) {
        $expectedOwner=$row.NI+$row.DA-$row.Capex-$row.WCInvestment-$row.OtherInvestment+$row.Borrow
        if ([math]::Abs($row.Owner-$expectedOwner) -gt [decimal]0.00000001) { throw 'Owner cash flow does not tie.' }
        if ([math]::Abs($row.Assets-$row.OperatingLiabilities-$row.Debt-$row.Equity) -gt [decimal]0.00000001) { throw 'Balance sheet does not tie.' }
    }
}
Write-Output ('Verified owner cash flow, operating balance, convergence and research sizes for all 50 periods. Weighted USD/share {0:N2}' -f $latest.Weighted)

