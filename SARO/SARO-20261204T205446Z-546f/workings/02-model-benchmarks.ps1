$ErrorActionPreference = 'Stop'

# MTU FY2025 annual report pp. 345-347, reported EUR millions use a common currency
# in each denominator. The ratios are dimensionless and require no currency conversion.
$mtuMroEbit = [decimal]477
$mtuMroAssets2025 = [decimal]4429
$mtuMroAssets2024 = [decimal]3866
$mtuMroLiabilities2025 = [decimal]3033
$mtuMroLiabilities2024 = [decimal]2611
$normalizedTax = [decimal]'.25'

# StandardAero FY2025 Form 10-K 2025 income statement and supplemental cash flow (USD millions).
$pretaxIncome = [decimal]'376.852'
$cashTaxes = [decimal]'102.470'
$reportedTaxExpense = [decimal]'99.435'

if (([decimal]121 / ([decimal]'1.1' * [decimal]'1.1')) -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}
$mtuNopat = $mtuMroEbit * ([decimal]1 - $normalizedTax)
$mtuAverageGrossAssets = ($mtuMroAssets2025 + $mtuMroAssets2024) / [decimal]2
$mtuAverageNetAssets = $mtuAverageGrossAssets - ($mtuMroLiabilities2025 + $mtuMroLiabilities2024) / [decimal]2
[pscustomobject]@{
    MTU_MRO_PostTaxReturnOnGrossAssets = $mtuNopat / $mtuAverageGrossAssets
    MTU_MRO_PostTaxReturnOnSegmentNetAssets = $mtuNopat / $mtuAverageNetAssets
    SARO_FY2025_CashTaxRate = $cashTaxes / $pretaxIncome
    SARO_FY2025_EffectiveTaxRate = $reportedTaxExpense / $pretaxIncome
} | Format-List
