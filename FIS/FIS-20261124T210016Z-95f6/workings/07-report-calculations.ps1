$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Report-stage inputs. Currency figures are USD millions except per-share values.
[decimal]$BankingRevenue2025 = 7285d
[decimal]$BankingRevenue2024 = 6892d
[decimal]$BankingOperatingContribution = 2425d
[decimal]$CapitalRevenue2025 = 3196d
[decimal]$CapitalRevenue2024 = 2979d
[decimal]$CapitalOperatingContribution = 1231d
[decimal]$TotalRevenue2025 = 10677d
[decimal]$Quote = 27.14d

$Outcomes = @(
    [pscustomobject]@{Name='Integrated Platform'; Probability=0.30d; FairValue=93.79d},
    [pscustomobject]@{Name='Captive Repair'; Probability=0.40d; FairValue=71.51d},
    [pscustomobject]@{Name='Modular Erosion'; Probability=0.15d; FairValue=8.29d},
    [pscustomobject]@{Name='Strategic Separation'; Probability=0.10d; FairValue=56.57d},
    [pscustomobject]@{Name='Financial Restructuring'; Probability=0.05d; FairValue=0d}
)

function Assert-D([string]$Label, [decimal]$Actual, [decimal]$Expected) {
    if ($Actual -ne $Expected) { throw "$Label failed: actual=$Actual expected=$Expected" }
}

# Small known calculation before report calculations.
[decimal]$KnownCheck = 0.25d * 80d
Assert-D 'Known probability-weighted value' $KnownCheck 20d

[decimal]$ProbabilitySum = 0d
[decimal]$WeightedValue = 0d
foreach ($Outcome in $Outcomes) {
    $ProbabilitySum += $Outcome.Probability
    $WeightedValue += $Outcome.Probability * $Outcome.FairValue
}
Assert-D 'Probability sum' $ProbabilitySum 1d
Assert-D 'Printed-table weighted value before rounding' $WeightedValue 63.6415d

[decimal]$BankingShare = $BankingRevenue2025 / $TotalRevenue2025
[decimal]$CapitalShare = $CapitalRevenue2025 / $TotalRevenue2025
[decimal]$CorporateShare = 196d / $TotalRevenue2025
[decimal]$BankingGrowth = ($BankingRevenue2025 / $BankingRevenue2024) - 1d
[decimal]$CapitalGrowth = ($CapitalRevenue2025 / $CapitalRevenue2024) - 1d
[decimal]$CorporateGrowth = (196d / 256d) - 1d
[decimal]$BankingMargin = $BankingOperatingContribution / $BankingRevenue2025
[decimal]$CapitalMargin = $CapitalOperatingContribution / $CapitalRevenue2025
[decimal]$QuoteDiscount = 1d - ($Quote / $WeightedValue)

Write-Output ('KNOWN={0:N2}; PROBABILITY_SUM={1:N12}; WEIGHTED={2:N6}; WEIGHTED_ROUNDED={3:N0}' -f $KnownCheck,$ProbabilitySum,$WeightedValue,[decimal]::Round($WeightedValue,0))
Write-Output ('BANKING share={0:P4}; growth={1:P4}; margin={2:P4}' -f $BankingShare,$BankingGrowth,$BankingMargin)
Write-Output ('CAPITAL share={0:P4}; growth={1:P4}; margin={2:P4}' -f $CapitalShare,$CapitalGrowth,$CapitalMargin)
Write-Output ('CORPORATE share={0:P4}; growth={1:P4}' -f $CorporateShare,$CorporateGrowth)
Write-Output ('QUOTE={0:N2}; QUOTE_DISCOUNT_TO_WEIGHTED={1:P4}' -f $Quote,$QuoteDiscount)
