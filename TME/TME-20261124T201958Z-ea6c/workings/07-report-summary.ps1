Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Report inputs. USD per ADS unless identified otherwise.
[decimal]$ecosystemProbability = 0.25
[decimal]$ecosystemValue = 20.52
[decimal]$utilityProbability = 0.50
[decimal]$utilityValue = 16.26
[decimal]$erosionProbability = 0.20
[decimal]$erosionValue = 11.21
[decimal]$severanceProbability = 0.05
[decimal]$severanceValue = 2.51
[decimal]$latestCompletedClose = 8.97

# FY2025 revenue categories, RMB millions.
[decimal]$music2025 = 26726
[decimal]$music2024 = 21742
[decimal]$social2025 = 6176
[decimal]$social2024 = 6659
[decimal]$revenue2025 = 32902

# Financing inputs, RMB millions.
[decimal]$financialDebt = 21767
[decimal]$parentEquity = 77742
[decimal]$nonControllingEquity = 2839

# Final sensitivities from the refute analysis.
$sensitivities = @(
    [pscustomobject]@{ Name='Ecosystem Compounds'; Minus=[decimal]22.72; Plus=[decimal]18.84; NoBorrowing=[decimal]20.16; Hold=[decimal]19.55 },
    [pscustomobject]@{ Name='Durable Utility'; Minus=[decimal]17.62; Plus=[decimal]15.21; NoBorrowing=[decimal]16.00; Hold=[decimal]16.51 },
    [pscustomobject]@{ Name='Moat Erodes'; Minus=[decimal]11.76; Plus=[decimal]10.76; NoBorrowing=[decimal]11.03; Hold=[decimal]11.81 }
)

# Required small known check.
[decimal]$knownDenominator = 1
$knownDenominator *= [decimal]1.10
[decimal]$knownPresentValue = [decimal]100 / $knownDenominator

[decimal]$probabilitySum = $ecosystemProbability + $utilityProbability + $erosionProbability + $severanceProbability
[decimal]$weightedValue = ($ecosystemProbability * $ecosystemValue) +
    ($utilityProbability * $utilityValue) +
    ($erosionProbability * $erosionValue) +
    ($severanceProbability * $severanceValue)
[decimal]$quoteGap = $weightedValue - $latestCompletedClose

[decimal]$musicShare = $music2025 / $revenue2025
[decimal]$socialShare = $social2025 / $revenue2025
[decimal]$musicGrowth = ($music2025 / $music2024) - 1
[decimal]$socialGrowth = ($social2025 / $social2024) - 1
[decimal]$debtShare = $financialDebt / ($financialDebt + $parentEquity + $nonControllingEquity)

function Round-Dollar([decimal]$value) {
    return [decimal]::Round($value, 0, [MidpointRounding]::AwayFromZero)
}

Write-Output ('Known check: {0:N6}' -f $knownPresentValue)
Write-Output ('Probability sum: {0:N10}' -f $probabilitySum)
Write-Output ('Weighted value from printed outcomes: {0:N4}; report rounding: ${1:N0}' -f $weightedValue,(Round-Dollar $weightedValue))
Write-Output ('Completed close: ${0:N2}; rounded: ${1:N0}; rounded fair-value gap: ${2:N0}' -f $latestCompletedClose,(Round-Dollar $latestCompletedClose),(Round-Dollar $quoteGap))
Write-Output ('Outcome report values: ${0:N0}; ${1:N0}; ${2:N0}; ${3:N2}' -f (Round-Dollar $ecosystemValue),(Round-Dollar $utilityValue),(Round-Dollar $erosionValue),$severanceValue)
Write-Output ('FY2025 music share={0:P1}, growth={1:P1}; social share={2:P1}, growth={3:P1}' -f $musicShare,$musicGrowth,$socialShare,$socialGrowth)
Write-Output ('Debt share={0:P1}' -f $debtShare)
foreach ($row in $sensitivities) {
    Write-Output ('{0}: ${1:N0} | ${2:N0} | ${3:N0} | ${4:N0}' -f $row.Name,(Round-Dollar $row.Minus),(Round-Dollar $row.Plus),(Round-Dollar $row.NoBorrowing),(Round-Dollar $row.Hold))
}
