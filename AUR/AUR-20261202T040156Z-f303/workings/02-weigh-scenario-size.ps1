$ErrorActionPreference = 'Stop'

# FHWA Highway Statistics 2024, VM-1, and 2026 VMT Forecast, Table 3.
$nationalCombinationMiles2024 = [decimal]192520000000
$annualCombinationGrowth = [decimal]'0.013'
$yearsFromMarketBase = 12

# FHWA VM-2 interstate VMT (millions) and VM-4 combination-truck share as a fraction.
# Rural and urban interstate columns are matched separately.
$regionalInterstateInputs = @(
    @{ State = 'Arizona';    RuralMiles = [decimal]8283;  RuralShare = [decimal]'0.2311'; UrbanMiles = [decimal]8692;  UrbanShare = [decimal]'0.0834' }
    @{ State = 'New Mexico'; RuralMiles = [decimal]5388;  RuralShare = [decimal]'0.2039'; UrbanMiles = [decimal]2740;  UrbanShare = [decimal]'0.0440' }
    @{ State = 'Texas';      RuralMiles = [decimal]20267; RuralShare = [decimal]'0.3032'; UrbanMiles = [decimal]58820; UrbanShare = [decimal]'0.0826' }
)

# Conditional middle-case sizing judgments. Truck counts are annual averages in service.
$outcomes = @(
    @{ Id = 'A'; Probability = [decimal]'0.20'; Trucks5 = [decimal]24000; MilesPerTruck5 = [decimal]220000; Fee5 = [decimal]'0.85'; Trucks10 = [decimal]72000; MilesPerTruck10 = [decimal]235000; Fee10 = [decimal]'0.85'; Market = 'National' }
    @{ Id = 'B'; Probability = [decimal]'0.35'; Trucks5 = [decimal]8000;  MilesPerTruck5 = [decimal]185000; Fee5 = [decimal]'0.70'; Trucks10 = [decimal]30000; MilesPerTruck10 = [decimal]205000; Fee10 = [decimal]'0.65'; Market = 'National' }
    @{ Id = 'C'; Probability = [decimal]'0.20'; Trucks5 = [decimal]400;   MilesPerTruck5 = [decimal]175000; Fee5 = [decimal]'2.25'; Trucks10 = [decimal]500;   MilesPerTruck10 = [decimal]185000; Fee10 = [decimal]'2.50'; Market = 'Regional' }
)
$distressProbability = [decimal]'0.25'

# Historical transaction examples. Both Embark prices are quoted on the post-split basis.
$embarkJune2022Close = [decimal]'10.10'
$embarkMergerCash = [decimal]'2.88'
$mobileyeIpoPrice = [decimal]'25.00'
$mobileyeIntelCashOffer = [decimal]'63.54'

[decimal]$checkFactor = 1
for ($year = 0; $year -lt 2; $year++) {
    $checkFactor *= 1 + [decimal]'0.10'
}
if ([decimal]121 / $checkFactor -ne 100) {
    throw 'Decimal arithmetic check failed.'
}

[decimal]$growthFactor = 1
for ($year = 0; $year -lt $yearsFromMarketBase; $year++) {
    $growthFactor *= 1 + $annualCombinationGrowth
}

[decimal]$regionalCombinationMiles2024 = 0
foreach ($state in $regionalInterstateInputs) {
    $regionalCombinationMiles2024 += ($state.RuralMiles * $state.RuralShare + $state.UrbanMiles * $state.UrbanShare) * 1000000
}
$marketMiles = @{
    National = $nationalCombinationMiles2024 * $growthFactor
    Regional = $regionalCombinationMiles2024 * $growthFactor
}

'Regional 2024 combination-truck interstate miles (billions): {0:F3}' -f ($regionalCombinationMiles2024 / 1000000000)
'National period-10 market miles (billions): {0:F3}' -f ($marketMiles.National / 1000000000)
'Regional period-10 market miles (billions): {0:F3}' -f ($marketMiles.Regional / 1000000000)
'ID | Probability | P5 revenue (USDm) | P10 revenue (USDm) | P10 priced miles (billions) | P10 proxy share (%)'
$probabilityTotal = $distressProbability
foreach ($outcome in $outcomes) {
    $miles5 = $outcome.Trucks5 * $outcome.MilesPerTruck5
    $miles10 = $outcome.Trucks10 * $outcome.MilesPerTruck10
    $revenue5 = $miles5 * $outcome.Fee5
    $revenue10 = $miles10 * $outcome.Fee10
    $share10 = $miles10 / $marketMiles[$outcome.Market] * 100
    '{0} | {1:F2} | {2:F2} | {3:F2} | {4:F4} | {5:F3}' -f $outcome.Id, $outcome.Probability, ($revenue5 / 1000000), ($revenue10 / 1000000), ($miles10 / 1000000000), $share10
    $probabilityTotal += $outcome.Probability
}
'D | {0:F2} | N/A | N/A | N/A | N/A' -f $distressProbability
if ($probabilityTotal -ne 1) {
    throw "Probabilities sum to $probabilityTotal."
}
'Probability total: {0:F2}' -f $probabilityTotal
'Embark change from June 2022 quoted close to merger cash (%): {0:F1}' -f (($embarkMergerCash / $embarkJune2022Close - 1) * 100)
'Mobileye change from IPO price to Intel cash offer (%): {0:F1}' -f (($mobileyeIntelCashOffer / $mobileyeIpoPrice - 1) * 100)
