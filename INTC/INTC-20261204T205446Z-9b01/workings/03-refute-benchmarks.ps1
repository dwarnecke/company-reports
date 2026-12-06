$ErrorActionPreference = 'Stop'

# TSMC FY25 20-F, consolidated balance sheets and comprehensive income.
# Figures in TWD millions. The common source unit cancels in the return calculation.
$tsmcAssets2024 = [decimal]6691764.7
$tsmcAssets2025 = [decimal]7932842.5
$tsmcOperatingIncome2025 = [decimal]1936091.7
$tsmcPretaxIncome2025 = [decimal]2041654.7
$tsmcTax2025 = [decimal]346529.8

# VertexUno November 12, pp. 19, 37; this is a denominator-only comparison.
$vertexUnoWeightedPerShare = [decimal]36.44
$vertexUnoShares = [decimal]5.505
$runShares = [decimal]5.439

function Get-Ratio([decimal]$Numerator,[decimal]$Denominator) {
    $Numerator / $Denominator
}

if ((Get-Ratio 16 20) -ne [decimal]0.8) { throw 'Known ratio check failed.' }
$effectiveTax = Get-Ratio $tsmcTax2025 $tsmcPretaxIncome2025
$nopat = $tsmcOperatingIncome2025 * (1 - $effectiveTax)
$endReturn = Get-Ratio $nopat $tsmcAssets2025
$averageAssets = ($tsmcAssets2024 + $tsmcAssets2025) / 2
$averageReturn = Get-Ratio $nopat $averageAssets
$rescaledPublishedFigure = $vertexUnoWeightedPerShare * $vertexUnoShares / $runShares
'TSMC FY25 effective tax {0:P4}, NOPAT {1:F1} TWD million, after-tax operating income / average total assets {2:P4}, on ending assets {3:P4}' -f $effectiveTax,$nopat,$averageReturn,$endReturn
'VertexUno published weighted figure with only share divisor adjusted {0:F4} USD/share' -f $rescaledPublishedFigure
