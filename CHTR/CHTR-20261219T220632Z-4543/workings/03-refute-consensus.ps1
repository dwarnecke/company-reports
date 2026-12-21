$ErrorActionPreference='Stop'
# Published MarketScreener income statement, in USD billions, FY/Q4 endpoints.
$annual=@(
    @{ Revenue=[decimal]64.550; Pretax=[decimal]9.265; ParentNI=[decimal]5.742 },
    @{ Revenue=[decimal]63.812; Pretax=[decimal]9.395; ParentNI=[decimal]6.279 }
)
$q426=@{ Revenue=[decimal]16.452; Pretax=[decimal]2.058; ParentNI=[decimal]1.291 }
$q427=@{ Revenue=[decimal]16.215; Pretax=[decimal]2.335; ParentNI=[decimal]1.534 }
$firstThree28=@{
    Revenue=[decimal]16.099+[decimal]16.069+[decimal]16.047
    Pretax=[decimal]2.059+[decimal]2.018+[decimal]1.897
    ParentNI=[decimal]1.743+[decimal]1.712+[decimal]1.622
}
$stub=[decimal]12/92
$shares=[decimal]164.814320
$bookTaxRate=[decimal]0.235
$coxPreferred=[decimal]0.4125
$libertyPreferred=[decimal]0.0126
$p=@{ A=[decimal]0.35; B=[decimal]0.45; C=[decimal]0.15; D=[decimal]0.05 }
$model=(& (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -PassData).Cases
$q428=@{}
foreach($key in $q427.Keys){$q428[$key]=$annual[1][$key]-$firstThree28[$key]}
$presentQ4=@($q426,$q427)
$laterQ4=@($q427,$q428)
foreach($i in 0..1){
    $cons=@{}
    foreach($key in $q427.Keys){$cons[$key]=$annual[$i][$key]+$stub*($presentQ4[$i][$key]-$laterQ4[$i][$key])}
    $consNI=$cons.Pretax-$bookTaxRate*($cons.Pretax+$libertyPreferred)-$coxPreferred
    $modelRevenue=[decimal]0
    $modelNI=[decimal]0
    foreach($id in @('A','B','C')){
        $modelRevenue+=$p[$id]*$model[$id].Schedule[$i].Revenue
        $modelNI+=$p[$id]*$model[$id].Schedule[$i].NI
    }
    $b=$model.B.Schedule[$i]
    $scale=($cons.Revenue-$b.Revenue)*$b.NI/$b.Revenue
    $provisionalBasis=$cons.ParentNI-$consNI
    $comparableGap=$consNI-$b.NI
    $residual=$comparableGap-$scale
    $publishedGap=$cons.ParentNI-$b.NI
    if([math]::Abs($publishedGap-($provisionalBasis+$scale+$residual)) -gt [decimal]0.000000001){throw 'Gap does not reconcile'}
    'P{0} Pretax {1:F4}, time-rebased reported parent NI {2:F4}' -f ($i+1),$cons.Pretax,$cons.ParentNI
    'P{0} consensus economic proxy: revenue {1:F4}, NI {2:F4}, EPS {3:F4}' -f ($i+1),$cons.Revenue,$consNI,($consNI*1000/$shares)
    'P{0} weighted conditional: revenue {1:F4}, NI {2:F4}, EPS {3:F4}' -f ($i+1),($modelRevenue/(1-$p.D)),($modelNI/(1-$p.D)),($modelNI*1000/(1-$p.D)/$shares)
    'P{0} unconditional known contribution: revenue {1:F4}, NI {2:F4}, EPS {3:F4}' -f ($i+1),$modelRevenue,$modelNI,($modelNI*1000/$shares)
    'P{0} largest case B: revenue {1:F4}, NI {2:F4}, EPS {3:F4}' -f ($i+1),$b.Revenue,$b.NI,($b.NI*1000/$shares)
    'P{0} raw gap {1:F4} = provisional basis {2:F4} + scale {3:F4} + residual {4:F4} | proxy gap {5:F4}' -f ($i+1),$publishedGap,$provisionalBasis,$scale,$residual,$comparableGap
}
