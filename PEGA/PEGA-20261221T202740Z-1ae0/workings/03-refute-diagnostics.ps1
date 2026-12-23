. "$PSScriptRoot/03-refute-rebuild.ps1" | Out-Null

# MarketScreener projected income statement and financial ratios, retrieved 2026-12-21.
# USD millions. Forecast ratios list a different EPS sample. Use reported net
# income estimates and the run's fixed diluted count to recompute comparable EPS.
$streetAnnualRevenue = @(1784.0,1898.0,2032.0)
$streetAnnualIncome = @(181.6,254.7,298.2)
$streetPublisherEps = @(.9947,1.589,1.819)
$streetFirstThree2028Revenue = @(482.1,476.1,463.9)
$streetFirstThree2028Income = @(68.88,54.04,52.32)
$streetFourthQuarterRevenue = @(540.5,554.4,($streetAnnualRevenue[2]-(Total $streetFirstThree2028Revenue)))
$streetFourthQuarterIncome = @(110.8,116.6,($streetAnnualIncome[2]-(Total $streetFirstThree2028Income)))
$stubFraction = 10.0/92
$activeWeight = Total ($config.Values | ForEach-Object { $_.Probability })

$diagnosticRows = @(for ($period=0; $period -lt 2; $period++) {
    $weightedRevenue = 0.0
    $weightedIncome = 0.0
    foreach ($id in $config.Keys) {
        $year = $review[$id].P.Annual[$period]
        $p = $review[$id].Probability / $activeWeight
        $weightedRevenue += $p*$year.Revenue
        $weightedIncome += $p*$year.NI
    }
    $marketSales = $streetAnnualRevenue[$period+1] + $stubFraction*($streetFourthQuarterRevenue[$period]-$streetFourthQuarterRevenue[$period+1])
    $marketIncome = $streetAnnualIncome[$period+1] + $stubFraction*($streetFourthQuarterIncome[$period]-$streetFourthQuarterIncome[$period+1])
    $likely = $review.C.P.Annual[$period]
    [pscustomobject]@{Period=$period+1; Series='MarketScreener consensus, re-based'; Revenue=$marketSales; NetIncome=$marketIncome; EPS=$marketIncome/$shares}
    [pscustomobject]@{Period=$period+1; Series="Weighted operating outcomes"; Revenue=$weightedRevenue; NetIncome=$weightedIncome; EPS=$weightedIncome/$shares}
    [pscustomobject]@{Period=$period+1; Series='C, Cloud Conversion'; Revenue=$likely.Revenue; NetIncome=$likely.NI; EPS=$likely.NI/$shares}
})

$diagnosticRows | Format-Table -AutoSize
$diagnosticTable = @('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
foreach ($row in $diagnosticRows) {
    $diagnosticTable += ('| P{0} | {1} | {2:N2} | {3:N2} | ${4:N2} |' -f $row.Period,$row.Series,$row.Revenue,$row.NetIncome,$row.EPS)
}
$diagnosticTable | Set-Content (Join-Path $PSScriptRoot '03-refute-consensus.md')

# Compute and validate the exact printed values without binary rounding noise.
$outcomeRows = @('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$sensitivityRows = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$workingsRows = @('| Outcome | Modeled value | Your recomputed value |','|---|---:|---:|')
$changes = @('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---:|---:|')
$jsonMembers = @()
$weightedCents = [decimal]0
$unroundedOld = [decimal]0
$unroundedNew = [decimal]0
$displayedProbability = [decimal]0
foreach ($id in $review.Keys) {
    $item = $review[$id]
    $p = [decimal]$item.Probability
    $px = [decimal][math]::Round($item.Rebuilt,2)
    $outcomeRows += ('| {0} | {1} | {2:F2} | ${3:F2} |' -f $id,$item.Name,$p,$px)
    $sensitivityRows += ('| {0} | ${1:F2} | ${2:F2} | ${3:F2} | ${4:F2} |' -f $id,$item.LowR,$item.HighR,$item.NoBorrow,$item.Peak)
    $workingsRows += ('| {0} | ${1:F5} | ${2:F5} |' -f $item.Name,$item.Legacy,$item.Rebuilt)
    if ($id -ne 'D') {
        $changes += ('| F1 | {0} | {1:F2} -> {1:F2} | ${2:F5} -> ${3:F5} |' -f $id,$p,$item.Legacy,$item.Rebuilt)
    }
    $nameJson = ConvertTo-Json -InputObject $item.Name -Compress
    $jsonMembers += ('  {' + ('"name": {0}, "probability": {1:F2}, "fair_value": {2:F2}' -f $nameJson,$p,$px) + '}')
    $weightedCents += $p*$px
    $unroundedOld += $p*[decimal]$item.Legacy
    $unroundedNew += $p*[decimal]$item.Rebuilt
    $displayedProbability += $p
}
$json = "[`n" + ($jsonMembers -join ",`n") + "`n]"
$readback = ConvertFrom-Json $json
if ($displayedProbability -ne 1 -or $readback.Count -ne $review.Count) { throw 'Probability or case count failed.' }
$fromJson = [decimal]0
foreach ($element in $readback) { $fromJson += ([decimal]$element.probability)*([decimal]$element.fair_value) }
if ($weightedCents -ne $fromJson -or [math]::Round($weightedCents,2) -ne [math]::Round($unroundedNew,2)) { throw 'Published cents do not reconcile.' }
$outcomeRows | Set-Content (Join-Path $PSScriptRoot '03-refute-outcome-table.md')
$sensitivityRows | Set-Content (Join-Path $PSScriptRoot '03-refute-sensitivities.md')
$workingsRows | Set-Content (Join-Path $PSScriptRoot '03-refute-workings.md')
$changes | Set-Content (Join-Path $PSScriptRoot '03-refute-change-log.md')
$json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json')
'Weighted before {0:F8}; after {1:F8}; effect {2:+0.00000;-0.00000}; using printed values {3:F4} -> {4:F2}.' -f $unroundedOld,$unroundedNew,($unroundedNew-$unroundedOld),$weightedCents,$weightedCents
foreach ($id in @('C','B')) {
    for ($idx=0; $idx -lt 2; $idx++) {
        $x = $review[$id]
        $sbc = $x.SalesCosts[$idx].SbcIncluded
        $companyStyle = $x.P.Annual[$idx].Owner + $sbc
        '{0} P{1} company-style FCF {2:N3}; before exceptional legal cash {3:N3}; embedded SBC {4:N3}' -f
            $id,($idx+1),$companyStyle,($companyStyle+$config[$id].Legal[$idx]),$sbc
    }
}
