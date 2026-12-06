$ErrorActionPreference = 'Stop'

# September 2026 Form 10-Q, cover, pp. 3, 22–25, 28–32 and 37–38.
# The October 19 common share count is repeated in the November 16 Form 144.
$issuedShares = [decimal]295656689
$optionShares = [decimal]4979585
$optionExercisePrice = [decimal]15.44
$restrictedAndPerformanceUnits = [decimal]9319315
$q3GaapDilutedShares = [decimal]324289000
$q3GaapWeightedBasic = [decimal]294757000
$q3GaapNoteDilution = [decimal]13922000
$q3GaapAwardDilution = [decimal]15610000

# November 16 Form 144, Securities Information table. This produces a stock-price
# reference for estimating option proceeds. It is not a November 30 closing price.
$form144Shares = [decimal]5148
$form144MarketValue = [decimal]919051.33

# Amounts in USD thousands. Each conversion rate is shares per USD 1,000 principal.
$greenNotePrincipal = [decimal]22771
$greenNoteConversionRate = [decimal]47.9795
$zeroCouponPrincipal = [decimal]2500000
$zeroCouponConversionRate = [decimal]5.1290
$nonrecoursePrincipal = [decimal]2950
$unrestrictedCash = [decimal]2486702
$restrictedCashCurrent = [decimal]852
$restrictedCashLongTerm = [decimal]20592
$financingObligationCurrent = [decimal]42783
$financingObligationLongTerm = [decimal]142212
$financeLeases = [decimal]4619
$operatingLeases = [decimal]120531

$millions = [decimal]1000000
$thousands = [decimal]1000
$checkOptions = [decimal]10 * ([decimal]1 - [decimal]2 / [decimal]5)
if ($checkOptions -ne [decimal]6) { throw 'Treasury stock arithmetic check failed.' }
if ($q3GaapWeightedBasic + $q3GaapNoteDilution + $q3GaapAwardDilution -ne $q3GaapDilutedShares) {
    throw 'Filed diluted share bridge did not reconcile.'
}

$priceReference = $form144MarketValue / $form144Shares
$optionDilution = $optionShares * [System.Math]::Max([decimal]0, [decimal]1 - $optionExercisePrice / $priceReference)
$equityDiluted = $issuedShares + $optionDilution + $restrictedAndPerformanceUnits
$greenShares = $greenNotePrincipal * $greenNoteConversionRate
$zeroShares = $zeroCouponPrincipal * $zeroCouponConversionRate
$grossDebt = $greenNotePrincipal + $zeroCouponPrincipal + $nonrecoursePrincipal
$netDebt = $grossDebt - $unrestrictedCash
$financingObligations = $financingObligationCurrent + $financingObligationLongTerm

[pscustomobject][ordered]@{
    OptionPriceReferenceUSD = $priceReference
    ReportedCommonSharesMillions = $issuedShares / $millions
    TreasuryStockOptionDilutionMillions = $optionDilution / $millions
    AwardDilutedSharesMillionsBeforeConvertibleNotes = $equityDiluted / $millions
    GreenNoteGrossConversionSharesMillions = $greenShares / $millions
    ZeroCouponGrossConversionSharesMillions = $zeroShares / $millions
    EquityDilutedIncludingGreenNoteMillions = ($equityDiluted + $greenShares) / $millions
    EquityDilutedIncludingBothNotesMillions = ($equityDiluted + $greenShares + $zeroShares) / $millions
    Q3WeightedGaapDilutedSharesMillions = $q3GaapDilutedShares / $millions
    GrossDebtPrincipalUSDMillions = $grossDebt / $thousands
    UnrestrictedCashUSDMillions = $unrestrictedCash / $thousands
    RestrictedCashUSDMillions = ($restrictedCashCurrent + $restrictedCashLongTerm) / $thousands
    NetDebtAtPrincipalUSDMillions = $netDebt / $thousands
    FinancingObligationsUSDMillions = $financingObligations / $thousands
    FinanceLeaseLiabilityUSDMillions = $financeLeases / $thousands
    OperatingLeaseLiabilityUSDMillions = $operatingLeases / $thousands
    NetDebtIncludingFinancingObligationsAndFinanceLeasesUSDMillions = ($netDebt + $financingObligations + $financeLeases) / $thousands
} | Format-List
