param([switch]$WriteTables)
$ErrorActionPreference='Stop'
# Load the prior model's frozen drivers and opening reconciliation without rewriting its files.
. (Join-Path $PSScriptRoot '02-model-dcf.ps1') | Out-Null

$Corrected = @{
    SecuritiesGainTax=.211
    # Additional prior-accident-year reserves are established when recognized, then paid.
    CasualtyRecognized=@(0.,3.,2.5,1.5,0.,0.,0.,0.,0.,0.)
    CasualtyPaid=@(0.,.6,.95,1.8,2.,1.25,.4,0.,0.,0.)
    Cushion=@(0.,4.,9.,13.,15.,13.,11.,9.,7.,5.)
    PrimaryExit=@(0.,.04,.08,.12,.12,.12,.11,.10,.09,.08)
    TreatyExit=@(0.,.05,.11,.16,.16,.16,.15,.14,.13,.12)
    PrimaryLoss=@(0.,.02,.035,.04,.033,.026,.021,.017,.014,.012)
    TreatyLoss=@(0.,.026,.046,.05,.044,.035,.028,.023,.018,.014)
    # Consensus only. Undervaluable annual estimate table, retrieved December 21 2026.
    ConsensusRevenue=@(419.52,421.33,432.89); ConsensusNI=@(48.88,49.25,50.94)
    Days=@(365,365,366); DecemberStub=10
}
$capitalGainTaxChange=($Model.TaxOnGain-$Corrected.SecuritiesGainTax)*($Model.Listed-$Model.ListedCost)
$newExcess=$excess+$capitalGainTaxChange
$distress=Get-Recovery $r
$initialValues=@{}
foreach ($result in $resultRows) { $initialValues[$result.Id]=$result.Base }

function Get-AuditOperations([string]$Scenario,[bool]$AdjustGeico) {
    $driverCase=if ($Scenario -eq 'I') { 'A' } else { $Scenario }
    foreach ($projection in @(Get-Operations $driverCase)) {
        $idx=$projection.Year-1
        foreach ($business in $projection.Rows) {
            if ($AdjustGeico -and $business.Segment -eq 'GEICO') {
                # The source underwriting expense rate already includes allocated depreciation.
                $business.Fixed-=$business.DA
                $business.Ebit+=$business.DA
            }
            if ($Scenario -ne 'I') { continue }
            if ($business.Segment -notin @('Primary','BHRG')) { continue }
            $premiumLoss=if ($business.Segment -eq 'Primary') { $Corrected.PrimaryExit[$idx] } else { $Corrected.TreatyExit[$idx] }
            $higherLoss=if ($business.Segment -eq 'Primary') { $Corrected.PrimaryLoss[$idx] } else { $Corrected.TreatyLoss[$idx] }
            $premiumRetained=1-$premiumLoss
            $business.Revenue*=$premiumRetained
            $business.Direct=$business.Direct*$premiumRetained+$business.Revenue*$higherLoss
            $business.Fixed*=(1-.85*$premiumLoss)
            $business.DA*=$premiumRetained
            $business.Capex*=$premiumRetained
            $business.Ebit=$business.Revenue-$business.Direct-$business.Fixed-$business.DA
        }
        $projection.Sales=($projection.Rows.Revenue|Measure-Object -Sum).Sum
        $projection.EBIT=($projection.Rows.Ebit|Measure-Object -Sum).Sum
        $projection.DA=($projection.Rows.DA|Measure-Object -Sum).Sum
        $projection.Capex=($projection.Rows.Capex|Measure-Object -Sum).Sum
        $projection.Primary=($projection.Rows | Where-Object Segment -eq Primary).Revenue
        $projection.Reinsurance=($projection.Rows | Where-Object Segment -eq BHRG).Revenue
        $projection
    }
}

function Price-AuditCase([string]$Scenario,[object[]]$Forecast,[double]$Discount,[double]$ReturnOnCapital,
        [double]$FinancialAssets,[string]$Method='Base',[int]$PeakAt=0) {
    $debt=$openDebt
    $productive=$productiveOpen
    $trade=$tradeOpen
    $payables=$tradePayOpen
    $otherLiab=$opLiabOther
    $float=$Model.Float
    $offset=$insuranceOffset
    $surplus=$Model.RetainedSurplus
    $operatingCash=$Model.MinimumCash
    $operatingNetAssets=$productive+$trade+$opAssetOther+$surplus+$operatingCash-$payables-$otherLiab
    $minority=$Model.Minority
    $common=$operatingNetAssets-$debt-$minority
    $prevRevenue=($Definitions.Opening |Measure-Object -Sum).Sum
    $pvCash=0.
    $peakMetrics=$null
    $stressReserve=0.
    $annual=[System.Collections.Generic.List[object]]::new()
    foreach ($period in $Forecast) {
        $n=$period.Year
        $j=$n-1
        $fraction=$j/9.
        $growthIndex=[math]::Pow(1+$g,$j)
        $revenue=$period.Sales
        $retainedIncome=($float+$surplus)*($Model.RetainedYieldOpen+($Model.RetainedYieldMature-$Model.RetainedYieldOpen)*$fraction)
        $interestRate=$Model.InterestOpen+($Model.InterestMature-$Model.InterestOpen)*$fraction
        $credits=$Model.OpeningCredits+($Model.ClosingCredits-$Model.OpeningCredits)*$fraction
        if ($Scenario -eq 'C') { $credits+=.07*[math]::Min($j,5) }
        if ($Scenario -eq 'E' -and $n -in 2..6) { $interestRate+=.0025 }
        $interest=$debt*$interestRate
        $wildfire=if ($Scenario -eq 'E') { $Model.Wildfire[$j] } else { 0. }
        $reserveAdd=if ($Scenario -eq 'I') { $Corrected.CasualtyRecognized[$j] } else { 0. }
        $reservePay=if ($Scenario -eq 'I') { $Corrected.CasualtyPaid[$j] } else { 0. }
        $changeInReserve=$reserveAdd-$reservePay
        $stressReserve+=$changeInReserve
        if ($stressReserve -lt -1e-9) { throw 'Casualty cash settlement exceeds the reserve' }
        $extraCushion=if ($Scenario -eq 'I') { $Corrected.Cushion[$j] } else { 0. }
        $ebit=$period.EBIT+$retainedIncome+$Model.Corporate*$growthIndex-$wildfire-$reserveAdd
        $capex=$period.Capex
        $depreciation=$period.DA
        $wc=$period.WC
        if ($Method -eq 'Peak' -and $n -eq $PeakAt) {
            $peakMetrics=@(($ebit/$revenue),($capex/$revenue),($depreciation/$revenue),($wc/$revenue))
        }
        if ($null -ne $peakMetrics) {
            $ebit=$peakMetrics[0]*$revenue
            $capex=$peakMetrics[1]*$revenue
            $depreciation=$peakMetrics[2]*$revenue
            $wc=$peakMetrics[3]*$revenue
        }
        $tax=($ebit-$interest)*$Model.BookTax-$credits
        $ni=$ebit-$interest-$tax-$Model.MinorityEarnings*$growthIndex
        $nextFloat=[math]::Max(130.,$Model.Float+.44*($period.GEICO-45.612)+1.45*($period.Primary-18.566)+2.8*($period.Reinsurance-25.797)-.5*$n)
        $nextSurplus=$Model.RetainedSurplus+.79*($period.GEICO+$period.Primary+$period.Reinsurance-89.975)+$extraCushion
        $nextCash=$Model.MinimumCash*[math]::Pow(1+$g,$n)
        $otherCash=$period.Other+($nextSurplus-$surplus)+($nextCash-$operatingCash)+$Model.CashClaimsAlreadyAccrued[$j]-$changeInReserve
        $transfer=if ($n -eq 1) { $Model.WashingtonNetCash } else { 0. }
        $otherCash-=$transfer
        $netInvestment=$capex-$depreciation+$wc+$otherCash
        $debtShare=$L
        if ($Scenario -eq 'B' -and $Model.BSpend[$j] -gt 0) { $debtShare-=.035 }
        if ($Scenario -eq 'E' -and $n -in 2..5) { $debtShare*=.65 }
        if ($Scenario -eq 'G' -and $n -eq 2) { $debtShare=.12 }
        $newDebt=if ($Method -eq 'NoBorrow') { 0. } else { $debtShare*$netInvestment }
        $cashFlow=$ni-$netInvestment+$newDebt
        $pvCash+=$cashFlow/[math]::Pow(1+$Discount,$n)
        $debt+=$newDebt
        $common+=$ni-$cashFlow

        $customerPay=if ($Scenario -eq 'C') { $Model.EnergyExtraCapex[$j]*$Model.EnergyEarlyCustomerFundingFraction } else { 0. }
        $acquiredWC=0.
        if ($n -gt 1 -and $Scenario -in @('B','G')) {
            $dealSales=if ($Scenario -eq 'B') { $Model.BSales } else { $Model.GSales }
            $dealSpend=if ($Scenario -eq 'B') { $Model.BSpend } else { $Model.GSpend }
            if ($dealSpend[$j] -ne 0) { $acquiredWC=.18*($dealSales[$j]-$dealSales[$j-1]) }
        }
        $productive+=$capex-$depreciation+$period.Other-$transfer+$customerPay-$acquiredWC
        $payableIncrease=.088*($revenue-$prevRevenue)
        $trade+=$wc+$acquiredWC+$payableIncrease
        $payables+=$payableIncrease
        $otherLiab+=$customerPay-$Model.CashClaimsAlreadyAccrued[$j]+$changeInReserve
        $offset*=$nextFloat/$float
        $float=$nextFloat
        $surplus=$nextSurplus
        $operatingCash=$nextCash
        $assets=$productive+$trade+$opAssetOther+$float+$surplus+$operatingCash+$offset
        $liabilities=$float+$offset+$payables+$otherLiab
        $residual=$assets-$liabilities-$debt-$common-$minority
        if ([math]::Abs($residual) -gt .000001) { throw "Balance check failed for $Scenario year $n" }
        $annual.Add([pscustomobject]@{ Id=$Scenario; P=$n; Revenue=$revenue; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest
            Tax=$tax; NI=$ni; Capex=$capex; DA=$depreciation; WC=$wc; Other=$otherCash; NetInvestment=$netInvestment; NewDebt=$newDebt
            OCF=$cashFlow; Assets=$assets; OpLiab=$liabilities; Debt=$debt; Common=$common; Minority=$minority; Check=$residual
            GrossClaimReserve=$stressReserve; Float=$float; Surplus=$surplus; ClaimsAccrued=$reserveAdd; ClaimsPaid=$reservePay })
        $prevRevenue=$revenue
    }
    if ($Scenario -eq 'I' -and [math]::Abs($stressReserve) -gt .000001) { throw 'Incremental reserve is not fully settled' }
    $terminalNOPAT=($ebit*(1-$Model.BookTax)+$credits)*(1+$g)
    $terminalNI=$terminalNOPAT-$debt*$interestRate*(1-$Model.BookTax)-$Model.MinorityEarnings*[math]::Pow(1+$g,10)
    $terminalNetInvestment=$terminalNOPAT*$g/$ReturnOnCapital
    $terminalDebt=if ($Method -eq 'NoBorrow') { 0. } else { $L*$terminalNetInvestment }
    $terminalCash=$terminalNI-$terminalNetInvestment+$terminalDebt
    $pvTerminal=$terminalCash/($Discount-$g)/[math]::Pow(1+$Discount,10)
    [pscustomobject]@{Id=$Scenario; Annual=$annual; Value=($pvCash+$pvTerminal+$FinancialAssets)/$shares; PVAnnual=$pvCash; PVTV=$pvTerminal
        TermRevenue=$revenue*(1+$g); TermNOPAT=$terminalNOPAT; TermNI=$terminalNI; TermInvestment=$terminalNetInvestment
        TermDebt=$terminalDebt; TermOCF=$terminalCash; Peak=($annual | Sort-Object @{Expression='Margin';Descending=$true},P | Select-Object -First 1).P }
}

function Format-Value([double]$Number) { $Number.ToString('F2',[cultureinfo]::InvariantCulture) }

$values=[System.Collections.Generic.List[object]]::new()
$changeRows=[System.Collections.Generic.List[object]]::new()
$caseValues=[System.Collections.Generic.List[object]]::new()
foreach ($outcome in @($Outcomes)+@(@{Id='I';Name='Casualty Reserve Reset';Probability=.05;P5=425.;P10=500.})) {
    $id=$outcome.Id
    $newProbability=if ($id -eq 'A') { .30 } else { $outcome.Probability }
    if ($id -eq 'H') {
        $values.Add([pscustomobject]@{Id=$id;Name=$outcome.Name;Probability=$newProbability;Value=0.; Minus100=0.; Plus100=0.; NoBorrow=0.; Peak=0.; PeakPeriod=0})
        continue
    }
    $adjustedForecast=@(Get-AuditOperations $id $true)
    $correctedValue=Price-AuditCase $id $adjustedForecast $r $r $newExcess
    $caseValues.Add($correctedValue)
    $values.Add([pscustomobject]@{Id=$id;Name=$outcome.Name;Probability=$newProbability;Value=[math]::Round($correctedValue.Value,2)
        Minus100=(Price-AuditCase $id $adjustedForecast ($r-.01) ($r-.01) $newExcess).Value
        Plus100=(Price-AuditCase $id $adjustedForecast ($r+.01) ($r+.01) $newExcess).Value
        NoBorrow=(Price-AuditCase $id $adjustedForecast $r $r $newExcess NoBorrow).Value
        Peak=(Price-AuditCase $id $adjustedForecast $r $r $newExcess Peak $correctedValue.Peak).Value
        PeakPeriod=$correctedValue.Peak })
    if ($id -eq 'I') {
        $changeRows.Add([pscustomobject]@{Finding='F4';Id=$id;BeforeProbability=0.;AfterProbability=.05;Before=$null;After=$correctedValue.Value;Weighted=.05*$correctedValue.Value})
        continue
    }
    $priorForecast=@(Get-AuditOperations $id $false)
    $sameModel=Price-AuditCase $id $priorForecast $r $Model.MoatReturn $excess
    if ([math]::Abs($sameModel.Value-$initialValues[$id]) -gt 1e-8) { throw "Historical formula does not reconcile for $id" }
    $afterF1=$sameModel.Value+$capitalGainTaxChange/$shares
    $afterF2=(Price-AuditCase $id $priorForecast $r $r $newExcess).Value
    $before=$sameModel.Value
    foreach ($change in @(@('F1',$afterF1),@('F2',$afterF2),@('F3',$correctedValue.Value))) {
        $changeRows.Add([pscustomobject]@{Finding=$change[0];Id=$id;BeforeProbability=$outcome.Probability;AfterProbability=$outcome.Probability
            Before=$before;After=$change[1];Weighted=($change[1]-$before)*$outcome.Probability})
        $before=$change[1]
    }
    if ($id -eq 'A') {
        $changeRows.Add([pscustomobject]@{Finding='F4';Id=$id;BeforeProbability=$outcome.Probability;AfterProbability=$newProbability
            Before=$correctedValue.Value;After=$correctedValue.Value;Weighted=($newProbability-$outcome.Probability)*$correctedValue.Value})
    }
}

$byFinding=@($changeRows | Group-Object Finding | Sort-Object Name | ForEach-Object {
    [pscustomobject]@{Id=$_.Name;Weighted=($_.Group.Weighted|Measure-Object -Sum).Sum}
})
$totalWeight=[decimal]0
$weightedFromPrinted=[decimal]0
foreach ($row in $values) {
    $totalWeight+=[decimal]$row.Probability
    $weightedFromPrinted+=[decimal]$row.Probability*[decimal]$row.Value
}
if ($totalWeight -ne 1) { throw 'Weights fail to sum to one' }
$weightedPrinted=[math]::Round($weightedFromPrinted,2)
$weightedBridge=[math]::Round($weighted+($byFinding.Weighted|Measure-Object -Sum).Sum,2)
if ($weightedBridge -ne $weightedPrinted) { throw "Printed weighted value $weightedPrinted differs from bridge $weightedBridge" }

# Probe the largest unresolved balance-sheet judgment without changing the chosen assumptions.
$testedRetention=50.
$savedSurplus=$Model.RetainedSurplus
$savedLeverage=$L
$Model.RetainedSurplus+=$testedRetention
$L=$finDebt/($investedSep+$testedRetention)
$retentionTest=Price-AuditCase 'A' @(Get-AuditOperations 'A' $true) $r $r ($newExcess-$testedRetention)
$Model.RetainedSurplus=$savedSurplus
$L=$savedLeverage
$retentionDelta=$retentionTest.Value-($caseValues|Where-Object Id -eq 'A').Value
$testSummary=[pscustomobject]@{
    AdditionalInsuranceCapital=$testedRetention; BaseAWithExtraRetention=$retentionTest.Value; ChangePerShare=$retentionDelta
}

$compare=@(foreach ($p in 1..2) {
    $fractionPrev=$Corrected.DecemberStub/$Corrected.Days[$p-1]
    $fractionCurrent=($Corrected.Days[$p]-$Corrected.DecemberStub)/$Corrected.Days[$p]
    $consRev=$Corrected.DecemberStub*$Corrected.ConsensusRevenue[$p-1]/$Corrected.Days[$p-1]+$fractionCurrent*$Corrected.ConsensusRevenue[$p]
    $consNI=$fractionPrev*$Corrected.ConsensusNI[$p-1]+$fractionCurrent*$Corrected.ConsensusNI[$p]
    $aRow=($caseValues | Where-Object Id -eq 'A').Annual[$p-1]
    # H is an estate valuation at P4. Use pre-event A operations in the earnings diagnostic only.
    $expectRev=.01*$aRow.Revenue
    $expectNI=.01*$aRow.NI
    foreach ($goingConcern in $caseValues) {
        $w=($values | Where-Object Id -eq $goingConcern.Id).Probability
        $expectRev+=$w*$goingConcern.Annual[$p-1].Revenue
        $expectNI+=$w*$goingConcern.Annual[$p-1].NI
    }
    [pscustomobject]@{P=$p;Series='Consensus rebased'; Revenue=$consRev; NetIncome=$consNI; EPS=$consNI/$shares}
    [pscustomobject]@{P=$p;Series='Weighted forecast'; Revenue=$expectRev; NetIncome=$expectNI; EPS=$expectNI/$shares}
    [pscustomobject]@{P=$p;Series='A Disciplined Compounding'; Revenue=$aRow.Revenue; NetIncome=$aRow.NI; EPS=$aRow.NI/$shares}
})

$values | Format-Table
$byFinding | Format-Table
$compare | Format-Table
"Weighted fair value from displayed rows: $(Format-Value $weightedPrinted)"
"Excess assets: $(Format-Value $newExcess)"
$testSummary | Format-List
$terminal=@($caseValues | Select-Object Id,TermRevenue,TermNOPAT,TermNI,TermInvestment,TermDebt,TermOCF,PVAnnual,PVTV)
$terminal | Format-Table

if ($WriteTables) {
    $values | Export-Csv (Join-Path $PSScriptRoot '03-refute-outcomes.csv') -NoTypeInformation
    $changeRows | Sort-Object Finding,Id | Export-Csv (Join-Path $PSScriptRoot '03-refute-change-log.csv') -NoTypeInformation
    $byFinding | Export-Csv (Join-Path $PSScriptRoot '03-refute-effects.csv') -NoTypeInformation
    $compare | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $caseValues | ForEach-Object { $_.Annual } | Export-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
    $terminal | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
    $testSummary | Export-Csv (Join-Path $PSScriptRoot '03-refute-capital-test.csv') -NoTypeInformation
    $jsonLines=@(
        '['
        for ($k=0;$k -lt $values.Count;$k++) {
            $row=$values[$k]
            $nameJson=ConvertTo-Json -InputObject $row.Name -Compress
            $pText=$row.Probability.ToString('0.00',[cultureinfo]::InvariantCulture)
            $entry='  {"name": '+$nameJson+', "probability": '+$pText+', "fair_value": '+(Format-Value $row.Value)+'}'
            if ($k -lt $values.Count-1) { $entry+=',' }
            $entry
        }
        ']'
    )
    $jsonProof=($jsonLines -join "`n" |ConvertFrom-Json)
    for ($k=0;$k -lt $values.Count;$k++) {
        if ($jsonProof[$k].name -ne $values[$k].Name -or $jsonProof[$k].probability -ne $values[$k].Probability -or
            $jsonProof[$k].fair_value -ne $values[$k].Value) { throw 'Machine-readable outcomes failed validation' }
    }
    $jsonLines | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
    $annualTable=@(
        '| ID | P | Sales | EBIT / Interest / Tax / NI | Capex / DA / WC / Other | Borrow / OCF | Assets / Op liabilities / Debt / Common |'
        '|---|---:|---:|---:|---:|---:|---:|'
        foreach ($scenario in $caseValues) {
            foreach ($line in $scenario.Annual) {
                '| {0} | {1} | {2:F1} | {3:F1} / {4:F1} / {5:F1} / {6:F1} | {7:F1} / {8:F1} / {9:F1} / {10:F1} | {11:F1} / {12:F1} | {13:F1} / {14:F1} / {15:F1} / {16:F1} |' -f
                    $line.Id,$line.P,$line.Revenue,$line.EBIT,$line.Interest,$line.Tax,$line.NI,$line.Capex,$line.DA,$line.WC,$line.Other,$line.NewDebt,$line.OCF,$line.Assets,$line.OpLiab,$line.Debt,$line.Common
            }
        }
    )
    $annualTable | Set-Content (Join-Path $PSScriptRoot '03-refute-annual.md') -Encoding UTF8
}
