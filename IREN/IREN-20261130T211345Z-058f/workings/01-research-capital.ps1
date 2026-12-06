$ErrorActionPreference = 'Stop'

# IREN FY27 Q1 10-Q cover, pp. 9, 22, 30-39 and Note 25. USD millions except shares.
$basicOrdinary = [decimal]424357381  # October 30, 2026
$septemberOrdinary = [decimal]406865943
$octoberAtmShares = [decimal]17374990
$serviceRsus = [decimal]34206417
$marketRsus = [decimal]6000440
$grossOptions = [decimal]5050763
$nvidiaRights = [decimal]30000000
$grossConvertibleShares = [decimal]127225107
$epsRsuPotential = [decimal]31720097  # Separate quarterly EPS disclosure
$unrestrictedCash = [decimal]3522
$restrictedCashCurrent = [decimal]2208
$restrictedCashLongTerm = [decimal]48
$debtPrincipal = [decimal]10041
$octoberDdtlDraw = [decimal]388
$octoberEscrowRelease = [decimal]525
$debtIssuanceCosts = [decimal]144
$financeLeaseLiabilities = [decimal]311
$maturities = [decimal[]](723, 1059, 821, 733, 274, 6431)
$illustrativeSharePrice = [decimal]15
$dec2029NotePrincipal = [decimal]233000000
$dec2029NoteInitialConversionPrice = [decimal]13.64

if (([decimal]10 + [decimal]6 - [decimal]3) -ne 13) { throw 'Capital bridge check failed.' }

$restrictedCash = $restrictedCashCurrent + $restrictedCashLongTerm
$ordinaryWithServiceRsus = $basicOrdinary + $serviceRsus
$ordinaryWithAllRsus = $ordinaryWithServiceRsus + $marketRsus
$grossEmployeeShares = $ordinaryWithAllRsus + $grossOptions
$dec2029GrossConversionShares = $dec2029NotePrincipal / $dec2029NoteInitialConversionPrice
$dec2029NetSettlementValue = $dec2029GrossConversionShares * $illustrativeSharePrice - $dec2029NotePrincipal
$dec2029NetSettlementShares = [decimal]0
if ($dec2029NetSettlementValue -gt 0) {
    $dec2029NetSettlementShares = $dec2029NetSettlementValue / $illustrativeSharePrice
}
$maturityPrincipal = [decimal]0
foreach ($maturity in $maturities) { $maturityPrincipal += $maturity }
if ($maturityPrincipal -ne $debtPrincipal) { throw 'Principal maturities do not reconcile.' }

[pscustomobject]@{
    LatestBasicOrdinaryShares = $basicOrdinary
    OctoberShareIncrease = $basicOrdinary - $septemberOrdinary
    OctoberShareIncreaseBeyondAtm = $basicOrdinary - $septemberOrdinary - $octoberAtmShares
    LatestBasicPlusSeptemberServiceRsus = $ordinaryWithServiceRsus
    LatestBasicPlusAllSeptemberRsus = $ordinaryWithAllRsus
    LatestBasicPlusAllSeptemberEmployeeAwardsGross = $grossEmployeeShares
    LatestBasicPlusAllSeptemberInstrumentsGross = $grossEmployeeShares + $nvidiaRights + $grossConvertibleShares
    SeptemberOrdinaryPlusAllSeptemberInstrumentsGross = $septemberOrdinary + $serviceRsus + $marketRsus +
        $grossOptions + $nvidiaRights + $grossConvertibleShares
    LatestBasicPlusAllQuarterlyEpsPotentialGross = $basicOrdinary + $epsRsuPotential + $grossOptions + $nvidiaRights + $grossConvertibleShares
    Dec2029GrossConversionSharesAtInitialStrike = [decimal]::Round($dec2029GrossConversionShares, 0)
    Dec2029SharesIfPrincipalPaidInCashAtIllustrativePrice = [decimal]::Round($dec2029NetSettlementShares, 0)
    RestrictedCashMillions = $restrictedCash
    TotalCashMillions = $unrestrictedCash + $restrictedCash
    DebtCarryingAmountMillions = $debtPrincipal - $debtIssuanceCosts
    PrincipalAfterDisclosedOctoberDrawBeforeOtherMovementsMillions = $debtPrincipal + $octoberDdtlDraw
    OctoberReleaseOfPreviouslyRestrictedCashMillions = $octoberEscrowRelease
    DebtPrincipalPlusFinanceLeasesMillions = $debtPrincipal + $financeLeaseLiabilities
    PrincipalLessUnrestrictedCashMillions = $debtPrincipal - $unrestrictedCash
    PrincipalPlusLeasesLessUnrestrictedCashMillions = $debtPrincipal + $financeLeaseLiabilities - $unrestrictedCash
    PrincipalPlusLeasesLessAllCashMillions = $debtPrincipal + $financeLeaseLiabilities - $unrestrictedCash - $restrictedCash
    CompanyNetDebtMillions = $debtPrincipal - $debtIssuanceCosts + $financeLeaseLiabilities - $unrestrictedCash - $restrictedCash
} | Format-List
