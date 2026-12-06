$ErrorActionPreference = 'Stop'

# Reuse the independently rebuilt Refute schedules. Suppress their report output.
$discard = . .\refute_calc.ps1

function DV([string]$x) { [decimal]$x }

$shares = DV '951.880958'
$probs = @((DV '0.25'),(DV '0.34'),(DV '0.13'),(DV '0.22'))
$final = $variants['fade']

function Weighted-PerShare($items, [decimal[]]$weights) {
    $v = DV '0'
    for ($i=0; $i -lt $items.Count; $i++) { $v += $items[$i].PerShare * $weights[$i] }
    return $v
}

$baseWeighted = Weighted-PerShare $final $probs

'FINAL VALUES'
for ($i=0; $i -lt $final.Count; $i++) {
    $x=$final[$i]
    "$($x.Id) p=$($probs[$i]) value=$($x.PerShare) P1rev=$($x.Revenue[0]) P1NI=$($x.NetIncome[0]) P1EPS=$($x.NetIncome[0]/$shares) P2rev=$($x.Revenue[1]) P2NI=$($x.NetIncome[1]) P2EPS=$($x.NetIncome[1]/$shares)"
}
"weighted=$baseWeighted"

# Calendar-day alignment of calendar-year consensus to 12-month model periods.
# P1: 63 days of CY2026 + 302 days of CY2027 (365 days).
# P2: 63 days of CY2027 + 303 days of CY2028 (366 days; leap year).
$fy26Rev=DV '3933'; $fy27Rev=DV '7457'; $fy28Rev=DV '9314'
$fy26Ni=DV '-564'; $fy27Ni=DV '-410'; $fy28Ni=DV '-380'
$p1ConsensusRev=($fy26Rev*(DV '63')+$fy27Rev*(DV '302'))/(DV '365')
$p2ConsensusRev=($fy27Rev*(DV '63')+$fy28Rev*(DV '303'))/(DV '366')
$p1ConsensusNi=($fy26Ni*(DV '63')+$fy27Ni*(DV '302'))/(DV '365')
$p2ConsensusNi=($fy27Ni*(DV '63')+$fy28Ni*(DV '303'))/(DV '366')
$p1ConsensusEps=$p1ConsensusNi/$shares
$p2ConsensusEps=$p2ConsensusNi/$shares

$continuingProb=($probs | Measure-Object -Sum).Sum
$p1ModelRev=DV '0'; $p2ModelRev=DV '0'; $p1ModelNi=DV '0'; $p2ModelNi=DV '0'
for($i=0;$i -lt $final.Count;$i++) {
    $p1ModelRev += $final[$i].Revenue[0]*$probs[$i]
    $p2ModelRev += $final[$i].Revenue[1]*$probs[$i]
    $p1ModelNi += $final[$i].NetIncome[0]*$probs[$i]
    $p2ModelNi += $final[$i].NetIncome[1]*$probs[$i]
}
$p1ModelRev/=$continuingProb; $p2ModelRev/=$continuingProb
$p1ModelNi/=$continuingProb; $p2ModelNi/=$continuingProb

'CONSENSUS ALIGNMENT'
"P1 consensus revenue=$p1ConsensusRev NI=$p1ConsensusNi EPS=$p1ConsensusEps"
"P1 continuing-model revenue=$p1ModelRev NI=$p1ModelNi EPS=$($p1ModelNi/$shares)"
"P2 consensus revenue=$p2ConsensusRev NI=$p2ConsensusNi EPS=$p2ConsensusEps"
"P2 continuing-model revenue=$p2ModelRev NI=$p2ModelNi EPS=$($p2ModelNi/$shares)"

# Diagnostic bridges: change one convention at a time from the Refute model.
$rate86=@($sources | ForEach-Object {Recompute-Outcome $_ $shares $contractualPropertyRate $true $false $false (DV '0.086')})
$rateWeighted=Weighted-PerShare $rate86 $probs

$outsideShares=DV '964.74'
$shareVariant=@($sources | ForEach-Object {Recompute-Outcome $_ $outsideShares $contractualPropertyRate $true $false $false (DV '0.0918')})
$shareWeighted=Weighted-PerShare $shareVariant $probs

function Five-Year-Value($x) {
    $r=DV '0.0918'; $g=DV '0.02'; $assets=DV '700.5'
    $factor=DV '1'; $pv=DV '0'
    for($i=0;$i -lt 5;$i++) {
        $factor *= ((DV '1')+$r)
        $pv += $x.OwnerCash[$i]/$factor
    }
    $nextCash=$x.OwnerCash[4]*((DV '1')+$g)
    $tv=$nextCash/($r-$g)
    $equity=$pv+$tv/$factor+$assets
    if($equity -lt 0){$equity=DV '0'}
    return $equity/$shares
}
$fiveValues=@()
foreach($x in $final){$fiveValues += (Five-Year-Value $x)}
$fiveWeighted=DV '0'
for($i=0;$i -lt 4;$i++){$fiveWeighted += $fiveValues[$i]*$probs[$i]}

'BRIDGES'
"rate8.6 weighted=$rateWeighted effect=$($rateWeighted-$baseWeighted)"
"shares964.74 weighted=$shareWeighted effect=$($shareWeighted-$baseWeighted)"
"five-year weighted=$fiveWeighted effect=$($fiveWeighted-$baseWeighted)"
for($i=0;$i -lt 4;$i++){"five-year $($final[$i].Id)=$($fiveValues[$i])"}

# Updated September Q3 guidance diagnostic.
$q3Fy25=DV '915'
$q3Low=$q3Fy25*(DV '1.10'); $q3High=$q3Fy25*(DV '1.15'); $q3Mid=($q3Low+$q3High)/(DV '2')
"Q3 revised revenue low=$q3Low high=$q3High midpoint=$q3Mid annualized=$($q3Mid*(DV '4'))"
"Probability total=$((DV '0.25')+(DV '0.34')+(DV '0.13')+(DV '0.22')+(DV '0.04')+(DV '0.02'))"
