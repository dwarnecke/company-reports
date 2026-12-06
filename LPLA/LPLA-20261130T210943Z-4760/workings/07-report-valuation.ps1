$ErrorActionPreference = 'Stop'

# Final checked outcome table, USD per diluted common share.
$probabilities = 0.55D, 0.20D, 0.15D, 0.08D, 0.02D
$values = 367.10D, 299.24D, 159.42D, 388.61D, 0.00D
# Issuer's November senior note coupon and an equity premium judgment for ordinary residual cash-flow risk.
$seniorCoupon = 0.05850D
$equityClaimPremium = 0.0400D
$marketRateStep = 0.005D
# Stock Analysis, LPLA Stock Price History, November 30 regular-session Close column.
$regularClose = 282.86D
$sensitivities = [ordered]@{
    'Platform Holds' = 443.80D,312.83D,303.71D,369.50D
    'Sweep Reset' = 359.75D,255.87D,248.20D,289.87D
    'Advisor Portability' = 182.39D,141.67D,128.98D,165.06D
    'Practice Ownership' = 473.57D,328.68D,311.42D,378.19D
    'Financial Restructuring' = 0D,0D,0D,0D
}

function Get-WeightedValue([decimal[]]$Weights, [decimal[]]$Values) {
    if ($Weights.Count -ne $Values.Count) { throw 'Weights and values must have the same length.' }
    [decimal]$sum = 0
    [decimal]$total = 0
    for ($index = 0; $index -lt $Weights.Count; $index++) {
        $sum += $Weights[$index]
        $total += $Weights[$index] * $Values[$index]
    }
    if ($sum -ne 1D) { throw 'Weights do not sum to one.' }
    $total
}

if ((Get-WeightedValue @(0.75D,0.25D) @(10D,2D)) -ne 8D) { throw 'Known calculation check failed.' }
$weighted = Get-WeightedValue $probabilities $values
$marketRate = [decimal]::Round(($seniorCoupon + $equityClaimPremium) / $marketRateStep, 0) * $marketRateStep
if ($regularClose -gt $values[1] -or $regularClose -lt $values[2]) { throw 'Quote is outside the stated bracket.' }
[pscustomobject]@{
    WeightedFairValue = $weighted
    ReportedFairValue = [decimal]::Round($weighted,0)
    MarketRate = $marketRate
    ReportedClose = [decimal]::Round($regularClose,0)
} | Format-List
foreach ($outcome in $sensitivities.Keys) {
    $rounded = $sensitivities[$outcome] | ForEach-Object {
        if ($_ -lt 5D) { $_.ToString('F2',[cultureinfo]::InvariantCulture) }
        else { ([decimal]::Round($_,0)).ToString([cultureinfo]::InvariantCulture) }
    }
    "$outcome - $($rounded -join ', ')"
}
