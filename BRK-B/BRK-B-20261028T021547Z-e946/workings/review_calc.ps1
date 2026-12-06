$ErrorActionPreference = 'Stop'

# BRK.B final review. Dollars are millions. Decimal arithmetic only; every
# discount factor is built by repeated multiplication.
$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
"KNOWN 100/1.10={0:F12}" -f $known

# Load only the recorded drivers and constants. Rebuild O6 below without using
# the model's derived O6 schedule or its valuation result.
. .\calc_model.ps1 *> $null

$reviewR = [decimal]0.0919
$reviewShares = [decimal]2140.710161
$reviewExcessAssets = [decimal]322430
$reviewWcRate = [decimal]0.05
$reviewO6 = $scenarios | Where-Object { $_.Id -eq 'O6' }

function Build-O6([bool]$corrected) {
  $revenues = @{}
  foreach ($seg in $segments) { $revenues[$seg] = @() }
  $totalRevenue=@();$netIncome=@();$da=@();$capex=@();$wc=@();$other=@();$ocf=@();$df=@();$pv=@()
  $previousTotal=[decimal]0
  foreach($seg in $segments){$previousTotal += [decimal]$openingRevenue[$seg]}
  $factor=[decimal]1

  for($i=0;$i -lt 10;$i++){
    $total=[decimal]0
    foreach($seg in $segments){
      $prior=if($i -eq 0){[decimal]$openingRevenue[$seg]}else{[decimal]$revenues[$seg][$i-1]}
      $revenue=$prior*([decimal]1+[decimal]$reviewO6.Growth[$seg][$i])
      $revenues[$seg]+=$revenue
      $total+=$revenue
    }

    $ni=[decimal]$reviewO6.CorpNI[$i]
    foreach($seg in @('Insurance','BNSF','BHE','Manufacturing','ServiceRetail')){
      $margin=[decimal]$reviewO6.Margin[$seg][$i]
      if($corrected -and $i -ge 7 -and $seg -eq 'Manufacturing'){
        $margin=@([decimal]0.1433333333333333333333333333,[decimal]0.1366666666666666666666666667,[decimal]0.13)[$i-7]
      }
      if($corrected -and $i -ge 7 -and $seg -eq 'ServiceRetail'){
        $margin=@([decimal]0.0366666666666666666666666667,[decimal]0.0343333333333333333333333333,[decimal]0.032)[$i-7]
      }
      $ni += [decimal]$revenues[$seg][$i]*$margin
    }

    $d=$total*[decimal]$reviewO6.DA[$i]
    $c=$total*[decimal]$reviewO6.Cap[$i]
    $w=($total-$previousTotal)*$reviewWcRate
    $o=[decimal]$reviewO6.Other[$i]
    $flow=$ni+$d-$c-$w-$o
    $factor=$factor*([decimal]1+$reviewR)
    $discount=[decimal]1/$factor
    $present=$flow*$discount

    $totalRevenue+=$total;$netIncome+=$ni;$da+=$d;$capex+=$c;$wc+=$w;$other+=$o;$ocf+=$flow;$df+=$discount;$pv+=$present
    $previousTotal=$total
  }

  $pvExplicit=[decimal]0
  foreach($v in $pv){$pvExplicit+=[decimal]$v}
  $tv=[decimal]$ocf[9]*([decimal]1+[decimal]$reviewO6.G)/($reviewR-[decimal]$reviewO6.G)
  $pvTerminal=$tv*[decimal]$df[9]
  $equity=$pvExplicit+$pvTerminal+$reviewExcessAssets
  $perShare=$equity/$reviewShares
  return @{Revenue=$totalRevenue;NI=$netIncome;DA=$da;Capex=$capex;WC=$wc;Other=$other;OCF=$ocf;DF=$df;PV=$pv;PVExplicit=$pvExplicit;TV=$tv;PVTerminal=$pvTerminal;Equity=$equity;PerShare=$perShare}
}

$o6Before=Build-O6 $false
$o6After=Build-O6 $true
$o6Effect=[decimal]$o6After.PerShare-[decimal]$o6Before.PerShare
$o6WeightedEffect=[decimal]0.24*$o6Effect
"O6 BEFORE={0:F12}; AFTER={1:F12}; EFFECT={2:F12}; WEIGHTED EFFECT={3:F12}" -f $o6Before.PerShare,$o6After.PerShare,$o6Effect,$o6WeightedEffect
"O6 AFTER: PV explicit={0:F12}; TV={1:F12}; PV terminal={2:F12}; excess={3:F12}; equity={4:F12}; per share={5:F12}" -f $o6After.PVExplicit,$o6After.TV,$o6After.PVTerminal,$reviewExcessAssets,$o6After.Equity,$o6After.PerShare
foreach($i in 7..9){
  "O6 P{0} {1}: revenue={2:F6}; NI={3:F6}; DA={4:F6}; capex={5:F6}; WC={6:F6}; other={7:F6}; OCF={8:F6}; DF={9:F12}; PV={10:F6}" -f ($i+1),$dates[$i],$o6After.Revenue[$i],$o6After.NI[$i],$o6After.DA[$i],$o6After.Capex[$i],$o6After.WC[$i],$o6After.Other[$i],$o6After.OCF[$i],$o6After.DF[$i],$o6After.PV[$i]
}

# Compare-stage post-June classification. Only the completed $600m IPO
# purchase is booked; the announced $330m placement remained conditional.
$bendingCompleted=[decimal]600
$bendingConditional=[decimal]330
$excessCashAfter=$reviewExcessAssets-$bendingCompleted
$identifiedInvestment=$bendingCompleted
$reclassifiedTotal=$excessCashAfter+$identifiedInvestment
"BENDING: excess cash before={0:F6}; after={1:F6}; investment={2:F6}; total={3:F6}; total effect={4:F6}; component per share={5:F12}; conditional omitted={6:F6}" -f $reviewExcessAssets,$excessCashAfter,$identifiedInvestment,$reclassifiedTotal,($reclassifiedTotal-$reviewExcessAssets),($bendingCompleted/$reviewShares),$bendingConditional

# Final table audit uses unrounded values where recorded, then verifies that
# the displayed two-decimal table also rounds to the same weighted cents.
$outcomes=@(
  @{Id='O1';Name='Capital fracture';Probability=[decimal]0.01;Exact=[decimal]0;Displayed=[decimal]0.00},
  @{Id='O2';Name='Insurance erosion';Probability=[decimal]0.09;Exact=[decimal]306.49859941;Displayed=[decimal]306.50},
  @{Id='O3';Name='Utility compact break';Probability=[decimal]0.07;Exact=[decimal]354.53224877;Displayed=[decimal]354.53},
  @{Id='O4';Name='Rail displacement';Probability=[decimal]0.05;Exact=[decimal]352.64201971;Displayed=[decimal]352.64},
  @{Id='O5';Name='Deployment drag';Probability=[decimal]0.13;Exact=[decimal]317.40652982;Displayed=[decimal]317.41},
  @{Id='O6';Name='Productive renewal';Probability=[decimal]0.24;Exact=[decimal]$o6After.PerShare;Displayed=[decimal]421.62},
  @{Id='O7';Name='Disciplined continuity';Probability=[decimal]0.41;Exact=[decimal]382.89862494;Displayed=[decimal]382.90}
)
$probabilityTotal=[decimal]0;$weightedExact=[decimal]0;$weightedDisplayed=[decimal]0
$ids=@{}
foreach($outcome in $outcomes){
  $probabilityTotal += [decimal]$outcome.Probability
  $weightedExact += [decimal]$outcome.Probability*[decimal]$outcome.Exact
  $weightedDisplayed += [decimal]$outcome.Probability*[decimal]$outcome.Displayed
  if($ids.ContainsKey($outcome.Id)){throw "Duplicate outcome ID $($outcome.Id)"}
  $ids[$outcome.Id]=$true
  if([string]::IsNullOrWhiteSpace($outcome.Name)){throw "Missing outcome name $($outcome.Id)"}
}
"TABLE: count={0}; unique IDs={1}; probability={2:F12}; weighted exact={3:F12}; weighted displayed={4:F12}" -f $outcomes.Count,$ids.Count,$probabilityTotal,$weightedExact,$weightedDisplayed

# Final partition has seven outcomes, so there are 7*6/2 = 21 unordered
# pairs. The ordered absent-earlier-outcome conditions separate all pairs and
# O7 is the complement.
$pairCount=[decimal]7*[decimal]6/[decimal]2
"PARTITION: pair count={0}; O1 priority; O2-O4 ordered; O5 below hurdle; O6 above hurdle; O7 complement" -f $pairCount
