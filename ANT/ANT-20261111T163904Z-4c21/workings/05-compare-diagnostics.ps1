# Compare-stage diagnostics for Anthropic, PBC.
# USD millions, shares millions, rates in decimals. The corrected refute-stage
# schedules are reused; every outside input is stated here before calculations.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the independently rebuilt and corrected schedules from the refute stage.
. .\04-refute-recompute.ps1 | Out-Null

function CF([decimal]$x,[int]$n=3) { $x.ToString(('N'+$n),[Globalization.CultureInfo]::InvariantCulture) }

[decimal]$known = (D '7.5') / (D '2.5')
if ($known -ne (D '3')) { throw 'Decimal arithmetic test failed' }
Write-Output "Known decimal test: 7.5 / 2.5 = $known"

# Run capitalization and discount inputs after refute corrections.
[decimal]$RunShares = $BaseShares + $RolloverFixedShares
[decimal]$RunWeightedValue = D '0'
foreach ($z in $Results) { $RunWeightedValue += $z.P * $z.Corrected }
[decimal]$RunEquityValue = $RunWeightedValue * $RunShares
[decimal]$DamodaranRate = D '0.0974'

# Outside marks/method inputs. These are diagnostics and never model inputs.
[decimal]$MorningstarEquity = D '1700000'
[decimal]$MorningstarPerShare = D '92'
[decimal]$MorningstarImpliedShares = $MorningstarEquity / $MorningstarPerShare
[decimal]$DamodaranEquity = D '1450000'
[decimal]$AardvarkEquity = D '1300000'
[decimal]$NewConstructsEquity = D '144000'

function PV-AtRate([pscustomobject]$m,[decimal]$rate) {
 [decimal]$pv = D '0'; [decimal]$df = D '1'
 foreach ($x in $m.Rows) { $df *= ((D '1') + $rate); $pv += $x.OC / $df }
 [decimal]$tv = $m.TerminalOC / ($rate - $G)
 $pv += $tv / $df
 [pscustomobject]@{PV=$pv;TV=$tv;DF10=$df}
}

# One-convention bridge: only the discount rate changes from 9.39% to
# Damodaran's published 9.74%; cash flows, terminal growth, capitalization and
# the outcome probabilities remain those of this run.
$RateBridge = @()
[decimal]$RateWeighted = D '0'
foreach ($scenario in $Scenarios) {
 $m = Build $scenario $true
 $p = PV-AtRate $m $DamodaranRate
 [decimal]$v = ($p.PV + $NonOperatingBeforeRemainingNote) / $RunShares
 if ($v -lt 0) { $v = D '0' }
 $RateWeighted += $scenario.P * $v
 $run = $Results | Where-Object Id -eq $scenario.Id
 $RateBridge += [pscustomobject]@{Id=$scenario.Id;Probability=$scenario.P;RunValue=$run.Corrected;Value=$v;Effect=$v-$run.Corrected}
}
# O5 remains floored at zero under either rate.
$RateBridge += [pscustomobject]@{Id='O5';Probability=(D '.08');RunValue=(D '0');Value=(D '0');Effect=(D '0')}

# One-convention share-count diagnostic toward Morningstar's published
# $1.7tn/$92 pair. This inferred count is not adopted because Morningstar does
# not disclose its security bridge in the accessible article.
[decimal]$MorningstarShareCountValue = $RunEquityValue / $MorningstarImpliedShares

# Corrected model period 1 and 2 revenue/net-income schedules. O5 has no GAAP
# statements; its disclosed restructuring receipts less operating payments,
# other/event costs, and combined interest/tax are used as a labeled accounting
# proxy. Capex is excluded from that proxy net income.
$PeriodModel = @()
foreach ($scenario in $Scenarios) {
 $m = Build $scenario $true
 foreach ($t in 1..2) {
  $x = $m.Rows[$t-1]
  $PeriodModel += [pscustomobject]@{Id=$scenario.Id;P=$scenario.P;T=$t;Revenue=$x.Revenue;NI=$x.NI;EPS=$x.NI/$RunShares}
 }
}
$PeriodModel += [pscustomobject]@{Id='O5';P=(D '.08');T=1;Revenue=(D '75000');NI=(D '-30920');EPS=(D '-30920')/$RunShares}
$PeriodModel += [pscustomobject]@{Id='O5';P=(D '.08');T=2;Revenue=(D '40000');NI=(D '-71000');EPS=(D '-71000')/$RunShares}

$PeriodSummary = @()
foreach ($t in 1..2) {
 [decimal]$wr=D '0'; [decimal]$wn=D '0'
 foreach ($x in ($PeriodModel | Where-Object T -eq $t)) { $wr += $x.P*$x.Revenue; $wn += $x.P*$x.NI }
 $o2 = $PeriodModel | Where-Object { $_.T -eq $t -and $_.Id -eq 'O2' }
 $PeriodSummary += [pscustomobject]@{T=$t;WeightedRevenue=$wr;WeightedNI=$wn;WeightedEPS=$wn/$RunShares;O2Revenue=$o2.Revenue;O2NI=$o2.NI;O2EPS=$o2.NI/$RunShares;O2NIMargin=$o2.NI/$o2.Revenue}
}

# Calendar-to-run-period day weights. P1 has 51/92 of Q4 2026, all Q1-Q3
# 2027, and 41/92 of Q4 2027. P2 has the remaining 51/92 of Q4 2027 and
# 315/366 of calendar 2028. Where only FY2028 is published, daily-even revenue
# and income recognition is an explicit diagnostic assumption.
[decimal]$Q4First = (D '51')/(D '92')
[decimal]$Q4Last = (D '41')/(D '92')
[decimal]$FY28ThroughNov10 = (D '315')/(D '366')

# MarketScreener aggregator forward set (analyst count undisclosed).
[decimal]$MSQ426Rev=D '21269'; [decimal]$MSQ127Rev=D '25618'; [decimal]$MSQ227Rev=D '30857'
[decimal]$MSQ327Rev=D '37169'; [decimal]$MSQ427Rev=D '44774'; [decimal]$MSFY28Rev=D '289210'
[decimal]$MSP1Rev=$Q4First*$MSQ426Rev+$MSQ127Rev+$MSQ227Rev+$MSQ327Rev+$Q4Last*$MSQ427Rev
[decimal]$MSP2Rev=$Q4First*$MSQ427Rev+$FY28ThroughNov10*$MSFY28Rev

# Canalyst single-model diagnostic (explicitly not consensus).
[decimal]$CanQ426Rev=D '24502'; [decimal]$CanFY27Rev=D '242547'; [decimal]$CanQ427Rev=D '88350'; [decimal]$CanFY28Rev=D '355736'
[decimal]$CanQ426NI=D '1673'; [decimal]$CanFY27NI=D '47535'; [decimal]$CanQ427NI=D '17988'; [decimal]$CanFY28NI=D '31046'
[decimal]$CanP1Rev=$Q4First*$CanQ426Rev+($CanFY27Rev-$CanQ427Rev)+$Q4Last*$CanQ427Rev
[decimal]$CanP2Rev=$Q4First*$CanQ427Rev+$FY28ThroughNov10*$CanFY28Rev
[decimal]$CanP1NI=$Q4First*$CanQ426NI+($CanFY27NI-$CanQ427NI)+$Q4Last*$CanQ427NI
[decimal]$CanP2NI=$Q4First*$CanQ427NI+$FY28ThroughNov10*$CanFY28NI

$CanalystGaps=@()
foreach($t in 1..2){
 $s=$PeriodSummary|Where-Object T -eq $t
 [decimal]$cr=if($t -eq 1){$CanP1Rev}else{$CanP2Rev}
 [decimal]$cn=if($t -eq 1){$CanP1NI}else{$CanP2NI}
 [decimal]$gap=$cn-$s.O2NI
 [decimal]$scale=($cr-$s.O2Revenue)*$s.O2NIMargin
 $CanalystGaps += [pscustomobject]@{T=$t;OutsideRevenue=$cr;OutsideNI=$cn;OutsideEPS=$cn/$RunShares;Gap=$gap;Scale=$scale}
}

# P4 ends 10 November 2030 and provides a date-aligned signpost against the
# Goldman FY2030 revenue estimate; it is not treated as consensus or guidance.
[decimal]$P4WeightedRevenue=D '0'; [decimal]$P4O2Revenue=D '0'
foreach($scenario in $Scenarios){
 $m=Build $scenario $true; [decimal]$rev=$m.Rows[3].Revenue
 $P4WeightedRevenue += $scenario.P*$rev
 if($scenario.Id -eq 'O2'){$P4O2Revenue=$rev}
}

Write-Output ("Capitalization: run shares={0}; weighted value/share={1}; weighted equity={2}" -f (CF $RunShares 6),(CF $RunWeightedValue 6),(CF $RunEquityValue))
Write-Output ("Outside marks on run shares: Morningstar={0} (gap {1}); Damodaran={2} (gap {3}); Aardvark midpoint={4} (gap {5}); New Constructs={6} (gap {7})" -f (CF ($MorningstarEquity/$RunShares) 6),(CF ($MorningstarEquity/$RunShares-$RunWeightedValue) 6),(CF ($DamodaranEquity/$RunShares) 6),(CF ($DamodaranEquity/$RunShares-$RunWeightedValue) 6),(CF ($AardvarkEquity/$RunShares) 6),(CF ($AardvarkEquity/$RunShares-$RunWeightedValue) 6),(CF ($NewConstructsEquity/$RunShares) 6),(CF ($NewConstructsEquity/$RunShares-$RunWeightedValue) 6))
Write-Output ("Morningstar inferred shares={0}; share-count-only run value={1}; effect={2}" -f (CF $MorningstarImpliedShares 6),(CF $MorningstarShareCountValue 6),(CF ($MorningstarShareCountValue-$RunWeightedValue) 6))
Write-Output 'Damodaran-rate-only bridge: ID|Run value at 9.39%|Value at 9.74%|Effect'
foreach($x in $RateBridge){Write-Output ("{0}|{1}|{2}|{3}" -f $x.Id,(CF $x.RunValue 6),(CF $x.Value 6),(CF $x.Effect 6))}
Write-Output ("Weighted at 9.74%={0}; effect versus 9.39%={1}" -f (CF $RateWeighted 6),(CF ($RateWeighted-$RunWeightedValue) 6))
Write-Output 'Run-period model: P|Weighted revenue|Weighted NI|Weighted EPS|O2 revenue|O2 NI|O2 EPS|O2 NI margin'
foreach($x in $PeriodSummary){Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $x.T,(CF $x.WeightedRevenue),(CF $x.WeightedNI),(CF $x.WeightedEPS 6),(CF $x.O2Revenue),(CF $x.O2NI),(CF $x.O2EPS 6),(CF $x.O2NIMargin 6))}
Write-Output ("MarketScreener aggregator rebased revenue: P1={0}; P2={1}" -f (CF $MSP1Rev),(CF $MSP2Rev))
Write-Output ("MarketScreener revenue gaps: P1 vs weighted={0}, vs O2={1}; P2 vs weighted={2}, vs O2={3}" -f (CF ($MSP1Rev-$PeriodSummary[0].WeightedRevenue)),(CF ($MSP1Rev-$PeriodSummary[0].O2Revenue)),(CF ($MSP2Rev-$PeriodSummary[1].WeightedRevenue)),(CF ($MSP2Rev-$PeriodSummary[1].O2Revenue)))
Write-Output 'Canalyst single-model diagnostic: P|Revenue|NI|EPS|NI gap vs O2|Scale at O2 NI margin'
foreach($x in $CanalystGaps){Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $x.T,(CF $x.OutsideRevenue),(CF $x.OutsideNI),(CF $x.OutsideEPS 6),(CF $x.Gap),(CF $x.Scale))}
Write-Output ("P4 ending 2030-11-10 revenue: probability-weighted operating paths={0}; O2={1}" -f (CF $P4WeightedRevenue),(CF $P4O2Revenue))
