$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Rocket Lab weigh-stage calculations. Monetary inputs are USD millions.
# Primary sources: Rocket Lab Q3 2026 Form 10-Q; Iridium 2025 Form 10-K and
# Q3 2026 Form 10-Q; Rocket Lab/Iridium Form S-4/A.

$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic sanity check failed.' }
Write-Output "Decimal test: 1 + 2 = $known (PASS)"

# Research-stage Rocket Lab TTM baseline.
$rklbRevenue = [decimal]881.900
$rklbOwnerCashRaw = [decimal]-469.461

# Iridium TTM = FY2025 + 9M26 - 9M25.
$irdmRevenue = [decimal]871.659 + [decimal]690.027 - [decimal]658.719
$irdmNetIncome = [decimal]114.372 + [decimal]138.169 - [decimal]89.507
$irdmDA = [decimal]210.207 + [decimal]169.698 - [decimal]157.479
$irdmCapex = [decimal]100.280 + [decimal]79.238 - [decimal]66.791

# Working-capital investment is the negative of the signed cash-flow changes
# in accounts receivable, inventory, prepaid/current assets, accounts payable,
# accrued/current liabilities and deferred revenue.
$wcCashFY25 = [decimal]5.577 + [decimal]4.706 + [decimal]7.368 - [decimal]4.705 - [decimal]12.173 - [decimal]10.238
$wcCash9M26 = [decimal]-0.817 + [decimal]11.297 - [decimal]12.271 - [decimal]9.707 + [decimal]20.513 - [decimal]1.083
$wcCash9M25 = [decimal]4.813 + [decimal]5.342 + [decimal]2.940 - [decimal]6.038 - [decimal]14.035 - [decimal]14.345
$irdmWcInvestment = (-$wcCashFY25) + (-$wcCash9M26) - (-$wcCash9M25)

# Cash debt proceeds less repayments. This excludes noncash debt assumed in the
# Aireon acquisition; acquisition cash is stated separately below.
$netBorrowFY25 = [decimal]0 - [decimal]33.024 + [decimal]50.000 - [decimal]50.000
$netBorrow9M26 = [decimal]0 - [decimal]3.281 + [decimal]100.000 - [decimal]50.000
$netBorrow9M25 = [decimal]0 - [decimal]33.024 + [decimal]50.000 - [decimal]0
$irdmNetBorrowing = $netBorrowFY25 + $netBorrow9M26 - $netBorrow9M25

$irdmOwnerCashRaw = $irdmNetIncome + $irdmDA - $irdmCapex - $irdmWcInvestment + $irdmNetBorrowing
$aireonCashAcquisition = [decimal]179.801
$irdmOwnerCashAfterAcquisition = $irdmOwnerCashRaw - $aireonCashAcquisition

# Normalize only the clearly identified TTM equity-method remeasurement gain.
# Transaction costs are disclosed separately because an after-tax adjustment
# cannot be reproduced precisely from the aggregate filing disclosure.
$equityMethodPnlFY25 = [decimal]-2.823
$equityMethodPnl9M26 = [decimal]101.626
$equityMethodPnl9M25 = [decimal]-2.242
$ttmEquityMethodGain = $equityMethodPnlFY25 + $equityMethodPnl9M26 - $equityMethodPnl9M25
$irdmOwnerCashGainAdjusted = $irdmOwnerCashRaw - $ttmEquityMethodGain
$irdmTransactionCosts9M26 = [decimal]36.300

$combinedTtmRevenue = $rklbRevenue + $irdmRevenue

Write-Output "`nIridium TTM bridge (USD millions)"
Write-Output ("Revenue = {0:N3}" -f $irdmRevenue)
Write-Output ("Net income = {0:N3}" -f $irdmNetIncome)
Write-Output ("D&A = {0:N3}" -f $irdmDA)
Write-Output ("Capex = {0:N3}" -f $irdmCapex)
Write-Output ("Working-capital investment = {0:N3}" -f $irdmWcInvestment)
Write-Output ("Net borrowing = {0:N3}" -f $irdmNetBorrowing)
Write-Output ("Raw owner cash before acquisition reinvestment = {0:N3}" -f $irdmOwnerCashRaw)
Write-Output ("Raw owner cash after Aireon cash acquisition = {0:N3}" -f $irdmOwnerCashAfterAcquisition)
Write-Output ("TTM equity-method remeasurement gain = {0:N3}" -f $ttmEquityMethodGain)
Write-Output ("Owner cash adjusted only for that gain = {0:N3} ({1:N2}% of revenue)" -f $irdmOwnerCashGainAdjusted,([decimal]100*$irdmOwnerCashGainAdjusted/$irdmRevenue))
Write-Output ("9M26 transaction costs not tax-adjusted above = {0:N3}" -f $irdmTransactionCosts9M26)
Write-Output ("Rocket Lab + Iridium pro-forma TTM revenue before eliminations = {0:N3}" -f $combinedTtmRevenue)

# Iridium/Aireon management forecast disclosed in the S-4/A. The measure is
# unlevered FCF, not policy owner cash, and is shown to expose replacement-cycle
# capital intensity rather than adopted as the forecast.
$irdmForecast = @(
    [pscustomobject]@{Year=2027;Revenue=[decimal]1039;UnleveredFCF=[decimal]395},
    [pscustomobject]@{Year=2028;Revenue=[decimal]1099;UnleveredFCF=[decimal]444},
    [pscustomobject]@{Year=2029;Revenue=[decimal]1167;UnleveredFCF=[decimal]484},
    [pscustomobject]@{Year=2030;Revenue=[decimal]1242;UnleveredFCF=[decimal]529},
    [pscustomobject]@{Year=2031;Revenue=[decimal]1323;UnleveredFCF=[decimal]-21},
    [pscustomobject]@{Year=2032;Revenue=[decimal]1405;UnleveredFCF=[decimal]28},
    [pscustomobject]@{Year=2033;Revenue=[decimal]1466;UnleveredFCF=[decimal]66},
    [pscustomobject]@{Year=2034;Revenue=[decimal]1531;UnleveredFCF=[decimal]103},
    [pscustomobject]@{Year=2035;Revenue=[decimal]1594;UnleveredFCF=[decimal]135}
)
Write-Output "`nIridium/Aireon merger forecast disclosed in S-4/A"
Write-Output 'Year Revenue UnleveredFCF FCFMargin%'
foreach ($f in $irdmForecast) {
    $m = [decimal]100 * $f.UnleveredFCF / $f.Revenue
    '{0} {1,7:N0} {2,12:N0} {3,10:N2}' -f $f.Year,$f.Revenue,$f.UnleveredFCF,$m
}

# Final unconditional outcome probabilities. They are direct judgments, not
# rescaled values. Check both the sum and the major conditional branch totals.
$outcomes = @(
    [pscustomobject]@{ID='I1';Name='Integrated Network';Probability=[decimal]0.32;RevenueLow=[decimal]4000;RevenueHigh=[decimal]5000;MarginLow=[decimal]0.10;MarginHigh=[decimal]0.16},
    [pscustomobject]@{ID='I2';Name='Network Anchor';Probability=[decimal]0.28;RevenueLow=[decimal]2600;RevenueHigh=[decimal]3400;MarginLow=[decimal]0.05;MarginHigh=[decimal]0.10},
    [pscustomobject]@{ID='I3';Name='Merger Overreach';Probability=[decimal]0.15;RevenueLow=[decimal]2000;RevenueHigh=[decimal]2800;MarginLow=[decimal]-0.06;MarginHigh=[decimal]0.02},
    [pscustomobject]@{ID='I4';Name='Capital Restructuring';Probability=[decimal]0.03;RevenueLow=[decimal]0;RevenueHigh=[decimal]0;MarginLow=[decimal]-0.10;MarginHigh=[decimal]-0.10},
    [pscustomobject]@{ID='I5';Name='Launch Prime';Probability=[decimal]0.12;RevenueLow=[decimal]2500;RevenueHigh=[decimal]3500;MarginLow=[decimal]0.08;MarginHigh=[decimal]0.14},
    [pscustomobject]@{ID='I6';Name='Standalone Platform';Probability=[decimal]0.08;RevenueLow=[decimal]1400;RevenueHigh=[decimal]2200;MarginLow=[decimal]0.04;MarginHigh=[decimal]0.09},
    [pscustomobject]@{ID='I7';Name='Standalone Retrenchment';Probability=[decimal]0.02;RevenueLow=[decimal]800;RevenueHigh=[decimal]1300;MarginLow=[decimal]-0.08;MarginHigh=[decimal]0.00}
)
$probabilitySum = [decimal](($outcomes | Measure-Object -Property Probability -Sum).Sum)
$dealCloseProbability = [decimal](($outcomes | Where-Object { $_.ID -in @('I1','I2','I3','I4') } | Measure-Object -Property Probability -Sum).Sum)
$noDealProbability = [decimal](($outcomes | Where-Object { $_.ID -in @('I5','I6','I7') } | Measure-Object -Property Probability -Sum).Sum)
$neutronCommercialProbability = [decimal](($outcomes | Where-Object { $_.ID -in @('I1','I5') } | Measure-Object -Property Probability -Sum).Sum)
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) { throw "Probability sum is $probabilitySum" }

Write-Output "`nOutcome probability check"
foreach ($o in $outcomes) {
    Write-Output ("{0} {1,-24} {2:P2}" -f $o.ID,$o.Name,$o.Probability)
}
Write-Output ("Total = {0:N12}" -f $probabilitySum)
Write-Output ("Iridium closes branch = {0:P2}" -f $dealCloseProbability)
Write-Output ("Iridium does not close branch = {0:P2}" -f $noDealProbability)
Write-Output ("Neutron repeat-commercial-service branch = {0:P2}" -f $neutronCommercialProbability)

Write-Output "`nEnd-state economic sizing (not a DCF; USD millions)"
foreach ($o in $outcomes | Where-Object { $_.ID -ne 'I4' }) {
    $ownerLow = $o.RevenueLow * $o.MarginLow
    $ownerHigh = $o.RevenueHigh * $o.MarginHigh
    Write-Output ("{0}: revenue {1:N0}-{2:N0}; owner-cash margin {3:P0}-{4:P0}; owner cash {5:N0}-{6:N0}" -f $o.ID,$o.RevenueLow,$o.RevenueHigh,$o.MarginLow,$o.MarginHigh,$ownerLow,$ownerHigh)
}
Write-Output 'I4: owner cash remains negative and debt is restructured; a going-concern margin range is not meaningful.'
