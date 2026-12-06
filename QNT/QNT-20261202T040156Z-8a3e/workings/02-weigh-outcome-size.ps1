$ErrorActionPreference = 'Stop'

# Conditional midpoint judgments. Buyers are distinct purchasing organizations
# within each outcome and period. Spend is annual QNT revenue per buyer in USD
# millions, including recognized delivery, usage, support or implementation.
$outcomes = @(
    [pscustomobject]@{
        Id = 'R'
        Probability = [decimal]0.45
        Period5 = @(
            @{ Cohort = 'Institutional systems or major projects'; Buyers = 5; Spend = [decimal]12 }
            @{ Cohort = 'Research access and support'; Buyers = 60; Spend = [decimal]1 }
        )
        Period10 = @(
            @{ Cohort = 'Institutional systems or major projects'; Buyers = 8; Spend = [decimal]14 }
            @{ Cohort = 'Research access and support'; Buyers = 110; Spend = [decimal]0.8 }
        )
        InstitutionalMarketBuyers10 = 500
        CommercialMarketBuyers10 = 1000
    }
    [pscustomobject]@{
        Id = 'C'
        Probability = [decimal]0.20
        Period5 = @(
            @{ Cohort = 'System or dedicated capacity purchases'; Buyers = 10; Spend = [decimal]15 }
            @{ Cohort = 'Managed access and implementation'; Buyers = 100; Spend = [decimal]1.5 }
        )
        Period10 = @(
            @{ Cohort = 'System or dedicated capacity purchases'; Buyers = 30; Spend = [decimal]20 }
            @{ Cohort = 'Managed access and implementation'; Buyers = 300; Spend = [decimal]2 }
        )
        InstitutionalMarketBuyers10 = 1000
        CommercialMarketBuyers10 = 4000
    }
    [pscustomobject]@{
        Id = 'U'
        Probability = [decimal]0.15
        Period5 = @(
            @{ Cohort = 'System or dedicated capacity purchases'; Buyers = 20; Spend = [decimal]20 }
            @{ Cohort = 'Integrated access and implementation'; Buyers = 100; Spend = [decimal]2 }
        )
        Period10 = @(
            @{ Cohort = 'System or dedicated capacity purchases'; Buyers = 50; Spend = [decimal]24 }
            @{ Cohort = 'Integrated access and implementation'; Buyers = 480; Spend = [decimal]5 }
        )
        InstitutionalMarketBuyers10 = 1000
        CommercialMarketBuyers10 = 4000
    }
    [pscustomobject]@{
        Id = 'P'
        Probability = [decimal]0.10
        Period5 = @(
            @{ Cohort = 'Large software and integration relationships'; Buyers = 12; Spend = [decimal]2 }
            @{ Cohort = 'Other software and services'; Buyers = 90; Spend = [decimal]0.4 }
        )
        Period10 = @(
            @{ Cohort = 'Large software and integration relationships'; Buyers = 20; Spend = [decimal]2 }
            @{ Cohort = 'Other software and services'; Buyers = 150; Spend = [decimal]0.4 }
        )
        InstitutionalMarketBuyers10 = 1000
        CommercialMarketBuyers10 = 2000
    }
)
$failureProbability = [decimal]0.10

# Source inputs. Filing figures in USD millions except stock price inputs.
# IonQ FY2021 and FY2025 10-Ks, D-Wave 2023 S-1/A and FY2025 10-K,
# Microsoft Azure pricing, and the Quantinuum research baseline.
$ionqRevenueBeginning = [decimal]2.099
$ionqRevenueEnd = [decimal]130.016
$dWaveRevenueBeginning = [decimal]6.279
$dWaveRevenueEnd = [decimal]24.587
$dWavePublicFloat = [decimal]336722007
$dWaveNonAffiliateMarketValue = [decimal]4929610182
$azureMonthlyPrice = @([decimal]0.125, [decimal]0.175)
$startingCash = [decimal]1936.114
$trailingCashUse = [decimal]372.087

function Get-PeriodTotals {
    param([array]$Cohorts)

    $buyers = [decimal]0
    $revenue = [decimal]0
    foreach ($cohort in $Cohorts) {
        $buyers += [decimal]$cohort.Buyers
        $revenue += [decimal]$cohort.Buyers * $cohort.Spend
    }
    [pscustomobject]@{ Buyers = $buyers; Revenue = $revenue }
}

$control = Get-PeriodTotals -Cohorts @(
    @{ Buyers = 2; Spend = [decimal]0.5 }
    @{ Buyers = 1; Spend = [decimal]0.25 }
)
if ($control.Buyers -ne [decimal]3 -or $control.Revenue -ne [decimal]1.25) {
    throw 'Decimal calculation control failed.'
}
Write-Output "Known calculation: $($control.Buyers) buyers, USD $($control.Revenue) million revenue."

$probabilityTotal = $failureProbability
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
    $period5 = Get-PeriodTotals -Cohorts $outcome.Period5
    $period10 = Get-PeriodTotals -Cohorts $outcome.Period10
    $market10 = [decimal]$outcome.InstitutionalMarketBuyers10 + [decimal]$outcome.CommercialMarketBuyers10
    $buyerShare10 = [decimal]100 * $period10.Buyers / $market10
    Write-Output "$($outcome.Id) probability $($outcome.Probability). Period 5 $($period5.Buyers) buyers, USD $($period5.Revenue) million. Period 10 $($period10.Buyers) buyers, USD $($period10.Revenue) million. Market $market10 buyers, QNT buyer share $buyerShare10 percent."
}
if ($probabilityTotal -ne [decimal]1) {
    throw "Probabilities sum to $probabilityTotal."
}
Write-Output "F probability $failureProbability. No going-concern size."
Write-Output "Total probability: $probabilityTotal"
Write-Output "IonQ FY2025/FY2021 revenue multiple: $($ionqRevenueEnd / $ionqRevenueBeginning)"
Write-Output "D-Wave FY2025/FY2021 revenue multiple: $($dWaveRevenueEnd / $dWaveRevenueBeginning)"
Write-Output "D-Wave June 30, 2025 NYSE close implied by cover: $($dWaveNonAffiliateMarketValue / $dWavePublicFloat)"
foreach ($price in $azureMonthlyPrice) {
    Write-Output "Annualized Azure H2 subscription before infrastructure charges, USD millions: $($price * [decimal]12)"
}
Write-Output "Starting cash divided by trailing operating and investing cash use in years, constant-use illustration: $($startingCash / $trailingCashUse)"
