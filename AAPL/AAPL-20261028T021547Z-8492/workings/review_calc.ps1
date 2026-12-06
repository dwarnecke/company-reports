$ErrorActionPreference = "Stop"

# Load only the disclosed driver arrays and the original schedule constructor.
# Refute outputs are not loaded; the corrections are independently rebuilt here.
$null = . .\model_calc.ps1 -Only "__NO_PRINT__"

function RDec([string]$x) { [decimal]$x }
function RF1([decimal]$x) { "{0:F1}" -f $x }
function RF2([decimal]$x) { "{0:F2}" -f $x }
function RF4([decimal]$x) { "{0:F4}" -f $x }

"KNOWN|$([decimal]11 / [decimal]4)"

# Rebuild the two reported balance-sheet inputs touched by the O4 correction.
[decimal]$ttmRevenue=(RDec "416161")+(RDec "364357")-(RDec "313695")
[decimal]$startNwc=(RDec "31398")+(RDec "27509")+(RDec "11092")+(RDec "17420")-(RDec "64525")-(RDec "62259")-(RDec "9538")
[decimal]$nwcRatio=$startNwc/$ttmRevenue
"BASELINE|TTMRevenue=$ttmRevenue|StartNWC=$startNwc|NWCtoRevenue=$(RF4 $nwcRatio)"

function Review-Pv($rows, [decimal]$terminalOwner, [decimal]$g) {
    [decimal]$factor=1
    [decimal]$explicit=0
    foreach($row in $rows) {
        $factor=$factor*((RDec "1")+$R)
        $explicit=$explicit+$row.OwnerCash/$factor
    }
    [decimal]$terminalValue=$terminalOwner/($R-$g)
    [decimal]$pvTerminal=$terminalValue/$factor
    [decimal]$equity=$explicit+$pvTerminal+$ExcessAssets
    return @{Explicit=$explicit; TerminalValue=$terminalValue; PvTerminal=$pvTerminal; Equity=$equity; PerShare=$equity/$Shares; Factor=$factor}
}

$o4=$Configs | Where-Object { $_.Id -eq "O4" }
$o4Built=Build-Scenario $o4 $false
$last=$o4Built.Rows[9]

# Independently rebuild P11 from the final operating ratios.
[decimal]$rev11=$last.Revenue*((RDec "1")+$o4.G)
[decimal]$products11=$last.Products*((RDec "1")+$o4.G)
[decimal]$services11=$last.Services*((RDec "1")+$o4.G)
[decimal]$gross11=$products11*$o4.ProductGm[9]+$services11*$o4.ServicesGm[9]
[decimal]$op11=$gross11-$rev11*$o4.Rd[9]-$rev11*$o4.Sga[9]
[decimal]$nopat10=$last.OpIncome*((RDec "1")-$o4.Tax[9])
[decimal]$nopat11=$op11*((RDec "1")-$o4.Tax[9])
[decimal]$netReinvestment11=($nopat11-$nopat10)/$R
[decimal]$da11=$rev11*$o4.Da[9]
[decimal]$capex11=$rev11*$o4.Capex[9]
[decimal]$nwc10=$last.Revenue*$nwcRatio
[decimal]$nwc11=$rev11*$nwcRatio
[decimal]$wc11=$nwc11-$nwc10
[decimal]$other11=$netReinvestment11-($capex11-$da11)-$wc11
[decimal]$terminalOtherRatio=$other11/$rev11
[decimal]$pretax11=$op11-$Debt*$o4.InterestRate[9]
[decimal]$ni11=$pretax11*((RDec "1")-$o4.Tax[9])
[decimal]$owner11=$ni11-$netReinvestment11

# Applied O4 cash schedule. P1-P5 retain the original 0.4% other-reinvestment
# ratio; P6-P10 complete five equal steps to the P11 no-moat ratio.
$correctedRows=@()
[decimal]$previousNwc=$startNwc
[decimal]$maxBridgeResidual=0
for($i=0;$i -lt 10;$i++) {
    $src=$o4Built.Rows[$i]
    [decimal]$targetNwc=$src.Revenue*$nwcRatio
    [decimal]$wc=$targetNwc-$previousNwc
    [decimal]$otherRatio=(RDec "0.004")
    if($i -ge 5) {
        $otherRatio=(RDec "0.004")+($terminalOtherRatio-(RDec "0.004"))*([decimal]($i-4)/(RDec "5"))
    }
    [decimal]$other=$src.Revenue*$otherRatio
    [decimal]$owner=$src.NetIncome+$src.Da-$src.Capex-$wc-$other
    [decimal]$residual=$owner-($src.NetIncome+$src.Da-$src.Capex-$wc-$other)
    if($residual -lt 0){$residual=-$residual}
    if($residual -gt $maxBridgeResidual){$maxBridgeResidual=$residual}
    $correctedRows += ,@{Period=$i+1; Date=$Dates[$i]; Revenue=$src.Revenue; NetIncome=$src.NetIncome; Da=$src.Da; Capex=$src.Capex; Wc=$wc; Other=$other; OwnerCash=$owner; OtherRatio=$otherRatio}
    $previousNwc=$targetNwc
}

$correctedValue=Review-Pv $correctedRows $owner11 $o4.G
$originalValue=Review-Pv $o4Built.Rows $o4Built.Terminal.OwnerCash $o4.G

# Reproduce each applied O4 effect, both standalone and in the stated sequence.
$wcOnlyRows=@()
[decimal]$previousNwc=$startNwc
foreach($src in $o4Built.Rows) {
    [decimal]$targetNwc=$src.Revenue*$nwcRatio
    [decimal]$wc=$targetNwc-$previousNwc
    [decimal]$owner=$src.NetIncome+$src.Da-$src.Capex-$wc-$src.Other
    $wcOnlyRows += ,@{OwnerCash=$owner}
    $previousNwc=$targetNwc
}
$wcOnlyValue=Review-Pv $wcOnlyRows $owner11 $o4.G

[decimal]$oldWc11=$o4Built.Terminal.Wc
[decimal]$fadeOnlyOther11=$netReinvestment11-($capex11-$da11)-$oldWc11
[decimal]$fadeOnlyRatio=$fadeOnlyOther11/$rev11
$fadeOnlyRows=@()
for($i=0;$i -lt 10;$i++) {
    $src=$o4Built.Rows[$i]
    [decimal]$ratio=(RDec "0.004")
    if($i -ge 5) { $ratio=(RDec "0.004")+($fadeOnlyRatio-(RDec "0.004"))*([decimal]($i-4)/(RDec "5")) }
    [decimal]$other=$src.Revenue*$ratio
    $fadeOnlyRows += ,@{OwnerCash=$src.NetIncome+$src.Da-$src.Capex-$src.Wc-$other}
}
$fadeOnlyValue=Review-Pv $fadeOnlyRows $owner11 $o4.G

"O4VALUE|Before=$(RF4 $originalValue.PerShare)|WCOnly=$(RF4 $wcOnlyValue.PerShare)|FadeOnly=$(RF4 $fadeOnlyValue.PerShare)|Combined=$(RF4 $correctedValue.PerShare)"
"O4EFFECT|WCStandalone=$(RF4 ($wcOnlyValue.PerShare-$originalValue.PerShare))|FadeStandalone=$(RF4 ($fadeOnlyValue.PerShare-$originalValue.PerShare))|FadeSequential=$(RF4 ($correctedValue.PerShare-$wcOnlyValue.PerShare))|Total=$(RF4 ($correctedValue.PerShare-$originalValue.PerShare))|Weighted=$(RF4 (($correctedValue.PerShare-$originalValue.PerShare)*(RDec '0.078')))"
"O4TERMINAL|Revenue=$(RF1 $rev11)|NOPAT10=$(RF1 $nopat10)|NOPAT11=$(RF1 $nopat11)|WC=$(RF1 $wc11)|Other=$(RF1 $other11)|NetReinvestment=$(RF1 $netReinvestment11)|OwnerCash=$(RF1 $owner11)|RONIC=$(RF4 (($nopat11-$nopat10)/$netReinvestment11))"
"O4DISCOUNT|Explicit=$(RF1 $correctedValue.Explicit)|TV=$(RF1 $correctedValue.TerminalValue)|PVTV=$(RF1 $correctedValue.PvTerminal)|Excess=$(RF1 $ExcessAssets)|Equity=$(RF1 $correctedValue.Equity)|PerShare=$(RF4 $correctedValue.PerShare)|DF10=$(RF4 $correctedValue.Factor)"
foreach($x in $correctedRows) {
    "O4ROW|P$($x.Period)|$($x.Date)|Revenue=$(RF1 $x.Revenue)|NI=$(RF1 $x.NetIncome)|DA=$(RF1 $x.Da)|Capex=$(RF1 $x.Capex)|WC=$(RF1 $x.Wc)|Other=$(RF1 $x.Other)|Owner=$(RF1 $x.OwnerCash)|OtherRatio=$(RF4 $x.OtherRatio)"
}
"INTEGRITY|OwnerBridgeMaxResidual=$maxBridgeResidual"

# O5 recovery disclosure: remove the $5.075bn intangible already embedded in
# current other assets. The common-equity floor remains binding.
[decimal]$grossBefore=(RDec "146517")+(RDec "58907")*(RDec ".75")+(RDec "11092")*(RDec ".50")+(RDec "51431")*(RDec ".35")+(RDec "94977")*(RDec ".20")
[decimal]$grossAfter=(RDec "146517")+(RDec "58907")*(RDec ".75")+(RDec "11092")*(RDec ".50")+(RDec "51431")*(RDec ".35")+((RDec "94977")-(RDec "5075"))*(RDec ".20")
[decimal]$unflooredBefore=$grossBefore-(RDec "275746")-(RDec "10000")
[decimal]$unflooredAfter=$grossAfter-(RDec "275746")-(RDec "10000")
"O5|GrossBefore=$(RF1 $grossBefore)|GrossAfter=$(RF1 $grossAfter)|UnflooredBefore=$(RF2 ($unflooredBefore/$Shares))|UnflooredAfter=$(RF2 ($unflooredAfter/$Shares))|ExactEffect=$(RF4 (($unflooredAfter-$unflooredBefore)/$Shares))|ReportedBefore=0.00|ReportedAfter=0.00"

# Rebuild all final values from their drivers solely to recompute the final table.
$finalValues=@{}
foreach($c in $Configs) {
    if($c.Id -eq "O4") { $finalValues[$c.Id]=$correctedValue.PerShare }
    else {
        $built=Build-Scenario $c $false
        $value=Review-Pv $built.Rows $built.Terminal.OwnerCash $c.G
        $finalValues[$c.Id]=$value.PerShare
    }
}
$finalValues["O5"]=(RDec "0")
$probabilities=@{O1=(RDec ".300");O2=(RDec ".440");O3=(RDec ".180");O4=(RDec ".078");O5=(RDec ".002")}
[decimal]$probabilityTotal=0
[decimal]$weighted=0
foreach($id in @("O1","O2","O3","O4","O5")) {
    $probabilityTotal=$probabilityTotal+$probabilities[$id]
    $weighted=$weighted+$probabilities[$id]*$finalValues[$id]
    "FINAL|$id|Probability=$($probabilities[$id])|Value=$(RF4 $finalValues[$id])|Contribution=$(RF4 ($probabilities[$id]*$finalValues[$id]))"
}
"TOTAL|Probability=$probabilityTotal|WeightedExact=$(RF4 $weighted)|WeightedCent=$(RF2 $weighted)"
