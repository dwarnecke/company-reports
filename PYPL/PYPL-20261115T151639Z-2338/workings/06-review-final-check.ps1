$ErrorActionPreference = 'Stop'

# Independent final review of the post-Refute/post-Compare PayPal outcomes.
# USD amounts are millions, shares are millions, and rates are decimals.

function D([string]$Value) { [decimal]$Value }
function A([string]$Values) { @($Values.Split(',') | ForEach-Object { D $_ }) }
function R2([decimal]$Value) { [math]::Round($Value, 2) }

$knownAdd=(D '2')+(D '3')
$knownDivide=(D '12')/(D '4')
if ($knownAdd -ne (D '5') -or $knownDivide -ne (D '3')) { throw 'Decimal sanity check failed.' }

# Constants independently transcribed from the final model.
$r=(D '0.0515')+(D '0.0441')
$shares=D '839.658298'
$excessAssets=D '8815'
$baseRevenue=D '34295'
$taxRate=D '0.20'
$openingDebt=(D '13472')-(D '1250')
$openingOperatingEquity=(D '19483')-$excessAssets
$openingInvestedCapital=$openingDebt+$openingOperatingEquity
$L=$openingDebt/$openingInvestedCapital
$fixedOperatingInterestIncome=(D '5000')*(D '0.035')
$scaledInterestMargin=$fixedOperatingInterestIncome/$baseRevenue

$outcomes=@(
 [pscustomobject]@{
  ID='O1'; Name='Checkout Recovery'; Probability=D '0.15'; G=D '0.03'
  Rev=A '0.04,0.07,0.07,0.07,0.07,0.045,0.045,0.040,0.035,0.032'
  NetMargin=A '0.147,0.154,0.160,0.165,0.170,0.170,0.168,0.166,0.164,0.162'
  Da=A '0.028,0.027,0.026,0.0255,0.025,0.0245,0.024,0.0235,0.023,0.023'
  Capex=A '0.020,0.0215,0.023,0.023,0.023,0.023,0.023,0.023,0.023,0.023'
  Wc=A '0.002,0.003,0.004,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
  Other=A '0.003,0.004,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
  DebtRate=A '0.0425,0.044,0.0455,0.0475,0.050,0.050,0.050,0.050,0.050,0.050'
 },
 [pscustomobject]@{
  ID='O2'; Name='Finance Flywheel'; Probability=D '0.20'; G=D '0.03'
  Rev=A '0.05,0.065,0.065,0.065,0.065,0.040,0.040,0.038,0.034,0.030'
  NetMargin=A '0.150,0.154,0.158,0.162,0.165,0.165,0.162,0.160,0.158,0.156'
  Da=A '0.028,0.027,0.026,0.0255,0.025,0.025,0.025,0.025,0.025,0.025'
  Capex=A '0.0205,0.023,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025'
  Wc=A '0.003,0.004,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
  Other=A '0.012,0.013,0.014,0.015,0.015,0.015,0.015,0.015,0.015,0.015'
  DebtRate=A '0.0425,0.044,0.0455,0.0475,0.050,0.050,0.050,0.050,0.050,0.050'
 },
 [pscustomobject]@{
  ID='O3'; Name='Managed Rebalance'; Probability=D '0.45'; G=D '0.025'
  Rev=A '0.035,0.040,0.040,0.040,0.040,0.025,0.025,0.025,0.025,0.025'
  NetMargin=A '0.137,0.138,0.139,0.140,0.140,0.140,0.139,0.138,0.137,0.136'
  Da=A '0.028,0.027,0.026,0.0255,0.025,0.025,0.025,0.025,0.025,0.025'
  Capex=A '0.020,0.022,0.024,0.024,0.024,0.0242,0.0244,0.0246,0.0248,0.0250'
  Wc=A '0.002,0.0025,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003'
  Other=A '0.006,0.007,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008'
  DebtRate=A '0.0425,0.044,0.0455,0.0475,0.050,0.050,0.050,0.050,0.050,0.050'
 },
 [pscustomobject]@{
  ID='O4'; Name='Margin Erosion'; Probability=D '0.19'; G=D '0.015'
  Rev=A '-0.01,0.005,0.005,0.005,0.005,0.015,0.015,0.015,0.015,0.015'
  NetMargin=A '0.118,0.112,0.106,0.100,0.095,0.092,0.090,0.088,0.087,0.085'
  Da=A '0.028,0.027,0.026,0.0255,0.025,0.025,0.025,0.025,0.025,0.025'
  Capex=A '0.020,0.021,0.022,0.022,0.022,0.0226,0.0232,0.0238,0.0244,0.0250'
  Wc=A '0.008,0.007,0.006,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
  Other=A '0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008'
  DebtRate=A '0.0425,0.044,0.0455,0.0475,0.050,0.050,0.050,0.050,0.050,0.050'
 }
)

function Copy-Outcome([pscustomobject]$Source) {
 $copy=[pscustomobject]@{}
 foreach ($p in $Source.PSObject.Properties) {
  $v=if ($p.Value -is [array]) { @($p.Value) } else { $p.Value }
  $copy | Add-Member -NotePropertyName $p.Name -NotePropertyValue $v
 }
 $copy
}

function Build-Outcome([pscustomobject]$Outcome,[ValidateSet('Fixed','Scaled')][string]$InterestMethod='Fixed') {
 $revenue=$baseRevenue; $debt=$openingDebt; $ic=$openingInvestedCapital
 $factor=D '1'; $pvExplicit=D '0'; $rows=@(); $operatingMargins=@()
 $maxBridge=D '0'; $maxBalance=D '0'
 for ($i=0; $i -lt 10; $i++) {
  $revenue*=((D '1')+$Outcome.Rev[$i])
  $interestIncome=if ($InterestMethod -eq 'Fixed') {$fixedOperatingInterestIncome} else {$revenue*$scaledInterestMargin}
  $interestExpense=$debt*$Outcome.DebtRate[$i]
  $netIncome=$revenue*$Outcome.NetMargin[$i]
  $pretax=$netIncome/((D '1')-$taxRate)
  $operatingIncome=$pretax-$interestIncome+$interestExpense
  $operatingMargin=$operatingIncome/$revenue
  $operatingMargins+=$operatingMargin
  $da=$revenue*$Outcome.Da[$i]
  $capex=$revenue*$Outcome.Capex[$i]
  $wc=$revenue*$Outcome.Wc[$i]
  $other=$revenue*$Outcome.Other[$i]
  $netInvestment=$capex-$da+$wc+$other
  $netBorrowing=$L*$netInvestment
  $ownerCash=$netIncome+$da-$capex-$wc-$other+$netBorrowing
  $bridgeCheck=$netIncome-($netInvestment-$netBorrowing)
  $bridgeResidual=[decimal][math]::Abs([double]($ownerCash-$bridgeCheck))
  if ($bridgeResidual -gt $maxBridge) {$maxBridge=$bridgeResidual}
  $ic+=$netInvestment; $debt+=$netBorrowing; $operatingEquity=$ic-$debt
  $balanceResidual=[decimal][math]::Abs([double]($ic-$debt-$operatingEquity))
  if ($balanceResidual -gt $maxBalance) {$maxBalance=$balanceResidual}
  $factor*=((D '1')+$r)
  $pv=$ownerCash/$factor; $pvExplicit+=$pv
  $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;NetIncome=$netIncome;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;PV=$pv;Debt=$debt;InvestedCapital=$ic;OperatingIncome=$operatingIncome}
 }
 $last=$rows[-1]
 $terminalRevenue=$last.Revenue*((D '1')+$Outcome.G)
 $terminalInterestIncome=if ($InterestMethod -eq 'Fixed') {$fixedOperatingInterestIncome} else {$terminalRevenue*$scaledInterestMargin}
 $terminalInterestExpense=$last.Debt*$Outcome.DebtRate[-1]
 $terminalOperatingIncome=$terminalRevenue*$operatingMargins[-1]
 $terminalPretax=$terminalOperatingIncome+$terminalInterestIncome-$terminalInterestExpense
 $terminalNetIncome=$terminalPretax*((D '1')-$taxRate)
 $terminalDA=$terminalRevenue*$Outcome.Da[-1]
 $terminalCapex=$terminalRevenue*$Outcome.Capex[-1]
 $terminalWC=$terminalRevenue*$Outcome.Wc[-1]
 $terminalOther=$terminalRevenue*$Outcome.Other[-1]
 $terminalNetInvestment=$terminalCapex-$terminalDA+$terminalWC+$terminalOther
 $terminalNetBorrowing=$L*$terminalNetInvestment
 $terminalOwnerCash=$terminalNetIncome-($terminalNetInvestment-$terminalNetBorrowing)
 $terminalValue=$terminalOwnerCash/($r-$Outcome.G)
 $pvTerminal=$terminalValue/$factor
 $equityValue=$pvExplicit+$pvTerminal+$excessAssets
 $period10Nopat=$last.OperatingIncome*((D '1')-$taxRate)
 $terminalNopat=$terminalOperatingIncome*((D '1')-$taxRate)
 $reinvestmentRate=$last.NetInvestment/$period10Nopat
 [pscustomobject]@{
  ID=$Outcome.ID;Name=$Outcome.Name;Probability=$Outcome.Probability;Rows=$rows
  PVExplicit=$pvExplicit;TerminalOwnerCash=$terminalOwnerCash;TerminalValue=$terminalValue
  PVTerminal=$pvTerminal;EquityValue=$equityValue;PerShare=$equityValue/$shares
  ReinvestmentRate=$reinvestmentRate;ReturnFromGrowth=$Outcome.G/$reinvestmentRate
  IncrementalReturn=($terminalNopat-$period10Nopat)/$terminalNetInvestment
  MaxBridgeResidual=$maxBridge;MaxBalanceResidual=$maxBalance
 }
}

# Final corrected values, plus independent reconstruction of R3 and R2 effects.
$final=@(); $original=@(); $fixedBeforeCapital=@()
foreach ($o in $outcomes) {
 $final+=Build-Outcome $o Fixed
 $pre=Copy-Outcome $o
 if ($pre.ID -eq 'O3') {$pre.Capex=A '0.020,0.022,0.024,0.024,0.024,0.024,0.024,0.024,0.024,0.024'}
 if ($pre.ID -eq 'O4') {$pre.Capex=A '0.020,0.021,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022'}
 $original+=Build-Outcome $pre Scaled
 $fixedBeforeCapital+=Build-Outcome $pre Fixed
}

# O5 restructuring path.
$failureGrowth=A '-0.15,-0.05'; $failureMargin=A '-0.10,-0.12'
$failureDA=A '0.028,0.025'; $failureCapex=A '0.015,0.010'
$failureWC=A '0.020,0.020'; $failureOther=A '0.020,0.020'
$failureRevenue=$baseRevenue; $failureFactor=D '1'; $failurePV=D '0'; $failureRows=@()
for ($i=0; $i -lt 2; $i++) {
 $failureRevenue*=((D '1')+$failureGrowth[$i])
 $ni=$failureRevenue*$failureMargin[$i]; $da=$failureRevenue*$failureDA[$i]
 $capex=$failureRevenue*$failureCapex[$i]; $wc=$failureRevenue*$failureWC[$i]
 $other=$failureRevenue*$failureOther[$i]; $netBorrowing=-(D '0.01')*$failureRevenue
 $ownerCash=$ni+$da-$capex-$wc-$other+$netBorrowing
 $failureFactor*=((D '1')+$r); $pv=$ownerCash/$failureFactor; $failurePV+=$pv
 $failureRows += [pscustomobject]@{Period=$i+1;Revenue=$failureRevenue;NetIncome=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;PV=$pv}
}
$o5Original=[math]::Max(0,[double]($failurePV/$shares))
$o5Unfloored=($failurePV+$excessAssets)/$shares
$o5Final=if ($o5Unfloored -gt 0) {$o5Unfloored} else {D '0'}

$reportedValues=@((D '131.15'),(D '121.78'),(D '93.99'),(D '52.99'),(D '1.90'))
$probabilities=@((D '0.15'),(D '0.20'),(D '0.45'),(D '0.19'),(D '0.01'))
$probabilitySum=($probabilities | Measure-Object -Sum).Sum
$weightedExact=D '0'; $weightedRounded=D '0'
for ($i=0; $i -lt 4; $i++) {
 $weightedExact+=$probabilities[$i]*$final[$i].PerShare
 $weightedRounded+=$probabilities[$i]*$reportedValues[$i]
 if ((R2 $final[$i].PerShare) -ne $reportedValues[$i]) {throw "Final value mismatch for $($final[$i].ID)"}
}
$weightedExact+=$probabilities[4]*$o5Final
$weightedRounded+=$probabilities[4]*$reportedValues[4]
if ((R2 $o5Final) -ne $reportedValues[4]) {throw 'Final value mismatch for O5'}
if ([decimal][math]::Abs([double]($probabilitySum-(D '1'))) -gt (D '0.000000001')) {throw 'Probability sum failure'}
if ((R2 $weightedExact) -ne (D '96.41') -or (R2 $weightedRounded) -ne (D '96.41')) {throw 'Weighted value failure'}

# Validate the exact final JSON schema and values.
$json=@'
[
  {"name": "Checkout Recovery", "probability": 0.15, "fair_value": 131.15},
  {"name": "Finance Flywheel", "probability": 0.20, "fair_value": 121.78},
  {"name": "Managed Rebalance", "probability": 0.45, "fair_value": 93.99},
  {"name": "Margin Erosion", "probability": 0.19, "fair_value": 52.99},
  {"name": "Funding Failure", "probability": 0.01, "fair_value": 1.90}
]
'@
$parsed=$json | ConvertFrom-Json
if ($parsed.Count -ne 5) {throw 'JSON outcome count failure'}
$expectedNames=@('Checkout Recovery','Finance Flywheel','Managed Rebalance','Margin Erosion','Funding Failure')
for ($i=0; $i -lt $parsed.Count; $i++) {
 $names=@($parsed[$i].PSObject.Properties.Name)
 if (($names -join ',') -ne 'name,probability,fair_value') {throw "JSON schema failure at index $i"}
 if ($parsed[$i].name -ne $expectedNames[$i]) {throw "JSON name failure at index $i"}
 if ([decimal]$parsed[$i].probability -ne $probabilities[$i]) {throw "JSON probability failure at index $i"}
 if ([decimal]$parsed[$i].fair_value -ne $reportedValues[$i]) {throw "JSON value failure at index $i"}
}

Write-Output "DECIMAL CHECK: 2+3=$knownAdd; 12/4=$knownDivide"
Write-Output "PROBABILITY SUM: $probabilitySum"
Write-Output 'FINAL VALUATION RECOMPUTATION'
$valuationRows=@()
for ($i=0; $i -lt 4; $i++) {
 $valuationRows += [pscustomobject]@{ID=$final[$i].ID;PVExplicit=R2 $final[$i].PVExplicit;TerminalOwnerCash=R2 $final[$i].TerminalOwnerCash;TerminalValue=R2 $final[$i].TerminalValue;PVTerminal=R2 $final[$i].PVTerminal;ExcessAssets=$excessAssets;EquityValue=R2 $final[$i].EquityValue;PerShare=$final[$i].PerShare;Reported=$reportedValues[$i];Difference=$final[$i].PerShare-$reportedValues[$i]}
}
$valuationRows | Format-Table -AutoSize | Out-String -Width 240 | Write-Output

Write-Output 'O3/O4 CHANGED CAPITAL SCHEDULES'
foreach ($m in @($final[2],$final[3])) {
 Write-Output $m.ID
 $m.Rows | ForEach-Object {[pscustomobject]@{Period=$_.Period;Revenue=R2 $_.Revenue;DA=R2 $_.DA;Capex=R2 $_.Capex;NetInvestment=R2 $_.NetInvestment;NetBorrowing=R2 $_.NetBorrowing;OwnerCash=R2 $_.OwnerCash;PV=R2 $_.PV}} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
}

Write-Output 'O5 CHANGED RESTRUCTURING SCHEDULE'
$failureRows | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
[pscustomobject]@{PVExplicit=R2 $failurePV;ExcessAssets=$excessAssets;UnflooredPerShare=$o5Unfloored;FinalPerShare=$o5Final} | Format-List | Out-String | Write-Output

Write-Output 'APPLIED FINDING EFFECT REPRODUCTION'
$effectRows=@()
for ($i=0; $i -lt 4; $i++) {
 $effectRows += [pscustomobject]@{ID=$final[$i].ID;R3FixedInterest=$fixedBeforeCapital[$i].PerShare-$original[$i].PerShare;R2CapitalFade=$final[$i].PerShare-$fixedBeforeCapital[$i].PerShare;Final=$final[$i].PerShare}
}
$effectRows | Format-Table -AutoSize | Out-String -Width 200 | Write-Output
Write-Output ("O5 R1 excess-assets effect={0}" -f ($o5Final-[decimal]$o5Original))

Write-Output 'NOPAT TERMINAL RETURN CHECK'
$final | ForEach-Object {[pscustomobject]@{ID=$_.ID;ReinvestmentRate=$_.ReinvestmentRate;ReturnFromGrowth=$_.ReturnFromGrowth;IncrementalReturn=$_.IncrementalReturn;MaxBridgeResidual=$_.MaxBridgeResidual;MaxBalanceResidual=$_.MaxBalanceResidual}} | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

Write-Output ("WEIGHTED EXACT={0}; WEIGHTED FROM TABLE={1}; BOTH ROUNDED={2}/{3}" -f $weightedExact,$weightedRounded,(R2 $weightedExact),(R2 $weightedRounded))
Write-Output 'JSON VALIDATED'
Write-Output $json
