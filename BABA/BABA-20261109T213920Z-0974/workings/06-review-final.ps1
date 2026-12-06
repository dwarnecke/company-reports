# BABA review-stage independent rebuild and final-table/JSON validation
# Units: RMB millions except ratios and USD per ADS.

$ErrorActionPreference = 'Stop'
function RvD([string]$s) { [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function RvRound2([decimal]$x) { [math]::Round($x,2,[MidpointRounding]::AwayFromZero) }

$reviewKnown=(RvD '7.5')*(RvD '0.04')
if($reviewKnown-ne(RvD '0.300')){throw 'Decimal sanity test failed'}

# Filing-derived TTM baseline, re-entered from its three reported components.
$ttmRevenue=(RvD '1023670')+(RvD '268953')-(RvD '247652')
$ttmNI=(RvD '105904')+(RvD '10537')-(RvD '43116')
$ttmDA=((RvD '37067')+(RvD '10051'))+((RvD '11814')+(RvD '665'))-((RvD '6891')+(RvD '807'))
$ttmCapex=(RvD '126063')+(RvD '67678')-(RvD '38676')
function RvWC([decimal]$a,[decimal]$tax,[decimal]$ap,[decimal]$merchant,[decimal]$deferred){$a-$tax-$ap-$merchant-$deferred}
$wcMar25=RvWC (RvD '202175') (RvD '11638') (RvD '332537') (RvD '274') (RvD '68335')
$wcMar26=RvWC (RvD '251837') (RvD '10630') (RvD '359893') (RvD '236') (RvD '77415')
$wcJun25=RvWC (RvD '228197') (RvD '8939') (RvD '371624') (RvD '255') (RvD '68225')
$wcJun26=RvWC (RvD '296572') (RvD '9204') (RvD '412767') (RvD '233') (RvD '79439')
$ttmWCRaw=($wcMar26-$wcMar25)+($wcJun26-$wcMar26)-($wcJun25-$wcMar25)
$fy25Dividend=(RvD '4600')*(RvD '7.1636')
$fy26Dividend=(RvD '2500')*(RvD '6.7851')
$ttmWC=$ttmWCRaw+$fy26Dividend-$fy25Dividend
$ttmBorrow=((RvD '84228')-(RvD '78458')+(RvD '22276')+(RvD '10986'))+(RvD '11005')-(RvD '3287')
$ttmOwner=$ttmNI+$ttmDA-$ttmCapex-$ttmWC+$ttmBorrow
if($ttmRevenue-ne(RvD '1044971') -or $ttmNI-ne(RvD '73325') -or $ttmDA-ne(RvD '51899') -or $ttmCapex-ne(RvD '155065') -or $ttmWCRaw-ne(RvD '15775') -or $ttmBorrow-ne(RvD '46750')){throw 'TTM reconstruction failed'}

# Import only the recorded scenario drivers. All review formulas below are new.
$null = . "$PSScriptRoot\03-model-dcf.ps1"

$rate=(RvD '0.0488')+(RvD '0.0441')
$fx=RvD '6.6760'
$shares=RvD '2515205947.875'
$valuationDate=[datetime]'2026-11-09'
$juneDebt=RvD '266530'
$juneEquity=RvD '1049038'
$juneNCI=RvD '57272'
$juneMezz=RvD '7584'
$juneExcess=(RvD '474505')-(RvD '150000')+(RvD '254210')+(RvD '203207')-$fy26Dividend
$juneIC=$juneDebt+$juneEquity+$juneNCI+$juneMezz-$juneExcess
$leverage=$juneDebt/$juneIC
$juneNWC=(RvD '-205071')+$fy26Dividend
$latestQWC=($wcJun26-$wcMar26)+$fy26Dividend
$nwcRatioCorrection=$fy26Dividend/(RvD '1075812')
$cashSettledSBCRatio=((RvD '14821')-(RvD '11180'))/(RvD '1023670')
if($juneExcess-ne(RvD '764959.25') -or $juneIC-ne(RvD '615464.75')){throw 'June balance-sheet reconstruction failed'}

# Rebuild the 132-day June 30-November 9 bridge.
$bridgeFraction=(RvD '132')/(RvD '365')
$bridgeRevenue=(RvD '1075812')*$bridgeFraction
$bridgeEBIT=((RvD '27329')-(RvD '2962')-(RvD '665'))*(RvD '4')*$bridgeFraction
$bridgeInterest=$juneDebt*(RvD '0.0363')*$bridgeFraction
$bridgePretax=$bridgeEBIT-$bridgeInterest
$bridgeTax=if($bridgePretax-gt 0){$bridgePretax*(RvD '0.23')}else{RvD '0'}
$bridgeNCI=$bridgeRevenue*(RvD '0.0025')
$bridgeNI=$bridgePretax-$bridgeTax-$bridgeNCI
$bridgeDA=(RvD '49916')*$bridgeFraction
$bridgeCapex=(RvD '270712')*$bridgeFraction
$bridgeWC=$latestQWC*(RvD '4')*$bridgeFraction
$bridgeNetInvestment=$bridgeCapex-$bridgeDA+$bridgeWC
$bridgeBorrow=$leverage*$bridgeNetInvestment
$bridgeOwner=$bridgeNI-$bridgeNetInvestment+$bridgeBorrow
$valuationDebt=$juneDebt+$bridgeBorrow
$valuationFixed=(RvD '329197')+$bridgeCapex-$bridgeDA
$valuationNWC=$juneNWC+$bridgeWC
$legacyCapital=$juneIC-(RvD '329197')-$juneNWC
$valuationIC=$valuationFixed+$valuationNWC+$legacyCapital
$valuationExcess=(RvD '831977.5275')+$bridgeOwner
if([math]::Abs([double](($valuationDebt/$valuationIC)-$leverage))-gt 1e-12){throw 'Bridge leverage failed'}

function Invoke-RvScenario($s){
    $ecom=RvD '823448'; $cloud=RvD '193748'; $apps=RvD '13352'; $other=RvD '115212'
    $debt=$valuationDebt; $fixed=$valuationFixed; $nwc=$valuationNWC
    $factor=RvD '1'; $pvExplicit=RvD '0'; $cumPre=RvD '0'; $rows=@()
    for($i=0;$i-lt 10;$i++){
        $openingIC=$fixed+$nwc+$legacyCapital; $openingDebt=$debt; $openingEquity=$openingIC-$openingDebt
        $ecom*=(RvD '1')+$s.EcomGrowth[$i]; $cloud*=(RvD '1')+$s.CloudGrowth[$i]
        $apps*=(RvD '1')+$s.AppsGrowth[$i]; $other*=(RvD '1')+$s.OtherGrowth[$i]
        $revenue=($ecom+$cloud+$apps+$other)*((RvD '1')-$eliminationRatio)
        $ecomE=$ecom*$s.EcomMargin[$i]; $cloudE=$cloud*$s.CloudMargin[$i]
        $appsE=$apps*$s.AppsMargin[$i]; $otherE=$other*$s.OtherMargin[$i]
        $ebit=$ecomE+$cloudE+$appsE+$otherE-$revenue*($sbcRatios[$i]-$cashSettledSBCRatio)-$revenue*$amortRatios[$i]-$revenue*(RvD '0.003')
        $interest=$debt*$interestRates[$i]; $pretax=$ebit-$interest
        $tax=if($pretax-gt 0){$pretax*(RvD '0.23')}else{RvD '0'}
        $nciCharge=if($pretax-gt 0){$revenue*$s.NCIRatio}else{RvD '0'}
        $commonNI=$pretax-$tax-$nciCharge
        $da=$revenue*$s.DARatio[$i]; $capex=$revenue*$s.CapexRatio[$i]
        $closingNWC=$revenue*($s.NWCRatio[$i]+$nwcRatioCorrection)
        $wcInvestment=$closingNWC-$nwc; $netInvestment=$capex-$da+$wcInvestment
        $borrowing=$leverage*$netInvestment; $owner=$commonNI-$netInvestment+$borrowing; $preBorrow=$owner-$borrowing
        $debt+=$borrowing; $fixed+=$capex-$da; $nwc=$closingNWC
        $ic=$fixed+$nwc+$legacyCapital; $equity=$ic-$debt
        if([math]::Abs([double](($ic-$openingIC)-$netInvestment))-gt 0.000001){throw "$($s.ID) IC roll failed"}
        if([math]::Abs([double](($debt-$openingDebt)-$borrowing))-gt 0.000001){throw "$($s.ID) debt roll failed"}
        if([math]::Abs([double](($equity-$openingEquity)-($commonNI-$owner)))-gt 0.000001){throw "$($s.ID) equity roll failed"}
        $factor*=(RvD '1')+$rate; $pvCash=$owner/$factor; $pvExplicit+=$pvCash; $cumPre+=$preBorrow
        $rows+=[pscustomobject]@{T=$i+1;End=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$revenue;EBIT=$ebit;CommonNI=$commonNI;DA=$da;Capex=$capex;NWC=$nwc;WCInvestment=$wcInvestment;NetInvestment=$netInvestment;Borrowing=$borrowing;OwnerCash=$owner;PreBorrow=$preBorrow;CumPre=$cumPre;Debt=$debt;IC=$ic;DF=(RvD '1')/$factor;PVCash=$pvCash;Ecom=$ecom;Cloud=$cloud;Apps=$apps;Other=$other;EcomE=$ecomE;CloudE=$cloudE;AppsE=$appsE;OtherE=$otherE}
    }
    $last=$rows[-1]; $g=$s.TerminalG; $terminalRevenue=$last.Revenue*((RvD '1')+$g)
    $terminalEBIT=$terminalRevenue*($last.EBIT/$last.Revenue); $terminalInterest=$last.Debt*(RvD '0.04')
    $terminalPretax=$terminalEBIT-$terminalInterest; $terminalTax=if($terminalPretax-gt 0){$terminalPretax*(RvD '0.23')}else{RvD '0'}
    $terminalNCI=if($terminalPretax-gt 0){$terminalRevenue*$s.NCIRatio}else{RvD '0'}
    $terminalNI=$terminalPretax-$terminalTax-$terminalNCI
    $terminalDA=$terminalRevenue*$s.DARatio[-1]; $terminalCapex=$terminalRevenue*$s.CapexRatio[-1]
    $terminalNWC=$terminalRevenue*($s.NWCRatio[-1]+$nwcRatioCorrection); $terminalWC=$terminalNWC-$last.NWC
    $terminalNetInvestment=$terminalCapex-$terminalDA+$terminalWC; $terminalNOPAT=$terminalEBIT*((RvD '1')-(RvD '0.23'))
    $capApplied=$false
    if($s.ID-in@('O1','O2')){
        $required=$terminalNOPAT*$g/$rate
        if($required-gt$terminalNetInvestment){$terminalCapex+=$required-$terminalNetInvestment;$terminalNetInvestment=$required;$capApplied=$true}
    }
    $terminalBorrow=$leverage*$terminalNetInvestment; $terminalCash=$terminalNI-$terminalNetInvestment+$terminalBorrow
    $terminalValue=$terminalCash/($rate-$g); $pvTerminal=$terminalValue/$factor
    $equityValue=$pvExplicit+$pvTerminal+$valuationExcess; if($equityValue-lt 0){$equityValue=RvD '0'}
    $perADS=(($equityValue*(RvD '1000000'))/$shares)/$fx
    $reinvestmentRate=$terminalNetInvestment/$terminalNOPAT; $ronic=$g/$reinvestmentRate

    # Reperform all ordered partition tests on each representative schedule.
    $late=$rows[6..9]; $aiMargins=@($late|ForEach-Object{($_.CloudE+$_.AppsE)/($_.Cloud+$_.Apps)})
    $aiStreak=$false; for($j=0;$j-lt 3;$j++){if($aiMargins[$j]-ge(RvD '0.15')-and$aiMargins[$j+1]-ge(RvD '0.15')){$aiStreak=$true}}
    $appPositive=@($late|Where-Object{$_.AppsE-gt 0}).Count
    $cashCount=@($late|Where-Object{($_.PreBorrow/$_.Revenue)-ge(RvD '0.08')-and($_.Capex/$_.Revenue)-ge(RvD '0.06')}).Count
    $declineStreak=0;$run=0;for($j=1;$j-lt 10;$j++){if($rows[$j].Ecom-lt$rows[$j-1].Ecom){$run++;if($run-gt$declineStreak){$declineStreak=$run}}else{$run=0}}
    $o1=(($last.Cloud+$last.Apps)/$last.Revenue)-ge(RvD '0.30') -and $aiStreak -and $appPositive-ge 2 -and $cashCount-ge 3 -and $declineStreak-lt 3
    $capexTwo=$false;for($j=3;$j-le 4;$j++){if(($rows[$j].Capex/$rows[$j].Revenue)-le(RvD '0.05')-and($rows[$j+1].Capex/$rows[$j+1].Revenue)-le(RvD '0.05')){$capexTwo=$true}}
    $commerceMajority=0;foreach($q in $late){$positive=RvD '0';foreach($v in @($q.EcomE,$q.CloudE,$q.AppsE,$q.OtherE)){if($v-gt 0){$positive+=$v}};if($positive-gt 0-and($q.EcomE/$positive)-ge(RvD '0.70')){$commerceMajority++}}
    $o3=$capexTwo-and$commerceMajority-ge 3
    $expansionCount=@($rows[0..5]|Where-Object{($_.Capex/$_.Revenue)-ge(RvD '0.08')}).Count
    $debtIncrease=$rows[5].Debt-$valuationDebt
    $o4=$expansionCount-ge 4-and$rows[5].CumPre-lt 0-and$debtIncrease-gt(RvD '100000')
    [pscustomobject]@{ID=$s.ID;Name=$s.Name;Probability=$s.Probability;Value=$perADS;Schedule=$rows;PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;Equity=$equityValue;TerminalRevenue=$terminalRevenue;TerminalEBIT=$terminalEBIT;TerminalNI=$terminalNI;TerminalDA=$terminalDA;TerminalCapex=$terminalCapex;TerminalWC=$terminalWC;TerminalNetInvestment=$terminalNetInvestment;TerminalBorrowing=$terminalBorrow;TerminalCash=$terminalCash;TerminalReinvestmentRate=$reinvestmentRate;TerminalRONIC=$ronic;TerminalCapApplied=$capApplied;O1Pass=$o1;O3Pass=$o3;O4Pass=$o4;O1AIShare=($last.Cloud+$last.Apps)/$last.Revenue;O1AppsPositive=$appPositive;O1CashCount=$cashCount;O3CommerceMajority=$commerceMajority;O4ExpansionCount=$expansionCount;O4CumPreP6=$rows[5].CumPre;O4DebtIncrease=$debtIncrease}
}

$reviewResults=@($scenarios|ForEach-Object{Invoke-RvScenario $_})
$unroundedWeighted=RvD '0';foreach($x in $reviewResults){$unroundedWeighted+=$x.Probability*$x.Value}

# Compare the independent engine with the values refute actually produced.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"
foreach($x in $reviewResults){$prior=$global:BabaRefuteFinal.Results|Where-Object { $_.ID -eq $x.ID };if([math]::Abs([double]($x.Value-$prior.Value))-gt 0.0000001){throw "Independent review mismatch $($x.ID): review $($x.Value), prior $($prior.Value), difference $($x.Value-$prior.Value)"}}
if(-not ($reviewResults|Where-Object { $_.ID -eq 'O1' }).O1Pass){throw 'O1 path misses its own gate'}
if(-not ($reviewResults|Where-Object { $_.ID -eq 'O3' }).O3Pass){throw 'O3 path misses its own gate'}
if(-not ($reviewResults|Where-Object { $_.ID -eq 'O4' }).O4Pass){throw 'O4 path misses its own gate'}
$o2=$reviewResults|Where-Object { $_.ID -eq 'O2' };if($o2.O1Pass -or $o2.O3Pass -or $o2.O4Pass){throw 'O2 residual path triggers an earlier gate'}

$descriptions=@{
 O1='Commerce data and distribution, cloud switching costs, proprietary compute and profitable Qwen applications reinforce one another while the build becomes self-funding.'
 O2='Cloud and AI compute become a profitable utility while applications lack independent high-return economics and commerce remains stable.'
 O3='Alibaba durably cuts AI, data-center and quick-commerce expansion and restores commerce-led cash generation.'
 O4='Alibaba sustains an AI, cloud and quick-commerce arms race without adequate monetization, forcing external financing or asset depletion.'
 O5='Default, restructuring, sanctions, or VIE, control, or remittance failure prevents ADS holders from receiving material operating economics.'
}
$finalOutcomes=@()
foreach($x in $reviewResults){$finalOutcomes+=[pscustomobject]@{id=$x.ID;name=$x.Name;description=$descriptions[$x.ID];probability=[decimal]$x.Probability;fair_value=[decimal](RvRound2 $x.Value)}}
$finalOutcomes+=[pscustomobject]@{id='O5';name='Claim Failure';description=$descriptions.O5;probability=(RvD '0.02');fair_value=(RvD '0.00')}
$probabilitySum=($finalOutcomes|Measure-Object -Property probability -Sum).Sum
if([math]::Abs([double]($probabilitySum-(RvD '1')))-gt 1e-9){throw 'Final probability sum failed'}
$tableWeighted=RvD '0';foreach($x in $finalOutcomes){$tableWeighted+=$x.probability*$x.fair_value}
$tableWeightedRounded=RvRound2 $tableWeighted
$unroundedWeightedRounded=RvRound2 $unroundedWeighted

$json=$finalOutcomes|ConvertTo-Json -Depth 4
$parsed=$json|ConvertFrom-Json
if($parsed.Count-ne 5-or(@($parsed.id|Select-Object -Unique).Count)-ne 5){throw 'JSON ID validation failed'}
foreach($j in $parsed){if($j.probability -isnot [ValueType] -or $j.fair_value -isnot [ValueType]){throw 'JSON numeric validation failed'};$t=$finalOutcomes|Where-Object { $_.id -eq $j.id };if([decimal]$j.probability -ne $t.probability -or [decimal]$j.fair_value -ne $t.fair_value -or $j.name -ne $t.name){throw 'JSON/table mismatch'}}

# Validate the sequential applied effects and the corrected sensitivity result.
$sequential=@();for($k=1;$k-lt$global:BabaRefuteCases.Count;$k++){$prev=$global:BabaRefuteCases[$k-1];$cur=$global:BabaRefuteCases[$k];foreach($x in $cur.Results){$p=$prev.Results|Where-Object { $_.ID -eq $x.ID };$sequential+=[pscustomobject]@{Finding="R$k";ID=$x.ID;Effect=$x.Value-$p.Value}};$sequential+=[pscustomobject]@{Finding="R$k";ID='Weighted';Effect=$cur.Weighted-$prev.Weighted}}
$r7Weighted=RvD '0';foreach($x in $global:BabaRefuteFinal.Results){$r7Weighted+=$x.Probability*($x.PreFadeCorrect-$x.PreFadeBug)}

"Known decimal test: $reviewKnown"
"TTM baseline: revenue $ttmRevenue; common NI $ttmNI; D&A-like $ttmDA; capex $ttmCapex; raw/corrected WC $ttmWCRaw/$ttmWC; borrowing $ttmBorrow; owner cash $ttmOwner"
"June IC $juneIC; L $leverage; bridge owner cash $bridgeOwner; valuation excess $valuationExcess"
"Independent unrounded weighted value $unroundedWeighted; rounded $unroundedWeightedRounded"
"Two-decimal table weighted value $tableWeighted; rounded $tableWeightedRounded"
foreach($x in $reviewResults){$prior=$global:BabaRefuteFinal.Results|Where-Object { $_.ID -eq $x.ID };"$($x.ID) prior $($prior.Value) review $($x.Value) difference $($x.Value-$prior.Value); gates O1/O3/O4 $($x.O1Pass)/$($x.O3Pass)/$($x.O4Pass)"}
"Probability sum $probabilitySum; R7 weighted sensitivity effect $r7Weighted"
"Sequential effects:"
$sequential|Format-Table Finding,ID,@{n='Effect';e={'{0:+0.000000;-0.000000;0.000000}'-f$_.Effect}} -AutoSize
"Schedules:"
foreach($x in $reviewResults){"`n$($x.ID) $($x.Name)";$x.Schedule|Format-Table T,End,@{n='Revenue';e={'{0:N3}'-f$_.Revenue}},@{n='EBIT';e={'{0:N3}'-f$_.EBIT}},@{n='NI';e={'{0:N3}'-f$_.CommonNI}},@{n='DA';e={'{0:N3}'-f$_.DA}},@{n='Capex';e={'{0:N3}'-f$_.Capex}},@{n='WC';e={'{0:N3}'-f$_.WCInvestment}},@{n='Borrow';e={'{0:N3}'-f$_.Borrowing}},@{n='OwnerCash';e={'{0:N3}'-f$_.OwnerCash}},@{n='Debt';e={'{0:N3}'-f$_.Debt}},@{n='IC';e={'{0:N3}'-f$_.IC}},@{n='DF';e={'{0:N6}'-f$_.DF}},@{n='PV';e={'{0:N3}'-f$_.PVCash}} -AutoSize;"Terminal: revenue $($x.TerminalRevenue); EBIT $($x.TerminalEBIT); NI $($x.TerminalNI); DA $($x.TerminalDA); capex $($x.TerminalCapex); WC $($x.TerminalWC); net investment $($x.TerminalNetInvestment); borrowing $($x.TerminalBorrowing); owner cash $($x.TerminalCash); RONIC $($x.TerminalRONIC); PV explicit $($x.PVExplicit); PV terminal $($x.PVTerminal); equity $($x.Equity); USD/ADS $($x.Value)"}
"Validated JSON:"
$json
"All review checks passed."

$global:BabaReview=[pscustomobject]@{TTM=[pscustomobject]@{Revenue=$ttmRevenue;CommonNI=$ttmNI;DA=$ttmDA;Capex=$ttmCapex;WC=$ttmWC;Borrowing=$ttmBorrow;OwnerCash=$ttmOwner};Bridge=[pscustomobject]@{Revenue=$bridgeRevenue;EBIT=$bridgeEBIT;Interest=$bridgeInterest;Tax=$bridgeTax;NCI=$bridgeNCI;CommonNI=$bridgeNI;DA=$bridgeDA;Capex=$bridgeCapex;WC=$bridgeWC;NetInvestment=$bridgeNetInvestment;Borrowing=$bridgeBorrow;OwnerCash=$bridgeOwner;Debt=$valuationDebt;IC=$valuationIC;Excess=$valuationExcess};Results=$reviewResults;Outcomes=$finalOutcomes;ProbabilitySum=$probabilitySum;UnroundedWeighted=$unroundedWeighted;TableWeighted=$tableWeighted;TableWeightedRounded=$tableWeightedRounded;Json=$json;Sequential=$sequential;R7Weighted=$r7Weighted}
