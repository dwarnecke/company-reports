$ErrorActionPreference='Stop'
# MarketScreener projected annual statements, cross-checked for sales and earnings
# against the December 3 Simply Wall St S&P Global snapshot. USD millions.
$annual = @{
    2026=@{ Sales=36.77d; NI=-435.4d; EBIT=-507.7d; EBT=-434.1d }
    2027=@{ Sales=134.1d; NI=-354.5d; EBIT=-417.8d; EBT=-381.8d }
    2028=@{ Sales=605d; NI=-148.8d; EBIT=-243.8d; EBT=-95.74d }
}
$firstNine=@{Sales=24.308d; NI=-325.522d; EBIT=-377.562d; EBT=-323.649d}
$quarters2027=11.45d+12.11d+13.57d+16.53d
$shares=98.982191d
if ((200d-120d)*.5d+80d*.75d -ne 100d) { throw 'Day blend unit check failed.' }
$case=Import-Csv -LiteralPath './03-refute-4-schedules.csv'
$values=Import-Csv -LiteralPath './03-refute-values.csv'
$weights=@{}
foreach ($outcome in $values | Where-Object {$_.ID -ne 'Weighted' -and $_.Stage -eq '4'}) {
    $weights[$outcome.ID]=[decimal]$outcome.P
}
$calendar=@{}
foreach ($metric in $firstNine.Keys) {
    $q4=($annual[2026][$metric]-$firstNine[$metric])
    $calendar["1$metric"]=$q4*27d/92d+$annual[2027][$metric]*338d/365d
    $calendar["2$metric"]=$annual[2027][$metric]*27d/365d+$annual[2028][$metric]*339d/366d
}
'FY27 annual consensus revenue {0:F2} versus summed quarterly estimates {1:F2}' -f $annual[2027].Sales,$quarters2027
'| Period | Consensus sales | NI | EPS | Gap over D NI | Other income difference | Net tax line difference | Visible presentation basis | Operating gap remainder |'
foreach ($p in 1,2) {
    $d=$case | Where-Object {$_.ID -eq 'D' -and $_.Period -eq [string]$p}
    $sales=$calendar["${p}Sales"]
    $ni=$calendar["${p}NI"]
    $ebit=$calendar["${p}EBIT"]
    $ebt=$calendar["${p}EBT"]
    $netDifference=$ni-[decimal]$d.AllNI
    # Use accounting line differences holding the printed tax line until its own bridge step.
    $outsideNonOp=$ebt-$ebit
    $modelNonOp=-[decimal]$d.Interest
    $outsideTaxEffect=$ni-$ebt
    $modelTaxEffect=-[decimal]$d.Tax
    $nonOpDifference=$outsideNonOp-$modelNonOp
    $taxLineDifference=$outsideTaxEffect-$modelTaxEffect
    $basis=$nonOpDifference+$taxLineDifference
    $residual=$netDifference-$basis
    if ([math]::Abs($residual-($ebit-[decimal]$d.EBIT)) -gt .00000001d) { throw 'Gap does not reconcile.' }
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} |' -f $p,$sales,$ni,($ni/$shares),$netDifference,$nonOpDifference,$taxLineDifference,$basis,$residual
    'P{0} consensus EBIT {1:F4} and EBT {2:F4}; other net {3:F4}; tax effect {4:F4}' -f $p,$ebit,$ebt,$outsideNonOp,$outsideTaxEffect
}
'External DCF implied common shares (millions): {0:F2}; terminal share of published PV: {1:P1}' -f (16900d/174.41d),(14600d/16900d)
