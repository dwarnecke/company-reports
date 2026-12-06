$ErrorActionPreference = 'Stop'

# Aurora Q3 2026 10-Q cover and Notes 6 and 10. Share inputs below are in millions.
$classA = [decimal]1730329427 / 1000000
$classB = [decimal]290118430 / 1000000
$restrictedStockUnits = [decimal]109
$options = [decimal]77
$averageStrike = [decimal]'2.26'
# The October 28 ATM prospectus provides this October 27 price solely for illustration.
$illustrativeSharePrice = [decimal]'5.12'
$fiscal2022BasicShares = [decimal]1166
$fiscal2025BasicShares = [decimal]1943
$publicSale2024 = [decimal]134
$privateSale2023 = [decimal]222
$publicSale2023 = [decimal]84
$atm2025 = [decimal]151
$atmNineMonths2026 = [decimal]39

# American Trucking Trends 2026 press release, US revenue in USD billions and tons in billions.
$industryRevenue2025 = [decimal]'936.4'
$industryRevenue2024 = [decimal]906
$industryTons2025 = [decimal]'11.46'
$industryTons2024 = [decimal]'11.27'

# September 2026 Aurora Analyst and Investor Day, illustrative commercial inputs.
$taasMiles = [decimal]200000
$taasPrice = [decimal]'2.00'
$daasMiles = [decimal]250000
$daasPrice = [decimal]'0.85'
$targetGrossMargin = [decimal]'0.60'
$targetYearEndFleet = [decimal]30000

$basicShares = $classA + $classB
$grossOptionsAndUnits = $options + $restrictedStockUnits
$optionExerciseCash = $options * $averageStrike
$netOptions = 0D
if ($illustrativeSharePrice -gt $averageStrike) {
    $netOptions = $options - ($optionExerciseCash / $illustrativeSharePrice)
}

'October 21 reported basic economic shares (millions): {0}' -f $basicShares
'September awards overhang before strike, vesting and subsequent movements (millions): {0}' -f $grossOptionsAndUnits
'October basic plus September awards, gross (millions): {0}' -f ($basicShares + $grossOptionsAndUnits)
'Gross option strike proceeds at average strike (USDm): {0}' -f $optionExerciseCash
'Illustrative share count using net options and gross RSUs (millions): {0:F3}' -f ($basicShares + $restrictedStockUnits + $netOptions)
'October 2026 basic share growth vs FY22 (%): {0:F1}' -f (($basicShares / $fiscal2022BasicShares - 1) * 100)
'October 2026 basic share growth vs FY25 (%): {0:F1}' -f (($basicShares / $fiscal2025BasicShares - 1) * 100)
'Disclosed offering shares sold 2023 through 9M26 (millions): {0}' -f ($privateSale2023 + $publicSale2023 + $publicSale2024 + $atm2025 + $atmNineMonths2026)
'ATA 2025 trucking revenue growth (%): {0:F1}' -f (($industryRevenue2025 / $industryRevenue2024 - 1) * 100)
'ATA 2025 trucking tonnage growth (%): {0:F1}' -f (($industryTons2025 / $industryTons2024 - 1) * 100)
'Illustrative annual TaaS revenue per truck (USD): {0:F0}' -f ($taasMiles * $taasPrice)
'Illustrative annual DaaS revenue per truck (USD): {0:F0}' -f ($daasMiles * $daasPrice)
'DaaS illustrative maximum COGS per mile at stated price and margin (USD): {0:F2}' -f ($daasPrice * (1 - $targetGrossMargin))
'DaaS illustrative annualized exit fleet revenue at 30,000 fully utilized trucks (USD): {0:F0}' -f ($targetYearEndFleet * $daasMiles * $daasPrice)
