Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# AMD stage 04 independent recomputation. USD millions except per-share amounts.
# Every arithmetic input is stated here rather than imported from stage 03.
# Decimal factors are multiplied iteratively; no [math]::Pow is used.

function Dec([string]$s) { [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function DecArray([string]$s) { @($s.Split(',') | ForEach-Object { Dec $_ }) }
function Ttm([decimal]$fy,[decimal]$currentYtd,[decimal]$priorYtd) { $fy+$currentYtd-$priorYtd }
function N3([decimal]$x) { '{0:N3}' -f $x }
function N8([decimal]$x) { '{0:N8}' -f $x }
function P4([decimal]$x) { '{0:P4}' -f $x }
function AbsDec([decimal]$x) { if($x-lt0){-$x}else{$x} }

# Decimal smoke test.
[decimal]$smoke = [decimal]7/[decimal]4+[decimal]0.25
if ($smoke -ne 2) { throw 'Decimal arithmetic smoke test failed' }

# Rate, shares, and reported balance-sheet inputs.
[decimal]$treasury10y = 0.0515
[decimal]$erp = 0.0441
[decimal]$r = $treasury10y+$erp
[decimal]$shares = 1665.087251
[decimal]$cashAndShortInvestments = 15776
[decimal]$minimumOperatingCash = 9000
[decimal]$stage3ExcessAssets = 6776
[decimal]$unrestrictedLongTermMarketableInvestments = 248
[decimal]$correctedExcessAssets = $stage3ExcessAssets+$unrestrictedLongTermMarketableInvestments
[decimal]$debtPrincipal = 7125
[decimal]$debtCarryingAmount = 7079

[decimal]$accountsReceivable=9209; [decimal]$inventory=11463; [decimal]$prepaids=3023
[decimal]$accountsPayable=7756; [decimal]$accrued=6231; [decimal]$otherCurrentLiabilities=499
[decimal]$ppe=3929; [decimal]$goodwill=25470; [decimal]$intangibles=15101; [decimal]$dta=821
[decimal]$otherNoncurrentAssets=10020; [decimal]$ltLeaseLiability=1837; [decimal]$dtl=295; [decimal]$otherLtLiabilities=2726
[decimal]$openingNwc=$accountsReceivable+$inventory+$prepaids-$accountsPayable-$accrued-$otherCurrentLiabilities
[decimal]$stage3LongCapital=$ppe+$goodwill+$intangibles+$dta+$otherNoncurrentAssets-$ltLeaseLiability-$dtl-$otherLtLiabilities
[decimal]$correctedLongCapital=$stage3LongCapital-$unrestrictedLongTermMarketableInvestments
[decimal]$stage3InvestedCapital=$openingNwc+$stage3LongCapital
[decimal]$cashCorrectedInvestedCapital=$openingNwc+$stage3LongCapital+$minimumOperatingCash
[decimal]$fullyCorrectedInvestedCapital=$openingNwc+$correctedLongCapital+$minimumOperatingCash

# TTM is independently rebuilt from FY2025 + 9M2026 - 9M2025.
$ttmInputs = [ordered]@{
    Revenue=@([decimal]34639,[decimal]35166,[decimal]24369)
    NetIncome=@([decimal]4335,[decimal]6108,[decimal]2824)
    DandA=@([decimal]3004,[decimal]2295,[decimal]2253)
    Capex=@([decimal]1012,[decimal]1845,[decimal]782)
    WorkingCapitalInvestment=@([decimal]2378,[decimal]3631,[decimal]1845)
    SBC=@([decimal]1638,[decimal]1513,[decimal]1152)
    OperatingIncome=@([decimal]3694,[decimal]6298,[decimal]1942)
}
$ttm=[ordered]@{}
foreach($k in $ttmInputs.Keys){$v=$ttmInputs[$k];$ttm[$k]=Ttm $v[0] $v[1] $v[2]}

# Partial TTM normalization. AMD does not disclose a complete TTM THATIC/licensing
# amount or item-level taxes, so this is explicitly a judgmental upper bound before
# any unknown recurring/non-recurring licensing-gain removal. The 16% tax is the
# model's mature normalized tax judgment, not a reported effective rate.
[decimal]$normalTax=0.16
[decimal]$ttmContinuingNi=7725
[decimal]$partialNormalizedNi=$ttmContinuingNi-896*(1-$normalTax)+1097*(1-$normalTax)-918+143*(1-$normalTax)+33*(1-$normalTax)-360*(1-$normalTax)
[decimal]$ttmLongInvestments=1152;[decimal]$ttmCashAcquisitions=173;[decimal]$ttmNetBorrowing=3851
[decimal]$partialNormalizedOwnerCashBeforeBorrow=$partialNormalizedNi+$ttm.DandA-$ttm.Capex-$ttm.WorkingCapitalInvestment-$ttmLongInvestments-$ttmCashAcquisitions
[decimal]$partialNormalizedOwnerCashAfterBorrow=$partialNormalizedOwnerCashBeforeBorrow+$ttmNetBorrowing

# Direct WC recheck from the cash-flow statement signs.
[decimal]$wcFy = -((-121)+(-2189)+(-11)+410+(-467))
[decimal]$wcCurrent = -((-2894)+(-3543)+(-2061)+4483+384)
[decimal]$wcPrior = -((-7)+(-1579)+(-259)+998+(-998))
if($wcFy-ne2378 -or $wcCurrent-ne3631 -or $wcPrior-ne1845 -or (Ttm $wcFy $wcCurrent $wcPrior)-ne4164){throw 'WC recheck failed'}

# Debt cash coupon. Principal is used solely to measure interest cash cost and claims.
[decimal]$openingCoupon=(625*0.04319+1250*0.046+750*0.02375+1500*0.05+500*0.03924+1000*0.0525+1000*0.055+500*0.04393)/7125
[decimal[]]$interestRates=@($openingCoupon,0.047,0.0485,0.050,0.051,0.052,0.0525,0.0525,0.0525,0.0525)

function New-Case {
    param([string]$Id,[string]$Name,[decimal]$Probability,[decimal]$Dc1,[decimal]$Cg1,[decimal]$Emb1,
        [decimal[]]$DcGrowth,[decimal[]]$CgGrowth,[decimal[]]$EmbGrowth,[decimal[]]$Margin,[decimal[]]$Tax,
        [decimal[]]$CapexPct,[decimal[]]$DaPct,[decimal[]]$NwcPct,[decimal[]]$OtherPct,[decimal]$G)
    [pscustomobject]@{Id=$Id;Name=$Name;Probability=$Probability;Dc1=$Dc1;Cg1=$Cg1;Emb1=$Emb1;DcGrowth=$DcGrowth;CgGrowth=$CgGrowth;EmbGrowth=$EmbGrowth;
        Margin=$Margin;Tax=$Tax;CapexPct=$CapexPct;DaPct=$DaPct;NwcPct=$NwcPct;OtherPct=$OtherPct;G=$G}
}

$tax=DecArray '0.13,0.14,0.15,0.15,0.16,0.16,0.16,0.16,0.16,0.16'
function Get-Cases([bool]$ExactTiming) {
    if($ExactTiming){
        [decimal]$q4Fraction=[decimal]41/[decimal]91
        [decimal]$fy27Fraction=[decimal]324/[decimal]364
    } else {
        [decimal]$q4Fraction=0.5
        [decimal]$fy27Fraction=[decimal]10.5/[decimal]12
    }
    [decimal]$cg1=2900*$q4Fraction+10000*$fy27Fraction
    [decimal]$emb1=1350*$q4Fraction+6000*$fy27Fraction
    @(
      (New-Case 'O1' 'Open platform' 0.30 (12750*$q4Fraction+80000*$fy27Fraction) $cg1 $emb1 `
        (DecArray '0.35,0.25,0.18,0.14,0.11,0.09,0.07,0.055,0.045') (DecArray '0.02,0.03,0.04,0.04,0.04,0.04,0.04,0.035,0.03') (DecArray '0.15,0.12,0.10,0.09,0.08,0.07,0.06,0.055,0.05') `
        (DecArray '0.25,0.29,0.32,0.33,0.33,0.325,0.315,0.30,0.29,0.28') $tax (DecArray '0.05,0.05,0.047,0.045,0.043,0.042,0.042,0.042,0.042,0.042') (DecArray '0.04,0.038,0.037,0.038,0.04,0.041,0.0415,0.042,0.042,0.042') (DecArray '0.19,0.185,0.18,0.175,0.17,0.165,0.16,0.155,0.15,0.15') (DecArray '0.05,0.05,0.045,0.04,0.038,0.037,0.036,0.035,0.035,0.036') 0.025),
      (New-Case 'O2' 'Co-designed supplier' 0.43 (12750*$q4Fraction+72000*$fy27Fraction) $cg1 $emb1 `
        (DecArray '0.20,0.15,0.12,0.09,0.07,0.06,0.05,0.045,0.04') (DecArray '0.00,0.01,0.02,0.03,0.03,0.03,0.03,0.03,0.03') (DecArray '0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.045,0.04') `
        (DecArray '0.23,0.25,0.27,0.27,0.265,0.255,0.245,0.23,0.22,0.21') $tax (DecArray '0.045,0.044,0.042,0.041,0.04,0.04,0.04,0.04,0.04,0.04') (DecArray '0.042,0.04,0.039,0.039,0.04,0.04,0.04,0.04,0.04,0.04') (DecArray '0.19,0.185,0.18,0.175,0.17,0.165,0.16,0.155,0.15,0.15') (DecArray '0.045,0.04,0.037,0.035,0.034,0.034,0.034,0.034,0.035,0.035') 0.025),
      (New-Case 'O3' 'Subsidized scale' 0.17 (12750*$q4Fraction+78000*$fy27Fraction) $cg1 $emb1 `
        (DecArray '0.28,0.20,0.14,0.10,0.07,0.05,0.035,0.03,0.025') (DecArray '-0.02,0.00,0.01,0.02,0.025,0.03,0.03,0.03,0.03') (DecArray '0.08,0.07,0.06,0.055,0.05,0.045,0.04,0.035,0.03') `
        (DecArray '0.20,0.215,0.225,0.21,0.18,0.16,0.14,0.12,0.108,0.098') $tax (DecArray '0.05,0.052,0.05,0.048,0.047,0.046,0.045,0.045,0.045,0.045') (DecArray '0.041,0.04,0.04,0.041,0.042,0.043,0.044,0.045,0.045,0.045') (DecArray '0.20,0.20,0.195,0.19,0.185,0.18,0.175,0.17,0.165,0.16') (DecArray '0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.035,0.028,0.023') 0.015),
      (New-Case 'O4' 'Platform displacement' 0.08 (12750*$q4Fraction+49000*$fy27Fraction) $cg1 $emb1 `
        (DecArray '-0.25,-0.15,-0.08,-0.03,0.00,0.02,0.025,0.03,0.03') (DecArray '-0.03,-0.02,0.00,0.01,0.02,0.025,0.03,0.03,0.03') (DecArray '0.03,0.03,0.035,0.04,0.04,0.04,0.04,0.04,0.04') `
        (DecArray '0.10,0.04,0.02,0.04,0.065,0.08,0.095,0.105,0.115,0.12') $tax (DecArray '0.035,0.03,0.028,0.028,0.03,0.032,0.034,0.035,0.035,0.035') (DecArray '0.055,0.055,0.052,0.048,0.044,0.04,0.037,0.035,0.035,0.035') (DecArray '0.18,0.17,0.16,0.15,0.145,0.14,0.14,0.14,0.14,0.14') (DecArray '0.025,0.02,0.015,0.012,0.012,0.015,0.02,0.024,0.026,0.028') 0.025)
    )
}

function Invoke-Dcf {
    param([object]$Case,[decimal]$L,[decimal]$OperatingCash,[decimal]$LongCapital,[decimal]$ExcessAssets,[decimal]$OpeningDebt,[bool]$Borrow=$true)
    [decimal]$dc=$Case.Dc1;[decimal]$cg=$Case.Cg1;[decimal]$emb=$Case.Emb1
    [decimal]$priorNwc=$openingNwc;[decimal]$capital=$LongCapital;[decimal]$debt=$OpeningDebt
    [decimal]$factor=1;[decimal]$explicitPv=0;[decimal]$maxBalanceError=0
    $rows=@()
    for($i=0;$i-lt10;$i++){
        if($i-gt0){$dc*=1+$Case.DcGrowth[$i-1];$cg*=1+$Case.CgGrowth[$i-1];$emb*=1+$Case.EmbGrowth[$i-1]}
        [decimal]$revenue=$dc+$cg+$emb;[decimal]$ebit=$revenue*$Case.Margin[$i]
        [decimal]$interest=$debt*$interestRates[$i];[decimal]$pretax=$ebit-$interest
        [decimal]$taxExpense=if($pretax-gt0){$pretax*$Case.Tax[$i]}else{0};[decimal]$ni=$pretax-$taxExpense
        [decimal]$da=$revenue*$Case.DaPct[$i];[decimal]$capex=$revenue*$Case.CapexPct[$i]
        [decimal]$nwc=$revenue*$Case.NwcPct[$i];[decimal]$wc=$nwc-$priorNwc;[decimal]$other=$revenue*$Case.OtherPct[$i]
        [decimal]$netInvestment=$capex-$da+$wc+$other;[decimal]$borrow=if($Borrow){$L*$netInvestment}else{0}
        [decimal]$ownerCash=$ni+$da-$capex-$wc-$other+$borrow
        $capital+=$capex-$da+$other;$debt+=$borrow
        if($debt-lt0){$borrow-=$debt;$debt=0;$ownerCash=$ni+$da-$capex-$wc-$other+$borrow}
        [decimal]$ic=$OperatingCash+$nwc+$capital;[decimal]$ownersCapital=$ic-$debt
        [decimal]$reconciledOwnersCapital=if($i-eq0){$OperatingCash+$openingNwc+$LongCapital-$OpeningDebt+$ni-$ownerCash}else{$rows[-1].OwnersCapital+$ni-$ownerCash}
        [decimal]$balanceError=$ownersCapital-$reconciledOwnersCapital;if($balanceError-lt0){$balanceError=-$balanceError};if($balanceError-gt$maxBalanceError){$maxBalanceError=$balanceError}
        $factor*=1+$r;[decimal]$pv=$ownerCash/$factor;$explicitPv+=$pv
        $rows+=[pscustomobject]@{P=$i+1;Revenue=$revenue;EBIT=$ebit;NI=$ni;DA=$da;Capex=$capex;NWC=$nwc;WC=$wc;Other=$other;NetInvestment=$netInvestment;Borrow=$borrow;OwnerCash=$ownerCash;IC=$ic;Debt=$debt;OwnersCapital=$ownersCapital;Factor=$factor;PV=$pv}
        $priorNwc=$nwc
    }
    $last=$rows[-1];[decimal]$tr=$last.Revenue*(1+$Case.G);[decimal]$tebit=$tr*$Case.Margin[9]
    [decimal]$tinterest=$last.Debt*$interestRates[9];[decimal]$tpretax=$tebit-$tinterest;[decimal]$ttax=if($tpretax-gt0){$tpretax*$Case.Tax[9]}else{0};[decimal]$tni=$tpretax-$ttax
    [decimal]$tda=$tr*$Case.DaPct[9];[decimal]$tcapex=$tr*$Case.CapexPct[9];[decimal]$tnwc=$tr*$Case.NwcPct[9];[decimal]$twc=$tnwc-$last.NWC;[decimal]$tother=$tr*$Case.OtherPct[9]
    [decimal]$tnet=$tcapex-$tda+$twc+$tother;[decimal]$tborrow=if($Borrow){$L*$tnet}else{0};[decimal]$tocf=$tni+$tda-$tcapex-$twc-$tother+$tborrow
    [decimal]$tv=$tocf/($r-$Case.G);[decimal]$tpv=$tv/$last.Factor;[decimal]$equity=$explicitPv+$tpv+$ExcessAssets
    [decimal]$tnopat=$tebit*(1-$Case.Tax[9]);[decimal]$p10nopat=$last.EBIT*(1-$Case.Tax[9]);[decimal]$reinvRate=$tnet/$tnopat
    [decimal]$terminalIc=$last.IC+$tnet;[decimal]$ronic=$Case.G/$reinvRate;[decimal]$bsRonic=($tnopat-$p10nopat)/$tnet
    [pscustomobject]@{Case=$Case;Rows=$rows;ExplicitPV=$explicitPv;TerminalPV=$tpv;Equity=$equity;PerShare=$equity/$shares;MaxBalanceError=$maxBalanceError;
        Terminal=[pscustomobject]@{Revenue=$tr;NOPAT=$tnopat;NI=$tni;DA=$tda;Capex=$tcapex;NWC=$tnwc;WC=$twc;Other=$tother;NetInvestment=$tnet;Borrow=$tborrow;OwnerCash=$tocf;ReinvestmentRate=$reinvRate;Ronic=$ronic;BsRonic=$bsRonic;IC=$terminalIc;Return=$tnopat/$terminalIc}}
}

function Get-Set([string]$Label,[object[]]$Cases,[decimal]$L,[decimal]$OperatingCash,[decimal]$LongCapital,[decimal]$ExcessAssets,[decimal]$OpeningDebt,[decimal]$O5OperatingCash,[decimal]$O5LongCapital) {
    $models=@();foreach($c in $Cases){$models+=Invoke-Dcf $c $L $OperatingCash $LongCapital $ExcessAssets $OpeningDebt}
    [decimal]$nwcRecovery=$openingNwc*0.60;[decimal]$longRecovery=$O5LongCapital*0.05
    [decimal]$residual=$nwcRecovery+$O5OperatingCash+$longRecovery+$ExcessAssets-$debtPrincipal-8450*0.50-13300*0.25-2000
    [decimal]$unfloored=$residual/(1+$r)/$shares;[decimal]$o5=if($unfloored-gt0){$unfloored}else{0}
    [decimal]$weighted=0;foreach($m in $models){$weighted+=$m.Case.Probability*$m.PerShare};$weighted+=0.02*$o5
    [pscustomobject]@{Label=$Label;Models=$models;O5=$o5;O5Unfloored=$unfloored;Weighted=$weighted;L=$L;OperatingCash=$OperatingCash;LongCapital=$LongCapital;Excess=$ExcessAssets}
}

$approxCases=Get-Cases $false
$exactCases=Get-Cases $true

# Sequential audit states isolate each finding's signed effect.
$s0=Get-Set 'Stage3 reported inputs' $approxCases ($debtPrincipal/$stage3InvestedCapital) 0 $stage3LongCapital $stage3ExcessAssets $debtPrincipal 0 $stage3LongCapital
$s1=Get-Set 'R1 add operating cash' $approxCases ($debtPrincipal/$cashCorrectedInvestedCapital) $minimumOperatingCash $stage3LongCapital $stage3ExcessAssets $debtPrincipal $minimumOperatingCash $stage3LongCapital
$s2=Get-Set 'R2 carrying debt in L and balance sheet' $approxCases ($debtCarryingAmount/$cashCorrectedInvestedCapital) $minimumOperatingCash $stage3LongCapital $stage3ExcessAssets $debtCarryingAmount $minimumOperatingCash $stage3LongCapital
$s3=Get-Set 'R3 exact period timing' $exactCases ($debtCarryingAmount/$cashCorrectedInvestedCapital) $minimumOperatingCash $stage3LongCapital $stage3ExcessAssets $debtCarryingAmount $minimumOperatingCash $stage3LongCapital
$s4=Get-Set 'R4 unrestricted LT investment excess' $exactCases ($debtCarryingAmount/$fullyCorrectedInvestedCapital) $minimumOperatingCash $correctedLongCapital $correctedExcessAssets $debtCarryingAmount $minimumOperatingCash $correctedLongCapital
$sets=@($s0,$s1,$s2,$s3,$s4)

# O4 has no earlier pre-fade plateau; the only terminal fade is from P10 company
# growth to g. Holding the P10 ratios and P10 company growth is therefore the
# coherent no-fade sensitivity for that recovery path.
$o4NoFadeCase=$exactCases[3].PSObject.Copy()
[decimal]$o4P10Growth=$s4.Models[3].Rows[9].Revenue/$s4.Models[3].Rows[8].Revenue-1
$o4NoFadeCase.G=$o4P10Growth
$o4NoFade=Invoke-Dcf $o4NoFadeCase $s4.L $minimumOperatingCash $correctedLongCapital $correctedExcessAssets $debtCarryingAmount

# Checks against the stage-03 displayed values and all identities.
$displayed=@{O1=[decimal]327.64;O2=[decimal]164.90;O3=[decimal]79.82;O4=[decimal]26.55;O5=[decimal]0}
foreach($m in $s0.Models){if((AbsDec ($m.PerShare-$displayed[$m.Case.Id]))-gt0.005){throw "Independent recomputation does not round to stage 03 for $($m.Case.Id)"}}
if((AbsDec ($s0.O5-$displayed.O5))-gt0.005){throw 'O5 recomputation mismatch'}
foreach($set in $sets){foreach($m in $set.Models){if($m.MaxBalanceError-gt[decimal]0.000001){throw "$($set.Label) $($m.Case.Id) balance error $($m.MaxBalanceError)"}}}
[decimal]$prob=($exactCases|ForEach-Object Probability|Measure-Object -Sum).Sum+0.02
if($prob-ne1){throw "Probability sum $prob"};if($r-ne0.0956){throw 'Rate check'}

# Pre-fade diagnostic. O1: P5 peak margin; O2: P4 peak margin; O3: P3 peak margin.
# Company revenue growth at each such year is above r, so a perpetuity that truly
# holds the pre-fade growth has no finite Gordon value. O4 is a recovery path, not a fade.
$preFade=@{O1=5;O2=4;O3=3}

Write-Output 'TTM RECOMPUTATION (FY2025 + 9M2026 - 9M2025, USD millions)'
foreach($k in $ttmInputs.Keys){$v=$ttmInputs[$k];Write-Output "$k FY=$($v[0]) CurrentYTD=$($v[1]) PriorYTD=$($v[2]) TTM=$($ttm[$k])"}
Write-Output "WC direct: FY=$wcFy CurrentYTD=$wcCurrent PriorYTD=$wcPrior TTM=$(Ttm $wcFy $wcCurrent $wcPrior)"
Write-Output "Partial normalized NI upper bound before unknown licensing removal=$partialNormalizedNi; owner cash before borrowing=$partialNormalizedOwnerCashBeforeBorrow; after borrowing=$partialNormalizedOwnerCashAfterBorrow"
Write-Output ''
Write-Output 'CONSTANTS AND CLASSIFICATION'
Write-Output "Treasury=$treasury10y ERP=$erp r=$r shares=$shares probability=$prob"
Write-Output "OpeningNWC=$openingNwc Stage3LongCapital=$stage3LongCapital Stage3IC=$stage3InvestedCapital"
Write-Output "OperatingCash=$minimumOperatingCash CorrectedLongCapital=$correctedLongCapital CorrectedIC=$fullyCorrectedInvestedCapital"
Write-Output "DebtPrincipal=$debtPrincipal DebtCarrying=$debtCarryingAmount Stage3Excess=$stage3ExcessAssets CorrectedExcess=$correctedExcessAssets"
Write-Output "Stage3L=$(P4 ($debtPrincipal/$stage3InvestedCapital)); CashCorrectedL=$(P4 ($debtPrincipal/$cashCorrectedInvestedCapital)); FinalL=$(P4 ($debtCarryingAmount/$fullyCorrectedInvestedCapital))"
Write-Output ''
Write-Output 'SEQUENTIAL VALUES AND EFFECTS'
foreach($set in $sets){
    Write-Output "$($set.Label): L=$($set.L) O1=$(N3 $set.Models[0].PerShare) O2=$(N3 $set.Models[1].PerShare) O3=$(N3 $set.Models[2].PerShare) O4=$(N3 $set.Models[3].PerShare) O5=$(N3 $set.O5) Weighted=$(N3 $set.Weighted)"
}
for($i=1;$i-lt$sets.Count;$i++){
    $a=$sets[$i-1];$b=$sets[$i];Write-Output "Effect $($b.Label): O1=$(N3 ($b.Models[0].PerShare-$a.Models[0].PerShare)) O2=$(N3 ($b.Models[1].PerShare-$a.Models[1].PerShare)) O3=$(N3 ($b.Models[2].PerShare-$a.Models[2].PerShare)) O4=$(N3 ($b.Models[3].PerShare-$a.Models[3].PerShare)) O5=$(N3 ($b.O5-$a.O5)) Weighted=$(N3 ($b.Weighted-$a.Weighted))"
    Write-Output "Exact effect $($b.Label): O1=$(N8 ($b.Models[0].PerShare-$a.Models[0].PerShare)) O2=$(N8 ($b.Models[1].PerShare-$a.Models[1].PerShare)) O3=$(N8 ($b.Models[2].PerShare-$a.Models[2].PerShare)) O4=$(N8 ($b.Models[3].PerShare-$a.Models[3].PerShare)) O5=$(N8 ($b.O5-$a.O5)) Weighted=$(N8 ($b.Weighted-$a.Weighted))"
}
Write-Output ''
Write-Output 'EXACT PERIOD-1 COMPONENTS'
[decimal]$q4Exact=[decimal]41/[decimal]91;[decimal]$fyExact=[decimal]324/[decimal]364
Write-Output "Q4 fraction=41/91=$(P4 $q4Exact); FY2027 fraction=324/364=$(P4 $fyExact)"
foreach($c in $exactCases){Write-Output "$($c.Id): DC=$(N3 $c.Dc1) CG=$(N3 $c.Cg1) Embedded=$(N3 $c.Emb1) Revenue=$(N3 ($c.Dc1+$c.Cg1+$c.Emb1))"}
[decimal]$exactMgmtFloor=17000*$q4Exact+((35166+17000)*1.80)*$fyExact
Write-Output "Management period-1 comparison floor=$(N3 $exactMgmtFloor)"
Write-Output ''
Write-Output 'FINAL RECOMPUTATION DETAILS'
foreach($m in $s4.Models){
    $t=$m.Terminal;$pf='n/a'
    $zero=Invoke-Dcf $m.Case $s4.L $minimumOperatingCash $correctedLongCapital $correctedExcessAssets $debtCarryingAmount $false
    if($preFade.ContainsKey($m.Case.Id)){$p=[int]$preFade[$m.Case.Id];[decimal]$growth=$m.Rows[$p-1].Revenue/$m.Rows[$p-2].Revenue-1;$pf="P$p company growth=$(P4 $growth); finite Gordon value=$($growth-lt$r)"}
    Write-Output "$($m.Case.Id): P1Revenue=$(N3 $m.Rows[0].Revenue) P1Margin=$(P4 $m.Case.Margin[0]) P1Capex=$(N3 $m.Rows[0].Capex) P1DA=$(N3 $m.Rows[0].DA) P1Tax=$(P4 $m.Case.Tax[0])"
    Write-Output "$($m.Case.Id): ExplicitPV=$(N3 $m.ExplicitPV) TerminalPV=$(N3 $m.TerminalPV) Excess=$(N3 $s4.Excess) Equity=$(N3 $m.Equity) PerShare=$(N3 $m.PerShare) ZeroBorrowPerShare=$(N3 $zero.PerShare) MaxBalanceError=$($m.MaxBalanceError)"
    Write-Output "$($m.Case.Id) terminal: Revenue=$(N3 $t.Revenue) NI=$(N3 $t.NI) DA=$(N3 $t.DA) Capex=$(N3 $t.Capex) WC=$(N3 $t.WC) Other=$(N3 $t.Other) Borrow=$(N3 $t.Borrow) OCF=$(N3 $t.OwnerCash) Reinv=$(P4 $t.ReinvestmentRate) RONIC=$(P4 $t.Ronic) BS-RONIC=$(P4 $t.BsRonic) IC=$(N3 $t.IC) NOPAT-IC=$(P4 $t.Return); pre-fade: $pf"
    Write-Output "$($m.Case.Id) annual corrected schedule:"
    foreach($x in $m.Rows){Write-Output ("P={0} Revenue={1} Margin={2} NI={3} DA={4} Capex={5} WCinv={6} Other={7} Borrow={8} OCF={9} IC={10} Debt={11}" -f $x.P,(N3 $x.Revenue),(P4 $m.Case.Margin[$x.P-1]),(N3 $x.NI),(N3 $x.DA),(N3 $x.Capex),(N3 $x.WC),(N3 $x.Other),(N3 $x.Borrow),(N3 $x.OwnerCash),(N3 $x.IC),(N3 $x.Debt))}
}
Write-Output "O5 final: unfloored=$(N3 $s4.O5Unfloored) floored=$(N3 $s4.O5)"
Write-Output "No-fade correction: O1-O3 have no finite Gordon value at true pre-fade growth; O4 P10 growth=$(P4 $o4P10Growth) value=$(N3 $o4NoFade.PerShare)"
Write-Output "FINAL weighted=$(N3 $s4.Weighted)"
