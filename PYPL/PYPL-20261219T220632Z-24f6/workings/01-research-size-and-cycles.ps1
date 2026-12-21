$ErrorActionPreference = 'Stop'

# USD billions except commerce market values in trillions. Market source is Worldpay GPR 2026.
$annualRevenue = @{
    FY2019 = [decimal]17.772; FY2021 = [decimal]25.371; FY2022 = [decimal]27.518
    FY2023 = [decimal]29.771; FY2024 = [decimal]31.797; FY2025 = [decimal]33.172
    NineMonths2025 = [decimal]24.496; NineMonths2026 = [decimal]25.619
}
$commerce2025 = [decimal]7.6 + 28.5
$commerce2030 = [decimal]11 + 33.7
$commerceGrowthAfter2030 = [decimal]0.04
$ltmPaymentVolume = @([decimal]475.135, [decimal]463.955, [decimal]486.448, [decimal]487.138)
$ltmPeerToPeer = @([decimal]109.810, [decimal]108.643, [decimal]115.198, [decimal]116.058)
$scenarios = @(
    @{Id='A'; Period5=[decimal]42; Period10=[decimal]54; RevenuePerNonP2PDollar=[decimal]0.021; Probability=[decimal]0.50},
    @{Id='B'; Period5=[decimal]34; Period10=[decimal]37; RevenuePerNonP2PDollar=[decimal]0.019; Probability=[decimal]0.30},
    @{Id='C'; Period5=[decimal]50; Period10=[decimal]73; RevenuePerNonP2PDollar=[decimal]0.024; Probability=[decimal]0.15},
    @{Id='D'; Period5=[decimal]29; Period10=[decimal]36; RevenuePerNonP2PDollar=[decimal]0.029; Probability=[decimal]0.04},
    @{Id='E'; Probability=[decimal]0.01}
)
$pspVolumeShare2024 = [decimal]0.44 # PayPal Investor Day 2025, Financial Outlook slide 5
$estimatedPspScopeYield = [decimal]0.013
$gfcIndustryRevenue = @([decimal]1219, [decimal]1099, [decimal]1162, [decimal]1339)
$covidIndustryPct = [decimal]-5
$gfcPaypalRevenue = @([decimal]2403.669, [decimal]2795.945, [decimal]3435.647, [decimal]4412)
$gfcPaypalContribution = @([decimal]480.772, [decimal]463.382, [decimal]721.641, [decimal]978)
$covidPaypalRevenue = @([decimal]17772, [decimal]21454, [decimal]25371)
$covidPaypalOperatingIncome = @([decimal]2719, [decimal]3289, [decimal]4262)

function Get-GrowthFactor([decimal]$factor, [int]$periods) {
    [decimal]$result = 1
    for ($period = 1; $period -le $periods; $period++) { $result *= $factor }
    return $result
}

function Get-Cagr([decimal]$ending, [decimal]$starting, [int]$years) {
    $target = $ending / $starting
    [decimal]$low = 0
    [decimal]$high = 1 + $target
    for ($iteration = 0; $iteration -lt 65; $iteration++) {
        $trial = ($low + $high) / 2
        if ((Get-GrowthFactor $trial $years) -lt $target) { $low = $trial } else { $high = $trial }
    }
    return ((($low + $high) / 2) - 1) * 100
}

function Get-DecimalSum($values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += $value }
    return $total
}

if ((Get-GrowthFactor 1.10 2) -ne [decimal]1.21 -or [decimal]::Round((Get-Cagr 121 100 2), 8) -ne 10) {
    throw 'Compound growth check failed.'
}
$startingRevenue = $annualRevenue.FY2025 + $annualRevenue.NineMonths2026 - $annualRevenue.NineMonths2025
$commerce2026 = $commerce2025 * (1 + (Get-Cagr $commerce2030 $commerce2025 5) / 100)
$commerce2036 = $commerce2030 * (Get-GrowthFactor (1 + $commerceGrowthAfter2030) 6)
$totalVolume = Get-DecimalSum $ltmPaymentVolume
$p2pVolume = Get-DecimalSum $ltmPeerToPeer
$merchantVolume = $totalVolume - $p2pVolume
$estimatedPspScopeVolume = $totalVolume * $pspVolumeShare2024
$divestitureScopeRevenue = [decimal]::Round($estimatedPspScopeVolume * $estimatedPspScopeYield, 0)
$startingShare = 100 * $merchantVolume / ($commerce2026 * 1000)
$probabilityTotal = Get-DecimalSum $scenarios.Probability
if ($probabilityTotal -ne 1) { throw 'Outcome probabilities must sum to 1.' }

[ordered]@{
    CurrentRevenue = $startingRevenue
    HistoricalCagr2019To2021 = Get-Cagr $annualRevenue.FY2021 $annualRevenue.FY2019 2
    HistoricalCagr2022To2025 = Get-Cagr $annualRevenue.FY2025 $annualRevenue.FY2022 3
    HistoricalCagr2023To2025 = Get-Cagr $annualRevenue.FY2025 $annualRevenue.FY2023 2
    Annual2025Growth = Get-Cagr $annualRevenue.FY2025 $annualRevenue.FY2024 1
    NineMonth2026Growth = Get-Cagr $annualRevenue.NineMonths2026 $annualRevenue.NineMonths2025 1
    CommerceMarket2025 = $commerce2025
    CommerceMarket2026 = $commerce2026
    CommerceMarket2030 = $commerce2030
    CommerceMarket2036 = $commerce2036
    P2PVolumeLtm = $p2pVolume
    NonP2PVolumeLtm = $merchantVolume
    NonP2PCurrentSharePct = $startingShare
    CurrentRevenueOverNonP2PVolumePct = 100 * $startingRevenue / $merchantVolume
    CurrentProxyShareForRetainedD = 100 * ($merchantVolume - $estimatedPspScopeVolume) / ($commerce2026 * 1000)
    EstimatedRevenueSoldInD = $divestitureScopeRevenue
    Episode2009IndustryChange = Get-Cagr $gfcIndustryRevenue[1] $gfcIndustryRevenue[0] 1
    Episode2020IndustryChange = $covidIndustryPct
    GfcDirectContribMargins = @(for ($i = 0; $i -lt $gfcPaypalRevenue.Length; $i++) { 100 * $gfcPaypalContribution[$i] / $gfcPaypalRevenue[$i] })
    GfcAverage2008To2011 = (Get-DecimalSum @(for ($i = 0; $i -lt $gfcPaypalRevenue.Length; $i++) { 100 * $gfcPaypalContribution[$i] / $gfcPaypalRevenue[$i] })) / $gfcPaypalRevenue.Length
    CovidOperatingMargins = @(for ($i = 0; $i -lt $covidPaypalRevenue.Length; $i++) { 100 * $covidPaypalOperatingIncome[$i] / $covidPaypalRevenue[$i] })
    CovidAverage2019To2021 = (Get-DecimalSum @(for ($i = 0; $i -lt $covidPaypalRevenue.Length; $i++) { 100 * $covidPaypalOperatingIncome[$i] / $covidPaypalRevenue[$i] })) / $covidPaypalRevenue.Length
    ScenarioProbabilities = $probabilityTotal
} | ConvertTo-Json

foreach ($scenario in $scenarios) {
    if (-not $scenario.ContainsKey('Period5')) { continue }
    $initial = $startingRevenue
    if ($scenario.Id -eq 'D') { $initial -= $divestitureScopeRevenue }
    $volume10 = $scenario.Period10 / $scenario.RevenuePerNonP2PDollar
    [pscustomobject]@{
        Id = $scenario.Id
        ComparableStartingRevenue = $initial
        Period5Revenue = $scenario.Period5
        Period10Revenue = $scenario.Period10
        CagrTo5 = Get-Cagr $scenario.Period5 $initial 5
        CagrTo10 = Get-Cagr $scenario.Period10 $initial 10
        Cagr5To10 = Get-Cagr $scenario.Period10 $scenario.Period5 5
        CagrTo5FromConsolidated = Get-Cagr $scenario.Period5 $startingRevenue 5
        CagrTo10FromConsolidated = Get-Cagr $scenario.Period10 $startingRevenue 10
        Period10VolumeProxy = $volume10
        Period10SharePct = 100 * $volume10 / ($commerce2036 * 1000)
    } | ConvertTo-Json -Compress
}
