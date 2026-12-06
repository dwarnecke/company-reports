# YUM China weigh-stage calculations
# All monetary inputs are US$ millions unless stated otherwise.

$ErrorActionPreference = 'Stop'

# Known decimal-arithmetic test required by the analytical policy.
$known = ([decimal]100 + [decimal]20 - [decimal]10) / [decimal]10
if ($known -ne [decimal]11) { throw "Decimal arithmetic test failed: $known" }
Write-Output "Known decimal test: (100 + 20 - 10) / 10 = $known"

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return ($Numerator / $Denominator) * [decimal]100
}

# Owner-cash inputs from the filed statements as reproduced in the research stage.
# WorkingCapitalInvestment is positive when cash is invested and negative when released.
# These are pre-financing operating owner-cash figures: normalized net income attributable
# to common + D&A - capex - working-capital investment - other identified reinvestment.
# No SBC add-back is made. No other reinvestment was identified in these comparison periods.
$history = @(
    [pscustomobject]@{ Period='FY2022'; Revenue=[decimal]9569; NetIncome=[decimal]442; DA=[decimal]602; Capex=[decimal]679; WorkingCapitalInvestment=[decimal]-203; OtherReinvestment=[decimal]0 },
    [pscustomobject]@{ Period='FY2023'; Revenue=[decimal]10978; NetIncome=[decimal]827; DA=[decimal]453; Capex=[decimal]710; WorkingCapitalInvestment=[decimal]-24; OtherReinvestment=[decimal]0 },
    [pscustomobject]@{ Period='FY2024'; Revenue=[decimal]11303; NetIncome=[decimal]911; DA=[decimal]476; Capex=[decimal]705; WorkingCapitalInvestment=[decimal]31; OtherReinvestment=[decimal]0 },
    [pscustomobject]@{ Period='FY2025'; Revenue=[decimal]11797; NetIncome=[decimal]929; DA=[decimal]448; Capex=[decimal]626; WorkingCapitalInvestment=[decimal]109; OtherReinvestment=[decimal]0 },
    [pscustomobject]@{ Period='TTM 2026-09-30'; Revenue=[decimal]12709; NetIncome=[decimal]1004; DA=[decimal]473; Capex=[decimal]658; WorkingCapitalInvestment=[decimal]8; OtherReinvestment=[decimal]0 }
)

Write-Output "`nPre-financing operating owner-cash history"
foreach ($row in $history) {
    $ownerCash = $row.NetIncome + $row.DA - $row.Capex - $row.WorkingCapitalInvestment - $row.OtherReinvestment
    $margin = Pct $ownerCash $row.Revenue
    Write-Output ("{0}: NI {1} + D&A {2} - capex {3} - WC investment {4} - other reinvestment {5} = {6}; margin = {7:N6}%" -f $row.Period, $row.NetIncome, $row.DA, $row.Capex, $row.WorkingCapitalInvestment, $row.OtherReinvestment, $ownerCash, $margin)
}

# The TTM acquisition and financing bridge is printed separately to avoid treating debt proceeds
# as operating performance. The Pizza Hut IP purchase is identified other reinvestment; net borrowing
# is new debt less repayments.
$ttmOperatingOwnerCash = [decimal]811
$pizzaHutIpPurchase = [decimal]1202
$netBorrowing = [decimal]1510
$ttmFullOwnerCash = $ttmOperatingOwnerCash - $pizzaHutIpPurchase + $netBorrowing
$ttmFullMargin = Pct $ttmFullOwnerCash ([decimal]12709)
Write-Output "`nTTM full policy bridge"
Write-Output ("Operating owner cash {0} - Pizza Hut IP purchase {1} + net borrowing {2} = {3}; full bridge margin = {4:N6}%" -f $ttmOperatingOwnerCash, $pizzaHutIpPurchase, $netBorrowing, $ttmFullOwnerCash, $ttmFullMargin)

# Pizza Hut transaction sizing from the June/August 2026 company announcements.
$pizzaHutConsideration = [decimal]1200
$licenseFeesNetOfTax = [decimal]62
$bridgePrincipal = [decimal]1252
$bridgeRate = [decimal]0.019
$simpleFeeYield = Pct $licenseFeesNetOfTax $pizzaHutConsideration
$feeSavingVsTtmRevenue = Pct $licenseFeesNetOfTax ([decimal]12709)
$annualBridgeInterest = $bridgePrincipal * $bridgeRate
Write-Output "`nPizza Hut transaction sizing"
Write-Output ("Net-of-tax license fees {0} / consideration {1} = {2:N6}% simple fee yield" -f $licenseFeesNetOfTax, $pizzaHutConsideration, $simpleFeeYield)
Write-Output ("Net-of-tax license fees {0} / TTM revenue 12709 = {1:N6}% of revenue" -f $licenseFeesNetOfTax, $feeSavingVsTtmRevenue)
Write-Output ("Bridge principal {0} * stated approximate rate {1:N4}% = {2:N6} approximate annual pre-tax interest" -f $bridgePrincipal, ($bridgeRate * [decimal]100), $annualBridgeInterest)

# Outcome probabilities are evidence-based subjective judgments, not empirical frequencies.
$probabilities = [ordered]@{
    'O1 IP franchise flywheel' = [decimal]0.33
    'O2 Durable core' = [decimal]0.41
    'O3 Store retrenchment' = [decimal]0.15
    'O4 Platform squeeze' = [decimal]0.09
    'O5 Financial rupture' = [decimal]0.02
}
$probabilitySum = [decimal]0
Write-Output "`nOutcome probabilities"
foreach ($entry in $probabilities.GetEnumerator()) {
    $probabilitySum += $entry.Value
    Write-Output ("{0}: {1:N6}" -f $entry.Key, $entry.Value)
}
Write-Output ("Probability sum: {0:N12}" -f $probabilitySum)
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Outcome probabilities do not sum to 1 within 1e-9."
}

# Twelve-month period ends counted from the valuation date, not a fiscal calendar.
$valuationDate = [datetime]'2026-11-10'
Write-Output "`nPartition observation dates"
1..10 | ForEach-Object {
    $periodEnd = $valuationDate.AddYears($_)
    Write-Output ("P{0}: {1:yyyy-MM-dd}" -f $_, $periodEnd)
}
