$ErrorActionPreference = 'Stop'
$shares = [decimal]3.1798225035
$weights = [ordered]@{A=[decimal]0.25;B=[decimal]0.45;C=[decimal]0.20;D=[decimal]0.07}
$outsideEquity = [decimal]708.470
$outsideBasicShares = [decimal]3.1099
$netDebtReported = [decimal]125.337 - [decimal]37.077
$adobeOperatingIncome = [decimal]8.706
$adobeCapital = ([decimal]6.210+[decimal]11.623+[decimal]5.628+[decimal]14.105)/2
# MarketScreener: Projected Income Statement - Quarterly and Annual; USD B.
# Columns: revenue, common earnings and interest expense.
$quarter = @{
    'FY27Q3'=[decimal[]](23.367,5.064,1.565)
    'FY27Q4'=[decimal[]](26.427,6.001,1.671)
    'FY28Q1'=[decimal[]](27.584,6.131,1.751)
    'FY28Q2'=[decimal[]](30.984,6.666,1.793)
    'FY28Q3'=[decimal[]](34.660,7.560,1.813)
    'FY28Q4'=[decimal[]](39.429,8.660,1.905)
    'FY29Q1'=[decimal[]](41.131,10.229,1.950)
    'FY29'=[decimal[]](183.985,44.720,7.805)
}
$before = [decimal[]](190.77,89.87,5.02,24.13,0)
$printedWeights = [decimal[]](0.25,0.45,0.20,0.07,0.03)
if ([decimal]3*[decimal]1.1*[decimal]1.1 -ne [decimal]3.63) { throw 'Decimal arithmetic check failed' }
foreach ($id in $weights.Keys) {
    $q = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
    if ($q.Count -ne 10) { throw "Missing periods for $id" }
    Set-Variable -Name "rows$id" -Value $q
}
$afterJson = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') | ConvertFrom-Json
$probs = [decimal]0
$oldSum = [decimal]0
$newSum = [decimal]0
for ($i=0; $i -lt $afterJson.Count; $i++) {
    $p = [decimal]$afterJson[$i].probability
    $v = [decimal]$afterJson[$i].fair_value
    if ($p -ne $printedWeights[$i]) { throw 'Probability differs from table' }
    if ($p -ge [decimal]0.10 -and ($p % [decimal]0.05) -ne 0) { throw 'Probability increment is invalid' }
    if (($p % [decimal]0.01) -ne 0) { throw 'Probability increment is invalid' }
    $probs += $p
    $oldSum += $p * $before[$i]
    $newSum += $p * $v
}
if ([math]::Abs($probs-1) -gt [decimal]0.000000001 -or $afterJson.Count -ne 5) { throw 'Invalid outcome table' }
'Printed weighted dollars before {0:N4}, after {1:N4}, effect {2:N4}; probability {3:F12}' -f $oldSum,$newSum,($newSum-$oldSum),$probs
'VertexUno share-count-only diagnostic {0:N2}; filing net notes and borrowings {1:N3}; Adobe benchmark {2:P2}' -f ($outsideEquity/$shares),$netDebtReported,($adobeOperatingIncome*[decimal]0.79/$adobeCapital)
'| Period | Series | Revenue | Net income | EPS |'
'|---|---|---:|---:|---:|'
$gapRows = [System.Collections.Generic.List[object]]::new()
for ($p=1; $p -le 2; $p++) {
    $vals = [decimal[]](0,0,0)
    for ($k=0; $k -lt 3; $k++) {
        if ($p -eq 1) {
            $vals[$k]=$quarter.FY27Q3[$k]*86/90+$quarter.FY27Q4[$k]+$quarter.FY28Q1[$k]+$quarter.FY28Q2[$k]+$quarter.FY28Q3[$k]*4/91
        } else {
            $vals[$k]=$quarter.FY28Q3[$k]*87/91+$quarter.FY28Q4[$k]+$quarter.FY29Q1[$k]+
                ($quarter.FY29[$k]-$quarter.FY29Q1[$k])*95/273
        }
    }
    $calcRevenue = [decimal]0
    $calcProfit = [decimal]0
    foreach ($id in $weights.Keys) {
        $data = Get-Variable -Name "rows$id" -ValueOnly
        $obs = $data[$p-1]
        $calcRevenue += [decimal]$obs.Sales*$weights[$id]
        $calcProfit += [decimal]$obs.Net*$weights[$id]
    }
    $ref = $rowsB[$p-1]
    '| {0} | Consensus, rebased | {1:N3} | {2:N3} | {3:N3} |' -f $p,$vals[0],$vals[1],($vals[1]/$shares)
    '| {0} | Probability-weighted model | {1:N3} | {2:N3} | {3:N3} |' -f $p,$calcRevenue,$calcProfit,($calcProfit/$shares)
    '| {0} | B, most likely | {1:N3} | {2:N3} | {3:N3} |' -f $p,([decimal]$ref.Sales),([decimal]$ref.Net),([decimal]$ref.Net/$shares)
    $gap = $vals[1]-[decimal]$ref.Net
    $scale = ($vals[0]-[decimal]$ref.Sales)*[decimal]$ref.Net/[decimal]$ref.Sales
    $gapRows.Add([pscustomobject]@{Period=$p; Gap=$gap; Scale=$scale; Residual=$gap-$scale; ConsInterest=$vals[2]; BInterest=[decimal]$ref.Interest})
}
'| Period | Net income gap | Scale | Unallocated basis and margin | Consensus interest proxy | Modeled B interest expense |'
'|---|---:|---:|---:|---:|---:|'
foreach ($gap in $gapRows) {
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} |' -f $gap.Period,$gap.Gap,$gap.Scale,$gap.Residual,$gap.ConsInterest,$gap.BInterest
}
