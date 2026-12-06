$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# JFrog annual and quarterly Forms 10-K / 10-Q and earnings releases.
# Currency inputs are USD millions except option exercise price, which is USD per share.
[decimal]$revenueFY25 = '531.840'
[decimal]$revenueFY24 = '428.488'
[decimal]$revenueFY23 = '349.886'
[decimal]$grossProfitFY25 = '408.387'
[decimal]$salesAndMarketingFY25 = '223.932'
[decimal]$payingCustomersFY25 = 6600
[decimal]$existingCustomerGrowthFY25 = '93.9'
[decimal]$cloudFY25 = '243.3'
[decimal]$cloudFY24 = 168
[decimal]$revenueQ326 = '179.170'
[decimal]$revenueQ325 = '136.907'
[decimal]$existingCustomerGrowthQ326 = '35.1'
[decimal]$cloudQ326 = '101.5'
[decimal]$cloudQ325 = '63.4'
[decimal]$rpoQ326 = '812.4'
[decimal]$rpoQ325 = 508
[decimal]$nearTermRpoFraction = '0.60'

# September awards, and October cover-date outstanding ordinary shares.
[decimal]$ordinarySharesOctober = 124622515
[decimal]$optionsSeptember = 761775
[decimal]$optionExercisePrice = '12.07'
[decimal]$rsusSeptember = 8050150
[decimal]$acquisitionSharesSeptember = 251452

[decimal]$cashSeptember = '75.187'
[decimal]$investmentsSeptember = '805.701'
[decimal]$cashFY25 = '75.840'
[decimal]$investmentsFY25 = '628.574'
[decimal]$cashFY24 = '49.869'
[decimal]$investmentsFY24 = '472.138'
[decimal]$cashFY23 = '84.765'
[decimal]$investmentsFY23 = '460.245'
[decimal]$leaseLiabilityCurrent = '9.246'
[decimal]$leaseLiabilityNoncurrent = '102.768'

$revenueIncreaseFY25 = $revenueFY25 - $revenueFY24
$revenueIncreaseQ326 = $revenueQ326 - $revenueQ325
$grossShareCount = $ordinarySharesOctober + $optionsSeptember + $rsusSeptember + $acquisitionSharesSeptember

[pscustomobject]@{
    RevenueGrowthFY25Percent = 100 * $revenueIncreaseFY25 / $revenueFY24
    RevenueGrowthFY24Percent = 100 * ($revenueFY24 - $revenueFY23) / $revenueFY23
    ExistingCustomerShareOfFY25GrowthPercent = 100 * $existingCustomerGrowthFY25 / $revenueIncreaseFY25
    ExistingCustomerShareOfQ326GrowthPercent = 100 * $existingCustomerGrowthQ326 / $revenueIncreaseQ326
    CloudShareOfQ326GrowthPercent = 100 * ($cloudQ326 - $cloudQ325) / $revenueIncreaseQ326
    SelfManagedRevenueFY25Millions = $revenueFY25 - $cloudFY25
    SelfManagedRevenueFY24Millions = $revenueFY24 - $cloudFY24
    SelfManagedRevenueQ326Millions = $revenueQ326 - $cloudQ326
    SelfManagedRevenueQ325Millions = $revenueQ325 - $cloudQ325
    SelfManagedGrowthQ326Percent = 100 * (($revenueQ326 - $cloudQ326) / ($revenueQ325 - $cloudQ325) - 1)
    FY25RevenuePerYearEndLogoThousands = 1000 * $revenueFY25 / $payingCustomersFY25
    FY25GrossProfitPerYearEndLogoThousands = 1000 * $grossProfitFY25 / $payingCustomersFY25
    FY25SalesAndMarketingPerYearEndLogoThousands = 1000 * $salesAndMarketingFY25 / $payingCustomersFY25
    RpoGrowthPercent = 100 * ($rpoQ326 / $rpoQ325 - 1)
    RpoRecognitionNext12MonthsMillions = $rpoQ326 * $nearTermRpoFraction
    GrossDilutedShares = $grossShareCount
    DilutionOverOctoberBasicPercent = 100 * ($grossShareCount / $ordinarySharesOctober - 1)
    GrossOptionExerciseProceedsMillions = $optionsSeptember * $optionExercisePrice / 1000000
    CashAndShortTermInvestmentsSeptemberMillions = $cashSeptember + $investmentsSeptember
    CashAndShortTermInvestmentsFY25Millions = $cashFY25 + $investmentsFY25
    CashAndShortTermInvestmentsFY24Millions = $cashFY24 + $investmentsFY24
    CashAndShortTermInvestmentsFY23Millions = $cashFY23 + $investmentsFY23
    OperatingLeaseLiabilitySeptemberMillions = $leaseLiabilityCurrent + $leaseLiabilityNoncurrent
} | Format-List
