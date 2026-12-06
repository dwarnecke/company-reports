# PHM compare-stage consensus rebasing and gap decomposition.
# USD millions except per-share values. Consensus is an outside diagnostic only.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

function D([string]$x){[decimal]$x}

# Inputs: valuation-period convention and fixed model share count.
[decimal]$shares=D '185.291754'
[decimal]$halfQ4=D '0.50'
[decimal]$insideNextFY=D '0.86'
[decimal]$halfNextQ4=D '0.14'
[decimal]$ytd2026Revenue=D '11365.375'
[decimal]$ytd2026NI=D '1294.726'

# QDD Research aggregator consensus, published 2026-11-13.
[decimal]$consRevenue2026=D '15520'
[decimal]$consRevenue2027=D '15543'
[decimal]$consRevenue2028=D '16476'
[decimal]$consEPS2026=D '9.30'
[decimal]$consEPS2027=D '9.45'
[decimal]$consEPS2028=D '11.15'

# Corrected model schedules from the refute stage; O5 has no operating statements.
$model=[ordered]@{
    O1=[pscustomobject]@{Prob=D '0.20';P1Rev=D '16266.072';P1NI=D '1951.453';P2Rev=D '17420.833';P2NI=D '2311.691'}
    O2=[pscustomobject]@{Prob=D '0.48';P1Rev=D '15516.668';P1NI=D '1707.567';P2Rev=D '15829.888';P2NI=D '1794.051'}
    O3=[pscustomobject]@{Prob=D '0.18';P1Rev=D '15477.867';P1NI=D '1430.798';P2Rev=D '15922.109';P2NI=D '1320.486'}
    O4=[pscustomobject]@{Prob=D '0.13';P1Rev=D '13836.190';P1NI=D '746.650';P2Rev=D '12601.892';P2NI=D '323.229'}
    O5=[pscustomobject]@{Prob=D '0.01';P1Rev=D '0';P1NI=D '0';P2Rev=D '0';P2NI=D '0'}
}

[decimal]$test=(D '10')/(D '4')
if($test -ne (D '2.5')){throw 'Decimal arithmetic test failed'}
Write-Output "Decimal test: 10 / 4 = $test (PASS)"

[decimal]$q4Revenue2026=$consRevenue2026-$ytd2026Revenue
[decimal]$fyNI2026=$consEPS2026*$shares
[decimal]$fyNI2027=$consEPS2027*$shares
[decimal]$fyNI2028=$consEPS2028*$shares
[decimal]$q4NI2026=$fyNI2026-$ytd2026NI

$cons=[ordered]@{
    P1=[pscustomobject]@{
        Revenue=$halfQ4*$q4Revenue2026+$insideNextFY*$consRevenue2027
        NI=$halfQ4*$q4NI2026+$insideNextFY*$fyNI2027
    }
    P2=[pscustomobject]@{
        Revenue=$halfNextQ4*$consRevenue2027+$insideNextFY*$consRevenue2028
        NI=$halfNextQ4*$fyNI2027+$insideNextFY*$fyNI2028
    }
}

$weighted=[ordered]@{
    P1=[pscustomobject]@{Revenue=D '0';NI=D '0'}
    P2=[pscustomobject]@{Revenue=D '0';NI=D '0'}
}
foreach($id in $model.Keys){
    $weighted.P1.Revenue += $model[$id].Prob*$model[$id].P1Rev
    $weighted.P1.NI += $model[$id].Prob*$model[$id].P1NI
    $weighted.P2.Revenue += $model[$id].Prob*$model[$id].P2Rev
    $weighted.P2.NI += $model[$id].Prob*$model[$id].P2NI
}

Write-Output "`nConsensus rebasing"
Write-Output 'Period | Revenue | NI | EPS'
foreach($p in @('P1','P2')){
    Write-Output ("{0} | {1:N3} | {2:N3} | {3:N4}" -f $p,$cons[$p].Revenue,$cons[$p].NI,($cons[$p].NI/$shares))
}

Write-Output "`nModel comparison"
Write-Output 'Period | Series | Revenue | NI | EPS'
foreach($p in @('P1','P2')){
    Write-Output ("{0} | probability weighted | {1:N3} | {2:N3} | {3:N4}" -f $p,$weighted[$p].Revenue,$weighted[$p].NI,($weighted[$p].NI/$shares))
    Write-Output ("{0} | O2 highest probability | {1:N3} | {2:N3} | {3:N4}" -f $p,$model.O2.("${p}Rev"),$model.O2.("${p}NI"),($model.O2.("${p}NI")/$shares))
}

Write-Output "`nGap versus O2"
Write-Output 'Period | NI gap | basis after share rebase | scale at O2 net margin | residual margin'
foreach($p in @('P1','P2')){
    [decimal]$o2Rev=$model.O2.("${p}Rev")
    [decimal]$o2NI=$model.O2.("${p}NI")
    [decimal]$gap=$cons[$p].NI-$o2NI
    [decimal]$basis=0
    [decimal]$scale=($cons[$p].Revenue-$o2Rev)*($o2NI/$o2Rev)
    [decimal]$margin=$gap-$basis-$scale
    Write-Output ("{0} | {1:+0.000;-0.000;0.000} | {2:N3} | {3:+0.000;-0.000;0.000} | {4:+0.000;-0.000;0.000}" -f $p,$gap,$basis,$scale,$margin)
}
