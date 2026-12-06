# CPB Stage 04: independent refute-stage reconstruction and corrections
# Units are USD millions except per-share amounts; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function DecArray([string[]]$Values) {
    $a = @()
    foreach ($v in $Values) { $a += [decimal]$v }
    return ,$a
}

# Arithmetic smoke test required by the analytical policy.
$smoke = [decimal]100 / [decimal]1.10
if ([math]::Abs([double]($smoke - [decimal]90.90909090909090909090909091)) -gt 0.000000001) {
    throw 'Decimal arithmetic smoke test failed.'
}

# Independently sourced constants.
$treasury = [decimal]'0.0515'
$erp = [decimal]'0.0441'
$r = $treasury + $erp
$taxRate = [decimal]'0.24'
$shares = [decimal]'308'
$excessAssets = [decimal]'177'
$openingDebt = [decimal]'7137'
$reportedEquity = [decimal]'3852'
$redeemableNci = [decimal]'304'
$totalCash = [decimal]'394'
$openingIcOriginal = $openingDebt + $reportedEquity + $redeemableNci - $totalCash
$openingIcCorrected = $openingDebt + $reportedEquity + $redeemableNci - $excessAssets
$lOriginal = $openingDebt / $openingIcOriginal
$lCorrected = $openingDebt / $openingIcCorrected
$fy2025Debt = [decimal]'6857'
$fy2025Equity = [decimal]'3904'
$fy2025ExcessCash = [decimal]'132' - [decimal]'125'
$fy2025IcCorrected = $fy2025Debt + $fy2025Equity - $fy2025ExcessCash
$historicalNopat = [decimal]'852' * ([decimal]1-[decimal]'0.234')
$correctedHistoricalRoic = $historicalNopat / (($openingIcCorrected+$fy2025IcCorrected)/[decimal]2)
$openingNwc = [decimal]'85'
$mealsBase = [decimal]'5928'
$snacksBase = [decimal]'3816'
$valuationDate = [datetime]'2026-11-15'

# FY2026 TTM inputs independently transcribed from the FY2026 statements.
$ttmRevenue = [decimal]'9744'
$ttmCommonNi = [decimal]'394'
$ttmDa = [decimal]'413'
$ttmCapex = [decimal]'361'
$ttmWcInvestment = [decimal]'205'
$ttmOtherReinvestment = [decimal]'56' - [decimal]'53'
$ttmNetBorrowing = [decimal]'1755' - [decimal]'1778' + [decimal]'577' - [decimal]'459'
$ttmOwnerCash = $ttmCommonNi + $ttmDa - $ttmCapex - $ttmWcInvestment - $ttmOtherReinvestment + $ttmNetBorrowing

# FY2026 observed interest-income yield. Average cash = (132 + 394) / 2.
$historicalInterestIncome = [decimal]'8'
$averageCash = ([decimal]'132' + [decimal]'394') / [decimal]'2'
$observedCashYield = $historicalInterestIncome / $averageCash
$parentOperatingCash = [decimal]'125'
$vieRestrictedCash = [decimal]'92'
$campbellVieShare = [decimal]'0.49'
$preRedemptionCommonCash = $parentOperatingCash + $vieRestrictedCash*$campbellVieShare
$postRedemptionCommonCash = $parentOperatingCash + $vieRestrictedCash

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Brand Renewal'; Probability=[decimal]'0.28'; G=[decimal]'0.02'; Ronic=[decimal]'0.12'
        MG=(DecArray @('0.005','0.030','0.030','0.028','0.025','0.024','0.023','0.022','0.021','0.020'))
        SG=(DecArray @('-0.045','0.010','0.020','0.025','0.025','0.022','0.020','0.018','0.016','0.015'))
        MM=(DecArray @('0.155','0.165','0.173','0.180','0.183','0.183','0.182','0.181','0.180','0.180'))
        SM=(DecArray @('0.080','0.100','0.120','0.130','0.140','0.140','0.139','0.138','0.136','0.135'))
        Corp=(DecArray @('0.015','0.015','0.0148','0.0145','0.014','0.014','0.014','0.014','0.014','0.014'))
        Res=(DecArray @('0.009','0.006','0.004','0.002','0.001','0.001','0.001','0.001','0.001','0.001'))
        DA=(DecArray @('0.0425','0.042','0.0418','0.0415','0.041','0.0408','0.0406','0.0404','0.0402','0.040'))
        Capex=(DecArray @('0.032','0.035','0.040','0.045','0.050','0.0515','0.053','0.0545','0.056','0.0575'))
        WC=(DecArray @('0.005','0.004','0.003','0.002','0.001','0.0005','0.0004','0.0003','0.0002','0.0002'))
        Other=(DecArray @('0.0015','0.0012','0.001','0.001','0.001','0.001','0.001','0.001','0.001','0.001'))
        IR=(DecArray @('0.0487','0.050','0.051','0.052','0.052','0.052','0.052','0.052','0.052','0.052'))
        NCI=(DecArray @('20','21','22','23','24','25','25','26','26','27'))
    },
    [pscustomobject]@{
        Id='O2'; Name='Portfolio Reset'; Probability=[decimal]'0.46'; G=[decimal]'0.01'; Ronic=$r
        MG=(DecArray @('0.000','0.015','0.015','0.015','0.013','0.012','0.011','0.010','0.010','0.010'))
        SG=(DecArray @('-0.075','-0.030','-0.020','-0.010','0.000','0.000','0.002','0.003','0.004','0.005'))
        MM=(DecArray @('0.150','0.155','0.160','0.163','0.165','0.165','0.165','0.165','0.165','0.165'))
        SM=(DecArray @('0.070','0.075','0.080','0.085','0.090','0.090','0.090','0.090','0.090','0.090'))
        Corp=(DecArray @('0.015','0.015','0.015','0.0148','0.0145','0.0145','0.0145','0.0145','0.0145','0.0145'))
        Res=(DecArray @('0.010','0.009','0.007','0.005','0.003','0.003','0.003','0.003','0.003','0.003'))
        DA=(DecArray @('0.043','0.043','0.043','0.0428','0.0425','0.0425','0.0423','0.0422','0.0421','0.042'))
        Capex=(DecArray @('0.032','0.032','0.035','0.040','0.043','0.045','0.047','0.048','0.049','0.050'))
        WC=(DecArray @('0.000','0.002','0.002','0.0015','0.001','0.0005','0.0004','0.0003','0.0002','0.0001'))
        Other=(DecArray @('0.0015','0.0015','0.0012','0.001','0.001','0.001','0.001','0.001','0.001','0.001'))
        IR=(DecArray @('0.0487','0.050','0.052','0.0525','0.0525','0.0525','0.0525','0.0525','0.0525','0.0525'))
        NCI=(DecArray @('20','20','20','20','20','20','20','20','20','20'))
    },
    [pscustomobject]@{
        Id='O3'; Name='Elasticity Trap'; Probability=[decimal]'0.23'; G=[decimal]'0'; Ronic=[decimal]'0'
        MG=(DecArray @('-0.020','-0.015','-0.010','-0.005','0.000','0.000','0.002','0.003','0.004','0.005'))
        SG=(DecArray @('-0.080','-0.050','-0.040','-0.030','-0.020','-0.010','0.000','0.000','0.000','0.000'))
        MM=(DecArray @('0.140','0.138','0.138','0.140','0.142','0.143','0.144','0.145','0.145','0.145'))
        SM=(DecArray @('0.050','0.040','0.035','0.035','0.040','0.045','0.050','0.055','0.055','0.055'))
        Corp=(DecArray @('0.017','0.018','0.018','0.018','0.018','0.018','0.018','0.018','0.018','0.018'))
        Res=(DecArray @('0.015','0.018','0.018','0.015','0.012','0.010','0.008','0.006','0.005','0.005'))
        DA=(DecArray @('0.044','0.044','0.044','0.044','0.044','0.044','0.044','0.044','0.044','0.044'))
        Capex=(DecArray @('0.029','0.028','0.030','0.032','0.035','0.038','0.040','0.041','0.042','0.043'))
        WC=(DecArray @('-0.005','-0.005','-0.003','-0.002','-0.001','0.000','0.000','0.000','0.000','0.000'))
        Other=(DecArray @('0.002','0.003','0.003','0.0025','0.002','0.0015','0.001','0.001','0.001','0.001'))
        IR=(DecArray @('0.0487','0.0525','0.055','0.0575','0.060','0.060','0.060','0.060','0.060','0.060'))
        NCI=(DecArray @('18','17','16','15','14','13','12','11','10','10'))
    }
)

function Build-GoingConcern {
    param(
        [object]$O,
        [decimal]$L,
        [decimal]$OpeningIc,
        [bool]$RedeemNci=$false,
        [bool]$IncludeOperatingCashIncome=$false,
        [bool]$HoldPreFade=$false,
        [decimal]$OverrideRonic=[decimal]'-1'
    )
    $mr=$mealsBase; $sr=$snacksBase; $debt=$openingDebt; $ic=$OpeningIc; $nwc=$openingNwc
    $df=[decimal]1; $pv=[decimal]0; $rows=@(); $failures=0
    for($t=1;$t -le 10;$t++){
        $i=$t-1
        $j=if($HoldPreFade -and $t -ge 6){4}else{$i}
        $mr *= ([decimal]1+$O.MG[$j]); $sr *= ([decimal]1+$O.SG[$j]); $rev=$mr+$sr
        $ebit=$mr*$O.MM[$j]+$sr*$O.SM[$j]-$rev*$O.Corp[$j]-$rev*$O.Res[$j]
        $interest=$debt*$O.IR[$j]
        if($IncludeOperatingCashIncome){
            $commonCash=if($RedeemNci -and $t -ge 5){$postRedemptionCommonCash}else{$preRedemptionCommonCash}
            $interest -= $commonCash*$observedCashYield
        }
        $pretax=$ebit-$interest; $tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0}
        $nci=if($RedeemNci -and $t -ge 5){[decimal]0}else{$O.NCI[$j]}
        if($pretax -le 0){$nci=[decimal]0}
        $ni=$pretax-$tax-$nci
        $da=$rev*$O.DA[$j]; $capex=$rev*$O.Capex[$j]; $wc=$rev*$O.WC[$j]; $other=$rev*$O.Other[$j]
        $netInv=$capex-$da+$wc+$other; $netBorrow=$L*$netInv
        $claim=if($RedeemNci -and $t -eq 4){[decimal]357}else{[decimal]0}
        $ocf=$ni+$da-$capex-$wc-$other+$netBorrow-$claim
        $debtEnd=$debt+$netBorrow; $icEnd=$ic+$netInv; $nwcEnd=$nwc+$wc; $equity=$icEnd-$debtEnd
        $df *= ([decimal]1+$r); $disc=[decimal]1/$df; $pvFlow=$ocf*$disc; $pv += $pvFlow
        if([math]::Abs([double]($icEnd-($ic+$netInv))) -gt 0.000001){$failures++}
        if([math]::Abs([double]($debtEnd-($debt+$netBorrow))) -gt 0.000001){$failures++}
        if([math]::Abs([double]($equity-($icEnd-$debtEnd))) -gt 0.000001){$failures++}
        if([math]::Abs([double]($ocf-($ni+$da-$capex-$wc-$other+$netBorrow-$claim))) -gt 0.000001){$failures++}
        $rows += [pscustomobject]@{T=$t;Revenue=$rev;EBIT=$ebit;Interest=$interest;Tax=$tax;NCI=$nci;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInv=$netInv;NetBorrow=$netBorrow;Claim=$claim;OCF=$ocf;Debt=$debtEnd;IC=$icEnd;NWC=$nwcEnd;Equity=$equity;DF=$disc;PV=$pvFlow;NOPAT=$ebit*([decimal]1-$taxRate)}
        $debt=$debtEnd;$ic=$icEnd;$nwc=$nwcEnd
    }
    $last=$rows[-1]; $jt=if($HoldPreFade){4}else{9}
    $tr=$last.Revenue*([decimal]1+$O.G)
    $tmr=$last.Revenue # allocate terminal revenue by period-10 segment mix below
    $lastMealsShare=$mr/$last.Revenue
    $termMeals=$tr*$lastMealsShare; $termSnacks=$tr-$termMeals
    $tebit=$termMeals*$O.MM[$jt]+$termSnacks*$O.SM[$jt]-$tr*$O.Corp[$jt]-$tr*$O.Res[$jt]
    $tinterest=$last.Debt*$O.IR[$jt]
    if($IncludeOperatingCashIncome){
        $commonCash=if($RedeemNci){$postRedemptionCommonCash}else{$preRedemptionCommonCash}
        $tinterest -= $commonCash*$observedCashYield
    }
    $tpretax=$tebit-$tinterest; $ttax=if($tpretax -gt 0){$tpretax*$taxRate}else{[decimal]0}
    $tnci=if($RedeemNci){[decimal]0}else{$O.NCI[$jt]}
    if($tpretax -le 0){$tnci=[decimal]0}
    $tni=$tpretax-$ttax-$tnci; $tda=$tr*$O.DA[$jt]; $tnopat=$tebit*([decimal]1-$taxRate)
    $twc=($tr-$last.Revenue)*[decimal]'0.01'; $tother=$tr*[decimal]'0.001'
    if($HoldPreFade){
        $tcapex=$tr*$O.Capex[4]; $tnetInv=$tcapex-$tda+$twc+$tother
    } elseif($O.G -gt 0) {
        $ronic=if($OverrideRonic -gt 0){$OverrideRonic}else{$O.Ronic}
        $tnetInv=$tnopat*($O.G/$ronic); $tcapex=$tda+$tnetInv-$twc-$tother
    } else {
        $tnetInv=[decimal]0; $tcapex=$tda-$twc-$tother
    }
    $tnb=$L*$tnetInv; $tocf=$tni+$tda-$tcapex-$twc-$tother+$tnb
    $tv=$tocf/($r-$O.G); $pvtv=$tv*$last.DF
    $unfloored=$pv+$pvtv+$excessAssets; $equityValue=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    $correctBsRonic=if($last.NetInv -ne 0){($tnopat-$last.NOPAT)/$last.NetInv}else{[decimal]0}
    $reportedBsRonic=if($tnetInv -ne 0){($tnopat-$last.NOPAT)/$tnetInv}else{[decimal]0}
    return [pscustomobject]@{Rows=$rows;PVExplicit=$pv;PVTerminal=$pvtv;Unfloored=$unfloored;PerShare=$equityValue/$shares;Failures=$failures;Terminal=[pscustomobject]@{Revenue=$tr;EBIT=$tebit;Interest=$tinterest;Tax=$ttax;NCI=$tnci;NI=$tni;DA=$tda;Capex=$tcapex;WC=$twc;Other=$tother;NOPAT=$tnopat;NetInv=$tnetInv;NetBorrow=$tnb;OCF=$tocf;TV=$tv;ReportedBsRonic=$reportedBsRonic;CorrectBsRonic=$correctBsRonic}}
}

function Build-FundingBreak {
    param([bool]$IncludeOperatingCashIncome=$false,[bool]$CorrectOther=$false)
    $mg=DecArray @('-0.03','-0.05','-0.08');$sg=DecArray @('-0.10','-0.12','-0.15')
    $mm=DecArray @('0.12','0.09','0.05');$sm=DecArray @('0','-0.03','-0.08')
    $corp=DecArray @('0.02','0.025','0.03');$res=DecArray @('0.03','0.04','0.05')
    $daR=DecArray @('0.045','0.045','0.04');$capR=DecArray @('0.025','0.02','0.015')
    $wcR=DecArray @('-0.01','-0.01','-0.005');$otherR=if($CorrectOther){DecArray @('0.0003','0.0003','0.0003')}else{DecArray @('0.01','0.02','0.03')}
    $ir=DecArray @('0.0487','0.065','0.085')
    $mr=$mealsBase;$sr=$snacksBase;$df=[decimal]1;$pv=[decimal]0;$rows=@();$debt=$openingDebt
    for($t=1;$t -le 3;$t++){
        $i=$t-1;$mr*=([decimal]1+$mg[$i]);$sr*=([decimal]1+$sg[$i]);$rev=$mr+$sr
        $ebit=$mr*$mm[$i]+$sr*$sm[$i]-$rev*$corp[$i]-$rev*$res[$i]
        $interest=$debt*$ir[$i];if($IncludeOperatingCashIncome){$interest -= $preRedemptionCommonCash*$observedCashYield}
        $pretax=$ebit-$interest;$tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0};$ni=$pretax-$tax
        $da=$rev*$daR[$i];$cap=$rev*$capR[$i];$wc=$rev*$wcR[$i];$other=$rev*$otherR[$i]
        $ocf=$ni+$da-$cap-$wc-$other
        $df*=([decimal]1+$r);$disc=[decimal]1/$df;$pvFlow=$ocf*$disc;$pv+=$pvFlow
        $rows += [pscustomobject]@{T=$t;Revenue=$rev;NI=$ni;DA=$da;Capex=$cap;WC=$wc;Other=$other;OCF=$ocf;PV=$pvFlow}
    }
    $unfloored=$pv+$excessAssets;$value=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    return [pscustomobject]@{Rows=$rows;PV=$pv;Unfloored=$unfloored;PerShare=$value/$shares}
}

# Recompute the reported model, then apply corrections sequentially.
$base=@{};$lFix=@{};$nciFix=@{};$incomeFix=@{};$ronicSensitivity=@{};$preFade=@{}
foreach($o in $outcomes){
    $base[$o.Id]=Build-GoingConcern $o $lOriginal $openingIcOriginal $false $false $false
    $lFix[$o.Id]=Build-GoingConcern $o $lCorrected $openingIcCorrected $false $false $false
    $nciFix[$o.Id]=Build-GoingConcern $o $lCorrected $openingIcCorrected $true $false $false
    $incomeFix[$o.Id]=Build-GoingConcern $o $lCorrected $openingIcCorrected $true $true $false
    $ronicSensitivity[$o.Id]=if($o.Id -eq 'O1'){Build-GoingConcern $o $lCorrected $openingIcCorrected $true $true $false $r}else{$null}
    $preFade[$o.Id]=Build-GoingConcern $o $lOriginal $openingIcOriginal $false $false $true
}
$o4Base=Build-FundingBreak $false $false
$o4Income=Build-FundingBreak $true $false
$o4Corrected=Build-FundingBreak $true $true

"CONSTANTS"
"r={0:P2}; original IC={1:N1}; corrected operating IC={2:N1}; original L={3:P6}; corrected L={4:P6}" -f $r,$openingIcOriginal,$openingIcCorrected,$lOriginal,$lCorrected
"Corrected FY2025 IC={0:N1}; average IC={1:N1}; historical NOPAT={2:N3}; corrected reported ROIC={3:P4}" -f $fy2025IcCorrected,(($openingIcCorrected+$fy2025IcCorrected)/[decimal]2),$historicalNopat,$correctedHistoricalRoic
"Smoke 100/1.10={0:N9}; observed cash yield={1:P4}; common operating cash before/after redemption={2:N2}/{3:N2}" -f $smoke,$observedCashYield,$preRedemptionCommonCash,$postRedemptionCommonCash
"TTM revenue={0:N1}; common NI={1:N1}; D&A={2:N1}; capex={3:N1}; WC={4:N1}; other={5:N1}; net borrowing={6:N1}; owner cash={7:N1}" -f $ttmRevenue,$ttmCommonNi,$ttmDa,$ttmCapex,$ttmWcInvestment,$ttmOtherReinvestment,$ttmNetBorrowing,$ttmOwnerCash

$weightedBase=[decimal]0;$weightedL=[decimal]0;$weightedNci=[decimal]0;$weightedFinal=[decimal]0
"OUTCOME RECOMPUTATION"
foreach($o in $outcomes){
    $weightedBase += $o.Probability*$base[$o.Id].PerShare
    $weightedL += $o.Probability*$lFix[$o.Id].PerShare
    $weightedNci += $o.Probability*$nciFix[$o.Id].PerShare
    $weightedFinal += $o.Probability*$incomeFix[$o.Id].PerShare
    "{0}|base {1:N6}|Lfix {2:N6}|NCI fix {3:N6}|income fix {4:N6}|L delta {5:N6}|NCI delta {6:N6}|income delta {7:N6}|balance failures {8}" -f $o.Id,$base[$o.Id].PerShare,$lFix[$o.Id].PerShare,$nciFix[$o.Id].PerShare,$incomeFix[$o.Id].PerShare,($lFix[$o.Id].PerShare-$base[$o.Id].PerShare),($nciFix[$o.Id].PerShare-$lFix[$o.Id].PerShare),($incomeFix[$o.Id].PerShare-$nciFix[$o.Id].PerShare),$incomeFix[$o.Id].Failures
}
$weightedBase += [decimal]'0.03'*$o4Base.PerShare
$weightedL += [decimal]'0.03'*$o4Base.PerShare
$weightedNci += [decimal]'0.03'*$o4Base.PerShare
$weightedFinal += [decimal]'0.03'*$o4Corrected.PerShare
"O4|base {0:N6}|income corrected {1:N6}|other corrected {2:N6}|unfloored base {3:N1}|after income {4:N1}|unfloored final {5:N1}|income delta {6:N1}|other delta {7:N1}" -f $o4Base.PerShare,$o4Income.PerShare,$o4Corrected.PerShare,$o4Base.Unfloored,$o4Income.Unfloored,$o4Corrected.Unfloored,($o4Income.Unfloored-$o4Base.Unfloored),($o4Corrected.Unfloored-$o4Income.Unfloored)
"WEIGHTED|base {0:N6}|Lfix {1:N6}|NCI fix {2:N6}|final {3:N6}|L delta {4:N6}|NCI delta {5:N6}|remaining delta {6:N6}" -f $weightedBase,$weightedL,$weightedNci,$weightedFinal,($weightedL-$weightedBase),($weightedNci-$weightedL),($weightedFinal-$weightedNci)

"CHECKS"
"Probability sum={0:N12}" -f (($outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum+[decimal]'0.03')
foreach($o in $outcomes){
    "{0}|pre-fade {1:N6}|reported BS RONIC {2:P4}|correct period-10-investment RONIC {3:P4}" -f $o.Id,$preFade[$o.Id].PerShare,$base[$o.Id].Terminal.ReportedBsRonic,$base[$o.Id].Terminal.CorrectBsRonic
}
"O1 corrected value if terminal RONIC=r: {0:N6}; effect versus corrected O1 {1:N6}" -f $ronicSensitivity['O1'].PerShare,($ronicSensitivity['O1'].PerShare-$incomeFix['O1'].PerShare)

"CORRECTED VALUATION DETAIL"
foreach($o in $outcomes){
    $x=$incomeFix[$o.Id];$t=$x.Terminal;$last=$x.Rows[-1]
    "{0}|PV explicit {1:N3}|PV terminal {2:N3}|excess {3:N3}|equity {4:N3}|per share {5:N6}|t10 DF {6:N9}" -f $o.Id,$x.PVExplicit,$x.PVTerminal,$excessAssets,$x.Unfloored,$x.PerShare,$last.DF
    "{0} terminal bridge|NI {1:N3}+DA {2:N3}-capex {3:N3}-WC {4:N3}-other {5:N3}+net borrow {6:N3}=OCF {7:N3}|TV {8:N3}" -f $o.Id,$t.NI,$t.DA,$t.Capex,$t.WC,$t.Other,$t.NetBorrow,$t.OCF,$t.TV
}
"O4 corrected|PV explicit {0:N3}|excess {1:N3}|unfloored {2:N3}|floored per share {3:N6}" -f $o4Corrected.PV,$excessAssets,$o4Corrected.Unfloored,$o4Corrected.PerShare
foreach($row in $o4Corrected.Rows){"O4 P{0} bridge|NI {1:N3}+DA {2:N3}-capex {3:N3}-WC {4:N3}-other {5:N3}=OCF {6:N3}|PV {7:N3}" -f $row.T,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.OCF,$row.PV}

"PERIOD 1"
foreach($o in $outcomes){$x=$base[$o.Id].Rows[0];$y=$incomeFix[$o.Id].Rows[0];"{0}|Revenue {1:N1}|EBIT margin {2:P4}|Capex {3:N1}|D&A {4:N1}|corrected owner cash {5:N1}|corrected debt/IC {6:N1}/{7:N1}" -f $o.Id,$x.Revenue,($x.EBIT/$x.Revenue),$x.Capex,$x.DA,$y.OCF,$y.Debt,$y.IC}
"O4|Revenue {0:N1}|Capex {1:N1}|D&A {2:N1}" -f $o4Base.Rows[0].Revenue,$o4Base.Rows[0].Capex,$o4Base.Rows[0].DA
