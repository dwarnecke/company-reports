$ErrorActionPreference = 'Stop'

# Inputs. Share counts are millions. The reference price is the November 23,
# 2026 close because the November 24 valuation date had not closed when run.
$classAAtOctober21 = [decimal]1730.329427
$classBAtOctober21 = [decimal]290.118430
$basicSharesAtSeptember30 = [decimal]2015
$unvestedRsusAtSeptember30 = [decimal]109
$optionsAtSeptember30 = [decimal]77
$weightedAverageOptionExercisePrice = [decimal]2.26
$referenceSharePrice = [decimal]3.77
$earnoutShares = [decimal]5
$expiredPublicAndPrivateWarrants = [decimal]21

$taasPricePerMile = [decimal]2.00
$taasMilesPerTruck = [decimal]200000
$daasPricePerMile = [decimal]0.85
$daasMilesPerTruck = [decimal]250000

# FHWA FAF5 baseline domestic truck tonnage (millions of tons, converted
# from the source table's thousand-ton presentation).
$domesticTruckTons2017Millions = [decimal]11848.259
$domesticTruckTons2050BaselineMillions = [decimal]17545.223

$knownCheck = [decimal]10 / [decimal]4
if ($knownCheck -ne [decimal]2.5) { throw 'Decimal arithmetic check failed.' }
Write-Output "Known decimal check: 10 / 4 = $knownCheck"

$latestLegalShares = $classAAtOctober21 + $classBAtOctober21
$optionIncrementTreasuryMethod =
    $optionsAtSeptember30 * ([decimal]1 - ($weightedAverageOptionExercisePrice / $referenceSharePrice))
$treasuryMethodDilutedSharesAtSeptember30 =
    $basicSharesAtSeptember30 + $unvestedRsusAtSeptember30 + $optionIncrementTreasuryMethod
$grossPotentialSharesAtSeptember30ExcludingExpiredWarrants =
    $basicSharesAtSeptember30 + $unvestedRsusAtSeptember30 + $optionsAtSeptember30
$grossPotentialSharesIncludingContingentEarnout =
    $grossPotentialSharesAtSeptember30ExcludingExpiredWarrants + $earnoutShares

$taasImpliedAnnualRevenuePerTruck = $taasPricePerMile * $taasMilesPerTruck
$daasImpliedAnnualRevenuePerTruck = $daasPricePerMile * $daasMilesPerTruck
$domesticTruckTonnageGrowthPercent =
    (($domesticTruckTons2050BaselineMillions / $domesticTruckTons2017Millions) - [decimal]1) * [decimal]100

$output = [ordered]@{
    LatestLegalShares_October21_Millions = $latestLegalShares
    OptionIncrement_TreasuryMethod_Millions = $optionIncrementTreasuryMethod
    DilutedShares_September30_TreasuryMethod_Millions = $treasuryMethodDilutedSharesAtSeptember30
    GrossPotentialShares_September30_ExWarrants_Millions = $grossPotentialSharesAtSeptember30ExcludingExpiredWarrants
    GrossPotentialShares_IncludingContingentEarnout_Millions = $grossPotentialSharesIncludingContingentEarnout
    ExpiredWarrants_November3_Millions = $expiredPublicAndPrivateWarrants
    TaaS_ManagementImpliedAnnualRevenuePerTruck_Dollars = $taasImpliedAnnualRevenuePerTruck
    DaaS_ManagementImpliedAnnualRevenuePerTruck_Dollars = $daasImpliedAnnualRevenuePerTruck
    FHWA_BaselineDomesticTruckTonnageGrowth_2017_to_2050_Percent = $domesticTruckTonnageGrowthPercent
}

$output.GetEnumerator() | ForEach-Object { '{0} = {1}' -f $_.Key, $_.Value }
