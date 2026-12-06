$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
# USD billions. MarketScreener financial calendar quarterly forecasts and FY2029 annual forecast.
$shares = 1.148748958d
$quarterly = @(
    @{Period='FY27Q2'; Sales=66.696d; Profit=47.414d}
    @{Period='FY27Q3'; Sales=71.140d; Profit=50.994d}
    @{Period='FY27Q4'; Sales=74.928d; Profit=53.210d}
    @{Period='FY28Q1'; Sales=78.740d; Profit=53.572d}
    @{Period='FY28Q2'; Sales=82.335d; Profit=52.651d}
    @{Period='FY28Q3'; Sales=80.354d; Profit=51.959d}
    @{Period='FY28Q4'; Sales=81.187d; Profit=51.358d}
)
$fy29Annual = @{Sales=315.787d; Profit=214.840d}
$sourceNotActual = @{Sales=$fy29Annual.Sales/4d; Profit=$fy29Annual.Profit/4d}
$chosen = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv')
$results = [Collections.Generic.List[object]]::new()
$gapRows = [Collections.Generic.List[object]]::new()
foreach ($p in 1..2) {
    $estSales = 0d
    $estProfit = 0d
    if ($p -eq 1) {
        $reportedPeriods = 0..3
    }
    else {
        $reportedPeriods = 4..6
        $estSales = $sourceNotActual.Sales
        $estProfit = $sourceNotActual.Profit
    }
    foreach ($index in $reportedPeriods) {
        $estSales += $quarterly[$index].Sales
        $estProfit += $quarterly[$index].Profit
    }
    $current = $annual | Where-Object Period -eq $p
    $likely = $current | Where-Object ID -eq 'A'
    $weightedSales = 0d
    $weightedProfit = 0d
    foreach ($item in $current) {
        $case = $chosen | Where-Object ID -eq $item.ID
        $weightedSales += [decimal]$case.Probability * [decimal]$item.Revenue
        $weightedProfit += [decimal]$case.Probability * [decimal]$item.NetIncome
    }
    $results.Add([pscustomobject]@{Period=$p;Series='Consensus'; Sales=$estSales; Profit=$estProfit; EPS=$estProfit/$shares})
    $results.Add([pscustomobject]@{Period=$p;Series='Weighted model'; Sales=$weightedSales; Profit=$weightedProfit; EPS=$weightedProfit/$shares})
    $results.Add([pscustomobject]@{Period=$p;Series='Competitive Expansion'; Sales=[decimal]$likely.Revenue; Profit=[decimal]$likely.NetIncome; EPS=[decimal]$likely.NetIncome/$shares})
    $gap = $estProfit - [decimal]$likely.NetIncome
    $scale = ($estSales - [decimal]$likely.Revenue) * ([decimal]$likely.NetIncome / [decimal]$likely.Revenue)
    $gapRows.Add([pscustomobject]@{Period=$p;Gap=$gap;Scale=$scale;UnallocatedBasisAndMargin=$gap-$scale})
}
$results | Format-Table -AutoSize | Out-String -Width 180
$gapRows | Format-Table -AutoSize | Out-String -Width 160
$results | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$gapRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
