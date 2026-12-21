# Revenue and market values in USD billions. All outcome inputs are judgments.
$CurrentComparableRevenue = 13.45
$FISProFormaRevenue2024 = 12.520
$FISProFormaRevenue2025 = 13.186
$IssuerRevenue2024 = 2.393
$IssuerRevenue2025 = 2.509
$LegacyFISRevenue2023 = 9.831
$LegacyFISRevenue2025 = 10.677
$FISMarketStudy2023 = 193
$EstimatedMarketGrowth2023To2026 = 0.05
$AdditionalInternalAndLegacySpend = 0.12
$EstimatedLongRunMarketGrowth = 0.045
$Outcomes = @(
    [pscustomobject]@{ ID = 'A'; Probability = 0.50; P5 = 16.20; P10 = 20.00 }
    [pscustomobject]@{ ID = 'B'; Probability = 0.20; P5 = 18.00; P10 = 25.50 }
    [pscustomobject]@{ ID = 'C'; Probability = 0.15; P5 = 12.50; P10 = 14.30 }
    [pscustomobject]@{ ID = 'D'; Probability = 0.08; P5 = 14.25; P10 = 17.00 }
    [pscustomobject]@{ ID = 'E'; Probability = 0.05; P5 = 15.50; P10 = 19.00 }
    [pscustomobject]@{ ID = 'F'; Probability = 0.02; P5 = $null; P10 = $null }
)

function Get-Cagr($First, $Last, $Years) {
    [math]::Pow($Last / $First, 1.0 / $Years) - 1
}

$MarketNow = $FISMarketStudy2023 * [math]::Pow(1 + $EstimatedMarketGrowth2023To2026, 3) * (1 + $AdditionalInternalAndLegacySpend)
$Market10 = $MarketNow * [math]::Pow(1 + $EstimatedLongRunMarketGrowth, 10)
$ProbabilityTotal = ($Outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Round($ProbabilityTotal, 8) -ne 1) { throw 'Outcome probabilities must sum to 1.' }

'Market today {0:N2}; market in period 10 {1:N2}; starting FIS spend penetration {2:P2}.' -f $MarketNow,$Market10,($CurrentComparableRevenue/$MarketNow)
'Past annual growth: 2023-25 legacy FIS {0:P2}; 2024-25 combined pro forma {1:P2}; 2024-25 issuer carve-out pro forma {2:P2}.' -f (Get-Cagr $LegacyFISRevenue2023 $LegacyFISRevenue2025 2),(Get-Cagr $FISProFormaRevenue2024 $FISProFormaRevenue2025 1),(Get-Cagr $IssuerRevenue2024 $IssuerRevenue2025 1)
foreach ($Outcome in $Outcomes) {
    if ($null -eq $Outcome.P5) {
        '{0}: probability {1:N2}. Equity restructuring; no going-concern size for legacy shareholders.' -f $Outcome.ID,$Outcome.Probability
        continue
    }
    '{0}: probability {1:N2}; P5 {2:N2}; P10 {3:N2}; annual growth today-P5 {4:P2}, P5-P10 {5:P2}, today-P10 {6:P2}; P10 spend penetration {7:P2}.' -f $Outcome.ID,$Outcome.Probability,$Outcome.P5,$Outcome.P10,(Get-Cagr $CurrentComparableRevenue $Outcome.P5 5),(Get-Cagr $Outcome.P5 $Outcome.P10 5),(Get-Cagr $CurrentComparableRevenue $Outcome.P10 10),($Outcome.P10/$Market10)
}
'Probability total {0:N2}' -f $ProbabilityTotal
