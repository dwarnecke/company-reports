$ErrorActionPreference = 'Stop'

# Adyen H1 2026 release. Same-currency ratios, with millions converted to billions
# inside the ratio. Prior growth percentages are rounded as reported.
$adyenNetRevenueMillions = [decimal]1302.9
$adyenVolumeBillions = [decimal]803.8
$adyenNetRevenueGrowth = [decimal]0.19
$adyenVolumeGrowth = [decimal]0.24

# Shift4 Q3 2026 and 2025, Q3 2026 Form 10-Q MD&A. Volume and costs in billions.
$shift4Volume = @([decimal]61, [decimal]55)
$shift4NetworkFees = @([decimal]0.671, [decimal]0.588)
$shift4NonNetworkCosts = @([decimal]0.189, [decimal]0.160)

# FY2026 Jack Henry annual report, millions.
$jackHenryCapexMillions = [decimal]67.103
$jackHenrySoftwareMillions = [decimal]184.243
$jackHenrySalesMillions = [decimal]2544.339
$jackHenryOperatingIncome = [decimal]635.033
$jackHenryBookEquity = @([decimal]2051.949, [decimal]2130.832)
$jackHenryDebt = @([decimal]40, [decimal]0)
$jackHenryCash = @([decimal]12.056, [decimal]101.953)
$taxBenchmark = [decimal]0.25
$fisEconomicCapex = [decimal]1.086
$fisSales = [decimal]10.126

# Fiserv economic capex bridge. Fiserv 2025 10-K and Q3 2026 10-Q.
$fiservEconomicRevenue = @([decimal]19.804, [decimal]19.108, [decimal]19.390)
$fiservCashCapex = @([decimal]1.763, [decimal]1.569, [decimal]1.880)
$fiservFundedSoftwareHardware = @([decimal]0.780, [decimal]0.151, [decimal]0.225)
$fiservFinanceLeases = @([decimal]0.924, [decimal]0.221, [decimal]0.758)

if (([decimal]20 / [decimal]8) -ne [decimal]2.5) { throw 'Decimal control failed.' }

$adyenTake = $adyenNetRevenueMillions / ($adyenVolumeBillions * [decimal]1000)
$priorAdyenTake = $adyenTake * (1 + $adyenVolumeGrowth) / (1 + $adyenNetRevenueGrowth)
'Adyen H1 2026 and implied H1 2025 net revenue per volume {0:N2}bp and {1:N2}bp' -f (
    $adyenTake * [decimal]10000), ($priorAdyenTake * [decimal]10000)
foreach ($index in 0..1) {
    'Shift4 quarter {0}: network cost {1:N2}bp; other cost {2:N2}bp' -f (2026 - $index), (
        $shift4NetworkFees[$index] / $shift4Volume[$index] * [decimal]10000), (
        $shift4NonNetworkCosts[$index] / $shift4Volume[$index] * [decimal]10000)
}
'Jack Henry FY2026 cash capex and developed software / sales {0:P2}' -f ((
    $jackHenryCapexMillions + $jackHenrySoftwareMillions) / $jackHenrySalesMillions)
$jackHenryCapital = (
    $jackHenryBookEquity[0] + $jackHenryDebt[0] - $jackHenryCash[0] +
    $jackHenryBookEquity[1] + $jackHenryDebt[1] - $jackHenryCash[1]) / [decimal]2
'Jack Henry FY2026 standardized NOPAT / average book capital {0:P2}' -f (
    $jackHenryOperatingIncome * (1 - $taxBenchmark) / $jackHenryCapital)
'FIS 9M 2026 economic capex / sales {0:P2}' -f ($fisEconomicCapex / $fisSales)
foreach ($index in 0..2) {
    $economicCapex = $fiservCashCapex[$index] + $fiservFundedSoftwareHardware[$index] +
        $fiservFinanceLeases[$index]
    'Fiserv observation {0}: economic capex {1:N3}bn, {2:P2} of economic revenue' -f (
        @('FY2025', 'FY2024', 'TTM September 2026')[$index]), $economicCapex, (
        $economicCapex / $fiservEconomicRevenue[$index])
}
