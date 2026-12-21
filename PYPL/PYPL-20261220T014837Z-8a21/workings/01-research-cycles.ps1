$ErrorActionPreference = 'Stop'

# USD millions. eBay Payments data from the FY2009 and FY2010 Forms 10-K, segment note.
$legacyYears = 2007, 2008, 2009, 2010
$legacyRevenue = 1926.616, 2403.669, 2795.945, 3435.647
$legacyContribution = 391.989, 480.772, 463.382, 721.641
# PayPal FY2022 and FY2025 10-K and 3Q26 10-Q. Visa FY2020 results and FY2021 10-K.
$paypalYears = 2019, 2020, 2021, 2022, 2023, 2024, 2025
$paypalRevenue = 17772, 21454, 25371, 27518, 29771, 31797, 33172
$paypalEBIT = 2719, 3289, 4262, 3837, 5028, 5325, 6065
$visaRevenue = 22977, 21846, 24105
$visaEBIT = 15001, 14081, 15689
$visaPeakQuarterRevenue = 6054
$visaTroughQuarterRevenue = 4837
$visaPeakQuarterEBIT = 4016
$visaTroughQuarterEBIT = 2999
# Census revised ECOMSA, November 2026 release.
$census2008Peak = 35612
$census2008Trough = 32227
$census2021Peak = 231610
$census2021Trough = 226364

$legacyMargins = for ($index = 0; $index -lt $legacyYears.Count; $index++) {
    100 * $legacyContribution[$index] / $legacyRevenue[$index]
}
for ($index = 0; $index -lt $legacyYears.Count; $index++) {
    '{0}: eBay Payments revenue {1:N3}; direct contribution {2:N3}; margin {3:N2}%' -f $legacyYears[$index], $legacyRevenue[$index], $legacyContribution[$index], $legacyMargins[$index]
}
$paypalMargins = for ($index = 0; $index -lt $paypalYears.Count; $index++) {
    100 * $paypalEBIT[$index] / $paypalRevenue[$index]
}
for ($index = 0; $index -lt $paypalYears.Count; $index++) {
    '{0}: PayPal revenue {1:N0}; EBIT {2:N0}; margin {3:N2}%' -f $paypalYears[$index], $paypalRevenue[$index], $paypalEBIT[$index], $paypalMargins[$index]
}
$visaMargins = for ($index = 0; $index -lt $visaRevenue.Count; $index++) {
    100 * $visaEBIT[$index] / $visaRevenue[$index]
}
[pscustomobject][ordered]@{
    LegacyPeakToRecoveryAverageMarginPct = ($legacyMargins[1..3] | Measure-Object -Average).Average
    LegacyMarginDeclinePP = $legacyMargins[1] - $legacyMargins[2]
    PaypalCovidPeakToRecoveryAverageMarginPct = ($paypalMargins[0..2] | Measure-Object -Average).Average
    Paypal2021PeakToRecoveryAverageMarginPct = ($paypalMargins[2..4] | Measure-Object -Average).Average
    Paypal2021MarginDeclinePP = $paypalMargins[2] - $paypalMargins[3]
    VisaFY19ThroughFY21MarginsPct = ($visaMargins | ForEach-Object { '{0:N2}' -f $_ }) -join ', '
    VisaAnnualRevenueDeclinePct = 100 * (1 - $visaRevenue[1] / $visaRevenue[0])
    VisaQuarterRevenueDeclinePct = 100 * (1 - $visaTroughQuarterRevenue / $visaPeakQuarterRevenue)
    VisaQuarterPeakMarginPct = 100 * $visaPeakQuarterEBIT / $visaPeakQuarterRevenue
    VisaQuarterTroughMarginPct = 100 * $visaTroughQuarterEBIT / $visaTroughQuarterRevenue
    Census2008OnlineRetailDeclinePct = 100 * (1 - $census2008Trough / $census2008Peak)
    Census2021OnlineRetailDeclinePct = 100 * (1 - $census2021Trough / $census2021Peak)
} | Format-List
