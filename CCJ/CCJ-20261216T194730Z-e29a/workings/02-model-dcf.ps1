param([switch]$WriteFiles,[switch]$Screen,[switch]$PreEvidence,[decimal]$TreasuryOverride=0)
$ErrorActionPreference = 'Stop'
$cad = [decimal]1.0704 / [decimal]1.5461
$treasury = [decimal]0.0484
if ($TreasuryOverride -gt 0) { $treasury = $TreasuryOverride }
$r = $treasury + [decimal]0.0462
$inflation = [decimal]0.02
$shares = [decimal]435.572041
$wShare = [decimal]0.49
$remainingQ4 = [decimal]15 / 92
$first2027 = [decimal]350 / 365
$cashSept = [decimal]859.820 * $cad
$pledged = [decimal]245.947 * $cad
$minCash = [decimal]150
$dividend = [decimal]0.24 * [decimal]435.532978 * $cad
$stubFreeCash = [decimal]110 * (1 - $remainingQ4)
$excessSept = $cashSept - $pledged - $minCash
$excess = $excessSept + $stubFreeCash - $dividend
$parentDebt = ([decimal]996.952 + [decimal]12.092) * $cad
$westDebt = [decimal]4868.338 * $cad * $wShare
$westCarrying = [decimal]2613.219 * $cad
$equitySept = [decimal]7233.845 * $cad
$bookInvested = $equitySept + $parentDebt + $westDebt - $excessSept
$L = ($parentDebt + $westDebt) / $bookInvested
$openingParentIC = $equitySept + $parentDebt - $westCarrying - $excessSept
$openingWestIC = $westCarrying + $westDebt
$openingPrPPE = ([decimal]3595.789 + [decimal]33.834) * $cad + 70
$openingPrWC = ([decimal]305.064 + 828.516 + 232.815 - 563.140 - 262.684 - 46.959 - 17.067) * $cad - 35
$openingWestPPE = ([decimal]7077.816 + [decimal]3305.507) * $cad * $wShare
$openingWestWC = ([decimal]3055.312 - [decimal]3456.335) * $cad * $wShare
$openingPrOther = $openingParentIC - $openingPrPPE - $openingPrWC
$openingWestOther = $openingWestIC - $openingWestPPE - $openingWestWC
$parentTax = [decimal]0.269
$westTax = [decimal]0.25
$historicalIc24 = ([decimal]6364.307 + 1281.290 + ([decimal]4968.974*[decimal]0.49) - 600.462) * $cad
$historicalIc25 = ([decimal]6903.363 + 996.348 + ([decimal]4731.623*[decimal]0.49) - 1214.463) * $cad
$historicalIc26 = ([decimal]7233.845 + 996.952 + ([decimal]4868.338*[decimal]0.49) - 859.820) * $cad
$historicalNopat25 = (([decimal]618.142+384.326)*(1-$parentTax)+158.862)*$cad
$historicalTtmWecEbit = [decimal]384.326 + ([decimal]266.564-565.452)*$wShare
$historicalTtmInkCash = [decimal]100
$historicalNopatTtm = (([decimal]618.142+314.937-444.801+$historicalTtmWecEbit)*(1-$parentTax))*$cad+$historicalTtmInkCash
$weights = [ordered]@{
    A = .35; B = .20; C = .15; D = .10; E = .02; F = .02
    G = .02; H = .01; I = .05; J = .05; K = .01; L = .02
}
$names = @{
    A='Staged Greenfields'; B='Low-Cost Supply'; C='Constrained Supply'; D='Fleet Buildout'; E='Mine Impairment'
    F='Qualified Competition'; G='Westinghouse Restructuring'; H='Cameco Restructuring'; I='Adverse Tax'
    J='Paducah Commercialization'; K='Conversion Interruption'; L='Inkai Severance'
}
# Native USD/lb mid-cycle indicators and delivered realizations are separate drivers.
$term = @{
    A=@(94,100,75,42,60,73,83,90,89,85)
    B=@(94,85,62,36,51,57,63,64,62,60)
    C=@(94,115,92,48,80,101,112,119,117,115)
}
$marketLinked = @{
    A=@(0,72.72,68.17,60.83,82.67,83.67,84.67,85.67,85.28,86.28)
    B=@(0,64.39,58.44,49.72,54.89,55.89,59.67,59.28,56.11,55.72)
    C=@(0,83.83,79.28,70.56,110.44,117.00,122.17,125.94,126.94,127.94)
}
$sales = @{
    A=@(0,29,25,23,32,33,34,35,34,34)
    B=@(0,28,24,22,30,30,30,30,29,29)
    C=@(0,31,27,24,34,35,36,37,37,37)
    E=@(0,28,23,20,28,28,28,27,26,26)
    L=@(0,29,24,22,31,32,33,34,33,33)
}
# Physical million pounds. Tier-one projections after attribution, before sales.
$mcArthur = @(0,13.6,14.9,15.3,15.3,15.3,15.3,15.3,15.3,15.3)
$cigar = @(0,10.1,10.2,10.3,10.3,10.3,10.3,10.3,4.1,.4)
$mineUnit = @(0,21,22,22,21,21,22,23,24,24)
$prCap = @(0,350,335,265,270,250,240,244,250,255)
$prDa = @(0,212,220,225,230,236,238,240,232,225)
$fuelVol = @(0,13.9,14,13.1,14.3,14.7,15,15.3,15.5,15.65)
$lockedPrice = @(0,63,64,65,66,67,68,69,70,71)
$fixedWeight = [decimal]0.28
$fuelPrice = @{
    A=@(0,32.0,31.9,32.0,32.25,33.7,34.5,35.2,35.5,36)
    B=@(0,29.5,28.5,26.5,26.65,27.0,27.1,27.3,27.55,27.7)
    C=@(0,34,35,36,39.85,40.4,41.5,42,42.05,42.4)
    K=@(0,24.5,25,25,26.85,27.6,28.5,29,30,30.6)
}
$fuelUnitsLost = @(0,4.6,4.9,4.8,4.8,4.4,3.7,3.2,2.8,2.45)
$wCore = @(0,2250,2310,2360,2390,2440,2480,2520,2560,2620)
$wBuild = @(0,405,430,460,510,550,570,635,702,730)
$wBuildD = @(0,535,750,1020,1260,1590,1810,2020,2220,2280)
$wCoreF = @(0,2220,2220,2200,2150,2100,2070,2050,2000,1920)
$wDa = @(0,274,270,260,245,225,210,194,181,170)
$wCap = @(0,231,236,222,190,155,155,158,162,165)
$wDebtRate = @(0,.073,.074,.074,.066,.064,.064,.063,.063,.063)
$prDebtRate = @(0,.050,.050,.050,.052,.054,.054,.054,.054,.054)
$prTaxBenefit = @(12,14,12,9,6,3,0,0,0,0)
$wTaxBenefit = @(7,10,10,8,6,4,0,0,0,0)
$jCapital = @(0,35,65,82,70,48,28,20,18,16)
$jSales = @(0,0,0,0,0,45,120,230,305,320)
# Observable scenario inputs. Arrays are low, original base, high.
$ranges = [ordered]@{
 APrice = @(75,85,95); BPrice = @(51,60,69); CPrice = @(100,115,125)
 PurchaseDiscount = @(0,.08,.18); MineCash = @(18,24,30); LateOwn = @(13.5,15.7,19)
 WestMargin = @(.16,.195,.22); WestOrders = @(380,730,1120); WestCoal = @(145,228,335)
 TerminalGrowth = @(.0175,.025,.0325); TerminalReturn = @(.1000,.11,.13)
 BuildD = @(1300,2280,3150); FuelSpread = @(5,10,14)
 ParentCap = @(190,255,325); WestCap = @(125,165,210); CostAdmin = @(180,210,250)
 Tax = @(.24,.269,.30); WC = @(.11,.19,.27); Cycle = @(.40,.50,.60)
 InkaiCash = @(42,82,122); TaxClaim = @(50,200,425); PaducahNet = @(14,48,75)
}
# Figures may be changed only after independently sourced evidence is recorded.
$adopted = @{}
if (-not $PreEvidence) {
    $adopted.MineCash = [decimal]22
    $adopted.WestMargin = [decimal]0.19
}
function Get-Inputs([hashtable]$overrides) {
    $value = @{}
    foreach ($key in $ranges.Keys) { $value[$key] = [decimal]$ranges[$key][1] }
    foreach ($key in $adopted.Keys) { $value[$key] = [decimal]$adopted[$key] }
    foreach ($key in $overrides.Keys) { $value[$key] = [decimal]$overrides[$key] }
    $value
}
function F([decimal]$x) { $x.ToString('F2',[cultureinfo]::InvariantCulture) }
function Get-OperatingPeriod([string]$id,[int]$i,[hashtable]$v) {
    $regime = if ($id -in @('B','C')) { $id } else { 'A' }
    
    if ($i -eq 0) {
        # FY26 modeled midpoints minus nine-month actuals, then exact stub fractions plus FY27.
        $vol = ([decimal]30 - 20.5) * $remainingQ4 + [decimal]30.1 * $first2027
        $u26 = [decimal]2805 * $cad
        $u26ytd = [decimal]1888 * $cad
        $u = ($u26 - $u26ytd) * $remainingQ4 + [decimal]30.1 * [decimal]67.5 * $first2027
        $fv = ([decimal]13.5 - 8.6) * $remainingQ4 + [decimal]13.65 * $first2027
        $fu = ([decimal]630 - 381.4) * $cad * $remainingQ4 + [decimal]13.65 * 31.8 * $first2027
        $other = [decimal]12 * $remainingQ4 + [decimal]15 * $first2027
        
        # FY26 total annual D&A baseline from nine-month actual and incremental Q4.
        $pD = [decimal]64 * $remainingQ4 + [decimal]213 * $first2027
        $uD = $pD - 33
        $pC = ([decimal]465 - 321.505) * $cad * $remainingQ4 + [decimal]365 * $first2027
        $cashU26 = [decimal]30 * 68.5 * $cad - 177
        $cashU9 = [decimal]1360.5 * $cad - 105
        $uCash = ($cashU26 - $cashU9) * $remainingQ4 + [decimal]30.1 * 39.6 * $first2027
        $fCash = ([decimal]13.5 * [decimal]34.65 - 295) * $cad * $remainingQ4 - 12 * $remainingQ4 + [decimal]13.65 * [decimal]21.7 * $first2027
        if ($id -eq 'K') { $fv -= [decimal]2.5; $fu -= [decimal]80; $fCash -= [decimal]30; $pC += 18 }
        $wcRev = ([decimal]2540 - [decimal]5360.459 * $cad * $wShare) * $remainingQ4 + [decimal]2230 * $first2027
        # Core new-build split applies to the Q4 revenue total.
        $wbRev = [decimal]369 * $first2027 + [decimal]100 * $remainingQ4
        $wcRev -= [decimal]100 * $remainingQ4
        if ($id -eq 'G') { $wcRev = 0; $wbRev = 0 }
        $west = $wcRev + $wbRev
        $wD = if ($id -eq 'G') { [decimal]0 } else { ([decimal]282.5 - [decimal]594.854*$cad*$wShare)*$remainingQ4 + 277*$first2027 }
        $wC = if ($id -eq 'G') { [decimal]0 } else { [decimal]60*$remainingQ4 + 230*$first2027 }
        $wEBITDA = if ($id -eq 'G') { [decimal]0 } else { ($wcRev*[decimal]0.185+$wbRev*[decimal]0.13-20) }
        $prRev = $u + $fu + $other
        $corp = ([decimal]270 + 32.5 + 52.5) * $cad / 4 * $remainingQ4 + [decimal]237 * $first2027
        $uEBIT = $u - $uCash - $uD
        $fEBIT = $fu - $fCash - ($pD - $uD)
        $ink = [decimal]94
        $price = $u/$vol
        $wTarget = if ($id -eq 'G') { [decimal]0 } else { [decimal]-110 }
        $a = [ordered]@{
            Volume=$vol; Price=$price; Term=[decimal]94; Own=[decimal]22.05; InkPounds=[decimal]4.15
            Third=$vol-22.05-4.15; U=$u; Fuel=$fu; FuelVel=$fv; FuelPrice=$fu/$fv; OtherRevenue=$other
            UCost=$uCash; FCost=$fCash; UEBIT=$uEBIT; FEBIT=$fEBIT; Corporate=$corp
            WCore=$wcRev; WBuild=$wbRev; WEBITDA=$wEBITDA; PDa=$pD; WDa=$wD; PCap=$pC; WCap=$wC
            TargetPWC=[decimal]368; TargetWWC=$wTarget; Ink=$ink; Reclaim=[decimal]20; Reserve=[decimal]0
            GLECap=[decimal]0; GLEIncome=[decimal]0; PRate=[decimal]0.043; WRate=[decimal]0.073
        }
        return [pscustomobject]$a
    }
    $q = if ($sales.ContainsKey($id)) { [decimal]$sales[$id][$i] } else { [decimal]$sales[$regime][$i] }
    $appliedPrice = $fixedWeight*[decimal]$lockedPrice[$i] + (1-$fixedWeight)*[decimal]$marketLinked[$regime][$i]
    $cycleAnchor = if ($i -in @(2,3,4,5)) { [decimal]1 } else { [decimal]0 }
    $termPrice = [decimal]$term[$regime][$i] + ($v[$regime+'Price'] - [decimal]$ranges[$regime+'Price'][1]) * ([decimal]$i / 9)
    $termPrice += ($v.Cycle - [decimal]0.50) * 65 * $cycleAnchor
    $appliedPrice += ($v[$regime+'Price'] - [decimal]$ranges[$regime+'Price'][1]) * ([decimal]$i / 9) * [decimal]0.84
    $appliedPrice += ($v.Cycle - [decimal]0.50) * 38 * $cycleAnchor
    if ($i -in @(2,3)) { $q += ($v.Cycle - [decimal]0.50) * 16 }
    $u = $q * $appliedPrice
    $m = [decimal]$mcArthur[$i]
    $c = [decimal]$cigar[$i]
    if ($id -eq 'E') { $m -= [decimal](@(0,2,4,6,7.5,7.5,7.5,7.5,7.5,7.5)[$i]) }
    $production = $m + $c
    if ($id -eq 'B' -and $i -in @(2,3)) { $production -= 2.5 }
    if ($id -eq 'C' -and $i -ge 5) { $production += [decimal]($i-4)*[decimal]0.38 }
    $production += ($v.LateOwn - [decimal]15.7) * ([decimal]([math]::Max(0,$i-5))/4)
    $poundsOwn = [decimal]([math]::Min([decimal]($q-3.2),$production))
    $inkPounds = [decimal]4.2
    if ($id -eq 'L') { $inkPounds = [decimal](@(0,3.6,2.0,.6,.4,.25,.2,.2,.2,.2)[$i]) }
    $poundsOther = $q - $poundsOwn - $inkPounds
    if ($poundsOther -lt 0) { $poundsOwn += $poundsOther; $poundsOther = 0 }
    $mine = [decimal]$mineUnit[$i] + ($v.MineCash-24) * [decimal]$i/9
    $purchaseBasis = [decimal]0.60 * $termPrice + [decimal]0.40 * $appliedPrice
    $costPurchase = $purchaseBasis * (1-$v.PurchaseDiscount)
    $reservation = [decimal]([math]::Max(0,$i-5)) * [decimal]1.25
    $costRoyalty = [decimal]0.095 * [decimal]([math]::Max([decimal]0,($appliedPrice-$mine))) * $poundsOwn
    $care = [decimal]45 + 27*$cycleAnchor + [decimal]([math]::Max(0,$i-6))*[decimal]3.6
    if ($id -eq 'E') { $care += 25 }
    $uca = $poundsOwn * $mine + $poundsOther * $costPurchase + $inkPounds * $purchaseBasis * [decimal]0.95 + $costRoyalty + $care + $q * [decimal]1.35
    $fuelKey = if ($id -in @('B','C','K')) { $id } else { 'A' }
    $fVol = [decimal]$fuelVol[$i]
    if ($id -eq 'K') { $fVol -= [decimal]$fuelUnitsLost[$i] }
    if ($id -eq 'C') { $fVol += [decimal]0.25 }
    $fPrice = [decimal]$fuelPrice[$fuelKey][$i]
    $fRev = $fVol*$fPrice
    $fSpread = $v.FuelSpread - [decimal]1.75 * $cycleAnchor
    if ($id -eq 'B') { $fSpread -= [decimal]2.2 }
    if ($id -eq 'C') { $fSpread += [decimal]3.0 }
    if ($id -eq 'K') { $fSpread -= [decimal]4.5 }
    $fCash = $fVol * ($fPrice - $fSpread - [decimal]2.45)
    $otherRev = [decimal](@(0,17,16,15,18.825,17,16,16,16,16.6)[$i])
    if ($id -eq 'B') { $otherRev -= 5 }
    $gSales = if ($id -eq 'J') { [decimal]$jSales[$i] } else { [decimal]0 }
    $otherRev += $gSales
    $gMargin = $gSales * [decimal]0.07
    $gInc = $gSales / 320 * ($v.PaducahNet-22.4)
    $pDa = [decimal]$prDa[$i]
    $uDa = $pDa - (32 + [decimal]$i)
    $corp = [decimal](@(0,235,228,215,220,217,215,213,208,210)[$i]) + ($v.CostAdmin-210)*[decimal]$i/9
    $prePCap = [decimal]$prCap[$i]
    $pCap = $prePCap + ($v.ParentCap - 255)*[decimal]$i/9
    if ($id -eq 'B') { $pCap -= [decimal]18 + [decimal]14 * $cycleAnchor }
    if ($id -eq 'C') { $pCap += [decimal]22 + 6*$i }
    if ($id -eq 'E') { $pCap -= [decimal]20 }
    if ($id -eq 'K') { $pCap += [decimal]18 }
    $wcr = [decimal]$wCore[$i]
    $wbr = [decimal]$wBuild[$i] + ($v.WestOrders-730)*[decimal]$i/9
    $wm = $v.WestMargin - [decimal](@(0,.012,.013,.014,.011,.009,.006,.004,.001,0)[$i])
    $buildMargin = [decimal]0.155
    if ($id -eq 'D') {
        $wbr = [decimal]$wBuildD[$i] + ($v.BuildD-2280)*[decimal]$i/9
        $buildMargin = [decimal]0.17
    }
    if ($id -eq 'F') {
        $wcr = [decimal]$wCoreF[$i]
        $wm -= [decimal]0.055 * $i/9
        $buildMargin = [decimal]0.15
    }
    $wD = [decimal]$wDa[$i]
    $wC = [decimal]$wCap[$i] + ($v.WestCap - 165)*[decimal]$i/9 + ($v.WestCoal-228)*[decimal](@(0,.25,.25,.25,.25,0,0,0,0,0)[$i])
    if ($id -eq 'D') { $wC += [decimal]36 + $wbr*[decimal]0.015; $wD += $wbr*[decimal]0.013 }
    if ($id -eq 'F') { $wC += [decimal]8 }
    if ($id -eq 'G') { $wcr=0; $wbr=0; $wD=0; $wC=0 }
    $we = $wcr * $wm + $wbr * $buildMargin
    $pRev = $u+$fRev+$otherRev
    $wRev = $wcr+$wbr
    $ink = $inkPounds / [decimal]4.2 * ($v.InkaiCash + ($termPrice - 85)*[decimal]1.3)
    $gleCap = if ($id -eq 'J') { [decimal]$jCapital[$i] } else { [decimal]0 }
    [pscustomobject][ordered]@{
        Volume=$q; Price=$appliedPrice; Term=$termPrice; Own=$poundsOwn; InkPounds=$inkPounds; Third=$poundsOther
        U=$u; Fuel=$fRev; FuelVel=$fVol; FuelPrice=$fPrice; OtherRevenue=$otherRev
        UCost=$uca; FCost=$fCash; UEBIT=$u-$uca-$uDa; FEBIT=$fRev-$fCash-($pDa-$uDa); Corporate=$corp-$gMargin
        WCore=$wcr; WBuild=$wbr; WEBITDA=$we; PDa=$pDa; WDa=$wD; PCap=$pCap; WCap=$wC
        TargetPWC=$pRev*($v.WC-[decimal]0.02*$cycleAnchor)+[decimal]([math]::Max(0,6-$i))*17
        TargetWWC=-[decimal]0.027*$wcr + [decimal]0.018*$wbr
        Ink=$ink; Reclaim=[decimal]24; Reserve=$poundsOwn*$reservation; GLECap=$gleCap; GLEIncome=$gInc; PRate=[decimal]$prDebtRate[$i]; WRate=[decimal]$wDebtRate[$i]
    }
}
function Get-Valuation([string]$id,[hashtable]$v,[decimal]$rate,[bool]$noNew,[bool]$freeze) {
    $growth = $v.TerminalGrowth
    if ($rate -le $growth) { throw "Discount rate $rate must exceed growth $growth for $id with r $r" }
    if ($id -eq 'H') {
        # One-year common waterfall, USDm, gross realizations by claimable asset.
        $assets = [decimal]420 + 920 + 1250 + 1550 + 80 + 70
        $claims = [decimal]850 + 580 + 300 + 420 + 700 + 450 + 1200
        $raw = ($assets-$claims)/(1+$rate)
        return [pscustomobject]@{ID=$id; Raw=$raw/$shares; Value=[decimal]0; PVFlows=0; PVTerm=0; Excess=0; TerminalCash=0; Return=0; InvestRate=0; Schedule=@(); VestLoss=0}
    }
    $pDebt = $parentDebt
    $wDebt = if ($id -eq 'G') { [decimal]0 } else { $westDebt }
    $wScale = if ($id -eq 'G') { [decimal]0 } else { [decimal]1 }
    $pPpe = $openingPrPPE; $pWC = $openingPrWC; $pOther = $openingPrOther
    $wPpe = $openingWestPPE*$wScale; $wWC=$openingWestWC*$wScale; $wOther=$openingWestOther*$wScale
    $pEquity = $openingParentIC - $pDebt
    $wEquity = $openingWestIC*$wScale - $wDebt
    $df = [decimal]1
    $inflationFactor = [decimal]1
    $pv = [decimal]0
    $distW = [decimal]350
    $flow = [System.Collections.Generic.List[object]]::new()
    $last = $null
    for ($i=0; $i -lt 10; $i++) {
        $o = Get-OperatingPeriod $id $i $v
        # Forward operating arrays are expressed at the 2026 purchasing power baseline.
        # P1's calendar bridge is already nominal. Subsequent periods add USD inflation.
        if ($i -gt 0) {
            $inflationFactor *= 1+$inflation
            foreach ($column in @('Price','Term','U','Fuel','FuelPrice','OtherRevenue','UCost','FCost','UEBIT','FEBIT','Corporate','WCore','WBuild','WEBITDA','PDa','WDa','PCap','WCap','TargetPWC','TargetWWC','Ink','Reclaim','Reserve','GLECap','GLEIncome')) {
                $o.$column = [decimal]$o.$column * $inflationFactor
            }
        }
        $pRev = $o.U + $o.Fuel + $o.OtherRevenue
        $wRev = $o.WCore+$o.WBuild
        $pEbit = $o.UEBIT+$o.FEBIT-$o.Corporate
        $wEbit = $o.WEBITDA-$o.WDa
        if ($freeze -and $i -ge 7) {
            $prior = $flow[6]
            $pEbit = $pRev*$prior.ParentMargin
            $o.PCap = $pRev*$prior.PCap/$prior.ParentRevenue
            $o.PDa = $pRev*$prior.PDa/$prior.ParentRevenue
            $o.TargetPWC = $pRev*$prior.PWC/$prior.ParentRevenue
            if ($wRev -gt 0) {
                $wEbit=$wRev*$prior.WestMargin
                $o.WCap=$wRev*$prior.WCap/$prior.WRevenue
                $o.WDa=$wRev*$prior.WDa/$prior.WRevenue
                $o.TargetWWC=$wRev*$prior.WWC/$prior.WRevenue
            }
        }
        $pInt = $pDebt*$o.PRate
        $wInt = $wDebt*$o.WRate
        $pTax = [decimal]([math]::Max([decimal]0,($pEbit-$pInt)*$v.Tax-[decimal]$prTaxBenefit[$i]))
        $wTax = [decimal]([math]::Max([decimal]0,($wEbit-$wInt)*$westTax-[decimal]$wTaxBenefit[$i]*$wScale))
        $pNI=$pEbit-$pInt-$pTax+$o.Ink+$o.GLEIncome
        $wNI=$wEbit-$wInt-$wTax
        $caseFlow=[decimal]0
        if ($i -eq 3 -and $id -ne 'I') { $caseFlow = -70 }
        if ($i -eq 4 -and $id -ne 'I') { $caseFlow = -20 }
        if ($i -eq 3 -and $id -eq 'I') { $caseFlow = $v.TaxClaim }
        if ($i -lt 3 -and $id -eq 'G') { $caseFlow += [decimal](@(45,65,30)[$i]) }
        $pRest = $o.Reclaim+$o.Reserve+$o.GLECap
        $pChange=$o.TargetPWC-$pWC
        $wChange=$o.TargetWWC-$wWC
        $pInvestment=$o.PCap-$o.PDa+$pChange+$pRest
        $wInvestment=$o.WCap-$o.WDa+$wChange
        $pBorrow=[decimal]0; $wBorrow=[decimal]0
        if (-not $noNew) { $pBorrow=$L*$pInvestment; $wBorrow=$L*$wInvestment }
        # Project and tax cash never creates borrowing capacity in the affected vehicle.
        $pF=$pNI-$pInvestment+$pBorrow-$caseFlow
        $wF=$wNI-$wInvestment+$wBorrow
        $pPpe+=$o.PCap-$o.PDa; $wPpe+=$o.WCap-$o.WDa
        $pOther+=$pRest; $pWC=$o.TargetPWC; $wWC=$o.TargetWWC
        $pDebt+=$pBorrow; $wDebt+=$wBorrow
        $pEquity+=$pNI-$pF-$caseFlow
        $wEquity+=$wNI-$wF
        $noa=$pPpe+$wPpe+$pWC+$wWC+$pOther+$wOther
        $debt=$pDebt+$wDebt
        $equity=$pEquity+$wEquity
        if ([math]::Abs($noa-$debt-$equity) -gt [decimal]0.000001) { throw "Unbalanced $id year $i" }
        $df = $df/(1+$rate)
        $pv+=($pF+$wF)*$df
        if ($wF -gt 0) { $distW += $wF / $wShare }
        $flow.Add([pscustomobject][ordered]@{
            ID=$id; P=$i+1; Volume=$o.Volume; ASP=$o.Price; Term=$o.Term; Own=$o.Own; InkPounds=$o.InkPounds; Third=$o.Third; Uranium=$o.U; Fuel=$o.Fuel; FuelUnits=$o.FuelVel; FuelPrice=$o.FuelPrice
            OtherSales=$o.OtherRevenue; ParentRevenue=$pRev; WCore=$o.WCore; WBuild=$o.WBuild; WRevenue=$wRev
            UraniumCashCost=$o.UCost; FuelCashCost=$o.FCost; UraniumEBIT=$o.UEBIT; FuelEBIT=$o.FEBIT; Corporate=$o.Corporate
            PEBIT=$pEbit; WEBIT=$wEbit; ParentMargin=$pEbit/$pRev; WestMargin=$(if ($wRev -gt 0) {$wEbit/$wRev} else {0})
            ParentInterest=$pInt; WestInterest=$wInt; ParentTax=$pTax; WestTax=$wTax; Inkai=$o.Ink; GLEIncome=$o.GLEIncome
            ParentNI=$pNI; WestNI=$wNI; NI=$pNI+$wNI; PDa=$o.PDa; WDa=$o.WDa; DA=$o.PDa+$o.WDa; PCap=$o.PCap; WCap=$o.WCap; Capex=$o.PCap+$o.WCap
            PWC=$pWC; WWC=$wWC; DeltaWC=$pChange+$wChange; Reserve=$o.Reserve; OtherInvestment=$pRest+$caseFlow; ParentCash=$pF; WestCash=$wF; OCF=$pF+$wF
            Borrow=$pBorrow+$wBorrow; NetI=$pInvestment+$wInvestment+$caseFlow; PNetI=$pInvestment; WNetI=$wInvestment; PPEDebit=$pPpe+$wPpe
            OtherNetOperating=$pOther+$wOther; NOA=$noa; Debt=$debt; Equity=$equity; DF=$df; PV=($pF+$wF)*$df
        })
        $last=$o
    }
    $end=$flow[9]
    $return = $v.TerminalReturn
    if ($id -in @('F','G')) { $return = [decimal]10.50/100 + ($v.TerminalReturn - [decimal]0.11)*[decimal]0.5 }
    if ($return -lt $rate) { $return=$rate }
    $pNopat = $end.PEBIT*(1+$growth)*(1-$v.Tax)+($end.Inkai+$end.GLEIncome)*(1+$growth)
    $wNopat = $end.WEBIT*(1+$growth)*(1-$westTax)
    $pIntTerm=$pDebt*$last.PRate
    $wIntTerm=$wDebt*$last.WRate
    $pNetTerm = $pNopat-$pIntTerm*(1-$v.Tax)
    $wNetTerm = $wNopat-$wIntTerm*(1-$westTax)
    $terminalNetI = ($pNopat+$wNopat)*$growth/$return
    $termBorrow = if ($noNew) { [decimal]0 } else { $L*$terminalNetI }
    $termFlow = $pNetTerm+$wNetTerm-$terminalNetI+$termBorrow
    $vestLoss=[decimal]0
    if ($id -eq 'D') {
        # Cash-share threshold is applied to total Westinghouse owner distributions.
        $dist = ($wNetTerm - $wNopat*$growth/$return * (1-$(if($noNew){0}else{$L}))) / $wShare
        $vestingDf = $df
        $remaining = [decimal]17500-$distW
        while ($remaining -gt 0 -and $dist -gt 0) {
            $vestingDf /= (1+$rate)
            if ($dist -ge $remaining) {
                $vestLoss = [decimal]0.20*$wShare*$vestingDf*($dist-$remaining+$dist*(1+$growth)/($rate-$growth))
                break
            }
            $remaining -= $dist
            $dist *= 1+$growth
        }
    }
    $pvTerm = $termFlow / ($rate-$growth) * $df
    $raw = ($pv+$pvTerm+$excess-$vestLoss)/$shares
    [pscustomobject][ordered]@{
        ID=$id; Raw=$raw; Value=[decimal]([math]::Max([decimal]0,$raw)); PVFlows=$pv; PVTerm=$pvTerm
        Excess=$excess; TerminalCash=$termFlow; Return=$return; InvestRate=$growth/$return; Schedule=$flow
        TerminalNI=$pNetTerm+$wNetTerm; TerminalNOPAT=$pNopat+$wNopat; TerminalNIvest=$terminalNetI; TerminalBorrow=$termBorrow
        VestLoss=$vestLoss
    }
}
function Get-Weighted([hashtable]$overrides) {
    $iv=Get-Inputs $overrides
    $weighted=[decimal]0
    foreach($id in $weights.Keys) { $weighted += [decimal]$weights[$id]*(Get-Valuation $id $iv $r $false $false).Value }
    $weighted
}
$known = [decimal]121
$known /= [decimal]1.1
$known /= [decimal]1.1
if ($known -ne 100 -or (([decimal]10*2+5)-3) -ne 22) { throw 'Known calculation failed' }
$prob=[decimal]0
foreach($p in $weights.Values) { $prob += [decimal]$p }
if ($prob -ne 1) { throw 'Probabilities do not sum to 1' }
$iv=Get-Inputs @{}
$schedule=[System.Collections.Generic.List[object]]::new()
$valuations=[System.Collections.Generic.List[object]]::new()
$total=[decimal]0
foreach($id in $weights.Keys) {
    $a=Get-Valuation $id $iv $r $false $false
    $lo=Get-Valuation $id $iv ($r-.01) $false $false
    $hi=Get-Valuation $id $iv ($r+.01) $false $false
    $no=Get-Valuation $id $iv $r $true $false
    $fr=Get-Valuation $id $iv $r $false $true
    $total+=[decimal]$weights[$id]*$a.Value
    foreach($row in $a.Schedule) { $schedule.Add($row) }
    $valuations.Add([pscustomobject][ordered]@{
      ID=$id; Name=$names[$id]; P=$weights[$id]; Value=$a.Value; Unfloored=$a.Raw; Minus100=$lo.Value; Plus100=$hi.Value
      NoBorrow=$no.Value; PreFade=$fr.Value; PVFlows=$a.PVFlows; PVTerminal=$a.PVTerm; Excess=$a.Excess; Government=$a.VestLoss
      TerminalNI=$a.TerminalNI; TerminalNOPAT=$a.TerminalNOPAT; TerminalInvest=$a.TerminalNIvest; TerminalBorrow=$a.TerminalBorrow
      TerminalOwnerCash=$a.TerminalCash; R=$a.Return; Reinvest=$a.InvestRate
    })
}
"r=$r g=$($iv.TerminalGrowth) L=$L shares=$shares excess=$excess opening debt=$($parentDebt+$westDebt) IC=$bookInvested stub=$stubFreeCash dividend=$dividend"
"Weighted per share $(F $total)"
"Historical operating return proxies FY25 $($historicalNopat25/(($historicalIc24+$historicalIc25)/2)) TTM $($historicalNopatTtm/(($historicalIc25+$historicalIc26)/2)); IC $historicalIc24 / $historicalIc25 / $historicalIc26; NOPAT $historicalNopat25 / $historicalNopatTtm"
$valuations | Select-Object ID,Value,Unfloored,Minus100,Plus100,NoBorrow,PreFade | Format-Table | Out-String | Write-Output
if($WriteFiles) {
    $schedule | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-annual.csv')
    $valuations | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-values.csv')
}
if($Screen) {
    $tests=foreach($key in $ranges.Keys) {
        $low=[decimal]$ranges[$key][0]
        $high=[decimal]$ranges[$key][2]
        $lowVal=Get-Weighted @{$key=$low}
        $highVal=Get-Weighted @{$key=$high}
        [pscustomobject]@{Key=$key; Low=$low; Base=$iv[$key]; High=$high; LowValue=$lowVal; HighValue=$highVal; Move=[math]::Abs($highVal-$lowVal)}
    }
    $sorted=$tests | Sort-Object Move -Descending
    $sorted | Format-Table | Out-String | Write-Output
    if($WriteFiles) { $sorted | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-range-screen.csv') }
}





