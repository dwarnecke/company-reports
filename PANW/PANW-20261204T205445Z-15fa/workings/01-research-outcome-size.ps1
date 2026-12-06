$ErrorActionPreference = 'Stop'

# USD billions. Gartner July 2025 Figure 1 forecast for calendar 2026.
# Network security plus security software, with a judgmental ten-year growth rate.
$networkSecurity2026 = [decimal]25.825
$securitySoftware2026 = [decimal]121.154
$annualMarketGrowth = [decimal]0.07
$marketYears = 10
$networkSecurity2030 = [decimal]41
$networkPost2030Years = 6
$reportedTrailingRevenue = [decimal]12.451
$scenarios = @(
    [pscustomobject]@{ ID = 'A'; Probability = [decimal]0.45; P5 = [decimal]26; P10 = [decimal]45; SecurityRevenueP10 = [decimal]42; NetworkRevenueP10 = [decimal]20 }
    [pscustomobject]@{ ID = 'B'; Probability = [decimal]0.25; P5 = [decimal]21; P10 = [decimal]32; SecurityRevenueP10 = [decimal]30; NetworkRevenueP10 = [decimal]16 }
    [pscustomobject]@{ ID = 'C'; Probability = [decimal]0.20; P5 = [decimal]17; P10 = [decimal]21; SecurityRevenueP10 = [decimal]20; NetworkRevenueP10 = [decimal]11 }
    [pscustomobject]@{ ID = 'D'; Probability = [decimal]0.04; P5 = [decimal]12; P10 = [decimal]16; SecurityRevenueP10 = [decimal]15; NetworkRevenueP10 = [decimal]8 }
    [pscustomobject]@{ ID = 'E'; Probability = [decimal]0.05; P5 = [decimal]31; P10 = [decimal]56; SecurityRevenueP10 = [decimal]45; NetworkRevenueP10 = [decimal]21 }
    [pscustomobject]@{ ID = 'F'; Probability = [decimal]0.01; P5 = $null; P10 = $null; SecurityRevenueP10 = $null; NetworkRevenueP10 = $null }
)

function Get-CompoundedValue([decimal]$StartingValue, [decimal]$AnnualGrowth, [int]$Years) {
    $endingValue = $StartingValue
    for ($year = 0; $year -lt $Years; $year++) {
        $endingValue *= [decimal]1 + $AnnualGrowth
    }
    $endingValue
}

if ((Get-CompoundedValue 100 0.10 2) -ne [decimal]121) {
    throw 'Known compounding calculation failed.'
}
Write-Output 'Known compounding calculation passed.'
$securityMarket = Get-CompoundedValue ($networkSecurity2026 + $securitySoftware2026) $annualMarketGrowth $marketYears
$networkMarket = Get-CompoundedValue $networkSecurity2030 $annualMarketGrowth $networkPost2030Years
$probabilityTotal = [decimal]0
Write-Host "Period-10 security products market in billions: $securityMarket"
Write-Host "Period-10 network security cross-check in billions: $networkMarket"
foreach ($scenario in $scenarios) {
    $probabilityTotal += $scenario.Probability
    if ($null -eq $scenario.P10) {
        continue
    }
    [pscustomobject]@{
        ID = $scenario.ID
        Probability = $scenario.Probability
        P5Revenue = $scenario.P5
        P10Revenue = $scenario.P10
        SecurityMarketSharePct = [decimal]::Round(100 * $scenario.SecurityRevenueP10 / $securityMarket, 1)
        NetworkMarketSharePct = [decimal]::Round(100 * $scenario.NetworkRevenueP10 / $networkMarket, 1)
        P10OverReportedTTM = [decimal]::Round($scenario.P10 / $reportedTrailingRevenue, 2)
    }
}
if ($probabilityTotal -ne [decimal]1) {
    throw "Scenario probabilities sum to $probabilityTotal."
}
Write-Host "Probability total: $probabilityTotal"
