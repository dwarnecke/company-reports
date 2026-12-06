$ErrorActionPreference = 'Stop'

[decimal]$shares = 110.801432
[decimal[]]$p = 0.30,0.25,0.27,0.17,0.01
[decimal[]]$p1ni = 1103.025,1014.079,988.264,692.403,204.071
[decimal[]]$p2ni = 1215.105,1079.789,1038.581,590.636,-304.342
[decimal[]]$p1rev = 10867.237,10892.368,10860.043,10412.079,9717.653
[decimal[]]$p2rev = 11199.123,11018.252,10990.276,9926.658,7608.549

[decimal]$wp1ni=0; [decimal]$wp2ni=0; [decimal]$wp1rev=0; [decimal]$wp2rev=0
for ($i=0; $i -lt 5; $i++) {
    $wp1ni += $p[$i] * $p1ni[$i]
    $wp2ni += $p[$i] * $p2ni[$i]
    $wp1rev += $p[$i] * $p1rev[$i]
    $wp2rev += $p[$i] * $p2rev[$i]
    "O$($i+1)|P1NI=$($p1ni[$i])|P1EPS=$($p1ni[$i]/$shares)|P2NI=$($p2ni[$i])|P2EPS=$($p2ni[$i]/$shares)"
}
"WEIGHTED|P1REV=$wp1rev|P1NI=$wp1ni|P1EPS=$($wp1ni/$shares)|P2REV=$wp2rev|P2NI=$wp2ni|P2EPS=$($wp2ni/$shares)"

[decimal]$cP1EPS = 4.15 + 1.55 + 1.99 + 1.39
[decimal]$cP2EPS = 4.06 + 1.58 + 1.98 + 1.23
"CONSENSUS|P1EPS=$cP1EPS|P1NI=$($cP1EPS*$shares)|P2EPS=$cP2EPS|P2NI=$($cP2EPS*$shares)"
[decimal]$rate = 0.0918
[decimal]$f1 = 1+$rate
[decimal]$f2 = $f1*$f1
[decimal]$consP1NI = $cP1EPS*$shares
[decimal]$consP2NI = $cP2EPS*$shares
[decimal]$consPVEffect = (($consP1NI-$wp1ni)/$f1 + ($consP2NI-$wp2ni)/$f2)/$shares
"CONSENSUS_DIAGNOSTIC|P1DeltaEPS=$($cP1EPS-($wp1ni/$shares))|P2DeltaEPS=$($cP2EPS-($wp2ni/$shares))|PVPerShareEffect=$consPVEffect"

# Outside-method diagnostics, starting from corrected scenario values.
[decimal[]]$values = 161.4496,129.2184,119.5206,53.5146,0.5022
function Weighted([decimal[]]$x) {
    [decimal]$z=0
    for ($i=0; $i -lt 5; $i++) { $z += $p[$i]*$x[$i] }
    return $z
}
"CONTROL|Weighted=$(Weighted $values)"

# Rate diagnostic values already recomputed at 8.18/9.18/10.18 in refute.
[decimal[]]$at818 = 189.8379,151.9185,137.6766,59.1863,0.4059
"RATE818|Weighted=$(Weighted $at818)|Effect=$((Weighted $at818)-(Weighted $values))"

# Hold-P6 ratio diagnostic under corrected inputs for O1-O4; retain O5 central.
[decimal[]]$holdP6 = 183.6352,139.8595,135.5150,62.8932,0.5022
"HOLDP6|Weighted=$(Weighted $holdP6)|Effect=$((Weighted $holdP6)-(Weighted $values))"

# Gross full-award share diagnostic from refute values; uses same corrected equity value.
[decimal]$grossShares = 111.827432
[decimal[]]$grossShareValues = @()
foreach($v in $values) { $grossShareValues += $v*$shares/$grossShares }
"GROSSSHARES|Weighted=$(Weighted $grossShareValues)|Effect=$((Weighted $grossShareValues)-(Weighted $values))"

# Reproduce InvestorExplorer's standardized DCF from its displayed rounded inputs.
[decimal]$ieFCF = 1400
[decimal]$iePV = 0
[decimal]$ieDF = 1
for ($t=1; $t -le 10; $t++) {
    if ($t -gt 1) { $ieFCF *= 1.06 }
    $ieDF *= 1.12
    $iePV += $ieFCF/$ieDF
}
[decimal]$ieTV = ($ieFCF*1.03)/(0.12-0.03)
[decimal]$ieEquity = $iePV + $ieTV/$ieDF + 1389.737
"INVESTOREXPLORER_REPRO|PV10=$iePV|PVTV=$($ieTV/$ieDF)|Equity=$ieEquity|PerShare=$($ieEquity/112.9)"
