param([switch]$WriteTable)
$ErrorActionPreference='Stop'

# USD billions. MarketScreener projected income statement, retrieved December 20, 2026.
$shares=7.446194552d
$elapsed=80d/92d
$inputs=[ordered]@{
    Revenue=@{ FY28=478.369d; FY29=587.898d; FY27Q2=96.665d; FY27Q3=99.298d; FY27Q4=107.542d; FY28Q1=110.990d; FY28Q2=116.393d; FY28Q3=119.309d; FY28Q4=128.926d; FY29Q1=135.391d }
    NetIncome=@{ FY28=179.878d; FY29=221.031d; FY27Q2=36.322d; FY27Q3=36.946d; FY27Q4=38.962d; FY28Q1=42.602d; FY28Q2=44.290d; FY28Q3=45.078d; FY28Q4=48.247d; FY29Q1=53.133d }
}
$values=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$consensus=@{}
foreach($metric in $inputs.Keys){
    $v=$inputs[$metric]
    $nextDec=($v.FY29-$v.FY29Q1)*$v.FY28Q2/($v.FY28-$v.FY28Q1)
    $p1=(1-$elapsed)*$v.FY27Q2+$v.FY27Q3+$v.FY27Q4+$v.FY28Q1+$elapsed*$v.FY28Q2
    $p2=(1-$elapsed)*$v.FY28Q2+$v.FY28Q3+$v.FY28Q4+$v.FY29Q1+$elapsed*$nextDec
    $consensus[$metric]=@($p1,$p2)
    '{0} implied December 2028 quarter: {1:F4}' -f $metric,$nextDec
}
$middle=$values | Sort-Object {[decimal]$_.Weight} -Descending | Select-Object -First 1
$lines=@('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
for($period=1;$period -le 2;$period++){
    $revenueColumn="P$period"
    $niColumn="P${period}NI"
    $weightedRevenue=0d; $weightedNI=0d
    foreach($value in $values){
        if(!$value.$revenueColumn){continue}
        $weightedRevenue+=[decimal]$value.Weight*[decimal]$value.$revenueColumn
        $weightedNI+=[decimal]$value.Weight*[decimal]$value.$niColumn
    }
    foreach($series in @(
        @{Name='Re-based consensus'; Revenue=$consensus.Revenue[$period-1]; NI=$consensus.NetIncome[$period-1]},
        @{Name='Probability-weighted model'; Revenue=$weightedRevenue; NI=$weightedNI},
        @{Name="Most likely, $($middle.ID)"; Revenue=[decimal]$middle.$revenueColumn; NI=[decimal]$middle.$niColumn}
    )){
        $lines+=('| {0} | {1} | {2:F2} | {3:F2} | {4:F2} |' -f $period,$series.Name,$series.Revenue,$series.NI,($series.NI/$shares))
    }
}
$lines
if($WriteTable){$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8}
