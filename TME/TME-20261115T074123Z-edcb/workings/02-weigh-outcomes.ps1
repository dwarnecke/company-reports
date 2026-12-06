# Tencent Music Entertainment Group (TME) weigh-stage calculations
# Valuation date: 2026-11-15. Units are RMB millions unless stated otherwise.
# Source locators are documented in the weigh-stage report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal arithmetic sanity check.
[decimal]$known = ([decimal]125 - [decimal]25) / [decimal]4
if ($known -ne [decimal]25) { throw "Decimal arithmetic sanity check failed" }

function Pct([decimal]$n, [decimal]$d) {
    return [math]::Round([double](($n / $d) * [decimal]100), 2)
}

"Known decimal test: (125 - 25) / 4 = $known"

# Reported growth and acquisition contribution.
[decimal]$h1Revenue2026 = 16828
[decimal]$h1Revenue2025 = 15798
[decimal]$q2Revenue2026 = 8930
[decimal]$q2Revenue2025 = 8440
[decimal]$ximalayaPostCloseRevenue = 407

[decimal]$h1ExXimalaya = $h1Revenue2026 - $ximalayaPostCloseRevenue
[decimal]$q2ExXimalaya = $q2Revenue2026 - $ximalayaPostCloseRevenue

""
"Acquisition contribution checks"
"H1 reported revenue growth: $(Pct ($h1Revenue2026 - $h1Revenue2025) $h1Revenue2025)%"
"H1 revenue growth excluding the disclosed RMB407m post-close Ximalaya contribution: $(Pct ($h1ExXimalaya - $h1Revenue2025) $h1Revenue2025)%"
"Q2 reported revenue growth: $(Pct ($q2Revenue2026 - $q2Revenue2025) $q2Revenue2025)%"
"Q2 revenue growth excluding the disclosed RMB407m post-close Ximalaya contribution: $(Pct ($q2ExXimalaya - $q2Revenue2025) $q2Revenue2025)%"

# Membership revenue bounds. Ximalaya's membership/advertising split is not disclosed.
# The lower bound attributes all Ximalaya revenue to membership; the upper bound attributes none.
[decimal]$h1Membership2026 = 9360
[decimal]$h1Membership2025 = 8718
[decimal]$q2Membership2026 = 4790
[decimal]$q2Membership2025 = 4430

[decimal]$h1LegacyMembershipLower = $h1Membership2026 - $ximalayaPostCloseRevenue
[decimal]$q2LegacyMembershipLower = $q2Membership2026 - $ximalayaPostCloseRevenue

""
"Legacy TME membership-growth bounds"
"H1 lower bound (all Ximalaya revenue treated as membership): $(Pct ($h1LegacyMembershipLower - $h1Membership2025) $h1Membership2025)%"
"H1 upper bound (none treated as membership): $(Pct ($h1Membership2026 - $h1Membership2025) $h1Membership2025)%"
"Q2 lower bound (all Ximalaya revenue treated as membership): $(Pct ($q2LegacyMembershipLower - $q2Membership2025) $q2Membership2025)%"
"Q2 upper bound (none treated as membership): $(Pct ($q2Membership2026 - $q2Membership2025) $q2Membership2025)%"
"These are arithmetic bounds, not estimates; Ximalaya also earns advertising and other revenue, so the true legacy-membership rate lies inside each interval if all RMB407m was classified within music-related services."

# Public-rival check from NetEase Cloud Music H1 2026 interim report.
[decimal]$ncmSubscription2026 = 2600.9
[decimal]$ncmSubscription2025 = 2469.8
[decimal]$ncmMarketing2026 = 295.2
[decimal]$ncmMarketing2025 = 163.4
[decimal]$ncmRevenue2026 = 3958.706
[decimal]$ncmRevenue2025 = 3827.117

""
"NetEase Cloud Music checks"
"Subscription revenue growth: $(Pct ($ncmSubscription2026 - $ncmSubscription2025) $ncmSubscription2025)%"
"Selling and marketing growth: $(Pct ($ncmMarketing2026 - $ncmMarketing2025) $ncmMarketing2025)%"
"Selling and marketing / revenue: $(Pct $ncmMarketing2025 $ncmRevenue2025)% -> $(Pct $ncmMarketing2026 $ncmRevenue2026)%"

# Owner-cash starting anchors using the policy bridge.
# The normalized proxy removes pre-tax interest income, net other gains, and equity-method profit
# because excess financial assets/investments are to be valued separately. Tax and NCI allocation
# is unavailable, so this is an approximation and not a model-stage forecast.
[decimal]$ttmRevenue = 33932
[decimal]$ttmCommonNetIncome = 8918
[decimal]$ttmDA = 1465
[decimal]$ttmCapex = 1062
[decimal]$ttmWorkingCapitalInvestment = 1164
[decimal]$ttmInterestIncome = 1054 + 475 - 551
[decimal]$ttmOtherGains = 279
[decimal]$ttmEquityMethodProfit = 42 + 30 - 39

[decimal]$reportedPreAcquisitionOwnerCash = $ttmCommonNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment
[decimal]$normalizationRemovedPreTax = $ttmInterestIncome + $ttmOtherGains + $ttmEquityMethodProfit
[decimal]$normalizedCommonNetIncomeProxy = $ttmCommonNetIncome - $normalizationRemovedPreTax
[decimal]$normalizedOwnerCashProxy = $normalizedCommonNetIncomeProxy + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment

""
"Owner-cash starting anchors"
"Reported pre-acquisition/pre-borrowing owner cash: $reportedPreAcquisitionOwnerCash ($(Pct $reportedPreAcquisitionOwnerCash $ttmRevenue)% of revenue)"
"TTM interest income removed: $ttmInterestIncome"
"TTM other gains removed: $ttmOtherGains"
"TTM equity-method profit removed: $ttmEquityMethodProfit"
"Approximate normalized common net income proxy: $normalizedCommonNetIncomeProxy"
"Approximate normalized owner cash proxy: $normalizedOwnerCashProxy ($(Pct $normalizedOwnerCashProxy $ttmRevenue)% of revenue)"
"Limitation: removal is pre-tax and cannot be allocated exactly between common owners and NCI; all deposit interest is removed although a minimum operating cash balance remains necessary."

# Outcome probabilities are direct subjective judgments, not empirical frequencies.
$probabilities = [ordered]@{
    O1 = [decimal]0.24
    O2 = [decimal]0.50
    O3 = [decimal]0.22
    O4 = [decimal]0.04
}
[decimal]$probabilitySum = [decimal]0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one within 1e-9: $probabilitySum"
}

""
"Outcome probability check"
foreach ($id in $probabilities.Keys) { "$id`: $($probabilities[$id])" }
"Sum: $probabilitySum"
