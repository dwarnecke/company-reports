$ErrorActionPreference = 'Stop'

# Independent Stage 04 recomputation of ServiceNow's Stage 03 DCF.
# USD millions, shares in millions, decimal percentages. This script does not
# dot-source or call the Stage 03 model.

function Dec([string]$x) { [decimal]$x }
function Arr([string[]]$xs) { $a=@(); foreach($x in $xs){$a += (Dec $x)}; $a }
function Factor([decimal]$r,[int]$n) { $f=[decimal]1; if($n-gt 0){1..$n|ForEach-Object{$f=$f*(1+$r)}}; $f }
function Money([decimal]$x) { '$' + ('{0:N2}' -f $x) }
function Percent([decimal]$x) { '{0:N4}%' -f (100*$x) }

$known = (Dec '1')/(Dec '3')
Write-Output "Decimal test 1/3 = $known"

# Rate check.
$treasury = Dec '0.0486'
$erp = Dec '0.0420'
$r = $treasury + $erp

# TTM baseline re-derived as FY2025 + 9M2026 - 9M2025.
$ttmRevenue = (Dec '13278') + (Dec '11863') - (Dec '9710')
$ttmNetIncome = (Dec '1748') + (Dec '1044') - (Dec '1347')
$ttmDa = (Dec '738') + (Dec '1055') - (Dec '526')
$ttmCapex = (Dec '868') + (Dec '346') - (Dec '630')

$wcCash = ((Dec '-312')+(Dec '442')-(Dec '740')) + `
          ((Dec '-758')+(Dec '-589')-(Dec '-462')) + `
          ((Dec '-384')+(Dec '-221')-(Dec '-199')) + `
          ((Dec '55')+(Dec '81')-(Dec '48')) + `
          ((Dec '1179')+(Dec '-845')-(Dec '-713')) + `
          ((Dec '249')+(Dec '-122')-(Dec '-211')) + `
          ((Dec '621')+(Dec '519')-(Dec '454'))
$ttmWcInvestment = -$wcCash
$ttmOwnerCashBeforeOtherAndBorrowing = $ttmNetIncome + $ttmDa - $ttmCapex - $ttmWcInvestment

# Common valuation inputs.
$valuationDate=[datetime]'2026-11-09'
$shares=Dec '1045.986'
$excessAssets=Dec '7511'
$principalDebt0=Dec '7600'
$carryingDebt0=Dec '7524'
$equity=Dec '13096'
$principalIc0=$equity+$principalDebt0-$excessAssets
$carryingIc0=$equity+$carryingDebt0-$excessAssets
$principalL=$principalDebt0/$principalIc0
$carryingL=$carryingDebt0/$carryingIc0
$nwc0=Dec '-4339'
$debtRates=Arr @('0.042','0.043','0.044','0.046','0.047','0.048','0.049','0.050','0.051','0.051')

# P1 comparable subscription base: Nov. 10, 2025-Nov. 9, 2026.
# 52/92 of Q4 2025 actual + Q1-Q3 2026 actual + 40/92 of Q4 2026 guidance midpoint.
$futureQ4Fraction=(Dec '52')/(Dec '92')
$firstQ4Fraction=(Dec '40')/(Dec '92')
$priorComparableSubscription=(Dec '3466')*$futureQ4Fraction+(Dec '11536')+(Dec '4250')*$firstQ4Fraction

# Q3 annualized interest income / ending cash and marketable securities is the
# observable proxy for the return on the $1.5bn minimum operating cash balance.
$operatingCash=Dec '1500'
$operatingCashYield=((Dec '69')*(Dec '4'))/(Dec '6961')
$operatingCashInterest=$operatingCash*$operatingCashYield

$configs=@(
 [pscustomobject]@{ID='O1';Name='AI Orchestrator';Prob=Dec '0.29';g=Dec '0.03';Q=Arr @('4600','4750','4950','5150');SubG=Arr @('0.19','0.18','0.175','0.17','0.16','0.13','0.11','0.09','0.07','0.05');Svc=Arr @('0.030','0.030','0.029','0.028','0.027','0.026','0.025','0.025','0.025','0.025');OM=Arr @('0.140','0.165','0.190','0.220','0.245','0.265','0.280','0.290','0.300','0.305');DA=Arr @('0.088','0.078','0.070','0.063','0.057','0.053','0.050','0.048','0.046','0.045');Capex=Arr @('0.035','0.040','0.045','0.050','0.055','0.058','0.061','0.064','0.067','0.070');Tax=Dec '0.25';Wc=Dec '0.25'}
 [pscustomobject]@{ID='O2';Name='Workflow Compounder';Prob=Dec '0.40';g=Dec '0.03';Q=Arr @('4500','4650','4800','4950');SubG=Arr @('0.14','0.13','0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.05');Svc=Arr @('0.029','0.029','0.028','0.028','0.027','0.027','0.026','0.026','0.025','0.025');OM=Arr @('0.130','0.150','0.170','0.190','0.215','0.225','0.235','0.242','0.248','0.252');DA=Arr @('0.089','0.080','0.072','0.065','0.059','0.055','0.052','0.049','0.047','0.045');Capex=Arr @('0.033','0.038','0.043','0.048','0.053','0.057','0.060','0.063','0.066','0.070');Tax=Dec '0.25';Wc=Dec '0.25'}
 [pscustomobject]@{ID='O3';Name='Acquisition Overreach';Prob=Dec '0.17';g=Dec '0.025';Q=Arr @('4400','4500','4600','4700');SubG=Arr @('0.10','0.10','0.09','0.08','0.07','0.07','0.06','0.05','0.045','0.04');Svc=Arr @('0.032','0.032','0.031','0.030','0.029','0.029','0.028','0.028','0.027','0.027');OM=Arr @('0.100','0.090','0.080','0.090','0.105','0.115','0.130','0.145','0.170','0.185');DA=Arr @('0.092','0.088','0.083','0.078','0.072','0.067','0.062','0.058','0.054','0.050');Capex=Arr @('0.030','0.034','0.039','0.044','0.049','0.054','0.058','0.062','0.066','0.070');Tax=Dec '0.25';Wc=Dec '0.22'}
 [pscustomobject]@{ID='O4';Name='Platform Displacement';Prob=Dec '0.13';g=Dec '0.01';Q=Arr @('4200','4200','4150','4100');SubG=Arr @('0.03','0.03','0.02','0.01','0.00','-0.01','0.00','-0.01','0.00','0.01');Svc=Arr @('0.030','0.030','0.030','0.029','0.028','0.028','0.027','0.027','0.027','0.027');OM=Arr @('0.080','0.050','0.010','-0.020','-0.010','0.000','0.010','0.020','0.030','0.045');DA=Arr @('0.095','0.090','0.085','0.080','0.075','0.070','0.065','0.060','0.055','0.050');Capex=Arr @('0.025','0.025','0.025','0.025','0.028','0.032','0.037','0.042','0.048','0.055');Tax=Dec '0.25';Wc=Dec '0.20'}
)

function Recompute([object]$c,[bool]$CorrectP1,[bool]$IncludeOperatingCashInterest,[decimal]$DiscountRate,[decimal]$BorrowShare,[decimal]$OpeningDebt,[decimal]$OpeningIC) {
 $rows=@();$sub=Dec '0';$prevRevenue=$ttmRevenue;$debt=$OpeningDebt;$nwc=$nwc0;$long=$OpeningIC-$nwc0;$pv=Dec '0';$df=Dec '1';$maxBalanceError=Dec '0';$maxLeverageError=Dec '0'

 # Original P1 revenue was constructed from unsupported quarterly total-revenue judgments.
 $q4Total=(Dec '4250')+(Dec '122')
 $originalP1=$q4Total*$futureQ4Fraction+$c.Q[0]+$c.Q[1]+$c.Q[2]+$c.Q[3]*$firstQ4Fraction

 for($i=0;$i-lt 10;$i++){
   if($i-eq 0){
     if($CorrectP1){$sub=$priorComparableSubscription*(1+$c.SubG[0]);$revenue=$sub*(1+$c.Svc[0])}
     else{$revenue=$originalP1;$sub=$revenue/(1+$c.Svc[0])}
   }else{$sub=$sub*(1+$c.SubG[$i]);$revenue=$sub*(1+$c.Svc[$i])}
   $op=$revenue*$c.OM[$i]
   $interestExpense=$debt*$debtRates[$i]
   $interestIncome=if($IncludeOperatingCashInterest){$operatingCashInterest}else{Dec '0'}
   $pretax=$op+$interestIncome-$interestExpense
   $tax=if($pretax-gt 0){$pretax*$c.Tax}else{Dec '0'}
   $ni=$pretax-$tax
   $da=$revenue*$c.DA[$i];$capex=$revenue*$c.Capex[$i];$wc=-$c.Wc*($revenue-$prevRevenue)
   $netInv=$capex-$da+$wc;$borrow=$BorrowShare*$netInv;$ocf=$ni-$netInv+$borrow
   $closeNwc=$nwc+$wc;$closeLong=$long+$capex-$da;$closeIc=$closeNwc+$closeLong;$closeDebt=$debt+$borrow
   $df=$df*(1+$DiscountRate);$pvFlow=$ocf/$df;$pv+=$pvFlow
   $balanceError=[math]::Abs([double]($closeIc-($closeNwc+$closeLong)));if($balanceError-gt $maxBalanceError){$maxBalanceError=[decimal]$balanceError}
   if($closeIc-ne 0){$levError=[math]::Abs([double](($closeDebt/$closeIc)-$BorrowShare));if($levError-gt $maxLeverageError){$maxLeverageError=[decimal]$levError}}
   $rows += [pscustomobject]@{P=$i+1;End=$valuationDate.AddYears($i+1);Sub=$sub;Revenue=$revenue;Op=$op;InterestIncome=$interestIncome;InterestExpense=$interestExpense;Pretax=$pretax;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wc;NetInv=$netInv;Borrow=$borrow;OCF=$ocf;NWC=$closeNwc;Long=$closeLong;IC=$closeIc;Debt=$closeDebt;DF=$df}
   $prevRevenue=$revenue;$debt=$closeDebt;$nwc=$closeNwc;$long=$closeLong
 }
 $last=$rows[-1];$termRevenue=$last.Revenue*(1+$c.g);$termOp=$termRevenue*$c.OM[9];$termInterestExpense=$last.Debt*$debtRates[9];$termInterestIncome=if($IncludeOperatingCashInterest){$operatingCashInterest}else{Dec '0'};$termPretax=$termOp+$termInterestIncome-$termInterestExpense;$termTax=if($termPretax-gt 0){$termPretax*$c.Tax}else{Dec '0'};$termNi=$termPretax-$termTax;$termDa=$termRevenue*$c.DA[9];$termCapex=$termRevenue*$c.Capex[9];$termWc=-$c.Wc*($termRevenue-$last.Revenue);$termInv=$termCapex-$termDa+$termWc;$termBorrow=$BorrowShare*$termInv;$termOcf=$termNi-$termInv+$termBorrow;$tv=$termOcf/($DiscountRate-$c.g);$pvTv=$tv/$last.DF;$equityValue=$pv+$pvTv+$excessAssets

 # P8-ratio terminal sensitivity.
 $pfOp=$termRevenue*$c.OM[7];$pfPretax=$pfOp+$termInterestIncome-$termInterestExpense;$pfTax=if($pfPretax-gt 0){$pfPretax*$c.Tax}else{Dec '0'};$pfNi=$pfPretax-$pfTax;$pfDa=$termRevenue*$c.DA[7];$pfCapex=$termRevenue*$c.Capex[7];$pfInv=$pfCapex-$pfDa+$termWc;$pfOcf=$pfNi-$pfInv+$BorrowShare*$pfInv;$pfValue=($pv+($pfOcf/($DiscountRate-$c.g))/$last.DF+$excessAssets)/$shares

 # Correct marginal return: change in NOPAT divided by change in invested capital.
 $nopat10=$last.Op*(1-$c.Tax);$nopat11=$termOp*(1-$c.Tax);$marginalRonic=($nopat11-$nopat10)/$termInv
 return [pscustomobject]@{ID=$c.ID;Name=$c.Name;Rows=$rows;Value=$equityValue/$shares;Equity=$equityValue;PvFlows=$pv;PvTerminal=$pvTv;P1Revenue=$rows[0].Revenue;P1Sub=$rows[0].Sub;P1Growth=($rows[0].Sub/$priorComparableSubscription)-1;TerminalRevenue=$termRevenue;TerminalOCF=$termOcf;TerminalNetInv=$termInv;Prefade=$pfValue;MarginalRonic=$marginalRonic;MaxBalanceError=$maxBalanceError;MaxLeverageError=$maxLeverageError}
}

$modeled=@{O1=Dec '129.92';O2=Dec '83.52';O3=Dec '47.77';O4=Dec '12.06';O5=Dec '0'}
$original=@{};$p1Corrected=@{};$cashCorrected=@{};$fullyCorrected=@{}
foreach($c in $configs){
 $original[$c.ID]=Recompute $c $false $false $r $principalL $principalDebt0 $principalIc0
 $p1Corrected[$c.ID]=Recompute $c $true $false $r $principalL $principalDebt0 $principalIc0
 $cashCorrected[$c.ID]=Recompute $c $true $true $r $principalL $principalDebt0 $principalIc0
 $fullyCorrected[$c.ID]=Recompute $c $true $true $r $carryingL $carryingDebt0 $carryingIc0
}

$weightedOriginal=Dec '0';$weightedP1=Dec '0';$weightedCash=Dec '0';$weightedFull=Dec '0'
foreach($c in $configs){$weightedOriginal+=$c.Prob*$original[$c.ID].Value;$weightedP1+=$c.Prob*$p1Corrected[$c.ID].Value;$weightedCash+=$c.Prob*$cashCorrected[$c.ID].Value;$weightedFull+=$c.Prob*$fullyCorrected[$c.ID].Value}

$lowRate=@{};$highRate=@{};$noBorrow=@{}
foreach($c in $configs){
 $lowRate[$c.ID]=Recompute $c $true $true ($r-(Dec '0.01')) $carryingL $carryingDebt0 $carryingIc0
 $highRate[$c.ID]=Recompute $c $true $true ($r+(Dec '0.01')) $carryingL $carryingDebt0 $carryingIc0
 $noBorrow[$c.ID]=Recompute $c $true $true $r (Dec '0') $carryingDebt0 $carryingIc0
}

Write-Output "`nBASELINE AND RATE"
Write-Output "r=$(Percent $r); TTM revenue=$ttmRevenue; NI=$ttmNetIncome; DA=$ttmDa; capex=$ttmCapex; WC investment=$ttmWcInvestment; owner cash before other/borrowing=$ttmOwnerCashBeforeOtherAndBorrowing"
Write-Output "Prior comparable subscription base=$priorComparableSubscription; operating cash yield=$(Percent $operatingCashYield); operating cash interest=$operatingCashInterest"

Write-Output "`nINDEPENDENT RECOMPUTATION"
Write-Output '| Outcome | Published model | Independently reproduced | P1-driver corrected | Cash-income corrected | Fully corrected | R1 effect | R2 effect | R3 effect | Total effect | Correct P1 growth | P8-ratio value | Marginal RONIC | Max BS error | Max L error |'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach($c in $configs){$a=$original[$c.ID];$b=$p1Corrected[$c.ID];$d=$cashCorrected[$c.ID];$e=$fullyCorrected[$c.ID];Write-Output ('| {0} | {1} | {2} | {3} | {4} | {5} | {6:+0.00;-0.00;0.00} | {7:+0.00;-0.00;0.00} | {8:+0.00;-0.00;0.00} | {9:+0.00;-0.00;0.00} | {10} | {11} | {12} | {13} | {14} |' -f $c.ID,(Money $modeled[$c.ID]),(Money $a.Value),(Money $b.Value),(Money $d.Value),(Money $e.Value),($b.Value-$a.Value),($d.Value-$b.Value),($e.Value-$d.Value),($e.Value-$a.Value),(Percent $e.P1Growth),(Money $e.Prefade),(Percent $e.MarginalRonic),$e.MaxBalanceError,$e.MaxLeverageError)}
Write-Output ('Weighted original={0}; weighted P1-corrected={1}; weighted cash-corrected={2}; weighted fully corrected={3}; R1 weighted effect={4:+0.00;-0.00;0.00}; R2 weighted effect={5:+0.00;-0.00;0.00}; R3 weighted effect={6:+0.00;-0.00;0.00}; total={7:+0.00;-0.00;0.00}' -f (Money $weightedOriginal),(Money $weightedP1),(Money $weightedCash),(Money $weightedFull),($weightedP1-$weightedOriginal),($weightedCash-$weightedP1),($weightedFull-$weightedCash),($weightedFull-$weightedOriginal))

Write-Output "`nCORRECTED P1 AND TERMINAL CHECKS"
foreach($c in $configs){$x=$fullyCorrected[$c.ID];Write-Output ('{0}: P1 sub={1:N3}; revenue={2:N3}; terminal revenue={3:N3}; terminal OCF={4:N3}; terminal net investment={5:N3}; value={6}; r-100bp={7}; r+100bp={8}; no borrowing={9}' -f $c.ID,$x.P1Sub,$x.P1Revenue,$x.TerminalRevenue,$x.TerminalOCF,$x.TerminalNetInv,(Money $x.Value),(Money $lowRate[$c.ID].Value),(Money $highRate[$c.ID].Value),(Money $noBorrow[$c.ID].Value))}

Write-Output "`nCORRECTED VALUATION COMPONENTS"
foreach($c in $configs){$x=$fullyCorrected[$c.ID];Write-Output ('{0}: PV flows={1:N3}; PV terminal={2:N3}; excess assets={3:N3}; equity={4:N3}; per share={5:N6}' -f $c.ID,$x.PvFlows,$x.PvTerminal,$excessAssets,$x.Equity,$x.Value)}

Write-Output "`nCORRECTED PERIOD 1 CHECK"
$q3AnnualRevenue=(Dec '4106')*(Dec '4')
foreach($c in $configs){$z=$fullyCorrected[$c.ID].Rows[0];Write-Output ('{0}: revenue={1:N3}; vs Q3 annualized={2}; operating margin={3}; capex={4:N3} ({5}); D&A={6:N3} ({7}); tax rate={8}' -f $c.ID,$z.Revenue,(Percent ($z.Revenue/$q3AnnualRevenue-1)),(Percent ($z.Op/$z.Revenue)),$z.Capex,(Percent ($z.Capex/$z.Revenue)),$z.DA,(Percent ($z.DA/$z.Revenue)),(Percent $c.Tax))}

$probSum=($configs|ForEach-Object{$_.Prob}|Measure-Object -Sum).Sum+(Dec '0.01')
Write-Output "Probability sum=$probSum"

Write-Output "`nUNAPPLIED ASSUMPTION SENSITIVITIES"
$weightedPrefadeEffect=Dec '0'
foreach($c in $configs){$weightedPrefadeEffect += $c.Prob*($fullyCorrected[$c.ID].Prefade-$fullyCorrected[$c.ID].Value)}
$reserveStepPerShare=(Dec '100')/$shares
$reserveStepWeighted=(Dec '0.99')*$reserveStepPerShare
$p3Factor=Factor $r 3
$recoveryPerShare=(Dec '1000')/$p3Factor/$shares
$recoveryWeighted=(Dec '0.01')*$recoveryPerShare
Write-Output ('P8 terminal-ratio weighted effect={0:+0.000000;-0.000000;0.000000}' -f $weightedPrefadeEffect)
Write-Output ('Every $100m higher minimum cash reserve: operating-outcome effect={0:+0.000000;-0.000000;0.000000}; weighted effect={1:+0.000000;-0.000000;0.000000}' -f (-$reserveStepPerShare),(-$reserveStepWeighted))
Write-Output ('$1bn P3 recovery in O5: O5 effect={0:+0.000000;-0.000000;0.000000}; weighted effect={1:+0.000000;-0.000000;0.000000}' -f $recoveryPerShare,$recoveryWeighted)
