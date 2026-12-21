$ErrorActionPreference = 'Stop'

# Fiserv Investor Day slides 9 and 30, Fiserv Q4 2025 and Q3 2026 merchant slides.
$merchantRevenue = [decimal] 10.140
$merchantVolume = [decimal] 4600
$cloverRevenue = [decimal] 3.3
$cloverAnnualizedVolumeQ4 = [decimal] 329
$cloverAnnualizedVolumeQ3 = [decimal] 368
$cloverMerchantsMillions = [decimal] 0.910
$cloverValueAddedMix = [decimal] 0.25
$merchantLossMillions = [decimal] 128

# Adyen H2 2020 and 2025 releases, annual summaries. Ratios cancel the euro units.
$adyen2020 = [decimal[]] (684.2, 303600)
$adyen2025 = [decimal[]] (2364.2, 1394300)
# Clover and Square published U.S. prices for illustrative card-present settings.
$ticket = [decimal] 50
$cloverPrice = [decimal[]] (0.023, 0.10)
$squarePrice = [decimal[]] (0.026, 0.15)

function Get-BasisPoints([decimal] $Numerator, [decimal] $Denominator) { 10000 * $Numerator / $Denominator }
if ((Get-BasisPoints 1 100) -ne 100) { throw 'Basis point check failed.' }

'Merchant reported revenue / volume = {0:N1} bp' -f (Get-BasisPoints $merchantRevenue $merchantVolume)
'Clover FY25 revenue / Q4 annualized volume = {0:N1} bp' -f (Get-BasisPoints $cloverRevenue $cloverAnnualizedVolumeQ4)
'Clover Q3 annualized volume per merchant = ${0:N0}' -f (1000 * $cloverAnnualizedVolumeQ3 / $cloverMerchantsMillions)
'Clover FY25 revenue per merchant = ${0:N0}, VAS revenue about ${1:N3}bn' -f (1000 * $cloverRevenue / $cloverMerchantsMillions), ($cloverRevenue * $cloverValueAddedMix)
'Portfolio credit losses as fraction of volume = {0:N2} bp' -f (Get-BasisPoints ($merchantLossMillions / 1000) $merchantVolume)
'Adyen yield 2020 and 2025 = {0:N2} / {1:N2} bp' -f (Get-BasisPoints $adyen2020[0] $adyen2020[1]), (Get-BasisPoints $adyen2025[0] $adyen2025[1])
'Illustrative $50 ticket gross fees, Clover and Square = ${0:N2} / ${1:N2}' -f ($ticket * $cloverPrice[0] + $cloverPrice[1]), ($ticket * $squarePrice[0] + $squarePrice[1])
