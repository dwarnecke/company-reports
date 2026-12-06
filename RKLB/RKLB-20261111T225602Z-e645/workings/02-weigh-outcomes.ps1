$ErrorActionPreference = 'Stop'

# Stage 02 (Weigh) calculation inputs, USD millions unless stated otherwise.
# Rocket Lab TTM = FY2025 + 9M2026 - 9M2025, reproduced in 01-research-baseline.ps1.
[decimal]$rklbRevenueTtm = 881.900
[decimal]$rklbNetIncomeTtm = -226.879
[decimal]$rklbDaTtm = 72.395
[decimal]$rklbCapexTtm = 133.839

# Iridium: FY2025 10-K plus 9M2026 10-Q less 9M2025 comparative.
[decimal]$irdmRevenueFy2025 = 871.659
[decimal]$irdmRevenue9m2026 = 690.027
[decimal]$irdmRevenue9m2025 = 658.719
[decimal]$irdmNetIncomeFy2025 = 114.372
[decimal]$irdmNetIncome9m2026 = 138.169
[decimal]$irdmNetIncome9m2025 = 89.507
[decimal]$irdmDaFy2025 = 210.207
[decimal]$irdmDa9m2026 = 169.698
[decimal]$irdmDa9m2025 = 157.479
[decimal]$irdmCapexFy2025 = 100.280
[decimal]$irdmCapex9m2026 = 79.238
[decimal]$irdmCapex9m2025 = 66.791

# Equity-method earnings include the non-recurring Aireon remeasurement gain.
[decimal]$irdmEquityEarningsFy2025 = -2.823
[decimal]$irdmEquityEarnings9m2026 = 101.626
[decimal]$irdmEquityEarnings9m2025 = -2.242

# Latest Iridium balance-sheet facts at 2026-09-30.
[decimal]$irdmGrossDebt = 2159.458
[decimal]$irdmCash = 97.853

# Unconditional outcome probabilities chosen from the evidence, not rescaled.
$probabilities = [ordered]@{
    O1 = [decimal]0.23
    O2 = [decimal]0.35
    O3 = [decimal]0.16
    O4 = [decimal]0.12
    O5 = [decimal]0.08
    O6 = [decimal]0.06
}

# Operating ranges are judgments for the model stage, not forecasts from analysts.
# Revenue growth rates are compound annual rates; owner-cash margins use:
# normalized NI attributable to common + D&A - capex - WC investment
# - other reinvestment + net borrowing, all divided by revenue.
$outcomeInputs = @(
    [pscustomobject]@{ Id='O1'; BaseRevenue=[decimal]1784.867; Growth1Low=[decimal]0.18; Growth1High=[decimal]0.22; Growth2Low=[decimal]0.08; Growth2High=[decimal]0.12; OwnerMarginLow=[decimal]0.14; OwnerMarginHigh=[decimal]0.18 }
    [pscustomobject]@{ Id='O2'; BaseRevenue=[decimal]1784.867; Growth1Low=[decimal]0.13; Growth1High=[decimal]0.17; Growth2Low=[decimal]0.07; Growth2High=[decimal]0.10; OwnerMarginLow=[decimal]0.09; OwnerMarginHigh=[decimal]0.13 }
    [pscustomobject]@{ Id='O3'; BaseRevenue=[decimal]1784.867; Growth1Low=[decimal]0.05; Growth1High=[decimal]0.08; Growth2Low=[decimal]0.03; Growth2High=[decimal]0.05; OwnerMarginLow=[decimal]0.05; OwnerMarginHigh=[decimal]0.09 }
    [pscustomobject]@{ Id='O4'; BaseRevenue=[decimal]881.900; Growth1Low=[decimal]0.17; Growth1High=[decimal]0.21; Growth2Low=[decimal]0.08; Growth2High=[decimal]0.12; OwnerMarginLow=[decimal]0.10; OwnerMarginHigh=[decimal]0.14 }
    [pscustomobject]@{ Id='O5'; BaseRevenue=[decimal]881.900; Growth1Low=[decimal]0.02; Growth1High=[decimal]0.06; Growth2Low=[decimal]0.02; Growth2High=[decimal]0.04; OwnerMarginLow=[decimal]0.00; OwnerMarginHigh=[decimal]0.04 }
)

function Get-CompoundAmount {
    param(
        [decimal]$Amount,
        [decimal]$Rate,
        [int]$Years
    )
    [decimal]$factor = 1
    1..$Years | ForEach-Object { $factor = $factor * (1 + $Rate) }
    return $Amount * $factor
}

# Required small known calculation before the material calculations.
[decimal]$known = Get-CompoundAmount -Amount 100 -Rate ([decimal]0.10) -Years 2
if ($known -ne [decimal]121.00) { throw "Decimal compounding test failed: $known" }

[decimal]$irdmRevenueTtm = $irdmRevenueFy2025 + $irdmRevenue9m2026 - $irdmRevenue9m2025
[decimal]$irdmNetIncomeTtm = $irdmNetIncomeFy2025 + $irdmNetIncome9m2026 - $irdmNetIncome9m2025
[decimal]$irdmDaTtm = $irdmDaFy2025 + $irdmDa9m2026 - $irdmDa9m2025
[decimal]$irdmCapexTtm = $irdmCapexFy2025 + $irdmCapex9m2026 - $irdmCapex9m2025
[decimal]$irdmEquityEarningsTtm = $irdmEquityEarningsFy2025 + $irdmEquityEarnings9m2026 - $irdmEquityEarnings9m2025
[decimal]$irdmNetDebt = $irdmGrossDebt - $irdmCash

[decimal]$combinedRevenueTtm = $rklbRevenueTtm + $irdmRevenueTtm
[decimal]$combinedNetIncomeTtm = $rklbNetIncomeTtm + $irdmNetIncomeTtm
[decimal]$combinedDaTtm = $rklbDaTtm + $irdmDaTtm
[decimal]$combinedCapexTtm = $rklbCapexTtm + $irdmCapexTtm
[decimal]$combinedNiLessPretaxGain = $combinedNetIncomeTtm - $irdmEquityEarningsTtm

[decimal]$probabilitySum = 0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
[decimal]$closeProbability = $probabilities.O1 + $probabilities.O2 + $probabilities.O3 + $probabilities.O6
[decimal]$noCloseProbability = $probabilities.O4 + $probabilities.O5

Write-Output "Known decimal test (100 x 1.10 x 1.10): $($known.ToString('F2'))"
Write-Output ""
Write-Output "Iridium TTM bridge, USDm:"
Write-Output "Revenue: $irdmRevenueFy2025 + $irdmRevenue9m2026 - $irdmRevenue9m2025 = $($irdmRevenueTtm.ToString('F3'))"
Write-Output "Net income: $irdmNetIncomeFy2025 + $irdmNetIncome9m2026 - $irdmNetIncome9m2025 = $($irdmNetIncomeTtm.ToString('F3'))"
Write-Output "D&A: $irdmDaFy2025 + $irdmDa9m2026 - $irdmDa9m2025 = $($irdmDaTtm.ToString('F3'))"
Write-Output "Capex: $irdmCapexFy2025 + $irdmCapex9m2026 - $irdmCapex9m2025 = $($irdmCapexTtm.ToString('F3'))"
Write-Output "Equity-method earnings / Aireon gain indicator: $irdmEquityEarningsFy2025 + $irdmEquityEarnings9m2026 - ($irdmEquityEarnings9m2025) = $($irdmEquityEarningsTtm.ToString('F3'))"
Write-Output "Net debt at 2026-09-30: $irdmGrossDebt - $irdmCash = $($irdmNetDebt.ToString('F3'))"
Write-Output ""
Write-Output "Mechanical combined TTM anchors, not acquisition-accounting pro forma, USDm:"
Write-Output "Revenue: $($combinedRevenueTtm.ToString('F3'))"
Write-Output "Reported net income: $($combinedNetIncomeTtm.ToString('F3'))"
Write-Output "Reported net income less Iridium pretax equity-method earnings indicator: $($combinedNiLessPretaxGain.ToString('F3'))"
Write-Output "D&A: $($combinedDaTtm.ToString('F3'))"
Write-Output "Capex: $($combinedCapexTtm.ToString('F3'))"
Write-Output ""
Write-Output "Probability audit:"
foreach ($key in $probabilities.Keys) { Write-Output "$key = $($probabilities[$key].ToString('F9'))" }
Write-Output "Sum = $($probabilitySum.ToString('F9'))"
Write-Output "Transaction closes = $($closeProbability.ToString('F9'))"
Write-Output "Transaction does not close = $($noCloseProbability.ToString('F9'))"
Write-Output "Conditional on close: O1 = $(($probabilities.O1 / $closeProbability).ToString('P2')); O2 = $(($probabilities.O2 / $closeProbability).ToString('P2')); O3 = $(($probabilities.O3 / $closeProbability).ToString('P2')); O6 = $(($probabilities.O6 / $closeProbability).ToString('P2'))"
Write-Output "Conditional on no close: O4 = $(($probabilities.O4 / $noCloseProbability).ToString('P2')); O5 = $(($probabilities.O5 / $noCloseProbability).ToString('P2'))"
Write-Output ""
Write-Output "Outcome sizing audit (year-10 revenue bands and terminal owner cash bands), USDm:"
foreach ($o in $outcomeInputs) {
    [decimal]$year5Low = Get-CompoundAmount -Amount $o.BaseRevenue -Rate $o.Growth1Low -Years 5
    [decimal]$year5High = Get-CompoundAmount -Amount $o.BaseRevenue -Rate $o.Growth1High -Years 5
    [decimal]$year10Low = Get-CompoundAmount -Amount $year5Low -Rate $o.Growth2Low -Years 5
    [decimal]$year10High = Get-CompoundAmount -Amount $year5High -Rate $o.Growth2High -Years 5
    [decimal]$ownerCashLow = $year10Low * $o.OwnerMarginLow
    [decimal]$ownerCashHigh = $year10High * $o.OwnerMarginHigh
    Write-Output ("{0}: revenue {1:F3} to {2:F3}; owner cash {3:F3} to {4:F3}" -f $o.Id,$year10Low,$year10High,$ownerCashLow,$ownerCashHigh)
}
Write-Output "O6 is a restructuring/default mechanism; it is deliberately not assigned a going-concern terminal margin."
