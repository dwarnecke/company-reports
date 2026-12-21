$ErrorActionPreference = 'Stop'

# All cash amounts below are USD million unless a source currency is stated.
$ecbUSD = [decimal]1.0704
$ecbSGD = [decimal]1.3944
$ecbCAD = [decimal]1.5461
$bushelTonnes = [decimal]60 / [decimal]2204.62262185
$oilLb = [decimal]11.85
$mealLb = [decimal]47.2
$soyPrices = @(
    @{Period='2022/23'; Bean=14.20; Oil=0.6526; Meal=451.91},
    @{Period='2024/25'; Bean=10.00; Oil=0.4759; Meal=300.33},
    @{Period='2026/27'; Bean=12.10; Oil=0.68; Meal=340}
)

foreach ($year in $soyPrices) {
    $perBushel = $oilLb * [decimal]$year.Oil + $mealLb / 2000 * [decimal]$year.Meal - [decimal]$year.Bean
    '{0} U.S. standardized raw crush benchmark ${1:N2}/bu or ${2:N2}/t' -f $year.Period,$perBushel,($perBushel / $bushelTonnes)
}

$soyRawBunge = ([decimal](33065-29263)-[decimal]18.453*10-[decimal]2.841*42)/[decimal]34.026
$softRawBunge = ([decimal](12301-10651)-[decimal]3.445*12-[decimal]2.619*55)/[decimal]10.377
$grainRawBunge = [decimal](20555-19362)/[decimal]74.216
'Bunge 9M2026 raw residuals in USD/t, soy {0:N2}, soft {1:N2}, grain {2:N2}' -f $soyRawBunge,$softRawBunge,$grainRawBunge
'Viterra group gross contribution after reported COGS $/marketed t, 1H2024 {0:N2}, 1H2023 {1:N2}' -f ([decimal]473/[decimal]62.3),([decimal]889/[decimal]63.9)
'Olam origination EBIT/t after cost, USD, 2025 {0:N2}, 2024 {1:N2}, normal range {2:N2} to {3:N2}' -f ([decimal]139.2/[decimal]46.2*$ecbUSD/$ecbSGD),([decimal]214.5/[decimal]37.3*$ecbUSD/$ecbSGD),([decimal]5*$ecbUSD/$ecbSGD),([decimal]8*$ecbUSD/$ecbSGD)
'Canada canola seed USD/t, 2024/25 {0:N2}, 2025/26 {1:N2}, 2026/27 {2:N2}' -f (677*$ecbUSD/$ecbCAD),(711*$ecbUSD/$ecbCAD),(805*$ecbUSD/$ecbCAD)
'CHS Evansville scale {0:N3} Mt, ${1:N0}/annual tonne of capacity' -f ([decimal]119*2/3*$bushelTonnes),([decimal]700/([decimal]119*2/3*$bushelTonnes))
'Olam Agri FY25 observed after-tax proxy {0:P2}, Processing & Value-added after-tax proxy {1:P2}' -f ([decimal]923.5*[decimal]0.75/(([decimal]7463+6720)/2)),([decimal]610.5*[decimal]0.75/(([decimal]2409+2510)/2))

$viterraDecCurrent = [decimal]11691
$viterraDecCash = [decimal]688
$viterraDecOpLiab = [decimal](8489-3653)
$viterraJunCurrent = [decimal]10897
$viterraJunCash = [decimal]1455
$viterraJunOpLiab = [decimal](6280-2476)
'Viterra operating WC before minimum cash and inventory facilities, Dec 2024 {0:N0}, June 2025 {1:N0}' -f ($viterraDecCurrent-$viterraDecCash-$viterraDecOpLiab),($viterraJunCurrent-$viterraJunCash-$viterraJunOpLiab)
