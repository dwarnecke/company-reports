$ErrorActionPreference = 'Stop'

# Sept. 10-Q cover, Notes 1, 7, 9, 11, 12, 16; Dec. 424B3 capital stock.
$classANov = [decimal]45555575
$classBNov = [decimal]220260482
$classASep = [decimal]43313266
$classBSep = [decimal]222338654
$classAJun = [decimal]36134196
$classBJun = [decimal]226771877
$exchangesDec = [decimal]9226478
$commerceShares = [decimal]2369528
$rsus2023 = [decimal]189452
$rsus2026 = [decimal]5584728
$options = [decimal]122791
$licenseCurrent = [decimal]4.607
$licenseLongTerm = [decimal]55.345
$leaseCurrent = [decimal]2.858
$leaseLongTerm = [decimal]29.137
$treasuryShares = [decimal]72863
$treasuryCost = [decimal]3803000
$ipoNetUnderwriting = [decimal]1628.774
$ipoAdditionalIssuanceCashCosts = [decimal]28.844

$economicBasic = $classANov + $classBNov
$economicDiluted = $economicBasic + $rsus2023 + $rsus2026 + $options
$governmentSensitivity = $economicDiluted - $commerceShares

[pscustomobject]@{
    JuneGrossEconomicBasic = $classAJun + $classBJun
    SeptemberGrossEconomicBasic = $classASep + $classBSep
    NovemberGrossEconomicBasic = $economicBasic
    DecemberDisclosedCumulativeUnitExchangesOffsetByB = $exchangesDec
    ValuationShareCountGrossEstimate = $economicDiluted
    GrossExcludingAllContingentCommerceShares = $governmentSensitivity
    LicensePayableUSDm = $licenseCurrent + $licenseLongTerm
    OperatingLeasesUSDm = $leaseCurrent + $leaseLongTerm
    WithheldClassATreasuryCostPerShareUSDApprox = $treasuryCost / $treasuryShares
    IPOCashNetOfDisclosedCommonIssuanceCostsUSDm = $ipoNetUnderwriting - $ipoAdditionalIssuanceCashCosts
} | Format-List
