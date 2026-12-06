$ErrorActionPreference = 'Stop'

# National combination-truck miles include human and autonomous operations.
# FHWA Highway Statistics 2024 VM-1 and Spring 2025 baseline forecast, Table 3.
$milesInBaseYearBillions = [decimal]192.520
$baseYear = 2024
$period10Year = 2036
$annualMarketGrowth = [decimal]0.010

# Conditional sizing judgments. Miles in billions and fees in USD per serviced mile.
# Rates are effective across all serviced miles and reflect the revenue mix, including empty miles.
$outcomes = [ordered]@{
    A = @{ Probability=[decimal]0.20; Miles5=[decimal]2.5; Miles10=[decimal]8.0; Fee=[decimal]1.00 }
    B = @{ Probability=[decimal]0.35; Miles5=[decimal]1.5; Miles10=[decimal]4.0; Fee=[decimal]0.60 }
    C = @{ Probability=[decimal]0.20; Miles5=[decimal]0.125; Miles10=[decimal]0.250; Fee=[decimal]2.00 }
    D = @{ Probability=[decimal]0.25 }
}

# Embark November 2021 PIPE and August 2022 reverse split and August 2023 merger.
$embarkPipePrice = [decimal]10.00
$embarkOldSharesPerNew = [decimal]20
$embarkMergerPrice = [decimal]2.88

$testFactor = [decimal]1
for ($year = 1; $year -le 2; $year++) {
    $testFactor *= [decimal]1.10
}
if ([decimal]::Round([decimal]100 / $testFactor, 6) -ne [decimal]82.644628) {
    throw 'Known calculation failed. The present value of 100 at 10% for two years must round to 82.644628.'
}

$marketMiles = $milesInBaseYearBillions
for ($year = $baseYear + 1; $year -le $period10Year; $year++) {
    $marketMiles *= ([decimal]1 + $annualMarketGrowth)
}

$probabilityTotal = [decimal]0
foreach ($id in $outcomes.Keys) {
    $case = $outcomes[$id]
    $probabilityTotal += $case.Probability
    if ($case.ContainsKey('Miles10')) {
        [pscustomobject][ordered]@{
            Outcome = $id
            Probability = $case.Probability
            Period5RevenueUSDBillions = $case.Miles5 * $case.Fee
            Period10RevenueUSDBillions = $case.Miles10 * $case.Fee
            Period10ServicedMilesBillions = $case.Miles10
            Period10ShareOfUSCombinationTruckMilesPct = [decimal]100 * $case.Miles10 / $marketMiles
        } | Format-List
    } else {
        "Outcome $id probability: $($case.Probability)"
    }
}
if ($probabilityTotal -ne [decimal]1) {
    throw "Probabilities add to $probabilityTotal. Expected exactly 1."
}

$embarkOriginalShareMergerPrice = $embarkMergerPrice / $embarkOldSharesPerNew
[pscustomobject][ordered]@{
    Period10USCombinationTruckMilesBillions = $marketMiles
    ProbabilityTotal = $probabilityTotal
    EmbarkMergerPricePerOriginalShare = $embarkOriginalShareMergerPrice
    EmbarkDeclineFromPipePricePct = [decimal]100 * ([decimal]1 - $embarkOriginalShareMergerPrice / $embarkPipePrice)
} | Format-List
