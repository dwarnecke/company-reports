# PHM compare-stage outside-method convention bridge.
# Reuses the exact corrected refute-stage schedules and changes one convention at a time.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

function D([string]$x){[decimal]$x}

# Outside-method inputs.
[decimal]$fundamentalyticsRate=D '0.085'
[decimal]$meqiriRate=D '0.088'
[decimal]$mchRate=D '0.10'
[decimal]$outsideShares=D '188'
[decimal]$outsideCash=D '1400'
[decimal]$outsideTerminalGrowth=D '0.025'

# Load the exact corrected DCF engine without its printed audit output.
. .\04-refute-recompute.ps1 | Out-Null

function Build-O5([decimal]$rate,[decimal]$shareCount,[decimal]$cashAdd){
    [decimal]$inventory=D '14090.509'
    [decimal]$operatingLiabilities=(D '747.157')+(D '515.886')+(D '469.179')+(D '1464.582')
    [decimal]$grossRecovery=$inventory*(D '0.50')+(D '1000')+(D '38.125')+$openingNetMortgage+(D '141.741')*(D '0.50')+(D '2303.038')*(D '0.25')
    [decimal]$commonRecovery=[decimal][math]::Max(0,[double]($grossRecovery-$operatingLiabilities-$openingDebt-(D '1500')))
    [decimal]$f1=1+$rate
    [decimal]$f2=$f1*(1+$rate)
    [decimal]$equity=(D '-1500')/$f1+$commonRecovery/$f2+$cashAdd
    [decimal][math]::Max(0,[double]($equity/$shareCount))
}

function Value-Set([decimal]$discountRate,[decimal]$shareCount,[decimal]$cashAdd,[bool]$changeO4Growth){
    [decimal]$savedR=$r;[decimal]$savedShares=$shares;[decimal]$savedCash=$excessCash;[decimal]$savedO4G=$cases.O4.G
    $script:r=$discountRate;$script:shares=$shareCount;$script:excessCash=$cashAdd
    if($changeO4Growth){$cases.O4.G=$outsideTerminalGrowth}
    $out=[ordered]@{}
    [decimal]$weighted=0
    foreach($id in $cases.Keys){
        $v=(Build $cases[$id] $true $false).PerShare
        $out[$id]=$v
        $weighted += $cases[$id].Prob*$v
    }
    [decimal]$o5=Build-O5 $discountRate $shareCount $cashAdd
    $out.O5=$o5
    $weighted += (D '0.01')*$o5
    $out.Weighted=$weighted
    $script:r=$savedR;$script:shares=$savedShares;$script:excessCash=$savedCash;$cases.O4.G=$savedO4G
    $out
}

$base=Value-Set (D '0.0956') (D '185.291754') (D '369.902') $false
$rate85=Value-Set $fundamentalyticsRate (D '185.291754') (D '369.902') $false
$rate88=Value-Set $meqiriRate (D '185.291754') (D '369.902') $false
$rate10=Value-Set $mchRate (D '185.291754') (D '369.902') $false
$shares188=Value-Set (D '0.0956') $outsideShares (D '369.902') $false
$cash1400=Value-Set (D '0.0956') (D '185.291754') $outsideCash $false
$g25=Value-Set (D '0.0956') (D '185.291754') (D '369.902') $true

Write-Output 'Convention | O1 effect | O2 effect | O3 effect | O4 effect | O5 effect | weighted effect | resulting weighted value'
foreach($x in @(
    [pscustomobject]@{Name='Discount rate 8.50%';Set=$rate85},
    [pscustomobject]@{Name='Discount rate 8.80%';Set=$rate88},
    [pscustomobject]@{Name='Discount rate 10.00%';Set=$rate10},
    [pscustomobject]@{Name='Shares 188m';Set=$shares188},
    [pscustomobject]@{Name='Cash added $1.4bn';Set=$cash1400},
    [pscustomobject]@{Name='O4 terminal growth 2.50%';Set=$g25}
)){
    Write-Output ("{0} | {1:+0.00;-0.00;0.00} | {2:+0.00;-0.00;0.00} | {3:+0.00;-0.00;0.00} | {4:+0.00;-0.00;0.00} | {5:+0.00;-0.00;0.00} | {6:+0.00;-0.00;0.00} | {7:N2}" -f $x.Name,($x.Set.O1-$base.O1),($x.Set.O2-$base.O2),($x.Set.O3-$base.O3),($x.Set.O4-$base.O4),($x.Set.O5-$base.O5),($x.Set.Weighted-$base.Weighted),$x.Set.Weighted)
}
