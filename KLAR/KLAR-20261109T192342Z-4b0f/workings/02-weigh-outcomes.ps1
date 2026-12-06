# KLAR weigh-stage outcome arithmetic.
# Valuation date and every forecast period are twelve-month anniversaries, not fiscal years.
# Monetary inputs are USD millions. Probabilities and margins use exact decimal arithmetic.

$valuationDate = [datetime]'2026-11-09'

$probabilities = [ordered]@{
    O1_CommerceNetwork       = [decimal]'0.15'
    O2_FundedCompounder      = [decimal]'0.38'
    O3_CheckoutUtility       = [decimal]'0.30'
    O4_RegulatedRetrenchment = [decimal]'0.14'
    O5_CapitalBreak          = [decimal]'0.03'
}

# Research-stage baseline and current evidence anchors.
$ttmRevenue = [decimal]4039
$ttmTransactionMarginDollars = [decimal]1487
$ttmReportedOwnerCashBeforeNormalization = [decimal]-3959
$q2Revenue = [decimal]1042
$q2TransactionMarginDollars = [decimal]446
$q2AdjustedOperatingIncome = [decimal]91
$q2GMV = [decimal]36648
$q2CreditProvision = [decimal]192
$fy26GuidanceRevenueMidpoint = ([decimal]4080 + [decimal]4160) / [decimal]2
$fy26GuidanceTMDMidpoint = ([decimal]1620 + [decimal]1650) / [decimal]2
$fy26GuidanceAOIMidpoint = ([decimal]280 + [decimal]300) / [decimal]2
$fy26GuidanceGMVMidpoint = ([decimal]149000 + [decimal]151000) / [decimal]2

# Owner-cash margin ranges are not DCF schedules. They size the economics of each causal path.
# Margin = (normalized common NI + D&A - capex - operating WC investment
#           - credit-book investment - other reinvestment + net borrowing) / revenue.
$ownerCashMargins = [ordered]@{
    O1_CommerceNetwork       = @{ P5Low=[decimal]'0.05'; P5High=[decimal]'0.08'; P10Low=[decimal]'0.08'; P10High=[decimal]'0.12' }
    O2_FundedCompounder      = @{ P5Low=[decimal]'0.03'; P5High=[decimal]'0.06'; P10Low=[decimal]'0.05'; P10High=[decimal]'0.08' }
    O3_CheckoutUtility       = @{ P5Low=[decimal]'-0.01'; P5High=[decimal]'0.03'; P10Low=[decimal]'0.01'; P10High=[decimal]'0.04' }
    O4_RegulatedRetrenchment = @{ P5Low=[decimal]'-0.08'; P5High=[decimal]'-0.02'; P10Low=[decimal]'-0.04'; P10High=[decimal]'0.02' }
}

function Pct([decimal]$x) { '{0:N2}%' -f ($x * [decimal]100) }

"FORECAST PERIOD ENDS"
1..10 | ForEach-Object {
    "P{0}: {1:yyyy-MM-dd}" -f $_,$valuationDate.AddYears($_)
}

$sum = [decimal]0
foreach ($entry in $probabilities.GetEnumerator()) {
    $sum += [decimal]$entry.Value
    "{0}={1}" -f $entry.Key,(Pct ([decimal]$entry.Value))
}
"Probability sum={0} (distance from 1={1})" -f $sum,[math]::Abs([double]($sum-[decimal]1))
if ([math]::Abs([double]($sum-[decimal]1)) -gt 0.000000001) { throw 'Probabilities do not sum to 1 within 1e-9.' }

""
"CURRENT ECONOMIC ANCHORS"
"TTM TMD/revenue=$(Pct ($ttmTransactionMarginDollars/$ttmRevenue))"
"TTM reported owner cash before normalization/revenue=$(Pct ($ttmReportedOwnerCashBeforeNormalization/$ttmRevenue))"
"Q2 2026 TMD/revenue=$(Pct ($q2TransactionMarginDollars/$q2Revenue))"
"Q2 2026 TMD/GMV=$(Pct ($q2TransactionMarginDollars/$q2GMV))"
"Q2 2026 adjusted operating margin=$(Pct ($q2AdjustedOperatingIncome/$q2Revenue))"
"Q2 2026 provision/GMV=$(Pct ($q2CreditProvision/$q2GMV))"
"FY2026 guidance midpoint TMD/revenue=$(Pct ($fy26GuidanceTMDMidpoint/$fy26GuidanceRevenueMidpoint))"
"FY2026 guidance midpoint TMD/GMV=$(Pct ($fy26GuidanceTMDMidpoint/$fy26GuidanceGMVMidpoint))"
"FY2026 guidance midpoint adjusted operating margin=$(Pct ($fy26GuidanceAOIMidpoint/$fy26GuidanceRevenueMidpoint))"

""
"OWNER-CASH MARGIN RANGES"
foreach ($entry in $ownerCashMargins.GetEnumerator()) {
    $m = $entry.Value
    "{0}: P5 {1} to {2}; P10 {3} to {4}" -f $entry.Key,(Pct $m.P5Low),(Pct $m.P5High),(Pct $m.P10Low),(Pct $m.P10High)
}
"O5_CapitalBreak: owner-cash margin is not meaningful after default, resolution, coercive restructuring, or liquidation."

