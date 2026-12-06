# FIS review-stage independent final check
# USD millions except per-share values. Rates and probabilities are decimals.
# Driver objects are loaded from the refute-stage transcription, but every
# cash flow, balance roll-forward, discount factor, terminal value and equity
# value below is recalculated by the separate Review-DCF engine.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$loadedOutput = . .\04-refute-fis-recompute.ps1

function R2([decimal]$x) { [decimal]::Round($x,2,[MidpointRounding]::AwayFromZero) }
function F2R([decimal]$x) { '{0:N2}' -f $x }
function AbsD([decimal]$x) { if ($x -lt 0) { -$x } else { $x } }

# Known-value decimal tests.
$decimalTest = (D '19.25') - (D '7.75')
if ($decimalTest -ne (D '11.50')) { throw 'Review decimal self-test failed.' }
$discountTest = D '1'
1..2 | ForEach-Object { $discountTest *= (D '1.10') }
if ($discountTest -ne (D '1.21')) { throw 'Review repeated-discount test failed.' }

# Recompute the filed TTM bridge again from the three filing columns.
$reviewTTM = [ordered]@{
    Revenue=(D '10677')+(D '10126')-(D '7865')
    NetIncome=(D '382')+(D '2954')-(D '-128')
    DA=(D '1883')+(D '1969')-(D '1415')
    Capex=(D '1174')+(D '1086')-(D '806')
    WorkingCapital=(D '510')+(D '821')-(D '330')
    NetBorrowing=(D '1080')+(D '7677')-(D '1004')
}
$reviewOwnerCash=$reviewTTM.NetIncome+$reviewTTM.DA-$reviewTTM.Capex-$reviewTTM.WorkingCapital+$reviewTTM.NetBorrowing

function Review-DCF {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [bool]$NoNetBorrowing=$false,
        [bool]$HoldP5Ratios=$false,
        [bool]$HoldP5TerminalWC=$false
    )
    $segmentBank=$Outcome.Bank
    $segmentCM=$Outcome.CM
    $segmentCorp=$Outcome.Corp
    $recurring=$Outcome.Rec
    $debtBalance=$openingDebt
    $investedCapital=$openingIC
    $workingCapitalBalance=$openingWC
    $discountFactor=D '1'
    $explicitPV=D '0'
    $schedule=@()
    $financingShare=if ($NoNetBorrowing -or $Outcome.Restructure -gt 0) { D '0' } else { $L }

    for ($periodIndex=0; $periodIndex -lt 10; $periodIndex++) {
        $period=$periodIndex+1
        $operating=-not ($Outcome.Restructure -gt 0 -and $period -ge $Outcome.Restructure)
        if ($periodIndex -gt 0) {
            $segmentBank *= (D '1')+$Outcome.BankG[$periodIndex]
            $segmentCM *= (D '1')+$Outcome.CMG[$periodIndex]
            $segmentCorp *= (D '1')+$Outcome.CorpG[$periodIndex]
            $recurring *= (D '1')+$Outcome.RecG[$periodIndex]
        }
        if (-not $operating) {
            $segmentBank=D '0'; $segmentCM=D '0'; $segmentCorp=D '0'; $recurring=D '0'
        }
        $ratioIndex=if ($HoldP5Ratios -and $periodIndex -gt 4) { 4 } else { $periodIndex }
        $revenue=$segmentBank+$segmentCM+$segmentCorp
        $ebitda=$revenue*$Outcome.Margin[$ratioIndex]
        $depreciation=$revenue*$Outcome.DA[$ratioIndex]
        $operatingIncome=$ebitda-$depreciation
        $openingDebtForPeriod=$debtBalance
        $interest=if ($operating) { $openingDebtForPeriod*$Outcome.Interest[$periodIndex] } else { D '0' }
        $pretax=$operatingIncome-$interest
        $tax=if ($pretax -gt 0) { $pretax*$Outcome.Tax[$periodIndex] } else { D '0' }
        $netIncome=$pretax-$tax
        $capex=$revenue*$Outcome.Capex[$ratioIndex]
        $workingCapitalInvestment=$revenue*$Outcome.WC[$ratioIndex]
        $other=if ($operating) { $Outcome.Other[$periodIndex] } else { D '0' }
        $saleReceipt=D '0'
        if ($operating -and $Outcome.SalePeriod -eq $period) {
            $saleReceipt=$segmentCM*(D '0.52')*$Outcome.SaleMultiple*$Outcome.SaleNet
        }
        $netInvestment=$capex-$depreciation+$workingCapitalInvestment+$other-$saleReceipt
        $netBorrowing=if ($operating) { $financingShare*$netInvestment } else { D '0' }
        $ownerCash=if ($operating) {
            $netIncome+$depreciation-$capex-$workingCapitalInvestment-$other+$saleReceipt+$netBorrowing
        } else { D '0' }

        if ($operating) {
            $workingCapitalBalance += $workingCapitalInvestment
            $investedCapital += $netInvestment
            $debtBalance += $netBorrowing
        } else {
            $workingCapitalBalance=D '0'; $investedCapital=D '0'; $debtBalance=D '0'
        }
        $longLived=$investedCapital-$workingCapitalBalance
        $commonOperatingCapital=$investedCapital-$debtBalance
        $balanceError1=AbsD (($workingCapitalBalance+$longLived)-$investedCapital)
        $balanceError2=AbsD (($debtBalance+$commonOperatingCapital)-$investedCapital)
        if ($balanceError1 -ne 0 -or $balanceError2 -ne 0) { throw "Balance sheet failed for $($Outcome.Id) P$period" }

        $discountFactor *= (D '1')+$Rate
        $presentValue=$ownerCash/$discountFactor
        $explicitPV += $presentValue
        $nopat=$operatingIncome*((D '1')-$Outcome.Tax[$periodIndex])
        $schedule += [pscustomobject]@{
            Period=$period; End=$periodEnds[$periodIndex]; Revenue=$revenue; Recurring=$recurring
            EBITDA=$ebitda; DA=$depreciation; OperatingIncome=$operatingIncome
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; Capex=$capex
            WCInvestment=$workingCapitalInvestment; Other=$other; SaleReceipt=$saleReceipt
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            Debt=$debtBalance; InvestedCapital=$investedCapital; NOPAT=$nopat
            DiscountFactor=$discountFactor; PV=$presentValue
        }
    }

    $terminal=$null
    $terminalPV=D '0'
    if ($Outcome.Restructure -eq 0) {
        $last=$schedule[9]
        $terminalRatioIndex=if ($HoldP5Ratios) { 4 } else { 9 }
        $terminalRevenue=$last.Revenue*((D '1')+$Outcome.G)
        $terminalEbitda=$terminalRevenue*$Outcome.Margin[$terminalRatioIndex]
        $terminalDA=$terminalRevenue*$Outcome.DA[$terminalRatioIndex]
        $terminalOperatingIncome=$terminalEbitda-$terminalDA
        $terminalInterest=$last.Debt*$Outcome.Interest[9]
        $terminalPretax=$terminalOperatingIncome-$terminalInterest
        $terminalTax=if ($terminalPretax -gt 0) { $terminalPretax*$Outcome.Tax[9] } else { D '0' }
        $terminalNI=$terminalPretax-$terminalTax
        $terminalCapex=$terminalRevenue*$Outcome.Capex[$terminalRatioIndex]
        $terminalWC=if ($HoldP5Ratios -and $HoldP5TerminalWC) {
            $terminalRevenue*$Outcome.WC[4]
        } else {
            $workingCapitalBalance*$Outcome.G
        }
        $terminalOther=$terminalRevenue*$Outcome.TermOther
        $terminalNetInvestment=$terminalCapex-$terminalDA+$terminalWC+$terminalOther
        $terminalNetBorrowing=$financingShare*$terminalNetInvestment
        $terminalOwnerCash=$terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalNetBorrowing
        $terminalValue=$terminalOwnerCash/($Rate-$Outcome.G)
        $terminalPV=$terminalValue/$last.DiscountFactor
        $terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; NI=$terminalNI; DA=$terminalDA; Capex=$terminalCapex
            WCInvestment=$terminalWC; Other=$terminalOther; NetBorrowing=$terminalNetBorrowing
            OwnerCash=$terminalOwnerCash; Value=$terminalValue; PV=$terminalPV
        }
    }
    $excess=if ($Outcome.AddCash) { $excessAssets } else { D '0' }
    $unfloored=$explicitPV+$terminalPV+$excess
    $equity=if ($unfloored -gt 0) { $unfloored } else { D '0' }
    [pscustomobject]@{
        Id=$Outcome.Id; Schedule=$schedule; Terminal=$terminal; ExplicitPV=$explicitPV
        TerminalPV=$terminalPV; ExcessAssets=$excess; Unfloored=$unfloored
        FairValue=$equity/$shares
    }
}

# Separate final recomputation at the old and corrected rates.
$reviewOld=@{}
$reviewFinal=@{}
$reviewNoNBOld=@{}
$reviewP5Loose=@{}
$reviewP5Strict=@{}
foreach ($outcome in $outcomes) {
    $reviewOld[$outcome.Id]=Review-DCF $outcome $oldRate
    $reviewFinal[$outcome.Id]=Review-DCF $outcome $newRate
    $reviewNoNBOld[$outcome.Id]=Review-DCF $outcome $oldRate $true
    if ($outcome.Restructure -eq 0) {
        $reviewP5Loose[$outcome.Id]=Review-DCF $outcome $oldRate $false $true $false
        $reviewP5Strict[$outcome.Id]=Review-DCF $outcome $oldRate $false $true $true
    }
}

# Check the separate recomputation against Refute to much better than a cent.
foreach ($outcome in $outcomes) {
    $difference=AbsD ($reviewFinal[$outcome.Id].FairValue-$new[$outcome.Id].Value)
    if ($difference -gt (D '0.000000001')) { throw "Independent value mismatch for $($outcome.Id): $difference" }
}

# Probability, table and weighted-value checks.
$probabilityCheck=D '0'
$weightedFull=D '0'
$weightedRoundedTable=D '0'
foreach ($outcome in $outcomes) {
    $probabilityCheck += $outcome.Probability
    $weightedFull += $outcome.Probability*$reviewFinal[$outcome.Id].FairValue
    $weightedRoundedTable += $outcome.Probability*(R2 $reviewFinal[$outcome.Id].FairValue)
}
if ((AbsD ($probabilityCheck-(D '1'))) -gt (D '0.000000001')) { throw 'Probability check failed.' }
if ((R2 $weightedFull) -ne (D '63.18')) { throw 'Full-precision weighted value check failed.' }
if ((R2 $weightedRoundedTable) -ne (D '63.18')) { throw 'Rounded-table weighted value check failed.' }

# Final outcome descriptions and JSON validation.
$descriptions=@{
    O1='FIS realizes its Issuer cost and revenue synergies and sustains at least 4% recurring growth without later client erosion or capital restructuring.'
    O2='Long contracts and switching costs retain clients, but recurring growth and margins remain modest and no other outcome test is met.'
    O3='A qualifying sale, merger or spin removes at least 15% of valuation-date pro forma revenue from consolidated FIS and consideration is delivered to common holders.'
    O4='Persistent deconversion, competitive replacement, consolidation, insourcing or implementation failure leaves recurring revenue below its prior peak through period 10.'
    O5='A payment default, distressed exchange, supervised restructuring, bankruptcy or liquidation impairs the common equity claim.'
}
$jsonObjects=@()
foreach ($outcome in $outcomes) {
    $jsonObjects += [pscustomobject][ordered]@{
        id=$outcome.Id
        name=$outcome.Name
        description=$descriptions[$outcome.Id]
        probability=$outcome.Probability
        fair_value=(R2 $reviewFinal[$outcome.Id].FairValue)
    }
}
$jsonText=$jsonObjects | ConvertTo-Json -Depth 4
$parsed=$jsonText | ConvertFrom-Json
if ($parsed.Count -ne $outcomes.Count) { throw 'JSON object count mismatch.' }
if (($parsed.id | Sort-Object -Unique).Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
foreach ($outcome in $outcomes) {
    $item=$parsed | Where-Object id -eq $outcome.Id
    if ($null -eq $item) { throw "JSON missing $($outcome.Id)" }
    if ($item.name -ne $outcome.Name) { throw "JSON name mismatch for $($outcome.Id)" }
    if ($item.probability -is [string] -or $item.fair_value -is [string]) { throw "JSON numeric type failure for $($outcome.Id)" }
    if ([decimal]$item.probability -ne $outcome.Probability) { throw "JSON probability mismatch for $($outcome.Id)" }
    if ([decimal]$item.fair_value -ne (R2 $reviewFinal[$outcome.Id].FairValue)) { throw "JSON value mismatch for $($outcome.Id)" }
}

# Change-log coverage checks for applied findings and Compare's no-change result.
$refuteReport=Get-Content ..\04-refute.md -Raw
foreach ($id in 'O1','O2','O3','O4','O5') {
    if ($refuteReport -notmatch [regex]::Escape("| R1 | $id |")) { throw "R1 change log missing $id" }
}
foreach ($required in '| R2 | O1 |','| R3 | O3 |','| R4 | O1–O5 |','| R5 | O1–O4 |','| R6 | O1–O5 |') {
    if ($refuteReport -notmatch [regex]::Escape($required)) { throw "Applied finding missing from change log: $required" }
}
$compareReport=Get-Content ..\05-compare.md -Raw
if ($compareReport -notmatch 'No outside discrepancy was adopted') { throw 'Compare no-change statement missing.' }

# Partition-path checks after R2 and R3.
$o1Final=$reviewFinal.O1
$o3Final=$reviewFinal.O3
$o4Final=$reviewFinal.O4
$o1Synergy=($outcomes[0].CostSyn[3] -ge (D '125')) -and ($outcomes[0].RevSyn[3] -ge (D '45'))
$o1Growth=(($outcomes[0].RecG[1] -ge (D '0.04')) -and ($outcomes[0].RecG[2] -ge (D '0.04')))
$o1P4Leverage=$o1Final.Schedule[3].Debt/$o1Final.Schedule[3].EBITDA
$o3RemovedShare=($o3Final.Schedule[1].SaleReceipt/($outcomes[2].SaleMultiple*$outcomes[2].SaleNet))/(D '0.52')/(D '13197')
$o4ThreePeriod=$o4Final.Schedule[2].Recurring -le $o4Final.Schedule[0].Recurring
$o4P10BelowPeak=$o4Final.Schedule[9].Recurring -lt ($o4Final.Schedule | Measure-Object Recurring -Maximum).Maximum
if (-not $o1Synergy -or -not $o1Growth) { throw 'O1 representative path fails corrected classifier.' }
if ($o3RemovedShare -lt (D '0.15')) { throw 'O3 representative path fails corrected separation classifier.' }
if (-not $o4ThreePeriod -or -not $o4P10BelowPeak) { throw 'O4 representative path fails erosion classifier.' }
$partitionOrder=@('O5','O3','O4','O1','O2')
if (($partitionOrder | Sort-Object -Unique).Count -ne 5 -or $partitionOrder[-1] -ne 'O2') { throw 'Partition priority/residual check failed.' }

Write-Output ("Decimal tests: 19.25 - 7.75 = {0}; 1.10^2 = {1}" -f (F2R $decimalTest),(F2R $discountTest))
Write-Output ("TTM: revenue {0:N0}; NI {1:N0}; D&A {2:N0}; capex {3:N0}; WC {4:N0}; net borrowing {5:N0}; owner cash {6:N0}" -f $reviewTTM.Revenue,$reviewTTM.NetIncome,$reviewTTM.DA,$reviewTTM.Capex,$reviewTTM.WorkingCapital,$reviewTTM.NetBorrowing,$reviewOwnerCash)
Write-Output ("Probability sum {0:N12}; weighted full precision {1:N8}; weighted from rounded table {2:N8}" -f $probabilityCheck,$weightedFull,$weightedRoundedTable)
Write-Output '|ID|Old value|Earlier corrected value|Review recomputation|Rate effect|Explicit PV|Terminal PV|Excess assets|Unfloored equity|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    $r=$reviewFinal[$outcome.Id]
    Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5:N2}|{6:N2}|{7:N2}|{8:N2}|' -f $outcome.Id,(F2R $reviewOld[$outcome.Id].FairValue),(F2R $new[$outcome.Id].Value),(F2R $r.FairValue),(F2R ($r.FairValue-$reviewOld[$outcome.Id].FairValue)),$r.ExplicitPV,$r.TerminalPV,$r.ExcessAssets,$r.Unfloored)
}
Write-Output '|ID|P|End|Owner cash|Discount factor|PV|'
Write-Output '|---|---:|---|---:|---:|---:|'
foreach ($outcome in $outcomes) {
    foreach ($row in $reviewFinal[$outcome.Id].Schedule) {
        Write-Output ('|{0}|{1}|{2:yyyy-MM-dd}|{3:N2}|{4:N8}|{5:N2}|' -f $outcome.Id,$row.Period,$row.End,$row.OwnerCash,$row.DiscountFactor,$row.PV)
    }
}
Write-Output '|ID|Terminal revenue|NI|D&A|Capex|WC investment|Other|Net borrowing|Owner cash|Terminal PV|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($outcome in $outcomes | Where-Object Restructure -eq 0) {
    $t=$reviewFinal[$outcome.Id].Terminal
    Write-Output ('|{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}|{5:N2}|{6:N2}|{7:N2}|{8:N2}|{9:N2}|' -f $outcome.Id,$t.Revenue,$t.NI,$t.DA,$t.Capex,$t.WCInvestment,$t.Other,$t.NetBorrowing,$t.OwnerCash,$t.PV)
}
Write-Output '|Finding|Independent reproduction|'
Write-Output '|---|---|'
Write-Output ("|R1|9.29% to 9.39%; O1 {0}, O2 {1}, O3 {2}, O4 {3}, O5 {4}; weighted {5}|" -f (F2R ($reviewFinal.O1.FairValue-$reviewOld.O1.FairValue)),(F2R ($reviewFinal.O2.FairValue-$reviewOld.O2.FairValue)),(F2R ($reviewFinal.O3.FairValue-$reviewOld.O3.FairValue)),(F2R ($reviewFinal.O4.FairValue-$reviewOld.O4.FairValue)),(F2R ($reviewFinal.O5.FairValue-$reviewOld.O5.FairValue)),(F2R ($weightedFull-($outcomes | ForEach-Object -Begin {$w=D '0'} -Process {$w += $_.Probability*$reviewOld[$_.Id].FairValue} -End {$w}))))
$reportedNoNB=@{O1=(D '83.68');O2=(D '65.76');O3=(D '78.75');O4=(D '20.45');O5=(D '0')}
Write-Output ("|R4|Old-rate full no-NB effects vs prior sensitivity: O1 {0}, O2 {1}, O3 {2}, O4 {3}, O5 {4}|" -f (F2R ($reviewNoNBOld.O1.FairValue-$reportedNoNB.O1)),(F2R ($reviewNoNBOld.O2.FairValue-$reportedNoNB.O2)),(F2R ($reviewNoNBOld.O3.FairValue-$reportedNoNB.O3)),(F2R ($reviewNoNBOld.O4.FairValue-$reportedNoNB.O4)),(F2R ($reviewNoNBOld.O5.FairValue-$reportedNoNB.O5)))
Write-Output ("|R5|Old-rate strict P5 effects vs loose terminal WC: O1 {0}, O2 {1}, O3 {2}, O4 {3}|" -f (F2R ($reviewP5Strict.O1.FairValue-$reviewP5Loose.O1.FairValue)),(F2R ($reviewP5Strict.O2.FairValue-$reviewP5Loose.O2.FairValue)),(F2R ($reviewP5Strict.O3.FairValue-$reviewP5Loose.O3.FairValue)),(F2R ($reviewP5Strict.O4.FairValue-$reviewP5Loose.O4.FairValue)))
Write-Output ("Partition checks: O1 synergy={0}, growth={1}, P4 leverage={2:N4}x (observed, not classifier); O3 removed share={3:P6}; O4 three-period={4}, P10 below peak={5}; priority={6}" -f $o1Synergy,$o1Growth,$o1P4Leverage,$o3RemovedShare,$o4ThreePeriod,$o4P10BelowPeak,($partitionOrder -join '>'))
Write-Output 'JSON parsed, IDs unique, numeric fields valid, and table match: True'
Write-Output $jsonText
