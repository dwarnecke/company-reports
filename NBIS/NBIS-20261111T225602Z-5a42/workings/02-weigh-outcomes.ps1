$ErrorActionPreference = 'Stop'

# Nebius Group N.V. (NBIS) weigh-stage calculations.
# Monetary inputs are USD millions. Share inputs are individual shares.

$known = [decimal]1.2 + [decimal]3.4
if ($known -ne [decimal]4.6) { throw 'Decimal arithmetic sanity check failed' }

function Show-Decimal([string]$label, [decimal]$value, [int]$places = 1) {
    Write-Output ("{0,-58} {1,20}" -f $label, $value.ToString('N' + $places))
}

# Final unconditional outcome probabilities. These are evidence-based subjective
# judgments, not empirical frequencies and not valuation outputs.
$probabilities = [ordered]@{
    O1_PlatformBreakout = [decimal]0.25
    O2_ContractedScale = [decimal]0.40
    O3_BuildoutShortfall = [decimal]0.17
    O4_DemandReset = [decimal]0.13
    O5_CapitalRestructuring = [decimal]0.05
}
$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ($probabilitySum -ne [decimal]1.00) {
    throw "Outcome probabilities sum to $probabilitySum rather than 1.00"
}

Write-Output 'DECIMAL SANITY CHECK'
Show-Decimal '1.2 + 3.4' $known
Write-Output ''
Write-Output 'OUTCOME PROBABILITIES'
foreach ($entry in $probabilities.GetEnumerator()) {
    Show-Decimal $entry.Key ([decimal]100 * $entry.Value) 2
}
Show-Decimal 'Total probability (%)' ([decimal]100 * $probabilitySum) 9

# Research-stage June 30 point count, updated for the August 24 exchange.
$juneOrdinaryShares = [decimal]271855218
$augustExchangeSharesApprox = [decimal]15800000
$postExchangeOrdinaryApprox = $juneOrdinaryShares + $augustExchangeSharesApprox
$nvidiaPrefundedWarrant = [decimal]21065936
$unvestedRsus = [decimal]6234091
$employeeOptions = [decimal]6740600
$postExchangeEconomicBasicApprox = $postExchangeOrdinaryApprox + $nvidiaPrefundedWarrant
$postExchangeFullAwardApprox = $postExchangeEconomicBasicApprox + $unvestedRsus + $employeeOptions

# New August convertibles: initial conversion rates are shares per $1,000
# original principal. Principal inputs below are USD millions.
$notes2030Original = [decimal]3450
$notes2034Original = [decimal]2300
$rate2030 = [decimal]3.1902
$rate2034 = [decimal]3.0802
$potentialShares2030 = $notes2030Original * $rate2030 * [decimal]1000
$potentialShares2034 = $notes2034Original * $rate2034 * [decimal]1000
$potentialNewNoteShares = $potentialShares2030 + $potentialShares2034

Write-Output ''
Write-Output 'POST-JUNE KNOWN SHARE UPDATE (approximate because the exchange disclosure says approximately 15.8m)'
Show-Decimal 'June 30 ordinary shares' $juneOrdinaryShares 0
Show-Decimal 'August note-exchange shares added' $augustExchangeSharesApprox 0
Show-Decimal 'Post-exchange ordinary shares' $postExchangeOrdinaryApprox 0
Show-Decimal 'Economic basic incl NVIDIA prefunded warrant' $postExchangeEconomicBasicApprox 0
Show-Decimal 'Full-award point count before new-note conversion' $postExchangeFullAwardApprox 0
Show-Decimal 'Potential 2030 note shares at initial conversion rate' $potentialShares2030 0
Show-Decimal 'Potential 2034 note shares at initial conversion rate' $potentialShares2034 0
Show-Decimal 'Potential August-note shares, total' $potentialNewNoteShares 0

# Original-principal funding bridge. June convertibles had $8.0bn aggregate
# original principal; the research report's $10.0418bn was maturity/accreted
# principal, not original principal. The Citi facility is access to up to $3.5bn
# and is excluded absent evidence of a draw.
$juneConvertibleOriginalPrincipal = [decimal]8000
$oldNotesExchanged = [decimal]800
$augustNewNotesOriginalPrincipal = [decimal]5750
$julySecuredFacility = [decimal]775
$otherCurrentDebtJune = [decimal]46.7
$knownOriginalPrincipalDebtPostJune = $juneConvertibleOriginalPrincipal - $oldNotesExchanged + $augustNewNotesOriginalPrincipal + $julySecuredFacility + $otherCurrentDebtJune

# Approximate contractual maturity/accreted principal. The exchanged notes were
# $400m of each of two $500m original-principal series, so 80% of each series'
# maturity amount is removed. New notes accrete to 110% and 125% at maturity.
$juneConvertibleMaturityPrincipal = [decimal]10041.8
$removed2029MaturityPrincipal = [decimal]587.5 * [decimal]0.8
$removed2031MaturityPrincipal = [decimal]612.5 * [decimal]0.8
$new2030MaturityPrincipal = $notes2030Original * [decimal]1.10
$new2034MaturityPrincipal = $notes2034Original * [decimal]1.25
$postJuneMaturityPrincipalApprox = $juneConvertibleMaturityPrincipal - $removed2029MaturityPrincipal - $removed2031MaturityPrincipal + $new2030MaturityPrincipal + $new2034MaturityPrincipal + $julySecuredFacility + $otherCurrentDebtJune

Write-Output ''
Write-Output 'POST-JUNE KNOWN DEBT UPDATE (USDm; Citi undrawn/unknown and excluded)'
Show-Decimal 'June convertible original principal' $juneConvertibleOriginalPrincipal
Show-Decimal 'Old original principal exchanged for shares' (-$oldNotesExchanged)
Show-Decimal 'New August original principal' $augustNewNotesOriginalPrincipal
Show-Decimal 'July secured facility' $julySecuredFacility
Show-Decimal 'Other June current debt' $otherCurrentDebtJune
Show-Decimal 'Known original-principal debt after transactions' $knownOriginalPrincipalDebtPostJune
Show-Decimal 'Approx contractual maturity/accreted principal' $postJuneMaturityPrincipalApprox
Show-Decimal 'Additional Citi facility access, not assumed drawn' ([decimal]3500)

# Scale anchors from the June filing and management's September conference
# explanation. RPO timing uses the disclosed percentages; the 5 GW capital
# requirement uses management's stated approximately $50m per MW construction
# and equipment requirement ($250bn / 5,000 MW).
$rpoJune = [decimal]37490.6
$rpoFirst24Months = $rpoJune * [decimal]0.36
$rpoMonths25To48 = $rpoJune * [decimal]0.40
$rpoThereafter = $rpoJune - $rpoFirst24Months - $rpoMonths25To48
$fiveGwMw = [decimal]5000
$capitalPerMw = [decimal]50
$fiveGwCapital = $fiveGwMw * $capitalPerMw
$managementAcvPerMwLow = [decimal]20
$managementAcvPerMwHigh = [decimal]25
$oneGwAcvLow = [decimal]1000 * $managementAcvPerMwLow
$oneGwAcvHigh = [decimal]1000 * $managementAcvPerMwHigh
$fiveGwAcvLow = $fiveGwMw * $managementAcvPerMwLow
$fiveGwAcvHigh = $fiveGwMw * $managementAcvPerMwHigh

# Reported TTM pre-financing owner-cash bridge. This is not normalized and
# excludes net borrowing; it is shown only to establish current capital intensity.
$ttmNetIncome = [decimal]42.4
$ttmDa = [decimal]765.3
$ttmCapex = [decimal]11141.8
$ttmWcInvestment = [decimal]-4841.6
$ttmPreFinancingOwnerCash = $ttmNetIncome + $ttmDa - $ttmCapex - $ttmWcInvestment

Write-Output ''
Write-Output 'ECONOMIC SCALE ANCHORS (USDm except MW)'
Show-Decimal 'June RPO' $rpoJune
Show-Decimal 'RPO expected in first 24 months (36%)' $rpoFirst24Months
Show-Decimal 'RPO expected in months 25-48 (40%)' $rpoMonths25To48
Show-Decimal 'RPO thereafter (24%)' $rpoThereafter
Show-Decimal 'Management 5 GW capital requirement at $50m/MW' $fiveGwCapital
Show-Decimal 'Management deal ACV implied by 1 GW at $20m/MW' $oneGwAcvLow
Show-Decimal 'Management deal ACV implied by 1 GW at $25m/MW' $oneGwAcvHigh
Show-Decimal 'Mechanical 5 GW ACV at $20m/MW (not a forecast)' $fiveGwAcvLow
Show-Decimal 'Mechanical 5 GW ACV at $25m/MW (not a forecast)' $fiveGwAcvHigh
Show-Decimal 'Reported TTM owner cash before net borrowing, unnormalized' $ttmPreFinancingOwnerCash

# Stabilized owner-cash margin points used to size the operating outcomes.
# Owner cash margin = normalized net income margin + D&A margin - capex margin
# - working-capital investment margin + net-borrowing margin. Net income is
# already after interest, minority claims, and SBC; SBC is never added back.
$economics = @(
    [pscustomobject]@{ ID='O1'; NetIncome=[decimal]24; DA=[decimal]17; Capex=[decimal]25; WC=[decimal]1; NetBorrowing=[decimal]0 },
    [pscustomobject]@{ ID='O2'; NetIncome=[decimal]15; DA=[decimal]22; Capex=[decimal]31; WC=[decimal]1; NetBorrowing=[decimal]0 },
    [pscustomobject]@{ ID='O3'; NetIncome=[decimal]5; DA=[decimal]25; Capex=[decimal]30; WC=[decimal]0; NetBorrowing=[decimal]0 },
    [pscustomobject]@{ ID='O4'; NetIncome=[decimal]1; DA=[decimal]25; Capex=[decimal]24; WC=[decimal]0; NetBorrowing=[decimal]0 }
)

Write-Output ''
Write-Output 'STABILIZED OWNER-CASH MARGIN POINTS (%)'
Write-Output ('{0,-4} {1,10} {2,8} {3,10} {4,10} {5,12} {6,14}' -f 'ID','Net income','D&A','Capex','WC invest','Net borrow','Owner cash')
foreach ($row in $economics) {
    $ownerCash = $row.NetIncome + $row.DA - $row.Capex - $row.WC + $row.NetBorrowing
    Write-Output ('{0,-4} {1,10:N1} {2,8:N1} {3,10:N1} {4,10:N1} {5,12:N1} {6,14:N1}' -f `
        $row.ID, $row.NetIncome, $row.DA, $row.Capex, $row.WC, $row.NetBorrowing, $ownerCash)
}
Write-Output 'O5 has no stabilized common-owner margin: borrowing only postpones restructuring and is not treated as owner value.'
