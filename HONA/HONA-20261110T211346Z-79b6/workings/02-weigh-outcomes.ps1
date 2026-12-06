# HONA weigh-stage arithmetic
# Valuation date: 2026-11-10
# Amounts are USD millions unless noted.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Research-stage baseline
[decimal]$ttmRevenue = 18026
[decimal]$ttmRawOwnerCashSubtotal = 1993
[decimal]$ttmSbcRatio = 0.0061

# Company Investor Day targets: normalized 2025 base to 2030 (five years)
[decimal]$targetBaseRevenue = 17700
[decimal]$targetLowCagr = 0.06
[decimal]$targetHighCagr = 0.08
[decimal]$targetAdjustedEbit = 6500
[decimal]$targetFreeCashFlow = 4000
[int]$targetYears = 5

# Subjective unconditional outcome probabilities selected from the evidence.
[decimal]$pInstalledBaseUnlock = 0.30
[decimal]$pCostlyCapacityCatchup = 0.53
[decimal]$pFranchiseErosion = 0.15
[decimal]$pRestructuring = 0.02

function Get-DecimalFactor([decimal]$rate, [int]$years) {
    [decimal]$factor = 1
    1..$years | ForEach-Object { $factor = $factor * (1 + $rate) }
    return $factor
}

# Required small known test: 100 grown 10% for two periods is 121.
[decimal]$known = 100 * (Get-DecimalFactor -rate 0.10 -years 2)
if ($known -ne 121) { throw "Decimal factor test failed: $known" }

[decimal]$lowRevenue2030 = $targetBaseRevenue * (Get-DecimalFactor -rate $targetLowCagr -years $targetYears)
[decimal]$highRevenue2030 = $targetBaseRevenue * (Get-DecimalFactor -rate $targetHighCagr -years $targetYears)
[decimal]$lowRevenueEbitMargin = $targetAdjustedEbit / $lowRevenue2030
[decimal]$highRevenueEbitMargin = $targetAdjustedEbit / $highRevenue2030
[decimal]$lowRevenueFcfMargin = $targetFreeCashFlow / $lowRevenue2030
[decimal]$highRevenueFcfMargin = $targetFreeCashFlow / $highRevenue2030
[decimal]$lowRevenueOwnerProxy = $lowRevenueFcfMargin - $ttmSbcRatio
[decimal]$highRevenueOwnerProxy = $highRevenueFcfMargin - $ttmSbcRatio
[decimal]$ttmRawOwnerMargin = $ttmRawOwnerCashSubtotal / $ttmRevenue
[decimal]$probabilitySum = $pInstalledBaseUnlock + $pCostlyCapacityCatchup + $pFranchiseErosion + $pRestructuring

if ([math]::Abs([double]($probabilitySum - 1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

Write-Output "Known decimal test: $known"
Write-Output ("TTM raw owner-cash subtotal margin: {0:P4}" -f $ttmRawOwnerMargin)
Write-Output ("2030 revenue at 6% CAGR: {0:N3}" -f $lowRevenue2030)
Write-Output ("2030 revenue at 8% CAGR: {0:N3}" -f $highRevenue2030)
Write-Output ('$6.5B EBIT margin at low/high revenue: {0:P3} / {1:P3}' -f $lowRevenueEbitMargin, $highRevenueEbitMargin)
Write-Output ('$4.0B company FCF margin at low/high revenue: {0:P3} / {1:P3}' -f $lowRevenueFcfMargin, $highRevenueFcfMargin)
Write-Output ("Owner-cash proxy after removing SBC add-back at TTM ratio: {0:P3} / {1:P3}" -f $lowRevenueOwnerProxy, $highRevenueOwnerProxy)
Write-Output ("Probability sum: {0:N9}" -f $probabilitySum)
