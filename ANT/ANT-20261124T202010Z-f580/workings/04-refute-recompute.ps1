# Independent refute-stage reconstruction of the ANT outcome valuation.
# Valuation date: 2026-11-24. USD millions except per-share values and shares (millions).
# All calculation arithmetic is [decimal]; discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$s) { [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function A([string[]]$values) { $a=@(); foreach($v in $values){$a+=(D $v)}; return ,$a }
function MinD([decimal]$a,[decimal]$b){if($a -lt $b){$a}else{$b}}
function MaxD([decimal]$a,[decimal]$b){if($a -gt $b){$a}else{$b}}
function AbsD([decimal]$a){if($a -lt (D '0')){-$a}else{$a}}

# Required small known calculation.
[decimal]$knownAccumulator = D '1'
$knownAccumulator *= D '1.10'
$knownAccumulator *= D '1.10'
[decimal]$knownCheck = (D '100') / $knownAccumulator
if ($knownCheck -lt (D '82.6446') -or $knownCheck -gt (D '82.6447')) { throw 'Known discount check failed.' }

# Independently re-derived TTM baseline: FY2025 + 9M2026 - 9M2025.
$history = [ordered]@{
  Revenue=@(4585,33242,2545); OperatingIncome=@(-8060,-1260,-5224); NetIncome=@(-41965,-104039,-25107)
  DepreciationAndAmortization=@(40,250,24); CapitalExpenditures=@(131,925,111)
  LeasedAssetPrepayments=@(54,1955,51); StockBasedCompensation=@(1165,3255,591)
  CashFromOperations=@(-2637,6569,-2024); OtherInvestingCashOutlays=@(23,248,23)
  ComputeAndInfrastructure=@(7326,18808,4381); ResearchAndDevelopment=@(6338,19240,3594)
  ConsumptionRevenue=@(3796,26306,2125); SubscriptionRevenue=@(789,6936,420)
  AccountsReceivableCashFlow=@(-834,-7076,-500); PrepaidsAndOtherAssetsCashFlow=@(1771,1435,779)
  AccountsPayableAndOtherLiabilitiesCashFlow=@(2079,4377,1867); LeaseLiabilitiesCashFlow=@(13,-11,24)
  DeferredRevenueCashFlow=@(241,1702,194)
}
$ttm=[ordered]@{}
foreach($k in $history.Keys){$v=$history[$k];$ttm[$k]=(D "$($v[0])")+(D "$($v[1])")-(D "$($v[2])")}
[decimal]$ttmWci = -($ttm.AccountsReceivableCashFlow+$ttm.PrepaidsAndOtherAssetsCashFlow+$ttm.AccountsPayableAndOtherLiabilitiesCashFlow+$ttm.LeaseLiabilitiesCashFlow+$ttm.DeferredRevenueCashFlow)
[decimal]$ttmAcquisitionConsideration=(D '171')+(D '589')

# Valuation constants checked in primary sources.
[decimal]$treasury = D '0.0492'
[decimal]$erp = D '0.0441'
[decimal]$r = $treasury + $erp
[decimal]$g = D '0.04'
[decimal]$taxRate = D '0.25'
[decimal]$openingNol = D '8200'
[decimal]$openingCredits = D '999'
[decimal]$openingDebt = D '1674'
[decimal]$debtRate = D '0.066'
[decimal]$minimumOperatingCash = D '35000'

# Operating balance sheet at 2026-09-30. Excess assets are kept outside it.
[decimal]$openingCash = D '35000'
[decimal]$openingAr = D '7892'
[decimal]$openingPrepaids = D '1283'
[decimal]$openingCurrentOpLiabilities = D '11322'
[decimal]$openingPpe = D '3061'
[decimal]$openingOtherAssetsNet = D '7054'
[decimal]$openingWorkingCapital = $openingCash+$openingAr+$openingPrepaids-$openingCurrentOpLiabilities
[decimal]$openingOperatingEquity = $openingCash+$openingAr+$openingPrepaids+$openingPpe+$openingOtherAssetsNet-$openingCurrentOpLiabilities-$openingDebt

# Sequential correction cases. R1 reflects the actual full over-allotment close; R2 completes the
# prospectus's gross diluted bridge; R3 corrects the NOL roll-forward and 80% deduction ceiling.
$cases = [ordered]@{
  Original = [pscustomobject]@{Shares=D '17616.773420';Cash=D '232351';Equity=D '128887';CorrectTax=$false}
  R1       = [pscustomobject]@{Shares=D '17763.773420';Cash=D '244552';Equity=D '141088';CorrectTax=$false}
  R2       = [pscustomobject]@{Shares=D '18346.796755';Cash=D '244552';Equity=D '141088';CorrectTax=$false}
  R3       = [pscustomobject]@{Shares=D '18346.796755';Cash=D '244552';Equity=D '141088';CorrectTax=$true}
}

$outcomes=@(
 [pscustomobject]@{Id='O1';Name='Frontier compounding';P=D '.30';R=D '.20';Freeze=5;C=D '96000';S=D '24000';
  CG=A @('0','.55','.40','.30','.23','.18','.14','.10','.08','.06');SG=A @('0','.50','.42','.35','.28','.22','.17','.13','.09','.06');
  M=A @('.05','.15','.25','.35','.40','.39','.38','.37','.36','.35');Sbc=A @('.10','.09','.08','.07','.06','.055','.05','.045','.0425','.04');
  Da=A @('.03','.04','.05','.06','.07','.075','.08','.08','.08','.08');Cx=A @('.12','.15','.16','.16','.14','.12','.10','.09','.08','.08');
  Oth=A @('.12','.12','.10','.09','.08','.07','.06','.055','.05','.05');Nwc=A @('-.05','-.05','-.05','-.05','-.05','-.05','-.05','-.05','-.05','-.05');Days=D '45';Prep=D '.02'},
 [pscustomobject]@{Id='O2';Name='Enterprise control';P=D '.25';R=D '.15';Freeze=5;C=D '70000';S=D '35000';
  CG=A @('0','.35','.25','.20','.16','.13','.10','.08','.06','.055');SG=A @('0','.45','.35','.28','.22','.18','.14','.11','.08','.055');
  M=A @('.02','.10','.20','.30','.35','.34','.33','.32','.31','.30');Sbc=A @('.10','.09','.08','.07','.065','.06','.055','.0525','.05','.05');
  Da=A @('.03','.04','.05','.06','.065','.07','.07','.07','.07','.07');Cx=A @('.10','.13','.14','.13','.11','.10','.09','.08','.07','.07');
  Oth=A @('.10','.10','.09','.08','.07','.06','.05','.045','.04','.04');Nwc=A @('-.04','-.04','-.04','-.04','-.04','-.04','-.04','-.04','-.04','-.04');Days=D '50';Prep=D '.02'},
 [pscustomobject]@{Id='O3';Name='Commodity supplier';P=D '.20';R=$r;Freeze=5;C=D '72000';S=D '18000';
  CG=A @('0','.25','.20','.16','.13','.10','.08','.07','.06','.05');SG=A @('0','.20','.18','.15','.12','.10','.08','.07','.06','.05');
  M=A @('-.05','0','.08','.16','.20','.19','.18','.17','.16','.15');Sbc=A @('.11','.10','.09','.08','.075','.07','.065','.06','.06','.06');
  Da=A @('.03','.04','.05','.06','.065','.065','.06','.06','.06','.06');Cx=A @('.08','.10','.11','.11','.09','.08','.07','.065','.06','.06');
  Oth=A @('.08','.08','.07','.06','.05','.045','.04','.035','.03','.03');Nwc=A @('0','0','0','0','0','0','0','0','0','0');Days=D '55';Prep=D '.02'},
 [pscustomobject]@{Id='O4';Name='Safety brake';P=D '.10';R=$r;Freeze=5;C=D '52500';S=D '22500';
  CG=A @('0','.15','.12','.10','.08','.07','.06','.055','.05','.045');SG=A @('0','.18','.14','.11','.09','.08','.07','.06','.05','.045');
  M=A @('-.15','-.08','0','.10','.15','.14','.13','.12','.11','.10');Sbc=A @('.12','.11','.10','.09','.08','.075','.07','.07','.07','.07');
  Da=A @('.03','.04','.05','.06','.07','.07','.07','.07','.07','.07');Cx=A @('.10','.13','.14','.13','.11','.09','.08','.075','.07','.07');
  Oth=A @('.12','.12','.10','.08','.07','.06','.05','.045','.04','.04');Nwc=A @('.02','.02','.02','.02','.02','.02','.02','.02','.02','.02');Days=D '60';Prep=D '.02'},
 [pscustomobject]@{Id='O5';Name='Capacity retrenchment';P=D '.10';R=$r;Freeze=6;C=D '48000';S=D '12000';
  CG=A @('0','-.05','0','.05','.07','.07','.06','.05','.045','.04');SG=A @('0','0','.03','.05','.06','.06','.05','.045','.04','.04');
  M=A @('-.40','-.30','-.20','-.10','0','.08','.07','.06','.055','.05');Sbc=A @('.13','.12','.11','.10','.09','.085','.08','.08','.08','.08');
  Da=A @('.04','.06','.08','.10','.10','.09','.08','.07','.06','.06');Cx=A @('.15','.20','.22','.20','.15','.10','.08','.07','.06','.06');
  Oth=A @('.20','.20','.18','.15','.12','.08','.06','.05','.04','.04');Nwc=A @('.03','.03','.03','.03','.03','.03','.03','.03','.03','.03');Days=D '65';Prep=D '.02'}
)

function Value-Outcome($o,$case,[decimal]$discountRate,[bool]$borrow,[bool]$freeze) {
  [decimal]$debtShare=$openingDebt/($openingDebt+[decimal]$case.Equity)
  [decimal]$excessAssets=[decimal]$case.Cash-$minimumOperatingCash
  [decimal]$cons=$o.C;[decimal]$sub=$o.S;[decimal]$debt=$openingDebt;[decimal]$equity=$openingOperatingEquity
  [decimal]$ppe=$openingPpe;[decimal]$otherAssets=$openingOtherAssetsNet;[decimal]$priorWc=$openingWorkingCapital
  [decimal]$nol=$openingNol;[decimal]$credits=$openingCredits;[decimal]$acc=D '1';[decimal]$pv=D '0'
  $rows=@()
  for($p=1;$p -le 10;$p++){
    $i=$p-1;if($p -gt 1){$cons*=((D '1')+$o.CG[$i]);$sub*=((D '1')+$o.SG[$i])};[decimal]$revenue=$cons+$sub
    $j=$i;if($freeze -and $p -gt $o.Freeze){$j=$o.Freeze-1}
    [decimal]$margin=$o.M[$j];[decimal]$daRatio=$o.Da[$j];[decimal]$capexRatio=$o.Cx[$j];[decimal]$nwcRatio=$o.Nwc[$j]
    [decimal]$ebit=$revenue*$margin;[decimal]$sbc=$revenue*$o.Sbc[$i];[decimal]$interest=$debt*$debtRate;[decimal]$pretax=$ebit-$interest
    [decimal]$tax=D '0';[decimal]$nolUsed=D '0'
    if($pretax -lt (D '0')){
      if($case.CorrectTax){$nol += -$pretax}
    } elseif($pretax -gt (D '0')) {
      if($case.CorrectTax){$nolUsed=MinD $nol ((D '.80')*$pretax)}else{$nolUsed=MinD $nol $pretax}
      $nol-=$nolUsed;[decimal]$grossTax=($pretax-$nolUsed)*$taxRate;[decimal]$creditUsed=MinD $credits $grossTax
      $credits-=$creditUsed;$tax=$grossTax-$creditUsed
    }
    [decimal]$ni=$pretax-$tax;[decimal]$da=$revenue*$daRatio;[decimal]$capex=$revenue*$capexRatio;[decimal]$other=$revenue*$o.Oth[$i]
    [decimal]$cash=MaxD $minimumOperatingCash ($revenue*(D '.03'));[decimal]$ar=$revenue*$o.Days/(D '365');[decimal]$prepaids=$revenue*$o.Prep
    [decimal]$exCashWc=$revenue*$nwcRatio;[decimal]$currentLiabilities=$ar+$prepaids-$exCashWc;[decimal]$workingCapital=$cash+$exCashWc
    [decimal]$wci=$workingCapital-$priorWc;[decimal]$netInvestment=$capex-$da+$wci+$other;[decimal]$netBorrowing=D '0'
    if($borrow){$netBorrowing=$debtShare*$netInvestment}
    [decimal]$ownerCashFlow=$ni+$da-$capex-$wci-$other+$netBorrowing
    $ppe+=($capex-$da);$otherAssets+=$other;$debt+=$netBorrowing;$equity+=($ni-$ownerCashFlow);$priorWc=$workingCapital
    [decimal]$balance=($cash+$ar+$prepaids+$ppe+$otherAssets)-($currentLiabilities+$debt+$equity)
    if((AbsD $balance) -gt (D '.000001')){throw "$($o.Id) P$p balance sheet failed: $balance"}
    $acc*=((D '1')+$discountRate);[decimal]$pvRow=$ownerCashFlow/$acc;$pv+=$pvRow
    $rows += [pscustomobject]@{P=$p;Revenue=$revenue;Ebit=$ebit;Interest=$interest;Tax=$tax;NI=$ni;Sbc=$sbc;Da=$da;Capex=$capex;Wci=$wci;Other=$other;Borrow=$netBorrowing;OCF=$ownerCashFlow;PV=$pvRow;Debt=$debt;Nol=$nol;Credits=$credits;Balance=$balance}
  }
  $last=$rows[-1];[decimal]$p11Rev=$last.Revenue*((D '1')+$g);[decimal]$p11Ebit=$p11Rev*$o.M[9];if($freeze){$p11Ebit=$p11Rev*$o.M[$o.Freeze-1]}
  [decimal]$p11Nopat=$p11Ebit*((D '1')-$taxRate);[decimal]$terminalR=$o.R;if($o.Id -in @('O3','O4','O5')){$terminalR=$discountRate}
  [decimal]$p11Investment=($g/$terminalR)*$p11Nopat;[decimal]$p11Pretax=$p11Ebit-$last.Debt*$debtRate;[decimal]$p11Ni=$p11Pretax*((D '1')-$taxRate)
  [decimal]$terminalL=D '0';if($borrow){$terminalL=$debtShare};[decimal]$p11Ocf=$p11Ni-$p11Investment+$terminalL*$p11Investment
  [decimal]$tv=$p11Ocf/($discountRate-$g);[decimal]$pvTv=$tv/$acc;[decimal]$unfloored=$pv+$pvTv+$excessAssets;[decimal]$value=MaxD (D '0') $unfloored
  [pscustomobject]@{Id=$o.Id;Name=$o.Name;P=$o.P;Rows=$rows;PvExplicit=$pv;P11Nopat=$p11Nopat;P11Investment=$p11Investment;P11Ocf=$p11Ocf;TV=$tv;PvTv=$pvTv;Unfloored=$unfloored;PerShare=$value/[decimal]$case.Shares;UnflooredPerShare=$unfloored/[decimal]$case.Shares;DebtShare=$debtShare;ExcessAssets=$excessAssets}
}

function Value-Liquidation($case){
  [decimal]$nonCashRecovery=(D '22449')*(D '.25');[decimal]$liabilities=D '125913';[decimal]$claim=((D '900893')-(D '186200'))*(D '.25')
  [decimal]$cost=([decimal]$case.Cash+$nonCashRecovery)*(D '.05');[decimal]$unfloored=[decimal]$case.Cash+$nonCashRecovery-$liabilities-$claim-$cost
  [pscustomobject]@{Id='O6';Name='Insolvent restructuring';P=D '.05';Unfloored=$unfloored;UnflooredPerShare=$unfloored/[decimal]$case.Shares;PerShare=(MaxD (D '0') $unfloored)/[decimal]$case.Shares}
}

$all=[ordered]@{};$weighted=[ordered]@{}
foreach($caseName in $cases.Keys){
  $case=$cases[$caseName];$vals=@();[decimal]$wv=D '0'
  foreach($o in $outcomes){$v=Value-Outcome $o $case $r $true $false;$vals+=$v;$wv+=$o.P*$v.PerShare}
  $liq=Value-Liquidation $case;$vals+=$liq;$wv+=$liq.P*$liq.PerShare;$all[$caseName]=$vals;$weighted[$caseName]=$wv
}

# Final sensitivities for every going-concern outcome; O6 remains a recovery valuation.
$sens=@()
foreach($o in $outcomes){
  $b=Value-Outcome $o $cases.R3 $r $true $false
  $lo=Value-Outcome $o $cases.R3 ($r-(D '.01')) $true $false
  $hi=Value-Outcome $o $cases.R3 ($r+(D '.01')) $true $false
  $nb=Value-Outcome $o $cases.R3 $r $false $false
  $fr=Value-Outcome $o $cases.R3 $r $true $true
  $sens += [pscustomobject]@{Id=$o.Id;Base=$b.PerShare;Minus100=$lo.PerShare;Plus100=$hi.PerShare;NoBorrow=$nb.PerShare;Frozen=$fr.PerShare}
}

Write-Output ('CHECK|100/(1.10*1.10)|{0:N8}' -f $knownCheck)
Write-Output ('BASELINE|Revenue={0}|OperatingIncome={1}|NetIncome={2}|CFO={3}|D&A={4}|Capex={5}|WCI={6}|SBC={7}|LeasedPrepayments={8}|Acquisitions={9}|OtherInvesting={10}|Compute={11}|R&D={12}|Consumption={13}|Subscription={14}' -f $ttm.Revenue,$ttm.OperatingIncome,$ttm.NetIncome,$ttm.CashFromOperations,$ttm.DepreciationAndAmortization,$ttm.CapitalExpenditures,$ttmWci,$ttm.StockBasedCompensation,$ttm.LeasedAssetPrepayments,$ttmAcquisitionConsideration,$ttm.OtherInvestingCashOutlays,$ttm.ComputeAndInfrastructure,$ttm.ResearchAndDevelopment,$ttm.ConsumptionRevenue,$ttm.SubscriptionRevenue)
Write-Output ('CONSTANTS|r={0}|Treasury={1}|ERP={2}|g={3}' -f $r,$treasury,$erp,$g)
foreach($name in $cases.Keys){Write-Output ('CASE|{0}|shares={1}|cash={2}|equity={3}|L={4}|excess={5}|weighted={6}' -f $name,$cases[$name].Shares,$cases[$name].Cash,$cases[$name].Equity,($openingDebt/($openingDebt+[decimal]$cases[$name].Equity)),([decimal]$cases[$name].Cash-$minimumOperatingCash),$weighted[$name]);foreach($v in $all[$name]){Write-Output ('VALUE|{0}|{1}|ps={2:N8}|unfloored_ps={3:N8}|unfloored={4:N3}' -f $name,$v.Id,$v.PerShare,$v.UnflooredPerShare,$v.Unfloored)}}
Write-Output 'FINAL_SCHEDULES'
foreach($v in $all.R3){if($v.Id -eq 'O6'){continue};Write-Output ('OUTCOME|{0}|PV_explicit={1:N3}|P11_NOPAT={2:N3}|P11_investment={3:N3}|P11_OCF={4:N3}|TV={5:N3}|PV_TV={6:N3}|ps={7:N6}' -f $v.Id,$v.PvExplicit,$v.P11Nopat,$v.P11Investment,$v.P11Ocf,$v.TV,$v.PvTv,$v.PerShare);$v.Rows|Format-Table P,Revenue,Ebit,Interest,Tax,NI,Sbc,Da,Capex,Wci,Other,Borrow,OCF,PV,Debt,Nol,Credits,Balance -AutoSize|Out-String -Width 300|Write-Output}
foreach($v in $all.R3){
  if($v.Id -eq 'O6'){continue}
  foreach($row in $v.Rows){Write-Output ('ROW|{0}|P{1}|rev={2:N3}|ebit={3:N3}|tax={4:N3}|ni={5:N3}|da={6:N3}|capex={7:N3}|wci={8:N3}|other={9:N3}|borrow={10:N3}|ocf={11:N3}|pv={12:N3}|debt={13:N3}|nol={14:N3}|credits={15:N3}|balance={16}' -f $v.Id,$row.P,$row.Revenue,$row.Ebit,$row.Tax,$row.NI,$row.Da,$row.Capex,$row.Wci,$row.Other,$row.Borrow,$row.OCF,$row.PV,$row.Debt,$row.Nol,$row.Credits,$row.Balance)}
}
Write-Output 'FINAL_SENSITIVITIES';$sens|Format-Table -AutoSize|Out-String -Width 180|Write-Output
Write-Output ('EFFECT|R1|{0:N8}' -f ($weighted.R1-$weighted.Original))
Write-Output ('EFFECT|R2|{0:N8}' -f ($weighted.R2-$weighted.R1))
Write-Output ('EFFECT|R3|{0:N8}' -f ($weighted.R3-$weighted.R2))
Write-Output ('PROBABILITY_SUM|{0}' -f (($outcomes|ForEach-Object{$_.P}|Measure-Object -Sum).Sum+(D '.05')))
