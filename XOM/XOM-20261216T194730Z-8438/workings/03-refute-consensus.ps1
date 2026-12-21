$ErrorActionPreference = 'Stop'
# Simply Wall St, Future Growth, 15 Dec 2026 snapshot, USD billions except EPS.
$fiscal = @(
    [pscustomobject]@{Year=2026; Days=365; Sales=[decimal]435.9; NI=[decimal]52.7; PublishedEPS=[decimal]12.65},
    [pscustomobject]@{Year=2027; Days=365; Sales=[decimal]432.9; NI=[decimal]52.0; PublishedEPS=[decimal]12.93},
    [pscustomobject]@{Year=2028; Days=366; Sales=[decimal]405.1; NI=[decimal]44.6; PublishedEPS=[decimal]11.22}
)
$yearSlices = @(@(15,350),@(15,351))
$model = @(& "$PSScriptRoot/03-refute-independent.ps1" -Through 3 -Mode SummaryObjects)
$base = $model | Where-Object {$_.ID -eq 'A' -and $_.PSObject.Properties['Value']}
$all = $model[-1]
$shares = $all.Shares
if(([decimal]15/365+[decimal]350/365) -ne 1){throw 'Day-weight check'}
$lines = @('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
$bridges = @('| Period | Net income gap | Basis | Scale | Margin |','|---|---:|---|---:|---|')
for ($i=0; $i -lt 2; $i++){
    $partA=([decimal]$yearSlices[$i][0])/$fiscal[$i].Days
    $partB=([decimal]$yearSlices[$i][1])/$fiscal[$i+1].Days
    $sales=$fiscal[$i].Sales*$partA+$fiscal[$i+1].Sales*$partB
    $ni=$fiscal[$i].NI*$partA+$fiscal[$i+1].NI*$partB
    $rawEPS=$fiscal[$i].PublishedEPS*$partA+$fiscal[$i+1].PublishedEPS*$partB
    $p=$i+1
    $baseSales=$base."P${p}Sales"; $baseNI=$base."P${p}NI"
    $weightedSales=$all."WeightedP${p}Sales"; $weightedNI=$all."WeightedP${p}NI"
    $gap=$ni-$baseNI
    $scale=($sales-$baseSales)*$baseNI/$baseSales
    $residual=[decimal]::Round($gap,2)-[decimal]::Round($scale,2) # Assign display rounding to the combined residual.
    $lines+=('| {0} | Consensus, rebased | {1:F2} | {2:F2} | {3:F2} |' -f $p,$sales,$ni,($ni/$shares))
    $lines+=('| {0} | Probability-weighted model | {1:F2} | {2:F2} | {3:F2} |' -f $p,$weightedSales,$weightedNI,($weightedNI/$shares))
    $lines+=('| {0} | A, Replacement Supply | {1:F2} | {2:F2} | {3:F2} |' -f $p,$baseSales,$baseNI,($baseNI/$shares))
    $bridges+=('| {0} | {1:+0.00;-0.00;0.00} | Not computable | {2:+0.00;-0.00;0.00} | Not computable separately. Combined basis and margin {3:+0.00;-0.00;0.00} |' -f $p,$gap,$scale,$residual)
    'P{0} reported-EPS day-weights {1:F4}; rebased EPS {2:F4}; ex-distress probability-conditional Sales {3:F2} and NI {4:F2}' -f $p,$rawEPS,($ni/$shares),($weightedSales/[decimal]0.99),($weightedNI/[decimal]0.99)
}
$markdown=$lines+''+$bridges
$markdown | Set-Content -LiteralPath "$PSScriptRoot/03-refute-consensus.md" -Encoding utf8
$markdown
