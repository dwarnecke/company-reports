$ErrorActionPreference = 'Stop'

# Gross revenue sizing only. Volumes are billions of US dollars and approximate
# checkouts are billions of transactions. Yields include pass-through fees.
$outcomes = @(
    [pscustomobject]@{ Id = 'A'; Probability = [decimal]0.45; Volume5 = [decimal]400; Volume10 = [decimal]580; Yield = [decimal]0.0155; Other5 = [decimal]1.20; Other10 = [decimal]1.40 }
    [pscustomobject]@{ Id = 'B'; Probability = [decimal]0.25; Volume5 = [decimal]510; Volume10 = [decimal]900; Yield = [decimal]0.0150; Other5 = [decimal]1.80; Other10 = [decimal]2.20 }
    [pscustomobject]@{ Id = 'C'; Probability = [decimal]0.15; Volume5 = [decimal]260; Volume10 = [decimal]310; Yield = [decimal]0.0148; Other5 = [decimal]1.25; Other10 = [decimal]1.30 }
    [pscustomobject]@{ Id = 'D'; Probability = [decimal]0.07; Volume5 = [decimal]380; Volume10 = [decimal]550; Yield = [decimal]0.0155; Other5 = [decimal]0.80; Other10 = [decimal]0.90 }
)
$distressProbability = [decimal]0.08
$worldpayPos2030 = [decimal]33700
$worldpayEcommerce2030 = [decimal]11000
$marketGrowthBeyond2030 = [decimal]0.037
$globalTicket2036 = [decimal]60
$shift4Ticket2036 = [decimal]80
$period5VolumeCycleCut = [decimal]0.05
$annualSteps = 6
$ltmRevenue = [decimal]4.924
$ltmVolume = [decimal]237

if (([decimal]200 * [decimal]0.015 + [decimal]1) -ne [decimal]4) {
    throw 'Decimal calculation check failed.'
}
$marketSales = $worldpayPos2030 + $worldpayEcommerce2030
for ($year = 1; $year -le $annualSteps; $year++) {
    $marketSales *= 1 + $marketGrowthBeyond2030
}
$checkouts = $marketSales / $globalTicket2036
$sum = $distressProbability
'Market 2036 USD tn: {0:N1}; checkouts bn: {1:N0}; TTM revenue USD bn: {2}; volume USD bn: {3}' -f ($marketSales / 1000), $checkouts, $ltmRevenue, $ltmVolume
foreach ($outcome in $outcomes) {
    $sum += $outcome.Probability
    $revenue5 = $outcome.Volume5 * $outcome.Yield + $outcome.Other5
    $revenue10 = $outcome.Volume10 * $outcome.Yield + $outcome.Other10
    $firmCheckouts = $outcome.Volume10 / $shift4Ticket2036
    $volumeBeforePeriod5Cycle = $outcome.Volume5 / (1 - $period5VolumeCycleCut)
    '{0}: P5 USD bn {1:N2}; P10 USD bn {2:N2}; checkouts bn {3:N2}; share {4:P2}; P5 unshocked volume USD bn {5:N1}' -f $outcome.Id, $revenue5, $revenue10, $firmCheckouts, ($firmCheckouts / $checkouts), $volumeBeforePeriod5Cycle
}
if ($sum -ne [decimal]1) { throw "Probabilities sum to $sum." }
'Probabilities sum to {0:N2}.' -f $sum
