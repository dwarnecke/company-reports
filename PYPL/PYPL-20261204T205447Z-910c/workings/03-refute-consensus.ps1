$ErrorActionPreference='Stop'
# MarketScreener Projected Income Statement annual and quarterly, December 4
# 2026 snapshot. Values in USD billion. Reconstruct missing Q4 2028 as residual.
$fyRevenue=34.531d,35.920d,37.549d
$fyNI=4.441d,4.613d,4.624d
$q4Revenue=8.912d,9.329d,($fyRevenue[2]-9.053d-9.471d-9.429d)
$q4NI=1.143d,1.132d,($fyNI[2]-1.139d-1.134d-1.152d)
$shares=0.839658298d
$stub=28d/92d
$publishedCashModel=87.18d
$publishedDiluted=0.858d
if (121d/(1.10d*1.10d) -ne 100d) { throw 'Known calculation failed' }
$headers=@(
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
)
$comparison=[System.Collections.Generic.List[string]]::new()
foreach ($headline in $headers) { $comparison.Add($headline) }
$gaps=[System.Collections.Generic.List[string]]::new()
$gaps.Add('| Period | Net income gap | Basis | Scale | Margin |')
$gaps.Add('|---|---:|---|---:|---|')
$a=Import-Csv (Join-Path $PSScriptRoot '03-refute-A-schedule.csv')
$weights=0.50d,0.20d,0.25d,0.04d
$scenarios=foreach ($id in 'A','B','C','D') { ,@(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv")) }

foreach ($i in 0,1) {
    $period=$i+1
    $consRevenue=$fyRevenue[$period]+$stub*($q4Revenue[$i]-$q4Revenue[$period])
    $consNI=$fyNI[$period]+$stub*($q4NI[$i]-$q4NI[$period])
    $aRevenue=[decimal]$a[$i].Sales
    $aNI=[decimal]$a[$i].NI
    $weightedRevenue=0d
    $weightedNI=0d
    for ($j=0;$j -lt $weights.Count;$j++) {
        $weightedRevenue+=$weights[$j]*[decimal]$scenarios[$j][$i].Sales
        $weightedNI+=$weights[$j]*[decimal]$scenarios[$j][$i].NI
    }
    $comparison.Add(('| P{0} | Consensus, re-dated | {1:F3} | {2:F3} | {3:F2} |' -f $period,$consRevenue,$consNI,($consNI/$shares)))
    $comparison.Add(('| P{0} | Weighted model | {1:F3} | {2:F3} | {3:F2} |' -f $period,$weightedRevenue,$weightedNI,($weightedNI/$shares)))
    $comparison.Add(('| P{0} | A, Durable coexistence | {1:F3} | {2:F3} | {3:F2} |' -f $period,$aRevenue,$aNI,($aNI/$shares)))
    $gap=$consNI-$aNI
    $scale=($consRevenue-$aRevenue)*$aNI/$aRevenue
    $unallocated=$gap-$scale
    $gaps.Add(('| P{0} | {1:F3} | Not computable | {2:F3} | Not computable separately ({3:F3} jointly with basis) |' -f $period,$gap,$scale,$unallocated))
}
$comparison.ToArray()+@('')+$gaps.ToArray() | Set-Content (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8
$comparison
$gaps
'Residual Q4 2028 revenue {0:F3}; NI {1:F3}' -f $q4Revenue[2],$q4NI[2]
'Outside October 27 value on run share denominator {0:F4}' -f ($publishedCashModel*$publishedDiluted/$shares)
$capital24=20.417d+11.070d-13.947d-1.559d+4.5d
$capital25=20.256d+11.583d-12.848d-1.904d+4.5d
$capital26=19.483d+13.483d-13.337d-1.728d+4.5d
'Historical ROIC FY25 {0:P3}; TTM {1:P3}' -f (6.065d*0.795d/(($capital24+$capital25)/2d)),(5.828d*0.795d/(($capital25+$capital26)/2d))

