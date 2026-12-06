Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Uber FY2025 10-K MD&A gross bookings table and Q3 2026 supplemental slides 5-6, 11-13.
# Dollar amounts and trips in millions. Quarterly booking inputs are in chronological order.
$bookings = [ordered]@{
    FY2024 = @(@(18670, 20554, 21002, 22798), @(17699, 18126, 18663, 20126), @(1282, 1272, 1308, 1273))
    FY2025 = @(@(21182, 23762, 25111, 27442), @(20377, 21734, 23322, 25431), @(1259, 1260, 1307, 1267))
    LTM = @(@(27442, 26394, 28988, 29512), @(25431, 25992, 27463, 28539), @(1267, 1334, 1571, 1768))
}
$segmentRevenue = [ordered]@{
    FY2024 = [decimal[]]@(25087, 13750, 5141)
    FY2025 = [decimal[]]@(29670, 17248, 5099)
    LTM = @(([decimal]21681 + 8204), ([decimal]15801 + 4892), ([decimal]4678 + 1270))
}
$tripTotals = @{ FY2024 = [decimal]11273; FY2025 = [decimal]13567; LTM = [decimal]3751 + 3643 + 3867 + 4061 }
$sectorNames = @('Mobility', 'Delivery', 'Freight')
# Current metric from 9M 2025 and 9M 2026 in Q3 2026 10-Q Note 10, and 4Q 2025 release.
$soiYtd2025 = [decimal[]]@(5180, 2248, -91, -2802)
$soiQ4_2025 = [decimal[]]@(2027, 905, -18, -996)
$soiYtd2026 = [decimal[]]@(6606, 3073, -87, -3262)
$gaapOperatingIncome = @{ FY2024 = [decimal]2799; FY2025 = [decimal]5565; LTM = [decimal]7034 }
$priorYear = @{ Quarter = 'Q3 2025'; Trips = 3512; Bookings = @(25111, 23322, 1307); Revenue = @(7682, 4477, 1308); DirectCosts = @(2359, 1874, 1181); OtherCosts = @(3459, 1792, 167); SOI = @(1864, 811, -40) }
$currentYear = @{ Quarter = 'Q3 2026'; Trips = 4061; Bookings = @(29512, 28539, 1768); Revenue = @(7520, 5488, 1758); DirectCosts = @(1427, 2304, 1615); OtherCosts = @(3731, 2127, 176); SOI = @(2362, 1057, -33) }

# Known check: an $8 margin on $100 gross bookings is 8%.
if (([decimal]8 / [decimal]100 * 100) -ne [decimal]8) { throw 'Bookings margin check failed' }

$totalBookings = @{}
$periodRows = foreach ($period in $bookings.Keys) {
    $segmentBookings = foreach ($quarterSeries in $bookings[$period]) {
        $sum = [decimal]0
        foreach ($amount in $quarterSeries) { $sum += [decimal]$amount }
        $sum
    }
    $totalBookings[$period] = $segmentBookings[0] + $segmentBookings[1] + $segmentBookings[2]
    for ($i = 0; $i -lt $sectorNames.Count; $i++) {
        [pscustomobject]@{
            Period = $period
            Segment = $sectorNames[$i]
            GrossBookings = $segmentBookings[$i]
            Revenue = $segmentRevenue[$period][$i]
            'Revenue/Bookings %' = [decimal]::Round($segmentRevenue[$period][$i] / $segmentBookings[$i] * 100, 2)
        }
    }
    [pscustomobject]@{ Period = $period; Segment = 'Total'; GrossBookings = $totalBookings[$period]; Revenue = $segmentRevenue[$period][0] + $segmentRevenue[$period][1] + $segmentRevenue[$period][2]; 'Revenue/Bookings %' = '' }
}
$periodRows | Format-Table -AutoSize

$recastRows = for ($i = 0; $i -lt $soiYtd2025.Count; $i++) {
    $label = 'Corporate G&A and Platform R&D'
    if ($i -lt $sectorNames.Count) { $label = $sectorNames[$i] }
    [pscustomobject]@{ Line = $label; FY2025 = $soiYtd2025[$i] + $soiQ4_2025[$i]; LTM = $soiYtd2026[$i] + $soiQ4_2025[$i] }
}
$recastRows | Format-Table -AutoSize
$recastFY = [decimal]0
$recastLTM = [decimal]0
foreach ($line in $recastRows) {
    $recastFY += $line.FY2025
    $recastLTM += $line.LTM
}

$quarterRows = foreach ($snapshot in @($priorYear, $currentYear)) {
    for ($i = 0; $i -lt $sectorNames.Count; $i++) {
        $booked = [decimal]$snapshot.Bookings[$i]
        [pscustomobject]@{
            Quarter = $snapshot.Quarter
            Segment = $sectorNames[$i]
            Revenue = $snapshot.Revenue[$i]
            DirectCosts = $snapshot.DirectCosts[$i]
            OtherCosts = $snapshot.OtherCosts[$i]
            SOI = $snapshot.SOI[$i]
            'Revenue/Bookings %' = [decimal]::Round([decimal]$snapshot.Revenue[$i] / $booked * 100, 2)
            'Segment income/Bookings %' = [decimal]::Round([decimal]$snapshot.SOI[$i] / $booked * 100, 2)
        }
    }
}
$quarterRows | Format-Table -AutoSize
[pscustomobject]@{
    FY2025NonGAAPOperatingIncome = $recastFY
    FY2025OtherGAAPReconciliationCosts = $recastFY - $gaapOperatingIncome.FY2025
    LTMNonGAAPOperatingIncome = $recastLTM
    LTMOtherGAAPReconciliationCosts = $recastLTM - $gaapOperatingIncome.LTM
    FY2024GAAPOperatingIncomePer100Bookings = [decimal]::Round($gaapOperatingIncome.FY2024 / $totalBookings.FY2024 * 100, 2)
    FY2025GAAPOperatingIncomePer100Bookings = [decimal]::Round($gaapOperatingIncome.FY2025 / $totalBookings.FY2025 * 100, 2)
    LTMGAAPOperatingIncomePer100Bookings = [decimal]::Round($gaapOperatingIncome.LTM / $totalBookings.LTM * 100, 2)
    IncrementalGAAPOperatingIncomePer100IncrementalFY2025Bookings = [decimal]::Round(($gaapOperatingIncome.FY2025 - $gaapOperatingIncome.FY2024) / ($totalBookings.FY2025 - $totalBookings.FY2024) * 100, 2)
    LTMTrips = $tripTotals.LTM
    Q3_2025MobilityDeliveryBookingsPerTrip = [decimal]::Round(([decimal]$priorYear.Bookings[0] + [decimal]$priorYear.Bookings[1]) / $priorYear.Trips, 2)
    Q3_2026MobilityDeliveryBookingsPerTrip = [decimal]::Round(([decimal]$currentYear.Bookings[0] + [decimal]$currentYear.Bookings[1]) / $currentYear.Trips, 2)
    Q3_2025MobilityDeliverySegmentIncomePerTrip = [decimal]::Round(([decimal]$priorYear.SOI[0] + [decimal]$priorYear.SOI[1]) / $priorYear.Trips, 2)
    Q3_2026MobilityDeliverySegmentIncomePerTrip = [decimal]::Round(([decimal]$currentYear.SOI[0] + [decimal]$currentYear.SOI[1]) / $currentYear.Trips, 2)
} | Format-List
