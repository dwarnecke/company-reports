$ErrorActionPreference = 'Stop'

# USD billions, except workforce, wage and proportions. Public source anchors and scenario judgments.
[decimal]$salesFY26 = '74.183445'
[decimal]$salesFY25 = '69.672977'
[decimal]$salesFY24 = '64.896464'
[decimal]$salesFY21 = '50.533389'
[decimal]$salesFY16Net = '32.882723'
[decimal]$salesFY16Gross = '34.797661'
[decimal]$cognizant2015Sales = '12.416'
[decimal]$cognizant2025Sales = '21.108'
[decimal]$deloitte2021Sales = '50.2'
[decimal]$deloitte2026Sales = '74.5'
[decimal]$publishedExternal = 1557
[decimal]$usComputerMathEmployment = 5260110
[decimal]$usMeanWage = 120080
[decimal]$selectedInternalShare = '0.30'
[decimal]$globalAndBurdenMultiplier = '2.60'
$outcomes = @(
    @{ ID = 'A'; Probability = [decimal]'0.55'; Consulting5 = 43; Managed5 = 48; Consulting10 = 54; Managed10 = 64; Market10 = 3300 },
    @{ ID = 'B'; Probability = [decimal]'0.20'; Consulting5 = 54; Managed5 = 56; Consulting10 = 74; Managed10 = 89; Market10 = 3550 },
    @{ ID = 'C'; Probability = [decimal]'0.20'; Consulting5 = 32; Managed5 = 36; Consulting10 = 36; Managed10 = 42; Market10 = 2850 },
    @{ ID = 'E'; Probability = [decimal]'0.04'; Consulting5 = 36; Managed5 = 41; Consulting10 = 46; Managed10 = 51; Market10 = 3300 },
    @{ ID = 'D'; Probability = [decimal]'0.01' }
)

function Get-CompoundGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    [decimal]$target = $End / $Start
    [decimal]$low = 0
    [decimal]$high = 2
    for ($iteration = 0; $iteration -lt 48; $iteration++) {
        [decimal]$candidate = ($low + $high) / 2
        [decimal]$factor = 1
        for ($period = 1; $period -le $Years; $period++) { $factor *= $candidate }
        if ($factor -lt $target) { $low = $candidate } else { $high = $candidate }
    }
    [math]::Round(((($low + $high) / 2 - 1) * 100), 2)
}

if ((Get-CompoundGrowth 100 121 2) -ne [decimal]10) { throw 'Known compound growth check failed.' }
[decimal]$probabilityTotal = 0
foreach ($outcome in $outcomes) { $probabilityTotal += $outcome.Probability }
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }

[decimal]$internalProxy = $usComputerMathEmployment * $usMeanWage * $selectedInternalShare * $globalAndBurdenMultiplier / 1000000000
[decimal]$marketToday = $publishedExternal + $internalProxy
[pscustomobject]@{
    ProbabilityTotal = $probabilityTotal
    InternalMarketProxy = [math]::Round($internalProxy, 2)
    TotalMarketProxy = [math]::Round($marketToday, 2)
    CurrentRevenueSharePct = [math]::Round(($salesFY26 / $marketToday * 100), 2)
    CurrentRevenueToExternalServicesPct = [math]::Round(($salesFY26 / $publishedExternal * 100), 2)
    FY26RevenueGrowth = Get-CompoundGrowth $salesFY25 $salesFY26 1
    FY24ToFY26CAGR = Get-CompoundGrowth $salesFY24 $salesFY26 2
    FY21ToFY26CAGR = Get-CompoundGrowth $salesFY21 $salesFY26 5
    FY16NetToFY26CAGR = Get-CompoundGrowth $salesFY16Net $salesFY26 10
    FY16GrossToFY26CAGR = Get-CompoundGrowth $salesFY16Gross $salesFY26 10
    Cognizant2015To2025CAGR = Get-CompoundGrowth $cognizant2015Sales $cognizant2025Sales 10
    Deloitte2021To2026CAGR = Get-CompoundGrowth $deloitte2021Sales $deloitte2026Sales 5
} | Format-List

foreach ($outcome in $outcomes) {
    if ($outcome.ID -eq 'D') { continue }
    [decimal]$sales5 = [decimal]$outcome.Consulting5 + $outcome.Managed5
    [decimal]$sales10 = [decimal]$outcome.Consulting10 + $outcome.Managed10
    [pscustomobject]@{
        ID = $outcome.ID
        Sales5 = $sales5
        Sales10 = $sales10
        CAGR5 = Get-CompoundGrowth $salesFY26 $sales5 5
        CAGR10 = Get-CompoundGrowth $salesFY26 $sales10 10
        CAGR5To10 = Get-CompoundGrowth $sales5 $sales10 5
        Market10 = $outcome.Market10
        MarketCAGR10 = Get-CompoundGrowth $marketToday $outcome.Market10 10
        Share10Pct = [math]::Round(($sales10 / $outcome.Market10 * 100), 2)
    } | Format-List
}
