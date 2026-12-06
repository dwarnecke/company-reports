$ErrorActionPreference = 'Stop'

# Riksbank currency rates for 2026-12-04. Values are in SEK per unit of foreign currency.
$kronaPerDollar = [decimal]10.40274
$kronaPerEuro = [decimal]11.236
$warehouseMaximumEurMillions = [decimal]1400
$warehouseDrawnUsdMillions = [decimal]569
$courtPrincipalEquivalentSekMillions = [decimal]14300

# FY2025 Form 20-F F-7 to F-8, FY2024 and FY2025 equity excluding NCI.
$parentEquity2023 = [decimal]2192
$parentEquity2024 = [decimal]2086
$parentEquity2025 = [decimal]2507
$parentIncome2024 = [decimal]3
$parentIncome2025 = [decimal]-294

# November 17, 2026 Form 6-K interim notes 14, 15 and 18.
$issuedOrdinary = [decimal]380350154
$parentRsus = [decimal]3695727
$parentWarrantsAndOptions = [decimal]30663423
$classCOptions = [decimal]27808823
$classCOptionsPerOrdinary = [decimal]2
$legacyRsuEquivalents = [decimal]1994972
$legacyWarrantEquivalents = [decimal]24452652

# 2022 predecessor 5-year summary and cash flows, pp. 36-40. 2020 predecessor cash flows, p. 24.
# Monetary inputs in millions of SEK, in the order FY2019, FY2020, FY2021, FY2022.
$predecessor = [ordered]@{
    'Total net operating income, old presentation' = @(7202, 10094, 13948, 16707)
    'Revenue under FY2022 definition where confirmed' = @($null, $null, 15929, 19340)
    'Operating result' = @(-1044, -1538, -6595, -10470)
    'Net result' = @(-868, -1305, -7123, -10437)
    'D&A and impairment' = @(299.271, 418.249, 746, 1639)
    'SBC, cash-flow add-back' = @(4.788, 89.546, 529, 954)
    'Tangible capex' = @(186.263, 63.921, 245, 119)
    'Cash intangible investment' = @(234.059, 410.761, 643, 949)
    'Other working-capital investment' = @(100.562, 1147.239, 5727, 2129)
    'Customer loan cash investment' = @(9345.613, 12466.089, 21050, 10901)
    'Deposits, cash inflow' = @(-2294.116, 18562.508, 28811, 20832)
    'Business combination cash investment' = @(979.077, 142.467, 2218, 3578)
    'Cash flow from operations' = @(-8455.826, 1630.880, -3306, 2376)
}

$known = [decimal]18 / [decimal]9
if ($known -ne [decimal]2) { throw 'Currency division check failed.' }
function Convert-KronaToDollar($amount) {
    if ($null -ne $amount) { [decimal]::Round(([decimal]$amount / $kronaPerDollar), 1) }
}

$earlyRows = foreach ($row in $predecessor.GetEnumerator()) {
    [pscustomobject]@{
        Line = $row.Key
        FY19 = Convert-KronaToDollar $row.Value[0]
        FY20 = Convert-KronaToDollar $row.Value[1]
        FY21 = Convert-KronaToDollar $row.Value[2]
        FY22 = Convert-KronaToDollar $row.Value[3]
    }
}
$earlyRows | Format-Table -AutoSize

$oldMargins = foreach ($index in 0..3) {
    [decimal]$predecessor['Operating result'][$index] /
        [decimal]$predecessor['Total net operating income, old presentation'][$index] * 100
}
$pandemicAverage = ($oldMargins[0] + $oldMargins[1]) / 2
$tighteningAverage = ($oldMargins[2] + $oldMargins[3] - [decimal]323 / 2276 * 100 -
    [decimal]121 / 2811 * 100 - [decimal]230 / 3509 * 100) / 5
$usdPerEuro = $kronaPerEuro / $kronaPerDollar
[pscustomobject]@{
    SEKPerUSD = $kronaPerDollar
    USDPerEuro = [decimal]::Round($usdPerEuro, 6)
    WarehouseGrossUnusedCeilingUSDm = [decimal]::Round(($warehouseMaximumEurMillions * $usdPerEuro - $warehouseDrawnUsdMillions), 1)
    PriceRunnerCourtPrincipalUSDm = Convert-KronaToDollar $courtPrincipalEquivalentSekMillions
    ZeroStrikeParentDilutedShares = $issuedOrdinary + $parentRsus
    FullyConvertedDirectParentEquivalent = $issuedOrdinary + $parentRsus + $parentWarrantsAndOptions + $classCOptions / $classCOptionsPerOrdinary
    GrossPotentialIncludingLegacyEquivalents = $issuedOrdinary + $parentRsus + $parentWarrantsAndOptions + $classCOptions / $classCOptionsPerOrdinary + $legacyRsuEquivalents + $legacyWarrantEquivalents
    FY2019OperatingMarginPercent = [decimal]::Round($oldMargins[0], 2)
    FY2020OperatingMarginPercent = [decimal]::Round($oldMargins[1], 2)
    FY2021OperatingMarginPercent = [decimal]::Round($oldMargins[2], 2)
    FY2022OperatingMarginPercent = [decimal]::Round($oldMargins[3], 2)
    PandemicTwoYearAverageMarginPercent = [decimal]::Round($pandemicAverage, 2)
    MixedBasis2021To2025AverageMarginPercent = [decimal]::Round($tighteningAverage, 2)
    AllFundingCostCoverageTTM = [decimal]::Round(([decimal]734 - 21) / 734, 2)
    ReturnOnAverageParentEquityFY25Percent = [decimal]::Round(($parentIncome2025 * 100 / (($parentEquity2024 + $parentEquity2025) / 2)), 2)
    ReturnOnAverageParentEquityFY24Percent = [decimal]::Round(($parentIncome2024 * 100 / (($parentEquity2023 + $parentEquity2024) / 2)), 2)
} | Format-List
