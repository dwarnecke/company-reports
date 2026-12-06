# Apple Inc. (AAPL) weigh-stage outcome economics
# Valuation date: 2026-11-09. USD millions except percentages.
# This script sizes operating paths only. It contains no DCF, discounting, or fair value.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { throw 'Zero denominator' }
    return [decimal]::Round(($Numerator / $Denominator) * 100, 4)
}

# Arithmetic check required by policy.
$factor = [decimal]1
1..2 | ForEach-Object { $factor = $factor * ([decimal]1 + [decimal]0.10) }
$testPv = [decimal]100 / $factor
if ([decimal]::Round($testPv, 4) -ne [decimal]82.6446) { throw 'Decimal arithmetic check failed' }

# Research-stage FY2026/TTM owner-cash bridge.
$revenue = [decimal]478834
$netIncome = [decimal]132175
$da = [decimal]13423
$capex = [decimal]9041
$workingCapitalTimingInvestment = [decimal]14858
$netBorrowing = [decimal]-18307
$otherInvestingSensitivity = [decimal]2389
$tariffRefundAfterTaxEstimate = [decimal]729.52765
$iphoneRevenue = [decimal]254098
$servicesRevenue = [decimal]123301
$servicesGrossProfit = [decimal]93943
$totalGrossProfit = [decimal]233602
$greaterChinaRevenue = [decimal]82378
$fy2026RnD = [decimal]45765
$fy2025RnD = [decimal]34550
$fy2026GrossMargin = [decimal]48.79
$decemberGuidanceGrossMarginMidpoint = [decimal]45.5

$reportedOwnerCash = $netIncome + $da - $capex - $workingCapitalTimingInvestment + $netBorrowing
$ownerCashAfterOtherInvestingSensitivity = $reportedOwnerCash - $otherInvestingSensitivity
$ownerCashAfterTariffEstimate = $reportedOwnerCash - $tariffRefundAfterTaxEstimate

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Ecosystem renewal'; Probability=[decimal]0.23
        RevenueCagrP1To5Low=[decimal]6; RevenueCagrP1To5High=[decimal]9
        RevenueCagrP6To10Low=[decimal]4; RevenueCagrP6To10High=[decimal]7
        GrossMarginP5To10Low=[decimal]47; GrossMarginP5To10High=[decimal]51
        OwnerCashMarginP5To10Low=[decimal]21; OwnerCashMarginP5To10High=[decimal]25
    },
    [pscustomobject]@{
        ID='O2'; Name='Durable incumbency'; Probability=[decimal]0.45
        RevenueCagrP1To5Low=[decimal]3; RevenueCagrP1To5High=[decimal]6
        RevenueCagrP6To10Low=[decimal]2; RevenueCagrP6To10High=[decimal]4
        GrossMarginP5To10Low=[decimal]44; GrossMarginP5To10High=[decimal]48
        OwnerCashMarginP5To10Low=[decimal]18; OwnerCashMarginP5To10High=[decimal]22
    },
    [pscustomobject]@{
        ID='O3'; Name='Regulated platform'; Probability=[decimal]0.16
        RevenueCagrP1To5Low=[decimal]1; RevenueCagrP1To5High=[decimal]4
        RevenueCagrP6To10Low=[decimal]1; RevenueCagrP6To10High=[decimal]3
        GrossMarginP5To10Low=[decimal]39; GrossMarginP5To10High=[decimal]44
        OwnerCashMarginP5To10Low=[decimal]14; OwnerCashMarginP5To10High=[decimal]18
    },
    [pscustomobject]@{
        ID='O4'; Name='Compute squeeze'; Probability=[decimal]0.09
        RevenueCagrP1To5Low=[decimal]2; RevenueCagrP1To5High=[decimal]5
        RevenueCagrP6To10Low=[decimal]1; RevenueCagrP6To10High=[decimal]4
        GrossMarginP5To10Low=[decimal]38; GrossMarginP5To10High=[decimal]43
        OwnerCashMarginP5To10Low=[decimal]10; OwnerCashMarginP5To10High=[decimal]16
    },
    [pscustomobject]@{
        ID='O5'; Name='Interface loss'; Probability=[decimal]0.065
        RevenueCagrP1To5Low=[decimal]-3; RevenueCagrP1To5High=[decimal]1
        RevenueCagrP6To10Low=[decimal]-5; RevenueCagrP6To10High=[decimal]0
        GrossMarginP5To10Low=[decimal]30; GrossMarginP5To10High=[decimal]39
        OwnerCashMarginP5To10Low=[decimal]3; OwnerCashMarginP5To10High=[decimal]10
    },
    [pscustomobject]@{
        ID='O6'; Name='Solvency failure'; Probability=[decimal]0.005
        RevenueCagrP1To5Low=$null; RevenueCagrP1To5High=$null
        RevenueCagrP6To10Low=$null; RevenueCagrP6To10High=$null
        GrossMarginP5To10Low=$null; GrossMarginP5To10High=$null
        OwnerCashMarginP5To10Low=$null; OwnerCashMarginP5To10High=[decimal]0
    }
)

$probabilitySum = [decimal](($outcomes | Measure-Object Probability -Sum).Sum)
if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities do not sum to one: $probabilitySum" }

foreach ($outcome in $outcomes) {
    $outcome | Add-Member ProbabilityPct ([decimal]::Round($outcome.Probability * 100, 2))
    if ($null -ne $outcome.OwnerCashMarginP5To10Low) {
        $lowCash = [decimal]::Round($revenue * $outcome.OwnerCashMarginP5To10Low / 100, 1)
        $highCash = [decimal]::Round($revenue * $outcome.OwnerCashMarginP5To10High / 100, 1)
        $outcome | Add-Member OwnerCashAtBaselineRevenueLow $lowCash
        $outcome | Add-Member OwnerCashAtBaselineRevenueHigh $highCash
    } else {
        $outcome | Add-Member OwnerCashAtBaselineRevenueLow $null
        $outcome | Add-Member OwnerCashAtBaselineRevenueHigh ([decimal]0)
    }
}

Write-Output "Arithmetic check: $([decimal]::Round($testPv,4))"
Write-Output "Reported owner cash: $reportedOwnerCash; margin $(Pct $reportedOwnerCash $revenue)%"
Write-Output "After unidentified-other-investing sensitivity: $ownerCashAfterOtherInvestingSensitivity; margin $(Pct $ownerCashAfterOtherInvestingSensitivity $revenue)%"
Write-Output "After estimated tariff-refund removal only: $([decimal]::Round($ownerCashAfterTariffEstimate,1)); margin $(Pct $ownerCashAfterTariffEstimate $revenue)%"
Write-Output "Concentration: iPhone $(Pct $iphoneRevenue $revenue)% of revenue; Services $(Pct $servicesRevenue $revenue)% of revenue and $(Pct $servicesGrossProfit $totalGrossProfit)% of gross profit; Greater China $(Pct $greaterChinaRevenue $revenue)% of revenue"
Write-Output "R&D growth: $(Pct ($fy2026RnD - $fy2025RnD) $fy2025RnD)%"
Write-Output "December-quarter gross-margin guide midpoint is $($fy2026GrossMargin - $decemberGuidanceGrossMarginMidpoint) percentage points below FY2026 gross margin"
Write-Output "Probability sum: $probabilitySum"
foreach ($outcome in $outcomes) {
    Write-Output ("{0} | {1} | p={2}% | revenue CAGR P1-5={3}..{4}% | revenue CAGR P6-10={5}..{6}% | gross margin P5-10={7}..{8}% | owner-cash margin P5-10={9}..{10}% | owner cash at baseline revenue={11}..{12}" -f `
        $outcome.ID,$outcome.Name,$outcome.ProbabilityPct,$outcome.RevenueCagrP1To5Low,$outcome.RevenueCagrP1To5High,$outcome.RevenueCagrP6To10Low,$outcome.RevenueCagrP6To10High,$outcome.GrossMarginP5To10Low,$outcome.GrossMarginP5To10High,$outcome.OwnerCashMarginP5To10Low,$outcome.OwnerCashMarginP5To10High,$outcome.OwnerCashAtBaselineRevenueLow,$outcome.OwnerCashAtBaselineRevenueHigh)
}
