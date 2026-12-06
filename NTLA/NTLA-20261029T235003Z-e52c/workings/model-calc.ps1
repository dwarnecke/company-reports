$ErrorActionPreference = 'Stop'

# All amounts are USD millions except per-share values, patient starts and rates.
$r = [decimal]0.0918
$g = [decimal]0.03
$shares = [decimal]152.931
$researchExcess = [decimal]550.237
$ttmNormalizedOwnerBurn = [decimal]455.151
$catchupDays = [decimal]121
$p0Burn = $ttmNormalizedOwnerBurn * $catchupDays / [decimal]365
$valuationDateExcess = $researchExcess - $p0Burn
$debt = [decimal]75
$debtRate = [decimal]0.0996569
$interest = $debt * $debtRate
$taxRate = [decimal]0.21
$openingNol = [decimal]1671.3
$openingNwc = [decimal]-17.375
$openingPpe = [decimal]15.058
$openingDevelopmentLedger = [decimal]2792.959
$minimumOperatingCash = [decimal]100

$periods = @('P1','P2','P3','P4','P5','P6','P7','P8','P9','P10')
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')
$collaboration = @([decimal]30,[decimal]25,[decimal]20,[decimal]15,[decimal]10,[decimal]10,[decimal]10,[decimal]10,[decimal]10,[decimal]10)

function Get-PresentValue {
    param([decimal[]]$Flows, [decimal]$Rate, [decimal]$Terminal)
    $factor = [decimal]1
    $pv = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        $factor = $factor * ([decimal]1 + $Rate)
        $pv = $pv + ($Flows[$i] / $factor)
    }
    $pv = $pv + ($Terminal / $factor)
    return $pv
}

function Invoke-OperatingOutcome {
    param(
        [string]$Id,
        [decimal[]]$HaeStarts,
        [decimal[]]$AttrStarts,
        [decimal[]]$RdRatios,
        [decimal[]]$GaRatios,
        [decimal[]]$SbcRatios,
        [decimal[]]$CapexRatios,
        [decimal[]]$OtherRatios
    )

    $haeRevenue = @(); $attrRevenue = @(); $revenue = @(); $cogs = @()
    $rd = @(); $ga = @(); $sbc = @(); $da = @(); $ebit = @()
    $tax = @(); $netIncome = @(); $capex = @(); $nwc = @(); $deltaNwc = @()
    $otherReinvestment = @(); $ownerCash = @(); $netPpe = @(); $devLedger = @()
    $ownerFunding = @(); $investedCapital = @(); $nopat = @(); $nolBalance = @()

    $haePrice = [decimal]1.5
    $attrPrice = [decimal]0.9
    $previousNwc = $openingNwc
    $previousPpe = $openingPpe
    $previousDevelopment = $openingDevelopmentLedger
    $cumulativeFunding = [decimal]0
    $nol = $openingNol

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) { $haePrice = $haePrice * [decimal]1.02 }
        if ($i -gt 3) { $attrPrice = $attrPrice * [decimal]1.02 }

        $hr = $HaeStarts[$i] * $haePrice
        $ar = $AttrStarts[$i] * $attrPrice
        $rev = $collaboration[$i] + $hr + $ar
        $productRevenue = $hr + $ar
        $cg = $productRevenue * [decimal]0.12

        if ($i -lt 3) {
            $rde = @([decimal]270,[decimal]280,[decimal]290)[$i]
            $gae = @([decimal]130,[decimal]150,[decimal]170)[$i]
            $sbce = [decimal]65
            $dae = @([decimal]9,[decimal]12,[decimal]15)[$i]
            $cape = @([decimal]5,[decimal]8,[decimal]12)[$i]
            $oth = [decimal]0
        } else {
            $rde = $rev * $RdRatios[$i]
            $gae = $rev * $GaRatios[$i]
            $sbce = $rev * $SbcRatios[$i]
            $dae = $rev * [decimal]0.02
            $cape = $rev * $CapexRatios[$i]
            $oth = $rev * $OtherRatios[$i]

            # A newly approved non-HAE franchise cannot support a commercial company at the
            # mechanically tiny percentage expenses produced by its first launch-year revenue.
            # These absolute floors preserve late-stage evidence and launch infrastructure.
            if ($Id -eq 'O3' -and $i -eq 3) {
                $rde = [decimal]200; $gae = [decimal]100; $sbce = [decimal]30
                $dae = [decimal]10; $cape = [decimal]8
            }
            if ($Id -eq 'O3' -and $i -eq 4) {
                $rde = [decimal]200; $gae = [decimal]100; $sbce = [decimal]30
                $dae = [decimal]10
            }
        }

        $op = $rev - $cg - $rde - $gae - $sbce - $dae
        $pretax = $op - $interest

        if ($pretax -le 0) {
            $cashTax = [decimal]0
            $nol = $nol + (-$pretax)
        } elseif ($i -eq 9) {
            # Terminal-period normalization: no perpetual value is assigned to a finite NOL shield.
            $cashTax = $pretax * $taxRate
        } else {
            $usableNol = $pretax * [decimal]0.8
            if ($usableNol -gt $nol) { $usableNol = $nol }
            $cashTax = ($pretax - $usableNol) * $taxRate
            $nol = $nol - $usableNol
        }

        $ni = $pretax - $cashTax
        $currentNwc = $rev * [decimal]0.05
        $dNwc = $currentNwc - $previousNwc
        $afterTaxOperating = $op * ([decimal]1 - $taxRate)

        if ($i -eq 9) {
            $requiredNetReinvestment = $afterTaxOperating * $g / $r
            $oth = $requiredNetReinvestment - ($cape - $dae + $dNwc)
            if ($oth -lt 0) { $oth = [decimal]0 }
        }

        $ocf = $ni + $dae - $cape - $dNwc - $oth
        $ppe = $previousPpe + $cape - $dae
        if ($ppe -lt 0) { $ppe = [decimal]0 }
        $development = $previousDevelopment + $rde + $oth
        if ($ocf -lt 0) { $cumulativeFunding = $cumulativeFunding + (-$ocf) }
        $ic = $minimumOperatingCash + $currentNwc + $ppe + $development - $debt

        $haeRevenue += $hr; $attrRevenue += $ar; $revenue += $rev; $cogs += $cg
        $rd += $rde; $ga += $gae; $sbc += $sbce; $da += $dae; $ebit += $op
        $tax += $cashTax; $netIncome += $ni; $capex += $cape; $nwc += $currentNwc
        $deltaNwc += $dNwc; $otherReinvestment += $oth; $ownerCash += $ocf
        $netPpe += $ppe; $devLedger += $development; $ownerFunding += $cumulativeFunding
        $investedCapital += $ic; $nopat += $afterTaxOperating; $nolBalance += $nol

        $previousNwc = $currentNwc
        $previousPpe = $ppe
        $previousDevelopment = $development
    }

    $terminal = $ownerCash[9] * ([decimal]1 + $g) / ($r - $g)
    $operatingPv = Get-PresentValue -Flows $ownerCash -Rate $r -Terminal $terminal
    $equityUnfloored = $operatingPv + $valuationDateExcess
    $equityFloored = $equityUnfloored
    if ($equityFloored -lt 0) { $equityFloored = [decimal]0 }
    $perShare = $equityFloored / $shares

    $lowRate = $r - [decimal]0.01
    $highRate = $r + [decimal]0.01
    $terminalLow = $ownerCash[9] * ([decimal]1 + $g) / ($lowRate - $g)
    $terminalHigh = $ownerCash[9] * ([decimal]1 + $g) / ($highRate - $g)
    $lowEquity = (Get-PresentValue -Flows $ownerCash -Rate $lowRate -Terminal $terminalLow) + $valuationDateExcess
    $highEquity = (Get-PresentValue -Flows $ownerCash -Rate $highRate -Terminal $terminalHigh) + $valuationDateExcess
    if ($lowEquity -lt 0) { $lowEquity = [decimal]0 }
    if ($highEquity -lt 0) { $highEquity = [decimal]0 }

    $preFadeFlows = @()
    $p7Margin = $ownerCash[6] / $revenue[6]
    for ($i = 0; $i -lt 10; $i++) {
        if ($i -lt 7) { $preFadeFlows += $ownerCash[$i] }
        else { $preFadeFlows += ($revenue[$i] * $p7Margin) }
    }
    $preFadeTerminal = $preFadeFlows[9] * ([decimal]1 + $g) / ($r - $g)
    $preFadeEquity = (Get-PresentValue -Flows $preFadeFlows -Rate $r -Terminal $preFadeTerminal) + $valuationDateExcess
    if ($preFadeEquity -lt 0) { $preFadeEquity = [decimal]0 }

    return @{
        Id=$Id; HaeRevenue=$haeRevenue; AttrRevenue=$attrRevenue; Revenue=$revenue; Cogs=$cogs;
        Rd=$rd; Ga=$ga; Sbc=$sbc; Da=$da; Ebit=$ebit; Tax=$tax; NetIncome=$netIncome;
        Capex=$capex; Nwc=$nwc; DeltaNwc=$deltaNwc; Other=$otherReinvestment;
        OwnerCash=$ownerCash; NetPpe=$netPpe; Development=$devLedger; Funding=$ownerFunding;
        InvestedCapital=$investedCapital; Nopat=$nopat; Nol=$nolBalance; Terminal=$terminal;
        OperatingPv=$operatingPv; Unfloored=$equityUnfloored; PerShare=$perShare;
        LowPerShare=($lowEquity/$shares); HighPerShare=($highEquity/$shares);
        PreFadePerShare=($preFadeEquity/$shares); PreFadeMargin=$p7Margin
    }
}

$zeros = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$hae = @([decimal]60,[decimal]250,[decimal]450,[decimal]600,[decimal]650,[decimal]600,[decimal]550,[decimal]500,[decimal]450,[decimal]450)
$attrDual = @([decimal]0,[decimal]0,[decimal]0,[decimal]100,[decimal]350,[decimal]700,[decimal]1000,[decimal]1200,[decimal]1250,[decimal]1250)
$attrOnly = @([decimal]0,[decimal]0,[decimal]0,[decimal]100,[decimal]350,[decimal]700,[decimal]1000,[decimal]1200,[decimal]1250,[decimal]1250)

$rdO1 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.27,[decimal]0.27,[decimal]0.265,[decimal]0.26,[decimal]0.255,[decimal]0.25,[decimal]0.25)
$gaO1 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.23,[decimal]0.23,[decimal]0.225,[decimal]0.22,[decimal]0.22,[decimal]0.22,[decimal]0.22)
$sbcO1 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.05,[decimal]0.045,[decimal]0.04,[decimal]0.038,[decimal]0.035,[decimal]0.032,[decimal]0.03)
$capO1 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.04,[decimal]0.04,[decimal]0.038,[decimal]0.036,[decimal]0.034,[decimal]0.032,[decimal]0.03)
$otherO1 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0)

$rdO2 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.29,[decimal]0.28,[decimal]0.27,[decimal]0.26,[decimal]0.255,[decimal]0.25,[decimal]0.25)
$gaO2 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.26,[decimal]0.255,[decimal]0.25,[decimal]0.245,[decimal]0.24,[decimal]0.24,[decimal]0.24)
$sbcO2 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.05,[decimal]0.045,[decimal]0.04,[decimal]0.038,[decimal]0.035,[decimal]0.032,[decimal]0.03)
$capO2 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.04,[decimal]0.04,[decimal]0.038,[decimal]0.036,[decimal]0.034,[decimal]0.032,[decimal]0.03)
$otherO2 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0)

$rdO3 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.32,[decimal]0.31,[decimal]0.30,[decimal]0.295,[decimal]0.29,[decimal]0.285,[decimal]0.28)
$gaO3 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.24,[decimal]0.235,[decimal]0.23,[decimal]0.225,[decimal]0.22,[decimal]0.215,[decimal]0.21)
$sbcO3 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.05,[decimal]0.045,[decimal]0.04,[decimal]0.038,[decimal]0.035,[decimal]0.032,[decimal]0.03)
$capO3 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.04,[decimal]0.04,[decimal]0.038,[decimal]0.036,[decimal]0.034,[decimal]0.032,[decimal]0.03)
$otherO3 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0.10,[decimal]0)

$o1 = Invoke-OperatingOutcome -Id 'O1' -HaeStarts $hae -AttrStarts $attrDual -RdRatios $rdO1 -GaRatios $gaO1 -SbcRatios $sbcO1 -CapexRatios $capO1 -OtherRatios $otherO1
$o2 = Invoke-OperatingOutcome -Id 'O2' -HaeStarts $hae -AttrStarts $zeros -RdRatios $rdO2 -GaRatios $gaO2 -SbcRatios $sbcO2 -CapexRatios $capO2 -OtherRatios $otherO2
$o3 = Invoke-OperatingOutcome -Id 'O3' -HaeStarts $zeros -AttrStarts $attrOnly -RdRatios $rdO3 -GaRatios $gaO3 -SbcRatios $sbcO3 -CapexRatios $capO3 -OtherRatios $otherO3

function Invoke-DeclineOutcome {
    param([string]$Id, [decimal[]]$RevenueInput, [decimal[]]$RdInput, [decimal[]]$GaInput, [decimal[]]$SbcInput, [decimal[]]$DaInput, [decimal[]]$CapexInput, [int]$StopAfter)
    $revenue=@(); $ebit=@(); $tax=@(); $ni=@(); $da=@(); $capex=@(); $dnwc=@(); $other=@(); $ocf=@();
    $nwc=@(); $ppe=@(); $development=@(); $funding=@(); $ic=@(); $nopat=@();
    $prevNwc=$openingNwc; $prevPpe=$openingPpe; $prevDevelopment=$openingDevelopmentLedger; $cumFunding=[decimal]0
    for($i=0;$i -lt 10;$i++) {
        if($i -ge $StopAfter) {
            $rev=[decimal]0; $rde=[decimal]0; $gae=[decimal]0; $sbce=[decimal]0; $dae=[decimal]0; $cape=[decimal]0; $op=[decimal]0; $cashTax=[decimal]0; $net=[decimal]0; $currentNwc=[decimal]0; $changeNwc=[decimal]0; $flow=[decimal]0; $currentPpe=[decimal]0; $currentDevelopment=[decimal]0; $currentIc=[decimal]0
        } else {
            $rev=$RevenueInput[$i]; $rde=$RdInput[$i]; $gae=$GaInput[$i]; $sbce=$SbcInput[$i]; $dae=$DaInput[$i]; $cape=$CapexInput[$i]
            $op=$rev-$rde-$gae-$sbce-$dae
            $cashTax=[decimal]0
            $net=$op-$interest
            $currentNwc=$rev*[decimal]0.05
            $changeNwc=$currentNwc-$prevNwc
            $flow=$net+$dae-$cape-$changeNwc
            $currentPpe=$prevPpe+$cape-$dae; if($currentPpe -lt 0){$currentPpe=[decimal]0}
            $currentDevelopment=$prevDevelopment+$rde
            if($flow -lt 0){$cumFunding=$cumFunding+(-$flow)}
            $currentIc=$minimumOperatingCash+$currentNwc+$currentPpe+$currentDevelopment-$debt
        }
        $revenue+=$rev; $ebit+=$op; $tax+=$cashTax; $ni+=$net; $da+=$dae; $capex+=$cape; $dnwc+=$changeNwc; $other+=[decimal]0; $ocf+=$flow; $nwc+=$currentNwc; $ppe+=$currentPpe; $development+=$currentDevelopment; $funding+=$cumFunding; $ic+=$currentIc; $nopat+=($op*([decimal]1-$taxRate))
        $prevNwc=$currentNwc; $prevPpe=$currentPpe; $prevDevelopment=$currentDevelopment
    }
    $opv=Get-PresentValue -Flows $ocf -Rate $r -Terminal ([decimal]0)
    $unfloored=$opv+$valuationDateExcess; $floored=$unfloored; if($floored -lt 0){$floored=[decimal]0}
    $low=(Get-PresentValue -Flows $ocf -Rate ($r-[decimal]0.01) -Terminal ([decimal]0))+$valuationDateExcess; if($low -lt 0){$low=[decimal]0}
    $high=(Get-PresentValue -Flows $ocf -Rate ($r+[decimal]0.01) -Terminal ([decimal]0))+$valuationDateExcess; if($high -lt 0){$high=[decimal]0}
    return @{Id=$Id;Revenue=$revenue;Ebit=$ebit;Tax=$tax;NetIncome=$ni;Da=$da;Capex=$capex;DeltaNwc=$dnwc;Other=$other;OwnerCash=$ocf;Nwc=$nwc;NetPpe=$ppe;Development=$development;Funding=$funding;InvestedCapital=$ic;Nopat=$nopat;Terminal=[decimal]0;OperatingPv=$opv;Unfloored=$unfloored;PerShare=($floored/$shares);LowPerShare=($low/$shares);HighPerShare=($high/$shares)}
}

$declineRevenue=@([decimal]30,[decimal]25,[decimal]20,[decimal]15,[decimal]10,[decimal]10,[decimal]8,[decimal]8,[decimal]5,[decimal]5)
$declineRd=@([decimal]270,[decimal]220,[decimal]180,[decimal]140,[decimal]110,[decimal]90,[decimal]75,[decimal]65,[decimal]55,[decimal]50)
$declineGa=@([decimal]130,[decimal]110,[decimal]90,[decimal]75,[decimal]65,[decimal]60,[decimal]55,[decimal]50,[decimal]45,[decimal]40)
$declineSbc=@([decimal]65,[decimal]50,[decimal]40,[decimal]30,[decimal]25,[decimal]20,[decimal]15,[decimal]12,[decimal]10,[decimal]8)
$declineDa=@([decimal]9,[decimal]8,[decimal]7,[decimal]6,[decimal]5,[decimal]4,[decimal]4,[decimal]3,[decimal]3,[decimal]2)
$declineCap=@([decimal]5,[decimal]4,[decimal]3,[decimal]2,[decimal]2,[decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1)
$o5=Invoke-DeclineOutcome -Id 'O5' -RevenueInput $declineRevenue -RdInput $declineRd -GaInput $declineGa -SbcInput $declineSbc -DaInput $declineDa -CapexInput $declineCap -StopAfter 10

$creditRevenue=@([decimal]30,[decimal]15,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditRd=@([decimal]270,[decimal]150,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditGa=@([decimal]130,[decimal]90,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditSbc=@([decimal]65,[decimal]30,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditDa=@([decimal]9,[decimal]6,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$creditCap=@([decimal]5,[decimal]2,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$o6=Invoke-DeclineOutcome -Id 'O6' -RevenueInput $creditRevenue -RdInput $creditRd -GaInput $creditGa -SbcInput $creditSbc -DaInput $creditDa -CapexInput $creditCap -StopAfter 2

# O4: operating through a clean transfer at P2; $2.0bn operating-asset consideration less 5% costs,
# plus a $0.5bn regulatory CVR received at P4. The research excess-asset amount is added separately.
$o4Flows=@($o2.OwnerCash[0],($o2.OwnerCash[1]+[decimal]1900),[decimal]0,[decimal]500,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$o4Opv=Get-PresentValue -Flows $o4Flows -Rate $r -Terminal ([decimal]0)
$o4Unfloored=$o4Opv+$valuationDateExcess; $o4Floored=$o4Unfloored; if($o4Floored -lt 0){$o4Floored=[decimal]0}
$o4Low=(Get-PresentValue -Flows $o4Flows -Rate ($r-[decimal]0.01) -Terminal ([decimal]0))+$valuationDateExcess; if($o4Low -lt 0){$o4Low=[decimal]0}
$o4High=(Get-PresentValue -Flows $o4Flows -Rate ($r+[decimal]0.01) -Terminal ([decimal]0))+$valuationDateExcess; if($o4High -lt 0){$o4High=[decimal]0}
$o4=@{Id='O4';Revenue=@($o2.Revenue[0],$o2.Revenue[1],0,0,0,0,0,0,0,0);Ebit=@($o2.Ebit[0],$o2.Ebit[1],0,0,0,0,0,0,0,0);Tax=@($o2.Tax[0],$o2.Tax[1],0,0,0,0,0,0,0,0);NetIncome=@($o2.NetIncome[0],$o2.NetIncome[1],0,0,0,0,0,0,0,0);Da=@($o2.Da[0],$o2.Da[1],0,0,0,0,0,0,0,0);Capex=@($o2.Capex[0],$o2.Capex[1],0,0,0,0,0,0,0,0);DeltaNwc=@($o2.DeltaNwc[0],$o2.DeltaNwc[1],0,0,0,0,0,0,0,0);Other=@($o2.Other[0],$o2.Other[1],0,0,0,0,0,0,0,0);OwnerCash=$o4Flows;Nwc=@($o2.Nwc[0],$o2.Nwc[1],0,0,0,0,0,0,0,0);NetPpe=@($o2.NetPpe[0],$o2.NetPpe[1],0,0,0,0,0,0,0,0);Development=@($o2.Development[0],$o2.Development[1],0,0,0,0,0,0,0,0);Funding=@($o2.Funding[0],$o2.Funding[1],0,0,0,0,0,0,0,0);InvestedCapital=@($o2.InvestedCapital[0],$o2.InvestedCapital[1],0,0,0,0,0,0,0,0);Nopat=@($o2.Nopat[0],$o2.Nopat[1],0,0,0,0,0,0,0,0);Terminal=[decimal]0;OperatingPv=$o4Opv;Unfloored=$o4Unfloored;PerShare=($o4Floored/$shares);LowPerShare=($o4Low/$shares);HighPerShare=($o4High/$shares)}

function Write-Outcome {
    param([hashtable]$O)
    "OUTCOME $($O.Id)"
    "Period`tEnd`tRevenue`tHAE_rev`tATTR_rev`tEBIT`tTax`tNI_common`tD&A`tCapex`tDeltaNWC`tOther_reinv`tOwner_cash`tNWC`tNet_PPE`tDev_ledger`tOwner_funding`tInvested_capital`tPV_factor"
    $factor=[decimal]1
    for($i=0;$i -lt 10;$i++){
        $factor=$factor*([decimal]1+$r)
        $hae=[decimal]0; $attr=[decimal]0
        if($O.ContainsKey('HaeRevenue')){$hae=$O.HaeRevenue[$i]}
        if($O.ContainsKey('AttrRevenue')){$attr=$O.AttrRevenue[$i]}
        "{0}`t{1}`t{2:N3}`t{3:N3}`t{4:N3}`t{5:N3}`t{6:N3}`t{7:N3}`t{8:N3}`t{9:N3}`t{10:N3}`t{11:N3}`t{12:N3}`t{13:N3}`t{14:N3}`t{15:N3}`t{16:N3}`t{17:N3}`t{18:N6}" -f $periods[$i],$dates[$i],$O.Revenue[$i],$hae,$attr,$O.Ebit[$i],$O.Tax[$i],$O.NetIncome[$i],$O.Da[$i],$O.Capex[$i],$O.DeltaNwc[$i],$O.Other[$i],$O.OwnerCash[$i],$O.Nwc[$i],$O.NetPpe[$i],$O.Development[$i],$O.Funding[$i],$O.InvestedCapital[$i],([decimal]1/$factor)
    }
    "Terminal={0:N3}; OperatingPV={1:N3}; P0_excess={2:N3}; Unfloored_equity={3:N3}; PerShare={4:N4}; r-100bp={5:N4}; r+100bp={6:N4}" -f $O.Terminal,$O.OperatingPv,$valuationDateExcess,$O.Unfloored,$O.PerShare,$O.LowPerShare,$O.HighPerShare
    if($O.ContainsKey('PreFadePerShare')){
        $terminalNetReinvestment=$O.Capex[9]-$O.Da[9]+$O.DeltaNwc[9]+$O.Other[9]
        $reinvestmentRate=$terminalNetReinvestment/$O.Nopat[9]
        $newCapitalReturn=$g/$reinvestmentRate
        $balanceReturn=$O.Nopat[9]/$O.InvestedCapital[9]
        "P7_owner_cash_margin={0:P6}; PreFadePerShare={1:N4}; Terminal_reinvestment_rate={2:P6}; New_capital_return={3:P6}; Balance_sheet_ROIC={4:P6}; P10_growth={5:P6}" -f $O.PreFadeMargin,$O.PreFadePerShare,$reinvestmentRate,$newCapitalReturn,$balanceReturn,(($O.Revenue[9]/$O.Revenue[8])-[decimal]1)
    }
    ""
}

"GLOBAL"
"r={0:P6}; g={1:P6}; shares={2:N3}; debt_rate={3:P6}; annual_interest={4:N6}; research_excess={5:N3}; P0_burn={6:N6}; valuation_date_excess={7:N6}" -f $r,$g,$shares,$debtRate,$interest,$researchExcess,$p0Burn,$valuationDateExcess
Write-Outcome $o1
Write-Outcome $o2
Write-Outcome $o3
Write-Outcome $o4
Write-Outcome $o5
Write-Outcome $o6

$scenarioValue=([decimal]0.27*$o1.PerShare)+([decimal]0.32*$o2.PerShare)+([decimal]0.08*$o3.PerShare)+([decimal]0.12*$o4.PerShare)+([decimal]0.12*$o5.PerShare)+([decimal]0.09*$o6.PerShare)
"SCENARIO_VALUE={0:N6}" -f $scenarioValue
"PROBABILITY_SUM={0:N12}" -f ([decimal]0.27+[decimal]0.32+[decimal]0.08+[decimal]0.12+[decimal]0.12+[decimal]0.09)
