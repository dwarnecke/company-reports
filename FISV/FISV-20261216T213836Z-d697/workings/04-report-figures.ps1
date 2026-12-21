$outcomes=@(
    @('Franchise Repair',0.45,93.12,109.14,80.91,78.17,93.76),
    @('Platform Wins',0.20,139.93,165.62,120.44,116.24,143.98),
    @('Merchant Unbundling',0.20,59.03,68.36,51.85,49.36,56.94),
    @('Core Displacement',0.08,58.12,67.63,50.82,47.58,55.68),
    @('Rail Bypass',0.05,48.91,56.42,43.11,39.75,46.07),
    @('Creditor Restructuring',0.02,0,0,0,0,0)
)
$segments=@(@('Merchant Solutions',10140,9631,3502),@('Financial Solutions',9664,9477,4380))
$totalRevenue=[decimal]21193
$regularClose=[decimal]47.12
function Format-SharePrice([decimal]$price){
    if($price -eq 0){return '0'}
    $digits=if($price -lt 5){2}else{0}
    [decimal]::Round($price,$digits,[MidpointRounding]::AwayFromZero).ToString("F$digits")
}
if((Format-SharePrice ([decimal]6.50)) -ne '7'){throw 'Report rounding check failed'}
[decimal]$weighted=0
[decimal]$probability=0
"| Outcome | Probability | Whole-dollar value | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |"
"|---|---:|---:|---:|---:|---:|---:|"
foreach($o in $outcomes){
    $probability+=[decimal]$o[1]
    $weighted+=[decimal]$o[1]*[decimal]$o[2]
    $rounded=for($i=2;$i -lt $o.Count;$i++){Format-SharePrice $o[$i]}
    "| $($o[0]) | $($o[1].ToString('0.00')) | $($rounded -join ' | ') |"
}
if($probability -ne 1 -or $weighted -ne [decimal]88.7911){throw 'Final outcome totals mismatch'}
"Weighted fair value: $weighted; displayed $(Format-SharePrice $weighted). Quote displayed $(Format-SharePrice $regularClose)."
"| Segment | Revenue share | Revenue growth | Operating margin |"
"|---|---:|---:|---:|"
foreach($s in $segments){
    [decimal]$sales=$s[1]
    '| {0} | {1:P1} | {2:P1} | {3:P1} |' -f $s[0],($sales/$totalRevenue),($sales/[decimal]$s[2]-1),([decimal]$s[3]/$sales)
}
