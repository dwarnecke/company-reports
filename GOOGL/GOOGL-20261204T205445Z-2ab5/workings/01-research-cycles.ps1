$ErrorActionPreference = 'Stop'

# USD billions. Revenue and EBIT pairs from historical Alphabet/Google filings.
# 2020 margin peak/trough compares same quarter, with December 2019 through
# September 2020 used for the average. 2022 margins use fiscal years.
$episodes = @(
    @{ Name = '2022 digital ad slowdown'; Reference = [decimal[]] @(257.637, 78.714); Trough = [decimal[]] @(282.836, 74.842); Revenue = [decimal[]] @(257.637, 282.836, 307.394, 350.018); EBIT = [decimal[]] @(78.714, 74.842, 84.293, 112.390) },
    @{ Name = '2020 pandemic'; Reference = [decimal[]] @(38.944, 9.180); Trough = [decimal[]] @(38.297, 6.383); Revenue = [decimal[]] @(46.075, 41.159, 38.297, 46.173); EBIT = [decimal[]] @(9.266, 7.977, 6.383, 11.213) },
    @{ Name = '2009 financial crisis'; Reference = [decimal[]] @(21.796, 6.632); Trough = [decimal[]] @(23.651, 8.312); Revenue = [decimal[]] @(21.796, 23.651, 29.321); EBIT = [decimal[]] @(6.632, 8.312, 10.381) }
)

function Get-Margin([decimal] $OperatingIncome, [decimal] $Revenue) {
    $OperatingIncome / $Revenue
}

if ((Get-Margin 2.5 10) -ne [decimal] 0.25) { throw 'Known margin check failed.' }
foreach ($episode in $episodes) {
    [decimal] $totalRevenue = 0
    [decimal] $totalEbit = 0
    for ($i = 0; $i -lt $episode.Revenue.Count; $i++) {
        $totalRevenue += $episode.Revenue[$i]
        $totalEbit += $episode.EBIT[$i]
    }
    "{0}: reference {1:P1}, trough-period {2:P1}, revenue-weighted observation window {3:P1}" -f (
        $episode.Name
    ), (Get-Margin $episode.Reference[1] $episode.Reference[0]), (Get-Margin $episode.Trough[1] $episode.Trough[0]), (
        Get-Margin $totalEbit $totalRevenue
    )
}
