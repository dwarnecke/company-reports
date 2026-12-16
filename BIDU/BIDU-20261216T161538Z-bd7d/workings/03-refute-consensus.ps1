$ErrorActionPreference = 'Stop'
$valuation = [datetime]'2026-12-16'
$fx = [decimal]6.7061
$shares = [decimal]0.3421449725
$r = [decimal]0.0946
# MarketScreener, BIDU Projected Income Statement, December 16, 2026.
# All reported forecast inputs are CNY millions. Revenue and net income are distinct consensus series.
$priorQ4Revenue = @(32329,35380)
$priorQ4Income = @(1148,2204)
$followingRevenue = @(133919,147911)
$followingIncome = @(10818,12750)
$followingEBIT = @(8847,10484)
$followingEBT = @(13378,15854)
$followingInterestPaid = @(4422,4867)
$estimatedShares = [decimal]330.166
$originalEPS = @([decimal]33.4,[decimal]39.83)
# SPDB International November 17, income statement, CNY millions.
$spdb = @(
    @{Year=2027; Revenue=134060; ParentNI=11313; AdjustedNI=14501; InterestIncome=3999; EBT=13308; Tax=2395; Capex=40000}
    @{Year=2028; Revenue=145611; ParentNI=14048; AdjustedNI=17436; InterestIncome=3599; EBT=16644; Tax=2996; Capex=45000}
)
$modelRows = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$weights = @{}
foreach ($item in (Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))) { $weights[$item.ID] = [decimal]$item.Probability }

foreach ($period in 1..2) {
    $startFY = [datetime]::new((2025 + $period),12,31)
    $yearEnd = [datetime]::new((2026 + $period),12,31)
    $endWindow = $valuation.AddYears($period)
    $fraction = [decimal]($endWindow - $startFY).Days / ($yearEnd - $startFY).Days
    $sub = $period - 1
    $consSales = ([decimal]$priorQ4Revenue[$sub] * 15 / 92 + [decimal]$followingRevenue[$sub] * $fraction) / $fx / 1000
    $consNI = ([decimal]$priorQ4Income[$sub] * 15 / 92 + [decimal]$followingIncome[$sub] * $fraction) / $fx / 1000
    $weightedSales = [decimal]0
    $weightedNI = [decimal]0
    $popular = $null
    foreach ($line in ($modelRows | Where-Object { [int]$_.Year -eq $period })) {
        $weightedSales += $weights[$line.ID] * [decimal]$line.Revenue
        $weightedNI += $weights[$line.ID] * [decimal]$line.NI
        if ($line.ID -eq 'C') { $popular = $line }
    }
    $popularNI = [decimal]$popular.NI
    $popularRevenue = [decimal]$popular.Revenue
    'P{0} {1:yyyy-MM-dd} using 15/92 and {2}' -f $period,$endWindow,$fraction
    '  Consensus   Revenue {0:F6}  NI {1:F6}  EPS {2:F6}' -f $consSales,$consNI,($consNI / $shares)
    '  Weighted    Revenue {0:F6}  NI {1:F6}  EPS {2:F6}' -f $weightedSales,$weightedNI,($weightedNI / $shares)
    '  Outcome C   Revenue {0:F6}  NI {1:F6}  EPS {2:F6}' -f $popularRevenue,$popularNI,($popularNI / $shares)
    $scale = ($consSales - $popularRevenue) * ($popularNI / $popularRevenue)
    '  Gap {0:F6}  scale {1:F6}  combined basis and margin {2:F6}' -f ($consNI - $popularNI),$scale,($consNI - $popularNI - $scale)
    '  MarketScreener annual source EPS {0:F4}, NI-implied EPS on its stated shares {1:F4}, and annual net non-interest EBT residual {2:F4}' -f ($originalEPS[$sub]/$fx),([decimal]$followingIncome[$sub]/$fx/$estimatedShares),(([decimal]$followingEBT[$sub]-$followingEBIT[$sub]+$followingInterestPaid[$sub])/$fx/1000)
    $d = $spdb[$sub]
    '  SPDB FY{0}: sales {1:F4}, GAAP NI {2:F4}, adjusted NI {3:F4}, shown interest income after analyst tax {4:F4}, capex {5:F4}' -f $d.Year,($d.Revenue/$fx/1000),($d.ParentNI/$fx/1000),($d.AdjustedNI/$fx/1000),($d.InterestIncome*(1-[decimal]$d.Tax/$d.EBT)/$fx/1000),($d.Capex/$fx/1000)
}

$d14 = [decimal]1
foreach ($year in 1..14) { $d14 *= 1 + $r }
$d15 = $d14 * (1 + $r)
$lines = @($modelRows | Where-Object { $_.ID -eq 'E' -and [int]$_.Year -in @(14,15) } | Sort-Object { [int]$_.Year })
$taxEffect = -([decimal]$lines[0].Tax/$d14 + [decimal]$lines[1].Tax/$d15) / $shares
'Tax effect per E ADS {0:F8}, weighted {1:F8}' -f $taxEffect,($taxEffect*$weights['E'])
