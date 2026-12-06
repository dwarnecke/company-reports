# CPB Stage 07: report presentation checks
# Inputs are copied from the final review and research tables.
# Units are USD millions except per-share amounts; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic smoke test required by the analytical policy.
$smoke = [decimal]100 / [decimal]1.10
if ([math]::Abs([double]($smoke - [decimal]90.90909090909090909090909091)) -gt 0.000000001) {
    throw 'Decimal arithmetic smoke test failed.'
}

$totalRevenue = [decimal]'9744'
$mealsRevenue = [decimal]'5928'
$mealsPriorRevenue = [decimal]'6179'
$mealsOperatingIncome = [decimal]'943'
$snacksRevenue = [decimal]'3816'
$snacksPriorRevenue = [decimal]'4074'
$snacksOperatingIncome = [decimal]'386'
$unallocated = [decimal]'-410' + [decimal]'-67'

$outcomes = @(
    [pscustomobject]@{Name='Brand Renewal'; Probability=[decimal]'0.28'; Value=[decimal]'32.414109792'},
    [pscustomobject]@{Name='Portfolio Reset'; Probability=[decimal]'0.46'; Value=[decimal]'20.279761364'},
    [pscustomobject]@{Name='Elasticity Trap'; Probability=[decimal]'0.23'; Value=[decimal]'8.954894574'},
    [pscustomobject]@{Name='Funding Break'; Probability=[decimal]'0.03'; Value=[decimal]'0'}
)

$probabilitySum = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $weightedValue += $outcome.Probability * $outcome.Value
}

$quote = [decimal]'22.77'
$rangeLow = ($outcomes | Measure-Object -Property Value -Minimum).Minimum
$rangeHigh = ($outcomes | Measure-Object -Property Value -Maximum).Maximum

"SMOKE|{0:N12}" -f $smoke
"SEGMENT|Meals share={0:P6}|growth={1:P6}|margin={2:P6}" -f ($mealsRevenue/$totalRevenue),(($mealsRevenue/$mealsPriorRevenue)-[decimal]1),($mealsOperatingIncome/$mealsRevenue)
"SEGMENT|Snacks share={0:P6}|growth={1:P6}|margin={2:P6}" -f ($snacksRevenue/$totalRevenue),(($snacksRevenue/$snacksPriorRevenue)-[decimal]1),($snacksOperatingIncome/$snacksRevenue)
"SEGMENT|Unallocated and restructuring={0:N0}" -f $unallocated
"VALUATION|probability sum={0:N12}|weighted={1:N12}|rounded whole={2:N0}" -f $probabilitySum,$weightedValue,$weightedValue
"QUOTE|close={0:N2}|rounded whole={1:N0}|range={2:N2} to {3:N2}|premium to weighted={4:P6}" -f $quote,$quote,$rangeLow,$rangeHigh,(($quote/$weightedValue)-[decimal]1)
