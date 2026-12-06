$ErrorActionPreference = 'Stop'

# Outcome inputs are valuation judgments in nominal U.S. dollars. The 2030 energy
# anchor is from IEA, Key Questions on Energy and AI (2026), figure 1.5 and p. 26.
$valuationDate = [datetime]'2026-12-01'
$marketEnergy2030TWh = [decimal]465
$marketEnergyGrowthAfter2030 = [decimal]0.06
$marketAnchorYear = 2030
$loadFactor = [decimal]0.80
$hoursPerStandardYear = [decimal]8760

$outcomes = @(
    [pscustomobject]@{ Id='A'; Name='Workflow Franchise'; Probability=[decimal]0.20; SoldGW5=[decimal]3.25; USDmPerMW5=[decimal]20; SoldGW10=[decimal]6; USDmPerMW10=[decimal]17.5 }
    [pscustomobject]@{ Id='B'; Name='Independent Supplier'; Probability=[decimal]0.40; SoldGW5=[decimal]3; USDmPerMW5=[decimal]16; SoldGW10=[decimal]5; USDmPerMW10=[decimal]13 }
    [pscustomobject]@{ Id='C'; Name='Contract Runoff'; Probability=[decimal]0.20; SoldGW5=[decimal]2.5; USDmPerMW5=[decimal]12; SoldGW10=[decimal]2.5; USDmPerMW10=[decimal]10 }
    [pscustomobject]@{ Id='D'; Name='Creditor Restructuring'; Probability=[decimal]0.20; SoldGW5=$null; USDmPerMW5=$null; SoldGW10=$null; USDmPerMW10=$null }
)

# IREN November 2025 Form 8-K Exhibit 99.1. This is a contract comparison on an
# IT-load denominator rather than a like-for-like CoreWeave revenue estimate.
$irenContractUSDbn = [decimal]9.7
$irenContractYears = [decimal]5
$irenCriticalITMW = [decimal]200

function Get-CompoundFactor([decimal]$Rate, [int]$Periods) {
    $factor = [decimal]1
    for ($period = 0; $period -lt $Periods; $period++) {
        $factor *= 1 + $Rate
    }
    return $factor
}

if ([decimal]121 / (Get-CompoundFactor -Rate 0.10 -Periods 2) -ne [decimal]100) {
    throw 'Discount factor check failed.'
}
Write-Output 'Known calculation passed: 121 discounted two years at 10% = 100.'

$period5 = $valuationDate.AddYears(5)
$period10 = $valuationDate.AddYears(10)
$marketTWh = $marketEnergy2030TWh * (Get-CompoundFactor -Rate $marketEnergyGrowthAfter2030 -Periods ($period10.Year - $marketAnchorYear))
$marketTWh = [decimal]::Round($marketTWh / 10, 0) * 10
$twhPerFullLoadGWYear = $hoursPerStandardYear / 1000
$marketFullLoadEquivalentGW = $marketTWh / $twhPerFullLoadGWYear
$marketRatedEquivalentGW = $marketFullLoadEquivalentGW / $loadFactor

$probabilityTotal = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilityTotal += $outcome.Probability
}
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities do not sum to one.' }

[pscustomobject][ordered]@{
    Period5End = $period5.ToString('yyyy-MM-dd')
    Period10End = $period10.ToString('yyyy-MM-dd')
    Period10MarketTWh = $marketTWh
    Period10MarketFullLoadEquivalentGW = [decimal]::Round($marketFullLoadEquivalentGW, 2)
    Period10MarketRatedEquivalentGW = [decimal]::Round($marketRatedEquivalentGW, 2)
    IRENContractUSDmPerCriticalMWYear = 1000 * $irenContractUSDbn / $irenContractYears / $irenCriticalITMW
    ProbabilityTotal = $probabilityTotal
} | Format-List

$results = foreach ($outcome in $outcomes) {
    $revenue5 = $null
    $revenue10 = $null
    $energy10 = $null
    $share10 = $null
    if ($null -ne $outcome.SoldGW10) {
        # A GW contains 1,000 MW and a billion dollars contains 1,000 million.
        $revenue5 = $outcome.SoldGW5 * $outcome.USDmPerMW5
        $revenue10 = $outcome.SoldGW10 * $outcome.USDmPerMW10
        $energy10 = $outcome.SoldGW10 * $loadFactor * $twhPerFullLoadGWYear
        $share10 = [decimal]::Round(100 * $energy10 / $marketTWh, 2)
    }
    [pscustomobject][ordered]@{
        ID = $outcome.Id
        Name = $outcome.Name
        Probability = $outcome.Probability
        Revenue5USDbn = $revenue5
        Revenue10USDbn = $revenue10
        Year10TWhEquivalent = $energy10
        Year10SharePct = $share10
    }
}
$results | Format-Table -AutoSize
