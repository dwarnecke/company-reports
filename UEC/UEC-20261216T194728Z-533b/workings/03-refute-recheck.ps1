$ErrorActionPreference='Stop'
[decimal]$shares = 503.825325
[decimal]$outsideShares = 495.653
# MarketScreener annual forecast and per-share rows retrieved December 16, 2026.
$fiscal=@(
  @{Sales=[decimal]38.67; Net=[decimal]-181.1; EPS=[decimal]-0.336; EBIT=[decimal]-174.6; EBT=[decimal]-181.7}
  @{Sales=[decimal]165.1; Net=[decimal]-25.69; EPS=[decimal]-0.00429; EBIT=[decimal]-55.85; EBT=[decimal]-34.63}
  @{Sales=[decimal]370.4; Net=[decimal]129; EPS=[decimal]0.258; EBIT=[decimal]153.8; EBT=[decimal]150.1}
)
# UEC October 2026 10-Q first fiscal quarter used to remove elapsed actual time.
$q1=@{Sales=[decimal]0; Net=[decimal]-57.970; EBIT=[decimal]-48.632; EBT=[decimal]-58.351}
$fy27end=[datetime]::new(2027,7,31)
$fy28end=[datetime]::new(2028,7,31)
$fy29end=[datetime]::new(2029,7,31)
$q1end=[datetime]::new(2026,10,31)
$opening=[datetime]::new(2026,12,16)
$p1end=$opening.AddYears(1)
$p2end=$opening.AddYears(2)
$left27=[decimal]($fy27end-$opening).Days/($fy27end-$q1end).Days
$early28=[decimal]($p1end-$fy27end).Days/($fy28end-$fy27end).Days
$left28=1-$early28
$early29=[decimal]($p2end-$fy28end).Days/($fy29end-$fy28end).Days
function Rebase([string]$field,[int]$period){
  if ($period -eq 1) { return ($fiscal[0][$field]-$q1[$field])*$left27+$fiscal[1][$field]*$early28 }
  return $fiscal[1][$field]*$left28+$fiscal[2][$field]*$early29
}
function Rebase-Published-EPS([int]$period) {
  if ($period -eq 1) { return (($fiscal[0].EPS*$outsideShares-$q1.Net)*$left27+$fiscal[1].EPS*$outsideShares*$early28)/$shares }
  return ($fiscal[1].EPS*$outsideShares*$left28+$fiscal[2].EPS*$outsideShares*$early29)/$shares
}
$values=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$base=$values | Where-Object ID -eq A
$comparisons=foreach($period in 1..2) {
  [decimal]$revenue=0; [decimal]$net=0
  $revenueField="P$($period)Revenue"
  $netField="P$($period)NI"
  foreach($line in $values) {
    $revenue+=[decimal]$line.$revenueField*[decimal]$line.Probability
    $net+=[decimal]$line.$netField*[decimal]$line.Probability
  }
  $estimateRev=Rebase Sales $period
  $estimateNI=Rebase Net $period
  $estimateEBIT=Rebase EBIT $period
  $estimateEBT=Rebase EBT $period
  [decimal]$aRev=$base.$revenueField
  [decimal]$aNI=$base.$netField
  $gap=$estimateNI-$aNI
  $scale=($estimateRev-$aRev)*($aNI/$aRev)
  $nonoperating=$estimateEBT-$estimateEBIT
  $tax=$estimateNI-$estimateEBT
  $visibleBasis=$nonoperating+$tax
  $residual=$gap-$visibleBasis-$scale
  if ([math]::Abs($gap-$scale-$visibleBasis-$residual) -gt [decimal]0.000000001) { throw 'Earnings bridge failed' }
  [pscustomobject]@{P=$period; ConsensusRevenue=$estimateRev; ConsensusNI=$estimateNI; ConsensusEPS=$estimateNI/$shares; DirectEPS=(Rebase-Published-EPS $period); 
    WeightedRevenue=$revenue; WeightedNI=$net; WeightedEPS=$net/$shares; ARevenue=$aRev; ANI=$aNI; AEPS=$aNI/$shares; 
    Gap=$gap; Scale=$scale; Basis=$visibleBasis; BelowEBIT=$nonoperating; TaxAndPanel=$tax; Residual=$residual}
}
$comparisons | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$checks=foreach($line in $values){
  [decimal]$p=$line.Probability
  $step=if($p -ge [decimal]0.10){[decimal]0.05}else{[decimal]0.01}
  if ($p % $step -ne 0) { throw 'Bad probability precision' }
  if (!$line.ID -or !$line.Name -or $null -eq $line.Final) { throw 'Bad outcome row' }
  [ordered]@{name=$line.Name;probability=$p;fair_value=[decimal]::Round([decimal]$line.Final,2)}
}
# Validate the exact cents and keys used in the final printed table.
$culture=[cultureinfo]::InvariantCulture
$body=foreach($entry in $checks){
  $name=ConvertTo-Json $entry.name -Compress
  '  {"name": '+$name+', "probability": '+$entry.probability.ToString('0.00',$culture)+', "fair_value": '+$entry.fair_value.ToString('0.00',$culture)+'}'
}
$newLine=[Environment]::NewLine
$json='['+$newLine+($body -join (','+$newLine))+$newLine+']'
$parsed=ConvertFrom-Json -InputObject $json
[decimal]$sum=0; [decimal]$weight=0
for($i=0;$i -lt $values.Count;$i++){
  $record=$parsed[$i]
  if (($record.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Bad JSON schema' }
  if($record.name -cne $checks[$i].name -or [decimal]$record.fair_value -ne $checks[$i].fair_value -or [decimal]$record.probability -ne $checks[$i].probability){throw 'JSON disagrees'}
  $sum+=[decimal]$record.probability
  $weight+=[decimal]$record.probability*[decimal]$record.fair_value
}
if ($parsed.Count -ne $values.Count -or [math]::Abs($sum-1) -gt [decimal]0.000000001) { throw 'JSON probability check' }
"$($checks.Count) outcomes. Probabilities: $sum. Weighted cents-input value: $weight."
"Dates: FY27 remainder $left27, FY28 opening $early28, FY28 remainder $left28, FY29 opening $early29."
$comparisons | Format-List
$json
$json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')

