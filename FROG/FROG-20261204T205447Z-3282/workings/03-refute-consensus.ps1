$ErrorActionPreference='Stop'
# MarketScreener, Forecast Income Statement annual and quarterly, retrieved 2026-12-04.
# Fiscal totals are retained. FY28 Q4 is the annual forecast less Q1–Q3.
$fy27=@{Revenue=[decimal]819.2;NI=[decimal](-12.51);AdjustedEBIT=[decimal]176.4;EBT=[decimal]4.193}
$fy28=@{Revenue=[decimal]973.1;NI=[decimal]21.87;AdjustedEBIT=[decimal]220.7}
$q426=@{Revenue=[decimal]184.6;NI=[decimal](-7.191);AdjustedEBIT=[decimal]37.58;EBT=[decimal](-1.4)}
$q427=@{Revenue=[decimal]218.6;NI=[decimal](-6.036);AdjustedEBIT=[decimal]47.09;EBT=[decimal](-0.8)}
$q428=@{Revenue=$fy28.Revenue-([decimal]224.8+234.8+247.2);NI=$fy28.NI-([decimal]4.9+4.5+5.9)}
[decimal]$fraction=[decimal]27/92
[decimal]$shares=133.685092
$w=@{A=[decimal]0.25; B=[decimal]0.55; C=[decimal]0.15}
$going=@{}
foreach($id in 'A','B','C'){$going[$id]=Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv")}
$rows= @(
    @{ Revenue=$fy27.Revenue+$fraction*($q426.Revenue-$q427.Revenue); NI=$fy27.NI+$fraction*($q426.NI-$q427.NI)},
    @{ Revenue=$fy28.Revenue+$fraction*($q427.Revenue-$q428.Revenue); NI=$fy28.NI+$fraction*($q427.NI-$q428.NI)}
)
if(([decimal]0.1+[decimal]0.2)*10 -ne 3){throw 'Decimal check failed'}
'Period | Series | Revenue | NI | EPS'
for($i=0;$i -lt 2;$i++){
    $c=$rows[$i]
    $b=$going.B[$i]
    [decimal]$bRev=$b.Revenue
    [decimal]$bNI=$b.NI
    [decimal]$weightedRevenue=0
    [decimal]$weightedNI=0
    foreach($id in 'A','B','C'){
        $weightedRevenue+=$w[$id]*[decimal]$going[$id][$i].Revenue
        $weightedNI+=$w[$id]*[decimal]$going[$id][$i].NI
    }
    '{0} | Consensus | {1:F4} | {2:F4} | {3:F4}' -f ($i+1),$c.Revenue,$c.NI,($c.NI/$shares)
    '{0} | 95% contribution | {1:F4} | {2:F4} | {3:F4}' -f ($i+1),$weightedRevenue,$weightedNI,($weightedNI/$shares)
    '{0} | Conditional weighted | {1:F4} | {2:F4} | {3:F4}' -f ($i+1),($weightedRevenue/[decimal]0.95),($weightedNI/[decimal]0.95),($weightedNI/[decimal]0.95/$shares)
    '{0} | Case B | {1:F4} | {2:F4} | {3:F4}' -f ($i+1),$bRev,$bNI,($bNI/$shares)
    [decimal]$gap=$c.NI-$bNI
    [decimal]$scale=($c.Revenue-$bRev)*$bNI/$bRev
    '{0} | Gap {1:F6} | Scale {2:F6} | Basis plus margin {3:F6}' -f ($i+1),$gap,$scale,($gap-$scale)
}
[decimal]$consP1adjustedEBIT=$fy27.AdjustedEBIT+$fraction*($q426.AdjustedEBIT-$q427.AdjustedEBIT)
'{0:F4} P1 consensus adjusted EBIT {1:P3} margin' -f $consP1adjustedEBIT,($consP1adjustedEBIT/$rows[0].Revenue)
[decimal]$finalAdj=[decimal]$going.B[0].EBIT+[decimal]$going.B[0].SBC+[decimal]$going.B[0].LegacyDA
'{0:F4} P1 refute adjusted EBIT {1:P3} margin' -f $finalAdj,($finalAdj/[decimal]$going.B[0].Revenue)
$q428 | ConvertTo-Json -Compress
