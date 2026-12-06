$ErrorActionPreference = 'Stop'

# Census September 2026 advance report, Table 1, January through September,
# unadjusted, in USD millions. Period end sizes are in nominal USD.
$retailSalesNineMonths = 5637843d
$motorVehicleDealersNineMonths = 1251129d
$buildingSupplyDealersNineMonths = 398518d
$annualMarketGrowth = 0.035d
$yearsToPeriod10 = 10
$probabilities = @{ A = 0.70d; B = 0.20d; C = 0.09d; D = 0.01d }

# Net sales per period-end warehouse are in USD millions, all channels.
# Member counts are period averages in millions. Fees are USD per paid account.
$cases = @(
    [pscustomobject]@{ ID = 'A'; Period = 5; US = 735d; USSales = 411d; Canada = 132d; CanadaSales = 426d; Other = 218d; OtherSales = 315d; Members = 104d; Fee = 79d }
    [pscustomobject]@{ ID = 'A'; Period = 10; US = 805d; USSales = 499d; Canada = 150d; CanadaSales = 520d; Other = 260d; OtherSales = 365d; Members = 124d; Fee = 91d }
    [pscustomobject]@{ ID = 'B'; Period = 5; US = 735d; USSales = 411d; Canada = 132d; CanadaSales = 426d; Other = 245d; OtherSales = 370d; Members = 112d; Fee = 81d }
    [pscustomobject]@{ ID = 'B'; Period = 10; US = 805d; USSales = 499d; Canada = 150d; CanadaSales = 520d; Other = 360d; OtherSales = 500d; Members = 149d; Fee = 95d }
    [pscustomobject]@{ ID = 'C'; Period = 5; US = 690d; USSales = 347d; Canada = 124d; CanadaSales = 378d; Other = 186d; OtherSales = 290d; Members = 91d; Fee = 74d }
    [pscustomobject]@{ ID = 'C'; Period = 10; US = 710d; USSales = 378d; Canada = 130d; CanadaSales = 407d; Other = 190d; OtherSales = 320d; Members = 91d; Fee = 79d }
)

if ((0.1d + 0.2d) -ne 0.3d) { throw 'Decimal arithmetic check failed' }

$probabilityTotal = $probabilities.A + $probabilities.B + $probabilities.C + $probabilities.D
if ($probabilityTotal -ne 1d) { throw "Probabilities sum to $probabilityTotal" }

$market26 = ($retailSalesNineMonths - $motorVehicleDealersNineMonths - $buildingSupplyDealersNineMonths) * 12d / 9d
$market36 = $market26
for ($year = 1; $year -le $yearsToPeriod10; $year++) {
    $market36 *= 1d + $annualMarketGrowth
}

[pscustomobject]@{
    Market2026AnnualizedBillions = $market26 / 1000d
    MarketPeriod10Billions = $market36 / 1000d
    ProbabilityTotal = $probabilityTotal
} | Format-List

foreach ($case in $cases) {
    $usMerchandise = $case.US * $case.USSales
    $merchandise = $usMerchandise + $case.Canada * $case.CanadaSales + $case.Other * $case.OtherSales
    $feeRevenue = $case.Members * $case.Fee
    $marketShare = $null
    if ($case.Period -eq 10) {
        $marketShare = [decimal]::Round(100d * $usMerchandise / $market36, 2)
    }
    [pscustomobject]@{
        ID = $case.ID
        Period = $case.Period
        Warehouses = $case.US + $case.Canada + $case.Other
        USMerchandiseBillions = $usMerchandise / 1000d
        MerchandiseBillions = $merchandise / 1000d
        FeeBillions = $feeRevenue / 1000d
        RevenueBillions = ($merchandise + $feeRevenue) / 1000d
        USMarketSharePct = $marketShare
    }
}
