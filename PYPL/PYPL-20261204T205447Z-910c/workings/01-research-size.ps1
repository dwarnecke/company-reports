$ErrorActionPreference = 'Stop'

# USD billions except ticket sizes, which are USD per order.
# Worldpay GPR 2026, methodology and global e-commerce size through 2030.
$market2030 = [decimal]11000
$nominalMarketGrowth = [decimal]0.05
$yearsAfter2030 = 6
$marketTicket = [decimal]85
$paypalTicket = [decimal]80
$paypalVolumeInSurveyMarkets = [decimal]0.98
$marketPosPaymentApps2030 = [decimal]15600
$marketPosPaymentAppShare2030 = [decimal]0.46
$marketPosGrowth = [decimal]0.04
$marketPosTicket = [decimal]45
$paypalPosTicket = [decimal]55
$paypalPosVolume2036 = @{ A = 200; B = 450; C = 140; D = 190 }

# Judgmental middle-case inputs. Four going concerns plus a separate distress path.
# Each period has branded online TPV, branded take rate, online PSP TPV,
# online PSP take rate, and all remaining revenue.
$outcomes = @(
    @{ ID = 'A'; Probability = [decimal]0.50; P5 = 640, 0.0255d, 1000, 0.0152d, 10.5d; P10 = 780, 0.0245d, 1300, 0.0145d, 13 }
    @{ ID = 'B'; Probability = [decimal]0.20; P5 = 820, 0.026d, 1140, 0.0155d, 12.5d; P10 = 1220, 0.0255d, 1660, 0.015d, 17.5d }
    @{ ID = 'C'; Probability = [decimal]0.25; P5 = 420, 0.023d, 960, 0.0138d, 9; P10 = 330, 0.02d, 1160, 0.0125d, 10.5d }
    @{ ID = 'D'; Probability = [decimal]0.04; P5 = 580, 0.0238d, 980, 0.015d, 9.5d; P10 = 670, 0.0225d, 1260, 0.0143d, 11.8d }
    @{ ID = 'E'; Probability = [decimal]0.01 }
)

if (([decimal]100 * [decimal]1.05 * [decimal]1.05) -ne [decimal]110.25) {
    throw 'Decimal arithmetic check failed.'
}

$market2036 = $market2030
$marketPos2036 = $marketPosPaymentApps2030 / $marketPosPaymentAppShare2030
for ($year = 0; $year -lt $yearsAfter2030; $year++) {
    $market2036 *= 1 + $nominalMarketGrowth
    $marketPos2036 *= 1 + $marketPosGrowth
}
$marketOrders = $market2036 / $marketTicket
$allMarketOrders = $marketOrders + $marketPos2036 / $marketPosTicket
'Period 10 market online sales USD billions: {0:N2}' -f $market2036
'Period 10 market purchase orders in billions: {0:N2}' -f $marketOrders
'Period 10 market POS sales USD billions: {0:N2}' -f $marketPos2036
'Period 10 market online and in-store orders in billions: {0:N2}' -f $allMarketOrders
'| ID | P5 revenue USD bn | P10 revenue USD bn | P10 online orders bn | P10 online share | P10 all orders bn | P10 all orders share |'
'|---|---:|---:|---:|---:|---:|---:|'

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    if (-not $outcome.P5) { continue }
    $b5, $br5, $p5, $pr5, $o5 = [decimal[]]$outcome.P5
    $b10, $br10, $p10, $pr10, $o10 = [decimal[]]$outcome.P10
    $period5Revenue = $b5 * $br5 + $p5 * $pr5 + $o5
    $period10Revenue = $b10 * $br10 + $p10 * $pr10 + $o10
    $period10Orders = ($b10 + $p10) * $paypalVolumeInSurveyMarkets / $paypalTicket
    $period10AllOrders = $period10Orders + [decimal]$paypalPosVolume2036[$outcome.ID] * $paypalVolumeInSurveyMarkets / $paypalPosTicket
    '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:P2} | {5:N2} | {6:P2} |' -f $outcome.ID, $period5Revenue, $period10Revenue, $period10Orders, ($period10Orders / $marketOrders), $period10AllOrders, ($period10AllOrders / $allMarketOrders)
}
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities must sum to 1.' }
'Total probability: {0:N2}' -f $probabilitySum
