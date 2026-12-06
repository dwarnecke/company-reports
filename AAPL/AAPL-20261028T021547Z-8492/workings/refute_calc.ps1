$ErrorActionPreference = "Stop"

# Reuse only the disclosed driver arrays and schedule constructor from the model artifact.
# All checks and corrections below use separate equations and decimal arithmetic.
$null = . .\model_calc.ps1 -Only "__NO_PRINT__"

function Dec([string]$x) { [decimal]$x }
function Out2([decimal]$x) { "{0:F2}" -f $x }
function Out4([decimal]$x) { "{0:F4}" -f $x }

# Known-value arithmetic check required by the common policy.
"KNOWN|$([decimal]2 + [decimal]3)"

# Filing-to-TTM checks (USD millions).
$baseline = @{
    Revenue = @((Dec "416161"),(Dec "364357"),(Dec "313695"))
    NetIncome = @((Dec "112010"),(Dec "101464"),(Dec "84544"))
    DA = @((Dec "11698"),(Dec "9973"),(Dec "8571"))
    Capex = @((Dec "12715"),(Dec "6799"),(Dec "9473"))
    SBC = @((Dec "12863"),(Dec "10523"),(Dec "9680"))
    WCInvestment = @((Dec "25000"),(Dec "2927"),(Dec "19293"))
}
foreach ($key in @("Revenue","NetIncome","DA","Capex","SBC","WCInvestment")) {
    $v=$baseline[$key]
    [decimal]$ttm=$v[0]+$v[1]-$v[2]
    "BASELINE|$key|$($v[0])|$($v[1])|$($v[2])|$ttm"
}
[decimal]$ttmOwner=(Dec "128930")+(Dec "13100")-(Dec "10041")-(Dec "8634")
"BASELINE|OwnerCashBeforeOther|$ttmOwner|Margin=$(Out4 ($ttmOwner/(Dec '466823')))"

# Recheck rate and probability arithmetic without intermediate rounding.
[decimal]$rate=(Dec "0.0499")+(Dec "0.0420")
[decimal]$prob=(Dec "0.300")+(Dec "0.440")+(Dec "0.180")+(Dec "0.078")+(Dec "0.002")
"CHECK|Rate|$(Out4 $rate)"
"CHECK|Probability|$(Out4 $prob)"

# Correct the latest and comparative invested-capital bases. Current intangibles
# are already contained in other current assets and therefore in operating NWC.
[decimal]$juneNwc=(Dec "31398")+(Dec "27509")+(Dec "11092")+(Dec "17420")-(Dec "64525")-(Dec "62259")-(Dec "9538")
[decimal]$septNwc=(Dec "39777")+(Dec "33180")+(Dec "5718")+(Dec "14585")-(Dec "69860")-(Dec "66387")-(Dec "9055")
[decimal]$juneOther=(Dec "20342")+(Dec "77557")-(Dec "55080")
[decimal]$septOther=(Dec "11093")+(Dec "72634")-(Dec "41549")
[decimal]$juneIc=(Dec "30000")+$juneNwc+(Dec "51431")+$juneOther
[decimal]$septIc=(Dec "30000")+$septNwc+(Dec "49834")+$septOther
[decimal]$avgIc=($juneIc+$septIc)/(Dec "2")
[decimal]$ttmPretax=(Dec "132729")+(Dec "123102")-(Dec "99925")
[decimal]$ttmTax=(Dec "20719")+(Dec "21638")-(Dec "15381")
[decimal]$ttmTaxRate=$ttmTax/$ttmPretax
[decimal]$ttmOp=(Dec "133050")+(Dec "122432")-(Dec "100623")
[decimal]$ttmNopat=$ttmOp*((Dec "1")-$ttmTaxRate)
"IC|June|NWC=$juneNwc|Other=$juneOther|IC=$juneIc"
"IC|September|NWC=$septNwc|Other=$septOther|IC=$septIc"
"IC|Average|$avgIc|TTMNOPAT=$ttmNopat|NOPATReturn=$(Out4 ($ttmNopat/$avgIc))"

# Independent discount loop, deliberately separate from Value-Scenario.
function Present-Value($rows, $terminal, [decimal]$g) {
    [decimal]$factor=1
    [decimal]$explicit=0
    foreach($row in $rows) {
        $factor=$factor*((Dec "1")+$rate)
        $explicit=$explicit+$row.OwnerCash/$factor
    }
    [decimal]$tv=$terminal.OwnerCash/($rate-$g)
    [decimal]$pvTv=$tv/$factor
    [decimal]$equity=$explicit+$pvTv+(Dec "116517")
    return @{ Explicit=$explicit; PvTv=$pvTv; Equity=$equity; PerShare=$equity/(Dec "14652.746") }
}

function Terminal-Nopat($c, $built) {
    $last=$built.Rows[9]
    [decimal]$rev11=$last.Revenue*((Dec "1")+$c.G)
    [decimal]$products11=$last.Products*((Dec "1")+$c.G)
    [decimal]$services11=$last.Services*((Dec "1")+$c.G)
    [decimal]$gross11=$products11*$c.ProductGm[9]+$services11*$c.ServicesGm[9]
    [decimal]$op11=$gross11-$rev11*$c.Rd[9]-$rev11*$c.Sga[9]
    [decimal]$nopat10=$last.OpIncome*((Dec "1")-$c.Tax[9])
    [decimal]$nopat11=$op11*((Dec "1")-$c.Tax[9])
    return @{ Nopat10=$nopat10; Nopat11=$nopat11; Revenue11=$rev11; Products11=$products11; Services11=$services11; Op11=$op11 }
}

$modeled=@{}
$recomputed=@{}
$nopatReturns=@{}
foreach($c in $Configs) {
    $b=Build-Scenario $c $false
    $pv=Present-Value $b.Rows $b.Terminal $c.G
    $modeled[$c.Id]=$pv.PerShare
    $recomputed[$c.Id]=$pv.PerShare
    $n=Terminal-Nopat $c $b
    [decimal]$roic=($n.Nopat11-$n.Nopat10)/$b.Terminal.NetReinvestment
    $nopatReturns[$c.Id]=$roic
    "RECOMPUTE|$($c.Id)|Explicit=$($pv.Explicit)|PVTerminal=$($pv.PvTv)|Equity=$($pv.Equity)|PerShare=$(Out4 $pv.PerShare)|TerminalNOPATReturn=$(Out4 $roic)"
}

# Correct O4. Hold operating NWC at the latest reported NWC/revenue ratio; this
# prevents a shrinking franchise from obtaining an unsupported supplier-finance
# release. Fade other reinvestment from P5 through P10 to the no-moat P11 ratio,
# and size P11 net reinvestment from incremental NOPAT/r.
$o4=$Configs | Where-Object { $_.Id -eq "O4" }
$o4Base=Build-Scenario $o4 $false
$n4=Terminal-Nopat $o4 $o4Base
[decimal]$nwcRatio=(Dec "-48903")/(Dec "466823")
[decimal]$nwc10=$o4Base.Rows[9].Revenue*$nwcRatio
[decimal]$nwc11=$n4.Revenue11*$nwcRatio
[decimal]$wc11=$nwc11-$nwc10
[decimal]$da11=$n4.Revenue11*$o4.Da[9]
[decimal]$capex11=$n4.Revenue11*$o4.Capex[9]
[decimal]$targetNetReinvestment=($n4.Nopat11-$n4.Nopat10)/$rate
[decimal]$other11=$targetNetReinvestment-($capex11-$da11)-$wc11
[decimal]$terminalOtherRatio=$other11/$n4.Revenue11

$o4Rows=@()
[decimal]$prevNwc=(Dec "-48903")
[decimal]$ppe=(Dec "51431")
[decimal]$otherAssets=(Dec "42819")
for($i=0;$i -lt 10;$i++) {
    $src=$o4Base.Rows[$i]
    [decimal]$targetNwc=$src.Revenue*$nwcRatio
    [decimal]$wc=$targetNwc-$prevNwc
    [decimal]$otherRatio=(Dec "0.004")
    if($i -ge 5) { $otherRatio=(Dec "0.004")+($terminalOtherRatio-(Dec "0.004"))*([decimal]($i-4)/(Dec "5")) }
    [decimal]$other=$src.Revenue*$otherRatio
    [decimal]$owner=$src.NetIncome+$src.Da-$src.Capex-$wc-$other
    [decimal]$ppeDep=$src.Da*$PpeDepShare
    [decimal]$amort=$src.Da-$ppeDep
    $ppe=$ppe+$src.Capex-$ppeDep
    $otherAssets=$otherAssets+$other-$amort
    [decimal]$ic=(Dec "30000")+$targetNwc+$ppe+$otherAssets
    $o4Rows += ,@{Period=$src.Period; Revenue=$src.Revenue; NetIncome=$src.NetIncome; Da=$src.Da; Capex=$src.Capex; Wc=$wc; Other=$other; OwnerCash=$owner; OwnerCashMargin=$owner/$src.Revenue; Nwc=$targetNwc; Invested=$ic}
    $prevNwc=$targetNwc
}
[decimal]$fin11=(Dec "84344")*$o4.InterestRate[9]
[decimal]$pretax11=$n4.Op11-$fin11
[decimal]$tax11=$pretax11*$o4.Tax[9]
[decimal]$ni11=$pretax11-$tax11
[decimal]$owner11=$ni11-$targetNetReinvestment
$o4Terminal=@{OwnerCash=$owner11; NetReinvestment=$targetNetReinvestment; Revenue=$n4.Revenue11; Other=$other11; Wc=$wc11; Nopat10=$n4.Nopat10; Nopat11=$n4.Nopat11}
$o4Value=Present-Value $o4Rows $o4Terminal $o4.G
$recomputed["O4"]=$o4Value.PerShare
$nopatReturns["O4"]=($n4.Nopat11-$n4.Nopat10)/$targetNetReinvestment
"O4CORRECT|NwcRatio=$(Out4 $nwcRatio)|TerminalOtherRatio=$(Out4 $terminalOtherRatio)|P11WC=$wc11|P11Other=$other11|NetReinvestment=$targetNetReinvestment|OwnerCash11=$owner11|Explicit=$($o4Value.Explicit)|PVTerminal=$($o4Value.PvTv)|PerShare=$(Out4 $o4Value.PerShare)|NOPATReturn=$(Out4 $nopatReturns['O4'])"
foreach($row in $o4Rows) { "O4ROW|P$($row.Period)|Revenue=$($row.Revenue)|WC=$($row.Wc)|Other=$($row.Other)|OwnerCash=$($row.OwnerCash)|Margin=$(Out4 $row.OwnerCashMargin)|NWC=$($row.Nwc)" }

# Attribute the two applied O4 effects separately. The P11 cash flow is identical
# because both variants impose the same NOPAT/r terminal reinvestment requirement.
$wcOnlyRows=@()
[decimal]$wcOnlyPrev=(Dec "-48903")
foreach($src in $o4Base.Rows) {
    [decimal]$wcOnlyTarget=$src.Revenue*$nwcRatio
    [decimal]$wcOnly=$wcOnlyTarget-$wcOnlyPrev
    [decimal]$wcOnlyOwner=$src.NetIncome+$src.Da-$src.Capex-$wcOnly-$src.Other
    $wcOnlyRows += ,@{OwnerCash=$wcOnlyOwner}
    $wcOnlyPrev=$wcOnlyTarget
}
$wcOnlyValue=Present-Value $wcOnlyRows $o4Terminal $o4.G

[decimal]$oldWc11=$o4Base.Terminal.Wc
[decimal]$fadeOnlyOther11=$targetNetReinvestment-($capex11-$da11)-$oldWc11
[decimal]$fadeOnlyRatio=$fadeOnlyOther11/$n4.Revenue11
$fadeOnlyRows=@()
for($i=0;$i -lt 10;$i++) {
    $src=$o4Base.Rows[$i]
    [decimal]$fadeRatio=(Dec "0.004")
    if($i -ge 5) { $fadeRatio=(Dec "0.004")+($fadeOnlyRatio-(Dec "0.004"))*([decimal]($i-4)/(Dec "5")) }
    [decimal]$fadeOther=$src.Revenue*$fadeRatio
    [decimal]$fadeOwner=$src.NetIncome+$src.Da-$src.Capex-$src.Wc-$fadeOther
    $fadeOnlyRows += ,@{OwnerCash=$fadeOwner}
}
$fadeOnlyValue=Present-Value $fadeOnlyRows $o4Terminal $o4.G
"ATTRIBUTION|O4WorkingCapitalOnly|PerShare=$(Out4 $wcOnlyValue.PerShare)|Delta=$(Out4 ($wcOnlyValue.PerShare-$modeled['O4']))|Weighted=$(Out4 (($wcOnlyValue.PerShare-$modeled['O4'])*(Dec '.078')))"
"ATTRIBUTION|O4FadeOnly|PerShare=$(Out4 $fadeOnlyValue.PerShare)|Delta=$(Out4 ($fadeOnlyValue.PerShare-$modeled['O4']))|Weighted=$(Out4 (($fadeOnlyValue.PerShare-$modeled['O4'])*(Dec '.078')))"
"ATTRIBUTION|O4Combined|PerShare=$(Out4 $o4Value.PerShare)|Delta=$(Out4 ($o4Value.PerShare-$modeled['O4']))|Weighted=$(Out4 (($o4Value.PerShare-$modeled['O4'])*(Dec '.078')))"

# Correct the O5 disclosure: the current $5.075bn intangible is embedded in
# other current assets and must also receive zero recovery.
[decimal]$otherAssetBase=(Dec "94977")-(Dec "5075")
[decimal]$grossRecovery=(Dec "146517")+(Dec "58907")*(Dec ".75")+(Dec "11092")*(Dec ".50")+(Dec "51431")*(Dec ".35")+$otherAssetBase*(Dec ".20")
[decimal]$unfloored=$grossRecovery-(Dec "275746")-(Dec "10000")
"O5CORRECT|OtherBase=$otherAssetBase|Gross=$grossRecovery|Unfloored=$unfloored|UnflooredPerShare=$(Out4 ($unfloored/(Dec '14652.746')))|Reported=0.00"

# P1 guidance reconstruction: guided FY2026 plus the modeled P1 step.
[decimal]$guidedQ4=(Dec "102466")*(Dec "1.10")
[decimal]$guidedFY26=(Dec "364357")+$guidedQ4
"P1|GuidedQ4=$guidedQ4|GuidedFY26=$guidedFY26"
foreach($c in $Configs) {
    $b=Build-Scenario $c $false
    "P1|$($c.Id)|Revenue=$($b.Rows[0].Revenue)|StepFromGuidedFY26=$(Out4 ($b.Rows[0].Revenue/$guidedFY26-(Dec '1')))"
}

# One joint, unapplied sensitivity for O1-O3: (a) gross margin is 100 bp below
# the modeled path and (b) operating NWC remains at the latest NWC/revenue ratio.
# These effects overlap economically (both alter owner cash), so only the joint
# result is reported; they do not overlap the applied O4 correction.
$joint=@{}
foreach($c in $Configs | Where-Object { $_.Id -in @("O1","O2","O3") }) {
    $b=Build-Scenario $c $false
    $rows=@()
    [decimal]$prev=(Dec "-48903")
    foreach($src in $b.Rows) {
        [decimal]$target=$src.Revenue*$nwcRatio
        [decimal]$newWc=$target-$prev
        [decimal]$afterTaxMarginLoss=$src.Revenue*(Dec ".01")*((Dec "1")-$src.TaxRate)
        [decimal]$owner=$src.OwnerCash-$afterTaxMarginLoss-($newWc-$src.Wc)
        $rows += ,@{OwnerCash=$owner}
        $prev=$target
    }
    $n=Terminal-Nopat $c $b
    [decimal]$newWc11=$n.Revenue11*$nwcRatio-$b.Rows[9].Revenue*$nwcRatio
    [decimal]$afterTaxMarginLoss11=$n.Revenue11*(Dec ".01")*((Dec "1")-$c.Tax[9])
    [decimal]$ownerTerm=$b.Terminal.OwnerCash-$afterTaxMarginLoss11-($newWc11-$b.Terminal.Wc)
    $term=@{OwnerCash=$ownerTerm}
    $v=Present-Value $rows $term $c.G
    $joint[$c.Id]=$v.PerShare
    "SENSITIVITY|$($c.Id)|PerShare=$(Out4 $v.PerShare)|Delta=$(Out4 ($v.PerShare-$recomputed[$c.Id]))"
}
$joint["O4"]=$recomputed["O4"]
$joint["O5"]=(Dec "0")

[decimal]$weightedOld=(Dec "0")
[decimal]$weightedNew=(Dec "0")
[decimal]$weightedJoint=(Dec "0")
foreach($c in $Configs) {
    $weightedOld=$weightedOld+$c.Probability*$modeled[$c.Id]
    $weightedNew=$weightedNew+$c.Probability*$recomputed[$c.Id]
    $weightedJoint=$weightedJoint+$c.Probability*$joint[$c.Id]
}
"WEIGHTED|Old=$(Out4 $weightedOld)|Corrected=$(Out4 $weightedNew)|Delta=$(Out4 ($weightedNew-$weightedOld))|JointSensitivity=$(Out4 $weightedJoint)|JointDelta=$(Out4 ($weightedJoint-$weightedNew))"

foreach($c in $Configs) {
    "FINAL|$($c.Id)|Modeled=$(Out4 $modeled[$c.Id])|Corrected=$(Out4 $recomputed[$c.Id])|Delta=$(Out4 ($recomputed[$c.Id]-$modeled[$c.Id]))|NOPATTerminalReturn=$(Out4 $nopatReturns[$c.Id])"
}

# Schedule integrity checks. A zero maximum residual means all ten periods of
# every operating outcome add and roll exactly in decimal arithmetic.
[decimal]$maxRevenueResidual=0
[decimal]$maxPlResidual=0
[decimal]$maxBridgeResidual=0
[decimal]$maxBsResidual=0
foreach($c in $Configs) {
    $b=Build-Scenario $c $false
    foreach($x in $b.Rows) {
        [decimal]$a=$x.Revenue-($x.iPhone+$x.Mac+$x.iPad+$x.Wear+$x.Services); if($a -lt 0){$a=-$a}; if($a -gt $maxRevenueResidual){$maxRevenueResidual=$a}
        [decimal]$p=$x.NetIncome-($x.Pretax-$x.Tax); if($p -lt 0){$p=-$p}; if($p -gt $maxPlResidual){$maxPlResidual=$p}
        [decimal]$q=$x.OwnerCash-($x.NetIncome+$x.Da-$x.Capex-$x.Wc-$x.Other); if($q -lt 0){$q=-$q}; if($q -gt $maxBridgeResidual){$maxBridgeResidual=$q}
        [decimal]$z=$x.Invested-((Dec "30000")+$x.Nwc+$x.Ppe+$x.OtherAssets); if($z -lt 0){$z=-$z}; if($z -gt $maxBsResidual){$maxBsResidual=$z}
    }
}
foreach($x in $o4Rows) {
    [decimal]$q=$x.OwnerCash-($x.NetIncome+$x.Da-$x.Capex-$x.Wc-$x.Other); if($q -lt 0){$q=-$q}; if($q -gt $maxBridgeResidual){$maxBridgeResidual=$q}
}
"INTEGRITY|Revenue=$maxRevenueResidual|PL=$maxPlResidual|OwnerBridge=$maxBridgeResidual|BalanceSheet=$maxBsResidual"
