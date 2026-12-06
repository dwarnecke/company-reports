$ErrorActionPreference = 'Stop'

# SIA contemporary WSTS annual releases, USD billions.
$chipPeaks = '468.8', '574.1'
$chipTroughs = '412.3', '526.8'
$chipRecoveries = '555.9', '630.5'
# AMD annual filings, USD millions. Endpoint average uses equal annual weights.
$peakAMDRevenue = 6475, 23601
$troughAMDRevenue = 6731, 22680
$peakAMDEBIT = 451, 1264
$troughAMDEBIT = 631, 401
# TSMC annual reports, millions of equivalent wafers, and reported USD capex.
$peakWafers = '10.8', '15.3'
$troughWafers = '10.1', '12.0'
$tsmcTroughCapacityMinimum = 12, 16
$peakCapex = '10.5', '36.29'
$troughCapex = '14.90', '30.45'
# Gartner historical PC shipments and IDC December 2026 forecast, millions.
$pc2022 = [decimal]'284.052'
$pc2023 = [decimal]'241.891'
$pcForecastDecline2026 = [decimal]'0.139'
$pcForecastDecline2027 = [decimal]'0.112'
$amdStartingRevenue = 23601, 20150
$amdStartingYear = 2022, 2021
$amdFY2025 = [decimal]34639

for ($i = 0; $i -lt $chipPeaks.Count; $i++) {
    $peakMargin = [decimal]$peakAMDEBIT[$i] / [decimal]$peakAMDRevenue[$i]
    $troughMargin = [decimal]$troughAMDEBIT[$i] / [decimal]$troughAMDRevenue[$i]
    Write-Output ("Cycle {0}: chip billings {1:P2}; recovery above peak {2:P2}; AMD margins {3:P2} / {4:P2}, mean {5:P2}." -f (1 + $i), (([decimal]$chipTroughs[$i] / [decimal]$chipPeaks[$i]) - 1), (([decimal]$chipRecoveries[$i] / [decimal]$chipPeaks[$i]) - 1), $peakMargin, $troughMargin, (($peakMargin + $troughMargin) / 2))
    Write-Output ("TSMC wafer shipments {0:P2}; trough shipments divided by minimum reported annual capacity {1:P2} (upper-bound proxy); capex {2:P2}." -f (([decimal]$troughWafers[$i] / [decimal]$peakWafers[$i]) - 1), ([decimal]$troughWafers[$i] / [decimal]$tsmcTroughCapacityMinimum[$i]), (([decimal]$troughCapex[$i] / [decimal]$peakCapex[$i]) - 1))
}
Write-Output ("Gartner 2022-23 PC shipments {0:P2}; IDC 2025-27 forecast compounded PC shipments {1:P2}." -f (($pc2023 / $pc2022) - 1), (((1 - $pcForecastDecline2026) * (1 - $pcForecastDecline2027)) - 1))
# Binary search for each CAGR using repeated decimal multiplication.
for ($baseline = 0; $baseline -lt $amdStartingYear.Count; $baseline++) {
    $periods = 2025 - $amdStartingYear[$baseline]
    $lowerRate = [decimal]0
    $upperRate = [decimal]1
    for ($i = 0; $i -lt 40; $i++) {
        $trialRate = ($lowerRate + $upperRate) / 2
        $growthFactor = [decimal]1
        for ($year = 0; $year -lt $periods; $year++) { $growthFactor *= 1 + $trialRate }
        if (([decimal]$amdStartingRevenue[$baseline] * $growthFactor) -gt $amdFY2025) { $upperRate = $trialRate } else { $lowerRate = $trialRate }
    }
    Write-Output ("AMD FY{0}-FY2025 revenue CAGR {1:P2}." -f $amdStartingYear[$baseline], (($lowerRate + $upperRate) / 2))
}
