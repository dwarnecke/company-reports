$ErrorActionPreference = 'Stop'

# Shares in Class A equivalents. CoreWeave December final Form 424B2, S-2/S-3 and S-10.
$classA = [decimal]464137106
$classB = [decimal]90277992
$atm = [decimal]13085993
$newCommon = [decimal]7000000
$prefunded = [decimal]43000000
$options = [decimal]22904475
$restrictedUnits = [decimal]29756361
$priorWarrants = [decimal]11564685
$detachableWarrants = [decimal]50000000
$detachableStrike = [decimal]95
$grossConvertibleSharesApprox = [decimal]100000000
$priorFiscalYearBasicApprox = [decimal]502000000
$octoberClassA = [decimal]465847732

# USD billions. CoreWeave Q3 2026 Form 10-Q, balance sheet, Notes 2, 9 and 10, and MD&A.
$debtPrincipal = [decimal]47.505
$debtMaturityBuckets = [decimal[]]@(2.433, 10.974, 5.479, 4.727, 4.247, 19.645)
$unrestrictedCash = [decimal]4.122
$marketableSecurities = [decimal]0.062
$restrictedCashCurrent = [decimal]1.405
$restrictedCashLongTerm = [decimal]0.877
$disclosedFacilitiesAvailability = [decimal]5.653
$revolverAvailability = [decimal]0.754
$netEquityOfferingProceeds = [decimal]2.9604
$atmProceeds = [decimal]0.650
$decemberProjectFacility = [decimal]4.347
$debtCurrentRecourse = [decimal]9.183
$debtNonCurrentRecourse = [decimal]32.417
$debtCurrentNonRecourse = [decimal]1.389
$debtNonCurrentNonRecourse = [decimal]3.884
$rpo = [decimal]132.3
$rpoTiming = [decimal[]]@(0.36, 0.38, 0.26)

$totalMaturities = [decimal]0
foreach ($bucket in $debtMaturityBuckets) { $totalMaturities += $bucket }
if ($totalMaturities -ne $debtPrincipal -or ([decimal]0.36 * 100) -ne 36) {
    throw 'Capital arithmetic checks failed.'
}

$septemberBasic = $classA + $classB
$issuedBasis = $septemberBasic + $atm + $newCommon
$economicBasic = $issuedBasis + $prefunded
$grossDilutedBeforeContingentFinancing = $economicBasic + $options + $restrictedUnits + $priorWarrants
"September basic: {0:N0}" -f $septemberBasic
"December pro forma issued shares: {0:N0}" -f $issuedBasis
"December pro forma economic basic: {0:N0}" -f $economicBasic
"December pro forma gross diluted before detachable warrants and convertibles: {0:N0}" -f $grossDilutedBeforeContingentFinancing
"Gross diluted if the October Class A increase was all separate issuance from the ATM: {0:N0}" -f (
    $grossDilutedBeforeContingentFinancing + $octoberClassA - $classA)
"December pro forma gross all-in if fully converted/exercised, before offsets: {0:N0}" -f ($grossDilutedBeforeContingentFinancing + $detachableWarrants + $grossConvertibleSharesApprox)
"Detachable maximum cash exercise proceeds (USD bn): {0:F2}" -f ($detachableWarrants * $detachableStrike / 1000000000)
"Economic basic growth from FY2025 approximate shares: {0:P1}" -f ($economicBasic / $priorFiscalYearBasicApprox - 1)
"September debt carrying value total, recourse and non-recourse (USD bn): {0:F3}, {1:F3}, {2:F3}" -f (
    $debtCurrentRecourse + $debtNonCurrentRecourse + $debtCurrentNonRecourse + $debtNonCurrentNonRecourse),
    ($debtCurrentRecourse + $debtNonCurrentRecourse), ($debtCurrentNonRecourse + $debtNonCurrentNonRecourse)
"September restricted cash and delayed-draw availability (USD bn): {0:F3}, {1:F3}" -f (
    $restrictedCashCurrent + $restrictedCashLongTerm), ($disclosedFacilitiesAvailability - $revolverAvailability)
"September unrestricted cash plus marketable securities and disclosed availability (USD bn): {0:F3}" -f (
    $unrestrictedCash + $marketableSecurities + $disclosedFacilitiesAvailability)
"September cash and securities plus disclosed completed Q4 equity proceeds, before other Q4 flows (USD bn): {0:F3}" -f (
    $unrestrictedCash + $marketableSecurities + $netEquityOfferingProceeds + $atmProceeds)
"September debt principal plus December facility face, before all other changes and if fully funded (USD bn): {0:F3}" -f (
    $debtPrincipal + $decemberProjectFacility)
"September 2026 RPO time buckets (USD bn): {0:F1}, {1:F1}, {2:F1}" -f (
    $rpo * $rpoTiming[0]), ($rpo * $rpoTiming[1]), ($rpo * $rpoTiming[2])
