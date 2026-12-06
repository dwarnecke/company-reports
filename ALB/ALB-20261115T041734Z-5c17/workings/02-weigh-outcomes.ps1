$ErrorActionPreference = 'Stop'

# Albemarle weigh-stage calculations. Monetary amounts are USD millions.
# Margins are percentages of revenue. Outcome bridges are research judgments,
# not forecasts or DCF schedules; they are stated here so the later model stage
# can edit and rerun them without retyping arithmetic.

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F2([decimal]$x) { return $x.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture) }

$test = (D '1') + ((D '2') / (D '4'))
if ($test -ne (D '1.5')) { throw "Decimal arithmetic test failed: $test" }
"Decimal test: 1 + 2 / 4 = $(F2 $test) PASS"

# Research-stage TTM owner-cash bridge before the discretionary debt retirement.
$ttmRevenue = D '6153.172'
$ttmNICommon = D '514.881'
$ttmDA = D '645.720'
$ttmCapex = D '406.166'
$ttmWCInvestment = D '-172.748'
$ttmPreFinancingOwnerCash = $ttmNICommon + $ttmDA - $ttmCapex - $ttmWCInvestment
$ttmPreFinancingMargin = ($ttmPreFinancingOwnerCash / $ttmRevenue) * (D '100')
"`nTTM owner cash before net borrowing: USD $(F2 $ttmPreFinancingOwnerCash)m; margin $(F2 $ttmPreFinancingMargin)%"

# Company 2026 scenario midpoints, included only as observed operating sensitivity.
# These are adjusted EBITDA margins, not owner-cash margins and not adopted prices.
$companyScenarios = @(
    [ordered]@{ Label = 'Company ~$10/kg case'; Revenue = D '4200'; EBITDA = D '950' },
    [ordered]@{ Label = 'Company ~$20/kg case'; Revenue = D '5850'; EBITDA = D '2500' },
    [ordered]@{ Label = 'Company ~$30/kg case'; Revenue = D '7650'; EBITDA = D '4300' }
)
"`nCompany scenario midpoint adjusted EBITDA margins:"
foreach ($s in $companyScenarios) {
    $margin = ($s.EBITDA / $s.Revenue) * (D '100')
    "{0}: {1}%" -f $s.Label, (F2 $margin)
}

# Representative normalized owner-cash bridges by retained outcome.
# Owner cash = normalized common NI + D&A - capex - WC investment - other
# identified reinvestment + net borrowing. No SBC addback is made.
$outcomes = @(
    [ordered]@{ ID = 'O1'; Name = 'Disciplined brownfields'; Probability = D '0.47'; NI = D '11'; DA = D '10'; Capex = D '8'; WC = D '2'; OtherReinvestment = D '0'; NetBorrowing = D '0'; Range = '8% to 14%' },
    [ordered]@{ ID = 'O2'; Name = 'Resource squeeze'; Probability = D '0.24'; NI = D '22'; DA = D '8'; Capex = D '9'; WC = D '3'; OtherReinvestment = D '0'; NetBorrowing = D '0'; Range = '14% to 23%' },
    [ordered]@{ ID = 'O3'; Name = 'Supply saturation'; Probability = D '0.21'; NI = D '-1'; DA = D '11'; Capex = D '6'; WC = D '2'; OtherReinvestment = D '0'; NetBorrowing = D '0'; Range = '-3% to 6%' },
    [ordered]@{ ID = 'O4'; Name = 'License erosion'; Probability = D '0.07'; NI = D '-5'; DA = D '11'; Capex = D '6'; WC = D '2'; OtherReinvestment = D '0'; NetBorrowing = D '0'; Range = '-8% to 3%' },
    [ordered]@{ ID = 'O5'; Name = 'Funding break'; Probability = D '0.01'; NI = D '-18'; DA = D '12'; Capex = D '5'; WC = D '2'; OtherReinvestment = D '0'; NetBorrowing = D '0'; Range = 'below -10%' }
)

$probabilitySum = D '0'
"`nOutcome probability and representative owner-cash bridges (% of revenue):"
"ID | Probability | NI + D&A - capex - WC - other reinvestment + net borrowing = owner cash | range"
foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $ownerCash = $o.NI + $o.DA - $o.Capex - $o.WC - $o.OtherReinvestment + $o.NetBorrowing
    "{0} | {1} | {2} + {3} - {4} - {5} - {6} + {7} = {8}% | {9}" -f $o.ID, $o.Probability.ToString('0.00'), (F2 $o.NI), (F2 $o.DA), (F2 $o.Capex), (F2 $o.WC), (F2 $o.OtherReinvestment), (F2 $o.NetBorrowing), (F2 $ownerCash), $o.Range
}

$tolerance = D '0.000000001'
$difference = $probabilitySum - (D '1')
if ($difference -lt (D '0')) { $difference = -$difference }
if ($difference -gt $tolerance) {
    throw "Probabilities do not sum to one: $probabilitySum"
}
"Probability sum: $($probabilitySum.ToString('0.000000000')) PASS (tolerance 1e-9)"
