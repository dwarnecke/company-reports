$ErrorActionPreference = 'Stop'

# Independent refutation workbook. Monetary amounts are USD billions.
# Model assumptions are transcribed from model.md; no result is imported from model_calc.ps1.
function DecArray([string]$s) { return @($s.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function PowFactor([decimal]$rate, [int]$n) {
  $f = [decimal]1
  1..$n | ForEach-Object { $f = $f * ([decimal]1 + $rate) }
  return $f
}

$r = [decimal]0.0919
$shares = [decimal]2.577241253
$excess = [decimal]62.449
$interest = [decimal]3.900
$baseAds = [decimal]235.587
$baseDirect = [decimal]3.787
$baseRL = [decimal]2.231
$baseRevenue = $baseAds + $baseDirect + $baseRL
$baseDA = [decimal]24.920
$basePPE = [decimal]253.222
$baseNWC = [decimal]5.000
$baseOther = [decimal]18.824
$minimumCash = [decimal]20.000
$q4Mid = [decimal]74.500
$q4Weight = [decimal]65 / [decimal]92
$fy27Weight = [decimal]300 / [decimal]365

$cases = [ordered]@{}
$cases.O1 = @{
  Name='Core Flywheel'; Prob=[decimal]0.42; FY27=[decimal]335; Mix=DecArray '0.965,0.023,0.012'
  DAP=DecArray '0.025,0.018,0.015,0.012,0.010,0.008,0.007,0.006,0.005,0.005'
  Imp=DecArray '0.100,0.070,0.060,0.050,0.040,0.035,0.030,0.025,0.022,0.020'
  Price=DecArray '0,0.080,0.070,0.060,0.050,0.045,0.040,0.035,0.030,0.025'
  DirectG=DecArray '0,0.30,0.25,0.20,0.15,0.12,0.10,0.08,0.06,0.05'
  RLG=DecArray '0,0.18,0.15,0.12,0.10,0.08,0.06,0.05,0.04,0.03'
  Margin=DecArray '0.34,0.36,0.375,0.39,0.40,0.405,0.405,0.40,0.395,0.39'
  Capex=DecArray '155,170,175,175,170,165,155,145,135,125'
  Tax=DecArray '0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16'
  Strategic=DecArray '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
  Legal=DecArray '1.27,1.27,6.27,1.27,1.27,1.27,1.27,1.27,1.27,1.27'
  WCRate=[decimal]0.005; G=[decimal]0.030
}
$cases.O2 = @{
  Name='Agent Interface'; Prob=[decimal]0.17; FY27=[decimal]347; Mix=DecArray '0.885,0.100,0.015'
  DAP=DecArray '0.025,0.020,0.018,0.015,0.012,0.010,0.008,0.007,0.006,0.005'
  Imp=DecArray '0.090,0.070,0.060,0.050,0.040,0.030,0.025,0.020,0.018,0.015'
  Price=DecArray '0,0.080,0.070,0.060,0.050,0.040,0.035,0.030,0.025,0.020'
  DirectG=DecArray '0,0.50,0.45,0.40,0.35,0.25,0.18,0.12,0.08,0.05'
  RLG=DecArray '0,0.25,0.22,0.20,0.18,0.15,0.12,0.10,0.08,0.05'
  Margin=DecArray '0.30,0.295,0.305,0.32,0.34,0.36,0.375,0.385,0.385,0.38'
  Capex=DecArray '165,190,200,195,185,170,155,145,150,160'
  Tax=DecArray '0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16'
  Strategic=DecArray '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020'
  Legal=DecArray '1.27,1.27,6.27,1.27,1.27,1.27,1.27,1.27,1.27,1.27'
  WCRate=[decimal]0.005; G=[decimal]0.030
}
$cases.O3 = @{
  Name='Compute Overbuild'; Prob=[decimal]0.21; FY27=[decimal]323; Mix=DecArray '0.965,0.022,0.013'
  DAP=DecArray '0.020,0.015,0.012,0.010,0.008,0.006,0.005,0.005,0.004,0.004'
  Imp=DecArray '0.080,0.050,0.040,0.030,0.030,0.025,0.020,0.020,0.015,0.015'
  Price=DecArray '0,0.060,0.050,0.040,0.035,0.030,0.025,0.020,0.020,0.015'
  DirectG=DecArray '0,0.30,0.25,0.20,0.15,0.12,0.10,0.08,0.06,0.05'
  RLG=DecArray '0,0.12,0.10,0.08,0.06,0.05,0.04,0.03,0.02,0.02'
  Margin=DecArray '0.29,0.27,0.25,0.24,0.25,0.26,0.27,0.28,0.29,0.30'
  Capex=DecArray '180,200,220,230,235,230,220,210,200,183'
  Tax=DecArray '0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16'
  Strategic=DecArray '0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025'
  Legal=DecArray '1.27,1.27,6.27,1.27,1.27,1.27,1.27,1.27,1.27,1.27'
  WCRate=[decimal]0.005; G=[decimal]0.025
}
$cases.O4 = @{
  Name='Attention Migration'; Prob=[decimal]0.09; FY27=[decimal]301; Mix=DecArray '0.967,0.020,0.013'
  DAP=DecArray '0.010,-0.010,-0.020,-0.025,-0.025,-0.020,-0.015,-0.010,-0.005,0.000'
  Imp=DecArray '0.040,-0.030,-0.040,-0.040,-0.030,-0.020,-0.010,0.000,0.010,0.015'
  Price=DecArray '0,0.020,0.010,0.010,0.015,0.020,0.020,0.020,0.020,0.020'
  DirectG=DecArray '0,0.20,0.15,0.10,0.08,0.06,0.05,0.04,0.03,0.03'
  RLG=DecArray '0,0.05,0.00,-0.05,-0.05,-0.03,0.00,0.02,0.02,0.02'
  Margin=DecArray '0.30,0.27,0.24,0.23,0.23,0.24,0.25,0.26,0.27,0.27'
  Capex=DecArray '145,150,145,130,115,100,90,80,75,70'
  Tax=DecArray '0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16'
  Strategic=DecArray '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
  Legal=DecArray '1.27,1.27,6.27,1.27,1.27,1.27,1.27,1.27,1.27,1.27'
  WCRate=[decimal]0.003; G=[decimal]0.020
}
$cases.O5 = @{
  Name='Regulatory Fragmentation'; Prob=[decimal]0.10; FY27=[decimal]306; Mix=DecArray '0.960,0.025,0.015'
  DAP=DecArray '0.020,0.015,0.010,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
  Imp=DecArray '0.050,0.020,0.000,-0.010,0.000,0.010,0.010,0.010,0.010,0.010'
  Price=DecArray '0,0.020,-0.030,-0.020,0.000,0.010,0.015,0.015,0.015,0.015'
  DirectG=DecArray '0,0.25,0.20,0.15,0.12,0.10,0.08,0.06,0.05,0.04'
  RLG=DecArray '0,0.10,0.08,0.06,0.05,0.04,0.03,0.03,0.02,0.02'
  Margin=DecArray '0.29,0.26,0.23,0.24,0.26,0.28,0.29,0.30,0.31,0.31'
  Capex=DecArray '150,160,155,145,130,115,105,95,90,85'
  Tax=DecArray '0.17,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18'
  Strategic=DecArray '0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008'
  Legal=DecArray '1.859,26.859,1.859,1.859,1.859,1.859,1.859,1.859,1.859,1.859'
  WCRate=[decimal]0.005; G=[decimal]0.020
}
$cases.O6 = @{
  Name='Funding Reset'; Prob=[decimal]0.01; FY27=[decimal]313; Mix=DecArray '0.960,0.025,0.015'
  DAP=DecArray '0.015,0,0,0,0,0,0,0,0,0'
  Imp=DecArray '0.060,-0.020,0,0,0,0,0,0,0,0'
  Price=DecArray '0,-0.030,0,0,0,0,0,0,0,0'
  DirectG=DecArray '0,0.10,0,0,0,0,0,0,0,0'
  RLG=DecArray '0,-0.10,0,0,0,0,0,0,0,0'
  Margin=DecArray '0.25,0.15,0,0,0,0,0,0,0,0'
  Capex=DecArray '175,220,0,0,0,0,0,0,0,0'
  Tax=DecArray '0.16,0.16,0,0,0,0,0,0,0,0'
  Strategic=DecArray '0.030,0.030,0,0,0,0,0,0,0,0'
  Legal=DecArray '10,35,0,0,0,0,0,0,0,0'
  WCRate=[decimal]0.005; G=[decimal]0
}

function CalculateCase([string]$id, $c, [switch]$CorrectInterest) {
  $ads=@(); $direct=@(); $rl=@(); $revenue=@(); $da=@(); $ni=@(); $nopat=@(); $wc=@(); $other=@(); $legal=@(); $owner=@(); $ic=@()
  $q4Mix = DecArray '0.9751,0.0157,0.0092'
  $ads += ($q4Weight * $q4Mid * $q4Mix[0]) + ($fy27Weight * $c.FY27 * $c.Mix[0])
  $direct += ($q4Weight * $q4Mid * $q4Mix[1]) + ($fy27Weight * $c.FY27 * $c.Mix[1])
  $rl += ($q4Weight * $q4Mid * $q4Mix[2]) + ($fy27Weight * $c.FY27 * $c.Mix[2])
  $revenue += $ads[0] + $direct[0] + $rl[0]
  for ($i=1; $i -lt 10; $i++) {
    $adGrowth = (([decimal]1+$c.DAP[$i])*([decimal]1+$c.Imp[$i])*([decimal]1+$c.Price[$i]))-[decimal]1
    $ads += $ads[$i-1]*([decimal]1+$adGrowth)
    $direct += $direct[$i-1]*([decimal]1+$c.DirectG[$i])
    $rl += $rl[$i-1]*([decimal]1+$c.RLG[$i])
    $revenue += $ads[$i]+$direct[$i]+$rl[$i]
  }
  $prevRevenue=$baseRevenue; $prevDA=$baseDA; $prevPPE=$basePPE; $prevNWC=$baseNWC; $prevOther=$baseOther
  for ($i=0; $i -lt 10; $i++) {
    if ($id -eq 'O6' -and $i -ge 2) {
      $da += [decimal]0; $ni += [decimal]0; $nopat += [decimal]0; $wc += [decimal]0; $other += [decimal]0; $legal += [decimal]0; $owner += [decimal]0
      $ic += $minimumCash+$prevNWC+$prevPPE+$prevOther
      continue
    }
    $daNow=([decimal]0.85*$prevDA)+([decimal]0.06*$c.Capex[$i])
    $opIncome=$revenue[$i]*$c.Margin[$i]
    $nopatNow=$opIncome*([decimal]1-$c.Tax[$i])
    $niNow=($opIncome-$interest)*([decimal]1-$c.Tax[$i])
    $wcNow=$c.WCRate*($revenue[$i]-$prevRevenue)
    $otherNow=$revenue[$i]*$c.Strategic[$i]
    $legalNow=$c.Legal[$i]
    if ($CorrectInterest -and $id -eq 'O5' -and $i -eq 1) { $legalNow += [decimal]7.500 }
    $ownerNow=$niNow+$daNow-$c.Capex[$i]-$wcNow-$otherNow-$legalNow
    $prevPPE=$prevPPE+$c.Capex[$i]-$daNow
    $prevNWC=$prevNWC+$wcNow
    $prevOther=$prevOther+$otherNow
    $da += $daNow; $ni += $niNow; $nopat += $nopatNow; $wc += $wcNow; $other += $otherNow; $legal += $legalNow; $owner += $ownerNow
    $ic += $minimumCash+$prevNWC+$prevPPE+$prevOther
    $prevRevenue=$revenue[$i]; $prevDA=$daNow
  }
  $tv=[decimal]0; $terminalOwner=[decimal]0; $terminalNOPAT=[decimal]0; $terminalReinvestment=[decimal]0
  if ($id -ne 'O6') {
    $rev11=$revenue[9]*([decimal]1+$c.G)
    $terminalNOPAT=$rev11*$c.Margin[9]*([decimal]1-$c.Tax[9])
    $ni11=($rev11*$c.Margin[9]-$interest)*([decimal]1-$c.Tax[9])
    $da11=$rev11*($da[9]/$revenue[9])
    $capex11=$rev11*($c.Capex[9]/$revenue[9])
    $wc11=$c.WCRate*($rev11-$revenue[9])
    $other11=$rev11*$c.Strategic[9]
    $terminalReinvestment=$capex11-$da11+$wc11+$other11
    $terminalOwner=$ni11-$terminalReinvestment
    $tv=$terminalOwner/($r-$c.G)
  }
  $pv=[decimal]0
  for ($i=0; $i -lt 10; $i++) { $pv += $owner[$i]/(PowFactor $r ($i+1)) }
  if ($id -ne 'O6') { $pv += $tv/(PowFactor $r 10) }
  $unfloored=($pv+$excess)/$shares
  $reported=$unfloored; if ($reported -lt [decimal]0) { $reported=[decimal]0 }
  $incrementalNOPATReturn=$null
  $deltaIC=$ic[9]-$ic[8]
  if ($id -ne 'O6' -and $deltaIC -ne [decimal]0) { $incrementalNOPATReturn=($nopat[9]-$nopat[8])/$deltaIC }
  $terminalRONIC=$null
  if ($id -ne 'O6' -and $terminalReinvestment -ne [decimal]0) { $terminalRONIC=($c.G*$terminalNOPAT)/$terminalReinvestment }
  return @{
    Revenue=$revenue; Direct=$direct; DA=$da; NI=$ni; NOPAT=$nopat; WC=$wc; Other=$other; Legal=$legal; Owner=$owner; IC=$ic
    TV=$tv; TerminalOwner=$terminalOwner; TerminalNOPAT=$terminalNOPAT; TerminalReinvestment=$terminalReinvestment
    TerminalRONIC=$terminalRONIC; IncrementalNOPATReturn=$incrementalNOPATReturn; PV=$pv; Unfloored=$unfloored; Reported=$reported
  }
}

# TTM bridge independently rebuilt from FY2025 + 9M2026 - 9M2025.
$ttmRevenue=[decimal]200.966+[decimal]181.712-[decimal]141.073
$ttmNI=[decimal]60.458+[decimal]52.481-[decimal]37.690
$ttmDA=[decimal]18.616+[decimal]19.509-[decimal]13.205
$ttmCapex=([decimal]69.691+[decimal]2.524)+([decimal]83.055+[decimal]2.769)-([decimal]48.308+[decimal]1.770)
$fyWCInvest=-(([decimal]-1.815)+([decimal]-0.089)+([decimal]-0.014)+[decimal]1.077)
$cyWCInvest=-(([decimal]-3.272)+([decimal]-4.166)+[decimal]1.242+[decimal]7.602)
$pyWCInvest=-([decimal]0.660+([decimal]-0.348)+([decimal]-0.637)+([decimal]-2.883))
$ttmWCInvest=$fyWCInvest+$cyWCInvest-$pyWCInvest
$ttmAcquisitions=[decimal]4.231+[decimal]0.584-[decimal]0.815
$ttmNonMarket=[decimal]18.330+[decimal]2.544-[decimal]18.260
$ttmHFS=([decimal]2.432-[decimal]2.554)+([decimal]1.612-[decimal]1.037)-([decimal]1.797-[decimal]0)
$ttmOtherCorrected=$ttmAcquisitions+$ttmNonMarket+$ttmHFS
$ttmOwnerBeforeOther=$ttmNI+$ttmDA-$ttmCapex-$ttmWCInvest
$ttmOwnerAfterOther=$ttmOwnerBeforeOther-$ttmOtherCorrected
$ttmOmittedOtherAssets=-((([decimal]-0.481)+[decimal]0.437)+(([decimal]-4.973)+[decimal]2.910)-(([decimal]-0.209)+[decimal]0.868))
$nonMarketableTotal=[decimal]32.624
$dataCenterVentureInvestment=[decimal]4.732
$separateNonDataCenterInvestments=$nonMarketableTotal-$dataCenterVentureInvestment

$modeled=@{O1=[decimal]601.00;O2=[decimal]573.91;O3=[decimal]0;O4=[decimal]9.63;O5=[decimal]54.51;O6=[decimal]0}
$baseResults=[ordered]@{}; $correctedResults=[ordered]@{}; $finalResults=[ordered]@{}
$probTotal=[decimal]0; $weightedBase=[decimal]0; $weightedCorrected=[decimal]0
foreach ($id in $cases.Keys) {
  $baseResults[$id]=CalculateCase $id $cases[$id]
  $correctedResults[$id]=CalculateCase $id $cases[$id] -CorrectInterest
  $probTotal += $cases[$id].Prob
  $weightedBase += $cases[$id].Prob*$baseResults[$id].Reported
  $weightedCorrected += $cases[$id].Prob*$correctedResults[$id].Reported
  $finalUnfloored=$correctedResults[$id].Unfloored+($separateNonDataCenterInvestments/$shares)
  $finalReported=$finalUnfloored; if ($finalReported -lt [decimal]0) { $finalReported=[decimal]0 }
  $finalResults[$id]=@{Unfloored=$finalUnfloored;Reported=$finalReported}
}

$known=[decimal]1.10*[decimal]1.10
"CONTROL known 1.10^2=$known; probability total=$probTotal; r=$([decimal]0.0499+[decimal]0.0420)"
"TTM revenue=$ttmRevenue NI=$ttmNI DA=$ttmDA capex=$ttmCapex WC=$ttmWCInvest"
"TTM other: acquisitions=$ttmAcquisitions nonmarket=$ttmNonMarket HFS/venture=$ttmHFS total=$ttmOtherCorrected"
"TTM owner before other=$ttmOwnerBeforeOther after corrected other=$ttmOwnerAfterOther; omitted other asset/liability use=$ttmOmittedOtherAssets"
"Separately valued non-data-center investments=$separateNonDataCenterInvestments; per-share=$($separateNonDataCenterInvestments/$shares)"
"ID modeled independent-base corrected unfloored terminal-RONIC NOPAT-incremental-return"
foreach ($id in $cases.Keys) {
  $b=$baseResults[$id]; $c=$correctedResults[$id]
  "{0} {1:N2} {2:N8} {3:N8} {4:N8} {5} {6}" -f $id,$modeled[$id],$b.Reported,$c.Reported,$c.Unfloored,$c.TerminalRONIC,$c.IncrementalNOPATReturn
}
"Weighted independent-base=$weightedBase corrected=$weightedCorrected delta=$($weightedCorrected-$weightedBase)"
"O5 P2 base legal=$($baseResults.O5.Legal[1]) corrected legal=$($correctedResults.O5.Legal[1]); PS delta=$($correctedResults.O5.Reported-$baseResults.O5.Reported)"
"Discount factor P2=$(PowFactor $r 2); predicted O5 PS interest effect=$(-[decimal]7.5/(PowFactor $r 2)/$shares)"
$weightedFinal=[decimal]0
"Final corrected values after separate investments and O5 interest"
foreach ($id in $cases.Keys) {
  $weightedFinal += $cases[$id].Prob*$finalResults[$id].Reported
  "{0} unfloored={1:N8} reported={2:N8} change-vs-modeled={3:N8}" -f $id,$finalResults[$id].Unfloored,$finalResults[$id].Reported,($finalResults[$id].Reported-$modeled[$id])
}
"Weighted final=$weightedFinal change-vs-modeled=$($weightedFinal-[decimal]356.30)"

# Joint, unapplied terminal-fade sensitivity: hold P3 margin, D&A/revenue,
# capex/revenue, and strategic-reinvestment/revenue ratios through P11.
$weightedPreFade=[decimal]0
$preFadeReported=@{}
"P3-ratios-held sensitivity (with the applied O5 interest correction)"
foreach ($id in $cases.Keys) {
  if ($id -eq 'O6') { "O6 NA"; continue }
  $c=$cases[$id]; $x=$correctedResults[$id]
  $rev11=$x.Revenue[9]*([decimal]1+$c.G)
  $ni11=(($rev11*$c.Margin[2])-$interest)*([decimal]1-$c.Tax[2])
  $da11=$rev11*($x.DA[2]/$x.Revenue[2])
  $capex11=$rev11*($c.Capex[2]/$x.Revenue[2])
  $wc11=$c.WCRate*($rev11-$x.Revenue[9])
  $other11=$rev11*$c.Strategic[2]
  $owner11=$ni11+$da11-$capex11-$wc11-$other11
  $tv=$owner11/($r-$c.G)
  $pv=[decimal]0
  for ($i=0; $i -lt 10; $i++) { $pv += $x.Owner[$i]/(PowFactor $r ($i+1)) }
  $unfloored=($pv+$tv/(PowFactor $r 10)+$excess+$separateNonDataCenterInvestments)/$shares
  $reported=$unfloored; if ($reported -lt [decimal]0) { $reported=[decimal]0 }
  $preFadeReported[$id]=$reported
  $weightedPreFade += $c.Prob*$reported
  "{0} unfloored={1:N8} reported={2:N8}" -f $id,$unfloored,$reported
}
"Weighted P3-ratios-held sensitivity=$weightedPreFade"

# Add the unresolved current/non-current legal-accrual timing bound to that
# sensitivity. O1-O4 originally pay 17.700; the filed opening accrual is
# 11.577 current plus 8.304 non-current = 19.881. The two schedules below
# move the required amount from the earliest or latest modeled future payments.
$originalLegal=DecArray '1.27,1.27,6.27,1.27,1.27,1.27,1.27,1.27,1.27,1.27'
$earlyLegal=DecArray '11.577,0,0,0.684,1.27,1.27,1.27,1.27,1.27,1.27'
$lateLegal=DecArray '11.577,1.27,6.27,0.764,0,0,0,0,0,0'
function LegalPV([decimal[]]$a) {
  $v=[decimal]0
  for ($i=0;$i -lt 10;$i++) { $v += $a[$i]/(PowFactor $r ($i+1)) }
  return $v
}
$earlyLegalPS=((LegalPV $earlyLegal)-(LegalPV $originalLegal))/$shares
$lateLegalPS=((LegalPV $lateLegal)-(LegalPV $originalLegal))/$shares
$jointHigh=$cases.O1.Prob*($preFadeReported.O1-$earlyLegalPS)
$jointLow=$cases.O1.Prob*($preFadeReported.O1-$lateLegalPS)
"Legal timing value reduction bound per O1-O4 share: early=$earlyLegalPS late=$lateLegalPS"
"Joint no-fade plus legal-timing sensitivity weighted range=$jointLow to $jointHigh"
