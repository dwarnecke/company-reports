# PHM review-stage recomputation of the refute-stage period-1 correction.
# USD millions except per-share values. Reprints only the changed P1 schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

function D([string]$x){[decimal]$x}

# Source inputs: Q3 2026 presentation FY2026 SG&A guidance and filed nine-month data.
[decimal]$fy2026SGAMidpoint=D '0.104'
[decimal]$ytd2026HomeRevenue=D '10973.638'
[decimal]$ytd2026SGA=D '1160.497'

# Load the exact refute-stage driver model and preserve its reported values.
. .\04-refute-recompute.ps1 | Out-Null
$before=[ordered]@{}
foreach($id in $cases.Keys){$before[$id]=$results[$id].Corrected.PerShare}
[decimal]$beforeO5=$o5

# The presentation's 10.3%-10.5% SG&A guide is for FY2026, not Q4.
# Derive Q4 SG&A from the annual midpoint less filed nine-month SG&A.
[decimal]$fy2026HomeRevenue=$ytd2026HomeRevenue+$q4Home
[decimal]$fy2026SGA=$fy2026HomeRevenue*$fy2026SGAMidpoint
[decimal]$q4SGAAmount=$fy2026SGA-$ytd2026SGA
[decimal]$impliedQ4SGARate=$q4SGAAmount/$q4Home
$script:q4SGA=$impliedQ4SGARate

$after=[ordered]@{}
[decimal]$weightedBefore=0
[decimal]$weightedAfter=0
Write-Output 'Review correction input'
Write-Output ("FY2026 home revenue={0:N3}; FY midpoint SG&A={1:N3}; less YTD SG&A={2:N3}; implied Q4 SG&A={3:N3}; implied Q4 rate={4:P6}" -f $fy2026HomeRevenue,$fy2026SGA,$ytd2026SGA,$q4SGAAmount,$impliedQ4SGARate)
Write-Output "`nChanged P1 schedules only"
Write-Output 'ID | P1 revenue | P1 SG&A rate before | P1 SG&A rate after | NI before | NI after | Owner cash before | Owner cash after | value before | value after | effect'
foreach($id in $cases.Keys){
    $new=Build $cases[$id] $true $false
    $after[$id]=$new
    $oldP1=$results[$id].Corrected.Rows[0]
    $newP1=$new.Rows[0]
    $weightedBefore += $cases[$id].Prob*$before[$id]
    $weightedAfter += $cases[$id].Prob*$new.PerShare
    Write-Output ("{0} | {1:N3} | {2:P6} | {3:P6} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N8} | {9:N8} | {10:+0.00000000;-0.00000000;0.00000000}" -f $id,$newP1.Revenue,$oldP1.SGA,$newP1.SGA,$oldP1.NI,$newP1.NI,$oldP1.Owner,$newP1.Owner,$before[$id],$new.PerShare,($new.PerShare-$before[$id]))
}
$weightedBefore += (D '0.01')*$beforeO5
$weightedAfter += (D '0.01')*$beforeO5
Write-Output ("O5 unchanged={0:N8}" -f $beforeO5)
Write-Output ("Weighted before={0:N8}; after={1:N8}; effect={2:+0.00000000;-0.00000000;0.00000000}" -f $weightedBefore,$weightedAfter,($weightedAfter-$weightedBefore))

Write-Output "`nDiscounting and terminal check"
Write-Output 'ID | explicit PV before | explicit PV after | terminal PV before | terminal PV after | equity after | per share after'
foreach($id in $cases.Keys){
    $old=$results[$id].Corrected
    $new=$after[$id]
    Write-Output ("{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N8}" -f $id,$old.PVExplicit,$new.PVExplicit,$old.PVTerminal,$new.PVTerminal,$new.Equity,$new.PerShare)
}

# Mechanical checks and final rounded table/JSON checks.
[decimal]$probabilitySum=0
foreach($id in $cases.Keys){$probabilitySum += $cases[$id].Prob}
$probabilitySum += D '0.01'
if([math]::Abs([double]($probabilitySum-(D '1'))) -gt 1e-9){throw 'Probability total failed'}

$rounded=[ordered]@{
    O1=[math]::Round([decimal]$after.O1.PerShare,2,[MidpointRounding]::AwayFromZero)
    O2=[math]::Round([decimal]$after.O2.PerShare,2,[MidpointRounding]::AwayFromZero)
    O3=[math]::Round([decimal]$after.O3.PerShare,2,[MidpointRounding]::AwayFromZero)
    O4=[math]::Round([decimal]$after.O4.PerShare,2,[MidpointRounding]::AwayFromZero)
    O5=[math]::Round([decimal]$beforeO5,2,[MidpointRounding]::AwayFromZero)
}
[decimal]$weightedRounded=(D '0.20')*$rounded.O1+(D '0.48')*$rounded.O2+(D '0.18')*$rounded.O3+(D '0.13')*$rounded.O4+(D '0.01')*$rounded.O5
Write-Output ("Probability sum={0:N10}; weighted exact={1:N8}; weighted from displayed cents={2:N8}; final rounded={3:N2}" -f $probabilitySum,$weightedAfter,$weightedRounded,[math]::Round($weightedAfter,2,[MidpointRounding]::AwayFromZero))

$json=@"
[
  {"name":"Mix-led compounding","probability":0.20,"fair_value":$($rounded.O1.ToString('0.00',[cultureinfo]::InvariantCulture))},
  {"name":"Price discipline","probability":0.48,"fair_value":$($rounded.O2.ToString('0.00',[cultureinfo]::InvariantCulture))},
  {"name":"Volume-first reset","probability":0.18,"fair_value":$($rounded.O3.ToString('0.00',[cultureinfo]::InvariantCulture))},
  {"name":"Land-cycle retrenchment","probability":0.13,"fair_value":$($rounded.O4.ToString('0.00',[cultureinfo]::InvariantCulture))},
  {"name":"Financing break","probability":0.01,"fair_value":$($rounded.O5.ToString('0.00',[cultureinfo]::InvariantCulture))}
]
"@
$parsed=$json | ConvertFrom-Json
if($parsed.Count -ne 5){throw 'JSON outcome count failed'}
foreach($item in $parsed){
    if(($item.psobject.Properties.Name | Sort-Object) -join ',' -ne 'fair_value,name,probability'){throw 'JSON schema failed'}
}
[decimal]$jsonProb=($parsed | Measure-Object -Property probability -Sum).Sum
if([math]::Abs([double]($jsonProb-(D '1'))) -gt 1e-9){throw 'JSON probability total failed'}
Write-Output 'JSON parse/schema/value check: PASS'
Write-Output $json
