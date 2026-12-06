$ErrorActionPreference = 'Stop'

# Sources: Uber FY2020, FY2023 and FY2025 10-K, Q3 2026 10-Q and FY2025 results.
$years = 2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025
$revenue = [decimal[]]@(10433, 13000, 11139, 17455, 31877, 37281, 43978, 52017)
$ebit = [decimal[]]@(-3033, -8596, -4863, -3834, -1832, 1110, 2799, 5565)
$netIncome = [decimal[]]@(997, -8506, -6768, -496, -9141, 1887, 9856, 10053)
$da = [decimal[]]@(426, 472, 575, 902, 947, 823, 711, 719)
$capex = [decimal[]]@(558, 588, 616, 298, 252, 223, 242, 336)
$sbc = [decimal[]]@(170, 4596, 827, 1168, 1793, 1935, 1796, 1826)
$cashAcquisitions = [decimal[]]@(64, 7, 1471, 2314, 59, 0, 0, 815)
$workingCapitalComponents = @(
    [decimal[]]@(-279, -473, 0, 0, -39, 943, 738, 0),
    [decimal[]]@(-407, -478, -1199, 201, 95, 481, 960, -153),
    [decimal[]]@(142, 94, 339, 341, -133, -3, 83, -131),
    [decimal[]]@(-597, -236, 860, 165, 90, 516, 1068, -184),
    [decimal[]]@(-542, -196, 0, 193, -133, 736, 492, -215),
    [decimal[]]@(-758, -1462, 0, 191, 64, 2230, 80, -180),
    [decimal[]]@(-142, -694, 0, 196, 86, 2819, 330, -221),
    [decimal[]]@(-466, -1028, 0, 177, 126, 2660, 967, -209)
)
$freightEarly = [decimal[]]@(356, 731, 1011)
$freightEarlyEbitda = [decimal[]]@(-102, -217, -227)
$freightRecent = [decimal[]]@(6947, 5245, 5141, 5099)
$freightRecentEbitda = [decimal[]]@(0, -64, -74, -33)
$cassVolumePeaks = [decimal[]]@(1.307, 1.278)
$cassVolumeLows = [decimal[]]@(0.923, 0.886)
$cassSpendPeaks = [decimal[]]@(2.990, 4.665)
$cassSpendLows = [decimal[]]@(2.243, 2.990)
$censusPeak = [decimal[]]@(314044208, 423270958)
$censusLow = [decimal[]]@(308130970, 402827246)
$quarterFour25Segment = [decimal[]]@(2027, 905, -18, -996)
$nineMonths25Segment = [decimal[]]@(5180, 2248, -91, -2802)
$nineMonths26Segment = [decimal[]]@(6606, 3073, -87, -3262)
$segmentLabels = 'Mobility', 'Delivery', 'Freight', 'Corporate'
$ttmSegmentRevenue = [decimal[]]@(29885, 20693, 5948)
$buybackCash = [decimal[]]@(1252, 6523, 4279)
$buybackShares = [decimal[]]@(17.792, 79.978, 56.6)
$basicLatest = [decimal]2041.898070
$quarterBasic = [decimal]2038.364
$quarterDiluted = [decimal]2050.324
$quarterConversion = [decimal]0.191
$eurUsd = [decimal]1.0801
$gbpPerEur = [decimal]0.83413
$bookings25 = [decimal]193454
$bookings23 = [decimal]137865
$adjEbitda25 = [decimal]8730
$adjEbitda23 = [decimal]4052
$fcf = [decimal[]]@(6895, 9763)
$adjEbitda = [decimal[]]@(6484, 8730)
$fy2025MobilityBookings = [decimal[]]@(21182, 23762, 25111, 27442)
$fy2025DeliveryBookings = [decimal[]]@(20377, 21734, 23322, 25431)
$fy2025FreightBookings = [decimal[]]@(1259, 1260, 1307, 1267)
$freightBookings25 = $fy2025FreightBookings[0] + $fy2025FreightBookings[1] + $fy2025FreightBookings[2] + $fy2025FreightBookings[3]
$lyftRides = [decimal[]]@(828.3, 945.5)
$lyftBookings = [decimal[]]@(16099.4, 18507.0)
$fy2025ConsumerTrips = [decimal]13567
$q3Trips = [decimal[]]@(3512, 4061)
$q3Bookings = [decimal[]]@(49740, 59819)
$germanyInvestmentEUR = [decimal]2

if (([decimal]110 / [decimal]1.10) -ne [decimal]100) { throw 'Decimal check failed.' }

$annual = for ($index = 0; $index -lt $years.Count; $index++) {
    $workingCapitalInvestment = [decimal]0
    foreach ($component in $workingCapitalComponents[$index]) { $workingCapitalInvestment -= $component }
    [pscustomobject]@{
        Year = $years[$index]; Revenue = $revenue[$index]; EBIT = $ebit[$index]
        NetIncome = $netIncome[$index]; DA = $da[$index]; SBC = $sbc[$index]
        CashCapex = $capex[$index]; AcquisitionCash = $cashAcquisitions[$index]
        WorkingCapitalInvestment = $workingCapitalInvestment
        EBITMarginPct = [decimal]::Round($ebit[$index] / $revenue[$index] * 100, 2)
    }
}
$annual | Format-Table -AutoSize
$segments = for ($index = 0; $index -lt $segmentLabels.Count; $index++) {
    [pscustomobject]@{
        Segment = $segmentLabels[$index]
        FY2025OperatingIncome = $quarterFour25Segment[$index] + $nineMonths25Segment[$index]
        TTMOperatingIncome = $quarterFour25Segment[$index] + $nineMonths26Segment[$index]
        TTMRevenue = $ttmSegmentRevenue[$index]
    }
}
$segments | Format-Table -AutoSize
function Get-AverageMargin([decimal[]]$earnings, [decimal[]]$sales) {
    $total = [decimal]0
    for ($index = 0; $index -lt $sales.Count; $index++) { $total += $earnings[$index] / $sales[$index] }
    [decimal]::Round($total / $sales.Count * 100, 2)
}
function Get-AnnualizedGrowth([decimal]$start, [decimal]$finish, [int]$periods) {
    $bottom = [decimal]0
    $top = [decimal]3
    for ($iteration = 0; $iteration -lt 40; $iteration++) {
        $factor = ($bottom + $top) / 2
        $compound = [decimal]1
        for ($year = 0; $year -lt $periods; $year++) { $compound *= $factor }
        if ($start * $compound -lt $finish) { $bottom = $factor } else { $top = $factor }
    }
    [decimal]::Round(($factor - 1) * 100, 2)
}
[pscustomobject]@{
    Cass2018VolumeChangePct = [decimal]::Round(($cassVolumeLows[0] / $cassVolumePeaks[0] - 1) * 100, 2)
    Cass2022VolumeChangePct = [decimal]::Round(($cassVolumeLows[1] / $cassVolumePeaks[1] - 1) * 100, 2)
    Cass2018SpendChangePct = [decimal]::Round(($cassSpendLows[0] / $cassSpendPeaks[0] - 1) * 100, 2)
    Cass2022SpendChangePct = [decimal]::Round(($cassSpendLows[1] / $cassSpendPeaks[1] - 1) * 100, 2)
    Census2019RevenueChangePct = [decimal]::Round(($censusLow[0] / $censusPeak[0] - 1) * 100, 2)
    Census2022RevenueChangePct = [decimal]::Round(($censusLow[1] / $censusPeak[1] - 1) * 100, 2)
    FreightEarlyAverageMarginPct = Get-AverageMargin $freightEarlyEbitda $freightEarly
    FreightRecentAverageMarginPct = Get-AverageMargin $freightRecentEbitda $freightRecent
    UberEarlyAverageMarginPct = Get-AverageMargin ($ebit[0..2]) ($revenue[0..2])
    UberRecentAverageMarginPct = Get-AverageMargin ($ebit[4..7]) ($revenue[4..7])
    BuybackFY2024AverageUSD = [decimal]::Round($buybackCash[0] / $buybackShares[0], 2)
    BuybackFY2025AverageUSD = [decimal]::Round($buybackCash[1] / $buybackShares[1], 2)
    Buyback9M2026AverageUSD = [decimal]::Round($buybackCash[2] / $buybackShares[2], 2)
    LatestDilutedProxyMillions = $basicLatest + $quarterDiluted - $quarterBasic - $quarterConversion
    BidPriceUSD = [decimal]41.50 * $eurUsd
    TakeoverBridgeUSD_Billions = [decimal]10.2 * $eurUsd
    TakeoverTermUSD_Billions = [decimal]4.0 * $eurUsd
    TotalTakeoverCreditUSD_Billions = [decimal]14.2 * $eurUsd
    GBPUSD_Cross = [decimal]::Round($eurUsd / $gbpPerEur, 6)
    FY25MobilityBookings = $fy2025MobilityBookings[0] + $fy2025MobilityBookings[1] + $fy2025MobilityBookings[2] + $fy2025MobilityBookings[3]
    FY25DeliveryBookings = $fy2025DeliveryBookings[0] + $fy2025DeliveryBookings[1] + $fy2025DeliveryBookings[2] + $fy2025DeliveryBookings[3]
    FY25FreightBookings = $freightBookings25
    LyftBookingsPerRideFY24 = [decimal]::Round($lyftBookings[0] / $lyftRides[0], 2)
    LyftBookingsPerRideFY25 = [decimal]::Round($lyftBookings[1] / $lyftRides[1], 2)
    Q3UberBookingsPerTripFY25 = [decimal]::Round($q3Bookings[0] / $q3Trips[0], 2)
    Q3UberBookingsPerTripFY26 = [decimal]::Round($q3Bookings[1] / $q3Trips[1], 2)
    GermanyCommitmentUSD_Billions = $germanyInvestmentEUR * $eurUsd
    FY25BookingsPerTripIncludingFreight = [decimal]::Round($bookings25 / $fy2025ConsumerTrips, 2)
    FY25BookingsPerConsumerTrip = [decimal]::Round(($bookings25 - $freightBookings25) / $fy2025ConsumerTrips, 2)
    FY25RevenuePerConsumerTrip = [decimal]::Round(($revenue[7] - $freightRecent[3]) / $fy2025ConsumerTrips, 2)
    FY25SegmentOperatingIncomePerConsumerTrip = [decimal]::Round((7207 + [decimal]3153) / $fy2025ConsumerTrips, 2)
    FY23ToFY25BookingsGrowthAnnualPct = Get-AnnualizedGrowth $bookings23 $bookings25 2
    FY23ToFY25EbitdaGrowthAnnualPct = Get-AnnualizedGrowth $adjEbitda23 $adjEbitda25 2
    FY24FCFConversionPct = [decimal]::Round($fcf[0] / $adjEbitda[0] * 100, 1)
    FY25FCFConversionPct = [decimal]::Round($fcf[1] / $adjEbitda[1] * 100, 1)
} | Format-List
