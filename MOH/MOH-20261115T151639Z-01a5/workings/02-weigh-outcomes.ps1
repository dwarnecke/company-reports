$ErrorActionPreference = 'Stop'

# Molina Healthcare (MOH) weigh-stage calculations.
# Units are USD millions except per-share amounts and percentages.
# Sources/inputs:
# - Molina 2025 Form 10-K and Q3 2026 Form 10-Q.
# - Molina 2026 Investor Day presentation (May 8, 2026).
# - Molina Q3 2026 earnings release and October 22, 2026 call.
# The outcome assumptions below are judgments, not company guidance.

# Required decimal-arithmetic smoke test.
$smoke = [decimal]7 / [decimal]4
if ($smoke -ne [decimal]1.75) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Decimal smoke test (7 / 4): $smoke"

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

# Forecast reliability checks. These do not determine an outcome by themselves;
# they discipline the probability placed on management's forward statements.
$initial2025AdjustedEpsGuide = [decimal]24.50
$actual2025AdjustedEps = [decimal]11.03
$epsGuideMiss = $actual2025AdjustedEps - $initial2025AdjustedEpsGuide
$epsGuideMissPct = Pct $epsGuideMiss $initial2025AdjustedEpsGuide

$investorDay2027Premium = [decimal]48.0
$q3Call2027Premium = [decimal]45.0
$premiumRevision = $q3Call2027Premium - $investorDay2027Premium
$premiumRevisionPct = Pct $premiumRevision $investorDay2027Premium

$investorDay2027EmbeddedHarvest = [decimal]4.50
$q3Call2027EmbeddedHarvest = [decimal]4.00
$embeddedHarvestRevision = $q3Call2027EmbeddedHarvest - $investorDay2027EmbeddedHarvest

Write-Output "`nForward-statement checks"
Write-Output ('2025 adjusted EPS: initial guide {0:N2}; actual {1:N2}; miss {2:N2} ({3:N2}%)' -f
    [double]$initial2025AdjustedEpsGuide, [double]$actual2025AdjustedEps,
    [double]$epsGuideMiss, [double]$epsGuideMissPct)
Write-Output ('2027 premium: May outlook {0:N1}B; October preliminary outlook {1:N1}B; revision {2:N1}B ({3:N2}%)' -f
    [double]$investorDay2027Premium, [double]$q3Call2027Premium,
    [double]$premiumRevision, [double]$premiumRevisionPct)
Write-Output ('2027 embedded-earnings harvest: May {0:N2}/share; October {1:N2}/share; revision {2:N2}/share' -f
    [double]$investorDay2027EmbeddedHarvest, [double]$q3Call2027EmbeddedHarvest,
    [double]$embeddedHarvestRevision)

# Published earnings sensitivity cross-check.
$valuationShares = [decimal]52.5
$medicaidMcrEpsPer100bp = [decimal]5.00
$afterTaxIncomePer100bp = $valuationShares * $medicaidMcrEpsPer100bp
$normalizedTaxRate = [decimal]0.25
$preTaxIncomePer100bp = $afterTaxIncomePer100bp / ([decimal]1 - $normalizedTaxRate)
$fy2025AllMcrEpsSensitivity = [decimal]6.20
$fy2025AllMcrAfterTaxSensitivity = $valuationShares * $fy2025AllMcrEpsSensitivity

Write-Output "`nMCR sensitivity"
Write-Output ('Medicaid 100 bp: {0:N2}/share = {1:N1} after tax; {2:N1} pre-tax at a 25% tax rate' -f
    [double]$medicaidMcrEpsPer100bp, [double]$afterTaxIncomePer100bp,
    [double]$preTaxIncomePer100bp)
Write-Output ('FY2025 consolidated one-point filing sensitivity: {0:N2}/share = {1:N1} after tax at valuation shares' -f
    [double]$fy2025AllMcrEpsSensitivity, [double]$fy2025AllMcrAfterTaxSensitivity)

# Owner-cash margin follows the required bridge:
# net income attributable to common + D&A - capex - working-capital investment
# - other identified reinvestment + net borrowing.
# Net income margin is approximated from pretax margin at a normalized 25% tax
# rate. SBC remains expensed. D&A less capex is 0.20% of revenue, close to the
# recent reported relationship. Normalized working-capital investment, optional
# acquisitions, and net borrowing are zero unless explicitly specified.
function OwnerCashMargin(
    [decimal]$PretaxMarginPct,
    [decimal]$TaxRate,
    [decimal]$DaLessCapexPct,
    [decimal]$WorkingCapitalInvestmentPct,
    [decimal]$OtherReinvestmentPct,
    [decimal]$NetBorrowingPct
) {
    $netIncomeMarginPct = $PretaxMarginPct * ([decimal]1 - $TaxRate)
    return $netIncomeMarginPct + $DaLessCapexPct - $WorkingCapitalInvestmentPct -
        $OtherReinvestmentPct + $NetBorrowingPct
}

$daLessCapexPct = [decimal]0.20
$outcomeEconomics = @(
    [ordered]@{
        ID='O1'; Name='Rate repair'; PretaxLow=[decimal]1.8; PretaxHigh=[decimal]2.3
        Tax=[decimal]0.25; WcLow=[decimal]0.0; WcHigh=[decimal]0.0
        OtherLow=[decimal]0.0; OtherHigh=[decimal]0.0; BorrowLow=[decimal]0.0; BorrowHigh=[decimal]0.0
    },
    [ordered]@{
        ID='O2'; Name='Backlog compounding'; PretaxLow=[decimal]2.5; PretaxHigh=[decimal]3.0
        Tax=[decimal]0.25; WcLow=[decimal]0.0; WcHigh=[decimal]0.0
        OtherLow=[decimal]0.0; OtherHigh=[decimal]0.0; BorrowLow=[decimal]0.0; BorrowHigh=[decimal]0.0
    },
    [ordered]@{
        ID='O3'; Name='Policy downsizing'; PretaxLow=[decimal]1.4; PretaxHigh=[decimal]1.9
        Tax=[decimal]0.25; WcLow=[decimal]0.0; WcHigh=[decimal]0.0
        OtherLow=[decimal]0.0; OtherHigh=[decimal]0.0; BorrowLow=[decimal]0.0; BorrowHigh=[decimal]0.0
    },
    [ordered]@{
        ID='O4'; Name='Cost squeeze'; PretaxLow=[decimal]0.0; PretaxHigh=[decimal]1.0
        Tax=[decimal]0.25; WcLow=[decimal]0.4; WcHigh=[decimal]0.4
        OtherLow=[decimal]0.0; OtherHigh=[decimal]0.0; BorrowLow=[decimal]0.0; BorrowHigh=[decimal]0.0
    }
)

Write-Output "`nOutcome owner-cash margin map"
Write-Output 'ID  Name                 Pretax margin       Owner-cash margin'
foreach ($outcome in $outcomeEconomics) {
    $ownerLow = OwnerCashMargin $outcome.PretaxLow $outcome.Tax $daLessCapexPct $outcome.WcLow $outcome.OtherLow $outcome.BorrowLow
    $ownerHigh = OwnerCashMargin $outcome.PretaxHigh $outcome.Tax $daLessCapexPct $outcome.WcHigh $outcome.OtherHigh $outcome.BorrowHigh
    $outcome.OwnerLow = $ownerLow
    $outcome.OwnerHigh = $ownerHigh
    Write-Output ('{0,-3} {1,-20} {2,5:N1}% to {3,4:N1}%    {4,5:N2}% to {5,5:N2}%' -f
        $outcome.ID, $outcome.Name, [double]$outcome.PretaxLow,
        [double]$outcome.PretaxHigh, [double]$ownerLow, [double]$ownerHigh)
}
Write-Output 'O5  Capital break        negative/unbounded     negative; cannot be bounded from filings'

# Unconditional subjective probabilities chosen from the primary evidence.
# They are entered independently and must sum exactly; they are not rescaled.
$probabilities = [ordered]@{
    O1 = [decimal]0.44
    O2 = [decimal]0.20
    O3 = [decimal]0.22
    O4 = [decimal]0.12
    O5 = [decimal]0.02
}
[decimal]$probabilitySum = 0
foreach ($probability in $probabilities.Values) { $probabilitySum += $probability }

Write-Output "`nOutcome probabilities"
foreach ($id in $probabilities.Keys) {
    Write-Output ('{0}: {1:N2}%' -f $id, [double]([decimal]100 * $probabilities[$id]))
}
Write-Output ('Sum: {0:N12}' -f [double]$probabilitySum)

if ($epsGuideMiss -ne [decimal]-13.47) { throw '2025 guidance-miss check failed.' }
if ($premiumRevision -ne [decimal]-3.0) { throw '2027 premium-revision check failed.' }
if ($afterTaxIncomePer100bp -ne [decimal]262.5) { throw 'Medicaid MCR sensitivity check failed.' }
if ($probabilitySum -ne [decimal]1.0) { throw 'Probabilities do not sum exactly to one.' }

Write-Output "`nAll weigh-stage assertions passed."
