# Sourced historical inputs, USD millions.
$fy2025Revenue = [decimal]23769
$fy2023Revenue = [decimal]19409
$fy2025Ebit = [decimal]8706
$fy2023Ebit = [decimal]6650
$fy2025Pretax = [decimal]8734
$fy2025IncomeTax = [decimal]1604
$fy2024Equity = [decimal]14105
$fy2024Debt = [decimal]5650
$fy2024Liquidity = [decimal]7886
$fy2025Equity = [decimal]11623
$fy2025Debt = [decimal]6150
$fy2025Liquidity = [decimal]6595
$semrushConsideration = [decimal]1874
$semrushRevenue = [decimal]443.644
$adobeFy2015Revenue = [decimal]4795.511
$adobeFy2018Revenue = [decimal]9030.008
$autodeskFy2017Revenue = [decimal]2031
$autodeskFy2026Revenue = [decimal]7206
$adobeAiFirstMinimumArr = [decimal]650
$adobeTotalArr = [decimal]27500

$capitalStart = $fy2024Equity + $fy2024Debt - $fy2024Liquidity
$capitalEnd = $fy2025Equity + $fy2025Debt - $fy2025Liquidity
$averageCapital = ($capitalStart + $capitalEnd) / 2
$nopat = $fy2025Ebit * (1 - $fy2025IncomeTax / $fy2025Pretax)
Write-Output ('FY25 rough accounting ROIC {0:P1}; average book capital {1:N1}; NOPAT {2:N1}' -f ($nopat / $averageCapital),$averageCapital,$nopat)
Write-Output ('Incremental FY23-FY25 EBIT / revenue {0:P1}' -f (($fy2025Ebit - $fy2023Ebit) / ($fy2025Revenue - $fy2023Revenue)))
Write-Output ('Semrush gross deal price / previous-year sales {0:N2}x' -f ($semrushConsideration / $semrushRevenue))
Write-Output ('AI-first minimum ARR as a share of total ARR {0:P2}' -f ($adobeAiFirstMinimumArr / $adobeTotalArr))

$series = @(
    @{ Name='Adobe FY15-FY18'; Start=$adobeFy2015Revenue; End=$adobeFy2018Revenue; Years=3 }
    @{ Name='Autodesk FY17-FY26'; Start=$autodeskFy2017Revenue; End=$autodeskFy2026Revenue; Years=9 }
)
foreach ($item in $series) {
    $target = $item.End / $item.Start
    $low = [decimal]0
    $high = [decimal]1
    for ($iteration = 0; $iteration -lt 32; $iteration++) {
        $midpoint = ($low + $high) / 2
        $factor = [decimal]1
        for ($year = 0; $year -lt $item.Years; $year++) { $factor *= (1 + $midpoint) }
        if ($factor -lt $target) { $low = $midpoint } else { $high = $midpoint }
    }
    Write-Output ('{0}: {1:N2}x, {2:P1} CAGR' -f $item.Name,$target,(($low + $high) / 2))
}

