$ErrorActionPreference = 'Stop'

# Load only the driver arrays reconstructed in Refute; this script uses separate
# audit functions for all cash-flow, discounting, terminal, and value calculations.
$priorOutput = . "$PSScriptRoot\refute_calc.ps1"

$reviewR = [decimal]0.0919
$reviewG = [decimal]0.025
$reviewShares = [decimal]2448.6
$reviewExcess = [decimal]5452
$reviewTalc = [decimal]7020

function Review-Path([hashtable]$s) {
  $fw=[decimal]$base.FW; $dar=[decimal]$base.Dar; $tre=[decimal]$base.Tre; $ren=[decimal]$base.Ren
  $card=[decimal]$base.Card; $surg=[decimal]$base.Surg; $vis=[decimal]$base.Vis; $orth=[decimal]$base.Orth
  $priorRevenue=[decimal]$baseRevenue
  $discount=[decimal]1
  $explicitPV=[decimal]0
  $rows=@()
  for($n=0; $n -lt 10; $n++) {
    $fw *= [decimal]1 + [decimal]$s.FW[$n]
    $dar *= [decimal]1 + [decimal]$s.Dar[$n]
    $tre *= [decimal]1 + [decimal]$s.Tre[$n]
    $ren *= [decimal]1 + [decimal]$s.Ren[$n]
    $card *= [decimal]1 + [decimal]$s.Card[$n]
    $surg *= [decimal]1 + [decimal]$s.Surg[$n]
    $vis *= [decimal]1 + [decimal]$s.Vis[$n]
    $orth *= [decimal]1 + [decimal]$s.Orth[$n]

    $im=$fw+$dar+$tre+$ren
    $mt=$card+$surg+$vis
    $revenue=$im+$mt+$orth
    $ebt=($im*[decimal]$s.IMm[$n])+($mt*[decimal]$s.MTm[$n])+($orth*[decimal]$s.Om[$n])-($revenue*[decimal]$s.Corp[$n])
    $netIncome=$ebt*([decimal]1-[decimal]$s.Tax[$n])
    $da=$revenue*[decimal]$s.DA[$n]
    $capex=$revenue*[decimal]$s.Cap[$n]
    $wc=($revenue-$priorRevenue)*[decimal]$s.WC
    $other=$revenue*[decimal]$s.Other[$n]
    if($n -eq 9) {
      $other=$netIncome+$da-$capex-$wc-($revenue*[decimal]$s.Target)
      if($other -lt 0){$other=[decimal]0}
    }
    $ownerCash=$netIncome+$da-$capex-$wc-$other
    $discount *= [decimal]1+$reviewR
    $pv=$ownerCash/$discount
    $explicitPV += $pv

    $erosion=[decimal]$base.FW-$fw
    if($erosion -lt 0){$erosion=0}
    $loss=[decimal]$base.Dar-$dar; if($loss -gt 0){$erosion+=$loss}
    $loss=[decimal]$base.Tre-$tre; if($loss -gt 0){$erosion+=$loss}
    $renewal=$ren-[decimal]$base.Ren

    $rows += ,[pscustomobject]@{P=$n+1;Revenue=$revenue;NI=$netIncome;DA=$da;Capex=$capex;WC=$wc;Other=$other;OwnerCash=$ownerCash;DF=$discount;PV=$pv;E=$erosion;N=$renewal}
    $priorRevenue=$revenue
  }
  $terminal=$rows[9].OwnerCash*([decimal]1+$reviewG)/($reviewR-$reviewG)
  $pvTerminal=$terminal/$discount
  $equity=$explicitPV+$pvTerminal+$reviewExcess-$reviewTalc
  [pscustomobject]@{Rows=$rows;PVExplicit=$explicitPV;Terminal=$terminal;PVTerminal=$pvTerminal;Equity=$equity;PerShare=$equity/$reviewShares}
}

function Review-O5 {
  $reviewSavedR=$r
  $r=$reviewR
  # Rebuild-O5 is used only for its separately specified failure receipts. Its value
  # is then independently re-summed and floored here.
  $failure=Build-O5
  $pv=[decimal]0
  foreach($row in $failure.Rows){$pv += [decimal]$row.PV}
  $r=$reviewSavedR
  $unfloored=$pv/$reviewShares
  $floored=$unfloored
  if($floored -lt 0){$floored=[decimal]0}
  [pscustomobject]@{PV=$pv;Unfloored=$unfloored;PerShare=$floored}
}

$audit=@{}
$audit.O1=Review-Path $paths.O1
$audit.O2=Review-Path $paths.O2
$audit.O3=Review-Path $paths.O3
$audit.O4=Review-Path $paths.O4C
$audit.O5=Review-O5
$oldO4=Review-Path $paths.O4

$prob=@{O1=[decimal]0.25;O2=[decimal]0.45;O3=[decimal]0.20;O4=[decimal]0.09;O5=[decimal]0.01}
$probabilitySum=[decimal]0
$weighted=[decimal]0
foreach($id in 'O1','O2','O3','O4','O5'){
  $probabilitySum += $prob[$id]
  $weighted += $prob[$id]*$audit[$id].PerShare
}

$roundedWeighted=([decimal]138.42*[decimal]0.25)+([decimal]103.43*[decimal]0.45)+([decimal]76.68*[decimal]0.20)+([decimal]87.71*[decimal]0.09)
$talcEffect=-$reviewTalc/$reviewShares
$unquotedEffect=-[decimal]1325/$reviewShares
$o4PathEffect=($audit.O4.PVExplicit+$audit.O4.PVTerminal-$oldO4.PVExplicit-$oldO4.PVTerminal)/$reviewShares

"CONTROL|2+3=$([decimal]2+[decimal]3)"
"BASELINE|Excess=$reviewExcess|Talc=$reviewTalc|Shares=$reviewShares|r=$reviewR|g=$reviewG"
foreach($id in 'O1','O2','O3','O4'){
  $x=$audit[$id]
  "AUDIT|$id|PVExplicit=$($x.PVExplicit)|TV=$($x.Terminal)|PVTerminal=$($x.PVTerminal)|Equity=$($x.Equity)|PerShare=$($x.PerShare)"
}
"AUDIT|O5|PVExplicit=$($audit.O5.PV)|Unfloored=$($audit.O5.Unfloored)|PerShare=$($audit.O5.PerShare)"
"TOTAL|Probability=$probabilitySum|WeightedExact=$weighted|WeightedFromRounded=$roundedWeighted"
"CHANGE|TalcEach=$talcEffect|UnquotedEach=$unquotedEffect|O4Path=$o4PathEffect|WeightedChange=$(($talcEffect*[decimal]0.99)+($unquotedEffect*[decimal]0.99)+($o4PathEffect*[decimal]0.09))"
foreach($row in $audit.O4.Rows){
  "O4ROW|P$($row.P)|Revenue=$($row.Revenue)|NI=$($row.NI)|DA=$($row.DA)|Capex=$($row.Capex)|WC=$($row.WC)|Other=$($row.Other)|OwnerCash=$($row.OwnerCash)|DF=$($row.DF)|PV=$($row.PV)|E=$($row.E)|N=$($row.N)"
}
