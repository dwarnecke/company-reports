# Report-stage formatting calculations for Anthropic, PBC.
# Inputs are the corrected refute/review schedules. USD millions, shares millions.

Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Report-Pv([pscustomobject]$m,[decimal]$rate){
 [decimal]$df=1;[decimal]$pvRows=0;$yearPv=@()
 foreach($row in $m.Rows){$df*=((D '1')+$rate);[decimal]$p=$row.OC/$df;$pvRows+=$p;$yearPv+=$p}
 [decimal]$tv=$m.TerminalOC/($rate-$G);[decimal]$pvTerminal=$tv/$df
 [pscustomobject]@{PvRows=$pvRows;PvTerminal=$pvTerminal;PvFuture=$pvRows+$pvTerminal;TV=$tv;DF10=$df;YearPv=$yearPv}
}

function Report-NoBorrow([pscustomobject]$scenario,[pscustomobject]$m){
 [decimal]$df=1;[decimal]$pv=0;[decimal]$interest=$FinanceLeases*$LeaseAndNewDebtRate
 foreach($row in $m.Rows){
  $df*=((D '1')+$R);[decimal]$pretax=$row.OI-$interest
  [decimal]$tax=if($pretax -gt 0){$pretax*$scenario.Tax[$row.T-1]}else{$row.Revenue*$scenario.MinTax[$row.T-1]}
  [decimal]$ni=$pretax-$tax
  [decimal]$cf=$ni+$row.DA-$row.Capex-$row.WC-$row.Other
  $pv+=$cf/$df
 }
 [decimal]$toi=$m.TerminalRevenue*$scenario.Om[9];[decimal]$tpretax=$toi-$interest
 [decimal]$ttax=if($tpretax -gt 0){$tpretax*$scenario.Tax[9]}else{$m.TerminalRevenue*$scenario.MinTax[9]}
 [decimal]$tni=$tpretax-$ttax
 [decimal]$lastRev=$m.Rows[-1].Revenue
 [decimal]$tda=$m.TerminalRevenue*$scenario.Da[9]
 [decimal]$tcap=$m.TerminalRevenue*$scenario.Cap[9]
 [decimal]$twc=$m.TerminalRevenue*$scenario.Wc[9]-$lastRev*$scenario.Wc[9]
 [decimal]$tother=$m.TerminalRevenue*$scenario.Other[9]
 [decimal]$tcf=$tni+$tda-$tcap-$twc-$tother
 $pv+=($tcf/($R-$G))/$df
 [decimal]$v=($pv+$NonOperatingBeforeRemainingNote)/($BaseShares+$RolloverFixedShares)
 if($v -lt 0){$v=0};return $v
}

[decimal]$runShares=$BaseShares+$RolloverFixedShares
$Report=@()
foreach($s in $Scenarios){
 $m=Build $s $true;$base=Report-Pv $m $R;$low=Report-Pv $m ($R-(D '.01'));$high=Report-Pv $m ($R+(D '.01'))
 [decimal]$baseValue=($base.PvFuture+$NonOperatingBeforeRemainingNote)/$runShares;if($baseValue -lt 0){$baseValue=0}
 [decimal]$lowValue=($low.PvFuture+$NonOperatingBeforeRemainingNote)/$runShares;if($lowValue -lt 0){$lowValue=0}
 [decimal]$highValue=($high.PvFuture+$NonOperatingBeforeRemainingNote)/$runShares;if($highValue -lt 0){$highValue=0}
 [decimal]$noBorrow=Report-NoBorrow $s $m
 $Report += [pscustomobject]@{Id=$s.Id;P=$s.P;Model=$m;Base=$base;BaseValue=$baseValue;LowValue=$lowValue;HighValue=$highValue;NoBorrow=$noBorrow;Equity=$base.PvFuture+$NonOperatingBeforeRemainingNote}
}

# O5: pre-event cash receipts and zero common recovery; all reported values floor at zero.
[decimal]$o5Df1=(D '1')+$R;[decimal]$o5Df2=$o5Df1*((D '1')+$R)
[decimal]$o5P1=(D '-25920')/$o5Df1;[decimal]$o5P2=(D '-69205')/$o5Df2
$Report += [pscustomobject]@{Id='O5';P=D '.08';Model=$null;Base=$null;BaseValue=D '0';LowValue=D '0';HighValue=D '0';NoBorrow=D '0';Equity=D '0'}

[decimal]$prob=0;[decimal]$weighted=0
foreach($x in $Report){$prob+=$x.P;$weighted+=$x.P*$x.BaseValue}
if($prob -ne (D '1')){throw 'Probability check failed'}

Write-Output 'Report valuation bridge: ID|PV P1-P10|PV terminal|Excess assets|Equity|Per share'
foreach($x in $Report){
 if($x.Id -eq 'O5'){Write-Output ("O5|{0}|0|0|0|0" -f (F ($o5P1+$o5P2) 6))}
 else{Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $x.Id,(F $x.Base.PvRows 6),(F $x.Base.PvTerminal 6),(F $NonOperatingBeforeRemainingNote 6),(F $x.Equity 6),(F $x.BaseValue 6))}
}
Write-Output 'Corrected sensitivities: ID|r-100bp|r+100bp|no new borrowing'
foreach($x in $Report){Write-Output ("{0}|{1}|{2}|{3}" -f $x.Id,(F $x.LowValue 6),(F $x.HighValue 6),(F $x.NoBorrow 6))}
Write-Output 'Corrected key years: ID|Period|Revenue|OC margin|Owner cash|PV of row or terminal'
foreach($x in ($Report|Where-Object Id -ne 'O5')){
 foreach($t in 1,5,10){$row=$x.Model.Rows[$t-1];Write-Output ("{0}|P{1}|{2}|{3}|{4}|{5}" -f $x.Id,$t,(F $row.Revenue 6),(F ($row.OC/$row.Revenue) 9),(F $row.OC 6),(F $x.Base.YearPv[$t-1] 6))}
 Write-Output ("{0}|Terminal|{1}|{2}|{3}|{4}" -f $x.Id,(F $x.Model.TerminalRevenue 6),(F ($x.Model.TerminalOC/$x.Model.TerminalRevenue) 9),(F $x.Model.TerminalOC 6),(F $x.Base.PvTerminal 6))
}
Write-Output ("O5|P1|75000|{0}|-25920|{1}" -f (F ((D '-25920')/(D '75000')) 9),(F $o5P1 6))
Write-Output 'O5|P5|0|n/a|0|0'
Write-Output 'O5|P10|0|n/a|0|0'
Write-Output 'O5|Terminal|0|n/a|0|0'
Write-Output ("Checks: probability={0}; weighted={1}; O5 P2 PV={2}" -f (F $prob 9),(F $weighted 9),(F $o5P2 6))
