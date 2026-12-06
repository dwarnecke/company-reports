Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All ratios are percentages of revenue unless otherwise stated.  This stage
# sets outcome economics and probabilities; it does not build DCF schedules.

function OwnerCashMargin {
    param(
        [decimal]$NormalizedNetIncome,
        [decimal]$DA,
        [decimal]$Capex,
        [decimal]$WorkingCapitalInvestment,
        [decimal]$OtherReinvestment,
        [decimal]$NetBorrowing
    )
    $NormalizedNetIncome + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing
}

"Sanity check: 2 + 3 = $([decimal]2 + [decimal]3)"

$ttmRevenue = [decimal]1044971
$ttmCapex = [decimal]155939
$ttmOwnerCashPartial = [decimal]-30715
$aiInvestmentPlan = [decimal]380000
$aiInvestmentSpentToJune2026 = [decimal]190000

$aiProductAnnualizedRevenueRmb = [decimal]49500
$aiProductShareOfExternalCloud = [decimal]0.35
$rmbPerUsd = [decimal]6.7851
$externalCloudAnnualizedRmb = $aiProductAnnualizedRevenueRmb / $aiProductShareOfExternalCloud
$externalCloudAnnualizedUsd = $externalCloudAnnualizedRmb / $rmbPerUsd
$cloudTargetUsd = [decimal]100000
$yearsToCalendar2030 = 4.5
$cloudTargetMultiple = $cloudTargetUsd / $externalCloudAnnualizedUsd
$cloudTargetCagr = [math]::Pow([double]$cloudTargetMultiple, 1 / $yearsToCalendar2030) - 1

"`nCurrent investment intensity and target hurdle"
"TTM capex / revenue %|$([math]::Round([double](100 * $ttmCapex / $ttmRevenue), 2))"
"TTM owner-cash partial / revenue %|$([math]::Round([double](100 * $ttmOwnerCashPartial / $ttmRevenue), 2))"
"RMB380bn plan spent by June 2026 %|$([math]::Round([double](100 * $aiInvestmentSpentToJune2026 / $aiInvestmentPlan), 2))"
"Implied annualized external cloud revenue RMBm|$([math]::Round([double]$externalCloudAnnualizedRmb, 0))"
"Implied annualized external cloud revenue USDm|$([math]::Round([double]$externalCloudAnnualizedUsd, 0))"
"Calendar-2030 USD100bn target / current annualized external cloud|$([math]::Round([double]$cloudTargetMultiple, 2))x"
"Approximate CAGR required over 4.5 years %|$([math]::Round(100 * $cloudTargetCagr, 2))"

$outcomes = @(
    [pscustomobject]@{ Id='O1'; Name='AI Flywheel'; Probability=[decimal]0.24; NI=[decimal]13.0; DA=[decimal]6.0; Capex=[decimal]7.0; WC=[decimal]1.0; Other=[decimal]0; Borrowing=[decimal]0 },
    [pscustomobject]@{ Id='O2'; Name='Disciplined Core'; Probability=[decimal]0.31; NI=[decimal]11.0; DA=[decimal]5.0; Capex=[decimal]6.5; WC=[decimal]1.5; Other=[decimal]0; Borrowing=[decimal]0 },
    [pscustomobject]@{ Id='O3'; Name='Investment Treadmill'; Probability=[decimal]0.25; NI=[decimal]8.5; DA=[decimal]6.0; Capex=[decimal]11.0; WC=[decimal]1.5; Other=[decimal]0; Borrowing=[decimal]0 },
    [pscustomobject]@{ Id='O4'; Name='Cloud Overbuild'; Probability=[decimal]0.12; NI=[decimal]5.5; DA=[decimal]7.0; Capex=[decimal]9.5; WC=[decimal]1.0; Other=[decimal]0; Borrowing=[decimal]0 },
    [pscustomobject]@{ Id='O5'; Name='Commerce Erosion'; Probability=[decimal]0.08; NI=[decimal]3.5; DA=[decimal]5.0; Capex=[decimal]7.0; WC=[decimal]1.5; Other=[decimal]0; Borrowing=[decimal]0 }
)

"`nOutcome probability and mature owner-cash bridges"
"ID|Name|Probability|Normalized NI %|D&A %|Capex %|WC investment %|Other reinvestment %|Net borrowing %|Owner-cash margin %"
[decimal]$probabilityTotal = 0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $ownerCash = OwnerCashMargin $outcome.NI $outcome.DA $outcome.Capex $outcome.WC $outcome.Other $outcome.Borrowing
    "$($outcome.Id)|$($outcome.Name)|$($outcome.Probability)|$($outcome.NI)|$($outcome.DA)|$($outcome.Capex)|$($outcome.WC)|$($outcome.Other)|$($outcome.Borrowing)|$ownerCash"
}
"Probability sum|$probabilityTotal"
if ($probabilityTotal -ne [decimal]1) { throw "Probabilities do not sum to 1." }
