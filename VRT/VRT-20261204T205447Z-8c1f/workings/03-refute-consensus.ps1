$ErrorActionPreference = 'Stop'

# USD billions. MarketScreener VRT Financials, 2026-12-04 retrieval.
[decimal[]]$annualSales = @(14.717,19.590,23.983)
[decimal[]]$annualIncome = @(2.486,3.603,4.670)
[decimal[]]$firstThree2028Sales = @(4.871,5.859,6.641)
[decimal[]]$firstThree2028Income = @(.9219,1.163,1.367)
[decimal[]]$quarterSales = @(4.488,5.616,0)
[decimal[]]$quarterIncome = @(.823,1.088,0)
[decimal]$shares = .392746774
[decimal]$stub = 27 / [decimal]92
[decimal]$coverage = .99
[decimal]$verifiedDiscountFactor = 1.10
if ((121 / ($verifiedDiscountFactor * $verifiedDiscountFactor)) -ne 100) { throw 'Decimal check failed.' }

# Implied fourth quarter with a year/quarter consensus-panel comparability limitation.
$quarterSales[2] = $annualSales[2] - $firstThree2028Sales[0] - $firstThree2028Sales[1] - $firstThree2028Sales[2]
$quarterIncome[2] = $annualIncome[2] - $firstThree2028Income[0] - $firstThree2028Income[1] - $firstThree2028Income[2]
$modeled = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-near-term.csv')
$rows = foreach ($j in 1,2) {
    [decimal]$sales = $annualSales[$j] + $stub * ($quarterSales[$j - 1] - $quarterSales[$j])
    [decimal]$income = $annualIncome[$j] + $stub * ($quarterIncome[$j - 1] - $quarterIncome[$j])
    $m = $modeled | Where-Object Period -eq $j
    [decimal]$bsales = $m.MostLikelyRevenue
    [decimal]$bni = $m.MostLikelyNI
    [decimal]$weightedSales = [decimal]$m.WeightedRevenue / $coverage
    [decimal]$weightedIncome = [decimal]$m.WeightedNI / $coverage
    [decimal]$identifiedScale = ($sales - $bsales) * $bni / $bsales
    [pscustomobject]@{
        P=$j; Sales=$sales; Income=$income; EPS=$income/$shares
        WeightedSales=$weightedSales; WeightedIncome=$weightedIncome; WeightedEPS=$weightedIncome/$shares
        BSales=$bsales; BIncome=$bni; BEPS=$bni/$shares
        IncomeGap=$income-$bni; Scale=$identifiedScale; UnallocatedBasisPlusMargin=$income-$bni-$identifiedScale
        ConsensusNetMargin=$income/$sales; BNetMargin=$bni/$bsales
    }
}
$rows | Format-List
$rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
[pscustomobject]@{ ImpliedFY28Q4Sales=$quarterSales[2]; ImpliedFY28Q4Income=$quarterIncome[2] } | Format-List

