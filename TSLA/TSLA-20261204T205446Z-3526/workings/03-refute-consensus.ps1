param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'

# MarketScreener annual projected income statement, retrieved 2026-12-04, USD bn.
$fiscal2027 = @{ Revenue=122.306d; NetIncome=5.062d }
$fiscal2028 = @{ Revenue=145.064d; NetIncome=7.672d }
# MarketScreener quarterly projected income statement, same retrieval.
$fourthQuarter2026 = @{ Revenue=29.097d; NetIncome=0.9849d }
$shares = 3.543514042d
$firstStub = 27d / 92d
$firstNextYear = 338d / 365d
$secondStub = 27d / 365d
$secondNextYear = 339d / 366d
$combinedClaim = 0.50d

if (0.10d + 0.20d -ne 0.30d) { throw 'Decimal test failed.' }
if (([datetime]'2028-12-04' - [datetime]'2027-12-04').Days -ne 366) {
    throw 'Period 2 timing must include leap day.'
}

$paths = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$outcomes = Import-Csv (Join-Path $PSScriptRoot '03-refute-outcomes.csv')
$probability = @{}
foreach ($outcome in $outcomes) { $probability[$outcome.ID] = [decimal]$outcome.Prob }

function New-Comparison($period, $series, [decimal]$revenue, [decimal]$netIncome) {
    [pscustomobject]@{Period=$period; Series=$series; Revenue=$revenue;
        NetIncome=$netIncome; EPS=$netIncome/$shares}
}

$comparison = @()
$gaps = @()
foreach ($period in 1, 2) {
    $earlier, $later = $fourthQuarter2026, $fiscal2027
    $earlierWeight, $laterWeight = $firstStub, $firstNextYear
    if ($period -eq 2) {
        $earlier, $later = $fiscal2027, $fiscal2028
        $earlierWeight, $laterWeight = $secondStub, $secondNextYear
    }
    $sales = $earlierWeight * $earlier.Revenue + $laterWeight * $later.Revenue
    $income = $earlierWeight * $earlier.NetIncome + $laterWeight * $later.NetIncome
    $comparison += New-Comparison $period 'Rebased consensus' $sales $income

    $caseA = $paths | Where-Object { $_.ID -eq 'A' -and [int]$_.P -eq $period }
    $aSales = [decimal]$caseA.Revenue
    $aIncome = [decimal]$caseA.Common
    $comparison += New-Comparison $period 'Industrial Franchise' $aSales $aIncome
    $weightedSales = 0d
    $weightedIncome = 0d
    foreach ($path in $paths | Where-Object { [int]$_.P -eq $period }) {
        $claim = 1d
        if ($period -gt 1 -and $path.ID -in @('F','H')) { $claim = $combinedClaim }
        $weightedSales += $probability[$path.ID] * [decimal]$path.Revenue
        $weightedIncome += $probability[$path.ID] * [decimal]$path.Common * $claim
    }
    $comparison += New-Comparison $period 'Probability-weighted model' $weightedSales $weightedIncome
    $gap = $income - $aIncome
    $scale = ($sales - $aSales) * ($aIncome / $aSales)
    $gaps += [pscustomobject]@{Period=$period; Gap=$gap; Scale=$scale;
        Basis='Not computable'; Margin='Not computable'; Unallocated=$gap-$scale}
}

if ($WriteFiles) {
    $comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
}
$comparison | Format-Table Period,Series,@{l='Revenue';e={'{0:F4}' -f $_.Revenue}},
    @{l='NetIncome';e={'{0:F4}' -f $_.NetIncome}},@{l='EPS';e={'{0:F4}' -f $_.EPS}}
$gaps | Format-Table Period,@{l='Gap';e={'{0:F4}' -f $_.Gap}},
    @{l='Scale';e={'{0:F4}' -f $_.Scale}},Basis,Margin,
    @{l='Unallocated';e={'{0:F4}' -f $_.Unallocated}}
