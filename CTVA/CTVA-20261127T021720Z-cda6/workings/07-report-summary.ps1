# Inputs: USD per share except shares (millions) and rates.
[decimal]$ProbabilityA = 0.30
[decimal]$ProbabilityB = 0.45
[decimal]$ProbabilityC = 0.15
[decimal]$ProbabilityD = 0.08
[decimal]$ProbabilityE = 0.02
[decimal]$ValueA = 17.80
[decimal]$ValueB = 12.67
[decimal]$ValueC = 6.08
[decimal]$ValueD = 11.59
[decimal]$ValueE = 0.00
[decimal]$RegularSessionClose = 8.23
[decimal]$DilutedSharesMillions = 669.504
[decimal]$TreasuryYield = 0.0485
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DebtShare = 0.08865342

[decimal]$known = 1
$known *= [decimal]1.10
$known *= [decimal]1.10
if ($known -ne [decimal]1.21) { throw 'Decimal arithmetic check failed.' }

[decimal]$probabilitySum = $ProbabilityA + $ProbabilityB + $ProbabilityC + $ProbabilityD + $ProbabilityE
if ($probabilitySum -ne [decimal]1.00) { throw 'Probability sum failed.' }

[decimal]$weightedFairValue =
    ($ProbabilityA * $ValueA) +
    ($ProbabilityB * $ValueB) +
    ($ProbabilityC * $ValueC) +
    ($ProbabilityD * $ValueD) +
    ($ProbabilityE * $ValueE)
[decimal]$discountRate = $TreasuryYield + $EquityRiskPremium
[decimal]$quoteGap = $weightedFairValue - $RegularSessionClose
[decimal]$quoteDiscount = $quoteGap / $weightedFairValue
[decimal]$modeledLow = [decimal]0.00
[decimal]$modeledHigh = $ValueA

Write-Output ('Known check: {0:N2}' -f $known)
Write-Output ('Probability sum: {0:N2}' -f $probabilitySum)
Write-Output ('Weighted fair value from displayed outcomes: {0:N4}' -f $weightedFairValue)
Write-Output ('Discount rate: {0:P2}' -f $discountRate)
Write-Output ('Diluted shares: {0:N3} million' -f $DilutedSharesMillions)
Write-Output ('Debt share: {0:P4}' -f $DebtShare)
Write-Output ('Regular-session close / gap / discount: {0:N2} / {1:N4} / {2:P2}' -f $RegularSessionClose,$quoteGap,$quoteDiscount)
Write-Output ('Modeled range: {0:N2} to {1:N2}' -f $modeledLow,$modeledHigh)
