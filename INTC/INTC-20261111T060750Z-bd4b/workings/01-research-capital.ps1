$ErrorActionPreference = 'Stop'

# Intel capital, liquidity and share-count calculations. USD millions except shares.
function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }

$known = (D '10') / (D '4')
if ($known -ne (D '2.5')) { throw "Decimal arithmetic smoke test failed: $known" }

$cash = D '21846'
$shortTermInvestments = D '32159'
$restrictedCash = D '552'       # excluded; it is outside cash and short-term investments
$minimumOperatingLiquidity = D '10000'  # judgment, not a sourced company minimum
$excessCashAndSTInvestments = $cash + $shortTermInvestments - $minimumOperatingLiquidity

$shortTermDebt = D '3817'
$longTermDebt = D '46317'
$totalDebtCarryingValue = $shortTermDebt + $longTermDebt

Write-Output 'LIQUIDITY AND DEBT AT 2026-09-26 (USD millions)'
Write-Output ("Cash {0} + short-term investments {1} - minimum operating liquidity judgment {2} = excess {3}" -f $cash, $shortTermInvestments, $minimumOperatingLiquidity, $excessCashAndSTInvestments)
Write-Output ("Short-term debt {0} + long-term debt {1} = carrying value {2}" -f $shortTermDebt, $longTermDebt, $totalDebtCarryingValue)
Write-Output ("Restricted cash excluded from excess assets: {0}" -f $restrictedCash)

# Contractual principal schedule starts with the 2025 10-K schedule, removes the
# $2.5 billion 2026 maturity repaid in 2026, and adds the September 2026 notes.
$maturities = [ordered]@{
    '2027' = D '3826'
    '2028' = D '3173'
    '2029' = D '3288'
    '2030' = D '2750'
    '2031+' = (D '31698') + (D '6500')
}
$principalTotal = (D '0')
foreach ($amount in $maturities.Values) { $principalTotal += $amount }
Write-Output ''
Write-Output 'DERIVED DEBT PRINCIPAL MATURITIES AT 2026-09-26 (USD millions)'
foreach ($year in $maturities.Keys) { Write-Output ("{0}: {1}" -f $year, $maturities[$year]) }
Write-Output ("Total principal: {0}; carrying value: {1}; difference (discounts/hedges): {2}" -f $principalTotal, $totalDebtCarryingValue, ($principalTotal - $totalDebtCarryingValue))

$coverShares = D '5315'             # common shares outstanding, 2026-10-23
$q3IncrementalDilutiveShares = D '63' # Q3 2026 treasury-stock-method increment
$bestSupportedDilutedShares = $coverShares + $q3IncrementalDilutiveShares
$contingentGovernmentEscrowShares = D '66'
$governmentWarrants = D '241'
Write-Output ''
Write-Output 'SHARE COUNT (millions)'
Write-Output ("Cover shares {0} + Q3 incremental dilution {1} = valuation-date proxy {2}" -f $coverShares, $q3IncrementalDilutiveShares, $bestSupportedDilutedShares)
Write-Output ("Excluded contingent government escrow shares: {0}; excluded conditional government warrants: {1}" -f $contingentGovernmentEscrowShares, $governmentWarrants)

# Consolidated unnormalized pre-tax operating return. This is only a scale check,
# not a normalized ROIC; total equity includes non-controlling interests.
$ttmOperatingIncome = (D '-2214') + (D '1182') - (D '-2794')
$capitalDec2025 = (D '46585') + (D '126360') - ((D '14265') + (D '23151'))
$capitalSep2026 = (D '50134') + (D '131556') - ((D '21846') + (D '32159'))
$averageCapital = ($capitalDec2025 + $capitalSep2026) / (D '2')
$pretaxReturnPct = [decimal]::Round(($ttmOperatingIncome / $averageCapital) * (D '100'), 2)
Write-Output ''
Write-Output 'UNNORMALIZED CONSOLIDATED PRE-TAX OPERATING RETURN SCALE CHECK'
Write-Output ("TTM operating income {0}; average debt + total equity - cash/ST investments {1}; return {2}%" -f $ttmOperatingIncome, $averageCapital, $pretaxReturnPct)
