$ErrorActionPreference = 'Stop'

# Independent CLX Stage 04 recomputation.
# Monetary values are USD millions; rates are decimals.

function DPow([decimal]$Base, [int]$Exponent) {
    $answer = [decimal]1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $answer *= $Base } }
    return $answer
}

function ThreePoint([decimal]$P1, [decimal]$P5, [decimal]$P10, [int]$T, [bool]$HoldPreFade = $false) {
    if ($HoldPreFade -and $T -gt 5) { return $P5 }
    if ($T -le 5) { return $P1 + ($P5 - $P1) * ($T - 1) / [decimal]4 }
    return $P5 + ($P10 - $P5) * ($T - 5) / [decimal]5
}

function Sum-Segment($Table) {
    return [decimal]$Table.HW + [decimal]$Table.HH + [decimal]$Table.LS + [decimal]$Table.IN
}

Write-Output 'KNOWN DECIMAL TEST'
Write-Output ('1.5 + 2.5 = {0}' -f ([decimal]1.5 + [decimal]2.5))

# Rate observations cited by the model.
$treasury10 = [decimal]0.0515
$erp = [decimal]0.0441
$r = $treasury10 + $erp
$shares = [decimal]121.555396
$excessAssets = [decimal]34

# Independently re-entered filing values.
$assets = [decimal]7832
$debt0 = [decimal]1175 + [decimal]1 + [decimal]3982
$operatingLiabilities = [decimal]1689 + [decimal]89 + [decimal]347 + [decimal]412 + [decimal]16
$ic0 = $assets - $excessAssets - $operatingLiabilities
$L = $debt0 / $ic0
$wc0 = [decimal]745 + [decimal]774 + [decimal]228 - [decimal]1689

$ttm = [pscustomobject]@{
    Revenue = [decimal]6720 + [decimal]1905 - [decimal]1429
    NetIncome = [decimal]587 + [decimal]170 - [decimal]80
    DA = [decimal]247 + [decimal]74 - [decimal]56
    Capex = [decimal]207 + [decimal]38 - [decimal]36
    WCInvestment = [decimal]-120 + [decimal]74 - [decimal]18
    SBC = [decimal]48 + [decimal]9 - [decimal]10
    NetBorrowing = [decimal]2565 + [decimal]89 - [decimal]214
}
$ttmOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WCInvestment - ([decimal]2104 + [decimal]476) + $ttm.NetBorrowing

Write-Output "`nBASELINE CHECKS"
Write-Output ("r={0}; debt={1}; IC={2}; L={3}; opening WC={4}" -f $r,$debt0,$ic0,$L,$wc0)
$ttm | Format-List | Out-String | Write-Output
Write-Output ("Acquisition-inclusive TTM owner cash={0}" -f $ttmOwnerCash)

$fy26 = @{ HW=[decimal]2697; HH=[decimal]1787; LS=[decimal]1123; IN=[decimal]1113 }
$q1 = @{ HW=[decimal]918; HH=[decimal]423; LS=[decimal]283; IN=[decimal]281 }

$cases = @(
    [pscustomobject]@{
        ID='O1'; Probability=[decimal]0.25; FY27=[decimal]7627.2; Abrupt=$false
        Organic=@{HW=[decimal]0.045;HH=[decimal]0.030;LS=[decimal]0.040;IN=[decimal]0.045}
        Drivers=@{
            HW=@{P0=[decimal]0.02;V0=[decimal]0.03;PE=[decimal]0.02;VE=[decimal]0.005}
            HH=@{P0=[decimal]0.02;V0=[decimal]0.01;PE=[decimal]0.02;VE=[decimal]0.005}
            LS=@{P0=[decimal]0.02;V0=[decimal]0.01;PE=[decimal]0.02;VE=[decimal]0.005}
            IN=@{P0=[decimal]0.03;V0=[decimal]0.01;PE=[decimal]0.02;VE=[decimal]0.005}
        }
        Gross=@([decimal]0.420,[decimal]0.445,[decimal]0.450); EBIT=@([decimal]0.155,[decimal]0.180,[decimal]0.185)
        DA=@([decimal]0.038,[decimal]0.033,[decimal]0.030); Capex=@([decimal]0.031,[decimal]0.030)
        WC=@([decimal]0.0125,[decimal]0.0140,[decimal]0.0150); Interest=@([decimal]0.0405,[decimal]0.0440,[decimal]0.0460)
        Integration=@([decimal]20,[decimal]10,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        G=[decimal]0.025; RONIC=[decimal]0.22; Tax=[decimal]0.23; NCI=[decimal]0.0015
    },
    [pscustomobject]@{
        ID='O2'; Probability=[decimal]0.45; FY27=[decimal]7593.6; Abrupt=$false
        Organic=@{HW=[decimal]0.035;HH=[decimal]0.025;LS=[decimal]0.035;IN=[decimal]0.050}
        Drivers=@{
            HW=@{P0=[decimal]0.02;V0=[decimal]0;PE=[decimal]0.02;VE=[decimal]0}
            HH=@{P0=[decimal]0.02;V0=[decimal]-0.005;PE=[decimal]0.02;VE=[decimal]0}
            LS=@{P0=[decimal]0.02;V0=[decimal]-0.0025;PE=[decimal]0.02;VE=[decimal]0}
            IN=@{P0=[decimal]0.025;V0=[decimal]0;PE=[decimal]0.02;VE=[decimal]0}
        }
        Gross=@([decimal]0.415,[decimal]0.435,[decimal]0.440); EBIT=@([decimal]0.148,[decimal]0.160,[decimal]0.165)
        DA=@([decimal]0.038,[decimal]0.034,[decimal]0.031); Capex=@([decimal]0.031,[decimal]0.030)
        WC=@([decimal]0.0150,[decimal]0.0165,[decimal]0.0175); Interest=@([decimal]0.0410,[decimal]0.0470,[decimal]0.0480)
        Integration=@([decimal]20,[decimal]10,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        G=[decimal]0.020; RONIC=[decimal]0.15; Tax=[decimal]0.23; NCI=[decimal]0.0015
    },
    [pscustomobject]@{
        ID='O3'; Probability=[decimal]0.18; FY27=[decimal]7492.8; Abrupt=$true
        Organic=@{HW=[decimal]0.025;HH=[decimal]0.005;LS=[decimal]0.015;IN=[decimal]0.040}
        Drivers=@{
            HW=@{P0=[decimal]0.015;V0=[decimal]-0.015;PE=[decimal]0;VE=[decimal]0}
            HH=@{P0=[decimal]0.020;V0=[decimal]-0.040;PE=[decimal]0;VE=[decimal]0}
            LS=@{P0=[decimal]0.015;V0=[decimal]-0.030;PE=[decimal]0;VE=[decimal]0}
            IN=@{P0=[decimal]0.020;V0=[decimal]-0.005;PE=[decimal]0;VE=[decimal]0}
        }
        Gross=@([decimal]0.400,[decimal]0.385,[decimal]0.380); EBIT=@([decimal]0.130,[decimal]0.130,[decimal]0.125)
        DA=@([decimal]0.039,[decimal]0.035,[decimal]0.032); Capex=@([decimal]0.030,[decimal]0.029)
        WC=@([decimal]0.010,[decimal]0.010,[decimal]0.010); Interest=@([decimal]0.044,[decimal]0.052,[decimal]0.055)
        Integration=@([decimal]25,[decimal]10,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        G=[decimal]0.005; RONIC=[decimal]0.10; Tax=[decimal]0.23; NCI=[decimal]0.0015
    },
    [pscustomobject]@{
        ID='O4'; Probability=[decimal]0.09; FY27=[decimal]7358.4; Abrupt=$true
        Organic=@{HW=[decimal]0.010;HH=[decimal]-0.020;LS=[decimal]-0.010;IN=[decimal]0.020}
        Drivers=@{
            HW=@{P0=[decimal]0.010;V0=[decimal]-0.034;PE=[decimal]0;VE=[decimal]0}
            HH=@{P0=[decimal]0.010;V0=[decimal]-0.020;PE=[decimal]0.010;VE=[decimal]-0.010}
            LS=@{P0=[decimal]0.010;V0=[decimal]-0.020;PE=[decimal]0.010;VE=[decimal]-0.010}
            IN=@{P0=[decimal]0.020;V0=[decimal]-0.010;PE=[decimal]0.010;VE=[decimal]-0.010}
        }
        Gross=@([decimal]0.385,[decimal]0.350,[decimal]0.370); EBIT=@([decimal]0.115,[decimal]0.105,[decimal]0.115)
        DA=@([decimal]0.040,[decimal]0.040,[decimal]0.035); Capex=@([decimal]0.030,[decimal]0.027)
        WC=@([decimal]0.025,[decimal]0.030,[decimal]0.030); Interest=@([decimal]0.050,[decimal]0.065,[decimal]0.070)
        Integration=@([decimal]40,[decimal]50,[decimal]40,[decimal]30,[decimal]20,[decimal]10,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        G=[decimal]0; RONIC=[decimal]0.07; Tax=[decimal]0.23; NCI=[decimal]0.0015
    }
)

function Build-Revenue($Case, [bool]$HoldPreFade = $false) {
    $fy = @{}
    $first = @{}
    [decimal]$organic = 0
    foreach ($s in @('HW','HH','LS','IN')) {
        $first[$s] = $fy26[$s] * (1 + $Case.Organic[$s])
        $organic += $first[$s]
    }
    $first.HW += $Case.FY27 - $organic
    $fy[1] = $first

    2..11 | ForEach-Object {
        $idx = $_; $step = $idx - 2; $current = @{}
        foreach ($s in @('HW','HH','LS','IN')) {
            $d = $Case.Drivers[$s]
            if ($Case.Abrupt) {
                $price = if ($HoldPreFade -or $step -le 3) { $d.P0 } else { $d.PE }
                $volume = if ($HoldPreFade -or $step -le 3) { $d.V0 } else { $d.VE }
            } else {
                $driverStep = if ($HoldPreFade -and $step -gt 3) { 3 } else { $step }
                $price = $d.P0 + ($d.PE - $d.P0) * $driverStep / [decimal]9
                $volume = $d.V0 + ($d.VE - $d.V0) * $driverStep / [decimal]9
            }
            $current[$s] = $fy[$idx-1][$s] * (1+$price) * (1+$volume)
        }
        $fy[$idx] = $current
    }

    $period = @{}
    $p1 = @{}
    foreach ($s in @('HW','HH','LS','IN')) {
        $p1[$s] = ($fy[1][$s]-$q1[$s])*[decimal]7.5/[decimal]9 + $fy[2][$s]*[decimal]4.5/[decimal]12
    }
    $period[1]=$p1
    2..10 | ForEach-Object {
        $t=$_; $p=@{}
        foreach ($s in @('HW','HH','LS','IN')) { $p[$s]=$fy[$t][$s]*[decimal]7.5/[decimal]12+$fy[$t+1][$s]*[decimal]4.5/[decimal]12 }
        $period[$t]=$p
    }
    return $period
}

function Recompute-Case(
    $Case,
    [decimal]$DiscountRate = $r,
    [decimal]$FundingShare = $L,
    [bool]$HoldPreFade = $false
) {
    if ($null -eq $Case.RONIC -or [decimal]$Case.RONIC -eq 0) {
        throw ("Missing/zero RONIC for {0}; value={1}" -f $Case.ID,$Case.RONIC)
    }
    $revenue = Build-Revenue $Case $HoldPreFade
    $rev10 = Sum-Segment $revenue[10]
    $ebit10 = ThreePoint $Case.EBIT[0] $Case.EBIT[1] $Case.EBIT[2] 10 $HoldPreFade
    $da10 = ThreePoint $Case.DA[0] $Case.DA[1] $Case.DA[2] 10 $HoldPreFade
    $wc10 = ThreePoint $Case.WC[0] $Case.WC[1] $Case.WC[2] 10 $HoldPreFade
    $rev11 = $rev10*(1+$Case.G)
    $nopat11 = $rev11*$ebit10*(1-$Case.Tax)
    $wcInvest11 = $rev11*$wc10-$rev10*$wc10
    if ($HoldPreFade) {
        $capex11=$rev11*$Case.Capex[1]
        $netInvest11=$capex11-$rev11*$da10+$wcInvest11
    } elseif ($Case.G -eq 0) {
        $netInvest11=[decimal]0
        $capex11=$rev11*$da10-$wcInvest11
    } else {
        $netInvest11=$nopat11*$Case.G/$Case.RONIC
        $capex11=$netInvest11+$rev11*$da10-$wcInvest11
    }
    $capex10Ratio=$capex11/$rev11

    [decimal]$debt=$debt0; [decimal]$ic=$ic0; [decimal]$wc=$wc0; [decimal]$pvExplicit=0
    $rows=@()
    foreach($t in 1..10) {
        $rev=Sum-Segment $revenue[$t]
        $gm=ThreePoint $Case.Gross[0] $Case.Gross[1] $Case.Gross[2] $t $HoldPreFade
        $em=ThreePoint $Case.EBIT[0] $Case.EBIT[1] $Case.EBIT[2] $t $HoldPreFade
        $dam=ThreePoint $Case.DA[0] $Case.DA[1] $Case.DA[2] $t $HoldPreFade
        $capm=ThreePoint $Case.Capex[0] $Case.Capex[1] $capex10Ratio $t $HoldPreFade
        $wcm=ThreePoint $Case.WC[0] $Case.WC[1] $Case.WC[2] $t $HoldPreFade
        $irm=ThreePoint $Case.Interest[0] $Case.Interest[1] $Case.Interest[2] $t $HoldPreFade
        $ebit=$rev*$em-$Case.Integration[$t-1]
        $interest=$debt*$irm
        $pretax=$ebit-$interest
        $tax=if($pretax -gt 0){$pretax*$Case.Tax}else{[decimal]0}
        $ni=$pretax-$tax-$rev*$Case.NCI
        $da=$rev*$dam; $capex=$rev*$capm; $wcEnd=$rev*$wcm; $wcInv=$wcEnd-$wc
        $netInv=$capex-$da+$wcInv
        $netBorrow=$FundingShare*$netInv
        $owner=$ni+$da-$capex-$wcInv+$netBorrow
        $debtEnd=$debt+$netBorrow; $icEnd=$ic+$netInv
        $pv=$owner/(DPow (1+$DiscountRate) $t); $pvExplicit+=$pv
        $rows += [pscustomobject]@{T=$t;Revenue=$rev;Owner=$owner;PV=$pv;Debt=$debtEnd;IC=$icEnd;NetInv=$netInv;NetBorrow=$netBorrow;NOPAT=$rev*$em*(1-$Case.Tax)}
        $debt=$debtEnd; $ic=$icEnd; $wc=$wcEnd
    }

    $last=$rows[-1]
    $ir11=ThreePoint $Case.Interest[0] $Case.Interest[1] $Case.Interest[2] 10 $HoldPreFade
    $interest11=$last.Debt*$ir11
    $ebit11=$rev11*$ebit10
    $ni11=($ebit11-$interest11)*(1-$Case.Tax)-$rev11*$Case.NCI
    $netBorrow11=$FundingShare*$netInvest11
    $owner11=$ni11+$rev11*$da10-$capex11-$wcInvest11+$netBorrow11

    # Published model: forces all of owner cash, including interest, to grow at g.
    $tvGordon=$owner11/($DiscountRate-$Case.G)
    $pvTvGordon=$tvGordon/(DPow (1+$DiscountRate) 10)
    $publishedEquity=$pvExplicit+$pvTvGordon+$excessAssets

    # Correct terminal value: operating/NCI/reinvestment cash grows at g, while
    # debt follows D[t]=D[t-1]+L*net investment[t].
    $core11=$nopat11-$rev11*$Case.NCI-(1-$FundingShare)*$netInvest11
    $pvCoreAt10=$core11/($DiscountRate-$Case.G)
    $afterTaxInterestRate=$ir11*(1-$Case.Tax)
    if ($Case.G -eq 0) {
        $pvInterestAt10=$afterTaxInterestRate*$last.Debt/$DiscountRate
    } else {
        $pvInterestAt10=$afterTaxInterestRate*($last.Debt/$DiscountRate+$netBorrow11/($DiscountRate*($DiscountRate-$Case.G)))
    }
    $tvExact=$pvCoreAt10-$pvInterestAt10
    $pvTvExact=$tvExact/(DPow (1+$DiscountRate) 10)
    $correctEquity=$pvExplicit+$pvTvExact+$excessAssets

    $wrongBsRonic=if($netInvest11-ne 0){($nopat11-$last.NOPAT)/$netInvest11}else{[decimal]0}
    $correctBsRonic=if($netInvest11-ne 0){($nopat11*(1+$Case.G)-$nopat11)/$netInvest11}else{[decimal]0}

    return [pscustomobject]@{
        ID=$Case.ID; Probability=$Case.Probability; Rows=$rows; PVExplicit=$pvExplicit
        PublishedTV=$tvGordon; ExactTV=$tvExact
        PublishedPerShare=$publishedEquity/$shares; CorrectPerShare=$correctEquity/$shares
        EffectPerShare=($correctEquity-$publishedEquity)/$shares
        WrongBsRonic=$wrongBsRonic; CorrectBsRonic=$correctBsRonic
        Debt10=$last.Debt; NetBorrow11=$netBorrow11; G=$Case.G
    }
}

$results=@(); foreach($case in $cases){$results+=Recompute-Case $case}
$o5=[decimal]0
[decimal]$weightedPublished=0;[decimal]$weightedCorrect=0;[decimal]$probability=0
foreach($x in $results){$weightedPublished+=$x.Probability*$x.PublishedPerShare;$weightedCorrect+=$x.Probability*$x.CorrectPerShare;$probability+=$x.Probability}
$probability += [decimal]0.03

Write-Output "`nINDEPENDENT RECOMPUTATION"
$results | Select-Object ID,PublishedPerShare,CorrectPerShare,EffectPerShare,Debt10,NetBorrow11,G,WrongBsRonic,CorrectBsRonic | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Probability={0}; modeled weighted={1}; corrected weighted={2}; effect={3}" -f $probability,$weightedPublished,$weightedCorrect,($weightedCorrect-$weightedPublished))

Write-Output "`nCORRECTED SENSITIVITIES"
$sensitivities=@()
foreach($case in $cases){
    $zero=Recompute-Case $case $r ([decimal]0) $false
    $low=Recompute-Case $case ($r-[decimal]0.01) $L $false
    $high=Recompute-Case $case ($r+[decimal]0.01) $L $false
    $preFade=Recompute-Case $case $r $L $true
    $sensitivities += [pscustomobject]@{
        ID=$case.ID
        ZeroNetBorrowing=$zero.CorrectPerShare
        RateMinus100=$low.CorrectPerShare
        RatePlus100=$high.CorrectPerShare
        PreFade=$preFade.CorrectPerShare
    }
}
$sensitivities | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "`nPER-OUTCOME RECONCILIATIONS"
foreach($x in $results){
    [decimal]$maxBridge=0;[decimal]$maxRoll=0;[decimal]$priorIC=$ic0
    foreach($row in $x.Rows){
        $roll=[math]::Abs([double](($priorIC+$row.NetInv)-$row.IC));if($roll -gt $maxRoll){$maxRoll=[decimal]$roll};$priorIC=$row.IC
        $expectedBorrow=$L*$row.NetInv;$borrow=[math]::Abs([double]($expectedBorrow-$row.NetBorrow));if($borrow -gt $maxBridge){$maxBridge=[decimal]$borrow}
    }
    Write-Output ("{0}: max financing identity error={1}; max IC roll error={2}; explicit PV={3}" -f $x.ID,$maxBridge,$maxRoll,$x.PVExplicit)
}

# Recovery check: even 100% of book assets cannot pay all liabilities and NCI.
$bookRecoveryCommon=[decimal]7832-[decimal]7711-[decimal]160
Write-Output ("`nO5 100% book-asset recovery less liabilities and NCI={0}; floored common value={1}" -f $bookRecoveryCommon,$o5)
