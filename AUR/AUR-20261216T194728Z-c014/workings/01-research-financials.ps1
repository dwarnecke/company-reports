$annual2025 = [ordered]@{ Revenue=3; CostOfRevenue=17; Research=745; Administration=142; OperatingIncome=-901; NetIncome=-816; Depreciation=30; CapitalExpenditure=31; OtherOperatingAssets=-9; OtherOperatingLiabilities=67; StockCompensation=188; OperatingCashFlow=-581; DerivativeGain=29; OtherIncome=56; NetLeaseAssetReduction=28; LeaseCashFlow=-29 }
$annual2024 = [ordered]@{ Revenue=0; CostOfRevenue=0; Research=676; Administration=110; OperatingIncome=-786; NetIncome=-748; Depreciation=21; CapitalExpenditure=34; OtherOperatingAssets=-22; OtherOperatingLiabilities=-3; StockCompensation=144; OperatingCashFlow=-611; DerivativeGain=-24; OtherIncome=62; NetLeaseAssetReduction=28; LeaseCashFlow=-26 }
$annual2023 = [ordered]@{ Revenue=0; CostOfRevenue=0; Research=716; Administration=119; OperatingIncome=-835; NetIncome=-796; Depreciation=21; CapitalExpenditure=15; OtherOperatingAssets=1; OtherOperatingLiabilities=22; StockCompensation=160; OperatingCashFlow=-598; DerivativeGain=-20; OtherIncome=59; NetLeaseAssetReduction=27; LeaseCashFlow=-25 }
$ytd2026 = [ordered]@{ Revenue=6; CostOfRevenue=21; Research=609; Administration=143; OperatingIncome=-767; NetIncome=-727; Depreciation=18; CapitalExpenditure=92; OtherOperatingAssets=-2; OtherOperatingLiabilities=2; StockCompensation=160; OperatingCashFlow=-554; DerivativeGain=-4; OtherIncome=44; NetLeaseAssetReduction=20; LeaseCashFlow=-19 }
$ytd2025 = [ordered]@{ Revenue=2; CostOfRevenue=11; Research=551; Administration=103; OperatingIncome=-663; NetIncome=-610; Depreciation=17; CapitalExpenditure=23; OtherOperatingAssets=-6; OtherOperatingLiabilities=46; StockCompensation=140; OperatingCashFlow=-435; DerivativeGain=12; OtherIncome=41; NetLeaseAssetReduction=21; LeaseCashFlow=-21 }
$classAOctober = [decimal]1730329427
$classBOctober = [decimal]290118430
$rsuSeptember = [decimal]109000000
$optionsSeptember = [decimal]77000000
$optionStrike = [decimal]2.26
$earnoutSeptember = [decimal]5000000
$cashSeptember = [decimal]141
$investmentsSeptember = [decimal]893
$managementQ4CashUse = [decimal]250
$shares = [decimal[]]@(1529,1733,1943)
$historicalWorkingCapitalCashFlows2019 = [decimal[]]@(3.316,-6.249,-0.506,-0.852,1.367,-16.601)
$historicalWorkingCapitalCashFlows2020 = [decimal[]]@(-26,16)
$historicalWorkingCapitalCashFlows2021 = [decimal[]]@(-48,-36)
$historicalWorkingCapitalCashFlows2022 = [decimal[]]@(47,-10)

function Get-Trailing([decimal]$annual,[decimal]$latest,[decimal]$prior) {
    return $annual + $latest - $prior
}

if ((Get-Trailing 10 8 3) -ne 15) { throw 'Trailing period arithmetic check failed.' }
$trailing = [ordered]@{}
foreach ($line in $annual2025.Keys) {
    $trailing[$line] = Get-Trailing $annual2025[$line] $ytd2026[$line] $ytd2025[$line]
}

function Add-DerivedLines($period) {
    $period['WorkingCapitalInvestmentProxy'] = -([decimal]$period['OtherOperatingAssets'] + [decimal]$period['OtherOperatingLiabilities'])
    $period['OperatingCashAfterCapex'] = [decimal]$period['OperatingCashFlow'] - [decimal]$period['CapitalExpenditure']
}

foreach ($period in @($trailing,$annual2025,$annual2024,$annual2023)) { Add-DerivedLines $period }
$financialRows = foreach ($line in $trailing.Keys) {
    [pscustomobject]@{ Line=$line; TTM=$trailing[$line]; FY2025=$annual2025[$line]; FY2024=$annual2024[$line]; FY2023=$annual2023[$line]; NineMonths2026=$ytd2026[$line]; NineMonths2025=$ytd2025[$line] }
}
$financialRows | Format-Table -AutoSize

$basic = $classAOctober + $classBOctober
[pscustomobject]@{
    BasicSharesOctober = $basic
    CommonAndRSUs = $basic + $rsuSeptember
    GrossSharesIfCoverAlreadyIncludesEarnout = $basic + $rsuSeptember + $optionsSeptember
    GrossSharesIfCoverExcludesEarnout = $basic + $rsuSeptember + $optionsSeptember + $earnoutSeptember
    GrossSharesIfEarnoutForfeitsAndCoverIncludesIt = $basic + $rsuSeptember + $optionsSeptember - $earnoutSeptember
    ApproximateOptionProceedsUSD = $optionsSeptember * $optionStrike
    UnrestrictedLiquiditySeptemberUSDm = $cashSeptember + $investmentsSeptember
    IllustrativeQ4EndLiquidityBeforeFinancingUSDm = $cashSeptember + $investmentsSeptember - $managementQ4CashUse
    FY2023To2025ShareIncreasePercent = ($shares[2] / $shares[0] - 1) * 100
} | Format-List

$historicalWorkingCapital = [ordered]@{
    '2019' = $historicalWorkingCapitalCashFlows2019
    '2020' = $historicalWorkingCapitalCashFlows2020
    '2021' = $historicalWorkingCapitalCashFlows2021
    '2022' = $historicalWorkingCapitalCashFlows2022
}
foreach ($year in $historicalWorkingCapital.Keys) {
    $investment = [decimal]0
    foreach ($cashFlow in $historicalWorkingCapital[$year]) { $investment -= $cashFlow }
    [pscustomobject]@{ Year=$year; WorkingCapitalInvestmentUSDm=$investment }
}
