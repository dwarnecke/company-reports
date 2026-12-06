# Independent refutation-stage recomputation of Anthropic's baseline and DCF.
# USD millions, shares millions, rates decimals. This script does not invoke
# the model-stage script or consume its calculated schedule rows.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$s) { [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function A([string]$s) { @($s.Split(',') | ForEach-Object { D $_.Trim() }) }
function F([decimal]$x,[int]$n=3) { $x.ToString(('N'+$n),[Globalization.CultureInfo]::InvariantCulture) }

[decimal]$known=(D '1.2')+(D '3.4')
if($known -ne (D '4.6')){throw 'Decimal arithmetic test failed'}
Write-Output "Known decimal test: 1.2 + 3.4 = $known"

# Rate and capitalization inputs.
[decimal]$Treasury=D '0.0498'; [decimal]$ERP=D '0.0441'; [decimal]$R=$Treasury+$ERP
[decimal]$G=D '0.03'; [decimal]$LeaseAndNewDebtRate=D '0.066'
[decimal]$BaseShares=D '15670.719613'
[decimal]$RolloverFixedShares=D '1563.617444'
[decimal]$ProFormaExcess=D '136984'; [decimal]$OptionProceeds=D '5163.337237'
[decimal]$QuotedResidualNoteFV=D '110873'
[decimal]$OldNonOperating=$ProFormaExcess+$OptionProceeds-$QuotedResidualNoteFV
[decimal]$NonOperatingBeforeRemainingNote=$ProFormaExcess+$OptionProceeds

# The 2024 NPA principal and fixed conversion price identify its fixed shares;
# the residual of the filed 1,563.617444m total is the remaining 2023 NPA.
[decimal]$Amazon2024Principal=D '4017'; [decimal]$Amazon2024FixedPrice=D '5.0478'
[decimal]$Amazon2023FixedPrice=D '2.0928'
[decimal]$Amazon2024FixedShares=$Amazon2024Principal/$Amazon2024FixedPrice
[decimal]$Amazon2023FixedShares=$RolloverFixedShares-$Amazon2024FixedShares
[decimal]$Amazon2023RemainingPrincipal=$Amazon2023FixedShares*$Amazon2023FixedPrice
[decimal]$AmazonRemainingPrincipal=$Amazon2024Principal+$Amazon2023RemainingPrincipal

# Operating balance-sheet inputs.
[decimal]$OperatingCash=D '75700'
[decimal]$OpeningNwc=(D '7892')+(D '1283')+(D '2540')+(D '4265')-((D '9426')-(D '349'))-(D '1971')-(D '2810')-((D '1974')-(D '1325'))
[decimal]$OpeningPpe=D '3061'; [decimal]$OpeningOther=(D '2839')+(D '595')
[decimal]$OpeningIc=$OperatingCash+$OpeningNwc+$OpeningPpe+$OpeningOther
[decimal]$AmazonPrincipal=D '6203'; [decimal]$FinanceLeases=D '1674'
[decimal]$OpeningDebt=$AmazonPrincipal+$FinanceLeases; [decimal]$L=$OpeningDebt/$OpeningIc

# Independently re-derived TTM baseline: FY2025 + 9M2026 - 9M2025.
$Baseline=@(
 [pscustomobject]@{Line='Revenue';FY=D '4585';CY=D '33242';PY=D '2545'},
 [pscustomobject]@{Line='Net income';FY=D '-41965';CY=D '-104039';PY=D '-25107'},
 [pscustomobject]@{Line='D&A';FY=D '40';CY=D '250';PY=D '24'},
 [pscustomobject]@{Line='Capex';FY=D '131';CY=D '925';PY=D '111'},
 [pscustomobject]@{Line='Working-capital investment';FY=D '-3257';CY=D '-438';PY=D '-2340'},
 [pscustomobject]@{Line='Other reinvestment';FY=D '54';CY=D '1955';PY=D '51'},
 [pscustomobject]@{Line='Net borrowing';FY=D '3450';CY=D '-88';PY=D '2050'}
)
Write-Output 'TTM baseline: Line|FY2025|9M2026|9M2025|TTM'
foreach($b in $Baseline){$ttm=$b.FY+$b.CY-$b.PY; Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $b.Line,(F $b.FY),(F $b.CY),(F $b.PY),(F $ttm))}
[decimal]$MechanicalOwnerCash=(D '-120897')+(D '266')-(D '945')-(D '-1355')-(D '1958')+(D '1312')
if($MechanicalOwnerCash -ne (D '-120867')){throw 'TTM owner-cash bridge failed'}

function New-S {
 param([string]$Id,[decimal]$P,[decimal]$C1,[decimal]$S1,[decimal[]]$Cg,[decimal[]]$Sg,[decimal[]]$Om,[decimal[]]$Cap,[decimal[]]$Da,[decimal[]]$Wc,[decimal[]]$Other,[decimal[]]$Tax,[decimal[]]$MinTax)
 [pscustomobject]@{Id=$Id;P=$P;C1=$C1;S1=$S1;Cg=$Cg;Sg=$Sg;Om=$Om;Cap=$Cap;Da=$Da;Wc=$Wc;Other=$Other;Tax=$Tax;MinTax=$MinTax}
}

# Combined revenue growth is independently built from the stated volume/price
# and seat/ARPU drivers: (1 + physical growth) * (1 + price growth) - 1.
function Combine([decimal[]]$q,[decimal[]]$p){
 $z=@(); for($i=0;$i -lt $q.Count;$i++){$z+=((D '1')+$q[$i])*((D '1')+$p[$i])-(D '1')}; return $z
}

$O1=New-S 'O1' (D '.22') (D '82000') (D '18000') `
  (Combine (A '.65,.48,.37,.29,.23,.18,.14,.09,.06') (A '-.06,-.05,-.04,-.03,-.02,-.01,0,0,-.01')) `
  (Combine (A '.50,.40,.32,.25,.20,.15,.12,.08,.05') (A '.02,.02,.02,.02,.01,.01,0,0,0')) `
  (A '.08,.18,.27,.32,.35,.37,.38,.39,.40,.41') (A '.04,.06,.07,.07,.07,.065,.06,.06,.06,.06') (A '.01,.02,.03,.04,.045,.045,.045,.04,.04,.04') (A '.04,.04,.04,.04,.04,.04,.04,.04,.04,.04') (A '.08,.10,.11,.10,.08,.08,.08,.08,.08,.08') (A '.05,.08,.12,.16,.20,.22,.23,.24,.25,.25') (A '.005,.005,.005,.005,.005,.005,.005,.005,.005,.005')
$O2=New-S 'O2' (D '.33') (D '72000') (D '18000') `
  (Combine (A '.55,.40,.31,.23,.18,.14,.11,.08,.06') (A '-.08,-.07,-.06,-.05,-.04,-.03,-.02,-.01,-.01')) `
  (Combine (A '.45,.32,.25,.18,.14,.10,.08,.06,.05') (A '0,0,0,0,0,0,0,-.01,-.01')) `
  (A '.04,.12,.20,.25,.28,.29,.30,.30,.30,.30') (A '.04,.055,.06,.06,.06,.055,.05,.05,.05,.05') (A '.01,.02,.03,.035,.04,.04,.04,.04,.04,.04') (A '.04,.04,.04,.04,.04,.04,.04,.04,.04,.04') (A '.08,.10,.10,.09,.075,.07,.065,.065,.065,.065') (A '.04,.07,.10,.14,.18,.21,.23,.24,.25,.25') (A '.005,.005,.005,.005,.005,.005,.005,.005,.005,.005')
$O3=New-S 'O3' (D '.23') (D '65000') (D '17000') `
  (Combine (A '.55,.42,.30,.22,.17,.13,.10,.08,.07') (A '-.12,-.10,-.10,-.09,-.08,-.07,-.05,-.04,-.04')) `
  (Combine (A '.40,.30,.22,.15,.10,.08,.06,.05,.04') (A '-.02,-.02,-.02,-.02,-.02,-.02,-.01,-.01,-.01')) `
  (A '0,.03,.05,.07,.08,.09,.10,.11,.12,.13') (A '.035,.05,.055,.055,.05,.045,.04,.04,.04,.04') (A '.01,.015,.02,.025,.03,.03,.03,.03,.03,.03') (A '.05,.05,.05,.05,.05,.05,.05,.05,.05,.05') (A '.12,.14,.13,.12,.10,.09,.09,.085,.08,.08') (A '.01,.02,.03,.05,.07,.10,.12,.15,.18,.20') (A '.005,.005,.005,.005,.005,.005,.005,.005,.005,.005')
$O4=New-S 'O4' (D '.14') (D '56000') (D '16000') `
  (Combine (A '.20,.05,-.12,-.20,-.18,-.12,-.07,-.02,.03') (A '-.10,-.10,-.10,-.08,-.05,-.03,-.02,0,0')) `
  (Combine (A '.15,0,-.10,-.15,-.12,-.08,-.05,0,.02') (A '-.03,-.03,-.03,-.03,-.02,-.02,-.01,0,0')) `
  (A '-.05,-.10,-.20,-.20,-.15,-.10,-.05,0,.03,.05') (A '.03,.03,.025,.02,.015,.015,.015,.015,.02,.02') (A '.01,.015,.02,.02,.02,.02,.02,.02,.02,.02') (A '.05,.05,.05,.05,.05,.05,.05,.05,.05,.05') (A '.10,.08,.06,.04,.03,.02,.02,.02,.025,.03') (A '0,0,0,0,0,0,0,0,.05,.10') (A '.005,.005,.005,.005,.005,.005,.005,.005,.005,.005')
$Scenarios=@($O1,$O2,$O3,$O4)

function Build([pscustomobject]$s,[bool]$CorrectInterest){
 [decimal]$c=$s.C1; [decimal]$sub=$s.S1; [decimal]$nwc=$OpeningNwc; [decimal]$debt=$OpeningDebt
 [decimal]$ppe=$OpeningPpe; [decimal]$otherAsset=$OpeningOther; [decimal]$cum=0; $rows=@()
 for($i=0;$i -lt 10;$i++){
  if($i -gt 0){$c*=((D '1')+$s.Cg[$i-1]);$sub*=((D '1')+$s.Sg[$i-1])}
  [decimal]$rev=$c+$sub; [decimal]$oi=$rev*$s.Om[$i]
  [decimal]$interestBase=if($CorrectInterest){$debt-$AmazonPrincipal}else{$debt}
  [decimal]$interest=$interestBase*$LeaseAndNewDebtRate
  [decimal]$pretax=$oi-$interest
  [decimal]$tax=if($pretax -gt 0){$pretax*$s.Tax[$i]}else{$rev*$s.MinTax[$i]}
  [decimal]$ni=$pretax-$tax; [decimal]$da=$rev*$s.Da[$i]; [decimal]$capex=$rev*$s.Cap[$i]
  [decimal]$endingNwc=$rev*$s.Wc[$i]; [decimal]$wcInv=$endingNwc-$nwc; [decimal]$other=$rev*$s.Other[$i]
  [decimal]$netInv=$capex-$da+$wcInv+$other; [decimal]$borrow=$L*$netInv
  [decimal]$oc=$ni+$da-$capex-$wcInv-$other+$borrow
  $ppe+=($capex-$da);$otherAsset+=$other;$nwc=$endingNwc;$debt+=$borrow;$cum+=$oc
  [decimal]$ic=$OperatingCash+$nwc+$ppe+$otherAsset
  if([math]::Abs([double](($ic-$OpeningIc)-(($rows|ForEach-Object NetInv|Measure-Object -Sum).Sum+$netInv))) -gt .001){throw "$($s.Id) IC roll failed"}
  $rows += [pscustomobject]@{T=$i+1;Revenue=$rev;OI=$oi;Interest=$interest;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wcInv;Other=$other;NetInv=$netInv;Borrow=$borrow;OC=$oc;Cum=$cum;Debt=$debt;IC=$ic}
 }
 $last=$rows[-1]; [decimal]$tr=$last.Revenue*((D '1')+$G); [decimal]$toi=$tr*$s.Om[9]
 [decimal]$terminalInterestBase=if($CorrectInterest){$last.Debt-$AmazonPrincipal}else{$last.Debt}
 [decimal]$tInterest=$terminalInterestBase*$LeaseAndNewDebtRate; [decimal]$tPretax=$toi-$tInterest
 [decimal]$tTax=if($tPretax -gt 0){$tPretax*$s.Tax[9]}else{$tr*$s.MinTax[9]}
 [decimal]$tNi=$tPretax-$tTax;[decimal]$tDa=$tr*$s.Da[9];[decimal]$tCap=$tr*$s.Cap[9]
 [decimal]$tWc=$tr*$s.Wc[9]-$last.Revenue*$s.Wc[9];[decimal]$tOther=$tr*$s.Other[9]
 [decimal]$tInv=$tCap-$tDa+$tWc+$tOther;[decimal]$tBorrow=$L*$tInv
 [decimal]$tOc=$tNi+$tDa-$tCap-$tWc-$tOther+$tBorrow
 [pscustomobject]@{S=$s;Rows=$rows;TerminalRevenue=$tr;TerminalOC=$tOc;TerminalInv=$tInv}
}

function PV([pscustomobject]$m){
 [decimal]$pv=0;[decimal]$df=1
 foreach($x in $m.Rows){$df*=((D '1')+$R);$pv+=$x.OC/$df}
 [decimal]$tv=$m.TerminalOC/($R-$G);$pv+=$tv/$df
 [pscustomobject]@{PV=$pv;TV=$tv;DF10=$df}
}

function ConvertedPerShare([decimal]$EquityBeforeRemainingNote){
 # At values above both fixed conversion prices, use the filed fixed shares.
 [decimal]$fixed=$EquityBeforeRemainingNote/($BaseShares+$RolloverFixedShares)
 if($fixed -ge $Amazon2024FixedPrice){return [pscustomobject]@{Value=$fixed;Method='all fixed conversion shares'}}
 # Between the two prices, 2023 converts at fixed price and 2024 converts at
 # market value; algebra removes the 2024 principal claim from the numerator.
 [decimal]$middle=($EquityBeforeRemainingNote-$Amazon2024Principal)/($BaseShares+$Amazon2023FixedShares)
 if($middle -ge $Amazon2023FixedPrice){return [pscustomobject]@{Value=$middle;Method='2023 fixed; 2024 at market'}}
 # Below both prices, both note claims consume remaining cash principal.
 [decimal]$low=($EquityBeforeRemainingNote-$AmazonRemainingPrincipal)/$BaseShares
 return [pscustomobject]@{Value=$low;Method='both at market/principal claim'}
}

$Results=@()
foreach($scenario in $Scenarios){
 $oldM=Build $scenario $false; $oldPv=PV $oldM
 $r1M=Build $scenario $true; $r1Pv=PV $r1M
 [decimal]$modeled=($oldPv.PV+$OldNonOperating)/$BaseShares;if($modeled -lt 0){$modeled=0}
 [decimal]$afterInterest=($r1Pv.PV+$OldNonOperating)/$BaseShares;if($afterInterest -lt 0){$afterInterest=0}
 $converted=ConvertedPerShare ($r1Pv.PV+$NonOperatingBeforeRemainingNote)
 # The policy requires one diluted count held constant across outcomes. Use the
 # filed fixed-conversion rollover-share count in every operating outcome and
 # retain the price-clause calculation as a sensitivity, not a second count.
 [decimal]$corrected=($r1Pv.PV+$NonOperatingBeforeRemainingNote)/($BaseShares+$RolloverFixedShares);if($corrected -lt 0){$corrected=0}
 $Results += [pscustomobject]@{Id=$scenario.Id;P=$scenario.P;Modeled=$modeled;AfterInterest=$afterInterest;Corrected=$corrected;InterestEffect=$afterInterest-$modeled;NoteEffect=$corrected-$afterInterest;PVold=$oldPv.PV;PVnew=$r1Pv.PV;TVold=$oldPv.TV;TVnew=$r1Pv.TV;TerminalOCold=$oldM.TerminalOC;TerminalOCnew=$r1M.TerminalOC;Method=('fixed diluted count; price-clause sensitivity '+(F $converted.Value 6));Cum=$r1M.Rows[-1].Cum;P10Margin=$r1M.Rows[-1].OC/$r1M.Rows[-1].Revenue;DF10=$oldPv.DF10}
}

# O5 is separately valued on default and zero common recovery; its value stays zero.
$Results += [pscustomobject]@{Id='O5';P=D '.08';Modeled=D '0';AfterInterest=D '0';Corrected=D '0';InterestEffect=D '0';NoteEffect=D '0';PVold=D '-81528.9';PVnew=D '-81528.9';TVold=D '0';TVnew=D '0';TerminalOCold=D '0';TerminalOCnew=D '0';Method='zero common recovery';Cum=D '0';P10Margin=D '0';DF10=$Results[0].DF10}

[decimal]$pSum=($Results|ForEach-Object P|Measure-Object -Sum).Sum
if($pSum -ne (D '1')){throw "Probability sum failed: $pSum"}
[decimal]$oldWeighted=0;[decimal]$r1Weighted=0;[decimal]$newWeighted=0
foreach($z in $Results){$oldWeighted+=$z.P*$z.Modeled;$r1Weighted+=$z.P*$z.AfterInterest;$newWeighted+=$z.P*$z.Corrected}

Write-Output ("Constants: r={0}; opening IC={1}; debt={2}; L={3}; base shares={4}; rollover fixed shares={5}; remaining note principal derived={6}" -f (F $R 6),(F $OpeningIc),(F $OpeningDebt),(F $L 9),(F $BaseShares 6),(F $RolloverFixedShares 6),(F $AmazonRemainingPrincipal))
Write-Output 'Recomputation: ID|Modeled reproduction|After zero-interest correction|After note conversion correction|Interest effect|Note effect|Note method|Corrected cumulative OC|P10 OC margin'
foreach($z in $Results){Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $z.Id,(F $z.Modeled 6),(F $z.AfterInterest 6),(F $z.Corrected 6),(F $z.InterestEffect 6),(F $z.NoteEffect 6),$z.Method,(F $z.Cum),(F $z.P10Margin 6))}
Write-Output ("Weighted|{0}|{1}|{2}|{3}|{4}" -f (F $oldWeighted 6),(F $r1Weighted 6),(F $newWeighted 6),(F ($r1Weighted-$oldWeighted) 6),(F ($newWeighted-$r1Weighted) 6))
Write-Output ("Probability sum={0}; DF10={1}" -f (F $pSum 9),(F $Results[0].DF10 12))
Write-Output 'DCF mechanics: ID|Original PV future|Original terminal OC|Original TV at P10|Corrected-interest PV future|Corrected-interest terminal OC|Corrected-interest TV at P10'
foreach($z in $Results){Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f $z.Id,(F $z.PVold),(F $z.TerminalOCold),(F $z.TVOld),(F $z.PVnew),(F $z.TerminalOCnew),(F $z.TVnew))}

# Period-1 and partition checks on corrected schedules.
Write-Output 'P1 checks: ID|Revenue|vs 67,824 run rate|OI margin|Capex|D&A'
foreach($scenario in $Scenarios){$m=Build $scenario $true;$x=$m.Rows[0];Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $scenario.Id,(F $x.Revenue),(F ($x.Revenue/(D '67824')-(D '1')) 6),(F ($x.OI/$x.Revenue) 6),(F $x.Capex),(F $x.DA))}

# The old model's P5-ratio terminal sensitivity is independently rebuilt.
function PreFadeValue([pscustomobject]$s,[pscustomobject]$m,[bool]$CorrectInterest){
 $pv=PV $m;[decimal]$df=$pv.DF10;[decimal]$tr=$m.TerminalRevenue;[decimal]$oi=$tr*$s.Om[4]
 [decimal]$interestBase=if($CorrectInterest){$m.Rows[-1].Debt-$AmazonPrincipal}else{$m.Rows[-1].Debt}
 [decimal]$pretax=$oi-$interestBase*$LeaseAndNewDebtRate
 [decimal]$tax=if($pretax -gt 0){$pretax*$s.Tax[4]}else{$tr*$s.MinTax[4]}
 [decimal]$ni=$pretax-$tax;[decimal]$da=$tr*$s.Da[4];[decimal]$cap=$tr*$s.Cap[4]
 [decimal]$wc=$tr*$s.Wc[4]-$m.Rows[-1].Revenue*$s.Wc[4];[decimal]$other=$tr*$s.Other[4]
 [decimal]$inv=$cap-$da+$wc+$other;[decimal]$cf=$ni+$da-$cap-$wc-$other+$L*$inv
 [decimal]$pvRows=0;[decimal]$f=1;foreach($x in $m.Rows){$f*=((D '1')+$R);$pvRows+=$x.OC/$f}
 [decimal]$total=$pvRows+($cf/($R-$G))/$df
 return ($total+$OldNonOperating)/$BaseShares
}
Write-Output 'Pre-fade reproduction: ID|Per share (old capitalization and interest)'
foreach($scenario in $Scenarios){$m=Build $scenario $false;$v=PreFadeValue $scenario $m $false;if($v -lt 0){$v=0};Write-Output ("{0}|{1}" -f $scenario.Id,(F $v 6))}
