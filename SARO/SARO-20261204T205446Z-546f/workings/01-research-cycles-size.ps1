$ErrorActionPreference = 'Stop'

# Oliver Wyman 2023-2033 retrospective growth bridge, USD billions.
$market2023 = [decimal]94
$market2023BelowPeak = [decimal]0.02
$mroGrowth2022 = [decimal]0.18
$mroGrowth2023 = [decimal]0.22
# 2036 commercial-fleet forecast and physical conversion judgments.
$commercialAircraft2036 = [decimal]41135
$enginesPerAircraft = [decimal]2.1
$annualPhysicalVisitsPerEngine = [decimal]0.19
$annualSubstitutedVisitsPerEngine = [decimal]0.01
# Installed-fleet use shock, common to going concerns. Visits and average scope.
$troughVisitFactor = [decimal]0.75
$troughRealizationFactor = [decimal]0.90
$period5RecoveryFactor = [decimal]0.93
# FY2025 reported commercial baseline and indicative work mix.
$commercialRevenue2025Billion = [decimal]3.607269
$estimatedCommercialVisits2025 = [decimal]950
$visitRealization2025Million = [decimal]3.20
# Scenario judgments. Realization is USD millions per commercial visit.
# Other commercial and noncommercial are external USD billions.
$scenarios = @'
Id,Probability,P5UnshockedVisits,P5Realization,P5OtherCommercial,P5Noncommercial,P10Visits,P10Realization,P10OtherCommercial,P10Noncommercial
A,0.55,1400,3.65,0.75,3.05,1600,4.10,0.95,3.55
B,0.20,1670,3.80,0.95,3.25,2100,4.25,1.25,3.95
C,0.20,1020,3.35,0.55,2.70,950,3.50,0.60,3.05
D,0.05,,,,,,,,
'@ | ConvertFrom-Csv

if (([decimal]'1.10' * [decimal]'1.10') -ne [decimal]'1.21') { throw 'Decimal check failed.' }

$marketPeak = $market2023 / ([decimal]1 - $market2023BelowPeak)
$marketTrough = $market2023 / ([decimal]1 + $mroGrowth2023) / ([decimal]1 + $mroGrowth2022)
$commercialVisitMarket = $commercialAircraft2036 * $enginesPerAircraft * ($annualPhysicalVisitsPerEngine + $annualSubstitutedVisitsPerEngine)
[pscustomobject][ordered]@{
    DerivedMroPeak2019 = $marketPeak
    DerivedMroTrough2020 = $marketTrough
    DeclinePercent = ([decimal]1 - $marketTrough / $marketPeak) * [decimal]100
    CommonTroughCommercialVisitRevenueDeclinePercent = ([decimal]1 - $troughVisitFactor * $troughRealizationFactor) * [decimal]100
    Period10CommercialVisitEquivalents = $commercialVisitMarket
    FY2025OtherCommercialImplied = $commercialRevenue2025Billion - $estimatedCommercialVisits2025 * $visitRealization2025Million / [decimal]1000
} | Format-List
$probabilityTotal = [decimal]0
foreach ($scenario in $scenarios) { $probabilityTotal += [decimal]$scenario.Probability }
if ($probabilityTotal -ne [decimal]1) { throw 'Outcomes do not sum to one.' }
foreach ($scenario in $scenarios | Where-Object Id -ne 'D') {
    $p5Visits = [decimal]::Round([decimal]$scenario.P5UnshockedVisits * $period5RecoveryFactor / [decimal]10) * [decimal]10
    $p10Visits = [decimal]$scenario.P10Visits
    [pscustomobject][ordered]@{
        Id = $scenario.Id
        Probability = [decimal]$scenario.Probability
        P5Visits = $p5Visits
        P5RevenueBillion = $p5Visits * [decimal]$scenario.P5Realization / [decimal]1000 + [decimal]$scenario.P5OtherCommercial + [decimal]$scenario.P5Noncommercial
        P10Visits = $p10Visits
        P10RevenueBillion = $p10Visits * [decimal]$scenario.P10Realization / [decimal]1000 + [decimal]$scenario.P10OtherCommercial + [decimal]$scenario.P10Noncommercial
        P10SharePercent = $p10Visits / $commercialVisitMarket * [decimal]100
    } | Format-List
}
"Probability total = $probabilityTotal"
