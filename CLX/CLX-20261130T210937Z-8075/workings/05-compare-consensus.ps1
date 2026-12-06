$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement (quarterly and annual), retrieved 2026-11-30.
# Entries are USD millions. Quarters start at FY27 Q2 and end at FY29 Q1.
[decimal[]]$quarterSales = 1874,1885,1978,1934,1913,1925,2006,1965
[decimal[]]$quarterIncome = 114.7,187.2,201.4,184.8,169.5,201.1,231.4,166
[decimal[]]$fiscalSales = 7638,7808,8011
[decimal[]]$fiscalIncome = 679.3,762.2,802.2
[decimal[]]$fiscalEps = 5.55,6.248,6.563

# Prior-stage reconstruction supplies the operating schedules and probability weights.
$null = . (Join-Path $PSScriptRoot '04-refute-independent.ps1')

function Convert-QuarterSeries([decimal[]]$Quarter, [decimal[]]$Fiscal) {
    [decimal]$q2ShareOfRemaining = $Quarter[4] / ($Quarter[4]+$Quarter[5]+$Quarter[6])
    [decimal]$lastQ2 = ($Fiscal[2]-$Quarter[7]) * $q2ShareOfRemaining
    [pscustomobject]@{
        P1 = $Quarter[0]/3+$Quarter[1]+$Quarter[2]+$Quarter[3]+$Quarter[4]*2/3
        P2 = $Quarter[4]/3+$Quarter[5]+$Quarter[6]+$Quarter[7]+$lastQ2*2/3
        FY29Q2 = $lastQ2
        FY29Q2Weight = $q2ShareOfRemaining
        MonthlyP1 = ($Fiscal[0]*7+$Fiscal[1]*5)/12
        MonthlyP2 = ($Fiscal[1]*7+$Fiscal[2]*5)/12
    }
}

$test = Convert-QuarterSeries @(90,90,90,90,90,90,90,90) @(360,360,360)
Assert-Close ($test.P1-360) 'constant quarterly period 1 check'
Assert-Close ($test.P2-360) 'constant quarterly period 2 check'
Assert-Close ($test.FY29Q2-90) 'constant quarterly allocation check'

$outsideSales = Convert-QuarterSeries $quarterSales $fiscalSales
$outsideIncome = Convert-QuarterSeries $quarterIncome $fiscalIncome
$baseCases = @{}
foreach ($id in $inputs.Keys) { $baseCases[$id] = Audit-PresentValue $inputs[$id] $rate }
[decimal]$goingConcernProbability = 1-$weights[3]

'Filed fiscal share benchmark: audited constant diluted denominator (million) = {0:F6}' -f $shareCount
for ($i = 0; $i -lt $fiscalIncome.Count; $i++) {
    'FY{0}: vendor revenue {1:F2}, net income {2:F2}, EPS {3:F3}, net income divided by EPS (million) {4:F4}, EPS at audited shares {5:F4}' -f (27+$i),$fiscalSales[$i],$fiscalIncome[$i],$fiscalEps[$i],($fiscalIncome[$i]/$fiscalEps[$i]),($fiscalIncome[$i]/$shareCount)
}
'FY29 Q2 allocation: revenue {0:F4} ({1:P4} of remainder), net income {2:F4} ({3:P4} of remainder)' -f $outsideSales.FY29Q2,$outsideSales.FY29Q2Weight,$outsideIncome.FY29Q2,$outsideIncome.FY29Q2Weight

for ($i = 0; $i -lt 2; $i++) {
    $period = 'P{0}' -f ($i+1)
    $monthlyPeriod = 'Monthly{0}' -f $period
    [decimal]$vendorSales = $outsideSales.$period
    [decimal]$vendorIncome = $outsideIncome.$period
    [decimal]$weightedSales = 0
    [decimal]$weightedIncome = 0
    $j = 0
    foreach ($id in $inputs.Keys) {
        $row = $baseCases[$id].Schedule[$i]
        $weightedSales += $row.Sales*$weights[$j]
        $weightedIncome += $row.NI*$weights[$j]
        $j++
    }
    'Period | Series | Revenue | Net income | EPS'
    '{0} | Rebased consensus | {1:F4} | {2:F4} | {3:F4}' -f $period,$vendorSales,$vendorIncome,($vendorIncome/$shareCount)
    '{0} | Flat-month rebase diagnostic | {1:F4} | {2:F4} | {3:F4}' -f $period,$outsideSales.$monthlyPeriod,$outsideIncome.$monthlyPeriod,($outsideIncome.$monthlyPeriod/$shareCount)
    '{0} | Scenario-weighted contribution, A-C | {1:F4} | {2:F4} | {3:F4}' -f $period,$weightedSales,$weightedIncome,($weightedIncome/$shareCount)
    '{0} | Scenario-weighted conditional on A-C | {1:F4} | {2:F4} | {3:F4}' -f $period,($weightedSales/$goingConcernProbability),($weightedIncome/$goingConcernProbability),($weightedIncome/($goingConcernProbability*$shareCount))
    $b = $baseCases.B.Schedule[$i]
    '{0} | B Retail Recovery | {1:F4} | {2:F4} | {3:F4}' -f $period,$b.Sales,$b.NI,($b.NI/$shareCount)
    [decimal]$gap = $vendorIncome-$b.NI
    [decimal]$bookIncome = ($b.EBIT-$b.Interest)*(1-$tax)-$b.NCI
    [decimal]$knownBasis = $bookIncome-$b.NI
    [decimal]$scale = ($vendorSales-$b.Sales)*$b.NI/$b.Sales
    [decimal]$unallocated = $gap-$knownBasis-$scale
    Assert-Close ($gap-$knownBasis-$scale-$unallocated) "$period income gap"
    '{0} | gap {1:F4} | known tax basis {2:F4} | scale {3:F4} | residual including unknown basis {4:F4} | integration in separate cash line {5:F4} | B book income {6:F4}' -f $period,$gap,$knownBasis,$scale,$unallocated,$b.Other,$bookIncome
}
