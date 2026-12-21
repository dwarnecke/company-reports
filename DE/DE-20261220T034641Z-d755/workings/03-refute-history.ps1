$ErrorActionPreference = 'Stop'
# Deere FY23 Form 10-K supplemental balance sheets, consolidated statements and Notes 12/27.
$equity = @(20.265,21.789)
$generalDebt = @((12.592+33.596),(17.939+38.477))
$equipmentLiquidAssets = @((3.767+.061),(5.720+.104))
$securedDebt = @(5.711,6.995)
$securedCoupon = @(.028,.047)
$minCash = 3.0
$fy23Pretax = 13.019
$fy23Interest = 2.453
$fy23PensionNonservice = .286
$fy23CorporateInterest = .559
$taxRate = .24
$averageCapital = (($equity[0]+$generalDebt[0]-($equipmentLiquidAssets[0]-$minCash))+($equity[1]+$generalDebt[1]-($equipmentLiquidAssets[1]-$minCash)))/2
$matchedInterest = ($securedDebt[0]*$securedCoupon[0]+$securedDebt[1]*$securedCoupon[1])/2
$nopat = ($fy23Pretax+$fy23Interest-$matchedInterest-$fy23PensionNonservice-$fy23CorporateInterest)*(1-$taxRate)
"FY2023 NOPAT $nopat; average operating capital $averageCapital; adjusted ROIC $($nopat/$averageCapital)"

$startPortfolio = 49.241+7.517
$rows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-audit-annual.csv')
foreach ($id in @('A','B','C','D','E')) {
    $path = @($rows | Where-Object ID -eq $id)
    $equipmentSales6 = [double]$path[5].PPA+[double]$path[5].SAT+[double]$path[5].CF
    $equipmentSales8 = [double]$path[7].PPA+[double]$path[7].SAT+[double]$path[7].CF
    $period1Portfolio = [double]$path[0].FinanceLoans+[double]$path[0].FinanceLeases
    $maxCapitalMismatch = ($path | ForEach-Object { [math]::Abs([double]$_.Capital-[double]$_.Debt-[double]$_.Equity) } | Measure-Object -Maximum).Maximum
    [pscustomobject]@{ID=$id; EquipmentRevenueDownturn=($equipmentSales8/$equipmentSales6-1); PPARevenueDownturn=([double]$path[7].PPA/[double]$path[5].PPA-1); P10Growth=([double]$path[9].Revenue/[double]$path[8].Revenue-1); P1PortfolioGrowth=($period1Portfolio/$startPortfolio-1); MaxCapitalMismatch=$maxCapitalMismatch}
}
