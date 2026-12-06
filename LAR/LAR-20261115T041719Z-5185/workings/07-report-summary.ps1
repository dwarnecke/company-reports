$ErrorActionPreference = 'Stop'

# Inputs from the final review, in full precision.
[decimal[]]$probabilities = @(
    0.18,
    0.27,
    0.14,
    0.13,
    0.18,
    0.08,
    0.02
)

[decimal[]]$perShareValues = @(
    2.348386,
    3.494050,
    6.405000,
    5.061150,
    9.142092,
    0.000000,
    0.000000
)

[decimal]$regularSessionClose = 3.68

[decimal]$probabilitySum = 0
[decimal]$weightedFairValue = 0
for ($i = 0; $i -lt $probabilities.Count; $i++) {
    $probabilitySum += $probabilities[$i]
    $weightedFairValue += $probabilities[$i] * $perShareValues[$i]
}

[decimal]$quoteDiscountToFairValue = ($weightedFairValue - $regularSessionClose) / $weightedFairValue

Write-Output ('Probability sum: {0:F10}' -f $probabilitySum)
Write-Output ('Weighted fair value: ${0:F10}' -f $weightedFairValue)
Write-Output ('Weighted fair value, report precision: ${0:F2}' -f $weightedFairValue)
Write-Output ('Regular-session close: ${0:F2}' -f $regularSessionClose)
Write-Output ('Close below weighted fair value: {0:P2}' -f $quoteDiscountToFairValue)
