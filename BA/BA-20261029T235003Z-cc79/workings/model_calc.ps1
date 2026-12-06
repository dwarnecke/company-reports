$ErrorActionPreference = 'Stop'

function D([object]$x) { return [decimal]$x }
function F3([decimal]$x) { return $x.ToString('0.000') }
function F1([decimal]$x) { return $x.ToString('0.0') }

# Units are USD millions except per-share values, ratios and delivery indices.
$rate = D '0.0918'
$growth = D '0.03'
$shares = D '830.550'
# Research-stage excess assets at 2026-09-30 were $12,688m. The declared
# $87m preferred dividend was paid 2026-10-15, before the valuation date.
$excessAssets = D '12601'
$openingOperatingCash = D '8000'
$openingNwc = D '-1361'
$openingPpe = D '16685'
$openingOtherOperating = D '16470'
$debt = D '45920'
$bca0 = D '43053'
$bds0 = D '30434'
$bgs0 = D '21497'

$periodEnds = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function DecArray([string]$s) {
    $out = @()
    foreach ($v in ($s -split ',')) { $out += (D $v.Trim()) }
    return $out
}

$scenarios = @{
    'I' = @{
        Name='Integrated recovery'; Probability=D '0.30'; Interest=D '2400'; TargetRonic=D '0.105';
        Delivery=DecArray '110,124,139,149,155,159,162,164,166,168';
        BdsGrowth=DecArray '.07,.07,.06,.05,.05,.045,.04,.035,.03,.03'; BgsGrowth=DecArray '.05,.05,.045,.04,.04,.035,.03,.03,.03,.03';
        BcaMargin=DecArray '0,.02,.05,.07,.08,.085,.09,.09,.09,.09'; BdsMargin=DecArray '.035,.05,.06,.07,.075,.08,.08,.08,.08,.08'; BgsMargin=DecArray '.18,.18,.18,.175,.175,.17,.17,.17,.17,.17'; CorpMargin=DecArray '-.015,-.015,-.014,-.014,-.014,-.0135,-.0135,-.0135,-.0135,-.0135';
        TaxRate=DecArray '.05,.10,.15,.18,.20,.21,.21,.21,.21,.21'; DaRatio=DecArray '.027,.027,.026,.025,.024,.024,.024,.024,.024,.024'; CapexRatio=DecArray '.047,.045,.040,.035,.032,.031,.030,.030,.030,.030';
        WcEarly=DecArray '-2500,-3000,-3500,-2000,-1000,-500,0'; Reach=DecArray '1.5,1.0,.8,.5,.3,.2,.2,.2,.2,.2'; Catchup=DecArray '1.5,1.2,1.0,.8,.6,.5,.4,.4,.4,.4'; Ground=DecArray '0,0,0,0,0,0,0,0,0,0'; Cert=DecArray '1,1,1,1,1,1,1,1,1,1'
    };
    'C' = @{
        Name='Commercial-led recovery'; Probability=D '0.39'; Interest=D '2400'; TargetRonic=D '0.0918';
        Delivery=DecArray '108,121,133,141,146,150,153,155,157,159';
        BdsGrowth=DecArray '.05,.05,.04,.04,.035,.03,.03,.03,.03,.03'; BgsGrowth=DecArray '.045,.045,.04,.035,.035,.03,.03,.03,.03,.03';
        BcaMargin=DecArray '-.01,.01,.04,.06,.07,.075,.08,.08,.08,.08'; BdsMargin=DecArray '.01,.02,.03,.035,.04,.04,.04,.04,.04,.04'; BgsMargin=DecArray '.18,.18,.175,.17,.17,.165,.165,.165,.165,.165'; CorpMargin=DecArray '-.016,-.016,-.0155,-.015,-.015,-.015,-.015,-.015,-.015,-.015';
        TaxRate=DecArray '.05,.08,.12,.15,.18,.20,.21,.21,.21,.21'; DaRatio=DecArray '.027,.027,.026,.025,.024,.024,.024,.024,.024,.024'; CapexRatio=DecArray '.046,.043,.038,.034,.031,.030,.030,.030,.030,.030';
        WcEarly=DecArray '-3000,-2000,-2500,-1000,-500,0,200'; Reach=DecArray '1.8,1.4,1.0,.8,.6,.4,.3,.3,.3,.3'; Catchup=DecArray '2.5,2.2,2.0,1.8,1.6,1.5,1.5,1.5,1.5,1.5'; Ground=DecArray '0,0,0,0,0,0,0,0,0,0'; Cert=DecArray '1,1,1,1,1,1,1,1,1,1'
    };
    'D' = @{
        Name='Defense-led survival'; Probability=D '0.09'; Interest=D '2400'; TargetRonic=D '0.08';
        Delivery=DecArray '101,100,101,104,107,110,113,116,119,122';
        BdsGrowth=DecArray '.08,.08,.07,.06,.05,.045,.04,.035,.03,.03'; BgsGrowth=DecArray '.05,.05,.05,.045,.04,.04,.035,.03,.03,.03';
        BcaMargin=DecArray '-.03,-.04,-.03,-.02,-.01,0,.01,.02,.03,.04'; BdsMargin=DecArray '.04,.06,.07,.08,.085,.09,.09,.09,.09,.09'; BgsMargin=DecArray '.18,.18,.18,.175,.175,.17,.17,.17,.17,.17'; CorpMargin=DecArray '-.018,-.018,-.0175,-.017,-.017,-.0165,-.0165,-.016,-.016,-.016';
        TaxRate=DecArray '0,0,.05,.10,.15,.18,.20,.21,.21,.21'; DaRatio=DecArray '.027,.027,.027,.026,.025,.025,.025,.025,.025,.025'; CapexRatio=DecArray '.047,.045,.041,.037,.034,.032,.031,.030,.030,.030';
        WcEarly=DecArray '-1500,-500,500,500,0,-500,0'; Reach=DecArray '3,4,3,2.5,2,1.8,1.6,1.5,1.5,1.5'; Catchup=DecArray '1.5,1.2,1.0,.8,.6,.5,.4,.4,.4,.4'; Ground=DecArray '0,0,0,0,0,0,0,0,0,0'; Cert=DecArray '0,0,0,0,0,0,1,1,1,1'
    };
    'R' = @{
        Name='Industrial relapse'; Probability=D '0.18'; Interest=D '2600'; TargetRonic=D '0.06';
        Delivery=DecArray '93,87,84,85,86,87,88,89,90,91';
        BdsGrowth=DecArray '.02,.01,0,.01,.01,.02,.02,.02,.02,.02'; BgsGrowth=DecArray '0,-.01,0,.01,.01,.02,.02,.02,.02,.02';
        BcaMargin=DecArray '-.06,-.08,-.07,-.06,-.05,-.04,-.02,0,.005,.01'; BdsMargin=DecArray '.01,0,.01,.015,.02,.025,.03,.035,.04,.04'; BgsMargin=DecArray '.16,.155,.155,.155,.155,.155,.15,.15,.15,.15'; CorpMargin=DecArray '-.02,-.02,-.02,-.019,-.018,-.0175,-.017,-.016,-.015,-.015';
        TaxRate=DecArray '0,0,0,0,0,0,0,.05,.08,.10'; DaRatio=DecArray '.025,.025,.025,.024,.024,.024,.024,.024,.024,.024'; CapexRatio=DecArray '.045,.038,.033,.030,.030,.030,.030,.030,.030,.030';
        WcEarly=DecArray '-1500,1500,1500,1000,500,500,500'; Reach=DecArray '5,6,5,4,4,3.5,3,3,3,3'; Catchup=DecArray '4,5,4,3,3,2.5,2,2,2,2'; Ground=DecArray '0,1,1,0,0,0,0,0,0,0'; Cert=DecArray '0,0,0,0,0,0,0,0,0,0'
    }
}

function BuildScenario([string]$id, [hashtable]$s) {
    $rows = @()
    $priceIndex = D '1'
    $bds = $bds0
    $bgs = $bgs0
    $nwc = $openingNwc
    $ppe = $openingPpe
    $otherOp = $openingOtherOperating
    $previousRevenue = $bca0 + $bds0 + $bgs0
    $targetReinvestRate = $growth / $s.TargetRonic
    $pvFlows = D '0'
    $discount = D '1'
    for ($i=0; $i -lt 10; $i++) {
        $priceIndex = $priceIndex * (D '1.025')
        $bca = $bca0 * $s.Delivery[$i] / (D '100') * $priceIndex
        $bds = $bds * ((D '1') + $s.BdsGrowth[$i])
        $bgs = $bgs * ((D '1') + $s.BgsGrowth[$i])
        $revenue = $bca + $bds + $bgs
        $bcaOp = $bca * $s.BcaMargin[$i]
        $bdsOp = $bds * $s.BdsMargin[$i]
        $bgsOp = $bgs * $s.BgsMargin[$i]
        $corpOp = $revenue * $s.CorpMargin[$i]
        $opIncome = $bcaOp + $bdsOp + $bgsOp + $corpOp
        $pretax = $opIncome - $s.Interest
        if ($pretax -gt 0) { $tax = $pretax * $s.TaxRate[$i] } else { $tax = D '0' }
        $netShareholders = $pretax - $tax
        if ($i -eq 0) { $preferred = D '333' } else { $preferred = D '0' }
        $commonNi = $netShareholders - $preferred
        $da = $revenue * $s.DaRatio[$i]
        $capex = $revenue * $s.CapexRatio[$i]
        if ($i -lt 7) {
            $wc = $s.WcEarly[$i]
        } else {
            if ($commonNi -gt 0) { $targetNetReinvestment = $commonNi * $targetReinvestRate } else { $targetNetReinvestment = D '0' }
            $wc = $targetNetReinvestment - $capex + $da
            # Relapse remains outside the defense-survival branch: the P8-P9
            # supplier/inventory rebuild makes owner cash negative, before a
            # small P10 terminal cash flow resumes.
            if (($id -eq 'R') -and ($i -eq 7)) { $wc = $commonNi + $da - $capex - (D '-1500') }
            if (($id -eq 'R') -and ($i -eq 8)) { $wc = $commonNi + $da - $capex - (D '-800') }
        }
        $otherReinvestment = D '0'
        $netReinvestment = $capex - $da + $wc + $otherReinvestment
        $ownerCash = $commonNi + $da - $capex - $wc - $otherReinvestment
        $nwc = $nwc + $wc
        $ppe = $ppe + $capex - $da
        $investedCapital = $openingOperatingCash + $nwc + $ppe + $otherOp
        $operatingEquity = $investedCapital - $debt
        $discount = $discount * ((D '1') + $rate)
        $pv = $ownerCash / $discount
        $pvFlows += $pv
        $growthRate = ($revenue / $previousRevenue) - (D '1')
        $previousRevenue = $revenue
        $sbc = $revenue * (D '.005')
        $rows += @{
            T=$i+1; End=$periodEnds[$i]; Bca=$bca; Bds=$bds; Bgs=$bgs; Revenue=$revenue; RevenueGrowth=$growthRate;
            BcaMargin=$s.BcaMargin[$i]; BdsMargin=$s.BdsMargin[$i]; BgsMargin=$s.BgsMargin[$i]; CorpOp=$corpOp; OpIncome=$opIncome; OpMargin=$opIncome/$revenue;
            Interest=$s.Interest; Pretax=$pretax; Tax=$tax; CommonNi=$commonNi; Sbc=$sbc; Da=$da; Capex=$capex; Wc=$wc; OtherReinvestment=$otherReinvestment; NetReinvestment=$netReinvestment; OwnerCash=$ownerCash; OwnerMargin=$ownerCash/$revenue;
            Nwc=$nwc; Ppe=$ppe; OtherOp=$otherOp; OpCash=$openingOperatingCash; InvestedCapital=$investedCapital; Debt=$debt; OperatingEquity=$operatingEquity; Discount=$discount; Pv=$pv;
            DeliveryIndex=$s.Delivery[$i]; Cert=$s.Cert[$i]; Reach=$s.Reach[$i]; Catchup=$s.Catchup[$i]; Ground=$s.Ground[$i]
        }
    }
    $last = $rows[9]
    $terminalCash = $last.OwnerCash * ((D '1') + $growth)
    $terminalValue = $terminalCash / ($rate - $growth)
    $pvTerminal = $terminalValue / $last.Discount
    $equityValue = $pvFlows + $pvTerminal + $excessAssets
    $perShare = $equityValue / $shares
    $reinvestRate = $last.NetReinvestment / $last.CommonNi
    $formulaRonic = $growth / $reinvestRate
    $deltaNi = $rows[9].CommonNi - $rows[8].CommonNi
    $deltaIc = $rows[9].InvestedCapital - $rows[8].InvestedCapital
    if ($deltaIc -ne 0) { $bsRonic = $deltaNi / $deltaIc } else { $bsRonic = D '0' }
    return @{Rows=$rows; PvFlows=$pvFlows; TerminalValue=$terminalValue; PvTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare; ReinvestRate=$reinvestRate; FormulaRonic=$formulaRonic; BsRonic=$bsRonic}
}

function ValueAtRate([object[]]$rows, [decimal]$r) {
    $pv = D '0'; $df = D '1'
    foreach ($row in $rows) { $df = $df * ((D '1') + $r); $pv += $row.OwnerCash / $df }
    $tv = $rows[9].OwnerCash * ((D '1') + $growth) / ($r - $growth)
    return ($pv + $tv/$df + $excessAssets) / $shares
}

function PreFadeValue([object[]]$rows, [hashtable]$s) {
    # Periods 1-7 are unchanged. In periods 8-10 hold period-7 segment growth,
    # segment/corporate margins, tax, D&A/capex ratios and WC intensity.
    $pv=D '0'; $df=D '1'
    for($i=0;$i -lt 7;$i++){ $df=$df*((D '1')+$rate); $pv += $rows[$i].OwnerCash/$df }
    $bca=$rows[6].Bca; $bds=$rows[6].Bds; $bgs=$rows[6].Bgs
    $bcaGrowth=($rows[6].Bca/$rows[5].Bca)-(D '1')
    $bdsGrowth=($rows[6].Bds/$rows[5].Bds)-(D '1')
    $bgsGrowth=($rows[6].Bgs/$rows[5].Bgs)-(D '1')
    $revGrowthDollars=$rows[6].Revenue-$rows[5].Revenue
    if($revGrowthDollars -ne 0){$wcIntensity=$rows[6].Wc/$revGrowthDollars}else{$wcIntensity=D '0'}
    $previousRevenue=$rows[6].Revenue
    $lastOwner=D '0'
    for($i=7;$i -lt 10;$i++){
        $bca=$bca*((D '1')+$bcaGrowth); $bds=$bds*((D '1')+$bdsGrowth); $bgs=$bgs*((D '1')+$bgsGrowth)
        $revenue=$bca+$bds+$bgs
        $opIncome=$bca*$s.BcaMargin[6]+$bds*$s.BdsMargin[6]+$bgs*$s.BgsMargin[6]+$revenue*$s.CorpMargin[6]
        $pretax=$opIncome-$s.Interest
        if($pretax -gt 0){$tax=$pretax*$s.TaxRate[6]}else{$tax=D '0'}
        $commonNi=$pretax-$tax
        $da=$revenue*$s.DaRatio[6]; $capex=$revenue*$s.CapexRatio[6]
        $wc=($revenue-$previousRevenue)*$wcIntensity
        $lastOwner=$commonNi+$da-$capex-$wc
        $df=$df*((D '1')+$rate); $pv += $lastOwner/$df
        $previousRevenue=$revenue
    }
    $tv=$lastOwner*((D '1')+$growth)/($rate-$growth)
    return ($pv+$tv/$df+$excessAssets)/$shares
}

$results = @{}
foreach ($id in @('I','C','D','R')) { $results[$id] = BuildScenario $id $scenarios[$id] }

Write-Output 'HISTORY_RATIOS'
$hist = @(
    @('2021',62286,-4202,2144,980,7046,833),
    @('2022',66608,-4935,1979,1222,-3879,725),
    @('2023',77794,-2222,1861,1527,-4717,690),
    @('2024',66517,-11875,1836,2230,7627,407),
    @('2025',89463,1890,1953,2942,776,426)
)
Write-Output 'Year|Revenue|CommonNI|NI_margin|DA_ratio|Capex_ratio|WCinv_ratio|SBC_ratio|OwnerCash|OwnerMargin'
foreach ($h in $hist) {
    $rev=D $h[1]; $ni=D $h[2]; $da=D $h[3]; $cap=D $h[4]; $wc=D $h[5]; $sbc=D $h[6]; $ocf=$ni+$da-$cap-$wc
    Write-Output ($h[0]+'|'+(F1 $rev)+'|'+(F1 $ni)+'|'+(F3 ($ni/$rev))+'|'+(F3 ($da/$rev))+'|'+(F3 ($cap/$rev))+'|'+(F3 ($wc/$rev))+'|'+(F3 ($sbc/$rev))+'|'+(F1 $ocf)+'|'+(F3 ($ocf/$rev)))
}

foreach ($id in @('I','C','D','R')) {
    $s=$scenarios[$id]; $res=$results[$id]
    Write-Output ('SCENARIO '+$id+' '+$s.Name)
    Write-Output 'T|End|DelIdx|BCArev|BDSrev|BGSrev|Revenue|RevGrow|BCAm|BDSm|BGSm|OpIncome|OpMargin|Interest|Pretax|Tax|CommonNI|SBC|DA|Capex|WCinv|NetReinv|OwnerCash|OwnerMargin'
    foreach ($x in $res.Rows) {
        Write-Output (($x.T,$x.End,(F1 $x.DeliveryIndex),(F1 $x.Bca),(F1 $x.Bds),(F1 $x.Bgs),(F1 $x.Revenue),(F3 $x.RevenueGrowth),(F3 $x.BcaMargin),(F3 $x.BdsMargin),(F3 $x.BgsMargin),(F1 $x.OpIncome),(F3 $x.OpMargin),(F1 $x.Interest),(F1 $x.Pretax),(F1 $x.Tax),(F1 $x.CommonNi),(F1 $x.Sbc),(F1 $x.Da),(F1 $x.Capex),(F1 $x.Wc),(F1 $x.NetReinvestment),(F1 $x.OwnerCash),(F3 $x.OwnerMargin)) -join '|')
    }
    Write-Output 'BALANCE_SHEET'
    Write-Output 'T|End|OperatingCash|NWC|NetPPE|OtherOperating|InvestedCapital|Debt|OperatingEquity'
    foreach ($x in $res.Rows) { Write-Output (($x.T,$x.End,(F1 $x.OpCash),(F1 $x.Nwc),(F1 $x.Ppe),(F1 $x.OtherOp),(F1 $x.InvestedCapital),(F1 $x.Debt),(F1 $x.OperatingEquity)) -join '|') }
    Write-Output 'PARTITION_TEST_INPUTS'
    Write-Output 'T|End|Reset|777byP6|BCAmargin|ReachPct|GroundGT6mo|BDSmargin|CatchupPct|BGSmargin|OwnerCash'
    foreach ($x in $res.Rows) { Write-Output (($x.T,$x.End,'0',(F1 $x.Cert),(F3 $x.BcaMargin),(F1 $x.Reach),(F1 $x.Ground),(F3 $x.BdsMargin),(F1 $x.Catchup),(F3 $x.BgsMargin),(F1 $x.OwnerCash)) -join '|') }
    $ocf810=D '0'; $positive810=0; $dsEarnings=D '0'; $burden=D '0'
    for($j=7;$j -lt 10;$j++){
        $z=$res.Rows[$j]; $ocf810 += $z.OwnerCash; if($z.OwnerCash -gt 0){$positive810++}
        $dsEarnings += $z.Bds*$z.BdsMargin + $z.Bgs*$z.BgsMargin
        $bcaLoss=D '0'; if(($z.Bca*$z.BcaMargin) -lt 0){$bcaLoss=-($z.Bca*$z.BcaMargin)}
        $burden += $bcaLoss - $z.CorpOp + $z.Interest
    }
    Write-Output ('PARTITION_AGG|OwnerCashP8P10='+(F1 $ocf810)+'|PositiveYears='+$positive810+'|BDSplusBGSEarnings='+(F1 $dsEarnings)+'|BCAplusCorpPlusInterestBurden='+(F1 $burden))
    if($res.PerShare -gt 0){$reportedPerShare=$res.PerShare}else{$reportedPerShare=D '0'}
    $lowRate=ValueAtRate $res.Rows (D '.0818'); if($lowRate -lt 0){$lowRate=D '0'}
    $baseRate=ValueAtRate $res.Rows (D '.0918'); if($baseRate -lt 0){$baseRate=D '0'}
    $highRate=ValueAtRate $res.Rows (D '.1018'); if($highRate -lt 0){$highRate=D '0'}
    $preFade=PreFadeValue $res.Rows $s; if($preFade -lt 0){$preFadeReported=D '0'}else{$preFadeReported=$preFade}
    Write-Output ('VALUATION|PVflows='+(F1 $res.PvFlows)+'|TV='+(F1 $res.TerminalValue)+'|PVTV='+(F1 $res.PvTerminal)+'|Excess='+(F1 $excessAssets)+'|EquityUnfloored='+(F1 $res.EquityValue)+'|PerShareUnfloored='+(F3 $res.PerShare)+'|PerShareReported='+(F3 $reportedPerShare)+'|ReinvestRate='+(F3 $res.ReinvestRate)+'|FormulaRONIC='+(F3 $res.FormulaRonic)+'|BSRONIC='+(F3 $res.BsRonic)+'|PreFadeHeld='+(F3 $preFadeReported))
    Write-Output ('RATE_SENS|8.18%='+(F3 $lowRate)+'|9.18%='+(F3 $baseRate)+'|10.18%='+(F3 $highRate))
}

# Reset outcome B: the reset occurs at P2. Owners receive no pre-event distributions,
# fund the modeled operating shortfalls, and receive a zero common recovery.
$bOwner = DecArray '-5500,-7000,0,0,0,0,0,0,0,0'
$bDf=D '1'; $bPv=D '0'
for($i=0;$i -lt 10;$i++){ $bDf=$bDf*((D '1')+$rate); $bPv += $bOwner[$i]/$bDf }
Write-Output 'SCENARIO B Balance-sheet reset'
Write-Output 'T|End|Reset|OwnerFundingFlow|CommonRecovery'
for($i=0;$i -lt 10;$i++){ if($i -ge 1){$reset='1'}else{$reset='0'}; Write-Output (($($i+1),$periodEnds[$i],$reset,(F1 $bOwner[$i]),'0.0') -join '|') }
Write-Output ('VALUATION|Unfloored='+(F1 $bPv)+'|PerShareUnfloored='+(F3 ($bPv/$shares))+'|Floor=0.000')

$weighted = D '0'
foreach ($id in @('I','C','D','R')) { if($results[$id].PerShare -gt 0){$v=$results[$id].PerShare}else{$v=D '0'}; $weighted += $scenarios[$id].Probability * $v }
Write-Output ('WEIGHTED|I='+(F3 $results['I'].PerShare)+'|C='+(F3 $results['C'].PerShare)+'|D='+(F3 $results['D'].PerShare)+'|R=0.000|B=0.000|Total='+(F3 $weighted))
