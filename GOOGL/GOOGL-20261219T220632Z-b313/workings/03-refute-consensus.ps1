$ErrorActionPreference = 'Stop'

# MarketScreener December 18 data in USD billions. Quarterly rows are used only for boundary stubs.
$annual = @{
    Revenue=@(499.617d,638.171d,785.756d)
    NI=@(240.615d,186.431d,228.221d)
    EBIT=@(168.132d,218.827d,272.878d)
    Pretax=@(296.131d,227.351d,276.420d)
}
$q4Published = @{
    Revenue=@(142.268d,179.540d); NI=@(39.185d,51.522d)
    EBIT=@(46.493d,61.412d); Pretax=@(47.340d,63.080d)
}
$nineMonths2028 = @{
    Revenue=172.711d+186.758d+197.622d; NI=54.289d+57.840d+60.558d
    EBIT=63.441d+67.184d+70.990d; Pretax=64.780d+69.065d+72.405d
}
$fraction=12d/92d
$shares=12.455d
$probability=@(0.30d,0.20d,0.10d,0.15d,0.10d,0.10d,0.04d)
$ids=@('A','B','C','D','E','F','G')

# Use the completed and independently checked forecast schedules for the comparison, without feeding back estimates.
$a=Import-Csv 02-model-schedule-A.csv
$forecasts=@{}
foreach($id in $ids) {
    $modelFile=if($id -in 'D','F'){"03-refute-schedule-$id.csv"}else{"02-model-schedule-$id.csv"}
    $forecasts[$id]=Import-Csv $modelFile
}
$cover=0d
foreach($p in $probability){$cover+=$p}
$consensus=@{}
foreach($field in $annual.Keys){
    $q42028=$annual[$field][2]-$nineMonths2028[$field]
    $q4=$q4Published[$field]+$q42028
    $consensus[$field]=@($annual[$field][1]+$fraction*($q4[0]-$q4[1]); $annual[$field][2]+$fraction*($q4[1]-$q4[2]))
    '{0} annual {1} q4 {2}' -f $field,($annual[$field] -join '/'),($q4 -join '/')
}

'| Period | Series | Revenue | Net income | EPS |'
'|---|---|---:|---:|---:|'
for($t=0;$t -lt 2;$t++) {
    $sumSales=0d; $sumNi=0d
    for($i=0;$i -lt $ids.Count;$i++) {
        $year=$forecasts[$ids[$i]][$t]
        $sumSales+=[decimal]$year.Revenue*$probability[$i]
        $sumNi+=[decimal]$year.NI*$probability[$i]
    }
    $aRevenue=[decimal]$a[$t].Revenue; $aIncome=[decimal]$a[$t].NI
    $aMargin=$aIncome/$aRevenue
    $gap=$consensus.NI[$t]-$aIncome
    $scale=($consensus.Revenue[$t]-$aRevenue)*$aMargin
    $pretaxVariance=$consensus.Pretax[$t]-$consensus.EBIT[$t]+[decimal]$a[$t].Interest
    $consensusMargin=$consensus.EBIT[$t]/$consensus.Revenue[$t]
    '| P{0} | December 18 consensus rebased | {1:N2} | {2:N2} | {3:N2} |' -f ($t+1),$consensus.Revenue[$t],$consensus.NI[$t],($consensus.NI[$t]/$shares)
    '| P{0} | Probability-weighted model, conditional on going concern | {1:N2} | {2:N2} | {3:N2} |' -f ($t+1),($sumSales/$cover),($sumNi/$cover),($sumNi/$cover/$shares)
    '| P{0} | A Search Adapts | {1:N2} | {2:N2} | {3:N2} |' -f ($t+1),$aRevenue,$aIncome,($aIncome/$shares)
    ('DIAG P{0}: unconditional going-concern contribution sales {1:N5}, NI {2:N5}, EPS {3:N5}; NI gap {4:N5}; scale {5:N5}; basis and margin jointly {6:N5}; consensus EBIT {7:N5}, EBIT margin {8:P4}, A EBIT {9:N5}, EBIT margin {10:P4}; pretax non-operating difference {11:N5}' -f ($t+1),$sumSales,$sumNi,($sumNi/$shares),$gap,$scale,($gap-$scale),$consensus.EBIT[$t],$consensusMargin,([decimal]$a[$t].EBIT),([decimal]$a[$t].Margin),$pretaxVariance)
}

# Share-only diagnostics on individual outside research. Fiscal/discounting differences remain.
'CMBI share basis: implied shares {0:N5} billion, same equity at run count {1:N2}' -f (5159.024d/421d),(5159.024d/$shares)
'MCH same equity at run count {0:N2}; VertexUno {1:N2}' -f (218.73d*12.368d/$shares),(337.63d*12.426d/$shares)
'Report carry checks: FY2026 Q4 model revenue {0:N3}, Q3 sales annualized {1:N3}, FY2027 budget premium {2:P2}, net capex variance vs FY27 consensus {3:N3}' -f (69d+13d+7.70d+8.95d+4.35d+2.50d+13.5d+16.1d+5.9d+4d+0.33d+0.20d),(4d*127.577d),(260d/200d-1d),(321.747d-260d)
