$ErrorActionPreference = 'Stop'

# EIA Uranium Marketing Annual Report 2025, Tables S1a/S1b. Values are Mlb and USD/lb.
$deliveries = @(
    @{ Year = 2007; Pounds = 51.0; Price = 32.78 }, @{ Year = 2008; Pounds = 53.4; Price = 45.88 },
    @{ Year = 2009; Pounds = 49.8; Price = 45.86 }, @{ Year = 2010; Pounds = 46.6; Price = 49.29 },
    @{ Year = 2011; Pounds = 54.8; Price = 55.64 }, @{ Year = 2012; Pounds = 57.5; Price = 54.99 },
    @{ Year = 2018; Pounds = 40.3; Price = 38.81 }, @{ Year = 2020; Pounds = 48.9; Price = 33.27 },
    @{ Year = 2022; Pounds = 40.5; Price = 39.08 }, @{ Year = 2023; Pounds = 51.6; Price = 43.80 },
    @{ Year = 2024; Pounds = 55.9; Price = 52.71 }, @{ Year = 2025; Pounds = 46.9; Price = 58.46 }
)
$downturns = @(@{ Peak = 2024; Trough = 2025 }, @{ Peak = 2012; Trough = 2018 }, @{ Peak = 2008; Trough = 2009 })
# EIA Domestic Uranium Production Reports, 2018 and 2025, Table 3; annual producer survey deliveries.
$producerSales = @(
    @{ Year = 2008; Pounds = 3.656; Price = 43.81 }, @{ Year = 2009; Pounds = 2.044; Price = 36.61 },
    @{ Year = 2012; Pounds = 3.630; Price = 49.63 }, @{ Year = 2013; Pounds = 4.447; Price = 44.65 },
    @{ Year = 2018; Pounds = 1.541; Price = 32.51 }, @{ Year = 2024; Pounds = 0.569; Price = 67.83 },
    @{ Year = 2025; Pounds = 1.190; Price = 68.45 }
)
# UEC fiscal 10-Ks for 2013, 2015, 2018 and 2026. Revenue and EBIT in USD thousands.
$marginWindows = @(
    @{ Years = 'FY2024-FY2025'; Sales = (224, 66837); EBIT = (-56402, -73321) },
    @{ Years = 'FY2011-FY2018'; Sales = (0, 13757.400, 9026.325, 0, 3080, 0, 0, 0); EBIT = (-27906.601, -24605.893, -21810.629, -22836.594, -20335.842, -14331.743, -15218.433, -16313.981) },
    @{ Years = 'FY2012-FY2018'; Sales = (13757.400, 9026.325, 0, 3080, 0, 0, 0); EBIT = (-24605.893, -21810.629, -22836.594, -20335.842, -14331.743, -15218.433, -16313.981) }
)

if (([decimal]2.5 * [decimal]4) -ne [decimal]10) { throw 'Decimal arithmetic check failed.' }
$spend = @{}
foreach ($d in $deliveries) {
    $spend[$d.Year] = [decimal]$d.Pounds * [decimal]$d.Price
    '{0}: {1:N3} million dollars' -f $d.Year, $spend[$d.Year]
}
foreach ($cycle in $downturns) {
    '{0}-{1}: spending change {2:P2}' -f $cycle.Peak, $cycle.Trough, (($spend[$cycle.Trough] / $spend[$cycle.Peak]) - 1)
}
foreach ($window in $marginWindows) {
    $revenue = [decimal]0
    $ebit = [decimal]0
    for ($i = 0; $i -lt $window.Sales.Count; $i++) {
        $revenue += [decimal]$window.Sales[$i]
        $ebit += [decimal]$window.EBIT[$i]
    }
    '{0}: total EBIT {1:N3}, total sales {2:N3}, weighted operating margin {3:P2}' -f $window.Years, $ebit, $revenue, ($ebit / $revenue)
}
'Operating margins: FY2012 {0:P2}; FY2024 {1:P2}; FY2025 {2:P2}; FY2026 {3:P2}' -f ([decimal]-24605.893 / [decimal]13757.4), ([decimal]-56402 / [decimal]224), ([decimal]-73321 / [decimal]66837), ([decimal]-133147 / [decimal]37250)


$producerReceipts = @{}
foreach ($observation in $producerSales) {
    $producerReceipts[$observation.Year] = [decimal]$observation.Pounds * [decimal]$observation.Price
    '{0} U.S. domestic producer sales: {1:N3} million dollars' -f $observation.Year, $producerReceipts[$observation.Year]
}
'Domestic producer percentage changes: 2008-09 {0:P2}; 2013-18 {1:P2}; 2024-25 {2:P2}' -f (($producerReceipts[2009] / $producerReceipts[2008]) - 1), (($producerReceipts[2018] / $producerReceipts[2013]) - 1), (($producerReceipts[2025] / $producerReceipts[2024]) - 1)
'Domestic concentrate / operating ISR nameplate ceilings: 2008 {0:P1}; 2010 {1:P1}; 2012 {2:P1}; 2018 {3:P1}; 2024 {4:P1}; 2025 {5:P1}' -f ([decimal]3.9 / [decimal]8.5), ([decimal]4.2 / [decimal]11.8), ([decimal]4.146 / [decimal]10.8), ([decimal]1.447 / [decimal]10.9), ([decimal]0.657 / [decimal]14.1), ([decimal]2.109 / [decimal]13.3)
