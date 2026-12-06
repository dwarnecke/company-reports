[CmdletBinding()]
param()

# Inputs: reviewed outcome table, FY2026 segment results, and completed-session quote.
[decimal]$KnownNumerator = 100
[decimal]$KnownRate = 1.10

$Outcomes = @(
    [pscustomobject]@{ Name = 'Standard Endures'; Probability = [decimal]0.35; FairValue = [decimal]910.92 },
    [pscustomobject]@{ Name = 'Open Duopoly'; Probability = [decimal]0.45; FairValue = [decimal]394.91 },
    [pscustomobject]@{ Name = 'Score Displacement'; Probability = [decimal]0.15; FairValue = [decimal]18.91 },
    [pscustomobject]@{ Name = 'Leveraged Restructuring'; Probability = [decimal]0.05; FairValue = [decimal]0.00 }
)

[decimal]$TotalRevenue2026 = 2534.873
[decimal]$ScoresRevenue2026 = 1652.222
[decimal]$ScoresRevenue2025 = 1168.575
[decimal]$ScoresOperatingIncome2026 = 1489.862
[decimal]$SoftwareRevenue2026 = 882.651
[decimal]$SoftwareRevenue2025 = 822.294
[decimal]$SoftwareOperatingIncome2026 = 249.621
[decimal]$Quote = 703.49

[decimal]$KnownResult = $KnownNumerator / $KnownRate / $KnownRate
[decimal]$ProbabilityTotal = 0
[decimal]$WeightedValue = 0
foreach ($Outcome in $Outcomes) {
    $ProbabilityTotal += $Outcome.Probability
    $WeightedValue += $Outcome.Probability * $Outcome.FairValue
}

[decimal]$ScoresShare = $ScoresRevenue2026 / $TotalRevenue2026
[decimal]$ScoresGrowth = $ScoresRevenue2026 / $ScoresRevenue2025 - 1
[decimal]$ScoresMargin = $ScoresOperatingIncome2026 / $ScoresRevenue2026
[decimal]$SoftwareShare = $SoftwareRevenue2026 / $TotalRevenue2026
[decimal]$SoftwareGrowth = $SoftwareRevenue2026 / $SoftwareRevenue2025 - 1
[decimal]$SoftwareMargin = $SoftwareOperatingIncome2026 / $SoftwareRevenue2026
[decimal]$QuotePremium = $Quote - $WeightedValue
[decimal]$QuotePremiumPercent = $Quote / $WeightedValue - 1

Write-Output ('Known calculation: {0:N12}' -f $KnownResult)
Write-Output ('Probability total: {0:N12}' -f $ProbabilityTotal)
Write-Output ('Weighted value from printed outcomes: {0:N6}' -f $WeightedValue)
Write-Output ('Scores revenue share: {0:P4}' -f $ScoresShare)
Write-Output ('Scores revenue growth: {0:P4}' -f $ScoresGrowth)
Write-Output ('Scores operating margin: {0:P4}' -f $ScoresMargin)
Write-Output ('Software revenue share: {0:P4}' -f $SoftwareShare)
Write-Output ('Software revenue growth: {0:P4}' -f $SoftwareGrowth)
Write-Output ('Software operating margin: {0:P4}' -f $SoftwareMargin)
Write-Output ('Quote premium to weighted value: {0:N6}' -f $QuotePremium)
Write-Output ('Quote premium percentage: {0:P4}' -f $QuotePremiumPercent)
