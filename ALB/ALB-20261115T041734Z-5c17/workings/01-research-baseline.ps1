$ErrorActionPreference = 'Stop'

# Albemarle research-stage calculations. All monetary inputs are USD millions
# unless otherwise stated. Filing inputs are kept here so later stages can edit
# and rerun the bridge without retyping arithmetic.

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) { return ($numerator / $denominator) * (D '100') }
function F3([decimal]$x) { return $x.ToString('0.000', [Globalization.CultureInfo]::InvariantCulture) }
function F2([decimal]$x) { return $x.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture) }

# Required arithmetic smoke test.
$test = (D '1') + ((D '2') / (D '4'))
if ($test -ne (D '1.5')) { throw "Decimal arithmetic test failed: $test" }
"Decimal test: 1 + 2 / 4 = $(F3 $test) PASS"

# FY2025 + nine months 2026 - nine months 2025.
$baseline = [ordered]@{
    Revenue = [ordered]@{ FY = D '5142.733'; CYTD = D '4725.141'; PYYTD = D '3714.702' }
    'Net income attributable to common' = [ordered]@{ FY = D '-677.378'; CYTD = D '970.747'; PYYTD = D '-221.512' }
    'Depreciation and amortization' = [ordered]@{ FY = D '658.678'; CYTD = D '482.010'; PYYTD = D '494.968' }
    'Capital expenditures' = [ordered]@{ FY = D '589.801'; CYTD = D '250.781'; PYYTD = D '434.416' }
    # Positive = cash investment; negative = release. Filing cash-flow signs are inverted.
    'Working-capital investment' = [ordered]@{ FY = D '-355.085'; CYTD = D '135.859'; PYYTD = D '-46.478' }
    'Stock-based compensation' = [ordered]@{ FY = D '36.627'; CYTD = D '25.295'; PYYTD = D '27.281' }
}

"`nTTM baseline (USDm):"
foreach ($name in $baseline.Keys) {
    $x = $baseline[$name]
    $ttm = $x.FY + $x.CYTD - $x.PYYTD
    "{0}: FY {1}; CYTD {2}; PYYTD {3}; TTM {4}" -f $name, (F3 $x.FY), (F3 $x.CYTD), (F3 $x.PYYTD), (F3 $ttm)
}

# Net borrowing = new debt less repayments. "Other" is already a signed net amount.
$netBorrowingFY2025 = (D '56.728') - (D '505.736') - (D '5.657')
$netBorrowingCYTD = (D '53.032') - (D '1331.231') - (D '13.394')
$netBorrowingPYYTD = (D '38.332') - (D '47.947') - (D '3.694')
$netBorrowingTTM = $netBorrowingFY2025 + $netBorrowingCYTD - $netBorrowingPYYTD

$niTTM = $baseline['Net income attributable to common'].FY + $baseline['Net income attributable to common'].CYTD - $baseline['Net income attributable to common'].PYYTD
$daTTM = $baseline['Depreciation and amortization'].FY + $baseline['Depreciation and amortization'].CYTD - $baseline['Depreciation and amortization'].PYYTD
$capexTTM = $baseline['Capital expenditures'].FY + $baseline['Capital expenditures'].CYTD - $baseline['Capital expenditures'].PYYTD
$wcInvestmentTTM = $baseline['Working-capital investment'].FY + $baseline['Working-capital investment'].CYTD - $baseline['Working-capital investment'].PYYTD
$ownerCashTTM = $niTTM + $daTTM - $capexTTM - $wcInvestmentTTM + $netBorrowingTTM

"`nMechanical owner-cash bridge (USDm; not normalized):"
"Net income common {0} + D&A {1} - capex {2} - WC investment {3} + net borrowing {4} = {5}" -f (F3 $niTTM), (F3 $daTTM), (F3 $capexTTM), (F3 $wcInvestmentTTM), (F3 $netBorrowingTTM), (F3 $ownerCashTTM)

# Five-year history. FY2023 WC inputs use the later recast presentation in the
# 2025 10-K, which separates the noncash inventory NRV charge from cash WC.
$history = @(
    [ordered]@{ Year = 2021; Revenue = D '3327.957'; NICommon = D '123.672'; DA = D '254.000'; Capex = D '953.667'; WCInvestment = D '-111.722'; SBC = D '18.800' },
    [ordered]@{ Year = 2022; Revenue = D '7320.104'; NICommon = D '2689.816'; DA = D '300.841'; Capex = D '1261.646'; WCInvestment = D '1414.702'; SBC = D '31.400' },
    [ordered]@{ Year = 2023; Revenue = D '9617.203'; NICommon = D '1573.476'; DA = D '429.944'; Capex = D '2154.542'; WCInvestment = D '905.982'; SBC = D '39.000' },
    [ordered]@{ Year = 2024; Revenue = D '5377.526'; NICommon = D '-1316.096'; DA = D '588.638'; Capex = D '1680.529'; WCInvestment = D '-852.905'; SBC = D '33.100' },
    [ordered]@{ Year = 2025; Revenue = D '5142.733'; NICommon = D '-677.378'; DA = D '658.678'; Capex = D '589.801'; WCInvestment = D '-355.085'; SBC = D '36.600' }
)

"`nFive-year ratios (% of revenue):"
"Year | common net margin | D&A | capex | WC investment | SBC"
foreach ($y in $history) {
    "{0} | {1}% | {2}% | {3}% | {4}% | {5}%" -f $y.Year, (F2 (Pct $y.NICommon $y.Revenue)), (F2 (Pct $y.DA $y.Revenue)), (F2 (Pct $y.Capex $y.Revenue)), (F2 (Pct $y.WCInvestment $y.Revenue)), (F2 (Pct $y.SBC $y.Revenue))
}

$fiveYearCapex = (D '0')
foreach ($y in $history) { $fiveYearCapex += $y.Capex }
"Five-year cumulative capex: USD $(F3 $fiveYearCapex)m"

# Q3 2026 Energy Storage volume/unit indicators.
$q3EnergyRevenue = D '1118.795'
$q3EnergyEbitda = D '559.806'
$q3LceKt = D '56'
$q3Kg = $q3LceKt * (D '1000000')
"`nQ3 2026 Energy Storage indicators:"
"Revenue/kg LCE-equivalent = USD $(F2 (($q3EnergyRevenue * (D '1000000')) / $q3Kg))"
"Adjusted EBITDA/kg LCE-equivalent = USD $(F2 (($q3EnergyEbitda * (D '1000000')) / $q3Kg))"
"Adjusted EBITDA margin = $(F2 (Pct $q3EnergyEbitda $q3EnergyRevenue))%"

# Latest balance-sheet asset/debt/share bridges.
$cash = D '1845.999'
$minimumOperatingCash = D '500.000'
$publicEquities = D '22.209'
$privateEquities = D '4.564'
$excessCash = $cash - $minimumOperatingCash
$excessAssets = $excessCash + $publicEquities + $privateEquities

$commonOutstanding = D '118.009849'
$mandatoryConversionShares = D '18.591'
$incrementalStockAwards = D '0.536'
$economicDilutedShares = $commonOutstanding + $mandatoryConversionShares + $incrementalStockAwards

"`nBalance-sheet/share bridges:"
"Excess cash = $(F3 $cash) - $(F3 $minimumOperatingCash) = $(F3 $excessCash) USDm"
"Excess assets = excess cash $(F3 $excessCash) + public equities $(F3 $publicEquities) + private equities $(F3 $privateEquities) = $(F3 $excessAssets) USDm"
"Economic diluted shares = common $(F3 $commonOutstanding) + mandatory conversion $(F3 $mandatoryConversionShares) + stock awards $(F3 $incrementalStockAwards) = $(F3 $economicDilutedShares)m"

# Industry-position sanity checks. USGS excludes undisclosed U.S. output, so
# these are explicitly approximate and not strict market shares.
$albLiKt = D '42'
$worldLiKtExUS = D '290'
$worldConsumptionKt = D '263'
"`nApproximate lithium scale checks:"
"ALB attributable mine output / ex-US world output = $(F2 (Pct $albLiKt $worldLiKtExUS))%"
"ALB attributable mine output / world consumption = $(F2 (Pct $albLiKt $worldConsumptionKt))%"

# Q3 2026 Specialties unit proxy. This is a segment margin, not a product-level
# unit margin, because the filing does not disclose product volumes.
$q3SpecialtiesRevenue = D '388.611'
$q3SpecialtiesEbitda = D '98.729'
"`nQ3 2026 Specialties indicator:"
"Adjusted EBITDA margin = $(F2 (Pct $q3SpecialtiesEbitda $q3SpecialtiesRevenue))%"

# Reserve-life sanity checks at 2025 attributable production. These are simple
# static ratios, not forecasts: no reserve additions, grade decline, or changes
# in annual production are assumed.
$magnoliaReserveKt = D '2658'
$magnoliaProductionKt = D '69'
$jbcReserveKt = D '2100'
$jbcProductionKt = D '57'
"`nStatic bromine reserve-life checks:"
"Magnolia reserves / 2025 production = $(F2 ($magnoliaReserveKt / $magnoliaProductionKt)) years"
"JBC attributable reserves / 2025 attributable production = $(F2 ($jbcReserveKt / $jbcProductionKt)) years"

# TTM unusual items from the FY2025 and nine-month 2026/2025 adjusted-EBITDA
# reconciliations. Positive output means an expense/loss; negative means a
# gain. The TTM formula is FY2025 + 9M2026 - 9M2025.
$unusual = [ordered]@{
    'Long-lived asset impairment' = [ordered]@{ FY = D '245.600'; CYTD = D '0'; PYYTD = D '0' }
    'Goodwill impairment' = [ordered]@{ FY = D '181.070'; CYTD = D '0'; PYYTD = D '181.070' }
    'Acquisition/divestiture costs' = [ordered]@{ FY = D '8.303'; CYTD = D '6.087'; PYYTD = D '5.091' }
    'Restructuring charges' = [ordered]@{ FY = D '7.893'; CYTD = D '41.241'; PYYTD = D '5.772' }
    'Strategic cost initiative' = [ordered]@{ FY = D '0'; CYTD = D '30.617'; PYYTD = D '0' }
    'Divestiture loss/(gain)' = [ordered]@{ FY = D '0'; CYTD = D '52.718'; PYYTD = D '0' }
    'Non-operating pension and OPEB' = [ordered]@{ FY = D '17.710'; CYTD = D '3.279'; PYYTD = D '0.978' }
    'Public-equity mark loss/(gain)' = [ordered]@{ FY = D '-11.137'; CYTD = D '6.838'; PYYTD = D '-3.144' }
    'Other unusual expense/(gain)' = [ordered]@{ FY = D '41.423'; CYTD = D '21.862'; PYYTD = D '13.038' }
    'Debt-extinguishment loss/(gain)' = [ordered]@{ FY = D '7.471'; CYTD = D '-12.543'; PYYTD = D '0' }
}

"`nTTM unusual items (USDm; expense/loss positive):"
foreach ($name in $unusual.Keys) {
    $x = $unusual[$name]
    $ttm = $x.FY + $x.CYTD - $x.PYYTD
    "{0}: FY {1}; CYTD {2}; PYYTD {3}; TTM {4}" -f $name, (F3 $x.FY), (F3 $x.CYTD), (F3 $x.PYYTD), (F3 $ttm)
}
