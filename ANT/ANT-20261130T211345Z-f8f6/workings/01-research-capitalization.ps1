$ErrorActionPreference = 'Stop'

# Anthropic final IPO prospectus, pp. 23–26, 131–134, 172–173, and November 25 Form 8-K.
# Dollars are in millions unless a variable says per share. Share counts are whole shares.
$classABaseProForma = [decimal]7583103996
$fullPrimaryOptionShares = [decimal]147000000
$classNBaseProFormaOutstanding = [decimal]4789697318
$postSeptemberAcquisitionClassA = [decimal]561963
$postSeptemberAcquisitionClassN = [decimal]848882
$acquisitionHoldbackClassA = [decimal]1590190
$postSeptemberMatchingIssuanceClassN = [decimal]27991850
$options = [decimal]1774342693
$optionWeightedStrikeUsd = [decimal]2.91
$filedTreasuryStockReductionAtIpoPrice = [decimal]62208882
$remainingSeptemberRsus = [decimal]1026660010
$newRsus = [decimal]47041287
$vestedMatchingClassN = [decimal]553441297
$subsidiaryBenefitFundClassN = [decimal]846840960
$allSeptemberAmazonConversionShares = [decimal]1840444962
$prospectusIpoAmazonConversionShares = [decimal]292768653
$septemberAmazonPrincipal = [decimal]6203
$prospectusIpoAmazonPrincipalConverted = [decimal]612.7
$septemberConvertibleNoteFairValue = [decimal]130502
$proFormaConvertibleNoteFairValue = [decimal]109742
$septemberCashAndCashEquivalents = [decimal]95562
$septemberShortTermInvestments = [decimal]36283
$septemberProFormaCashFullOption = [decimal]244600
$baseProFormaCash = [decimal]232351
$baseIssuerShares = [decimal]956351354
$secondaryShares = [decimal]23648646
$privatePlacementShares = [decimal]313253007
$ipoPriceUsd = [decimal]83

# Final prospectus MD&A contractual obligations table, short-term and subsequent commitments.
$septemberContractualObligations = [decimal]319993
$septemberShortTermCommitments = [decimal]17400
$septemberUncommencedLeases = [decimal]451200
$subsequentMinimumCommitments = [decimal]105700
$subsequentShortTermCommitments = [decimal]6600

if (([decimal]7.25 + [decimal]2.50) -ne [decimal]9.75) {
    throw 'Decimal addition check failed.'
}

$classA = $classABaseProForma + $fullPrimaryOptionShares + $postSeptemberAcquisitionClassA
$classN = $classNBaseProFormaOutstanding + $postSeptemberAcquisitionClassN + $postSeptemberMatchingIssuanceClassN
$basic = $classA + $classN
$grantedEquityAwards = $options + $remainingSeptemberRsus + $newRsus
$grossWithAwards = $basic + $grantedEquityAwards + $acquisitionHoldbackClassA
$remainingAmazonShares = $allSeptemberAmazonConversionShares - $prospectusIpoAmazonConversionShares
$asConvertedWithVestedMatching = $grossWithAwards + $remainingAmazonShares + $vestedMatchingClassN
$optionExerciseDollars = $options * $optionWeightedStrikeUsd
$baseIpoGrossDollars = $baseIssuerShares * $ipoPriceUsd
$optionGrossDollars = $fullPrimaryOptionShares * $ipoPriceUsd

[pscustomobject][ordered]@{
    PostIpoClassAApprox = $classA
    PostIpoClassNApprox = $classN
    BasicParticipatingSharesApprox = $basic
    SharesWithGrantedAwardsGrossApprox = $grossWithAwards
    RemainingAmazonSharesIfConvertedApprox = $remainingAmazonShares
    TotalDilutedAsConvertedWithVestedMatchingApprox = $asConvertedWithVestedMatching
    DilutedIncludingFullDisposalOfInitialBenefitFundPositionApprox = $asConvertedWithVestedMatching + $subsidiaryBenefitFundClassN
    GrossOptionExerciseProceedsUsdMillions = $optionExerciseDollars / [decimal]1000000
    TreasuryStockMethodDilutedAtIpoPriceApprox = $asConvertedWithVestedMatching - $filedTreasuryStockReductionAtIpoPrice
    ProspectusMethodIncludingInitialBenefitFundAndFullOptionApprox = $asConvertedWithVestedMatching - $filedTreasuryStockReductionAtIpoPrice + $subsidiaryBenefitFundClassN
    RemainingAmazonPrincipalApprox = $septemberAmazonPrincipal - $prospectusIpoAmazonPrincipalConverted
    SeptemberConvertibleNoteFairValue = $septemberConvertibleNoteFairValue
    ProFormaConvertibleNoteFairValue = $proFormaConvertibleNoteFairValue
    SeptemberCashAndShortTermInvestments = $septemberCashAndCashEquivalents + $septemberShortTermInvestments
    SeptemberProFormaCashFullOptionRounded = $septemberProFormaCashFullOption
    SeptemberProFormaCashFullOptionUsingUnroundedOptionIncrement = $baseProFormaCash + $optionGrossDollars / [decimal]1000000
    IpoIssuerGrossProceedsUsdMillions = ($baseIpoGrossDollars + $optionGrossDollars) / [decimal]1000000
    IpoTotalGrossProceedsUsdMillions = ($baseIpoGrossDollars + $optionGrossDollars + $secondaryShares * $ipoPriceUsd) / [decimal]1000000
    PrivatePlacementGrossProceedsUsdMillions = $privatePlacementShares * $ipoPriceUsd / [decimal]1000000
    ContractualObligationsSum = $septemberContractualObligations + $septemberShortTermCommitments +
        $septemberUncommencedLeases + $subsequentMinimumCommitments + $subsequentShortTermCommitments
} | Format-List
