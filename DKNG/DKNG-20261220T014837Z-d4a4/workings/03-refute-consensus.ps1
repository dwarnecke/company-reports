$ErrorActionPreference = 'Stop'

# MarketScreener DraftKings finances, December 19, 2026 snapshot, projected
# annual and quarterly income statements. USD millions. EPS below is GAAP-derived.
$consensusFiscal = @{
    2026 = @{ Sales=6455.0; Net= -466.4; Q4Sales=2029.0; Q4Net=49.1 }
    2027 = @{ Sales=7547.0; Net=197.9; Q4Sales=2411.0; Q4Net=352.3 }
    2028 = @{ Sales=8453.0; Net=569.6; FirstThreeSales=@(2007.0,1873.0,1931.0); FirstThreeNet=@(127.7,130.9,3.312) }
}
$valuationDate = [datetime]'2026-12-19'
$shares = 545.378090
$q4Days = 92
$quarterStub = (($valuationDate.AddDays(12)-$valuationDate).Days/$q4Days)
$consensusFiscal[2028].Q4Sales = $consensusFiscal[2028].Sales - ($consensusFiscal[2028].FirstThreeSales | Measure-Object -Sum).Sum
$consensusFiscal[2028].Q4Net = $consensusFiscal[2028].Net - ($consensusFiscal[2028].FirstThreeNet | Measure-Object -Sum).Sum
$records = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv'))
$survivors = @($records | Where-Object ID -ne 'R')
$survivorMass = ($survivors | ForEach-Object { [double]$_.P } | Measure-Object -Sum).Sum
$mostLikely = $survivors | Sort-Object { [double]$_.P } -Descending | Select-Object -First 1

$table = foreach ($period in 1,2) {
    $fiscalYear = $valuationDate.Year+$period
    $current = $consensusFiscal[$fiscalYear]
    $prior = $consensusFiscal[$fiscalYear-1]
    $sales = $current.Sales+$quarterStub*($prior.Q4Sales-$current.Q4Sales)
    $net = $current.Net+$quarterStub*($prior.Q4Net-$current.Q4Net)
    [pscustomobject][ordered]@{ Period=$period; Series='Street consensus rebased'; Revenue=$sales; NetIncome=$net; EPS=$net/$shares }
    $salesField = "P${period}Sales"
    $incomeField = "P${period}Income"
    $modelSales = ($survivors | ForEach-Object { [double]$_.P*[double]$_.$salesField } | Measure-Object -Sum).Sum/$survivorMass
    $modelNet = ($survivors | ForEach-Object { [double]$_.P*[double]$_.$incomeField } | Measure-Object -Sum).Sum/$survivorMass
    [pscustomobject][ordered]@{ Period=$period; Series='Weighted model, conditional on going concern'; Revenue=$modelSales; NetIncome=$modelNet; EPS=$modelNet/$shares }
    [pscustomobject][ordered]@{ Period=$period; Series=$mostLikely.Name; Revenue=[double]$mostLikely.$salesField; NetIncome=[double]$mostLikely.$incomeField; EPS=[double]$mostLikely.$incomeField/$shares }
}
$table | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$table | Format-Table -AutoSize | Out-String -Width 190
$fundingEffect = ($records | ForEach-Object { [double]$_.FundingWeighted } | Measure-Object -Sum).Sum
$precisionEffect = ($records | ForEach-Object { [double]$_.PrecisionWeighted } | Measure-Object -Sum).Sum
$integerExample = [math]::Max(28,33.67)
$doubleExample = [math]::Max(28.0,33.67)
"Funding effect: $fundingEffect; numeric precision effect: $precisionEffect; example numeric floors: $integerExample vs $doubleExample."
