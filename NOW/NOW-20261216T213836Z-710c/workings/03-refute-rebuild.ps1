param([switch]$Export)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Reported amounts in USD billions, and split-adjusted shares in billions.
# September 2026 Form 10-Q balance sheet, statements of income, Notes 6, 11 and 16.
# FY2025 10-K consolidated income, cash flow and Note 14.
$reported = @{
    Cash=[decimal]2.393; Securities=([decimal]2.214+[decimal]2.354); Private=[decimal]2.050
    CommonEquity=[decimal]13.096; NotesBook=[decimal]5.438; PaperBook=[decimal]2.086
    NotesFace=[decimal]5.500; PaperFace=[decimal]2.100
    BasicShares=[decimal]1.037917; WeightedBasic=[decimal]1.034942; WeightedDiluted=[decimal]1.043011
    NineMonthSales=[decimal]11.863; LastNineMonthSales=[decimal]9.710; Fiscal25Sales=[decimal]13.278
    NineMonthSubs=[decimal]11.536; LatestQuarterSales=[decimal]4.106
    AR=[decimal]2.222; Prepaid=[decimal]1.042; Commission=([decimal]0.606+[decimal]1.158)
    Payables=[decimal]0.231; Accrued=[decimal]1.760; Deferred=([decimal]7.600+[decimal]0.133)
    Property=[decimal]2.145; Intangibles=[decimal]3.594; Goodwill=[decimal]10.012
    LeaseAsset=[decimal]0.779; LeaseLiability=([decimal]0.118+[decimal]0.773)
    TaxAsset=[decimal]0.804; OtherAsset=[decimal]0.457; OtherLiability=[decimal]0.595
    Treasury=[decimal]0.0484; Premium=[decimal]0.0462
}
$targetCash = [decimal]0.500
$q4ReceiptsFraction = [decimal]0.60
$q4ExposureDays = [decimal]77 / 92
$q4ShiftDays = [decimal]15 / 92
$yearShiftDays = [decimal]15 / 365
$q4Sales = [decimal]4.250 + [decimal]0.130
$fiscalSales = $reported.NineMonthSales + $q4Sales
$investedSeptember = $reported.CommonEquity + $reported.NotesBook + $reported.PaperBook - ($reported.Cash + $reported.Securities + $reported.Private - $targetCash)
$faceDebt = $reported.NotesFace + $reported.PaperFace
$debtWeight = $faceDebt/$investedSeptember
$fullyDiluted = $reported.BasicShares + ($reported.WeightedDiluted-$reported.WeightedBasic)
$rate = $reported.Treasury + $reported.Premium
$historicNetTrade = $targetCash+$reported.AR+$reported.Prepaid+$reported.Commission-$reported.Payables-$reported.Accrued-$reported.Deferred
$historicFixedNet = $reported.LeaseAsset-$reported.LeaseLiability+$reported.OtherAsset-$reported.OtherLiability
$historicalICCheck = $historicNetTrade+$historicFixedNet+$reported.Property+$reported.Intangibles+$reported.Goodwill+$reported.TaxAsset
if ([math]::Abs($historicalICCheck-$investedSeptember) -gt [decimal]0.000000000001) { throw "Historical operating $historicalICCheck and financing $investedSeptember bridges disagree." }
$q4TradeMovement = [decimal]0.46+[decimal]0.14+[decimal]0.130-[decimal]0.09-[decimal]0.16-[decimal]1.60
$openingTrade = $historicNetTrade+$q4TradeMovement*$q4ReceiptsFraction
$openingPPE = $reported.Property+([decimal]0.20-[decimal]0.19)*$q4ExposureDays
$openingIntangibles = $reported.Intangibles-[decimal]0.197*$q4ExposureDays
$openingDTA = $reported.TaxAsset-[decimal]0.040*$q4ExposureDays
$openingIC = $openingTrade+$historicFixedNet+$openingPPE+$openingIntangibles+$reported.Goodwill+$openingDTA
$openingEquity = $openingIC-$faceDebt
$priorStubNI = ($q4Sales*[decimal]0.12-[decimal]0.080)*[decimal]0.73*$q4ExposureDays
$priorStubCash = $priorStubNI-($openingIC-$investedSeptember)
$nonOperating = $reported.Cash+$reported.Securities-$targetCash+$reported.Private*[decimal]0.70+$priorStubCash

function Interpolate-Driver($Years, $Values, [int]$Year) {
    [int]$left=0
    while ($left+1 -lt $Years.Count -and $Years[$left+1] -le $Year) { $left++ }
    if ($Years[$left] -eq $Year -or $left+1 -eq $Years.Count) { return [decimal]$Values[$left] }
    $right=$left+1
    $unit=[decimal]($Year-$Years[$left])/($Years[$right]-$Years[$left])
    [decimal]$Values[$left]*(1-$unit)+[decimal]$Values[$right]*$unit
}

function Build-IndependentCashFlows($Profile, [decimal]$Discount, [bool]$Freeze, [bool]$NoNewDebt) {
    $steadyGrowth=[decimal]0.035
    $incrementalReturn=if($Profile.Moat){[decimal]0.18}else{$Discount}
    $funding=if($NoNewDebt){[decimal]0}else{$debtWeight}
    $scenarioValues=@{}
    foreach($key in $Profile.Keys){ if($Profile[$key] -is [array] -and $key -ne 'Knots'){ $scenarioValues[$key]=$Profile[$key] } }
    # Statement-based opening capital. Model 02 supplies only the scenario driver knots.
    $contract=[decimal]17.30; $ocfPV=[decimal]0; $factor=[decimal]1
    $netTrade=$openingTrade; $ppe=$openingPPE; $acquired=$openingIntangibles; $dta=$openingDTA
    $bought=[decimal]0; $reinvestmentAssets=[decimal]0; $debt=$faceDebt; $equity=$openingEquity
    $taxDraw=[decimal[]]@(.120,.100,.085,.065,.055,.040,.035)
    $amortPerCalendarYear=[decimal[]]@(.783,.730,.702,.649,.365,.140,.028)
    $rows=New-Object 'System.Collections.Generic.List[object]'
    $priorRevenue=$fiscalSales
    for($year=1;$year -le $Profile.Horizon;$year++){
        $d=@{}
        foreach($key in $scenarioValues.Keys){ $d[$key]=Interpolate-Driver $Profile.Knots $scenarioValues[$key] $year }
        $cohortFade=[math]::Min([decimal]1,([decimal]($year-1)/4))*[math]::Min([decimal]1,[math]::Max([decimal]0,(1-[decimal]($year-10)/10)))
        $revenueChange=$contract*($d.Price+$d.Attach+$d.Logos+$finalChanges.Logos*$cohortFade-$d.Churn-$d.Downs)
        $subscription=($contract+$revenueChange/2)*(1+$d.Usage+$d.Cyber-$d.Exclusion)
        $services=$subscription*[decimal]0.027
        $closingContract=$contract+$revenueChange
        if($year -eq 1){
            $subscription=($subscription*(1-$q4ShiftDays*[decimal]4.250/($reported.NineMonthSubs+[decimal]4.250)))+[decimal]4.250*$q4ShiftDays
            $services=($services*(1-$q4ShiftDays*[decimal]0.130/($reported.NineMonthSales-$reported.NineMonthSubs+[decimal]0.130)))+[decimal]0.130*$q4ShiftDays
            $closingContract-=$revenueChange*$yearShiftDays
        }
        $salesTotal=$subscription+$services
        $phase=[math]::Min([decimal]1,[decimal]$year/5)
        $capex=$d.Capex*$salesTotal
        $ownedDep=$ppe*[decimal]0.30+$capex*[decimal]0.15
        $legacyDep=[decimal]0
        if($year -le $amortPerCalendarYear.Count){
            $annualPart=$amortPerCalendarYear[$year-1]*(1-$yearShiftDays)
            $stubPart=if($year -eq 1){[decimal]0.197*$q4ShiftDays}else{$amortPerCalendarYear[$year-2]*$yearShiftDays}
            $legacyDep=[math]::Min($acquired,$annualPart+$stubPart)
        } elseif($year -eq 8){ $legacyDep=$acquired }
        $techDep=$bought/5
        $da=$ownedDep+$legacyDep+$techDep
        $tech=$salesTotal*$d.Tech
        $sbc=$salesTotal*($d.SBC+$finalChanges.SBC*$phase)
        $nonStockCost=($d.Delivery+$d.Sales+$finalChanges.CommercialCost*$phase+$d.RD+$d.Admin+$d.Event)*$salesTotal+$d.ServicesCost*$services
        $ebit=$salesTotal-$nonStockCost-$sbc-$da
        $tradeRatio=$targetCash/$fiscalSales+$d.AR+[decimal]0.066+$d.Commission-[decimal]0.018-[decimal]0.118-$d.Deferred
        if($year -eq $Profile.PreFade){$locked=@{ Capital=$capex/$salesTotal; Depreciation=$da/$salesTotal; EBIT=$ebit/$salesTotal; Trade=$tradeRatio }}
        if($Freeze -and $year -gt $Profile.PreFade){
            $ebit=$salesTotal*$locked.EBIT; $capex=$salesTotal*$locked.Capital; $da=$salesTotal*$locked.Depreciation
            $ownedDep=$da-$legacyDep-$techDep; $tradeRatio=$locked.Trade
        }
        $newTrade=$salesTotal*$tradeRatio
        $workingInvestment=$newTrade-$netTrade
        $taxCredit=if($year -le $taxDraw.Count){[math]::Min($dta,$taxDraw[$year-1])}else{[decimal]0}
        $taxRate=[decimal]0.27-[decimal]0.025*[math]::Min([decimal]1,[decimal]($year-1)/4)
        $nopat=$ebit*(1-$taxRate)
        $phaseTerminal=[math]::Max([decimal]0,[decimal]($year-$Profile.Horizon+5)/5)
        $investmentBeforeTerminal=$capex-$da+$workingInvestment+$tech-$taxCredit
        $incrementalAssets=$phaseTerminal*[math]::Max([decimal]0,($steadyGrowth/$incrementalReturn)*[math]::Max([decimal]0,$nopat)-$investmentBeforeTerminal)
        $otherInvestment=$tech+$incrementalAssets-$taxCredit
        $investment=$investmentBeforeTerminal+$incrementalAssets
        $borrowing=[math]::Max(-$debt,$funding*$investment)
        $loanRate=[decimal]0.04128+($Profile.Refinance-[decimal]0.04128)*[math]::Min([decimal]1,[decimal]($year-1)/7)
        $interest=$loanRate*$debt
        $beforeTax=$ebit-$interest
        $bookTax=$taxRate*[math]::Max([decimal]0,$beforeTax)
        $netIncome=$beforeTax-$bookTax
        $cashFlow=$netIncome+$da-$capex-$workingInvestment-$otherInvestment+$borrowing
        $ppe+=$capex-$ownedDep; $acquired-=$legacyDep; $bought+=$tech-$techDep; $dta-=$taxCredit
        $reinvestmentAssets+=$incrementalAssets
        $capital=$newTrade+$ppe+$acquired+$bought+$dta+$reinvestmentAssets+$historicFixedNet+$reported.Goodwill
        $debt+=$borrowing
        $equity+=$netIncome-$cashFlow
        $error=$capital-$debt-$equity
        if([math]::Abs($error) -gt [decimal]0.00000001){throw "Balance check year $year $error"}
        $factor*=1+$Discount
        $ocfPV+=$cashFlow/$factor
        $rows.Add([pscustomobject]@{ P=$year; Revenue=$salesTotal; Subscription=$subscription; Services=$services; Growth=$salesTotal/$priorRevenue-1; ACV=$closingContract; EBIT=$ebit; Margin=$ebit/$salesTotal; Interest=$interest; BookTax=$bookTax; NI=$netIncome; SBC=$sbc; DA=$da; Capex=$capex; WorkingInvestment=$workingInvestment; OtherInvestment=$otherInvestment; NetInvestment=$investment; Borrow=$borrowing; Owner=$cashFlow; Discount=$factor; IC=$capital; Debt=$debt; Equity=$equity; Error=$error })
        $netTrade=$newTrade; $contract=$closingContract; $priorRevenue=$salesTotal
    }
    $end=$rows[$rows.Count-1]
    $terminalRevenue=$end.Revenue*(1+$steadyGrowth)
    $terminalEBIT=$terminalRevenue*$end.Margin
    $terminalNOPAT=$terminalEBIT*[decimal]0.755
    $terminalInvestment=$terminalNOPAT*$steadyGrowth/$incrementalReturn
    $terminalBorrowing=$funding*$terminalInvestment
    $afterTaxInterestRate=$Profile.Refinance*[decimal]0.755
    $terminalFirstInterest=$end.Debt*$afterTaxInterestRate
    $ownerBeforeInterest=$terminalNOPAT-$terminalInvestment+$terminalBorrowing
    $firstTerminalCash=$ownerBeforeInterest-$terminalFirstInterest
    $publishedTV=$firstTerminalCash/($Discount-$steadyGrowth)

    # Opening debt follows D[t+1] = D[t] + B[1]*(1+g)^(t-1).
    # Its growing part has opening principal B[1]/g and its level part D[1]-B[1]/g.
    # Value each interest annuity, using the same equity rate for their owner cash flows.
    $debtOnGrowingPath=$terminalBorrowing/$steadyGrowth
    $ownerGrowing=$ownerBeforeInterest-$afterTaxInterestRate*$debtOnGrowingPath
    $ownerLevel=($debtOnGrowingPath-$end.Debt)*$afterTaxInterestRate
    $reconciledTV=$ownerGrowing/($Discount-$steadyGrowth)+$ownerLevel/$Discount
    if([math]::Abs($ownerGrowing+$ownerLevel-$firstTerminalCash) -gt [decimal]0.00000001){ throw 'Terminal first cash does not reconcile.' }
    # Independently discount a long explicit terminal extension as a convergence check.
    $tailDebt=$end.Debt; $tailFactor=[decimal]1; $tailGrowth=[decimal]1; $directTail=[decimal]0
    for($n=1;$n -le 420;$n++){
        $tailFactor*=1+$Discount
        $directTail+=($ownerBeforeInterest*$tailGrowth-$afterTaxInterestRate*$tailDebt)/$tailFactor
        $tailDebt+=$terminalBorrowing*$tailGrowth
        $tailGrowth*=1+$steadyGrowth
    }
    if([math]::Abs($reconciledTV-$directTail) -gt [decimal]0.00001){ throw 'Terminal extension does not match the closed form.' }
    $valuePrior=[math]::Max([decimal]0,($ocfPV+$publishedTV/$factor+$nonOperating)/$fullyDiluted)
    $corrected=[math]::Max([decimal]0,($ocfPV+$reconciledTV/$factor+$nonOperating)/$fullyDiluted)
    [pscustomobject]@{ Rows=$rows; Prior=$valuePrior; Corrected=$corrected; ExplicitPV=$ocfPV; FirstCF=$firstTerminalCash; TerminalNOPAT=$terminalNOPAT; Investment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing; FirstDebt=$end.Debt; NextDebt=$end.Debt+$terminalBorrowing; FirstInterest=$terminalFirstInterest; NextInterest=($end.Debt+$terminalBorrowing)*$afterTaxInterestRate; PriorTV=$publishedTV; CorrectedTV=$reconciledTV; CorrectedTVPV=$reconciledTV/$factor; PrevTVPV=$publishedTV/$factor; TerminalDirectCheck=$directTail }
}

function Round-Cents([decimal]$Value) { [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero) }
if([math]::Abs([decimal]121/([decimal]1.1*[decimal]1.1)-100) -gt [decimal]0.00000001){throw 'Discount check failed.'}
if((Interpolate-Driver @(1,5) @(.1,.3) 3) -ne [decimal]0.20){throw 'Driver interpolation check failed.'}
$printed=@{ A=[decimal]153.87; B=[decimal]244.24; C=[decimal]45.80; D=[decimal]198.80; E=[decimal]118.30; F=[decimal]0 }
$originalWeighted=[decimal]0; $correctedWeighted=[decimal]0; $totalWeight=[decimal]0
$consensusMix=@{1=@{Revenue=[decimal]0;NI=[decimal]0};2=@{Revenue=[decimal]0;NI=[decimal]0}}
$outcomeList=New-Object 'System.Collections.Generic.List[object]'
'r={0:P4} IC Sept={1:F6} Opening IC={2:F6} L={3:P9} Stub NI={4:F6} Stub cash={5:F6} Excess={6:F6} Shares={7:F6} TTM Revenue={8:F3}' -f $rate,$investedSeptember,$openingIC,$debtWeight,$priorStubNI,$priorStubCash,$nonOperating,$fullyDiluted,($reported.Fiscal25Sales+$reported.NineMonthSales-$reported.LastNineMonthSales)
foreach($id in $profiles.Keys){
    $profile=$profiles[$id]; $p=[decimal]$profile.Probability; $totalWeight+=$p
    if($id -eq 'F'){
        $claims=$faceDebt+[decimal]0.70; $proceeds=[decimal]0.45+[decimal]1.10+[decimal]0.50+[decimal]1.35+[decimal]0.15
        $oldValue=[math]::Max([decimal]0,($proceeds-$claims)/$fullyDiluted); $newValue=$oldValue
        'F proceeds={0:F3} claims={1:F3} before floor={2:F4}' -f $proceeds,$claims,(($proceeds-$claims)/$fullyDiluted)
    } else {
        $result=Build-IndependentCashFlows $profile $rate $false $false
        $oldValue=Round-Cents $result.Prior; $newValue=Round-Cents $result.Corrected
        $lower=Build-IndependentCashFlows $profile ($rate-[decimal]0.01) $false $false
        $higher=Build-IndependentCashFlows $profile ($rate+[decimal]0.01) $false $false
        $noBorrow=Build-IndependentCashFlows $profile $rate $false $true
        $frozen=Build-IndependentCashFlows $profile $rate $true $false
        '{0} {1:F2} -> {2:F2} | P1 Revenue {3:F3} NI {4:F3} | P2 Revenue {5:F3} NI {6:F3} | P5 {7:F3} P10 {8:F3} | last growth {9:P3} | Sens {10:F2} {11:F2} {12:F2} {13:F2} | Published fade {14:F2}' -f $id,$result.Prior,$result.Corrected,$result.Rows[0].Revenue,$result.Rows[0].NI,$result.Rows[1].Revenue,$result.Rows[1].NI,$result.Rows[4].Revenue,$result.Rows[9].Revenue,$result.Rows[-1].Growth,$lower.Corrected,$higher.Corrected,$noBorrow.Corrected,$frozen.Corrected,$frozen.Prior
        '  Terminal NOPAT={0:F5} Investment={1:F5} Borrow={2:F5} Debt1={3:F5} Debt2={4:F5} after-taxInt1={5:F5} after-taxInt2={6:F5} Owner1={7:F5} TV old={8:F5} TV new={9:F5} PV new={10:F5} ExplicitPV={11:F5}' -f $result.TerminalNOPAT,$result.Investment,$result.TerminalBorrowing,$result.FirstDebt,$result.NextDebt,$result.FirstInterest,$result.NextInterest,$result.FirstCF,$result.PriorTV,$result.CorrectedTV,$result.CorrectedTVPV,$result.ExplicitPV
        foreach($period in 1,2){$consensusMix[$period].Revenue+=$p*$result.Rows[$period-1].Revenue; $consensusMix[$period].NI+=$p*$result.Rows[$period-1].NI}
        if($Export){$result.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot ('03-refute-rebuilt-'+$id+'.csv'))}
    }
    if($oldValue -ne $printed[$id]){ throw "Published cents fail for $id ($oldValue)" }
    $originalWeighted+=$p*$oldValue; $correctedWeighted+=$p*$newValue
    $outcomeList.Add([pscustomobject][ordered]@{name=$profile.Name;probability=$p;fair_value=$newValue})
}
if([math]::Abs($totalWeight-1) -gt [decimal]0.000000001){throw 'Probabilities fail.'}
'Printed weighted prior={0:F6} corrected={1:F6} delta={2:F6}' -f $originalWeighted,$correctedWeighted,($correctedWeighted-$originalWeighted)
foreach($period in 1,2){$est=$consensusMix[$period]; 'P{0} weighted revenue={1:F8} NI={2:F8} EPS={3:F8}' -f $period,$est.Revenue,$est.NI,($est.NI/$fullyDiluted)}
$json=ConvertTo-Json -InputObject ($outcomeList.ToArray())
$parsed=ConvertFrom-Json -InputObject $json
if($parsed.Count -ne 6){throw 'JSON outcome count fails.'}
foreach($item in $parsed){ if(($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value'){throw 'Unexpected JSON keys.'} }
if($Export){Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-preview.json') -Value $json -Encoding UTF8}
