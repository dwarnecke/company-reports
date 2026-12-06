# CPB Stage 06: final independent review of refute-corrected outcomes
# Units are USD millions except per-share values; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load the recorded drivers and constants, suppressing the prior-stage report.
. .\04-refute-recompute.ps1 | Out-Null

# Required decimal arithmetic smoke test.
$smoke=[decimal]100/[decimal]1.10
if([math]::Abs([double]($smoke-[decimal]90.90909090909090909090909091)) -gt 0.000000001){
    throw 'Decimal arithmetic smoke test failed.'
}

# Independent implementation of the going-concern calculation. This function
# does not call the refute-stage Build-GoingConcern function.
function Review-GoingConcern {
    param(
        [object]$O,
        [decimal]$FinancingShare,
        [decimal]$OpeningInvestedCapital,
        [bool]$Redeem,
        [bool]$CashIncome
    )
    $meals=$mealsBase;$snacks=$snacksBase;$debt=$openingDebt;$ic=$OpeningInvestedCapital
    $discountAccum=[decimal]1;$pvExplicit=[decimal]0;$rows=@();$balanceFailures=0
    for($t=1;$t -le 10;$t++){
        $i=$t-1
        $meals*=([decimal]1+$O.MG[$i]);$snacks*=([decimal]1+$O.SG[$i]);$revenue=$meals+$snacks
        $ebit=$meals*$O.MM[$i]+$snacks*$O.SM[$i]-$revenue*$O.Corp[$i]-$revenue*$O.Res[$i]
        $interest=$debt*$O.IR[$i]
        if($CashIncome){
            $cashBase=if($Redeem -and $t -ge 5){$postRedemptionCommonCash}else{$preRedemptionCommonCash}
            $interest-=$cashBase*$observedCashYield
        }
        $pretax=$ebit-$interest;$tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0}
        $nci=if($Redeem -and $t -ge 5){[decimal]0}else{$O.NCI[$i]}
        if($pretax -le 0){$nci=[decimal]0}
        $ni=$pretax-$tax-$nci
        $da=$revenue*$O.DA[$i];$capex=$revenue*$O.Capex[$i];$wc=$revenue*$O.WC[$i];$other=$revenue*$O.Other[$i]
        $netInvestment=$capex-$da+$wc+$other;$netBorrowing=$FinancingShare*$netInvestment
        $redemption=if($Redeem -and $t -eq 4){[decimal]357}else{[decimal]0}
        $ownerCash=$ni+$da-$capex-$wc-$other+$netBorrowing-$redemption
        $debtEnd=$debt+$netBorrowing;$icEnd=$ic+$netInvestment;$commonFunding=$icEnd-$debtEnd
        $discountAccum*=([decimal]1+$r);$discountFactor=[decimal]1/$discountAccum
        $pv=$ownerCash*$discountFactor;$pvExplicit+=$pv
        if([math]::Abs([double]($ownerCash-($ni+$da-$capex-$wc-$other+$netBorrowing-$redemption))) -gt 0.000001){$balanceFailures++}
        if([math]::Abs([double]($icEnd-($ic+$netInvestment))) -gt 0.000001){$balanceFailures++}
        if([math]::Abs([double]($commonFunding-($icEnd-$debtEnd))) -gt 0.000001){$balanceFailures++}
        $rows += [pscustomobject]@{T=$t;EndDate=$valuationDate.AddYears($t);Revenue=$revenue;EBIT=$ebit;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;Redemption=$redemption;OwnerCash=$ownerCash;Debt=$debtEnd;IC=$icEnd;DF=$discountFactor;PV=$pv;NOPAT=$ebit*([decimal]1-$taxRate)}
        $debt=$debtEnd;$ic=$icEnd
    }
    $last=$rows[-1];$terminalRevenue=$last.Revenue*([decimal]1+$O.G)
    $mealsShare=$meals/$last.Revenue;$terminalMeals=$terminalRevenue*$mealsShare;$terminalSnacks=$terminalRevenue-$terminalMeals
    $terminalEbit=$terminalMeals*$O.MM[9]+$terminalSnacks*$O.SM[9]-$terminalRevenue*$O.Corp[9]-$terminalRevenue*$O.Res[9]
    $terminalInterest=$last.Debt*$O.IR[9]
    if($CashIncome){$terminalInterest-=$postRedemptionCommonCash*$observedCashYield}
    $terminalPretax=$terminalEbit-$terminalInterest;$terminalTax=if($terminalPretax -gt 0){$terminalPretax*$taxRate}else{[decimal]0}
    $terminalNci=if($Redeem){[decimal]0}else{$O.NCI[9]};if($terminalPretax -le 0){$terminalNci=[decimal]0}
    $terminalNi=$terminalPretax-$terminalTax-$terminalNci;$terminalDa=$terminalRevenue*$O.DA[9]
    $terminalNopat=$terminalEbit*([decimal]1-$taxRate);$terminalWc=($terminalRevenue-$last.Revenue)*[decimal]'0.01';$terminalOther=$terminalRevenue*[decimal]'0.001'
    if($O.G -gt 0){$terminalNetInvestment=$terminalNopat*($O.G/$O.Ronic)}else{$terminalNetInvestment=[decimal]0}
    $terminalCapex=$terminalDa+$terminalNetInvestment-$terminalWc-$terminalOther
    $terminalBorrowing=$FinancingShare*$terminalNetInvestment
    $terminalOwnerCash=$terminalNi+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalBorrowing
    $terminalValue=$terminalOwnerCash/($r-$O.G);$pvTerminal=$terminalValue*$last.DF
    $unfloored=$pvExplicit+$pvTerminal+$excessAssets;$equity=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    $correctRonic=if($last.NetInvestment -ne 0){($terminalNopat-$last.NOPAT)/$last.NetInvestment}else{[decimal]0}
    [pscustomobject]@{Rows=$rows;PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;Unfloored=$unfloored;PerShare=$equity/$shares;TerminalOwnerCash=$terminalOwnerCash;TerminalValue=$terminalValue;CorrectRonic=$correctRonic;Failures=$balanceFailures}
}

# Independent implementation of the no-terminal funding-break path.
function Review-FundingBreak([bool]$CashIncome,[decimal]$OtherRate){
    $mg=DecArray @('-0.03','-0.05','-0.08');$sg=DecArray @('-0.10','-0.12','-0.15')
    $mm=DecArray @('0.12','0.09','0.05');$sm=DecArray @('0','-0.03','-0.08')
    $corp=DecArray @('0.02','0.025','0.03');$res=DecArray @('0.03','0.04','0.05')
    $daR=DecArray @('0.045','0.045','0.04');$capR=DecArray @('0.025','0.02','0.015');$wcR=DecArray @('-0.01','-0.01','-0.005')
    $ir=DecArray @('0.0487','0.065','0.085');$meals=$mealsBase;$snacks=$snacksBase;$debt=$openingDebt;$df=[decimal]1;$pv=[decimal]0;$rows=@()
    for($t=1;$t -le 3;$t++){
        $i=$t-1;$meals*=([decimal]1+$mg[$i]);$snacks*=([decimal]1+$sg[$i]);$revenue=$meals+$snacks
        $ebit=$meals*$mm[$i]+$snacks*$sm[$i]-$revenue*$corp[$i]-$revenue*$res[$i]
        $interest=$debt*$ir[$i];if($CashIncome){$interest-=$preRedemptionCommonCash*$observedCashYield}
        $pretax=$ebit-$interest;$tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0};$ni=$pretax-$tax
        $da=$revenue*$daR[$i];$capex=$revenue*$capR[$i];$wc=$revenue*$wcR[$i];$other=$revenue*$OtherRate
        $ownerCash=$ni+$da-$capex-$wc-$other;$df*=([decimal]1+$r);$pvFlow=$ownerCash/$df;$pv+=$pvFlow
        $rows += [pscustomobject]@{T=$t;EndDate=$valuationDate.AddYears($t);Revenue=$revenue;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;OwnerCash=$ownerCash;PV=$pvFlow}
    }
    $unfloored=$pv+$excessAssets;$equity=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    [pscustomobject]@{Rows=$rows;PV=$pv;Unfloored=$unfloored;PerShare=$equity/$shares}
}

# Recompute each sequential refute finding from the recorded drivers.
$reviewBase=@{};$reviewR1=@{};$reviewR2=@{};$reviewFinal=@{}
foreach($o in $outcomes){
    $reviewBase[$o.Id]=Review-GoingConcern $o $lOriginal $openingIcOriginal $false $false
    $reviewR1[$o.Id]=Review-GoingConcern $o $lCorrected $openingIcCorrected $false $false
    $reviewR2[$o.Id]=Review-GoingConcern $o $lCorrected $openingIcCorrected $true $false
    $reviewFinal[$o.Id]=Review-GoingConcern $o $lCorrected $openingIcCorrected $true $true
}
$reviewO4Base=Review-FundingBreak $false ([decimal]'0.01') # Separate historical check below uses original varying rates.

# Exact O4 rebuild with original 1%, 2%, 3% other rates for sequential effects.
function Review-FundingBreakOriginal([bool]$CashIncome,[bool]$CorrectOther){
    $mg=DecArray @('-0.03','-0.05','-0.08');$sg=DecArray @('-0.10','-0.12','-0.15');$mm=DecArray @('0.12','0.09','0.05');$sm=DecArray @('0','-0.03','-0.08')
    $corp=DecArray @('0.02','0.025','0.03');$res=DecArray @('0.03','0.04','0.05');$daR=DecArray @('0.045','0.045','0.04');$capR=DecArray @('0.025','0.02','0.015');$wcR=DecArray @('-0.01','-0.01','-0.005');$ir=DecArray @('0.0487','0.065','0.085')
    $otherR=if($CorrectOther){DecArray @('0.0003','0.0003','0.0003')}else{DecArray @('0.01','0.02','0.03')}
    $meals=$mealsBase;$snacks=$snacksBase;$debt=$openingDebt;$df=[decimal]1;$pv=[decimal]0;$rows=@()
    for($t=1;$t -le 3;$t++){$i=$t-1;$meals*=([decimal]1+$mg[$i]);$snacks*=([decimal]1+$sg[$i]);$rev=$meals+$snacks;$ebit=$meals*$mm[$i]+$snacks*$sm[$i]-$rev*$corp[$i]-$rev*$res[$i];$interest=$debt*$ir[$i];if($CashIncome){$interest-=$preRedemptionCommonCash*$observedCashYield};$pretax=$ebit-$interest;$tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0};$ni=$pretax-$tax;$da=$rev*$daR[$i];$capex=$rev*$capR[$i];$wc=$rev*$wcR[$i];$other=$rev*$otherR[$i];$ocf=$ni+$da-$capex-$wc-$other;$df*=([decimal]1+$r);$pvFlow=$ocf/$df;$pv+=$pvFlow;$rows += [pscustomobject]@{T=$t;Revenue=$rev;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;OwnerCash=$ocf;PV=$pvFlow}}
    $unfloored=$pv+$excessAssets;$equity=if($unfloored -gt 0){$unfloored}else{[decimal]0};[pscustomobject]@{Rows=$rows;PV=$pv;Unfloored=$unfloored;PerShare=$equity/$shares}
}
$reviewO4Original=Review-FundingBreakOriginal $false $false
$reviewO4Income=Review-FundingBreakOriginal $true $false
$reviewO4Final=Review-FundingBreakOriginal $true $true

# Weighted values and exact effect checks.
function Weighted-Value([hashtable]$Set,[decimal]$O4Value){
    $sum=[decimal]0
    foreach($o in $outcomes){$sum+=$o.Probability*$Set[$o.Id].PerShare}
    $sum+=[decimal]'0.03'*$O4Value
    return $sum
}
$wBase=Weighted-Value $reviewBase $reviewO4Original.PerShare
$wR1=Weighted-Value $reviewR1 $reviewO4Original.PerShare
$wR2=Weighted-Value $reviewR2 $reviewO4Original.PerShare
$wFinal=Weighted-Value $reviewFinal $reviewO4Final.PerShare
$probSum=($outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum+[decimal]'0.03'

# Bare-array JSON payload and structural/value validation.
$json=@'
[
  {"name": "Brand Renewal", "probability": 0.28, "fair_value": 32.41},
  {"name": "Portfolio Reset", "probability": 0.46, "fair_value": 20.28},
  {"name": "Elasticity Trap", "probability": 0.23, "fair_value": 8.95},
  {"name": "Funding Break", "probability": 0.03, "fair_value": 0.00}
]
'@
$parsed=$json | ConvertFrom-Json
if($parsed.Count -ne 4){throw 'JSON outcome count mismatch.'}
$expectedNames=@('Brand Renewal','Portfolio Reset','Elasticity Trap','Funding Break');$expectedP=@([decimal]'0.28',[decimal]'0.46',[decimal]'0.23',[decimal]'0.03');$expectedV=@([decimal]'32.41',[decimal]'20.28',[decimal]'8.95',[decimal]'0.00')
$jsonFailures=0
for($i=0;$i -lt 4;$i++){
    $props=@($parsed[$i].PSObject.Properties.Name)
    if($props.Count -ne 3 -or $props[0] -ne 'name' -or $props[1] -ne 'probability' -or $props[2] -ne 'fair_value'){$jsonFailures++}
    if($parsed[$i].name -ne $expectedNames[$i] -or [decimal]$parsed[$i].probability -ne $expectedP[$i] -or [decimal]$parsed[$i].fair_value -ne $expectedV[$i]){$jsonFailures++}
}
$roundedWeighted=[math]::Round([decimal]($expectedP[0]*$expectedV[0]+$expectedP[1]*$expectedV[1]+$expectedP[2]*$expectedV[2]+$expectedP[3]*$expectedV[3]),2,[MidpointRounding]::AwayFromZero)

"SMOKE|100/1.10={0:N12}" -f $smoke
"INPUTS|IC original={0:N6}|IC corrected={1:N6}|L original={2:P9}|L corrected={3:P9}|cash yield={4:P9}|route ratio={5:P9}" -f $openingIcOriginal,$openingIcCorrected,$lOriginal,$lCorrected,$observedCashYield,([decimal]3/[decimal]9744)
foreach($o in $outcomes){
    $id=$o.Id
    "{0}|base={1:N9}|R1={2:N9}|R2={3:N9}|R3-final={4:N9}|R1 effect={5:N9}|R2 effect={6:N9}|R3 effect={7:N9}|PV explicit={8:N6}|PV terminal={9:N6}|TV={10:N6}|RONIC={11:P9}|failures={12}" -f $id,$reviewBase[$id].PerShare,$reviewR1[$id].PerShare,$reviewR2[$id].PerShare,$reviewFinal[$id].PerShare,($reviewR1[$id].PerShare-$reviewBase[$id].PerShare),($reviewR2[$id].PerShare-$reviewR1[$id].PerShare),($reviewFinal[$id].PerShare-$reviewR2[$id].PerShare),$reviewFinal[$id].PVExplicit,$reviewFinal[$id].PVTerminal,$reviewFinal[$id].TerminalValue,$reviewFinal[$id].CorrectRonic,$reviewFinal[$id].Failures
}
"O4|original unfloored={0:N9}|cash-income unfloored={1:N9}|final unfloored={2:N9}|R3 effect/share unfloored={3:N9}|R4 effect/share unfloored={4:N9}|floored={5:N9}" -f $reviewO4Original.Unfloored,$reviewO4Income.Unfloored,$reviewO4Final.Unfloored,(($reviewO4Income.Unfloored-$reviewO4Original.Unfloored)/$shares),(($reviewO4Final.Unfloored-$reviewO4Income.Unfloored)/$shares),$reviewO4Final.PerShare
"WEIGHTED|base={0:N9}|R1={1:N9}|R2={2:N9}|final={3:N9}|R1 effect={4:N9}|R2 effect={5:N9}|R3+R4 effect={6:N9}" -f $wBase,$wR1,$wR2,$wFinal,($wR1-$wBase),($wR2-$wR1),($wFinal-$wR2)
"CHECKS|probability sum={0:N12}|rounded exact weighted={1:N2}|weighted from rounded JSON={2:N2}|JSON failures={3}" -f $probSum,[math]::Round($wFinal,2,[MidpointRounding]::AwayFromZero),$roundedWeighted,$jsonFailures
"JSON"
$json
