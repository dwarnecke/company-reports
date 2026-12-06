$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Refute-stage independent recomputation of the LAR outcome model.
# Units: US$ millions except tonnes, ratios and per-share amounts.
# All material arithmetic uses [decimal]. Inputs are restated from the filings
# and the model-stage assumption register rather than imported from 03-model-dcf.ps1.

$known = [decimal]1 / [decimal]8
if ($known -ne [decimal]0.125) { throw 'Decimal arithmetic test failed' }

$treasury = [decimal]0.0515
$erp = [decimal]0.0441
$r = $treasury + $erp
$g = [decimal]0.0200
$shares = [decimal]173.1
$excessAssets = [decimal]76.681
$latestDebt = [decimal]428.309 + ([decimal]357.570 * [decimal]0.448)
$openingIC = $latestDebt + [decimal]805.557 - $excessAssets
$L = $latestDebt / $openingIC
$openingParentDebt = [decimal]238.750
$openingS1Debt = [decimal]357.570 * [decimal]0.448
$s1Equity = [decimal]0.448
$s1Funding = [decimal]0.49
$ppgEquity = [decimal]0.33
$openingS1Nwc = ([decimal]398.514 - [decimal]59.505) * $s1Equity

$probability = [ordered]@{ O1=[decimal]0.18; O2=[decimal]0.27; O3=[decimal]0.14; O4=[decimal]0.13; O5=[decimal]0.18; O6=[decimal]0.08; O7=[decimal]0.02 }
$oldValue = [ordered]@{
    O1=[decimal]'2.4633045269252694186051016085'; O2=[decimal]'3.6325777532822505730602048724'
    O3=[decimal]'6.5480273931858255454917126077'; O4=[decimal]'5.4055821539637460424635101826'
    O5=[decimal]'9.48991129898244795834583108'; O6=[decimal]0; O7=[decimal]0
}

$price = [decimal[]]@(16800,15800,15500,0,0,0,0,0,0,0)
for ($i=3; $i -lt 10; $i++) { $price[$i] = $price[$i-1] * ([decimal]1+$g) }
$nwcRatio = [decimal[]]@(0.48,0.47,0.46,0.45,0.45,0.45,0.45,0.45,0.45,0.45)
$s1TaxRate = [decimal[]]@(0.40,0.375,0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35)
$projectDebtRate = [decimal[]]@(0.055,0.055,0.060,0.060,0.060,0.060,0.0715,0.0715,0.0715,0.0715)
$parentDebtRate = [decimal[]]@(0.03447,0.040,0.040,0.040,0.040,0.040,0.0715,0.0715,0.0715,0.0715)
$parentOverhead = [decimal[]]@(21,0,0,0,0,0,0,0,0,0)
$sbc = [decimal[]]@(17.6,16.5,15.5,0,0,0,0,0,0,0)
for ($i=1; $i -lt 10; $i++) { $parentOverhead[$i] = $parentOverhead[$i-1]*([decimal]1+$g) }
for ($i=3; $i -lt 10; $i++) { $sbc[$i] = $sbc[$i-1]*([decimal]1+$g) }

function Get-Volumes([string]$id) {
    switch ($id) {
        O1 { return @{S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,0,0,0,0,0,0,0,0,0); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$false} }
        O2 { return @{S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,2,8,10,10,10,10,10,10,10); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$true} }
        O3 { return @{S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,0,0,10,25,40,45,45,45,45); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$false} }
        O4 { return @{S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,0,0,0,0,0,0,0,0,0); PPG=@(0,0,0,0,0,10,30,45,50,50); Module=$false} }
        O5 { return @{S1=@(39,40,40,40,40,40,40,40,40,40); S2=@(0,0,0,10,25,40,45,45,45,45); PPG=@(0,0,0,0,0,10,30,45,50,50); Module=$false} }
        O6 { return @{S1=@(36,30,25,28,28,28,28,28,28,28); S2=@(0,0,0,0,0,0,0,0,0,0); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$false} }
        O7 { return @{S1=@(32,15,0,0,0,0,0,0,0,0); S2=@(0,0,0,0,0,0,0,0,0,0); PPG=@(0,0,0,0,0,0,0,0,0,0); Module=$false} }
    }
}

function Get-InitialCapex([string]$id,[int]$i) {
    $module=[decimal[]]@(16.556708,55.189027,38.632318,0,0,0,0,0,0,0)
    $full=[decimal[]]@(24.835062,99.340248,173.845434,149.010372,49.670124,0,0,0,0,0)
    $ppg=[decimal[]]@(10.89,25.41,54.45,90.75,90.75,54.45,36.30,0,0,0)
    $s2=[decimal]0; $pg=[decimal]0
    if ($id -eq 'O2') { $s2=$module[$i] }
    if ($id -eq 'O3' -or $id -eq 'O5') { $s2=$full[$i] }
    if ($id -eq 'O4' -or $id -eq 'O5') { $pg=$ppg[$i] }
    return @{S2=$s2; PPG=$pg}
}

function Get-DF([decimal]$rate,[int]$n) {
    $f=[decimal]1
    for ($j=1; $j -le $n; $j++) { $f *= ([decimal]1+$rate) }
    return $f
}

function Get-GrowingAnnuityFactor([decimal]$rate,[decimal]$growth,[int]$n) {
    $ratio=([decimal]1+$growth)/([decimal]1+$rate)
    $power=[decimal]1
    for ($j=1; $j -le $n; $j++) { $power *= $ratio }
    return ([decimal]1-$power)/($rate-$growth)
}

function Invoke-Recompute([string]$id,[ValidateSet('Original','NOPAT')]$fadeMode,[bool]$finiteLife,[bool]$correctPpgSustain=$false) {
    $vol=Get-Volumes $id
    $s1Debt=$openingS1Debt; $s2Debt=[decimal]0; $ppgDebt=[decimal]0; $parentDebt=$openingParentDebt
    $ic=$openingIC; $s1Nwc=$openingS1Nwc; $s2Nwc=[decimal]0; $ppgNwc=[decimal]0
    $rows=@(); $maxBridgeError=[decimal]0; $maxBalanceError=[decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $p=$price[$i]
        if ($id -eq 'O6') { $p *= [decimal]0.90 }
        if ($id -eq 'O7') { $p *= [decimal]0.85 }
        $v1=[decimal]$vol.S1[$i]; $v2=[decimal]$vol.S2[$i]; $vp=[decimal]$vol.PPG[$i]
        $rev1=$v1*[decimal]1000*$p/[decimal]1000000*$s1Equity
        $rev2=$v2*[decimal]1000*$p/[decimal]1000000*$s1Equity
        $revp=$vp*[decimal]1000*$p/[decimal]1000000*$ppgEquity
        $revenue=$rev1+$rev2+$revp

        $inflator=[decimal]1
        for ($j=1; $j -le $i; $j++) { $inflator *= ([decimal]1+$g) }
        $c1=[decimal]6800*$inflator
        if ($id -eq 'O6') { $c1=([decimal[]]@(7500,8500,9500,9000,9180,9363.6,9550.872,9741.88944,9936.7272288,10135.461773376))[$i] }
        if ($id -eq 'O7') { $c1=([decimal[]]@(8500,11000,0,0,0,0,0,0,0,0))[$i] }
        $c2=[decimal]5500*$inflator; $cp=[decimal]5344*$inflator
        $op1=$v1*[decimal]1000*$c1/[decimal]1000000*$s1Equity
        $op2=$v2*[decimal]1000*$c2/[decimal]1000000*$s1Equity
        $opp=$vp*[decimal]1000*$cp/[decimal]1000000*$ppgEquity

        $da1=if($v1-gt0){[decimal]64*$s1Equity}else{[decimal]0}
        if($id-eq'O6'-and$i-ge2){$da1=[decimal]20}
        if($id-eq'O7'){$da1=if($i-eq0){[decimal]24}elseif($i-eq1){[decimal]10}else{[decimal]0}}
        $fullDa2=if($vol.Module){([decimal]50*([decimal]10/[decimal]45))*$s1Equity}else{[decimal]50*$s1Equity}
        $fullV2=if($vol.Module){[decimal]10}else{[decimal]45}
        $da2=if($v2-gt0){$fullDa2*($v2/$fullV2)}else{[decimal]0}
        $dap=if($vp-gt0){[decimal]55*$ppgEquity*($vp/[decimal]50)}else{[decimal]0}
        $daParent=if($id-eq'O7'-and$i-ge2){[decimal]0}else{[decimal]0.35}
        $da=$da1+$da2+$dap+$daParent

        $int1=$s1Debt*$projectDebtRate[$i]
        $int2=if($v2-gt0){$s2Debt*$projectDebtRate[$i]}else{[decimal]0}
        $intp=if($vp-gt0){$ppgDebt*$projectDebtRate[$i]}else{[decimal]0}
        $capInt2=if($v2-le0){$s2Debt*$projectDebtRate[$i]}else{[decimal]0}
        $capIntp=if($vp-le0){$ppgDebt*$projectDebtRate[$i]}else{[decimal]0}
        $parentInt=$parentDebt*$parentDebtRate[$i]
        $pretax1=$rev1-$op1-$da1-$int1; $pretax2=$rev2-$op2-$da2-$int2; $pretaxp=$revp-$opp-$dap-$intp
        $tax1=if($pretax1-gt0){$pretax1*$s1TaxRate[$i]}else{[decimal]0}
        $tax2=if($pretax2-gt0){$pretax2*[decimal]0.25}else{[decimal]0}
        $taxp=if($pretaxp-gt0){$pretaxp*[decimal]0.25}else{[decimal]0}
        $cashOh=if($id-eq'O7'-and$i-ge2){[decimal]0}else{$parentOverhead[$i]}
        $sbcNow=if($id-eq'O7'-and$i-ge2){[decimal]0}else{$sbc[$i]}
        $ni=($pretax1-$tax1)+($pretax2-$tax2)+($pretaxp-$taxp)-$cashOh-$sbcNow-$parentInt

        # NOPAT: operating profit after operating tax, before all financing costs.
        $ebit1=$rev1-$op1-$da1; $ebit2=$rev2-$op2-$da2; $ebitp=$revp-$opp-$dap
        $operatingTax1=if($ebit1-gt0){$ebit1*$s1TaxRate[$i]}else{[decimal]0}
        $operatingTax2=if($ebit2-gt0){$ebit2*[decimal]0.25}else{[decimal]0}
        $operatingTaxP=if($ebitp-gt0){$ebitp*[decimal]0.25}else{[decimal]0}
        $nopat1=$ebit1-$operatingTax1
        $nopat2=$ebit2-$operatingTax2
        $nopatp=$ebitp-$operatingTaxP
        $nopat=$nopat1+$nopat2+$nopatp-$cashOh-$sbcNow-$daParent

        $targetNwc1=$rev1*$nwcRatio[$i]; $targetNwc2=$rev2*$nwcRatio[$i]; $targetNwcp=$revp*$nwcRatio[$i]
        $wc1=$targetNwc1-$s1Nwc; $wc2=$targetNwc2-$s2Nwc; $wcp=$targetNwcp-$ppgNwc; $wc=$wc1+$wc2+$wcp
        $initial=Get-InitialCapex $id $i
        $cap1=if($v1-gt0){[decimal]23.7*$s1Funding}else{[decimal]0}
        if($id-eq'O6'){$cap1=[decimal]18*$s1Funding}
        if($id-eq'O7'){$cap1=if($i-eq0){[decimal]6}elseif($i-eq1){[decimal]2}else{[decimal]0}}
        $cap2=[decimal]$initial.S2
        if($v2-gt0){if($vol.Module){$cap2+=([decimal]378/[decimal]40)*([decimal]10/[decimal]45)*$s1Funding*($v2/[decimal]10)}else{$cap2+=([decimal]378/[decimal]40)*$s1Funding*($v2/[decimal]45)}}
        $capp=[decimal]$initial.PPG
        if($vp-gt0){
            # Latest MD&A: $324/t gross PPG sustaining capex. The model had used
            # $0.350m gross in total by mixing Stage 1 opex with full-project AISC.
            $grossPpgSustain=if($correctPpgSustain){[decimal]324*[decimal]50000/[decimal]1000000}else{[decimal]0.350}
            $capp+=($grossPpgSustain*$ppgEquity)*($vp/[decimal]50)
        }
        $capParent=if($id-eq'O7'-and$i-ge2){[decimal]0}else{[decimal]0.5}
        $other=$capInt2+$capIntp; $baseCapex=$cap1+$cap2+$capp+$capParent; $capex=$baseCapex

        if($i-ge8-and$id-ne'O7'-and$ni-gt0){
            $required=if($fadeMode-eq'Original'){$ni*$g/($r*([decimal]1-$L))}else{$nopat*$g/$r}
            $terminalCapex=$da+$required-$wc-$other
            if($terminalCapex-lt0){$terminalCapex=[decimal]0}
            $capex=if($i-eq8){($baseCapex+$terminalCapex)/[decimal]2}else{$terminalCapex}
            $extra=$capex-$baseCapex; $active=$rev1+$rev2+$revp
            if($active-gt0){$cap1+=$extra*($rev1/$active);$cap2+=$extra*($rev2/$active);$capp+=$extra*($revp/$active)}else{$capParent+=$extra}
        }

        $inv1=$cap1-$da1+$wc1; $inv2=$cap2-$da2+$wc2+$capInt2; $invp=$capp-$dap+$wcp+$capIntp; $invParent=$capParent-$daParent
        $netInv=$inv1+$inv2+$invp+$invParent
        $nb1=$L*$inv1; $nb2=$L*$inv2; $nbp=$L*$invp; $nbParent=$L*$invParent
        if($i-eq0-and$id-ne'O7'){$nbParent-=[decimal]58.750}
        if($id-eq'O7'){$nb1=[decimal]0;$nb2=[decimal]0;$nbp=[decimal]0;$nbParent=if($i-eq0){[decimal]-58.750}else{[decimal]0}}
        $nb=$nb1+$nb2+$nbp+$nbParent
        $owner=$ni+$da-$capex-$wc-$other+$nb
        if($id-eq'O7'){$owner=[decimal]0}
        $bridgeCheck=$ni-$netInv+$nb
        if($id-eq'O7'){$bridgeCheck=[decimal]0}
        $bridgeError=[math]::Abs($owner-$bridgeCheck)
        if($bridgeError-gt$maxBridgeError){$maxBridgeError=$bridgeError}

        $openingDebt=$s1Debt+$s2Debt+$ppgDebt+$parentDebt
        $s1Debt+=$nb1;$s2Debt+=$nb2;$ppgDebt+=$nbp;$parentDebt+=$nbParent
        if($s1Debt-lt0){$s1Debt=[decimal]0};if($s2Debt-lt0){$s2Debt=[decimal]0};if($ppgDebt-lt0){$ppgDebt=[decimal]0};if($parentDebt-lt0){$parentDebt=[decimal]0}
        $endingDebt=$s1Debt+$s2Debt+$ppgDebt+$parentDebt
        $ic+=$netInv; $operatingEquity=$ic-$endingDebt
        $balanceError=[math]::Abs($ic-($endingDebt+$operatingEquity))
        if($balanceError-gt$maxBalanceError){$maxBalanceError=$balanceError}
        $s1Nwc=$targetNwc1;$s2Nwc=$targetNwc2;$ppgNwc=$targetNwcp
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;Rev1=$rev1;Rev2=$rev2;RevP=$revp;NI=$ni;NOPAT=$nopat;NOPAT1=$nopat1;NOPAT2=$nopat2;NOPATP=$nopatp;DA=$da;Capex=$capex;WC=$wc;NWC=$targetNwc1+$targetNwc2+$targetNwcp;Other=$other;NetInvestment=$netInv;NetBorrowing=$nb;OwnerCash=$owner;EndingDebt=$endingDebt;InvestedCapital=$ic;ParentNI=-$cashOh-$sbcNow-$parentInt;ProjectNI1=$pretax1-$tax1;ProjectNI2=$pretax2-$tax2;ProjectNIP=$pretaxp-$taxp;Debt1=$s1Debt;Debt2=$s2Debt;DebtP=$ppgDebt;DebtParent=$parentDebt}
    }

    $pvExplicit=[decimal]0
    foreach($row in $rows){if($id-eq'O7'-and$row.Period-gt2){continue};$pvExplicit+=$row.OwnerCash/(Get-DF $r $row.Period)}
    $last=$rows[-1];$terminalOwner=[decimal]0;$tv=[decimal]0;$terminalNopat=[decimal]0;$terminalNetInv=[decimal]0;$terminalRonic=[decimal]0
    if($id-ne'O7'-and$last.NI-gt0){
        $terminalNI=$last.NI*([decimal]1+$g)
        $terminalNopat=$last.NOPAT*([decimal]1+$g)
        $terminalNetInv=if($fadeMode-eq'Original'){$terminalNI*$g/($r*([decimal]1-$L))}else{$terminalNopat*$g/$r}
        $terminalNB=$L*$terminalNetInv
        $terminalOwner=$terminalNI-([decimal]1-$L)*$terminalNetInv
        $terminalRonic=if($terminalNetInv-ne0){$terminalNopat*$g/$terminalNetInv}else{[decimal]0}
        if(-not$finiteLife){$tv=$terminalOwner/($r-$g)}
        else {
            # Allocate parent costs and owner-funded reinvestment to active assets.
            # Stage 1 reserve cash flows: 24 payments after P10 through 2060.
            # Module: 31 payments (40 years from 2028); full Stage 2: 33 (to 2069).
            # PPG: 25 payments after P10 under the latest 30-year operating life,
            # with modeled first production in 2032 and last production in 2061.
            $revTotal=$last.Rev1+$last.Rev2+$last.RevP
            $positiveNopat=$last.NOPAT1+$last.NOPAT2+$last.NOPATP
            $parentNI11=$last.ParentNI*([decimal]1+$g)
            $ni1=$last.ProjectNI1*([decimal]1+$g)+$parentNI11*($last.Rev1/$revTotal)
            $ni2=$last.ProjectNI2*([decimal]1+$g)+$parentNI11*($last.Rev2/$revTotal)
            $nip=$last.ProjectNIP*([decimal]1+$g)+$parentNI11*($last.RevP/$revTotal)
            $inv1=if($positiveNopat-ne0){$terminalNetInv*($last.NOPAT1/$positiveNopat)}else{[decimal]0}
            $inv2=if($positiveNopat-ne0){$terminalNetInv*($last.NOPAT2/$positiveNopat)}else{[decimal]0}
            $invp=if($positiveNopat-ne0){$terminalNetInv*($last.NOPATP/$positiveNopat)}else{[decimal]0}
            $cash1=$ni1-([decimal]1-$L)*$inv1
            $cash2=$ni2-([decimal]1-$L)*$inv2
            $cashp=$nip-([decimal]1-$L)*$invp
            $n2=if($vol.Module){31}else{33}
            if($last.Rev1-gt0){$tv+=$cash1*(Get-GrowingAnnuityFactor $r $g 24)}
            if($last.Rev2-gt0){$tv+=$cash2*(Get-GrowingAnnuityFactor $r $g $n2)}
            if($last.RevP-gt0){$tv+=$cashp*(Get-GrowingAnnuityFactor $r $g 25)}
        }
    }
    $pvTerminal=$tv/(Get-DF $r 10)
    $assetAddition=if($id-eq'O7'){[decimal]0}else{$excessAssets}
    $unfloored=$pvExplicit+$pvTerminal+$assetAddition
    $equity=if($unfloored-gt0){$unfloored}else{[decimal]0}
    return [pscustomobject]@{ID=$id;Rows=$rows;PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;Unfloored=$unfloored;Value=$equity/$shares;TerminalOwnerCash=$terminalOwner;TerminalNOPAT=$terminalNopat;TerminalNetInvestment=$terminalNetInv;TerminalRONIC=$terminalRonic;MaxBridgeError=$maxBridgeError;MaxBalanceError=$maxBalanceError}
}

$results=@()
foreach($id in $probability.Keys){
    $original=Invoke-Recompute $id Original $false $false
    $nopatPerpetual=Invoke-Recompute $id NOPAT $false $false
    $finite=Invoke-Recompute $id NOPAT $true $false
    $corrected=Invoke-Recompute $id NOPAT $true $true
    $results += [pscustomobject]@{ID=$id;Modeled=$oldValue[$id];OriginalRecompute=$original.Value;NOPATPerpetual=$nopatPerpetual.Value;FiniteLife=$finite.Value;Corrected=$corrected.Value;R1Effect=$nopatPerpetual.Value-$original.Value;R2Effect=$finite.Value-$nopatPerpetual.Value;R3Effect=$corrected.Value-$finite.Value;PVExplicitCorrected=$corrected.PVExplicit;PVTerminalCorrected=$corrected.PVTerminal;UnflooredCorrected=$corrected.Unfloored;TerminalNOPAT=$corrected.TerminalNOPAT;TerminalNetInvestment=$corrected.TerminalNetInvestment;TerminalRONIC=$corrected.TerminalRONIC;BridgeError=$corrected.MaxBridgeError;BalanceError=$corrected.MaxBalanceError}
}

$probSum=[decimal]0;$weightedOld=[decimal]0;$weightedOriginal=[decimal]0;$weightedNopat=[decimal]0;$weightedFinite=[decimal]0;$weightedCorrected=[decimal]0
foreach($x in $results){$p=$probability[$x.ID];$probSum+=$p;$weightedOld+=$p*$x.Modeled;$weightedOriginal+=$p*$x.OriginalRecompute;$weightedNopat+=$p*$x.NOPATPerpetual;$weightedFinite+=$p*$x.FiniteLife;$weightedCorrected+=$p*$x.Corrected}

# Recheck the research-stage trailing baseline from independently restated filing inputs.
$ttm=[ordered]@{
    Revenue=[decimal]0+[decimal]0-[decimal]0
    NetIncomeAttributableCommon=[decimal]-75.449+[decimal]23.268-[decimal]-75.711
    DA=[decimal]0.489+[decimal]0.260-[decimal]0.262
    Capex=[decimal]0.875+[decimal]0-[decimal]0.273
    WorkingCapitalInvestment=[decimal]1.270+[decimal]0.832-[decimal]4.980
}

# The model-stage "pre-fade" sensitivity changed only the terminal formula. This
# recomputation actually holds period-8 NI, D&A, capex and NWC/revenue ratios in
# periods 9 and 10 as well as the terminal year, as the label required.
$disclosedPreFade=[ordered]@{
    O1=[decimal]'2.8859656645766658699747141461';O2=[decimal]'4.3089258714233241283669938558'
    O3=[decimal]'8.104146783232827255068371092';O4=[decimal]'6.6848916055493106480058020162'
    O5=[decimal]'11.953910693429639959703309039'
}
$preFadeResults=@()
foreach($id in $disclosedPreFade.Keys){
    $base=Invoke-Recompute $id Original $false $false
    $pf=$base.Rows[7];$pv=[decimal]0
    foreach($row in $base.Rows[0..7]){$pv+=$row.OwnerCash/(Get-DF $r $row.Period)}
    $previousNwc=$pf.NWC
    foreach($idx in 8,9){
        $row=$base.Rows[$idx];$rev=$row.Revenue
        $ni=$rev*($pf.NI/$pf.Revenue);$da=$rev*($pf.DA/$pf.Revenue);$cap=$rev*($pf.Capex/$pf.Revenue)
        $targetNwc=$rev*($pf.NWC/$pf.Revenue);$wc=$targetNwc-$previousNwc;$netInv=$cap-$da+$wc;$nb=$L*$netInv
        $owner=$ni+$da-$cap-$wc+$nb;$pv+=$owner/(Get-DF $r ($idx+1));$previousNwc=$targetNwc
    }
    $rev11=$base.Rows[9].Revenue*([decimal]1+$g);$ni11=$rev11*($pf.NI/$pf.Revenue);$da11=$rev11*($pf.DA/$pf.Revenue);$cap11=$rev11*($pf.Capex/$pf.Revenue)
    $targetNwc11=$rev11*($pf.NWC/$pf.Revenue);$wc11=$targetNwc11-$previousNwc;$netInv11=$cap11-$da11+$wc11;$nb11=$L*$netInv11
    $owner11=$ni11+$da11-$cap11-$wc11+$nb11;$tv=$owner11/($r-$g)
    $trueValue=($pv+$tv/(Get-DF $r 10)+$excessAssets)/$shares
    $preFadeResults += [pscustomobject]@{ID=$id;Disclosed=$disclosedPreFade[$id];TrueHold=$trueValue;Difference=$trueValue-$disclosedPreFade[$id]}
}
$weightedPreFadeDifference=[decimal]0
foreach($x in $preFadeResults){$weightedPreFadeDifference+=$probability[$x.ID]*$x.Difference}

'CONSTANT AND BASELINE CHECKS'
[pscustomobject]@{DecimalTest=$known;Treasury=$treasury;ERP=$erp;R=$r;ProbabilitySum=$probSum;L=$L;TTMRevenue=$ttm.Revenue;TTMCommonNI=$ttm.NetIncomeAttributableCommon;TTMDA=$ttm.DA;TTMCapex=$ttm.Capex;TTMWCInvestment=$ttm.WorkingCapitalInvestment}
'OUTCOME RECOMPUTATION'
$results | Select-Object ID,Modeled,OriginalRecompute,NOPATPerpetual,FiniteLife,Corrected,R1Effect,R2Effect,R3Effect,PVExplicitCorrected,PVTerminalCorrected,UnflooredCorrected,TerminalNOPAT,TerminalNetInvestment,TerminalRONIC,BridgeError,BalanceError | Format-Table -AutoSize
'WEIGHTED RECOMPUTATION'
[pscustomobject]@{Modeled=$weightedOld;OriginalRecompute=$weightedOriginal;NOPATPerpetual=$weightedNopat;FiniteLife=$weightedFinite;Corrected=$weightedCorrected;R1Effect=$weightedNopat-$weightedOriginal;R2Effect=$weightedFinite-$weightedNopat;R3Effect=$weightedCorrected-$weightedFinite;TotalEffect=$weightedCorrected-$weightedOld}
'PRE-FADE SENSITIVITY LABEL CHECK'
$preFadeResults | Format-Table -AutoSize
"Weighted sensitivity difference: $weightedPreFadeDifference"
