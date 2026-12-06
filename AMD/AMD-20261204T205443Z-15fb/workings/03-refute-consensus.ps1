$ErrorActionPreference = 'Stop'
# MarketScreener AMD financial forecasts retrieved 2026-12-04.
# Annual projected income statement (net sales, net income), quarterly lines, and forecast financial ratios.
$fy = @{
    2026=[decimal[]]('52.234','10.119')
    2027=[decimal[]]('95.767','25.544')
    2028=[decimal[]]('133.744','38.811')
}
$q4 = @{
    2026=[decimal[]]('17.057','4.135')
    2027=[decimal[]]('29.160','8.524')
}
$fy28FirstThree = @(
    ,([decimal[]]('28.793','8.736'))
    ,([decimal[]]('30.744','9.352'))
    ,([decimal[]]('33.807','10.616'))
)
$shares = [decimal]'1.681783776'
$fiscalEnds = @{2026=[datetime]'2026-12-26';2027=[datetime]'2027-12-25';2028=[datetime]'2028-12-30'}
$quarterLengths = @{2026=[decimal]91;2027=[decimal]91;2028=[decimal]98}
$date = [datetime]'2026-12-04'
$finalCases = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$finalSchedules = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-changed-schedules.csv')
$check = [decimal]121
1..2 | ForEach-Object { $check /= [decimal]'1.10' }
if ($check -ne [decimal]100) { throw 'Decimal calculation failed.' }

$q4[2028] = [decimal[]]$fy[2028].Clone()
foreach ($pair in $fy28FirstThree) {
    for ($i=0; $i -lt 2; $i++) { $q4[2028][$i]-=$pair[$i] }
}
$gaps = [Collections.Generic.List[object]]::new()
$series = foreach ($period in 1,2) {
    $prior=2025+$period
    $next=$prior+1
    [decimal]$oldPortion = ($fiscalEnds[$prior]-$date.AddYears($period-1)).Days/$quarterLengths[$prior]
    [decimal]$newPortion = ($fiscalEnds[$next]-$date.AddYears($period)).Days/$quarterLengths[$next]
    $rebased = @(
        for ($i=0; $i -lt 2; $i++) {
            $fy[$next][$i] + $oldPortion*$q4[$prior][$i] - $newPortion*$q4[$next][$i]
        }
    )
    $row = $finalSchedules | Where-Object { $_.Period -eq $period -and $_.ID -eq 'B' }
    [decimal]$netMargin = [decimal]$row.NI/[decimal]$row.Revenue
    [decimal]$gap = $rebased[1]-[decimal]$row.NI
    [decimal]$scale = ($rebased[0]-[decimal]$row.Revenue)*$netMargin
    $gaps.Add([pscustomobject]@{Period=$period;Gap=$gap;Basis='Not computable';Scale=$scale;Margin='Not computable';BasisAndMargin=$gap-$scale})
    [pscustomobject]@{Period=$period;Series='MarketScreener rebased';Revenue=$rebased[0];NI=$rebased[1];EPS=$rebased[1]/$shares}
    [pscustomobject]@{Period=$period;Series='Most likely outcome B';Revenue=[decimal]$row.Revenue;NI=[decimal]$row.NI;EPS=[decimal]$row.NI/$shares}
    [decimal]$revWeighted=0; [decimal]$niWeighted=0; [decimal]$coverage=0
    foreach ($scenario in ($finalSchedules | Where-Object Period -eq $period)) {
        [decimal]$weight=($finalCases | Where-Object ID -eq $scenario.ID).Prob
        $revWeighted += $weight*[decimal]$scenario.Revenue
        $niWeighted += $weight*[decimal]$scenario.NI
        $coverage += $weight
    }
    if ($coverage -ne [decimal]'.97') { throw 'Unexpected weight in continuing cases.' }
    [pscustomobject]@{Period=$period;Series='Weighted all seven';Revenue='Not computable';NI='Not computable';EPS='Not computable'}
    [pscustomobject]@{Period=$period;Series='Weighted conditional on continuing';Revenue=$revWeighted/$coverage;NI=$niWeighted/$coverage;EPS=$niWeighted/$coverage/$shares}
}
"FY2028 Q4 residual, USD billions, $($q4[2028] -join ', ')"
function Show($value) { if ($value -is [decimal]) { $value.ToString('0.00') } else { $value } }
$md = @('## Consensus','','| Period | Series | Revenue | Net income | EPS |','|---:|---|---:|---:|---:|') + @(
    foreach ($row in $series) { '| {0} | {1} | {2} | {3} | {4} |' -f $row.Period,$row.Series,(Show $row.Revenue),(Show $row.NI),(Show $row.EPS) }
) + @('','## Gaps','','| Period | Net income gap | Basis | Scale | Margin |','|---:|---:|---|---:|---|') + @(
    foreach ($row in $gaps) { '| {0} | {1} | {2} | {3} | {4} |' -f $row.Period,(Show $row.Gap),$row.Basis,(Show $row.Scale),$row.Margin }
)
$md | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8
$md
$gaps | Select-Object Period,BasisAndMargin | Format-Table -AutoSize

