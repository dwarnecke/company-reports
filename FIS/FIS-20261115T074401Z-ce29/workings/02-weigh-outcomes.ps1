# FIS weigh-stage calculations. All dollar inputs are USD millions.
# Primary inputs: FIS 2025 Form 10-K, September 2026 Form 10-Q,
# and the November 2026 Q3 earnings presentation.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) { return [math]::Round(($numerator / $denominator) * (D '100'), 2) }

if (((D '10') / (D '4')) -ne (D '2.5')) { throw 'Decimal arithmetic test failed.' }
"DECIMAL TEST: 10 / 4 = $((D '10') / (D '4'))"

# Current management framework and sizing checks.
$revenue2026Mid = ((D '13445') + (D '13505')) / (D '2')
$revenue2027Low = $revenue2026Mid * ((D '1') - (D '0.005'))
$revenue2027High = $revenue2026Mid * ((D '1') + (D '0.010'))
$nonRecurringDragLow = $revenue2026Mid * (D '0.025')
$nonRecurringDragHigh = $revenue2026Mid * (D '0.030')
$issuerCostSynergy = D '125'
$issuerRevenueSynergy = D '45'
$incrementalCyberCapex = D '50'
$workingCapitalProgram = D '250'
$febRevenueMid = ((D '13770') + (D '13850')) / (D '2')
$novRevenueMid = $revenue2026Mid
$febEbitdaMid = ((D '5800') + (D '5860')) / (D '2')
$novEbitdaMid = ((D '5565') + (D '5605')) / (D '2')
$febEpsMid = ((D '6.22') + (D '6.32')) / (D '2')
$novEpsMid = ((D '5.82') + (D '5.89')) / (D '2')

"`nMANAGEMENT FRAMEWORK SIZING"
"2026 revenue midpoint = $revenue2026Mid"
"2027 revenue at -0.5% = $revenue2027Low"
"2027 revenue at +1.0% = $revenue2027High"
"2.5%-3.0% non-recurring drag = $nonRecurringDragLow to $nonRecurringDragHigh"
'$125 cost synergy as % of 2026 revenue midpoint = ' + (Pct $issuerCostSynergy $revenue2026Mid) + '%'
'$45 revenue synergy as % of 2026 revenue midpoint = ' + (Pct $issuerRevenueSynergy $revenue2026Mid) + '%'
'$50 incremental cyber capex as % of 2026 revenue midpoint = ' + (Pct $incrementalCyberCapex $revenue2026Mid) + '%'
'>$250 working-capital program as % of 2026 revenue midpoint = ' + (Pct $workingCapitalProgram $revenue2026Mid) + '%'
"February-to-November revenue midpoint revision = $($novRevenueMid - $febRevenueMid), or $(Pct ($novRevenueMid - $febRevenueMid) $febRevenueMid)%"
"February-to-November adjusted EBITDA midpoint revision = $($novEbitdaMid - $febEbitdaMid), or $(Pct ($novEbitdaMid - $febEbitdaMid) $febEbitdaMid)%"
"February-to-November adjusted EPS midpoint revision = $($novEpsMid - $febEpsMid), or $(Pct ($novEpsMid - $febEpsMid) $febEpsMid)%"

# Illustrative TTM normalized bridge used only to calibrate outcome owner-cash
# margins. Purchase-accounting amortization remains in net income and is
# reversed through the D&A add-back. The 11.2% rate is management's FY2026
# adjusted effective-tax outlook; this is not a DCF tax schedule.
$ttmRevenue = D '12938'
$ttmReportedNetIncome = D '3464'
$ttmEquityMethodIncome = D '2380'
$ttmAcqIntegration = D '718'
$ttmImpairments = D '118'
$ttmSaleLoss = D '20'
$taxRate = D '0.112'
$afterTaxFactor = (D '1') - $taxRate
$normalizedNetIncome = $ttmReportedNetIncome - $ttmEquityMethodIncome + (($ttmAcqIntegration + $ttmImpairments + $ttmSaleLoss) * $afterTaxFactor)
$ttmDA = D '2437'
$ttmCapex = D '1454'
$normalizedWC = $ttmRevenue * (D '0.02')
$ttmOtherReinvestment = D '457'
$normalizedOwnerCashBeforeBorrowing = $normalizedNetIncome + $ttmDA - $ttmCapex - $normalizedWC - $ttmOtherReinvestment

"`nILLUSTRATIVE NORMALIZED TTM CALIBRATION"
"Normalized NI = 3,464 - 2,380 + (718 + 118 + 20) * (1 - 11.2%) = $normalizedNetIncome"
"Normalized NI margin = $(Pct $normalizedNetIncome $ttmRevenue)%"
"Owner cash before net borrowing using 2% normalized WC investment = $normalizedOwnerCashBeforeBorrowing"
"Owner-cash margin before net borrowing = $(Pct $normalizedOwnerCashBeforeBorrowing $ttmRevenue)%"

# Outcome probabilities are unconditional subjective judgments.
$probabilities = [ordered]@{
    O1 = D '0.15'
    O2 = D '0.17'
    O3 = D '0.38'
    O4 = D '0.20'
    O5 = D '0.08'
    O6 = D '0.02'
}
$probabilityTotal = D '0'
foreach ($id in $probabilities.Keys) { $probabilityTotal += $probabilities[$id] }
if ($probabilityTotal -ne (D '1')) { throw "Probabilities sum to $probabilityTotal, not 1." }

"`nPROBABILITIES"
foreach ($id in $probabilities.Keys) { "$id = $($probabilities[$id])" }
"Total = $probabilityTotal"

# Representative years 3-5 normalized owner-cash bridges as percentages of
# revenue. Positive net borrowing is a source; negative is debt repayment.
# O1 is shown after the transaction and balance-sheet reset; transaction sale
# proceeds and debt repayment must be modeled separately and counted once.
$bridges = @(
    [pscustomobject]@{ ID='O1'; Name='Portfolio separation'; NetIncome=D '12.0'; DA=D '17.0'; Capex=D '9.5'; WC=D '1.0'; Other=D '3.0'; NetBorrowing=D '0.0' }
    [pscustomobject]@{ ID='O2'; Name='Platform acceleration'; NetIncome=D '13.5'; DA=D '16.5'; Capex=D '10.0'; WC=D '1.5'; Other=D '3.5'; NetBorrowing=D '-1.0' }
    [pscustomobject]@{ ID='O3'; Name='Recurring normalization'; NetIncome=D '12.0'; DA=D '17.0'; Capex=D '10.5'; WC=D '1.0'; Other=D '3.5'; NetBorrowing=D '-1.5' }
    [pscustomobject]@{ ID='O4'; Name='Captive stagnation'; NetIncome=D '8.5'; DA=D '18.0'; Capex=D '11.0'; WC=D '0.0'; Other=D '3.5'; NetBorrowing=D '-0.5' }
    [pscustomobject]@{ ID='O5'; Name='Core displacement'; NetIncome=D '3.0'; DA=D '18.0'; Capex=D '12.0'; WC=D '-0.5'; Other=D '3.5'; NetBorrowing=D '0.5' }
    [pscustomobject]@{ ID='O6'; Name='Funding failure'; NetIncome=D '-5.0'; DA=D '18.0'; Capex=D '8.0'; WC=D '-2.0'; Other=D '1.5'; NetBorrowing=D '-15.0' }
)

"`nREPRESENTATIVE YEARS 3-5 OWNER-CASH BRIDGES (% of revenue)"
"ID | NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash margin"
foreach ($row in $bridges) {
    $ownerCashMargin = $row.NetIncome + $row.DA - $row.Capex - $row.WC - $row.Other + $row.NetBorrowing
    "$($row.ID) | $($row.NetIncome) | $($row.DA) | $($row.Capex) | $($row.WC) | $($row.Other) | $($row.NetBorrowing) | $ownerCashMargin"
}
