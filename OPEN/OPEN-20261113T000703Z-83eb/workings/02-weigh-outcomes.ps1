# Stage 02 (Weigh): outcome probabilities and owner-cash operating bounds
# All dollar inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic sanity check required by the analytical policy.
$known = [decimal]2 + [decimal]3 * [decimal]4
if ($known -ne [decimal]14) { throw "Decimal arithmetic check failed" }

# Latest primary-source operating inputs.
$q2ContributionMarginPct = [decimal]5.8
$q3ContributionMarginPct = [decimal]3.3
$managementLowContributionMarginPct = [decimal]5.0
$managementHighContributionMarginPct = [decimal]7.0
$managementOpexPctOfRevenue = [decimal]2.4
$managementNetInterestPctOfRevenue = [decimal]2.0  # described as "a little above 2%"; 2.0 is favorable

# Nine months ended September 30, 2026 (10-Q).
$ytdRevenue = [decimal]2625
$ytdOrdinarySbc = [decimal]46
$ytdMarketConditionSbc = [decimal]301
$ordinarySbcPct = $ytdOrdinarySbc / $ytdRevenue * [decimal]100
$marketConditionSbcPct = $ytdMarketConditionSbc / $ytdRevenue * [decimal]100

# TTM research-stage baseline: D&A $35, capex $16, revenue $3,361.
$ttmRevenue = [decimal]3361
$ttmDa = [decimal]35
$ttmCapex = [decimal]16
$daLessCapexPct = ($ttmDa - $ttmCapex) / $ttmRevenue * [decimal]100

# Illustrative owner-cash margin implied by management's Q2 ANI cost stack.
# This is before tax, working-capital equity, other reinvestment and net borrowing.
# SBC stays in owner cash under the policy; it is not added back.
$marketMakerLowPct = $managementLowContributionMarginPct - $managementOpexPctOfRevenue -
    $managementNetInterestPctOfRevenue - $ordinarySbcPct + $daLessCapexPct
$marketMakerHighPct = $managementHighContributionMarginPct - $managementOpexPctOfRevenue -
    $managementNetInterestPctOfRevenue - $ordinarySbcPct + $daLessCapexPct
$q3RunRatePct = $q3ContributionMarginPct - $managementOpexPctOfRevenue -
    $managementNetInterestPctOfRevenue - $ordinarySbcPct + $daLessCapexPct

# Unconditional subjective probabilities. These are judgments from primary evidence,
# not empirical frequencies and are not rescaled.
$outcomes = @(
    # O1 and O3 use net service revenue because third-party listing, title and
    # mortgage revenue is not comparable with gross principal-home revenue.
    [pscustomobject]@{ Id = 'O1'; Name = 'Integrated platform'; Probability = [decimal]0.15; OwnerCashMargin = '8%-15% of net service revenue (judgment); 0.20%-0.40% of transaction value' },
    [pscustomobject]@{ Id = 'O2'; Name = 'Profitable market-maker'; Probability = [decimal]0.20; OwnerCashMargin = '0%-1% of consolidated GAAP revenue (judgment)' },
    [pscustomobject]@{ Id = 'O3'; Name = 'Orderly pivot'; Probability = [decimal]0.22; OwnerCashMargin = '0%-3% of net service revenue after transition (judgment); negative during runoff' },
    [pscustomobject]@{ Id = 'O4'; Name = 'Inventory treadmill'; Probability = [decimal]0.35; OwnerCashMargin = '-2% to -4% of consolidated GAAP revenue (judgment)' },
    [pscustomobject]@{ Id = 'O5'; Name = 'Restructured runoff'; Probability = [decimal]0.08; OwnerCashMargin = 'No stable margin; asset recovery, not going-concern DCF' }
)
$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

"Known decimal test: $known"
"Observed ordinary SBC / YTD revenue: {0:N4}%" -f $ordinarySbcPct
"Observed market-condition SBC / YTD revenue: {0:N4}%" -f $marketConditionSbcPct
"TTM D&A less capex / revenue: {0:N4}%" -f $daLessCapexPct
"Q2-framework owner-cash margin before tax/WC/other reinvestment/net borrowing: {0:N4}% to {1:N4}%" -f $marketMakerLowPct, $marketMakerHighPct
"Same bridge at Q3 3.3% contribution margin: {0:N4}%" -f $q3RunRatePct
"Probability sum: {0:N9}" -f $probabilitySum
$outcomes | Format-Table Id, Name, Probability, OwnerCashMargin -Wrap -AutoSize
