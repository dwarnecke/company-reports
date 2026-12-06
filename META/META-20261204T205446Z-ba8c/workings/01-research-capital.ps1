$ErrorActionPreference = 'Stop'
# USD billions, except euros where marked and share counts in millions.
$eurUsd = [decimal]1.0801
$septemberDebt = [decimal]84
$septemberLiquid = [decimal]82.449
$septemberCoupon = [decimal]4.40
$usdFace = [decimal[]]@(3.25,3.25,4,1.75,2.75)
$usdRate = [decimal[]]@(0.0585,0.0625,0.0655,0.0735,0.075)
$eurFace = [decimal[]]@(1.75,1.25,1,1.75,1.75,1.5)
$eurRate = [decimal[]]@(0.043,0.0465,0.049,0.054,0.0605,0.064)
$preferredLiquidation = [decimal]12.5
$preferredCoupon = [decimal]0.065
$preferredUnits = [decimal]12.5
$preferredConversionRates = [decimal[]]@(1.362,1.6)
$forwardShares = [decimal]46
$initialForwardPrice = [decimal]622.91875
$classA = [decimal]2214.472367
$classB = [decimal]341.768886
$quarterDiluted = [decimal]2573
$quarterBasic = [decimal]2552
$ttmEbit = [decimal]79.380
$ttmInterest = [decimal]2.778
$buybackConsideration = [decimal[]]@(20.033,29.754,26.26)
$buybackMillions = [decimal[]]@(92,65,40)
# FY2023, FY2024, FY2025. Excludes financial investments and reported liquid assets.
$equity = [decimal[]]@(153.168,182.637,217.243)
$debt = [decimal[]]@(18.385,28.826,58.744)
$liquidity = [decimal[]]@(65.403,77.815,81.592)
$investments = [decimal[]]@(6.141,6.070,27.524)
$roicEbit = [decimal[]]@(69.380,83.276)
$illustrativeTax = [decimal]0.21

$addUsd = [decimal]0
$addEur = [decimal]0
$addUsdCoupon = [decimal]0
$addEurCoupon = [decimal]0
for ($i=0; $i -lt $usdFace.Count; $i++) {
    $addUsd += $usdFace[$i]
    $addUsdCoupon += $usdFace[$i] * $usdRate[$i]
}
for ($i=0; $i -lt $eurFace.Count; $i++) {
    $addEur += $eurFace[$i]
    $addEurCoupon += $eurFace[$i] * $eurRate[$i]
}
$coupon = $septemberCoupon + $addUsdCoupon + $addEurCoupon * $eurUsd
$common = $classA + $classB
$currentDiluted = $common + $quarterDiluted - $quarterBasic
$converted = $preferredConversionRates | ForEach-Object { $currentDiluted + $forwardShares + $_ * $preferredUnits }
'Post-bond face debt: {0:N3}' -f ($septemberDebt + $addUsd + $addEur * $eurUsd)
'Gross-proceeds liquidity bridge: {0:N3}' -f ($septemberLiquid + $addUsd + $addEur * $eurUsd + $preferredLiquidation)
'EUR face in USD: {0:N3}; annual EUR coupon in USD: {1:N3}' -f ($addEur * $eurUsd),($addEurCoupon * $eurUsd)
'Indicative annual note coupon: {0:N3}; preferred annual dividend: {1:N3}' -f $coupon,($preferredLiquidation * $preferredCoupon)
'Historical EBIT/interest: {0:N2}; EBIT/indicative annual note coupons: {1:N2}' -f ($ttmEbit / $ttmInterest),($ttmEbit / $coupon)
'Common outstanding: {0:N3}; current diluted proxy: {1:N3}; as-converted including forwards: {2:N3} to {3:N3}' -f $common,$currentDiluted,$converted[0],$converted[1]
'Forward initial proceeds proxy: {0:N3}' -f ($forwardShares * $initialForwardPrice / 1000)
$capital = 0..2 | ForEach-Object { $equity[$_] + $debt[$_] - $liquidity[$_] - $investments[$_] }
0..2 | ForEach-Object { 'FY{0} buyback price: ${1:N0}; year-end invested capital proxy: {2:N3}' -f (2023+$_),($buybackConsideration[$_] * 1000 / $buybackMillions[$_]),$capital[$_] }
0..1 | ForEach-Object { 'FY{0} illustrative ROIC: {1:P1}' -f (2024+$_),($roicEbit[$_] * (1-$illustrativeTax) / (($capital[$_] + $capital[$_+1]) / 2)) }
