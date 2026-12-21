$ErrorActionPreference = 'Stop'

# EIA Uranium Marketing Annual Report, tables S1a and S1b.
# Volumes in million pounds U3O8 equivalent; prices in US dollars per pound.
$dates = @('2008-2009', '2012-2018', '2024-2025')
$peakPounds = @([decimal]53.4, [decimal]57.5, [decimal]55.9)
$troughPounds = @([decimal]49.8, [decimal]40.3, [decimal]46.9)
$peakPrice = @([decimal]45.88, [decimal]54.99, [decimal]52.71)
$troughPrice = @([decimal]45.86, [decimal]38.81, [decimal]58.46)
$poundsOxidePerTonneU = [decimal]1.1792 * [decimal]2204.62262185
# Approximate output read from NEA/IAEA Uranium 2022, Fig. 2.5.
# December term price from Cameco monthly history. The products are indicative mine output values.
$worldPeakTonneU = @(41000, 58000)
$worldTroughTonneU = @(51000, 55000)
$worldPeakTerm = @([decimal]95, [decimal]56.50)
$worldTroughTerm = @([decimal]61, [decimal]32)

for ($i = 0; $i -lt $dates.Count; $i++) {
    $peakRevenue = $peakPounds[$i] * $peakPrice[$i]
    $troughRevenue = $troughPounds[$i] * $troughPrice[$i]
    Write-Output ('{0}: USD {1:F1}m to {2:F1}m ({3:P1}); volume {4:P1}; realized price {5:P1}' -f
        $dates[$i], $peakRevenue, $troughRevenue, ($troughRevenue / $peakRevenue - 1),
        ($troughPounds[$i] / $peakPounds[$i] - 1), ($troughPrice[$i] / $peakPrice[$i] - 1))
}
for ($i = 0; $i -lt $worldPeakTonneU.Count; $i++) {
    $peakValue = [decimal]$worldPeakTonneU[$i] * $poundsOxidePerTonneU * $worldPeakTerm[$i] / [decimal]1000000000
    $troughValue = [decimal]$worldTroughTonneU[$i] * $poundsOxidePerTonneU * $worldTroughTerm[$i] / [decimal]1000000000
    Write-Output ('World mine value proxy USD bn: {0:F2} to {1:F2}, change {2:P1}' -f $peakValue, $troughValue, ($troughValue / $peakValue - 1))
}
Write-Output ('WNA global mine output 2016 to 2020: {0:P1}' -f ([decimal]47731 / [decimal]63207 - 1))
Write-Output ('EIA total US uranium expenditures 2012 to 2021: {0:P1}' -f ([decimal]72.5 / [decimal]352.9 - 1))
Write-Output ('EIA US drilling holes 2008 to 2009: {0:P1}; footage {1:P1}' -f
    ([decimal]5679 / [decimal]9355 - 1), ([decimal]3742 / [decimal]5093 - 1))
Write-Output ('Uranium spot changes, 2007-10, 2011-16, 2024-25: {0:P1}, {1:P1}, {2:P1}' -f
    ([decimal]40.75 / [decimal]136 - 1), ([decimal]18 / [decimal]72.63 - 1), ([decimal]64.23 / [decimal]100.25 - 1))
