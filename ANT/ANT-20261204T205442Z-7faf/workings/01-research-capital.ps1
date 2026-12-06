$ErrorActionPreference = 'Stop'
# Anthropic 424B4 The Offering and MD&A, Notes 5 and 9, plus November 25 8-K.
# Share-unit inputs are Class A economic equivalents, one Class N per Class A.
$classAFullOption = [decimal]7730103996
$classN = [decimal]5636538278
$laterAcquisitionShares = [decimal]561963 + [decimal]848882
$matchingIssued = [decimal]27991850
$publicBenefitSubsidiary = [decimal]846840960
$options = [decimal]1774342693
$exercisePrice = [decimal]2.91
$rsus = [decimal]1026660010
$laterRsus = [decimal]47041287
$additionalVestedMatchingMax = [decimal]553441297
$legacyNoteConversionShares = [decimal]1840444962
$noteSharesIncluded = [decimal]292768653

# Cash and liability inputs in USD millions.
$cash = [decimal]95562
$shortTermSecurities = [decimal]36283
$netEquityClosing = [decimal]117000
$rsuTaxes = [decimal]4281
$facility = [decimal]15000
$lettersOfCredit = [decimal]205
$fundedNotesPrincipal = [decimal]6203
$convertedPrincipal = [decimal]612.7
$financeLeasePV = [decimal]1674
$operatingLeasePV = [decimal]2810
$conditionalNoteCapacity = [decimal]77000 - [decimal]10000
$nearTermCompute = [decimal]70700
$compute2030 = [decimal]451600
$allComputeCommitments = [decimal]900900

if (([decimal]2 + [decimal]3 * [decimal]4) -ne 14) { throw 'Decimal arithmetic check failed' }
$proFormaLegal = $classAFullOption + $classN + $laterAcquisitionShares + $matchingIssued
$grossAwardDiluted = $proFormaLegal + $options + $rsus + $laterRsus
$proFormaCash = $cash + $shortTermSecurities + $netEquityClosing - $rsuTaxes

[pscustomobject]@{
    LegalAEconomicRightsShares = $proFormaLegal
    AccountingBasicEstimate = $proFormaLegal - $publicBenefitSubsidiary
    GrossDilutedExSubsidiaryBeforeContingentDilution = $grossAwardDiluted - $publicBenefitSubsidiary
    GrossDilutedInclPublicBenefitShares = $grossAwardDiluted
    GrossDilutedInclVestedDonationMax = $grossAwardDiluted + $additionalVestedMatchingMax
    IncrementalAWSSharesIfUncapped = $legacyNoteConversionShares - $noteSharesIncluded
    MaximumIllustrativeShares = $grossAwardDiluted + $additionalVestedMatchingMax + $legacyNoteConversionShares - $noteSharesIncluded
    PotentialOptionsCashUSDm = $options * $exercisePrice / [decimal]1000000
    UnrestrictedCashAndSecuritiesSeptUSDm = $cash + $shortTermSecurities
    UnusedRevolverSeptUSDm = $facility - $lettersOfCredit
    ProFormaCashAndSecuritiesUSDm = $proFormaCash
    ConditionalPartnerNoteCapacityUSDm = $conditionalNoteCapacity
    EstimatedResidualNotePrincipalUSDm = $fundedNotesPrincipal - $convertedPrincipal
    ResidualNotesAndFinanceLeasePVUSDm = $fundedNotesPrincipal - $convertedPrincipal + $financeLeasePV
    OperatingLeasePVUSDm = $operatingLeasePV
    ContractedComputeNext12MonthsUSDm = $nearTermCompute
    ContractedComputeThrough2030USDm = $compute2030
    AllComputeCommitmentsUSDm = $allComputeCommitments
} | Format-List
