# BBW weigh-stage calculations
# Monetary inputs are USD millions. Outcome revenue paths are operating guardrails,
# not DCF schedules or fair values.

$baseline = [ordered]@{
    FY2025Revenue = [decimal]529.832
    FY2025DTCRevenue = [decimal]485.956
    FY2025ThirdPartyRevenue = [decimal]43.876
    TTMRevenue = [decimal]517.751
    TTMReportedOwnerCash = [decimal]22.632
    TTMNormalizedOwnerCash = [decimal]17.298
    FY2025NetIncome = [decimal]52.203
    FY2025DA = [decimal]14.952
    FY2025Capex = [decimal]25.545
    FY2025WCInvestment = [decimal]4.828
    H1NetNewLocations = [decimal]12
    FY2026MinimumNetNewGuidance = [decimal]50
    FY2025Locations = [decimal]662
    H1FY2026Locations = [decimal]674
}

$historical = @(
    [pscustomobject]@{FY='FY2021'; Revenue=[decimal]411.522; NetIncome=[decimal]47.265; DA=[decimal]12.276; Capex=[decimal]8.130; WCInvestment=[decimal]18.089},
    [pscustomobject]@{FY='FY2022'; Revenue=[decimal]467.937; NetIncome=[decimal]47.985; DA=[decimal]12.482; Capex=[decimal]13.634; WCInvestment=[decimal]7.680},
    [pscustomobject]@{FY='FY2023'; Revenue=[decimal]486.114; NetIncome=[decimal]52.805; DA=[decimal]13.657; Capex=[decimal]18.295; WCInvestment=[decimal]-4.368},
    [pscustomobject]@{FY='FY2024'; Revenue=[decimal]496.404; NetIncome=[decimal]51.785; DA=[decimal]14.772; Capex=[decimal]19.317; WCInvestment=[decimal]20.393},
    [pscustomobject]@{FY='FY2025'; Revenue=[decimal]529.832; NetIncome=[decimal]52.203; DA=[decimal]14.952; Capex=[decimal]25.545; WCInvestment=[decimal]4.828}
)

$thirdPartyHistory = @(
    [pscustomobject]@{FY='FY2020'; CommercialRevenue=[decimal]4.4; PartnerLocations=[decimal]56; FranchiseRevenue=[decimal]1.7; FranchiseLocations=[decimal]80},
    [pscustomobject]@{FY='FY2021'; CommercialRevenue=[decimal]11.5; PartnerLocations=[decimal]61; FranchiseRevenue=[decimal]2.3; FranchiseLocations=[decimal]81},
    [pscustomobject]@{FY='FY2022'; CommercialRevenue=[decimal]18.5; PartnerLocations=[decimal]70; FranchiseRevenue=[decimal]3.2; FranchiseLocations=[decimal]77},
    [pscustomobject]@{FY='FY2023'; CommercialRevenue=[decimal]25.4; PartnerLocations=[decimal]92; FranchiseRevenue=[decimal]4.5; FranchiseLocations=[decimal]83},
    [pscustomobject]@{FY='FY2024'; CommercialRevenue=[decimal]31.4; PartnerLocations=[decimal]138; FranchiseRevenue=[decimal]4.7; FranchiseLocations=[decimal]92},
    [pscustomobject]@{FY='FY2025'; CommercialRevenue=[decimal]38.8; PartnerLocations=[decimal]178; FranchiseRevenue=[decimal]5.1; FranchiseLocations=[decimal]109}
)

$outcomes = @(
    [pscustomobject]@{ID='O1'; Name='Destination revival'; Probability=[decimal]0.28; DTCGrowth1to5=[decimal]0.05; DTCGrowth6to10=[decimal]0.03; ThirdGrowth1to5=[decimal]0.08; ThirdGrowth6to10=[decimal]0.05; TerminalOwnerCashMargin=[decimal]0.08},
    [pscustomobject]@{ID='O2'; Name='Partner platform'; Probability=[decimal]0.24; DTCGrowth1to5=[decimal]0.01; DTCGrowth6to10=[decimal]0.005; ThirdGrowth1to5=[decimal]0.12; ThirdGrowth6to10=[decimal]0.08; TerminalOwnerCashMargin=[decimal]0.10},
    [pscustomobject]@{ID='O3'; Name='Mature plateau'; Probability=[decimal]0.36; DTCGrowth1to5=[decimal]0.00; DTCGrowth6to10=[decimal]0.01; ThirdGrowth1to5=[decimal]0.04; ThirdGrowth6to10=[decimal]0.03; TerminalOwnerCashMargin=[decimal]0.055},
    [pscustomobject]@{ID='O4'; Name='Brand erosion'; Probability=[decimal]0.12; DTCGrowth1to5=[decimal]-0.04; DTCGrowth6to10=[decimal]-0.01; ThirdGrowth1to5=[decimal]-0.02; ThirdGrowth6to10=[decimal]0.00; TerminalOwnerCashMargin=[decimal]0.02}
)

function Percent([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

function Compound-Decimal([decimal]$start, [decimal]$rate, [int]$years) {
    $value = $start
    1..$years | ForEach-Object { $value = $value * ([decimal]1 + $rate) }
    return $value
}

$decimalCheck = [decimal]1 / [decimal]8
if ($decimalCheck -ne [decimal]0.125) { throw 'Decimal arithmetic check failed' }
"Decimal test: 1 / 8 = {0} (expected 0.125)" -f $decimalCheck

"`nHistorical owner-cash margins using NI + D&A - capex - WC investment:"
foreach ($row in $historical) {
    $ownerCash = $row.NetIncome + $row.DA - $row.Capex - $row.WCInvestment
    "{0}: {1:N3}; margin {2:N2}%" -f $row.FY, $ownerCash, (Percent $ownerCash $row.Revenue)
}

$ttmReportedMargin = Percent $baseline.TTMReportedOwnerCash $baseline.TTMRevenue
$ttmNormalizedMargin = Percent $baseline.TTMNormalizedOwnerCash $baseline.TTMRevenue
"TTM reported owner-cash margin: {0:N2}%" -f $ttmReportedMargin
"TTM normalized owner-cash margin: {0:N2}%" -f $ttmNormalizedMargin

$remainingOpenings = $baseline.FY2026MinimumNetNewGuidance - $baseline.H1NetNewLocations
$minimumYearEndLocations = $baseline.FY2025Locations + $baseline.FY2026MinimumNetNewGuidance
"`nLocation guidance cross-check:"
"At least {0} additional net openings are required in H2 ({1} - {2})." -f $remainingOpenings, $baseline.FY2026MinimumNetNewGuidance, $baseline.H1NetNewLocations
"Minimum FY2026 year-end locations implied by guidance: {0} + {1} = {2}." -f $baseline.FY2025Locations, $baseline.FY2026MinimumNetNewGuidance, $minimumYearEndLocations

"`nThird-party revenue per average location proxies (USD thousands):"
for ($i = 1; $i -lt $thirdPartyHistory.Count; $i++) {
    $prior = $thirdPartyHistory[$i - 1]
    $current = $thirdPartyHistory[$i]
    $averagePartnerLocations = ($prior.PartnerLocations + $current.PartnerLocations) / [decimal]2
    $averageFranchiseLocations = ($prior.FranchiseLocations + $current.FranchiseLocations) / [decimal]2
    $commercialPerPartner = [decimal]1000 * $current.CommercialRevenue / $averagePartnerLocations
    $franchisePerLocation = [decimal]1000 * $current.FranchiseRevenue / $averageFranchiseLocations
    "{0}: commercial/average partner location {1:N1}; franchise revenue/average franchise location {2:N1}" -f $current.FY, $commercialPerPartner, $franchisePerLocation
}
"These are only proxies: Commercial includes wholesale/licensing outside partner locations, and franchise revenue includes product, fixture, development-fee, and royalty revenue."

$startingThirdPartyMix = Percent $baseline.FY2025ThirdPartyRevenue $baseline.FY2025Revenue
"`nOutcome revenue-path guardrails:"
"Starting FY2025 third-party revenue mix: {0:N2}%" -f $startingThirdPartyMix
foreach ($outcome in $outcomes) {
    $dtcYear5 = Compound-Decimal $baseline.FY2025DTCRevenue $outcome.DTCGrowth1to5 5
    $dtcYear10 = Compound-Decimal $dtcYear5 $outcome.DTCGrowth6to10 5
    $thirdYear5 = Compound-Decimal $baseline.FY2025ThirdPartyRevenue $outcome.ThirdGrowth1to5 5
    $thirdYear10 = Compound-Decimal $thirdYear5 $outcome.ThirdGrowth6to10 5
    $totalYear10 = $dtcYear10 + $thirdYear10
    $revenueIndex = [decimal]100 * $totalYear10 / $baseline.FY2025Revenue
    $thirdMixYear10 = Percent $thirdYear10 $totalYear10
    "{0} {1}: Y10 revenue {2:N3}; index {3:N1}; third-party mix {4:N2}%; terminal owner-cash margin {5:N2}%" -f $outcome.ID, $outcome.Name, $totalYear10, $revenueIndex, $thirdMixYear10, ([decimal]100 * $outcome.TerminalOwnerCashMargin)
}

$probabilityTotal = [decimal](($outcomes | Measure-Object -Property Probability -Sum).Sum)
"`nProbability check: {0}" -f $probabilityTotal
if ($probabilityTotal -ne [decimal]1) { throw "Outcome probabilities must sum exactly to 1; got $probabilityTotal" }

"Probabilities:"
foreach ($outcome in $outcomes) {
    "{0} {1}: {2:N2}%" -f $outcome.ID, $outcome.Name, ([decimal]100 * $outcome.Probability)
}
