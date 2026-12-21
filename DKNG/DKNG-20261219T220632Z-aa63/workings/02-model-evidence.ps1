$ErrorActionPreference = 'Stop'

# Primary source amounts in USD millions. Use reported bases for each regulator.
$paCasinoWin = 2933.453989d
$paCasinoTax = 1337.414660d
$paNewSportsHandle = 8448.101928d
$paOldSportsHandle = 8721.795533d
$paNewSportsTaxableWin = 662.947631d
$paOldSportsTaxableWin = 487.639844d
$paSportsTax = 238.661147d
$miCasinoTaxableWin = 2900d
$miCasinoStateTax = 597.5d
$miCasinoCityTax = 152.6d
$miTotalTribalPayments = 71.9d
$miSportsTaxableWin = 435.9d
$miSportsStateTax = 27.1d
$miSportsCityTax = 8.8d
$miSportsHandle = 5400d
$njCasinoWin = 2900d
$njCasinoTaxRate = .1975d
$nyDraftKingsLatestHandle = 8991.076879d
$nyDraftKingsEarlierHandle = 8601.016187d
$nyDraftKingsLatestWin = 877.153549d
$nyDraftKingsEarlierWin = 727.887594d
$rsiQuarterSales = 385.876d
$rsiQuarterMarketing = 56.001d
$rsi9mSales = 1149.988d
$rsi9mMarketing = 153.278d
$rsi9mCost = 737.746d
$rsiPrior9mSales = 809.535d
$rsiPrior9mCost = 528.496d

if (27d/100d -ne .27d) { throw 'Decimal check failed.' }
[pscustomobject]@{
    PA_Casino_Observed = $paCasinoTax/$paCasinoWin
    MI_Casino_StateCity = ($miCasinoStateTax+$miCasinoCityTax)/$miCasinoTaxableWin
    MI_Casino_UpperIfAllTribal = ($miCasinoStateTax+$miCasinoCityTax+$miTotalTribalPayments)/$miCasinoTaxableWin
    PA_MI_NJ_LowerIllustrativeTaxMix = ($paCasinoTax+$miCasinoStateTax+$miCasinoCityTax+$njCasinoWin*$njCasinoTaxRate)/($paCasinoWin+$miCasinoTaxableWin+$njCasinoWin)
    PA_MI_NJ_UpperIllustrativeTaxMix = ($paCasinoTax+$miCasinoStateTax+$miCasinoCityTax+$miTotalTribalPayments+$njCasinoWin*$njCasinoTaxRate)/($paCasinoWin+$miCasinoTaxableWin+$njCasinoWin)
    PA_Sports_Observed = $paSportsTax/$paNewSportsTaxableWin
    MI_Sports_StateCity = ($miSportsStateTax+$miSportsCityTax)/$miSportsTaxableWin
    MI_Sports_AdjustedHold = $miSportsTaxableWin/$miSportsHandle
    PA_Sports_RecentTaxableHold = $paNewSportsTaxableWin/$paNewSportsHandle
    PA_Sports_PreviousTaxableHold = $paOldSportsTaxableWin/$paOldSportsHandle
    NY_DK_RecentGrossHold = $nyDraftKingsLatestWin/$nyDraftKingsLatestHandle
    NY_DK_PreviousGrossHold = $nyDraftKingsEarlierWin/$nyDraftKingsEarlierHandle
    RSI_QuarterMarketingRate = $rsiQuarterMarketing/$rsiQuarterSales
    RSI_9mMarketingRate = $rsi9mMarketing/$rsi9mSales
    RSI_9mDirectRatio = $rsi9mCost/$rsi9mSales
    RSI_Prior9mDirectRatio = $rsiPrior9mCost/$rsiPrior9mSales
} | Format-List
