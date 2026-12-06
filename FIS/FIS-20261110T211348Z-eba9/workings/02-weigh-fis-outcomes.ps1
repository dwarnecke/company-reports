# FIS weigh-stage calculations and partition checks
# All monetary inputs are USD millions; percentages are stated as decimals.
# Sources: FIS Q3 2026 Form 10-Q and Q3 2026 earnings materials.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$Numerator, [decimal]$Denominator) { return ($Numerator / $Denominator) * (D '100') }

# Known-value decimal test required by the analytical policy.
$decimalTest = (D '1.25') + (D '2.75')
if ($decimalTest -ne (D '4.00')) { throw 'Decimal arithmetic self-test failed.' }

# TTM baseline carried from 01-research-fis-baseline.ps1.
$revenueTTM = D '12938'
$netIncomeTTM = D '3464'
$daTTM = D '2437'
$capexTTM = D '1454'
$wcInvestmentTTM = D '1001'
$netBorrowingTTM = D '7753'

# The 10-Q reports an estimated $2.2bn pre-tax Worldpay gain and $44m tax.
$worldpayPretaxGain = D '2200'
$worldpayTax = D '44'
$worldpayNetGain = $worldpayPretaxGain - $worldpayTax
$netIncomeExWorldpayGain = $netIncomeTTM - $worldpayNetGain
$ownerCashPreFinancingExWorldpay = $netIncomeExWorldpayGain + $daTTM - $capexTTM - $wcInvestmentTTM

# A second reference point holds working-capital investment at the FY2025 ratio.
$fy2025Revenue = D '10677'
$fy2025WCInvestment = D '510'
$fy2025WCRatio = $fy2025WCInvestment / $fy2025Revenue
$normalizedWCInvestment = $revenueTTM * $fy2025WCRatio
$ownerCashWithNormalizedWC = $netIncomeExWorldpayGain + $daTTM - $capexTTM - $normalizedWCInvestment

# Near-term financing capacity reference points.
$debt = D '20800'
$guidedEbitdaMid = ((D '5565') + (D '5605')) / (D '2')
$guidedInterest = D '785'
$guidedFcfMid = ((D '2150') + (D '2250')) / (D '2')
$shares = D '517'
$quarterlyDividendPerShare = D '0.44'
$annualDividend = $shares * $quarterlyDividendPerShare * (D '4')
$cashAfterDividend = $guidedFcfMid - $annualDividend
$roughDebtAtTarget = $guidedEbitdaMid * (D '2.8')
$roughDebtReductionToTarget = $debt - $roughDebtAtTarget
$roughYearsToTarget = $roughDebtReductionToTarget / $cashAfterDividend

# Unconditional subjective probabilities. These are judgments, not frequencies.
$probabilities = [ordered]@{
    O1_PlatformCompounding = D '0.27'
    O2_StickyPlateau = D '0.53'
    O3_PortfolioSeparation = D '0.08'
    O4_ClientErosion = D '0.10'
    O5_CapitalRestructuring = D '0.02'
}
$probabilitySum = D '0'
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
$tolerance = D '0.000000001'
$probabilityDifference = $probabilitySum - (D '1')
if ($probabilityDifference -lt (D '0')) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt $tolerance) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

# Twelve-month period-end dates measured from the valuation date, not fiscal years.
$valuationDate = [datetime]'2026-11-10'
$periodEnds = 1..10 | ForEach-Object { $valuationDate.AddYears($_) }

Write-Output ('Decimal self-test: 1.25 + 2.75 = {0:N2}' -f $decimalTest)
Write-Output ('Worldpay net gain removed: {0:N0} - {1:N0} = {2:N0}' -f $worldpayPretaxGain,$worldpayTax,$worldpayNetGain)
Write-Output ('TTM owner cash before financing, Worldpay gain removed: NI {0:N0} + D&A {1:N0} - capex {2:N0} - WC {3:N0} = {4:N0} ({5:N2}% of revenue)' -f $netIncomeExWorldpayGain,$daTTM,$capexTTM,$wcInvestmentTTM,$ownerCashPreFinancingExWorldpay,(Pct $ownerCashPreFinancingExWorldpay $revenueTTM))
Write-Output ('FY2025 WC ratio: {0:N2}%; normalized TTM WC investment: {1:N1}; owner cash before financing: {2:N1} ({3:N2}% of revenue)' -f (Pct $fy2025WCInvestment $fy2025Revenue),$normalizedWCInvestment,$ownerCashWithNormalizedWC,(Pct $ownerCashWithNormalizedWC $revenueTTM))
Write-Output ('Debt / guided EBITDA midpoint: {0:N2}x; guided EBITDA / guided interest: {1:N2}x' -f ($debt/$guidedEbitdaMid),($guidedEbitdaMid/$guidedInterest))
Write-Output ('Guided FCF midpoint less annualized dividend: {0:N0} - {1:N1} = {2:N1}' -f $guidedFcfMid,$annualDividend,$cashAfterDividend)
Write-Output ('Rough debt reduction to 2.8x at unchanged EBITDA: {0:N1}; at cash-after-dividend pace: {1:N2} years' -f $roughDebtReductionToTarget,$roughYearsToTarget)
Write-Output ('Probability sum: {0:N9}' -f $probabilitySum)
Write-Output 'Period ends:'
for ($i = 0; $i -lt $periodEnds.Count; $i++) { Write-Output ('P{0}: {1:yyyy-MM-dd}' -f ($i + 1),$periodEnds[$i]) }
