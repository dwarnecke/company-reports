# Salesforce (CRM) final review of refute-stage changes and final outcome table
# Units: USD millions except per-share figures. Rates are decimals.
# All financial arithmetic is [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------ Review inputs --------------------------------
[decimal]$reviewRate = 0.0932
[decimal]$reviewTerminalGrowth = 0.035
[decimal]$reviewShares = 789.63736263736263736263736264
[decimal]$tolerance = 0.000001

$expectedOutcomes = @(
    [pscustomobject]@{Id='O1';Name='Agentic control plane';Probability=[decimal]0.25;FairValue=[decimal]355.88},
    [pscustomobject]@{Id='O2';Name='Durable incumbent';Probability=[decimal]0.40;FairValue=[decimal]211.93},
    [pscustomobject]@{Id='O3';Name='Interface erosion';Probability=[decimal]0.25;FairValue=[decimal]88.80},
    [pscustomobject]@{Id='O4';Name='Acquisition drag';Probability=[decimal]0.08;FairValue=[decimal]177.89},
    [pscustomobject]@{Id='O5';Name='Severe impairment';Probability=[decimal]0.02;FairValue=[decimal]0.00}
)

$expectedChangeLog = @(
    [pscustomobject]@{Finding='R1';Id='O1';Before=[decimal]371.11;After=[decimal]355.23},
    [pscustomobject]@{Finding='R1';Id='O2';Before=[decimal]219.61;After=[decimal]211.59},
    [pscustomobject]@{Finding='R1';Id='O3';Before=[decimal]91.30;After=[decimal]88.70},
    [pscustomobject]@{Finding='R1';Id='O4';Before=[decimal]187.54;After=[decimal]182.18},
    [pscustomobject]@{Finding='R2';Id='O1';Before=[decimal]355.23;After=[decimal]355.88},
    [pscustomobject]@{Finding='R2';Id='O2';Before=[decimal]211.59;After=[decimal]211.93},
    [pscustomobject]@{Finding='R2';Id='O3';Before=[decimal]88.70;After=[decimal]88.80},
    [pscustomobject]@{Finding='R2';Id='O4';Before=[decimal]182.18;After=[decimal]182.46},
    [pscustomobject]@{Finding='R3';Id='O4';Before=[decimal]182.46;After=[decimal]177.89}
)

$finalJsonText = @'
[
  {"name": "Agentic control plane", "probability": 0.25, "fair_value": 355.88},
  {"name": "Durable incumbent", "probability": 0.40, "fair_value": 211.93},
  {"name": "Interface erosion", "probability": 0.25, "fair_value": 88.80},
  {"name": "Acquisition drag", "probability": 0.08, "fair_value": 177.89},
  {"name": "Severe impairment", "probability": 0.02, "fair_value": 0.00}
]
'@

function Assert-Review {
    param([bool]$Condition,[string]$Message)
    if (-not $Condition) { throw $Message }
}
function Abs-Decimal([decimal]$Value) { if($Value -lt 0){return -$Value}; return $Value }
function Round-2([decimal]$Value) { return [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero) }
function F2([decimal]$Value) { return $Value.ToString('0.00') }
function F6([decimal]$Value) { return $Value.ToString('0.000000') }

# Load the corrected driver set and refute engine without its report output.
$null = . .\04-refute-recompute.ps1

Assert-Review ($baseR -eq $reviewRate) 'Review rate differs from corrected driver.'
Assert-Review ($terminalGrowth -eq $reviewTerminalGrowth) 'Terminal growth differs from corrected driver.'
Assert-Review ($shares -eq $reviewShares) 'Share count differs from corrected driver.'

# --------------------------- Outcome recomputation ----------------------------
$published = @{}
$afterR1 = @{}
$afterR2 = @{}
$final = @{}
$reviewRows = @()

foreach ($scenario in $scenarios) {
    $published[$scenario.Id] = Invoke-IndependentValuation -Scenario $scenario -DiscountRate ([decimal]0.0933)
    $afterR1[$scenario.Id] = Invoke-IndependentValuation -Scenario $scenario -DiscountRate ([decimal]0.0933) -CorrectTerminalTransition
    $afterR2[$scenario.Id] = Invoke-IndependentValuation -Scenario $scenario -DiscountRate $reviewRate -CorrectTerminalTransition
    $final[$scenario.Id] = Invoke-IndependentValuation -Scenario $scenario -DiscountRate $reviewRate `
        -CorrectTerminalTransition -UseOutcomeConsistentO4R

    $result = $final[$scenario.Id]
    [decimal]$expectedR = if($scenario.Id -eq 'O4'){$reviewRate}elseif($scenario.HasMoat){$scenario.ReturnOnNewCapital}else{$reviewRate}
    Assert-Review ((Abs-Decimal ($result.ReturnOnNewCapital-$expectedR)) -le $tolerance) ($scenario.Id+' terminal R mismatch.')

    # Rebuild the segment revenue path from the input drivers.
    $manualSegments = [ordered]@{}
    foreach($segment in @('Sales','Service','Platform','Marketing','Integration','Professional')) {
        [decimal]$fy28 = $fy27Revenue[$segment]*(1+$scenario.PreGrowth[$segment])
        $manualSegments[$segment] = ($fy27Revenue[$segment]*$fy27Weight)+($fy28*$fy28Weight)
    }

    [decimal]$discountFactor = 1
    [decimal]$manualPvExplicit = 0
    [decimal]$period5NetInvestment = 0
    for($period=1;$period -le 10;$period++) {
        if($period -gt 1) {
            foreach($segment in @('Sales','Service','Platform','Marketing','Integration','Professional')) {
                [decimal]$segmentGrowth = if($period -le 5){$scenario.PreGrowth[$segment]}else{
                    [decimal]$portion=[decimal]($period-5)/[decimal]5
                    $scenario.PreGrowth[$segment]+(($scenario.EndGrowth[$segment]-$scenario.PreGrowth[$segment])*$portion)
                }
                $manualSegments[$segment] *= (1+$segmentGrowth)
            }
        }
        [decimal]$manualRevenue=0
        foreach($segment in $manualSegments.Keys){$manualRevenue += $manualSegments[$segment]}
        $row=$result.Rows[$period-1]
        Assert-Review ((Abs-Decimal ($row.Revenue-$manualRevenue)) -le $tolerance) ($scenario.Id+' revenue mismatch in period '+$period+'.')

        [decimal]$ownerCashFlowIdentity=$row.NetIncome+$row.Da-$row.Capex-$row.WcInvestment-$row.OtherReinvestment+$row.NetBorrowing
        Assert-Review ((Abs-Decimal ($row.OwnerCashFlow-$ownerCashFlowIdentity)) -le $tolerance) ($scenario.Id+' owner cash flow mismatch in period '+$period+'.')
        Assert-Review ((Abs-Decimal $row.BalanceCheck) -le $tolerance) ($scenario.Id+' balance sheet mismatch in period '+$period+'.')

        if($period -eq 5){$period5NetInvestment=$row.NetInvestment}
        if($period -gt 5){
            [decimal]$transitionPortion=[decimal]($period-5)/[decimal]5
            [decimal]$expectedInvestment=$period5NetInvestment+(($result.P10RequiredNetInvestment-$period5NetInvestment)*$transitionPortion)
            Assert-Review ((Abs-Decimal ($row.NetInvestment-$expectedInvestment)) -le $tolerance) ($scenario.Id+' reinvestment fade mismatch in period '+$period+'.')
        }
        $discountFactor /= (1+$reviewRate)
        $manualPvExplicit += $row.OwnerCashFlow*$discountFactor
    }

    $last=$result.Rows[-1]
    [decimal]$p11Revenue=$last.Revenue*(1+$reviewTerminalGrowth)
    [decimal]$p11Nopat=($p11Revenue*$last.Margin)*(1-$taxRate)
    [decimal]$p11Investment=($reviewTerminalGrowth/$expectedR)*$p11Nopat
    [decimal]$p11NetIncome=(($p11Revenue*$last.Margin)-($last.Debt*$debtInterestRate))*(1-$taxRate)
    [decimal]$p11OwnerCashFlow=$p11NetIncome-$p11Investment+($debtShare*$p11Investment)
    [decimal]$manualTerminalValue=$p11OwnerCashFlow/($reviewRate-$reviewTerminalGrowth)
    [decimal]$manualPvTerminal=$manualTerminalValue*$discountFactor
    [decimal]$manualPerShare=($manualPvExplicit+$manualPvTerminal+$excessAssets)/$reviewShares

    Assert-Review ((Abs-Decimal ($manualPvExplicit-$result.PvExplicit)) -le $tolerance) ($scenario.Id+' explicit PV mismatch.')
    Assert-Review ((Abs-Decimal ($p11Investment-$result.P11NetInvestment)) -le $tolerance) ($scenario.Id+' terminal investment mismatch.')
    Assert-Review ((Abs-Decimal ($manualTerminalValue-$result.TerminalValue)) -le $tolerance) ($scenario.Id+' terminal value mismatch.')
    Assert-Review ((Abs-Decimal ($manualPvTerminal-$result.PvTerminal)) -le $tolerance) ($scenario.Id+' terminal PV mismatch.')
    Assert-Review ((Abs-Decimal ($manualPerShare-$result.PerShare)) -le $tolerance) ($scenario.Id+' per-share mismatch.')

    $expected=$expectedOutcomes | Where-Object Id -eq $scenario.Id
    Assert-Review ((Round-2 $result.PerShare) -eq $expected.FairValue) ($scenario.Id+' differs from final outcome table.')
    $reviewRows += [pscustomobject]@{Id=$scenario.Id;Earlier=$expected.FairValue;Recomputed=(Round-2 $manualPerShare)
        PvExplicit=$manualPvExplicit;TerminalValue=$manualTerminalValue;PvTerminal=$manualPvTerminal
        Difference=(Round-2 $manualPerShare)-$expected.FairValue}
}

# O5 recovery is below financing debt and remains floored at zero.
[decimal]$o5RecoveryAssets=30487.8
[decimal]$o5Debt=39921
[decimal]$o5Unfloored=($o5RecoveryAssets-$o5Debt)/$reviewShares
Assert-Review ($o5Unfloored -lt 0) 'O5 unfloored recovery is not negative.'

# -------------------------- Change-log verification ---------------------------
foreach($entry in $expectedChangeLog){
    [decimal]$actualBefore=0;[decimal]$actualAfter=0
    if($entry.Finding -eq 'R1'){$actualBefore=$published[$entry.Id].PerShare;$actualAfter=$afterR1[$entry.Id].PerShare}
    elseif($entry.Finding -eq 'R2'){$actualBefore=$afterR1[$entry.Id].PerShare;$actualAfter=$afterR2[$entry.Id].PerShare}
    elseif($entry.Finding -eq 'R3'){$actualBefore=$afterR2[$entry.Id].PerShare;$actualAfter=$final[$entry.Id].PerShare}
    Assert-Review ((Round-2 $actualBefore) -eq $entry.Before) ($entry.Finding+' '+$entry.Id+' change-log before value mismatch.')
    Assert-Review ((Round-2 $actualAfter) -eq $entry.After) ($entry.Finding+' '+$entry.Id+' change-log after value mismatch.')
}

foreach($scenario in $scenarios){
    Assert-Review (@($expectedChangeLog | Where-Object {$_.Finding -eq 'R1' -and $_.Id -eq $scenario.Id}).Count -eq 1) ('R1 missing '+$scenario.Id+'.')
    Assert-Review (@($expectedChangeLog | Where-Object {$_.Finding -eq 'R2' -and $_.Id -eq $scenario.Id}).Count -eq 1) ('R2 missing '+$scenario.Id+'.')
}
Assert-Review (@($expectedChangeLog | Where-Object {$_.Finding -eq 'R3' -and $_.Id -eq 'O4'}).Count -eq 1) 'R3 missing O4.'

[decimal]$publishedWeighted=0;[decimal]$afterR1Weighted=0;[decimal]$afterR2Weighted=0;[decimal]$finalWeightedExact=0
foreach($scenario in $scenarios){
    $publishedWeighted += $scenario.Probability*$published[$scenario.Id].PerShare
    $afterR1Weighted += $scenario.Probability*$afterR1[$scenario.Id].PerShare
    $afterR2Weighted += $scenario.Probability*$afterR2[$scenario.Id].PerShare
    $finalWeightedExact += $scenario.Probability*$final[$scenario.Id].PerShare
}
[decimal]$r1Effect=$afterR1Weighted-$publishedWeighted
[decimal]$r2Effect=$afterR2Weighted-$afterR1Weighted
[decimal]$r3Effect=$finalWeightedExact-$afterR2Weighted
Assert-Review ((Round-2 $r1Effect) -eq [decimal]-8.26) 'R1 weighted effect mismatch.'
Assert-Review ((Round-2 $r2Effect) -eq [decimal]0.35) 'R2 weighted effect mismatch.'
Assert-Review ((Round-2 $r3Effect) -eq [decimal]-0.37) 'R3 weighted effect mismatch.'

# ------------------------ Final table and JSON checks -------------------------
[decimal]$probabilitySum=0
[decimal]$weightedFromPrinted=0
foreach($outcome in $expectedOutcomes){
    Assert-Review (-not [string]::IsNullOrWhiteSpace($outcome.Id)) 'Outcome ID is missing.'
    Assert-Review (-not [string]::IsNullOrWhiteSpace($outcome.Name)) 'Outcome name is missing.'
    Assert-Review ($outcome.Probability -ge 0 -and $outcome.Probability -le 1) ($outcome.Id+' probability is invalid.')
    Assert-Review ($outcome.FairValue -ge 0) ($outcome.Id+' fair value is below zero.')
    if($outcome.Probability -ge [decimal]0.10){
        Assert-Review ((($outcome.Probability*[decimal]20) % 1) -eq 0) ($outcome.Id+' probability is not a 0.05 step.')
    } else {
        Assert-Review ((($outcome.Probability*[decimal]100) % 1) -eq 0) ($outcome.Id+' unlikely probability is finer than 0.01.')
    }
    $probabilitySum += $outcome.Probability
    $weightedFromPrinted += $outcome.Probability*$outcome.FairValue
}
Assert-Review ((Abs-Decimal ($probabilitySum-1)) -le [decimal]0.000000001) 'Probabilities do not sum to one.'
Assert-Review ((Round-2 $weightedFromPrinted) -eq [decimal]210.17) 'Printed outcome table does not produce $210.17.'
Assert-Review ((Round-2 $finalWeightedExact) -eq [decimal]210.17) 'Unrounded outcomes do not produce $210.17.'

$parsedJson=$finalJsonText | ConvertFrom-Json
Assert-Review ($parsedJson.Count -eq $expectedOutcomes.Count) 'JSON outcome count mismatch.'
for($index=0;$index -lt $parsedJson.Count;$index++){
    $propertyNames=@($parsedJson[$index].PSObject.Properties.Name)
    Assert-Review ($propertyNames.Count -eq 3) ('JSON object '+$index+' has the wrong field count.')
    Assert-Review ($propertyNames[0] -eq 'name' -and $propertyNames[1] -eq 'probability' -and $propertyNames[2] -eq 'fair_value') ('JSON object '+$index+' has the wrong fields or order.')
    Assert-Review ($parsedJson[$index].name -eq $expectedOutcomes[$index].Name) ('JSON name mismatch at '+$index+'.')
    Assert-Review ([decimal]$parsedJson[$index].probability -eq $expectedOutcomes[$index].Probability) ('JSON probability mismatch at '+$index+'.')
    Assert-Review ([decimal]$parsedJson[$index].fair_value -eq $expectedOutcomes[$index].FairValue) ('JSON fair value mismatch at '+$index+'.')
}

Write-Output 'KNOWN CHECK|100 / 1.10 / 1.10 = 82.64'
[decimal]$knownCheck=[decimal]100/[decimal]1.10/[decimal]1.10
Write-Output ('KNOWN RESULT|'+(F2 $knownCheck))
foreach($row in $reviewRows){
    Write-Output ($row.Id+'|earlier '+(F2 $row.Earlier)+'|recomputed '+(F2 $row.Recomputed)+
        '|explicit PV '+(F2 $row.PvExplicit)+'|terminal '+(F2 $row.TerminalValue)+
        '|PV terminal '+(F2 $row.PvTerminal)+'|difference '+(F2 $row.Difference))
}
Write-Output ('O5|unfloored '+(F2 $o5Unfloored)+'|floored 0.00')
Write-Output ('EFFECTS|R1 '+(F2 $r1Effect)+'|R2 +'+(F2 $r2Effect)+'|R3 '+(F2 $r3Effect))
Write-Output ('PROBABILITY SUM|'+(F6 $probabilitySum))
Write-Output ('WEIGHTED FROM PRINTED|'+(F2 $weightedFromPrinted))
Write-Output ('WEIGHTED FROM UNROUNDED|'+(F2 $finalWeightedExact))
Write-Output 'JSON|PARSES AND MATCHES EXACTLY'
Write-Output 'ALL REVIEW CHECKS PASSED'
