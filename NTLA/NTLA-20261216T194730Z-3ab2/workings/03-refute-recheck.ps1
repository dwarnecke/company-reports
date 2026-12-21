param()
$ErrorActionPreference='Stop'

# MarketScreener, Projected Income Statement and Items per share, retrieved 2026-12-16.
$street=@{
    Rev27=[decimal]87.21; Rev28=[decimal]218; RevQ426=[decimal]13.73; RevQ427=[decimal]33.23
    NI27=[decimal]-442.9; NI28=[decimal]-354.3; NIQ426=[decimal]-111.9; NIQ427=[decimal]-107.1
    EPS27=[decimal]-2.998; EPS28=[decimal]-2.254; Basic=[decimal]140.359
}
$qTail=[decimal]15/92
$y28Through16=[decimal]351/366
$revenue=@(($street.Rev27+$qTail*($street.RevQ426-$street.RevQ427)),($street.Rev28*$y28Through16+$qTail*$street.RevQ427))
$earnings=@(($street.NI27+$qTail*($street.NIQ426-$street.NIQ427)),($street.NI28*$y28Through16+$qTail*$street.NIQ427))

$rebuild=Join-Path $PSScriptRoot '03-refute-independent.ps1'
$original= & (Join-Path $PSScriptRoot '02-model-valuation.ps1') -Mode objects
$states=@(0..5 | ForEach-Object {& $rebuild -Stage $_ -Mode objects -SkipSensitivities:($_ -in 1,2,3,4)})
$final=$states[5]
$eps=[decimal]0.000000001
$probSum=[decimal]0
$printedSum=[decimal]0
$outcomes=[System.Collections.Generic.List[object]]::new()
$largestResidual=[decimal]0
'| Outcome | Original | Independent baseline | Corrected |'
'|---|---:|---:|---:|'
foreach($id in $final.Prob.Keys){
    $p=[decimal]$final.Prob[$id]
    if($p -lt 0 -or $p -gt 1 -or ($p -ge [decimal]0.10 -and $p%[decimal]0.05 -ne 0) -or $p%[decimal]0.01 -ne 0){throw "Invalid probability $id"}
    $probSum+=$p
    $baseline=$states[0].Cases[$id]
    if([math]::Abs($baseline.Gross-$original.Cases[$id].Gross) -gt $eps){throw "Baseline mismatch $id"}
    for($j=0;$j -lt 4;$j++){
        if([math]::Abs($states[0].Sens[$id][$j]-$original.Sensitivities[$id][$j]) -gt $eps){throw "Sensitivity mismatch $id $j"}
    }
    $case=$final.Cases[$id]
    if($id -eq 'G'){
        $factor=(1+$final.Rate)*(1+$final.Rate)
        $again=$case.Recovery/$factor/$final.Shares
    } else {
        $sum=[decimal]0
        $factor=[decimal]1
        foreach($row in $case.Rows){
            $factor*=1+$final.Rate
            $owner=$row.NI+$row.Da-$row.Capex-$row.WcSpend-$row.Other+$row.Borrow
            if([math]::Abs($owner-$row.Owner) -gt $eps -or [math]::Abs($row.PV-$owner/$factor) -gt $eps){throw "Cash flow mismatch $id period $($row.P)"}
            $sum+=$owner/$factor
            $res=[math]::Abs($row.Asset-$row.Liability-$row.Equity)
            $largestResidual=[math]::Max($largestResidual,$res)
            if($res -gt $eps){throw "Balance sheet mismatch $id period $($row.P)"}
        }
        $invest=[decimal]0.025/$final.Rate*$case.NOPAT
        if([math]::Abs($case.Investment-$invest) -gt $eps){throw "Reinvestment mismatch $id"}
        $terminal=($case.TerminalNI-$invest+$case.TerminalBorrow)/($final.Rate-[decimal]0.025)
        if([math]::Abs($case.Terminal-$terminal) -gt $eps){throw "Terminal mismatch $id"}
        $again=($sum+$terminal/$factor+$case.TaxPV+$final.Excess)/$final.Shares
    }
    if([math]::Abs($again-$case.Gross) -gt $eps){throw "Corrected valuation mismatch $id"}
    $cents=[math]::Round($case.Value,2)
    $printedSum+=$p*$cents
    $outcomes.Add([pscustomobject][ordered]@{name=$final.Names[$id];probability=$p;fair_value=$cents})
    '| {0} | {1:F6} | {2:F6} | {3:F6} |' -f $id,$original.Cases[$id].Price,$baseline.Value,$case.Value
}
if([math]::Abs($probSum-1) -gt $eps){throw 'Probabilities do not sum to 1'}
$json='['
for($i=0;$i -lt $outcomes.Count;$i++){
    $row=$outcomes[$i]
    if($i -gt 0){$json+=','}
    $invariant=[System.Globalization.CultureInfo]::InvariantCulture
    $json+="`n"+'  {"name":'+(ConvertTo-Json $row.name -Compress)+',"probability":'+$row.probability.ToString('F2',$invariant)+',"fair_value":'+$row.fair_value.ToString('F2',$invariant)+'}'
}
$json+="`n]"
$parsed=ConvertFrom-Json $json
if($parsed.Count -ne $outcomes.Count){throw 'JSON length mismatch'}
for($i=0;$i -lt $outcomes.Count;$i++){
    $a=$parsed[$i]; $b=$outcomes[$i]
    if(($a.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $a.name -cne $b.name -or [decimal]$a.probability -ne $b.probability -or [decimal]$a.fair_value -ne $b.fair_value){throw "JSON mismatch $i"}
}
''
'| Finding | ID | Probability before → after | Value before → after |'
'|---|---|---:|---:|'
for($i=1;$i -le 5;$i++){
    foreach($id in $final.Prob.Keys){
        $a=$states[$i-1].Cases[$id].Value; $b=$states[$i].Cases[$id].Value
        if([math]::Abs($a-$b) -le $eps){continue}
        '| F{0} | {1} | {2:F2} → {2:F2} | {3:F2} → {4:F2} |' -f $i,$id,$final.Prob[$id],$a,$b
    }
}
''
for($i=1;$i -le 5;$i++){'Finding F{0} unrounded weighted effect {1:+0.000000;-0.000000;0.000000}' -f $i,($states[$i].Weighted-$states[$i-1].Weighted)}
''
'| Period | Series | Sales | Net income | EPS |'
'|---|---|---:|---:|---:|'
$gapTable=[System.Collections.Generic.List[string]]::new()
for($i=0;$i -lt 2;$i++){
    $weightedSales=[decimal]0
    $weightedNI=[decimal]0
    foreach($id in $final.Prob.Keys){
        if($id -eq 'G'){continue}
        $weightedSales+=$final.Prob[$id]*$final.Cases[$id].Rows[$i].Revenue
        $weightedNI+=$final.Prob[$id]*$final.Cases[$id].Rows[$i].NI
    }
    $most=$final.Cases['A'].Rows[$i]
    '| P{0} | Rebased consensus | {1:F2} | {2:F2} | {3:F3} |' -f ($i+1),$revenue[$i],$earnings[$i],($earnings[$i]/$final.Shares)
    '| P{0} | Weighted A–F contribution | {1:F2} | {2:F2} | {3:F3} |' -f ($i+1),$weightedSales,$weightedNI,($weightedNI/$final.Shares)
    '| P{0} | A Dual Franchises | {1:F2} | {2:F2} | {3:F3} |' -f ($i+1),$most.Revenue,$most.NI,($most.NI/$final.Shares)
    $totalGap=$earnings[$i]-$most.NI
    $scale=($revenue[$i]-$most.Revenue)*($most.NI/$most.Revenue)
    $gapTable.Add(('| P{0} | {1:+0.00;-0.00;0.00} | {2:+0.00;-0.00;0.00} | {3:+0.00;-0.00;0.00} |' -f ($i+1),$totalGap,$scale,($totalGap-$scale)))
}
''
'| Period | Total gap | Scale | Basis plus margin |'
'|---|---:|---:|---:|'
$gapTable
''
"Maximum balance residual $largestResidual; probabilities $probSum; unrounded weighted $($final.Weighted); printed weight sum $printedSum"
$json
