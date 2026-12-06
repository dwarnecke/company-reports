# LPL Financial Holdings Inc. (LPLA) compare-stage calculations.
# Units are USD millions except per-share amounts, percentages and dates.

$ErrorActionPreference='Stop'
$known=[decimal]2+[decimal]3
if($known -ne [decimal]5){throw 'Decimal arithmetic test failed.'}

# Reuse the corrected model left by the refute stage, suppressing its report output.
. .\04-refute-recompute.ps1 | Out-Null

function Get-O5Rows {
    $assets=$correctedOpeningAssets; $debt=$openingDebt; $rows=@()
    $nna=A '-12,-20'; $market=A '-10,-10'; $yield=A '20,16'; $gpMargin=A '28,25'; $ebitMargin=A '5,-10'; $interestRate=A '8,12'
    $dandaRatio=A '17.6,14'; $capexRatio=A '8,4'; $wcRatio=A '-3,-5'; $loanCashRatio=A '2,0'; $loanAmortRatio=A '8,10'; $otherRatio=A '20,25'
    for($i=0;$i -lt 2;$i++){
        $growth=P ($nna[$i]+$market[$i]); $endAssets=$assets*([decimal]1+$growth); $average=($assets+$endAssets)/[decimal]2
        $gp=$average*$yield[$i]/[decimal]10000; $revenue=$gp/(P $gpMargin[$i]); $ebit=$gp*(P $ebitMargin[$i]); $interest=$debt*(P $interestRate[$i]); $ni=$ebit-$interest
        $danda=$gp*(P $dandaRatio[$i]); $capex=$gp*(P $capexRatio[$i]); $wc=$gp*(P $wcRatio[$i]); $loanCash=$gp*(P $loanCashRatio[$i]); $loanAmort=$gp*(P $loanAmortRatio[$i]); $other=$gp*(P $otherRatio[$i])
        $ownerCash=$ni+$danda-$capex-$wc-$loanCash+$loanAmort-$other
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;GP=$gp;NI=$ni;DandA=$danda;OwnerCash=$ownerCash}
        $assets=$endAssets
    }
    $rows
}

$o5Rows=Get-O5Rows

# QDD Research data-aggregator consensus dated 2026-11-05.
# EPS is normalized; net income below is EPS rebased onto this run's constant shares.
$fy26Revenue=D '20832'; $fy27Revenue=D '23535'; $fy28Revenue=D '26234'
$fy26Eps=D '23.52'; $fy27Eps=D '29.55'; $fy28Eps=D '34.91'
$days2026=D '365'; $days2027=D '365'; $days2028=D '366'
$p1Days2026=D '46'; $p1Days2027=D '319'
$p2Days2027=D '46'; $p2Days2028=D '320'

$consensusP1Revenue=$fy26Revenue*$p1Days2026/$days2026+$fy27Revenue*$p1Days2027/$days2027
$consensusP2Revenue=$fy27Revenue*$p2Days2027/$days2027+$fy28Revenue*$p2Days2028/$days2028
$consensusP1Eps=$fy26Eps*$p1Days2026/$days2026+$fy27Eps*$p1Days2027/$days2027
$consensusP2Eps=$fy27Eps*$p2Days2027/$days2027+$fy28Eps*$p2Days2028/$days2028
$consensusP1Ni=$consensusP1Eps*$shares; $consensusP2Ni=$consensusP2Eps*$shares

# Probability-weighted corrected model periods 1 and 2.
$model=@{}
foreach($period in 1,2){
    $revenue=[decimal]0; $ni=[decimal]0
    foreach($x in $results){$row=$x.Corrected.Rows[$period-1]; $revenue+=$x.Scenario.Prob*$row.Revenue; $ni+=$x.Scenario.Prob*$row.NI}
    $o5=$o5Rows[$period-1]; $revenue+=(D '0.02')*$o5.Revenue; $ni+=(D '0.02')*$o5.NI
    $model[$period]=[pscustomobject]@{Revenue=$revenue;NI=$ni;EPS=$ni/$shares}
}

$o2=$results | Where-Object {$_.Scenario.ID -eq 'O2'}
$o2Rows=@{
    1=$o2.Corrected.Rows[0]
    2=$o2.Corrected.Rows[1]
}

# Basis split: QDD's 2025 normalized EPS of $20.09 exactly matches LPL's
# adjusted-EPS figure. LPL's definition retains SBC but excludes acquired-intangible
# amortization and acquisition costs. The model also retains SBC and normalizes
# acquisition costs, so only intangible amortization is a quantifiable basis item.
$ttmIntangibleShare=(D '293.208')/(D '731.176')
$gapRows=@()
foreach($period in 1,2){
    $consNi=if($period -eq 1){$consensusP1Ni}else{$consensusP2Ni}
    $consRev=if($period -eq 1){$consensusP1Revenue}else{$consensusP2Revenue}
    $row=$o2Rows[$period]
    $taxRate=if($period -eq 1){D '0.265'}else{D '0.263'}
    $sbc=[decimal]0
    $intangibleAmort=$row.DandA*$ttmIntangibleShare
    $basis=$intangibleAmort*([decimal]1-$taxRate)
    $gap=$consNi-$row.NI
    $scale=($consRev-$row.Revenue)*($row.NI/$row.Revenue)
    $margin=$gap-$basis-$scale
    $gapRows += [pscustomobject]@{Period=$period;Gap=$gap;Basis=$basis;SBC=$sbc;Intangible=$intangibleAmort;Scale=$scale;Margin=$margin}
}
$consensusAlignedPv=[decimal]0
foreach($gapRow in $gapRows){$consensusAlignedPv+=($gapRow.Scale+$gapRow.Margin)*(Discount $gapRow.Period $r)}
$consensusAlignedO2PerShare=$consensusAlignedPv/$shares
$consensusAlignedWeightedEffect=(D '0.45')*$consensusAlignedO2PerShare

# Morningstar-style moat-life diagnostic: retain the model through period 10,
# then linearly fade NOPAT/opening invested capital to r over 15 years, followed
# by a perpetuity at r. All other model conventions stay unchanged.
function Get-FadedValue($x){
    $base=$x.Corrected; $s=$x.Scenario; $last=$base.Rows[-1]
    $ic=$last.IC; $debt=$last.Debt; $tax=P $s.Tax[9]; $interestRate=P $s.Interest[9]
    $startReturn=$base.TerminalReturn; $pvFade=[decimal]0
    for($j=0;$j -lt 15;$j++){
        $t=11+$j; $fraction=[decimal]$j/[decimal]14
        $ronic=$startReturn+($r-$startReturn)*$fraction
        $ebit=$ronic*$ic/([decimal]1-$tax); $interest=$debt*$interestRate; $pretax=$ebit-$interest
        $ni=if($pretax -gt 0){$pretax*([decimal]1-$tax)}else{$pretax}
        $netInvestment=$ic*$g; $borrowing=$L*$netInvestment
        $ownerCash=$ni-$netInvestment+$borrowing
        $pvFade+=$ownerCash*(Discount $t $r)
        $ic+=$netInvestment; $debt+=$borrowing
    }
    $terminalEbit=$r*$ic/([decimal]1-$tax); $terminalInterest=$debt*$interestRate; $terminalPretax=$terminalEbit-$terminalInterest
    $terminalNi=if($terminalPretax -gt 0){$terminalPretax*([decimal]1-$tax)}else{$terminalPretax}
    $terminalNetInvestment=$ic*$g; $terminalBorrowing=$L*$terminalNetInvestment
    $terminalOwnerCash=$terminalNi-$terminalNetInvestment+$terminalBorrowing
    $terminalValue=$terminalOwnerCash/($r-$g)
    $equity=$base.PVExplicit+$pvFade+$terminalValue*(Discount 25 $r)+$excessAssets
    $equity/$shares
}

$fadeWeighted=[decimal]0; $fadeRows=@()
foreach($x in $results){
    $value=Get-FadedValue $x; $effect=$value-$x.Corrected.PerShare
    $fadeRows += [pscustomobject]@{ID=$x.Scenario.ID;Value=$value;Effect=$effect}
    $fadeWeighted+=$x.Scenario.Prob*$value
}
$fadeWeighted+=(D '0.02')*(D '0')
$correctedWeighted=D '368.516300'
$morningstarAnalystFairValue=D '543.00'
$morningstarQuantFairValue=D '371.34'
$glsFairValue=D '498.45'
$morningstarImpliedShares=(D '25980')/(D '329.94')
$equityAtRunValue=$correctedWeighted*$shares
$valueAtMorningstarShares=$equityAtRunValue/$morningstarImpliedShares
$o1Value=($results | Where-Object {$_.Scenario.ID -eq 'O1'}).Corrected.PerShare
$cashSweepBalance=D '53800'
$cashPricingCut=D '0.005'
$cashPricingPretax=$cashSweepBalance*$cashPricingCut
$cashPricingAfterTax=$cashPricingPretax*([decimal]1-(D '0.265'))
$cashPricingEps=$cashPricingAfterTax/$shares

"Known decimal test: 2 + 3 = $known"
"CONSENSUS REBASE"
"P1 consensus revenue=$(R2 $consensusP1Revenue); NI=$(R2 $consensusP1Ni); EPS=$(R2 $consensusP1Eps)"
"P2 consensus revenue=$(R2 $consensusP2Revenue); NI=$(R2 $consensusP2Ni); EPS=$(R2 $consensusP2Eps)"
foreach($period in 1,2){
    $row=$model[$period]; $o2row=$o2Rows[$period]
    "P$period weighted model revenue=$(R2 $row.Revenue); NI=$(R2 $row.NI); EPS=$(R2 $row.EPS)"
    "P$period O2 revenue=$(R2 $o2row.Revenue); NI=$(R2 $o2row.NI); EPS=$(R2 ($o2row.NI/$shares))"
}
"GAP SPLIT"
$gapRows | ForEach-Object {"P$($_.Period) gap=$(R2 $_.Gap); basis=$(R2 $_.Basis) [SBC pre-tax=$(R2 $_.SBC), intangible pre-tax=$(R2 $_.Intangible)]; scale=$(R2 $_.Scale); margin=$(R2 $_.Margin); check=$(R2 ($_.Basis+$_.Scale+$_.Margin))"}
"Aligned P1-P2 NI diagnostic: O2/share=$(R2 $consensusAlignedO2PerShare); weighted effect=$(R2 $consensusAlignedWeightedEffect); PV=$([math]::Round([double]$consensusAlignedPv,2))"
"MORNINGSTAR BRIDGE"
"Published analyst FVE=$morningstarAnalystFairValue; gap to run=$([math]::Round([double]($morningstarAnalystFairValue-$correctedWeighted),2))"
"Single O1 path=$([math]::Round([double]$o1Value,2)); effect=$([math]::Round([double]($o1Value-$correctedWeighted),2))"
"Morningstar implied shares=$morningstarImpliedShares; value at those shares=$([math]::Round([double]$valueAtMorningstarShares,2)); effect=$([math]::Round([double]($valueAtMorningstarShares-$correctedWeighted),2))"
$fadeRows | ForEach-Object {"$($_.ID) 15-year fade value=$([math]::Round([double]$_.Value,2)); effect=$([math]::Round([double]$_.Effect,2))"}
"Weighted 15-year fade value=$([math]::Round([double]$fadeWeighted,2)); effect=$([math]::Round([double]($fadeWeighted-$correctedWeighted),2))"
"Quant FVE gap=$([math]::Round([double]($morningstarQuantFairValue-$correctedWeighted),2)); GLS gap=$([math]::Round([double]($glsFairValue-$correctedWeighted),2))"
"50bp cash-pricing diagnostic: pretax=$(R2 $cashPricingPretax); after-tax=$(R2 $cashPricingAfterTax); EPS=$(R2 $cashPricingEps)"
