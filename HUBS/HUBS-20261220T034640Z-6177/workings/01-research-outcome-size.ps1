$ErrorActionPreference = 'Stop'

# USD billions. Reported revenue from FY2025 10-K and Q3 2026 and Q3 2025 10-Qs.
$fiscal2025Revenue = 3.131266
$fiscal2024Revenue = 2.627543
$fiscal2023Revenue = 2.170230
$nineMonths2026Revenue = 2.740301
$nineMonths2025Revenue = 2.284520
$quarter2026Revenue = 0.947565
$quarter2025Revenue = 0.809518
$yearsSinceFiscal2023 = 2.75

# Primary researchers' USD estimates for their respective 2025 software scopes.
$metrigy2025 = 83.0
$metrigyGrowth = 0.016
$appsRunTheWorld2025 = 91.9
$appsRunTheWorldGrowth = 0.073
$currentSoftwareEquivalent = 92
$currentLegacyEquivalent = 18
$probabilities = [ordered]@{ A = 0.35d; B = 0.20d; C = 0.10d; D = 0.15d; E = 0.10d; F = 0.05d; G = 0.04d; H = 0.01d }

# Scenario size and market are judgments. Revenue endpoints are in periods 5 and 10.
$outcomes = [ordered]@{
    A = @{ Revenue5 = 6.7; Revenue10 = 10.3; Software10 = 155; Legacy10 = 30; Reason = 'Paid customer acquisition normalizes, embedded cohorts renew, and ARPA rises with selective adoption.' }
    B = @{ Revenue5 = 9.0; Revenue10 = 17.0; Software10 = 195; Legacy10 = 25; Reason = 'Paid repeat agent work transfers a meaningful portion of manual and outsourced workflow spend into platform revenue.' }
    C = @{ Revenue5 = 8.1; Revenue10 = 14.0; Software10 = 155; Legacy10 = 30; Reason = 'Larger multi-Hub wins replace existing point software and services as companies consolidate procurement.' }
    D = @{ Revenue5 = 5.3; Revenue10 = 7.0; Software10 = 140; Legacy10 = 30; Reason = 'A persistently smaller new-logo funnel compounds slowly, while deeper accounts keep renewing.' }
    E = @{ Revenue5 = 3.5; Revenue10 = 4.0; Software10 = 145; Legacy10 = 25; Reason = 'Portable workflows and cross-CRM agents erode expansion, renewal and pricing; a narrower replacement product stabilizes.' }
    F = @{ Revenue5 = 4.7; Revenue10 = 6.9; Software10 = 155; Legacy10 = 30; Reason = 'Reorganization impairs execution; a later reset rebuilds distribution and product reliability from a smaller base.' }
    G = @{ Revenue5 = 3.8; Revenue10 = 5.5; Software10 = 155; Legacy10 = 30; Reason = 'A trust shock causes churn and delayed purchasing; verified remediation enables a gradual recovery.' }
}

function Get-Cagr($start, $end, $years) {
    [math]::Pow($end / $start, 1 / $years) - 1
}

$probabilitySum = [decimal]($probabilities.Values | Measure-Object -Sum).Sum
if ($probabilitySum -ne 1) {
    throw "Probability sum is $probabilitySum."
}
$lastTwelveMonthsRevenue = $fiscal2025Revenue + $nineMonths2026Revenue - $nineMonths2025Revenue
$currentMarket = $currentSoftwareEquivalent + $currentLegacyEquivalent
$lines = @(
    '| ID | Period-5 revenue | Period-10 revenue | Main market today and in period 10 | HubSpot share today and in period 10 | Inputs and annual revenue growth |'
    '|---|---:|---:|---|---|---|'
)
foreach ($entry in $outcomes.GetEnumerator()) {
    $outcome = $entry.Value
    $market10 = $outcome.Software10 + $outcome.Legacy10
    $currentShare = $lastTwelveMonthsRevenue / $currentMarket
    $share10 = $outcome.Revenue10 / $market10
    $growth1 = Get-Cagr $lastTwelveMonthsRevenue $outcome.Revenue5 5
    $growth2 = Get-Cagr $outcome.Revenue5 $outcome.Revenue10 5
    $growthAll = Get-Cagr $lastTwelveMonthsRevenue $outcome.Revenue10 10
    $marketGrowth = Get-Cagr $currentMarket $market10 10
    $lines += '| {0} | ${1:N1}B | ${2:N1}B | ${3:N0}B to ${4:N0}B (${5:N0}B software and ${6:N0}B older substitutes), {7:P1} CAGR | {8:P2} to {9:P2} | {10} {11:P1} in years 1-5, {12:P1} in years 6-10, {13:P1} over ten years. |' -f $entry.Key, $outcome.Revenue5, $outcome.Revenue10, $currentMarket, $market10, $outcome.Software10, $outcome.Legacy10, $marketGrowth, $currentShare, $share10, $outcome.Reason, $growth1, $growth2, $growthAll
}
$lines += '| H | n/a | n/a | See outcome H | n/a | Creditor recovery. |'
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size.md') -Encoding UTF8
$lines

[pscustomobject]@{
    ProbabilitySum = $probabilitySum
    LastTwelveMonthsRevenueBillions = $lastTwelveMonthsRevenue
    Fiscal2025YearOverYear = $fiscal2025Revenue / $fiscal2024Revenue - 1
    Fiscal2023ToTtmRevenueCagr = Get-Cagr $fiscal2023Revenue $lastTwelveMonthsRevenue $yearsSinceFiscal2023
    QuarterYearOverYear = $quarter2026Revenue / $quarter2025Revenue - 1
    CurrentSoftwareBenchmarksMeanBillions = ($metrigy2025 * (1 + $metrigyGrowth) + $appsRunTheWorld2025 * (1 + $appsRunTheWorldGrowth)) / 2
    CurrentMarketBillions = $currentMarket
} | Format-List
