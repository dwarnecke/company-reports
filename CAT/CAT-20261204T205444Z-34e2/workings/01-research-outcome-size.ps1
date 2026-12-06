# USD billions. Revenue is external, with rail in Resource and financial products net of internal revenue.
# Ordering: construction, resource including rail, power generation, other P&E, finance and other.
$scenarios = @(
    @{ Id = 'A'; Probability = [decimal]0.40; P5 = @(34, 16, 22, 23, 6); P10 = @(42, 20, 25, 25, 7); ConstructionEquipmentFraction = [decimal]0.65; ConstructionUnitPrice = [decimal]0.20; CatRebuildsThousands = 14; PowerHardwareFraction = [decimal]0.60; PowerPriceMillionsPerMW = [decimal]0.85; MarketGW = 350 },
    @{ Id = 'B'; Probability = [decimal]0.25; P5 = @(34, 17, 32, 24, 6); P10 = @(43, 21, 47, 26, 8); ConstructionEquipmentFraction = [decimal]0.65; ConstructionUnitPrice = [decimal]0.20; CatRebuildsThousands = 14; PowerHardwareFraction = [decimal]0.65; PowerPriceMillionsPerMW = [decimal]0.90; MarketGW = 420 },
    @{ Id = 'C'; Probability = [decimal]0.15; P5 = @(32, 15, 15, 21, 5); P10 = @(38, 18, 16, 23, 6); ConstructionEquipmentFraction = [decimal]0.65; ConstructionUnitPrice = [decimal]0.20; CatRebuildsThousands = 14; PowerHardwareFraction = [decimal]0.55; PowerPriceMillionsPerMW = [decimal]0.90; MarketGW = 330 },
    @{ Id = 'E'; Probability = [decimal]0.10; P5 = @(31, 16, 12, 21, 5); P10 = @(38, 19, 13, 22, 6); ConstructionEquipmentFraction = [decimal]0.65; ConstructionUnitPrice = [decimal]0.20; CatRebuildsThousands = 14; PowerHardwareFraction = [decimal]0.55; PowerPriceMillionsPerMW = [decimal]0.90; MarketGW = 300 },
    @{ Id = 'D'; Probability = [decimal]0.09; P5 = @(27, 14, 18, 20, 5); P10 = @(24, 12, 19, 21, 5); ConstructionEquipmentFraction = [decimal]0.75; ConstructionUnitPrice = [decimal]0.18; CatRebuildsThousands = 5; PowerHardwareFraction = [decimal]0.60; PowerPriceMillionsPerMW = [decimal]0.90; MarketGW = 350 }
)
[decimal]$restructuringProbability = 0.01
[decimal]$cycleDecline = 0.24
[decimal]$newConstructionUnitsThousands = 1350
[decimal]$lifeExtensionUnitsThousands = 250
[decimal]$probabilityTotal = $restructuringProbability
foreach ($scenario in $scenarios) {
    $probabilityTotal += $scenario.Probability
    [decimal]$period5 = 0
    [decimal]$period10 = 0
    foreach ($value in $scenario.P5) { $period5 += [decimal]$value }
    foreach ($value in $scenario.P10) { $period10 += [decimal]$value }
    [decimal]$peak = $period5 + ($period10 - $period5) / 5
    [decimal]$trough = $peak * (1 - $cycleDecline)
    [decimal]$catMachineEquivalents = [decimal]$scenario.P10[0] * $scenario.ConstructionEquipmentFraction / $scenario.ConstructionUnitPrice + [decimal]$scenario.CatRebuildsThousands
    [decimal]$catPowerGW = [decimal]$scenario.P10[2] * $scenario.PowerHardwareFraction / $scenario.PowerPriceMillionsPerMW
    [pscustomobject]@{
        ID = $scenario.Id
        P5 = $period5
        P10 = $period10
        P6Peak = [decimal]::Round($peak, 1)
        P7Trough = [decimal]::Round($trough, 1)
        CatConstructionThousands = [decimal]::Round($catMachineEquivalents, 1)
        ConstructionSharePct = [decimal]::Round(100 * $catMachineEquivalents / ($newConstructionUnitsThousands + $lifeExtensionUnitsThousands), 1)
        CatPowerGW = [decimal]::Round($catPowerGW, 1)
        PowerSharePct = [decimal]::Round(100 * $catPowerGW / [decimal]$scenario.MarketGW, 1)
        TwoMarketRevenueSharePct = [decimal]::Round(100 * ([decimal]$scenario.P10[0] + [decimal]$scenario.P10[2]) / $period10, 1)
    }
}
if ($probabilityTotal -ne [decimal]1) { throw "Scenario probabilities total $probabilityTotal." }
"All probabilities sum to $probabilityTotal including restructuring."

