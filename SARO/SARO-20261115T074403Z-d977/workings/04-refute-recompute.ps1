# Independent refutation-stage recomputation of StandardAero model
# Valuation date 2026-11-15; USD millions except ratios and per-share values.
$ErrorActionPreference='Stop'
function D([string]$x){[decimal]$x}
$test=(([decimal]100+[decimal]20)/[decimal]2);if($test-ne60){throw 'decimal test'}

# Filing inputs: FY2025 + 9M26 - 9M25.
$ttm=[ordered]@{}
$ttm.Revenue=(D '6062.513')+(D '4783.999')-(D '4462.493')
$ttm.NetIncome=(D '277.417')+(D '270.007')-(D '198.776')
$ttm.DA=(D '193.664')+(D '147.193')-(D '145.329')
$ttm.Capex=(D '82.408')+(D '67.343')-(D '66.733')
$ttm.WC=(D '174.033')+(D '336.675')-(D '342.757')
$ttm.Intangibles=(D '30.403')+(D '180.595')-(D '30.000')
# Acquisition cash-flow lines are +1.285 (cash inflow) in FY2025 and 9M2025,
# and -33.142 (cash outflow) in 9M2026. Reinvestment is stated as a positive use.
$ttm.Acquisitions=(D '-1.285')+(D '33.142')-(D '-1.285')
$ttm.AgreementRepayments=(D '2.058')+(D '1.340')-(D '1.503')
$ttm.Other=$ttm.Intangibles+$ttm.Acquisitions+$ttm.AgreementRepayments
# Net borrowing is new debt less debt repayments. The separately disclosed
# long-term-agreement repayments are not in Note 8 debt and are reinvestment above.
$ttm.NetBorrowing=((D '715')-(D '738.449'))+((D '455')-(D '202.613'))-((D '545')-(D '452.573'))
$ttm.OwnerPre=$ttm.NetIncome+$ttm.DA-$ttm.Capex-$ttm.WC-$ttm.Other
$ttm.OwnerPost=$ttm.OwnerPre+$ttm.NetBorrowing

$treasury=D '0.0515';$erp=D '0.0441';$r=$treasury+$erp
$shares=D '328.498879';$excess=D '91.329';$debt0=D '2499.233';$ic0=D '5109.067';$nwc0=D '1669.515';$long0=$ic0-$nwc0
$L=$debt0/$ic0;$tax=D '0.24';$sbc=D '0.003';$recurring=D '0.002'
$valuationDate=[datetime]'2026-11-15';$q4Fraction=(D '46')/(D '92');$fy27Fraction=(D '319')/(D '365')
$engine26=D '5820';$crs26=D '765';$engineYTD=D '4220.985';$crsYTD=D '563.014'
$q4Engine=$engine26-$engineYTD;$q4CRS=$crs26-$crsYTD
$interest=@((D '.057'),(D '.057'),(D '.057'),(D '.060'),(D '.060'),(D '.060'),(D '.060'),(D '.060'),(D '.060'),(D '.060'))

function Scn($id,$name,$p,$g,$fyE,$fyC,$eg,$cg,$em,$cm,$corp,$da,$cap,$nwc,$other){
 [pscustomobject]@{ID=$id;Name=$name;P=(D $p);G=(D $g);FYEng=(D $fyE);FYCRS=(D $fyC)
  EngG=@($eg|%{D $_});CRSG=@($cg|%{D $_});EngM=@($em|%{D $_});CRSM=@($cm|%{D $_});Corp=@($corp|%{D $_})
  DA=@($da|%{D $_});Cap=@($cap|%{D $_});NWC=@($nwc|%{D $_});Other=@($other|%{D $_})}
}
$scenarios=@(
 (Scn 'O1' 'Platform flywheel' '.28' '.025' '.105' '.120' `
  @('.095','.085','.075','.065','.055','.047','.040','.034','.030') @('.110','.100','.090','.080','.070','.060','.050','.040','.035') `
  @('.150','.153','.156','.159','.162','.157','.151','.144','.137','.130') @('.275','.282','.290','.295','.300','.282','.265','.247','.230','.210') `
  @('.0165','.0164','.0163','.0162','.0160','.0159','.0158','.0156','.0153','.0150') @('.031','.0305','.030','.0295','.029','.028','.027','.0265','.026','.025') `
  @('.017','.018','.019','.019','.018','.018','.018','.0175','.017','.017') @('.250','.245','.240','.235','.230','.225','.218','.212','.205','.200') `
  @('.012','.012','.013','.014','.015','.018','.022','.025','.028','.030')),
 (Scn 'O2' 'Diversified conversion' '.40' '.025' '.070' '.080' `
  @('.070','.065','.060','.055','.050','.045','.040','.035','.030') @('.080','.075','.070','.060','.055','.050','.045','.040','.033') `
  @('.145','.147','.149','.151','.152','.147','.141','.135','.130','.125') @('.265','.270','.273','.275','.275','.260','.245','.230','.215','.200') `
  @('.0165','.0164','.0163','.0162','.0160','.0160','.0160','.0160','.0160','.0160') @('.031','.0305','.030','.0295','.029','.0285','.028','.0275','.027','.026') `
  @('.016','.0165','.017','.017','.017','.017','.017','.017','.017','.017') @('.260','.255','.250','.245','.240','.236','.232','.228','.224','.220') `
  @('.010','.011','.012','.013','.014','.017','.020','.022','.024','.025')),
 (Scn 'O3' 'Reinvestment treadmill' '.21' '.025' '.090' '.100' `
  @('.085','.080','.070','.060','.055','.050','.045','.040','.032') @('.090','.085','.075','.065','.058','.052','.047','.040','.034') `
  @('.140','.142','.144','.145','.145','.140','.135','.130','.125','.120') @('.255','.258','.260','.260','.260','.245','.230','.215','.200','.190') `
  @('.017','.017','.017','.017','.017','.0172','.0174','.0176','.0178','.018') @('.031','.0308','.0305','.030','.0295','.029','.0285','.028','.0275','.027') `
  @('.018','.0185','.019','.019','.019','.019','.0185','.018','.018','.018') @('.280','.282','.283','.283','.282','.280','.278','.275','.272','.270') `
  @('.018','.019','.020','.021','.022','.023','.024','.025','.025','.025')),
 (Scn 'O4' 'OEM squeeze' '.09' '.015' '-.020' '-.040' `
  @('-.020','-.010','0','.010','.015','.020','.020','.020','.017') @('-.040','-.020','0','.010','.015','.020','.022','.022','.018') `
  @('.120','.117','.114','.110','.108','.104','.100','.096','.093','.090') @('.220','.215','.210','.205','.200','.190','.180','.170','.160','.150') `
  @('.019','.019','.019','.0192','.0194','.0196','.0198','.020','.020','.020') @('.032','.032','.032','.0318','.0315','.0312','.031','.0305','.030','.030') `
  @('.013','.013','.013','.0135','.014','.014','.0145','.015','.015','.015') @('.270','.270','.268','.265','.263','.260','.258','.255','.252','.250') `
  @('.005','.005','.005','.006','.006','.006','.007','.007','.008','.008'))
)

function Build-Recomputed([pscustomobject]$s,[string]$mode,[decimal]$discountRate=$r,[decimal]$financingShare=$L){
 $preFade=($mode -eq 'TruePreFade');$topUp=($mode -in @('Reported','Corrected'))
 $respectTerminalBase=($mode -ne 'Reported');$forceTerminalReturn=($mode -in @('Reported','Corrected','NoExplicitTopUp','TruePreFade'))
 $eng=@();$crs=@();$eng+=(($q4Engine*$q4Fraction)+($engine26*(1+$s.FYEng)*$fy27Fraction));$crs+=(($q4CRS*$q4Fraction)+($crs26*(1+$s.FYCRS)*$fy27Fraction))
 for($i=1;$i-lt10;$i++){$eng+=($eng[$i-1]*(1+$s.EngG[$i-1]));$crs+=($crs[$i-1]*(1+$s.CRSG[$i-1]))}
 $ops=@();for($i=0;$i-lt10;$i++){$j=if($preFade-and$i-ge5){4}else{$i};$rev=$eng[$i]+$crs[$i];$ebitda=$eng[$i]*$s.EngM[$j]+$crs[$i]*$s.CRSM[$j]-$rev*($s.Corp[$j]+$sbc+$recurring);$da=$rev*$s.DA[$j];$ebit=$ebitda-$da;$ops+=[pscustomobject]@{Period=$i+1;Revenue=$rev;EBITDA=$ebitda;DA=$da;EBIT=$ebit;NOPAT=$ebit*(1-$tax);CapPct=$s.Cap[$j];NWCPct=$s.NWC[$j];OtherPct=$s.Other[$j]}}
 $targetIC=$ops[9].NOPAT/$r;$rows=@();$debt=$debt0;$nwc=$nwc0;$long=$long0;$ic=$ic0;$df=D '1';$pv=D '0'
 for($i=0;$i-lt10;$i++){$o=$ops[$i];$int=$debt*$interest[$i];$pretax=$o.EBIT-$int;$tx=if($pretax-gt0){$pretax*$tax}else{D '0'};$ni=$pretax-$tx;$cap=$o.Revenue*$o.CapPct;$endNWC=$o.Revenue*$o.NWCPct;$dNWC=$endNWC-$nwc;$baseOther=$o.Revenue*$o.OtherPct;$other=$baseOther
  if($topUp-and$i-ge5){$path=$rows[4].IC+($targetIC-$rows[4].IC)*([decimal]($i-4)/(D '5'));$need=$path-$ic-($cap-$o.DA+$dNWC);if($need-gt$other){$other=$need}}
  $netInv=$cap-$o.DA+$dNWC+$other;$borrow=$financingShare*$netInv;$owner=$ni+$o.DA-$cap-$dNWC-$other+$borrow;$long=$long+$cap-$o.DA+$other;$nwc=$endNWC;$ic=$nwc+$long;$debt=$debt+$borrow;$df=$df*(1+$discountRate);$pv+=$owner/$df
  $rows+=[pscustomobject]@{Period=$i+1;Revenue=$o.Revenue;EBITDA=$o.EBITDA;EBIT=$o.EBIT;Interest=$int;Pretax=$pretax;Tax=$tx;NI=$ni;DA=$o.DA;Capex=$cap;WC=$dNWC;BaseOther=$baseOther;Other=$other;NetInv=$netInv;Borrow=$borrow;Owner=$owner;NWC=$nwc;Long=$long;IC=$ic;Debt=$debt;DF=$df}}
 $o10=$ops[9];$p10=$rows[9];$termRev=$o10.Revenue*(1+$s.G);$termEBITDA=$o10.EBITDA*(1+$s.G);$termDA=$o10.DA*(1+$s.G);$termEBIT=$termEBITDA-$termDA;$termNOPAT=$termEBIT*(1-$tax);$termInt=$p10.Debt*$interest[9];$termPretax=$termEBIT-$termInt;$termTax=if($termPretax-gt0){$termPretax*$tax}else{D '0'};$termNI=$termPretax-$termTax;$termCap=$termRev*$o10.CapPct;$termNWC=$termRev*$o10.NWCPct;$termDWC=$termNWC-$p10.NWC;$baseTermOther=$termRev*$o10.OtherPct
 $requiredNetInv=$termNOPAT*$s.G/$r;$requiredOther=$requiredNetInv-($termCap-$termDA+$termDWC)
 if($forceTerminalReturn){$termOther=if($respectTerminalBase){@($baseTermOther,$requiredOther,(D '0')|Measure-Object -Maximum).Maximum}else{@($requiredOther,(D '0')|Measure-Object -Maximum).Maximum}}else{$termOther=$baseTermOther}
 $termNetInv=$termCap-$termDA+$termDWC+$termOther;$termBorrow=$financingShare*$termNetInv;$termOwner=$termNI+$termDA-$termCap-$termDWC-$termOther+$termBorrow;$tv=$termOwner/($discountRate-$s.G);$pvTerm=$tv/$p10.DF;$equity=$pv+$pvTerm+$excess;if($equity-lt0){$equity=D '0'}
 [pscustomobject]@{ID=$s.ID;Mode=$mode;Rows=$rows;PVExplicit=$pv;PVTerminal=$pvTerm;Equity=$equity;PerShare=$equity/$shares;TermRevenue=$termRev;TermEBITDA=$termEBITDA;TermDA=$termDA;TermCapex=$termCap;TermWC=$termDWC;TermBaseOther=$baseTermOther;TermOther=$termOther;TermNetInv=$termNetInv;TermBorrow=$termBorrow;TermNOPAT=$termNOPAT;TermOwner=$termOwner;TermEndingIC=$p10.IC+$termNetInv;TermReinvestmentRate=$termNetInv/$termNOPAT;TermRONIC=if($termNetInv-ne0){$s.G/($termNetInv/$termNOPAT)}else{D '0'};TermBalanceROIC=$termNOPAT/($p10.IC+$termNetInv)}
}

$results=@();foreach($s in $scenarios){foreach($mode in 'Reported','Corrected','TruePreFade','NoTopUp','NoExplicitTopUp'){$results+=Build-Recomputed $s $mode}}
$valuationVariants=@();foreach($s in $scenarios){$valuationVariants+=[pscustomobject]@{ID=$s.ID;Corrected=(Build-Recomputed $s 'Corrected').PerShare;ZeroBorrow=(Build-Recomputed $s 'Corrected' $r (D '0')).PerShare;RateMinus100bp=(Build-Recomputed $s 'Corrected' ($r-(D '.01')) $L).PerShare;RatePlus100bp=(Build-Recomputed $s 'Corrected' ($r+(D '.01')) $L).PerShare}}

# O5: independently recompute reported and corrected P1 tax treatment.
function O5([bool]$correctTax){$revs=@((D '6168'),(D '5242.8'),(D '4456.38'));$m=@((D '.07'),(D '.025'),(D '-.02'));$dap=@((D '.033'),(D '.034'),(D '.035'));$cap=@((D '.008'),(D '.006'),(D '.004'));$wc=@((D '220'),(D '0'),(D '-100'));$other=@((D '30'),(D '10'),(D '0'));$df=D '1';$pv=D '0';$rows=@();for($i=0;$i-lt3;$i++){$ebitda=$revs[$i]*$m[$i];$da=$revs[$i]*$dap[$i];$ebit=$ebitda-$da;$int=$debt0*$interest[$i];$pretax=$ebit-$int;$tx=if($correctTax-and$pretax-gt0){$pretax*$tax}else{D '0'};$ni=$pretax-$tx;$cx=$revs[$i]*$cap[$i];$owner=$ni+$da-$cx-$wc[$i]-$other[$i];$df=$df*(1+$r);$pv+=$owner/$df;$rows+=[pscustomobject]@{P=$i+1;Pretax=$pretax;Tax=$tx;Owner=$owner}};$unfloored=$pv+$excess;[pscustomobject]@{CorrectTax=$correctTax;Rows=$rows;PV=$pv;Unfloored=$unfloored;PerShare=if($unfloored-gt0){$unfloored/$shares}else{D '0'}}}
$o5Reported=O5 $false;$o5Corrected=O5 $true

# Balance and arithmetic checks against the published model CSVs, used only after independent calculation.
$checks=@();foreach($s in $scenarios){$m=$results|?{$_.ID-eq$s.ID-and$_.Mode-eq'Reported'};$published=Import-Csv ('.\03-model-{0}-schedule.csv'-f$s.ID.ToLower());$maxRowDiff=D '0';$maxBal=D '0';for($i=0;$i-lt10;$i++){$diff=[math]::Abs([double]($m.Rows[$i].Owner-(D $published[$i].OwnerCash)));if($diff-gt[double]$maxRowDiff){$maxRowDiff=[decimal]$diff};$bal=[math]::Abs([double]($m.Rows[$i].IC-$m.Rows[$i].NWC-$m.Rows[$i].Long));if($bal-gt[double]$maxBal){$maxBal=[decimal]$bal}};$publishedValue=(Import-Csv '.\03-model-summary.csv'|?{$_.ID-eq$s.ID}).PerShare;$checks+=[pscustomobject]@{ID=$s.ID;Published=(D $publishedValue);Independent=$m.PerShare;Difference=$m.PerShare-(D $publishedValue);MaxOwnerRowDifference=$maxRowDiff;MaxBalanceResidual=$maxBal}}

$weightedReported=D '0';$weightedCorrected=D '0';$weightedTruePre=D '0';$weightedNoTop=D '0';$weightedNoExplicitTop=D '0';foreach($s in $scenarios){$weightedReported+=$s.P*($results|?{$_.ID-eq$s.ID-and$_.Mode-eq'Reported'}).PerShare;$weightedCorrected+=$s.P*($results|?{$_.ID-eq$s.ID-and$_.Mode-eq'Corrected'}).PerShare;$weightedTruePre+=$s.P*($results|?{$_.ID-eq$s.ID-and$_.Mode-eq'TruePreFade'}).PerShare;$weightedNoTop+=$s.P*($results|?{$_.ID-eq$s.ID-and$_.Mode-eq'NoTopUp'}).PerShare;$weightedNoExplicitTop+=$s.P*($results|?{$_.ID-eq$s.ID-and$_.Mode-eq'NoExplicitTopUp'}).PerShare}
$prob=($scenarios|Measure-Object P -Sum).Sum+(D '.02')
$postBalanceRepurchaseBound=(D '10')/$shares
$weightedVariants=[ordered]@{Corrected=(D '0');ZeroBorrow=(D '0');RateMinus100bp=(D '0');RatePlus100bp=(D '0')};foreach($s in $scenarios){$v=$valuationVariants|?{$_.ID-eq$s.ID};foreach($k in @($weightedVariants.Keys)){$weightedVariants[$k]+=$s.P*(D $v.$k)}}
$publishedSummary=Import-Csv '.\03-model-summary.csv';$effectRows=@();$weightedPublishedPreFade=D '0';foreach($s in $scenarios){$pub=$publishedSummary|?{$_.ID-eq$s.ID};$reported=$results|?{$_.ID-eq$s.ID-and$_.Mode-eq'Reported'};$corrected=$results|?{$_.ID-eq$s.ID-and$_.Mode-eq'Corrected'};$truePre=$results|?{$_.ID-eq$s.ID-and$_.Mode-eq'TruePreFade'};$noExplicit=$results|?{$_.ID-eq$s.ID-and$_.Mode-eq'NoExplicitTopUp'};$weightedPublishedPreFade+=$s.P*(D $pub.PreFadePerShare);$effectRows+=[pscustomobject]@{ID=$s.ID;TerminalCorrection=$corrected.PerShare-$reported.PerShare;PreFadeCorrection=$truePre.PerShare-(D $pub.PreFadePerShare);UnidentifiedTopupSensitivity=$noExplicit.PerShare-$corrected.PerShare}}
$o5UnflooredTaxEffectPerShare=($o5Corrected.Unfloored-$o5Reported.Unfloored)/$shares

'Arithmetic test: '+$test
'TTM: '+(($ttm.GetEnumerator()|%{"$($_.Key)=$($_.Value)"})-join'; ')
"r=$r; L=$L; Probability=$prob"
'Independent checks:';$checks|Format-Table -AutoSize
'Modes:';$results|Select ID,Mode,PerShare,TermBaseOther,TermOther,TermRONIC,TermBalanceROIC|Format-Table -AutoSize
"O5 reported PV=$($o5Reported.PV), unfloored=$($o5Reported.Unfloored), per-share=$($o5Reported.PerShare)"
"O5 corrected PV=$($o5Corrected.PV), unfloored=$($o5Corrected.Unfloored), per-share=$($o5Corrected.PerShare), P1 tax=$($o5Corrected.Rows[0].Tax)"
"Weighted reported operating=$weightedReported; corrected operating=$weightedCorrected; true-prefade=$weightedTruePre; no-topup=$weightedNoTop"
"Weighted no-explicit-topup, terminal discipline retained=$weightedNoExplicitTop"
"Post-balance-sheet $10m cash-only mismatch bound per share=$postBalanceRepurchaseBound"
'Corrected valuation variants:';$valuationVariants|Format-Table -AutoSize
'Weighted valuation variants: '+(($weightedVariants.GetEnumerator()|%{"$($_.Key)=$($_.Value)"})-join'; ')
'Per-outcome signed effects:';$effectRows|Format-Table -AutoSize
"Weighted published pre-fade=$weightedPublishedPreFade; corrected pre-fade=$weightedTruePre; effect=$($weightedTruePre-$weightedPublishedPreFade); O5 unfloored tax effect/share=$o5UnflooredTaxEffectPerShare"

$results|Select ID,Mode,PerShare,PVExplicit,PVTerminal,Equity,TermRevenue,TermEBITDA,TermDA,TermCapex,TermWC,TermBaseOther,TermOther,TermNetInv,TermBorrow,TermNOPAT,TermOwner,TermEndingIC,TermReinvestmentRate,TermRONIC,TermBalanceROIC|Export-Csv '.\04-refute-recomputed-values.csv' -NoTypeInformation
$checks|Export-Csv '.\04-refute-checks.csv' -NoTypeInformation
$valuationVariants|Export-Csv '.\04-refute-valuation-variants.csv' -NoTypeInformation
$effectRows|Export-Csv '.\04-refute-effects.csv' -NoTypeInformation
$results|Where-Object Mode -eq 'Corrected'|ForEach-Object{[pscustomobject]@{ID=$_.ID;TerminalRevenue=$_.TermRevenue;EBITDAMargin=$_.TermEBITDA/$_.TermRevenue;DA=$_.TermDA;Capex=$_.TermCapex;WCInvestment=$_.TermWC;OtherReinvestment=$_.TermOther;NetInvestment=$_.TermNetInv;NetBorrowing=$_.TermBorrow;NOPAT=$_.TermNOPAT;OwnerCash=$_.TermOwner;EndingIC=$_.TermEndingIC;ReinvestmentRate=$_.TermReinvestmentRate;RONIC=$_.TermRONIC;BalanceROIC=$_.TermBalanceROIC}}|Export-Csv '.\04-refute-terminal-summary.csv' -NoTypeInformation
