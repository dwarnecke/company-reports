# Build-A-Bear Workshop (BBW) weigh-stage calculations.
# Monetary inputs are USD millions unless stated otherwise. Scenario inputs are
# disclosed judgments for the later model stage, not company guidance.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$value) { return ('{0:N2}%' -f ($value * (D '100'))) }

# Required small known-value test before using the decimal arithmetic below.
$arithmeticCheck = (D '2') + (D '3')
if ($arithmeticCheck -ne (D '5')) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal arithmetic check: 2 + 3 = $arithmeticCheck (PASS)"

$valuationDate = [datetime]'2026-11-09'

# Starting segment mix: fiscal 2025 + H1 fiscal 2026 - H1 fiscal 2025.
$baseline = [ordered]@{
    Revenue = D '517.751'
    DTC = (D '485.956') + (D '220.010') - (D '234.224')
    Commercial = (D '38.750') + (D '19.034') - (D '16.260')
    Franchise = (D '5.126') + (D '1.517') - (D '2.158')
    CorporateLocations = D '379'
}
$baselineExternal = $baseline.Commercial + $baseline.Franchise
$baselineExternalShare = $baselineExternal / $baseline.Revenue
$segmentRecheck = $baseline.DTC + $baselineExternal
if ($segmentRecheck -ne $baseline.Revenue) { throw 'TTM segment revenue does not reconcile.' }

Write-Output "`nStarting mix (TTM):"
Write-Output ("DTC {0:N3} + commercial {1:N3} + franchise {2:N3} = revenue {3:N3} (recheck {4:N3})" -f $baseline.DTC,$baseline.Commercial,$baseline.Franchise,$baseline.Revenue,$segmentRecheck)
Write-Output ("External-channel revenue {0:N3}; share {1}" -f $baselineExternal,(Pct $baselineExternalShare))

# TTM owner cash context from the research-stage bridge. The approximation removes
# the disclosed $7m prior-year tariff benefit at management's 24% guided tax rate.
$reportedNI = D '51.576'
$ttmDA = D '15.698'
$ttmCapex = D '34.638'
$ttmWCInvestment = D '10.620'
$ttmOtherReinvestment = D '0.338'
$ttmNetBorrowing = D '0'
$reportedOwnerCash = $reportedNI + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
$guidedTaxRate = D '0.24'
$priorYearTariffBenefitPretax = D '7.000'
$approxNormalizedNI = $reportedNI - ($priorYearTariffBenefitPretax * ((D '1') - $guidedTaxRate))
$approxNormalizedOwnerCash = $approxNormalizedNI + $ttmDA - $ttmCapex - $ttmWCInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
Write-Output "`nTTM owner-cash context:"
Write-Output ("Reported: {0:N3} NI + {1:N3} D&A - {2:N3} capex - {3:N3} WC - {4:N3} other + {5:N3} net borrowing = {6:N3}, margin {7}" -f $reportedNI,$ttmDA,$ttmCapex,$ttmWCInvestment,$ttmOtherReinvestment,$ttmNetBorrowing,$reportedOwnerCash,(Pct ($reportedOwnerCash / $baseline.Revenue)))
Write-Output ("Approx. normalized: NI {0:N3} after removing 7.000 x (1 - 24%) = 5.320 after tax; owner cash {1:N3}, margin {2}" -f $approxNormalizedNI,$approxNormalizedOwnerCash,(Pct ($approxNormalizedOwnerCash / $baseline.Revenue)))

# Probability judgments. These are unconditional and deliberately sum directly;
# no residual rescaling is performed.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Brand platform'; Probability=D '0.15' },
    [pscustomobject]@{ ID='O2'; Name='Store engine'; Probability=D '0.41' },
    [pscustomobject]@{ ID='O3'; Name='External pivot'; Probability=D '0.18' },
    [pscustomobject]@{ ID='O4'; Name='Managed contraction'; Probability=D '0.23' },
    [pscustomobject]@{ ID='O5'; Name='Solvency break'; Probability=D '0.03' }
)
[decimal]$probabilitySum = D '0'
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
$probabilityTolerance = D '0.000000001'
$probabilityDifference = $probabilitySum - (D '1')
if ($probabilityDifference -lt (D '0')) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt $probabilityTolerance) {
    throw "Probability sum $probabilitySum is outside tolerance."
}
Write-Output "`nOutcome probabilities:"
foreach ($outcome in $outcomes) {
    Write-Output ("{0} {1,-20} {2}" -f $outcome.ID,$outcome.Name,(Pct $outcome.Probability))
}
Write-Output ("Sum = {0} (absolute difference from 1 = {1}; tolerance = {2})" -f $probabilitySum,$probabilityDifference,$probabilityTolerance)

# Observable partition thresholds. An external platform/pivot is material at 20%
# of revenue versus the 8.89% TTM starting share. Managed contraction uses a 20%
# real-DTC decline and/or a 15% corporate-location decline plus weak owner cash.
$externalShareThreshold = D '0.20'
$realDTCDeclineThreshold = D '0.20'
$corporateLocationDeclineThreshold = D '0.15'
$corporateLocationDecimalCutoff = $baseline.CorporateLocations * ((D '1') - $corporateLocationDeclineThreshold)
$corporateLocationWholeCutoff = D '322' # whole-location implementation of <= 322.15
$weakOwnerCashMarginThreshold = D '0.03'
Write-Output "`nPartition thresholds:"
Write-Output ("External-channel share: at least {0}; starting share {1}" -f (Pct $externalShareThreshold),(Pct $baselineExternalShare))
Write-Output ("Real DTC: at least {0} below the {1:N3} starting baseline for contraction symptom" -f (Pct $realDTCDeclineThreshold),$baseline.DTC)
Write-Output ("Corporate locations: 379 x (1 - 15%) = {0:N2}; whole-count symptom is <= {1:N0}" -f $corporateLocationDecimalCutoff,$corporateLocationWholeCutoff)
Write-Output ("Pre-financing owner-cash margin: below {0} for contraction symptom" -f (Pct $weakOwnerCashMarginThreshold))

Write-Output "`nPeriod ends (twelve-month periods from valuation date, not fiscal years):"
for ($period = 1; $period -le 10; $period++) {
    Write-Output ("P{0}: {1:yyyy-MM-dd}" -f $period,$valuationDate.AddYears($period))
}

# Policy owner-cash bridge: normalized net income attributable to common + D&A
# - capex - working-capital investment - other reinvestment + net borrowing.
# Values below are percent of outcome revenue and are midpoint judgments used to
# size the operating paths. Negative WC investment is a cash release.
$ownerCashInputs = @(
    [pscustomobject]@{ ID='O1'; Point='P1'; NetIncome=D '8.5'; DA=D '3.1'; Capex=D '5.0'; WCInvestment=D '1.0'; OtherReinvestment=D '0.1'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O1'; Point='P5'; NetIncome=D '10.0'; DA=D '2.8'; Capex=D '3.8'; WCInvestment=D '1.5'; OtherReinvestment=D '0.1'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O1'; Point='P10'; NetIncome=D '6.0'; DA=D '2.6'; Capex=D '3.0'; WCInvestment=D '1.0'; OtherReinvestment=D '0.1'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O2'; Point='P1'; NetIncome=D '8.0'; DA=D '3.1'; Capex=D '4.8'; WCInvestment=D '1.0'; OtherReinvestment=D '0.1'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O2'; Point='P5'; NetIncome=D '8.5'; DA=D '2.9'; Capex=D '4.0'; WCInvestment=D '0.8'; OtherReinvestment=D '0.1'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O2'; Point='P10'; NetIncome=D '5.0'; DA=D '2.7'; Capex=D '3.5'; WCInvestment=D '0.6'; OtherReinvestment=D '0.1'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O3'; Point='P1'; NetIncome=D '7.0'; DA=D '3.1'; Capex=D '4.0'; WCInvestment=D '1.5'; OtherReinvestment=D '0.1'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O3'; Point='P5'; NetIncome=D '7.0'; DA=D '2.7'; Capex=D '2.7'; WCInvestment=D '1.8'; OtherReinvestment=D '0.1'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O3'; Point='P10'; NetIncome=D '4.5'; DA=D '2.3'; Capex=D '2.2'; WCInvestment=D '1.2'; OtherReinvestment=D '0.1'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O4'; Point='P1'; NetIncome=D '4.0'; DA=D '3.2'; Capex=D '2.5'; WCInvestment=D '-1.5'; OtherReinvestment=D '0.5'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O4'; Point='P5'; NetIncome=D '1.5'; DA=D '3.0'; Capex=D '1.5'; WCInvestment=D '-0.5'; OtherReinvestment=D '0.7'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O4'; Point='P10'; NetIncome=D '0.5'; DA=D '2.5'; Capex=D '2.0'; WCInvestment=D '0.0'; OtherReinvestment=D '0.5'; NetBorrowing=D '0.0' },
    [pscustomobject]@{ ID='O5'; Point='First distress period'; NetIncome=D '-12.0'; DA=D '4.0'; Capex=D '1.0'; WCInvestment=D '-3.0'; OtherReinvestment=D '2.0'; NetBorrowing=D '7.0' }
)

Write-Output "`nOwner-cash midpoint bridges (percentage points of revenue):"
Write-Output 'ID Point                 NI + D&A - capex - WC investment - other + net borrowing = owner cash margin'
foreach ($row in $ownerCashInputs) {
    $ownerMargin = $row.NetIncome + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
    Write-Output ("{0} {1,-21} {2,5:N1} + {3,3:N1} - {4,5:N1} - {5,5:N1} - {6,4:N1} + {7,5:N1} = {8,5:N1}%" -f $row.ID,$row.Point,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$ownerMargin)
}

# Revenue-growth ranges are judgments, stated here as inputs rather than as DCF
# schedules. The model stage can select paths inside them.
$growthRanges = @(
    [pscustomobject]@{ ID='O1'; P1toP5Low=D '6'; P1toP5High=D '10'; P6toP10Low=D '2'; P6toP10High=D '4' },
    [pscustomobject]@{ ID='O2'; P1toP5Low=D '2'; P1toP5High=D '5'; P6toP10Low=D '-1'; P6toP10High=D '1' },
    [pscustomobject]@{ ID='O3'; P1toP5Low=D '0'; P1toP5High=D '4'; P6toP10Low=D '0'; P6toP10High=D '2' },
    [pscustomobject]@{ ID='O4'; P1toP5Low=D '-8'; P1toP5High=D '-3'; P6toP10Low=D '-5'; P6toP10High=D '-1' }
)
Write-Output "`nNominal consolidated revenue CAGR ranges (judgment inputs):"
foreach ($range in $growthRanges) {
    Write-Output ("{0}: P1-P5 {1:N1}% to {2:N1}%; P6-P10 {3:N1}% to {4:N1}%" -f $range.ID,$range.P1toP5Low,$range.P1toP5High,$range.P6toP10Low,$range.P6toP10High)
}
