$classA = [decimal]'1730329427'
$classB = [decimal]'290118430'
$rsus = [decimal]'109000000'
$options = [decimal]'77000000'
$strike = [decimal]'2.26'
$earnout = [decimal]'5000000'
$cash = [decimal]'141'
$investments = [decimal]'893'
$quarterCashUse = [decimal]'250'
$commonFY2024 = [decimal]'1733'
$commonFY2025 = [decimal]'1943'

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal check failed.' }
[pscustomobject]@{
    BasicEconomicShares = $classA + $classB
    GrossDilutedShareProxy = $classA + $classB + $rsus + $options
    GrossIncludingConditionalEarnout = $classA + $classB + $rsus + $options + $earnout
    FullOptionExerciseCashUsdMillions = $options * $strike / [decimal]'1000000'
    Sep30LiquidityUsdMillions = $cash + $investments
    SameSpendQuartersBeforeNewFinancing = ($cash + $investments) / $quarterCashUse
    BasicShareGrowthSinceFY2024 = (($classA + $classB) / [decimal]'1000000') / $commonFY2024 - 1
    BasicShareGrowthSinceFY2025 = (($classA + $classB) / [decimal]'1000000') / $commonFY2025 - 1
} | Format-List
