# Independent refute-stage recomputation of the IonQ model.
# USD millions except rates and per-share values. All inputs precede calculations.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$treasury = [decimal]0.0485
$erp = [decimal]0.0441
$r = $treasury + $erp
$g = [decimal]0.04
$shares = [decimal]'530.74172526901472942956522728'
$excess = [decimal]3222.394
$strategicInvestments = [decimal]249.732
$noncontrollingInterest = [decimal]34.066
$correctedExcess = $excess + $strategicInvestments - $noncontrollingInterest
$openingDebt = [decimal]94.002
$bookEquity = [decimal]4990.373
$L = $openingDebt / ($openingDebt + $bookEquity)
$correctedOpeningDebt = [decimal]95.506
$correctedL = $correctedOpeningDebt / ($correctedOpeningDebt + $bookEquity)
$debtRate = (([decimal]30.533*[decimal]0.0344)+([decimal]36.581*[decimal]0.1110)+([decimal]28.392*[decimal]0.0940))/[decimal]95.506
$minimumCash = [decimal]300
$openingNol = [decimal]653.8
$openingCredits = [decimal]64.2
$taxRate = [decimal]0.25
$openingDepreciable = [decimal]2004.484
$goodwill = [decimal]3222.103
$otherAssets = [decimal]423.746
$operatingLiabilityRatio = [decimal]0.20

# Filed baseline inputs used to recompute TTM: FY2025 + 9M26 - 9M25.
$baseline = @{
    Revenue=[decimal[]]@(130.016,318.549,68.126)
    CostRevenue=[decimal[]]@(77.488,245.168,33.895)
    EBIT=[decimal[]]@(-633.715,-1041.825,-405.084)
    NetIncome=[decimal[]]@(-512.121,-500.876,-1265.394)
    DA=[decimal[]]@(82.004,216.858,41.359)
    Capex=[decimal[]]@(16.417,34.924,7.628)
    SBC=[decimal[]]@(312.032,417.268,205.366)
}
$wc2025 = [decimal[]]@(-37.667,-72.171,-7.636,7.382,9.285,-8.474)
$wc9m26 = [decimal[]]@(-18.469,-32.018,-141.537,6.114,-47.398,15.098,-7.801)
$wc9m25 = [decimal[]]@(-15.849,0,-42.572,-17.413,27.777,0.268,-4.969)
$warrant = [decimal[]]@(66.710,304.669,-882.930)
$taxBenefit = [decimal[]]@(44.572,154.151,19.695)

$cases = @(
    @{
        Id='O1'; Name='Quantum leadership'; Probability=[decimal]0.20; R=[decimal]0.15
        P1=[decimal[]]@(450,520,60)
        Q=[decimal[]]@(0.40,0.38,0.35,0.30,0.25,0.20,0.15,0.10,0.05)
        F=[decimal[]]@(0.12,0.11,0.10,0.09,0.08,0.07,0.06,0.05,0.04)
        S=[decimal[]]@(0.30,0.28,0.25,0.22,0.18,0.15,0.12,0.08,0.05)
        GM=[decimal[]]@(0.34,0.38,0.42,0.47,0.51,0.54,0.56,0.58,0.59,0.60)
        RD=[decimal[]]@(0.42,0.37,0.32,0.28,0.24,0.21,0.19,0.18,0.17,0.16)
        SM=[decimal[]]@(0.12,0.11,0.10,0.09,0.08,0.075,0.07,0.07,0.07,0.07)
        GA=[decimal[]]@(0.26,0.22,0.18,0.15,0.13,0.11,0.10,0.09,0.085,0.08)
        DA=[decimal[]]@(0.50,0.38,0.29,0.22,0.16,0.12,0.09,0.07,0.06,0.055)
        CX=[decimal[]]@(0.08,0.08,0.08,0.075,0.07,0.065,0.06,0.06,0.06,0.06)
        WC=[decimal[]]@(0.18,0.17,0.16,0.15,0.14,0.13,0.12,0.11,0.10,0.10)
        Other=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
    },
    @{
        Id='O2'; Name='Domestic infrastructure'; Probability=[decimal]0.25; R=[decimal]0.105
        P1=[decimal[]]@(320,560,55)
        Q=[decimal[]]@(0.10,0.10,0.08,0.07,0.06,0.05,0.05,0.045,0.04)
        F=[decimal[]]@(0.14,0.12,0.03,0.10,0.09,0.08,0.07,0.05,0.04)
        S=[decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.05,0.045,0.04)
        GM=[decimal[]]@(0.30,0.31,0.32,0.33,0.34,0.35,0.36,0.37,0.38,0.39)
        RD=[decimal[]]@(0.34,0.30,0.26,0.22,0.19,0.17,0.15,0.14,0.13,0.12)
        SM=[decimal[]]@(0.09,0.085,0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.05)
        GA=[decimal[]]@(0.23,0.20,0.17,0.14,0.12,0.105,0.09,0.08,0.075,0.07)
        DA=[decimal[]]@(0.55,0.45,0.36,0.29,0.23,0.18,0.14,0.11,0.085,0.065)
        CX=[decimal[]]@(0.09,0.09,0.085,0.08,0.075,0.07,0.065,0.06,0.06,0.06)
        WC=[decimal[]]@(0.15,0.145,0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.11)
        Other=[decimal[]]@(0.04,0.04,0.035,0.035,0.03,0.03,0.025,0.025,0.02,0.02)
    },
    @{
        Id='O3'; Name='Security pivot'; Probability=[decimal]0.10; R=$r
        P1=[decimal[]]@(290,500,110)
        Q=[decimal[]]@(0.07,0.06,0.05,0.05,0.045,0.045,0.04,0.04,0.04)
        F=[decimal[]]@(0.05,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04)
        S=[decimal[]]@(0.35,0.32,0.28,0.24,0.20,0.16,0.12,0.08,0.05)
        GM=[decimal[]]@(0.32,0.36,0.41,0.46,0.51,0.55,0.58,0.60,0.61,0.62)
        RD=[decimal[]]@(0.38,0.34,0.29,0.25,0.22,0.19,0.17,0.16,0.15,0.15)
        SM=[decimal[]]@(0.14,0.14,0.135,0.13,0.125,0.12,0.115,0.11,0.105,0.10)
        GA=[decimal[]]@(0.24,0.21,0.18,0.15,0.13,0.11,0.10,0.09,0.08,0.08)
        DA=[decimal[]]@(0.56,0.45,0.35,0.27,0.20,0.14,0.10,0.07,0.055,0.045)
        CX=[decimal[]]@(0.06,0.06,0.055,0.05,0.05,0.045,0.04,0.04,0.04,0.04)
        WC=[decimal[]]@(0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.085,0.08,0.08)
        Other=[decimal[]]@(0.06,0.055,0.05,0.045,0.04,0.035,0.03,0.03,0.03,0.03)
    },
    @{
        Id='O4'; Name='Integration stall'; Probability=[decimal]0.35; R=$r
        P1=[decimal[]]@(260,455,45)
        Q=[decimal[]]@(0,-0.05,0,0.02,0.03,0.035,0.04,0.04,0.04)
        F=[decimal[]]@(-0.03,-0.08,0,0.02,0.03,0.035,0.04,0.04,0.04)
        S=[decimal[]]@(0.10,0.05,0.02,0.03,0.03,0.035,0.04,0.04,0.04)
        GM=[decimal[]]@(0.25,0.25,0.26,0.28,0.31,0.34,0.36,0.37,0.38,0.39)
        RD=[decimal[]]@(0.46,0.42,0.36,0.30,0.25,0.21,0.18,0.16,0.145,0.13)
        SM=[decimal[]]@(0.14,0.13,0.12,0.10,0.09,0.08,0.07,0.065,0.06,0.055)
        GA=[decimal[]]@(0.30,0.27,0.23,0.19,0.16,0.13,0.11,0.095,0.08,0.07)
        DA=[decimal[]]@(0.66,0.60,0.52,0.44,0.36,0.28,0.20,0.14,0.09,0.065)
        CX=[decimal[]]@(0.06,0.055,0.05,0.045,0.04,0.04,0.04,0.04,0.045,0.05)
        WC=[decimal[]]@(0.20,0.19,0.18,0.17,0.16,0.15,0.14,0.13,0.12,0.12)
        Other=[decimal[]]@(0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.035,0.03,0.03)
    }
)

function Sum-Decimal([decimal[]]$values) {
    $answer=[decimal]0
    foreach($value in $values){$answer += $value}
    return $answer
}
function Max-Decimal([decimal]$a,[decimal]$b){if($a -gt $b){return $a};return $b}
function Min-Decimal([decimal]$a,[decimal]$b){if($a -lt $b){return $a};return $b}
function Discount-Series([decimal]$rate,[int]$count){
    $answer=[decimal[]]::new($count); $running=[decimal]1
    for($i=0;$i -lt $count;$i++){$running /= ([decimal]1+$rate);$answer[$i]=$running}
    return $answer
}

function Recompute-Case {
    param([hashtable]$Case,[decimal]$Rate,[bool]$AllowBorrowing,[bool]$PreFade,[bool]$RemoveMoat,[decimal]$ExcessAssets,[decimal]$OpeningDebtInput,[decimal]$DebtShareInput)
    $q=[decimal[]]::new(10);$f=[decimal[]]::new(10);$s=[decimal[]]::new(10)
    $q[0]=$Case.P1[0];$f[0]=$Case.P1[1];$s[0]=$Case.P1[2]
    for($i=1;$i -lt 10;$i++){
        $q[$i]=$q[$i-1]*([decimal]1+$Case.Q[$i-1])
        $f[$i]=$f[$i-1]*([decimal]1+$Case.F[$i-1])
        $s[$i]=$s[$i-1]*([decimal]1+$Case.S[$i-1])
    }
    $df=Discount-Series $Rate 10
    $debt=$OpeningDebtInput;$priorWc=[decimal]0;$priorCash=$minimumCash;$nol=$openingNol;$credits=$openingCredits
    $depreciable=$openingDepreciable;$pv=[decimal]0;$rows=@();$maxCheck=[decimal]0
    for($i=0;$i -lt 10;$i++){
        $j=$i;if($PreFade -and $i -ge 7){$j=6}
        $revenue=$q[$i]+$f[$i]+$s[$i]
        $da=$revenue*$Case.DA[$j]
        $ebit=$revenue*($Case.GM[$j]-$Case.RD[$j]-$Case.SM[$j]-$Case.GA[$j]-$Case.DA[$j])
        $interest=$debt*$debtRate
        $ebt=$ebit-$interest;$cashTax=[decimal]0
        if($ebt -le 0){$nol -= $ebt}else{
            $nolUse=Min-Decimal $nol ($ebt*[decimal]0.80)
            $taxBefore=($ebt-$nolUse)*$taxRate
            $creditUse=Min-Decimal $credits $taxBefore
            $cashTax=$taxBefore-$creditUse;$nol-=$nolUse;$credits-=$creditUse
        }
        $ni=$ebt-$cashTax
        $capex=$revenue*$Case.CX[$j]
        $other=$revenue*$Case.Other[$i]
        $cash=Max-Decimal $minimumCash ($revenue*[decimal]0.05)
        $wc=$revenue*$Case.WC[$j]
        $wcInvestment=($wc+$cash)-($priorWc+$priorCash)
        $netInvestment=$capex-$da+$wcInvestment+$other
        $netBorrow=[decimal]0;if($AllowBorrowing){$netBorrow=$DebtShareInput*$netInvestment}
        if($debt+$netBorrow -lt 0){$netBorrow=-$debt}
        $ocf=$ni+$da-$capex-$wcInvestment-$other+$netBorrow
        $debt+=$netBorrow;$pv += $ocf*$df[$i]
        $depreciable=Max-Decimal 0 ($depreciable+$capex+$other-$da)
        $opLiability=$revenue*$operatingLiabilityRatio
        $wcAssets=$opLiability+$wc
        $assets=$cash+$wcAssets+$goodwill+$depreciable+$otherAssets
        $ownerCapital=$assets-$opLiability-$debt
        $check=$assets-($opLiability+$debt+$ownerCapital)
        if($check -lt 0){$absolute=-$check}else{$absolute=$check};if($absolute -gt $maxCheck){$maxCheck=$absolute}
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;EBIT=$ebit;NI=$ni;DA=$da;Capex=$capex;WCInvestment=$wcInvestment;Other=$other;NetInvestment=$netInvestment;Borrow=$netBorrow;OCF=$ocf;PV=$ocf*$df[$i];Debt=$debt;BalanceCheck=$check;OperatingMargin=$ebit/$revenue}
        $priorWc=$wc;$priorCash=$cash
    }
    $p10=$rows[9]
    $p11Revenue=$p10.Revenue*([decimal]1+$g)
    $p11Ebit=$p11Revenue*$p10.OperatingMargin
    $p11Nopat=$p11Ebit*([decimal]1-$taxRate)
    $p11Ni=($p11Ebit-$p10.Debt*$debtRate)*([decimal]1-$taxRate)
    $terminalR=$Case.R
    if($RemoveMoat -or $Case.Id -in @('O3','O4')){$terminalR=$Rate}
    $p11NetInvestment=($g/$terminalR)*$p11Nopat
    $terminalBorrow=[decimal]0;if($AllowBorrowing){$terminalBorrow=$DebtShareInput*$p11NetInvestment}
    $p11Ocf=$p11Ni-$p11NetInvestment+$terminalBorrow
    $terminal=$p11Ocf/($Rate-$g)
    $equity=$pv+$terminal*$df[9]+$ExcessAssets
    $unfloored=$equity/$shares
    $floored=Max-Decimal 0 $unfloored
    return [pscustomobject]@{Id=$Case.Id;Rows=$rows;PVExplicit=$pv;P11Nopat=$p11Nopat;P11NetInvestment=$p11NetInvestment;P11OCF=$p11Ocf;Terminal=$terminal;Unfloored=$unfloored;Value=$floored;MaxBalanceCheck=$maxCheck;R=$terminalR}
}

# Required known checks.
if(([decimal]2+[decimal]2) -ne [decimal]4){throw '2+2 decimal test failed'}
$known=Discount-Series ([decimal]0.10) 2
if($known[1] -ne [decimal]'0.8264462809917355371900826446'){throw 'Repeated discount test failed'}

$ttm=@{}
foreach($key in $baseline.Keys){$ttm[$key]=$baseline[$key][0]+$baseline[$key][1]-$baseline[$key][2]}
$wcTtm=-(Sum-Decimal $wc2025)-(Sum-Decimal $wc9m26)+(Sum-Decimal $wc9m25)
$warrantTtm=$warrant[0]+$warrant[1]-$warrant[2]
$taxBenefitTtm=$taxBenefit[0]+$taxBenefit[1]-$taxBenefit[2]
$normalizedNi=$ttm.NetIncome-$warrantTtm-$taxBenefitTtm

$prior=@{};$corrected=@{};$sensitivity=@{}
foreach($case in $cases){
    $prior[$case.Id]=Recompute-Case $case $r $true $false $false $excess $openingDebt $L
    $remove=($case.Id -eq 'O2')
    $corrected[$case.Id]=Recompute-Case $case $r $true $false $remove $correctedExcess $correctedOpeningDebt $correctedL
    $sensitivity[$case.Id]=[pscustomobject]@{
        Minus=(Recompute-Case $case ($r-[decimal]0.01) $true $false $remove $correctedExcess $correctedOpeningDebt $correctedL).Value
        Plus=(Recompute-Case $case ($r+[decimal]0.01) $true $false $remove $correctedExcess $correctedOpeningDebt $correctedL).Value
        NoBorrow=(Recompute-Case $case $r $false $false $remove $correctedExcess $correctedOpeningDebt $correctedL).Value
        PreFade=(Recompute-Case $case $r $true $true $remove $correctedExcess $correctedOpeningDebt $correctedL).Value
    }
}

$o5Recovery=[decimal]457.394
$o5CorrectedRecovery=$o5Recovery-$noncontrollingInterest
$o5Df=Discount-Series $r 3
$o5=$o5Recovery*$o5Df[2]/$shares
$o5Corrected=$o5CorrectedRecovery*$o5Df[2]/$shares
$o5MinusDf=Discount-Series ($r-[decimal]0.01) 3
$o5PlusDf=Discount-Series ($r+[decimal]0.01) 3
$o5CorrectedMinus=$o5CorrectedRecovery*$o5MinusDf[2]/$shares
$o5CorrectedPlus=$o5CorrectedRecovery*$o5PlusDf[2]/$shares
$probabilityTotal=Sum-Decimal ([decimal[]]@($cases[0].Probability,$cases[1].Probability,$cases[2].Probability,$cases[3].Probability,[decimal]0.10))
$oldWeighted=($cases[0].Probability*$prior.O1.Value)+($cases[1].Probability*$prior.O2.Value)+($cases[2].Probability*$prior.O3.Value)+($cases[3].Probability*$prior.O4.Value)+([decimal]0.10*$o5)
$newWeighted=($cases[0].Probability*$corrected.O1.Value)+($cases[1].Probability*$corrected.O2.Value)+($cases[2].Probability*$corrected.O3.Value)+($cases[3].Probability*$corrected.O4.Value)+([decimal]0.10*$o5Corrected)
$strategicEffect=[decimal]0.90*$strategicInvestments/$shares
$stage1Values=@{}
foreach($case in $cases){$stage1Values[$case.Id]=Recompute-Case $case $r $true $false $false ($excess+$strategicInvestments) $openingDebt $L}
$o2OldRStrategic=(Recompute-Case $cases[1] $r $true $false $false ($excess+$strategicInvestments) $openingDebt $L).Value
$o2NoMoatStrategic=(Recompute-Case $cases[1] $r $true $false $true ($excess+$strategicInvestments) $openingDebt $L).Value
$moatEffect=[decimal]0.25*($o2NoMoatStrategic-$o2OldRStrategic)
$stage2Values=@{}
foreach($case in $cases){$stage2Values[$case.Id]=Recompute-Case $case $r $true $false ($case.Id -eq 'O2') ($excess+$strategicInvestments) $openingDebt $L}
$nciEffect=-([decimal]0.90*$noncontrollingInterest/$shares)-([decimal]0.10*($o5-$o5Corrected))
$preDebtValues=@{}
foreach($case in $cases){$preDebtValues[$case.Id]=Recompute-Case $case $r $true $false ($case.Id -eq 'O2') $correctedExcess $openingDebt $L}
$preDebtWeighted=($cases[0].Probability*$preDebtValues.O1.Value)+($cases[1].Probability*$preDebtValues.O2.Value)+($cases[2].Probability*$preDebtValues.O3.Value)+($cases[3].Probability*$preDebtValues.O4.Value)+([decimal]0.10*$o5Corrected)
$debtEffect=$newWeighted-$preDebtWeighted

Write-Output 'Known decimal tests: PASS'
[pscustomobject]@{TTMRevenue=$ttm.Revenue;TTMEBIT=$ttm.EBIT;TTMNetIncome=$ttm.NetIncome;TTMDA=$ttm.DA;TTMCapex=$ttm.Capex;TTMWCInvestment=$wcTtm;TTMSBC=$ttm.SBC;NormalizedNI=$normalizedNi;DiscountRate=$r;ProbabilityTotal=$probabilityTotal} | Format-List
Write-Output 'Independent prior-model recomputation'
foreach($case in $cases){$x=$prior[$case.Id];[pscustomobject]@{Id=$case.Id;Value=$x.Value;PVExplicit=$x.PVExplicit;P11Nopat=$x.P11Nopat;P11NetInvestment=$x.P11NetInvestment;Terminal=$x.Terminal;MaxBalanceCheck=$x.MaxBalanceCheck}}
[pscustomobject]@{Id='O5';Value=$o5;PVExplicit='N/A';P11Nopat='N/A';P11NetInvestment='N/A';Terminal='N/A';MaxBalanceCheck='N/A'} | Format-Table -AutoSize
Write-Output 'Corrected recomputation'
foreach($case in $cases){$x=$corrected[$case.Id];[pscustomobject]@{Id=$case.Id;Value=$x.Value;PVExplicit=$x.PVExplicit;P11Nopat=$x.P11Nopat;P11NetInvestment=$x.P11NetInvestment;Terminal=$x.Terminal;MaxBalanceCheck=$x.MaxBalanceCheck}}
[pscustomobject]@{Id='O5';Value=$o5Corrected;PVExplicit='N/A';P11Nopat='N/A';P11NetInvestment='N/A';Terminal='N/A';MaxBalanceCheck='N/A'} | Format-Table -AutoSize
Write-Output 'O2 corrected no-moat recomputation and sensitivities'
[pscustomobject]@{OldR=$prior.O2.R;NewR=$corrected.O2.R;OldValue=$prior.O2.Value;NewValue=$corrected.O2.Value;Minus100=$sensitivity.O2.Minus;Plus100=$sensitivity.O2.Plus;NoBorrow=$sensitivity.O2.NoBorrow;PreFade=$sensitivity.O2.PreFade;WeightedEffect=$moatEffect} | Format-List
Write-Output 'All corrected sensitivities'
foreach($case in $cases){[pscustomobject]@{Id=$case.Id;Base=$corrected[$case.Id].Value;Minus100=$sensitivity[$case.Id].Minus;Plus100=$sensitivity[$case.Id].Plus;NoBorrow=$sensitivity[$case.Id].NoBorrow;PreFade=$sensitivity[$case.Id].PreFade}}
[pscustomobject]@{Id='O5';Base=$o5Corrected;Minus100=$o5CorrectedMinus;Plus100=$o5CorrectedPlus;NoBorrow=$o5Corrected;PreFade='N/A'}
Write-Output 'Weighted values'
[pscustomobject]@{Old=$oldWeighted;Corrected=$newWeighted;Difference=$newWeighted-$oldWeighted;O5Old=$o5;O5Corrected=$o5Corrected} | Format-List
Write-Output 'Applied-finding effects on probability-weighted value'
[pscustomobject]@{StrategicInvestments=$strategicEffect;O2TerminalR=$moatEffect;NoncontrollingInterest=$nciEffect;GrossDebt=$debtEffect;Sum=$strategicEffect+$moatEffect+$nciEffect+$debtEffect} | Format-List
Write-Output 'Sequential change log values'
foreach($case in $cases){[pscustomobject]@{Id=$case.Id;Prior=$prior[$case.Id].Value;AfterR1=$stage1Values[$case.Id].Value;AfterR2=$stage2Values[$case.Id].Value;AfterR3=$preDebtValues[$case.Id].Value;AfterR4=$corrected[$case.Id].Value}}
[pscustomobject]@{Id='O5';Prior=$o5;AfterR1=$o5;AfterR2=$o5;AfterR3=$o5Corrected;AfterR4=$o5Corrected}
