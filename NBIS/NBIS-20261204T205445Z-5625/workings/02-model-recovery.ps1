$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# A restructuring at the first major refinancing bottleneck, at the end of period 2.
# Amounts represent actual cash recoveries or enforceable claims, in USD billions.
$years = 2
$availableCash = [decimal]2.20
$receivablesGross = [decimal]4.0399
$receivablesCollection = [decimal]0.70
$capitalAtRisk = $latestPpe + $stubCapex - $stubDandA
$equipmentAndSiteRecovery = [decimal]0.42
$privateAssets = [decimal]1.15
$otherRecoveries = [decimal]0.80
$secureClaims = [decimal]2.75
$unsecuredNoteClaims = [decimal]13.425
$accruedInterestAndOtherDebt = [decimal]0.65
$customerClaims = [decimal]5.75
$tradeAndTax = [decimal]1.10
$rejectionAndWindDown = [decimal]2.55

$recovery = $availableCash + $receivablesGross * $receivablesCollection +
    $capitalAtRisk * $equipmentAndSiteRecovery + $privateAssets + $otherRecoveries
$claims = $secureClaims + $unsecuredNoteClaims + $accruedInterestAndOtherDebt +
    $customerClaims + $tradeAndTax + $rejectionAndWindDown

function Show-Recovery([decimal]$DiscountRate) {
    [decimal]$discount = 1
    foreach ($year in 1..$years) { $discount *= 1 + $DiscountRate }
    $surplus = $recovery - $claims
    $unfloored = $surplus / $discount / $shares
    'r {0:P2} | Recovery {1:N3} | Claims {2:N3} | Residual {3:N3} | per share raw {4:N3} | floored {5:N3}' -f $DiscountRate, $recovery, $claims, $surplus, $unfloored, ([math]::Max([decimal]0, $unfloored))
}
$r = $treasuryRate + $riskPremium
Show-Recovery $r
Show-Recovery ($r - [decimal]0.01)
Show-Recovery ($r + [decimal]0.01)

