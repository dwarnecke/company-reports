$ErrorActionPreference = 'Stop'

# Independent decimal rebuild for the Refute stage.  Inputs are the stated
# segment drivers and policy assumptions in model.md; no values are read from
# model_calc.ps1.  Discount factors use repeated multiplication.

function DList([string]$s) {
    $out = @()
    foreach ($v in ($s -split ',')) { $out += [decimal]$v }
    return $out
}

function Def(
    [string]$name, [decimal]$prob, [decimal]$g, [decimal]$ronic,
    [string]$vol, [string]$price, [string]$spec, [string]$otherRev,
    [string]$esMargin, [string]$specMargin, [string]$corp,
    [string]$da, [string]$capex, [string]$nwcRatio,
    [string]$otherReinv, [string]$tax, [string]$interest
) {
    return @{
        Name=$name; Probability=$prob; G=$g; Ronic=$ronic
        Volume=(DList $vol); Price=(DList $price); Spec=(DList $spec)
        OtherRevenue=(DList $otherRev); ESMargin=(DList $esMargin)
        SpecMargin=(DList $specMargin); Corporate=(DList $corp)
        DA=(DList $da); Capex=(DList $capex); NWCRatio=(DList $nwcRatio)
        OtherReinvestment=(DList $otherReinv); Tax=(DList $tax)
        Interest=(DList $interest)
    }
}

$r = [decimal]0.0918
$shares = [decimal]136.2
$filedExcessCash = [decimal]881.688
$openingNwc = [decimal]557.604
$openingPpe = [decimal]8459.325
$openingOtherCapital = [decimal]1699.294
$nciRate = [decimal]0.035

$D = @{}
$D.R1 = Def 'Scarcity Expansion' .27 .030 .110 `
 '255,285,320,360,400,440,480,515,545,570' `
 '20.5,21.5,22.5,23,23.5,23.5,23,22.5,22,21.5' `
 '1600,1664,1731,1800,1872,1947,2025,2106,2169,2234' `
 '170,172,174,176,178,180,182,184,186,188' `
 '.42,.44,.45,.44,.43,.42,.41,.40,.39,.38' `
 '.22,.225,.23,.235,.24,.24,.24,.24,.24,.24' `
 '-20,-20,-21,-21,-22,-22,-23,-23,-24,-24' `
 '670,720,780,850,930,1000,1060,1100,1130,1150' `
 '650,900,1100,1200,1100,1000,900,850,800,750' `
 '.11,.11,.11,.11,.11,.11,.11,.11,.11,.11' `
 '150,220,300,400,700,900,1100,1200,900,1200' `
 '.22,.22,.22,.22,.22,.22,.22,.22,.22,.22' `
 '130,130,130,130,130,130,130,130,130,130'

$D.R2 = Def 'Adaptive Cycle' .35 .025 .0918 `
 '250,265,280,295,310,325,340,352,363,374' `
 '18,18.5,18,18.5,18,18.5,18,18.5,18,18.2' `
 '1550,1597,1645,1694,1745,1797,1851,1907,1964,2023' `
 '170,172,174,176,178,180,182,184,186,188' `
 '.32,.32,.30,.31,.29,.30,.28,.29,.28,.28' `
 '.22,.22,.225,.225,.23,.23,.23,.23,.23,.23' `
 '-25,-25,-25,-26,-26,-27,-27,-28,-28,-29' `
 '670,690,710,730,750,770,790,805,815,825' `
 '550,600,650,650,620,600,580,570,560,550' `
 '.10,.10,.10,.10,.10,.10,.10,.10,.10,.10' `
 '150,210,220,290,300,400,370,480,530,560' `
 '.24,.24,.24,.24,.24,.24,.24,.24,.24,.24' `
 '130,130,130,130,130,130,130,130,130,130'

$D.R3 = Def 'Supply Abundance' .20 .020 .070 `
 '245,255,265,275,285,295,305,313,320,326' `
 '14,13,12.5,12,12,12.5,13,13.5,14.3,14.5' `
 '1500,1530,1561,1592,1624,1656,1689,1723,1757,1792' `
 '160,162,164,166,168,170,172,174,176,178' `
 '.18,.14,.10,.08,.08,.10,.12,.14,.16,.18' `
 '.20,.20,.20,.205,.21,.21,.215,.215,.22,.22' `
 '-30,-30,-31,-31,-32,-32,-33,-33,-34,-34' `
 '670,650,630,610,590,580,580,590,600,610' `
 '400,350,300,280,280,300,320,340,360,380' `
 '.12,.13,.14,.14,.14,.13,.12,.11,.105,.10' `
 '200,150,100,80,50,50,50,50,200,350' `
 '.15,.15,.15,.15,.15,.15,.15,.15,.15,.15' `
 '130,130,130,130,130,130,130,130,130,130'

$D.R4 = Def 'Demand Displacement' .08 .010 .050 `
 '235,225,210,195,180,170,165,160,158,160' `
 '15,14,13,12,12,12.5,13,13.5,14,14.2' `
 '1500,1515,1530,1545,1560,1576,1592,1608,1624,1640' `
 '150,151,152,153,154,155,156,157,158,159' `
 '.20,.16,.12,.08,.05,.05,.06,.08,.10,.12' `
 '.20,.20,.20,.20,.20,.20,.20,.20,.20,.20' `
 '-35,-35,-36,-36,-37,-37,-38,-38,-39,-39' `
 '670,630,590,550,520,500,420,360,330,300' `
 '350,250,200,180,170,180,220,240,270,300' `
 '.10,.10,.09,.09,.08,.08,.08,.08,.08,.08' `
 '600,500,400,300,250,200,0,0,20,40' `
 '.10,.10,.10,.10,.10,.10,.10,.10,.10,.10' `
 '130,130,130,130,130,130,130,130,130,130'

$D.R5 = Def 'Operating Fracture' .08 .010 .040 `
 '220,210,200,190,185,180,175,170,168,170' `
 '18,18.5,19,19,19,19.5,20,20,20.5,20.8' `
 '1450,1450,1465,1480,1495,1510,1525,1540,1555,1571' `
 '150,150,151,152,153,154,155,156,157,158' `
 '.15,.12,.10,.08,.07,.08,.08,.09,.10,.11' `
 '.18,.18,.185,.185,.19,.19,.195,.195,.20,.20' `
 '-50,-50,-52,-52,-54,-54,-56,-56,-58,-58' `
 '650,630,610,590,570,550,535,520,510,500' `
 '500,550,600,500,450,400,380,370,360,350' `
 '.13,.14,.15,.15,.14,.14,.13,.12,.11,.10' `
 '420,435,300,350,300,250,220,200,200,225' `
 '.05,.05,.05,.05,.05,.05,.05,.05,.05,.05' `
 '140,140,140,140,140,140,140,140,140,140'

$D.R6 = Def 'Financial Restructuring' .02 0 0 `
 '220,180,120,0,0,0,0,0,0,0' `
 '14,12,10,0,0,0,0,0,0,0' `
 '1400,1100,700,0,0,0,0,0,0,0' `
 '120,80,40,0,0,0,0,0,0,0' `
 '.05,0,-.10,0,0,0,0,0,0,0' `
 '.15,.10,.05,0,0,0,0,0,0,0' `
 '-80,-100,-120,0,0,0,0,0,0,0' `
 '650,600,500,0,0,0,0,0,0,0' `
 '500,400,200,0,0,0,0,0,0,0' `
 '.15,.18,0,0,0,0,0,0,0,0' `
 '600,800,1200,0,0,0,0,0,0,0' `
 '0,0,0,0,0,0,0,0,0,0' `
 '160,160,160,0,0,0,0,0,0,0'

function Rebuild([string]$id) {
    $x = $D[$id]
    $rows = @()
    $prevNwc = $openingNwc
    $prevPpe = $openingPpe
    $prevOther = $openingOtherCapital
    $df = [decimal]1
    $pvFlows = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $esRevenue = $x.Volume[$i] * $x.Price[$i]
        $revenue = $esRevenue + $x.Spec[$i] + $x.OtherRevenue[$i]
        $ebitda = $esRevenue * $x.ESMargin[$i] + $x.Spec[$i] * $x.SpecMargin[$i] + $x.Corporate[$i]
        $taxBase = $ebitda - $x.DA[$i] - $x.Interest[$i]
        $tax = [decimal]0
        if ($taxBase -gt 0) { $tax = $taxBase * $x.Tax[$i] }
        $pref = [decimal]0
        if ($i -eq 0) { $pref = [decimal]83.375 }
        $nci = $x.Spec[$i] * $nciRate
        $commonIncome = $ebitda - $x.DA[$i] - $x.Interest[$i] - $tax - $nci - $pref
        $endNwc = $revenue * $x.NWCRatio[$i]
        $wcInvestment = $endNwc - $prevNwc
        $ownerCash = $commonIncome + $x.DA[$i] - $x.Capex[$i] - $wcInvestment - $x.OtherReinvestment[$i]
        $endPpe = $prevPpe + $x.Capex[$i] - $x.DA[$i]
        $endOther = $prevOther + $x.OtherReinvestment[$i]
        if (($id -eq 'R6') -and ($i -ge 2)) {
            $endNwc=[decimal]0; $endPpe=[decimal]0; $endOther=[decimal]0
        }
        $df = $df * ([decimal]1 + $r)
        $pvFlows += $ownerCash / $df
        $rows += [pscustomobject]@{
            P=$i+1; Revenue=$revenue; EBITDA=$ebitda; DA=$x.DA[$i]
            CommonIncome=$commonIncome; Capex=$x.Capex[$i]
            WCInvestment=$wcInvestment; OtherReinvestment=$x.OtherReinvestment[$i]
            OwnerCash=$ownerCash; NWC=$endNwc; PPE=$endPpe; OtherCapital=$endOther
            InvestedCapital=($endNwc+$endPpe+$endOther)
        }
        $prevNwc=$endNwc; $prevPpe=$endPpe; $prevOther=$endOther
    }

    $terminalCash = [decimal]0
    $terminalValue = [decimal]0
    $terminalNopat = [decimal]0
    if ($id -ne 'R6') {
        $p10 = $rows[9]
        $rev11 = $p10.Revenue * ([decimal]1 + $x.G)
        $ebitda11 = $rev11 * ($p10.EBITDA/$p10.Revenue)
        $da11 = $rev11 * ($p10.DA/$p10.Revenue)
        $taxBase11 = $ebitda11 - $da11 - $x.Interest[9]
        $tax11 = [decimal]0
        if ($taxBase11 -gt 0) { $tax11 = $taxBase11 * $x.Tax[9] }
        $nci11 = $rev11 * (($x.Spec[9]*$nciRate)/$p10.Revenue)
        $common11 = $ebitda11 - $da11 - $x.Interest[9] - $tax11 - $nci11
        $terminalNopat = ($ebitda11-$da11)*([decimal]1-$x.Tax[9])
        $terminalReinvestment = $terminalNopat * ($x.G/$x.Ronic)
        $terminalCash = $common11 - $terminalReinvestment
        $terminalValue = $terminalCash/($r-([decimal]$x.G))
    }
    $baseEquity = $pvFlows + $terminalValue/$df + $filedExcessCash
    return [pscustomobject]@{
        ID=$id; Rows=$rows; DF10=$df; PVFlows=$pvFlows
        TerminalCash=$terminalCash; TerminalValue=$terminalValue
        TerminalNopat=$terminalNopat; BaseEquity=$baseEquity
        BaseUnfloored=($baseEquity/$shares)
    }
}

function PreFadeValue([string]$id) {
    if($id -eq 'R6'){return $null}
    $x=$D[$id];$z=$res[$id]
    $cash=@()
    for($i=0;$i -lt 7;$i++){$cash+=$z.Rows[$i].OwnerCash}
    $p6=$z.Rows[5];$p7=$z.Rows[6]
    $growth7=($p7.Revenue/$p6.Revenue)-[decimal]1
    $ebitdaRatio=$p7.EBITDA/$p7.Revenue
    $daRatio=$p7.DA/$p7.Revenue
    $capexRatio=$p7.Capex/$p7.Revenue
    $otherRatio=$p7.OtherReinvestment/$p7.Revenue
    $nciRatio=($x.Spec[6]*$nciRate)/$p7.Revenue
    $prevRevenue=$p7.Revenue;$prevNwc=$p7.NWC
    for($i=7;$i -lt 10;$i++){
        $revenue=$prevRevenue*([decimal]1+$growth7)
        $ebitda=$revenue*$ebitdaRatio;$da=$revenue*$daRatio
        $taxBase=$ebitda-$da-$x.Interest[$i];$tax=[decimal]0
        if($taxBase-gt 0){$tax=$taxBase*$x.Tax[$i]}
        $common=$ebitda-$da-$x.Interest[$i]-$tax-($revenue*$nciRatio)
        $nwc=$revenue*$x.NWCRatio[6];$wc=$nwc-$prevNwc
        $cash+=$common+$da-($revenue*$capexRatio)-$wc-($revenue*$otherRatio)
        $prevRevenue=$revenue;$prevNwc=$nwc
    }
    $rev11=$prevRevenue*([decimal]1+$x.G)
    $ebitda11=$rev11*$ebitdaRatio;$da11=$rev11*$daRatio
    $taxBase11=$ebitda11-$da11-$x.Interest[9];$tax11=[decimal]0
    if($taxBase11-gt 0){$tax11=$taxBase11*$x.Tax[9]}
    $common11=$ebitda11-$da11-$x.Interest[9]-$tax11-($rev11*$nciRatio)
    $nopat11=($ebitda11-$da11)*([decimal]1-$x.Tax[9])
    $terminalCash=$common11-$nopat11*($x.G/$x.Ronic)
    $factor=[decimal]1;$equity=[decimal]0
    for($i=0;$i-lt 10;$i++){$factor=$factor*([decimal]1+$r);$equity+=$cash[$i]/$factor}
    $equity+=($terminalCash/($r-$x.G))/$factor+$filedExcessCash
    return $equity/$shares
}

function RateValue([string]$id,[decimal]$testRate){
    $z=$res[$id];$x=$D[$id];$factor=[decimal]1;$equity=[decimal]0
    foreach($row in $z.Rows){$factor=$factor*([decimal]1+$testRate);$equity+=$row.OwnerCash/$factor}
    if($id-ne'R6'){$equity+=($z.TerminalCash/($testRate-$x.G))/$factor}
    $equity+=$filedExcessCash
    return $equity/$shares
}

$res = @{}
foreach ($id in 'R1','R2','R3','R4','R5','R6') { $res[$id] = Rebuild $id }
$preFade=@{}
foreach ($id in 'R1','R2','R3','R4','R5') { $preFade[$id] = PreFadeValue $id }
$rateLow=@{};$rateHigh=@{}
foreach($id in 'R1','R2','R3','R4','R5','R6'){
    $rateLow[$id]=RateValue $id ([decimal]0.0818)
    $rateHigh[$id]=RateValue $id ([decimal]0.1018)
}

# Known movements from the 2026-06-30 balance date through the valuation date.
$windfieldReceipt = [decimal]483.0 * [decimal]0.49
$juneDividendsPayable = [decimal]61.514
$octoberCommonDividend = [decimal]118.005057 * [decimal]0.410
$septemberPreferredDividend = [decimal]2.299826 * [decimal]18.125
$knownPostBalanceCash = $windfieldReceipt-$juneDividendsPayable-$octoberCommonDividend-$septemberPreferredDividend
$correctedExcessCash = $filedExcessCash+$knownPostBalanceCash

# R1: preserve 11% RONIC only through the currently demonstrated Greenbushes
# mine plan.  P11 is 2037; P23 is 2049.  The first lower cash flow is P23,
# funded at r, and the perpetuity thereafter earns r.
$growth12 = [decimal]1
$discount12 = [decimal]1
1..12 | ForEach-Object {
    $growth12 = $growth12 * ([decimal]1+$D.R1.G)
    $discount12 = $discount12 * ([decimal]1+$r)
}
$r1Nopat23 = $res.R1.TerminalNopat*$growth12
$r1CashReduction23 = $r1Nopat23*$D.R1.G*((([decimal]1/$r)-([decimal]1/$D.R1.Ronic)))
$r1FiniteMoatReductionAtP10 = ($r1CashReduction23/($r-([decimal]$D.R1.G)))/$discount12
$r1FiniteMoatReductionPV = $r1FiniteMoatReductionAtP10/$res.R1.DF10

# R3: P10 reinvestment must fund the P10-to-P11 NOPAT growth at the selected
# 7% return.  The published schedule supplied less and implied 9.62%.
$r3P10 = $res.R3.Rows[9]
$r3Nopat10 = ($r3P10.EBITDA-$r3P10.DA)*([decimal]1-$D.R3.Tax[9])
$r3RequiredP10Reinvestment = ($res.R3.TerminalNopat-$r3Nopat10)/$D.R3.Ronic
$r3ActualP10Reinvestment = ($r3P10.Capex-$r3P10.DA)+$r3P10.WCInvestment+$r3P10.OtherReinvestment
$r3P10Shortfall = $r3RequiredP10Reinvestment-$r3ActualP10Reinvestment
$r3CorrectionPV = $r3P10Shortfall/$res.R3.DF10

$corrected = @{}
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $equity = $res[$id].BaseEquity+$knownPostBalanceCash
    if ($id -eq 'R1') { $equity -= $r1FiniteMoatReductionPV }
    if ($id -eq 'R3') { $equity -= $r3CorrectionPV }
    $unfloored = $equity/$shares
    $reported = $unfloored
    if ($reported -lt 0) { $reported=[decimal]0 }
    $corrected[$id] = [pscustomobject]@{Equity=$equity;Unfloored=$unfloored;Reported=$reported}
}

$baseWeighted=[decimal]0; $correctedWeighted=[decimal]0
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $baseReported=$res[$id].BaseUnfloored
    if($baseReported -lt 0){$baseReported=[decimal]0}
    $baseWeighted += $D[$id].Probability*$baseReported
    $correctedWeighted += $D[$id].Probability*$corrected[$id].Reported
}

# One joint, unapplied downside sensitivity: maximum contractual conversion
# shares plus a $1,000m (rather than $750m) operating-cash minimum.  Recompute
# jointly so dilution and cash effects are not added as if independent.
$maxShares = [decimal]118.005057+[decimal]21.020409640+[decimal]0.730
$jointWeighted=[decimal]0
$joint=@{}
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $equity=$corrected[$id].Equity-[decimal]250
    $value=$equity/$maxShares
    if($value -lt 0){$value=[decimal]0}
    $joint[$id]=$value
    $jointWeighted += $D[$id].Probability*$value
}

# Correct the R5 test values against the no-fracture R2 saleable-volume path.
$r5Shortfalls=@()
for($i=0;$i -lt 10;$i++){
    $r5Shortfalls += ([decimal]1-($D.R5.Volume[$i]/$D.R2.Volume[$i]))
}

# Baseline and rate rechecks.
$ttmRevenue=[decimal]5142.733+[decimal]3172.044-[decimal]2406.873
$ttmCommon=[decimal]-677.378+[decimal]715.675-([decimal]-19.130)
$ttmDA=[decimal]658.678+[decimal]313.606-[decimal]330.485
$ttmCapex=[decimal]589.801+[decimal]170.407-[decimal]302.252
$ttmWc=[decimal]-355.085+[decimal]53.125-[decimal]96.762
$rateCheck=[decimal]0.0498+[decimal]0.0420
$decimalTest=[decimal]1
1..2|ForEach-Object{$decimalTest=$decimalTest*([decimal]1.10)}

Write-Output "DECIMAL_TEST|1.1^2=$decimalTest"
Write-Output "BASELINE|Revenue=$ttmRevenue|CommonNI=$ttmCommon|DA=$ttmDA|Capex=$ttmCapex|WCInvestment=$ttmWc|Rate=$rateCheck"
Write-Output "KNOWN_CASH|Windfield=$windfieldReceipt|JuneDividendsPayable=$juneDividendsPayable|OctoberCommonDividend=$octoberCommonDividend|SeptemberPreferredDividend=$septemberPreferredDividend|Net=$knownPostBalanceCash|CorrectedExcess=$correctedExcessCash"
Write-Output "R1_FADE|NOPAT23=$r1Nopat23|CashReduction23=$r1CashReduction23|ReductionAtP10=$r1FiniteMoatReductionAtP10|ReductionPV=$r1FiniteMoatReductionPV|PerShare=-$($r1FiniteMoatReductionPV/$shares)"
Write-Output "R3_REINVESTMENT|NOPAT10=$r3Nopat10|NOPAT11=$($res.R3.TerminalNopat)|Actual=$r3ActualP10Reinvestment|Required=$r3RequiredP10Reinvestment|Shortfall=$r3P10Shortfall|PV=$r3CorrectionPV|PerShare=-$($r3CorrectionPV/$shares)"
Write-Output "VALUATIONS|ID|ModeledRecomputed|CorrectedUnfloored|CorrectedReported|CashEffect|R1FadeEffect|R3Effect"
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $base=$res[$id].BaseUnfloored
    $baseReported=$base;if($baseReported-lt 0){$baseReported=[decimal]0}
    $cashEffect=($correctedExcessCash-$filedExcessCash)/$shares
    $fade=[decimal]0;if($id-eq'R1'){$fade=-$r1FiniteMoatReductionPV/$shares}
    $r3e=[decimal]0;if($id-eq'R3'){$r3e=-$r3CorrectionPV/$shares}
    Write-Output "$id|$base|$($corrected[$id].Unfloored)|$($corrected[$id].Reported)|$cashEffect|$fade|$r3e"
}
Write-Output "RECOMPUTED_SCHEDULE_CHECKS|ID|P1Revenue|P1CommonNI|P1DA|P1Capex|P1WC|P1Other|P1OwnerCash|PVFlows|P11OwnerCash|TVatP10|PVTV|BaseEquity"
foreach ($id in 'R1','R2','R3','R4','R5','R6') {
    $z=$res[$id];$p1=$z.Rows[0];$pvTv=[decimal]0
    if($id-ne'R6'){$pvTv=$z.TerminalValue/$z.DF10}
    Write-Output "$id|$($p1.Revenue)|$($p1.CommonIncome)|$($p1.DA)|$($p1.Capex)|$($p1.WCInvestment)|$($p1.OtherReinvestment)|$($p1.OwnerCash)|$($z.PVFlows)|$($z.TerminalCash)|$($z.TerminalValue)|$pvTv|$($z.BaseEquity)"
}
Write-Output "WEIGHTED|Modeled=$baseWeighted|Corrected=$correctedWeighted|Change=$($correctedWeighted-$baseWeighted)"
Write-Output "R5_SHORTFALLS|$((($r5Shortfalls|ForEach-Object{$_*100}) -join ','))"
Write-Output "PREFADE|R1=$($preFade.R1)|R2=$($preFade.R2)|R3=$($preFade.R3)|R4=$($preFade.R4)|R5=$($preFade.R5)"
Write-Output "RATE_SENSITIVITY|R1=$($rateLow.R1),$($rateHigh.R1)|R2=$($rateLow.R2),$($rateHigh.R2)|R3=$($rateLow.R3),$($rateHigh.R3)|R4=$($rateLow.R4),$($rateHigh.R4)|R5=$($rateLow.R5),$($rateHigh.R5)|R6=$($rateLow.R6),$($rateHigh.R6)"
Write-Output "JOINT_SENSITIVITY|Shares=$maxShares|OperatingCash=1000|Weighted=$jointWeighted|R1=$($joint.R1)|R2=$($joint.R2)|R3=$($joint.R3)|R4=$($joint.R4)|R5=$($joint.R5)|R6=$($joint.R6)"
