param(
    [decimal]$TreasuryYield = 0.0508,
    [switch]$RestoreTaxReceivables,
    [switch]$UseValuationDateNanya,
    [switch]$SetAandCReturnToRate,
    [switch]$Save
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-assumptions.ps1')

# Re-transcribed from October 2 Form 10-Q and November split filing.
$reported = @{
    Sales=[decimal]11.031; Assets=[decimal]25.793; Liabilities=[decimal]7.659; Equity=[decimal]18.134
    Cash=[decimal]5.136; AR=[decimal]6.585; Inventory=[decimal]3.016; CurrentTaxReceivable=[decimal]0.041
    OtherCurrent=[decimal]0.574; Deposits=[decimal]0.070; DivestitureCurrent=[decimal]0.037; SiteCurrent=[decimal]0.137
    DivestitureLong=[decimal]0.066; LongTaxReceivable=[decimal]0.186; DeferredTaxAssets=[decimal]0.069
    DeferredTaxLiabilities=[decimal]0.144; OtherLongAssets=[decimal]1.370; OtherLongLiabilities=[decimal]0.381
    Nanya=[decimal]2.289; PPE=[decimal]0.705; JV=[decimal]0.827; Goodwill=[decimal]4.995
    SiteLong=[decimal]0.698; Strategic=[decimal]0.168; LeaseAsset=[decimal]0.192; LeaseCurrent=[decimal]0.023; LeaseLong=[decimal]0.178
    Trade=[decimal]0.736; RelatedTrade=[decimal]0.549; Expenses=[decimal]0.329; Payroll=[decimal]0.447
    Refunds=[decimal]1.597; ContractCurrent=[decimal]0.777; ContractLong=[decimal]0.752
    TaxCurrent=[decimal]1.516; TaxLong=[decimal]0.431; Debt=[decimal]0
    CoverShares=[decimal]142289365; Split=[decimal]8; QuarterlyPFBasic=[decimal]1.168; QuarterlyPFDiluted=[decimal]1.232
}
$reportedShares = $reported.CoverShares*$reported.Split/1000000000+$reported.QuarterlyPFDiluted-$reported.QuarterlyPFBasic
$erp = [decimal]0.0462
$auditRate = $TreasuryYield + $erp
$scenarioSizes = @{ A=@(39,49); B=@(24,30); C=@(57,70); D=@(37,15) }
$quarters = @('2026-10-02','2027-01-01','2027-04-02','2027-07-02','2027-10-01','2027-12-31') | ForEach-Object { [datetime]$_ }
$caseNames = [ordered]@{ A='Contract Renewal'; B='Spot Reversion'; C='Flash Displacement'; D='Venture Fracture'; E='Financial Restructuring' }
$loanFee = [decimal]1.5 * [decimal]0.00175
# TWSE December 4 security 2408 and Taiwan central bank closing FX.
$nanyaHoldingBillions=0.139D
$nanyaCloseNT=358.50D
$closingNTPerUSD=32.981D
$nanyaDatedMark=$nanyaHoldingBillions*$nanyaCloseNT/$closingNTPerUSD

function Discount([decimal]$rate,[int]$n) {
    $denominator=[decimal]1
    for($j=0;$j -lt $n;$j++) { $denominator *= 1+$rate }
    return [decimal]1/$denominator
}
function D([object]$item) { return [decimal]$item }
function Sum([object[]]$items) {
    $total=[decimal]0
    foreach($item in $items) { $total += (D $item) }
    return $total
}
function RoundCent([decimal]$number) { return [decimal]::Round($number,2,[MidpointRounding]::AwayFromZero) }
function ClampZero([decimal]$number) {
    if($number -lt 0) { return [decimal]0 }
    return $number
}
if((Discount 0.25 2) -ne [decimal]0.64) { throw 'Discount test failed' }
if((Sum @($probabilities.Values)) -ne 1) { throw 'Probabilities do not sum to one.' }
if($reported.Assets-$reported.Liabilities -ne $reported.Equity) { throw 'Reported balance sheet failed' }

function Get-FirstPeriod([string]$caseId) {
    $lookup= if($caseId -eq 'D'){'A'}else{$caseId}
    $groups=@($quarterRows | Where-Object { $_.ID -in @('All',$lookup) } | Sort-Object { [int]$_.Q })
    $annual=@{ DC=0D; Edge=0D; Consumer=0D; Wafer=0D; Product=0D; Fixed=0D; RD=0D; SG=0D; SBC=0D }
    $endSales=0D
    $endCosts=0D
    for($j=0;$j -lt $groups.Count;$j++) {
        $q=$groups[$j]
        $from=$quarters[$j]
        $to=$quarters[$j+1]
        if($from -lt $valuationDate){$from=$valuationDate}
        if($to -gt $valuationDate.AddYears(1)){$to=$valuationDate.AddYears(1)}
        $allocation=(D ($to-$from).Days)/(D ($quarters[$j+1]-$quarters[$j]).Days)
        $quarterProduct=if($j -eq 0){@(10,6,7)}else{@(15,7,7)}
        $dc=(D $q.DcEb)*(D $q.DcPrice)/1000
        $edge=(D $q.EdgeEb)*(D $q.EdgePrice)/1000
        $consumer=(D $q.ConsEb)*(D $q.ConsPrice)/1000
        $wafer=(Sum @($q.DcEb,$q.EdgeEb,$q.ConsEb))*(D $q.Wafer)/1000
        $product=((D $q.DcEb)*(D $quarterProduct[0])+(D $q.EdgeEb)*(D $quarterProduct[1])+(D $q.ConsEb)*(D $quarterProduct[2]))/1000
        $quarter=@{ DC=$dc; Edge=$edge; Consumer=$consumer; Wafer=$wafer; Product=$product; Fixed=(D $q.Fixed); RD=(D $q.RD); SG=(D $q.SG); SBC=(D $q.SBC) }
        foreach($key in $quarter.Keys){$annual[$key]+=$quarter[$key]*$allocation}
        $endSales=4*($dc+$edge+$consumer)
        $endCosts=4*($wafer+$product+(D $q.Fixed))
    }
    $annual.SalesBasis=$endSales
    $annual.CostBasis=$endCosts
    $annual.Capex=$firstCapex[$caseId]
    $annual.DA=0.19D
    $annual.Other=0.32D
    $annual.ARDays=55D
    $annual.InvDays=153D
    $annual.APDays=70D
    $annual.Contract=0.040D
    return $annual
}

function Get-LaterPeriod([string]$caseId,[int]$year) {
    $lookup=if($caseId -eq 'D' -and $year -le 4){'A'}else{$caseId}
    $q=$periodRows | Where-Object { $_.ID -eq $lookup -and [int]$_.P -eq $year }
    if(@($q).Count -ne 1){throw "Invalid driver row $lookup $year"}
    $k=$year-1
    $dc=(D $q.DcUnits)*(D $dcCapacity[$k])
    $edge=(D $q.EdgeBuild)*$edgeAttach*(D $edgeCapacity[$k])
    $consumer=(D $q.ConsUnits)*(D $consCapacity[$k])
    $out=@{ DC=$dc*(D $q.DcPrice)/1000; Edge=$edge*(D $q.EdgePrice)/1000
        Consumer=$consumer*(D $q.ConsPrice)/1000; Wafer=($dc+$edge+$consumer)*(D $q.Wafer)/1000
        Product=($dc*(D $dcBackEnd[$k])+$edge*(D $edgeBackEnd[$k])+$consumer*(D $consBackEnd[$k]))/1000 }
    foreach($key in @('Fixed','RD','SG','SBC','Capex','DA','Other','ARDays','InvDays','APDays','Contract')) { $out[$key]=D $q.$key }
    return $out
}

function Run-Audit([string]$caseId,[decimal]$rate,[bool]$taxFix,[bool]$resetR,[switch]$Hold,[switch]$NoBorrow,[switch]$DatedNanya) {
    $investmentMark=if($DatedNanya){$nanyaDatedMark}else{$reported.Nanya}
    if($caseId -eq 'E') {
        $proceeds=$recovery.Cash+$recovery.Other+$recovery.AR*$recovery.ARRate+$recovery.Inventory*$recovery.InventoryRate+
            $recovery.ToolAssets*$recovery.ToolRate+$investmentMark*$recovery.NanyaRate
        $claims=$recovery.TradeAndAccruals+$recovery.Guarantee+$recovery.Deposit+$recovery.PriorityClaims
        if(-not $NoBorrow){$claims+=$recovery.Revolver}
        $raw=($proceeds-$claims)*(Discount $rate $recovery.Year)/$reportedShares
        return [pscustomobject]@{ID='E';Value=(ClampZero $raw);Unfloored=$raw;Proceeds=$proceeds;Claims=$claims;Rows=@()}
    }
    $openOther=$reported.OtherCurrent-$reported.Deposits-$reported.DivestitureCurrent-$reported.SiteCurrent
    $openingTax=$reported.TaxCurrent
    $longTax=$reported.TaxLong
    if($taxFix){$openingTax-=$reported.CurrentTaxReceivable;$longTax-=$reported.LongTaxReceivable}
    $wc=$base.OpCash+$reported.AR+$reported.Inventory+$openOther-($reported.Trade+$reported.RelatedTrade)-
        ($reported.Expenses+$reported.Payroll-$reported.LeaseCurrent)-($reported.ContractCurrent+$reported.ContractLong)-$openingTax
    $openingWC=$wc
    $production=$reported.PPE+$reported.JV
    $site=$reported.SiteCurrent+$reported.SiteLong
    $goodwill=$reported.Goodwill
    $lease=$reported.LeaseCurrent+$reported.LeaseLong
    $equity=$wc+$production+$site+$reported.Strategic+$goodwill+$reported.LeaseAsset-$lease
    $openInvested=$equity+$reported.Debt
    $lossLeft=$base.TaxLoss
    $creditLeft=$base.TaxCredits
    $rows=@()
    $forecastPV=0D
    for($year=1;$year -le 10;$year++){
        $drivers=if($year -eq 1){Get-FirstPeriod $caseId}else{Get-LaterPeriod $caseId $year}
        $sales=$drivers.DC+$drivers.Edge+$drivers.Consumer
        if($Hold -and $year -gt $preFade[$caseId]){
            $anchor=$rows[$preFade[$caseId]-1]
            $scale=$sales/$anchor.Revenue
            foreach($key in @('Wafer','Product','Fixed','RD','SG','SBC','Capex','DA')){$drivers[$key]=$anchor.$key*$scale}
        }
        $cogs=Sum @($drivers.Wafer,$drivers.Product,$drivers.Fixed)
        $ebit=$sales-$cogs-(Sum @($drivers.RD,$drivers.SG,$drivers.SBC))
        $rateOfTax=D $taxPath[$year-1]
        $pretax=$ebit-$loanFee
        $taxable=ClampZero $pretax
        $loss=[math]::Min($lossLeft,$taxable)
        $lossLeft-=$loss
        $taxBefore=($taxable-$loss)*$rateOfTax
        $credit=[math]::Min($creditLeft,$taxBefore)
        $creditLeft-=$credit
        $tax=$taxBefore-$credit
        $net=$pretax-$tax
        $salesForBS=$sales
        $costForBS=$cogs
        if($year -eq 1){$salesForBS=$drivers.SalesBasis;$costForBS=$drivers.CostBasis}
        $currentAssets=$base.OpCash*$salesForBS/($reported.Sales*4)
        $currentAssets=[math]::Max([decimal]0.55,$currentAssets)+$salesForBS*($drivers.ARDays/365+0.009D)+$costForBS*$drivers.InvDays/365
        $currentClaims=$costForBS*$drivers.APDays/365+$salesForBS*(0.018D+$drivers.Contract)+$tax*0.19D
        if($Hold -and $year -gt $preFade[$caseId]){
            $currentAssets=$anchor.CurrentAssets*$scale
            $currentClaims=$anchor.CurrentClaims*$scale
        }
        $endWC=$currentAssets-$currentClaims
        $wcInvestment=$endWC-$wc
        $wc=$endWC
        $production+=$drivers.Capex-$drivers.DA
        $site+=$drivers.Other
        $charge=0D
        if($caseId -eq 'D' -and $year -eq 9){$production-=1.5D;$goodwill-=2.5D;$charge=4D}
        $investment=$drivers.Capex-$drivers.DA+$wcInvestment+$drivers.Other
        $flow=$net-$investment
        $pv=$flow*(Discount $rate $year)
        $forecastPV+=$pv
        $assets=$currentAssets+$production+$site+$reported.Strategic+$goodwill+$reported.LeaseAsset
        $claims=$currentClaims+$lease
        $equity+=$net-$flow-$charge
        if([math]::Abs($assets-$claims-$equity) -gt 0.000000001D){throw "Balance failure $caseId $year"}
        $rows+=[pscustomobject]@{ ID=$caseId; P=$year; Revenue=$sales; DC=$drivers.DC; Edge=$drivers.Edge; Consumer=$drivers.Consumer
            Wafer=$drivers.Wafer; Product=$drivers.Product; Fixed=$drivers.Fixed; RD=$drivers.RD; SG=$drivers.SG; SBC=$drivers.SBC
            EBIT=$ebit; Margin=$ebit/$sales; Tax=$tax; NI=$net; DA=$drivers.DA; Capex=$drivers.Capex; Other=$drivers.Other
            DeltaWC=$wcInvestment; WorkingCapital=$wc; CurrentAssets=$currentAssets; CurrentClaims=$currentClaims
            Assets=$assets; Liabilities=$claims; Equity=$equity; FCFE=$flow; PV=$pv }
    }
    $terminalR=$rate
    if(-not $resetR -and $caseId -eq 'A'){$terminalR=[math]::Max($rate,$base.TerminalMoatA)}
    if(-not $resetR -and $caseId -eq 'C'){$terminalR=[math]::Max($rate,$base.TerminalMoatC)}
    $g=$base.Growth
    $last=$rows[-1]
    $terminalNOPAT=$last.EBIT*(1+$g)*(1-$base.CashTax)
    $terminalNet=$terminalNOPAT-$loanFee*(1-$base.CashTax)
    $terminalInvestment=$g*$terminalNOPAT/$terminalR
    $terminalPV=($terminalNet-$terminalInvestment)/($rate-$g)*(Discount $rate 10)
    $saleProceeds=$investmentMark-(ClampZero ($investmentMark-$opening.NanyaCost))*$opening.NanyaGainsTax
    $extras=$reported.Cash+$reported.Deposits+$reported.DivestitureCurrent+$reported.DivestitureLong-
        $reported.Refunds-$base.OpCash-$longTax+$saleProceeds*(Discount $rate 3)
    $raw=($forecastPV+$terminalPV+$extras)/$reportedShares
    [pscustomobject]@{ID=$caseId; Value=(ClampZero $raw); Unfloored=$raw; ForecastPV=$forecastPV; TerminalPV=$terminalPV
        TerminalR=$terminalR; TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNet; TerminalInvestment=$terminalInvestment
        TerminalSales=$last.Revenue*(1+$g); TerminalMargin=$last.Margin; Excess=$extras; OpeningWC=$openingWC; Invested=$openInvested
        Revenue5=$rows[4].Revenue; Revenue10=$last.Revenue; Rows=$rows}
}

$comparison=Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$stage1=@{}
$final=@{}
$results=foreach($id in $caseNames.Keys){
    $original=Run-Audit $id 0.097D $false $false
    $f1=Run-Audit $id 0.097D $RestoreTaxReceivables.IsPresent $false
    $stage1[$id]=$f1
    $audited=Run-Audit $id $auditRate $RestoreTaxReceivables.IsPresent $SetAandCReturnToRate.IsPresent -DatedNanya:$UseValuationDateNanya
    $final[$id]=$audited
    $prior=$comparison | Where-Object ID -eq $id
    if([math]::Abs((D $prior.Value)-$original.Value) -gt 0.000001D){throw "Reproduction mismatch $id"}
    if([math]::Abs((D $prior.Unfloored)-$original.Unfloored) -gt 0.000001D){throw "Unfloored mismatch $id"}
    $baseHold=Run-Audit $id 0.097D $false $false -Hold
    if([math]::Abs((D $prior.HoldRatios)-$baseHold.Value) -gt 0.000001D){throw "Hold reproduction mismatch $id"}
    if($id -ne 'E'){
        $priorRows=Import-Csv (Join-Path $PSScriptRoot "02-model-$id.csv")
        for($i=0;$i -lt 10;$i++){
            foreach($column in @('EBIT','NI','Assets','Liabilities','Equity','FCFE','PV')){
                if([math]::Abs((D $priorRows[$i].$column)-$original.Rows[$i].$column)>0.000001D){throw "Annual reproduction mismatch $id, $i, $column"}
            }
        }
    }
    [pscustomobject]@{ID=$id;Name=$caseNames[$id];Probability=$probabilities[$id];Prior=(RoundCent (D $prior.Value));Recomputed=(RoundCent $original.Value)
        AfterTaxLines=(RoundCent $f1.Value);Corrected=(RoundCent $audited.Value); Unfloored=(RoundCent $audited.Unfloored)
        Minus100=(RoundCent (Run-Audit $id ($auditRate-0.01D) $RestoreTaxReceivables.IsPresent $SetAandCReturnToRate.IsPresent -DatedNanya:$UseValuationDateNanya).Value)
        Plus100=(RoundCent (Run-Audit $id ($auditRate+0.01D) $RestoreTaxReceivables.IsPresent $SetAandCReturnToRate.IsPresent -DatedNanya:$UseValuationDateNanya).Value)
        NoBorrow=(RoundCent (Run-Audit $id $auditRate $RestoreTaxReceivables.IsPresent $SetAandCReturnToRate.IsPresent -NoBorrow -DatedNanya:$UseValuationDateNanya).Value)
        HoldRatios=(RoundCent (Run-Audit $id $auditRate $RestoreTaxReceivables.IsPresent $SetAandCReturnToRate.IsPresent -Hold -DatedNanya:$UseValuationDateNanya).Value)
    }
}
$weightBefore=Sum @($results | ForEach-Object { $_.Prior*$_.Probability })
$weightStage1=Sum @($results | ForEach-Object { $_.AfterTaxLines*$_.Probability })
$weightFinal=Sum @($results | ForEach-Object { $_.Corrected*$_.Probability })
$weightOnExact=Sum @($probabilities.Keys | ForEach-Object { $final[$_].Value*$probabilities[$_] })
"Discount rate $auditRate. Shares $reportedShares. From printed values: $weightBefore -> $weightStage1 -> $weightFinal. Corrected unrounded $weightOnExact."
"Valuation date Nanya quoted stake mark: $nanyaDatedMark USD bn. Unfloored E recovery assets $($final.E.Proceeds) and claims $($final.E.Claims)."
$results | ConvertTo-Csv -NoTypeInformation
$check=@(foreach($id in @('A','B','C','D')){
    $v=$final[$id]
    [pscustomobject]@{ID=$id;FirstSales=$v.Rows[0].Revenue;SecondSales=$v.Rows[1].Revenue;FirstNI=$v.Rows[0].NI;SecondNI=$v.Rows[1].NI
        FirstCF=$v.Rows[0].FCFE;FirstPV=$v.Rows[0].PV;FirstDeltaWC=$v.Rows[0].DeltaWC
        P1Assets=$v.Rows[0].Assets;P1Liabilities=$v.Rows[0].Liabilities;P1Equity=$v.Rows[0].Equity
        ForecastPV=$v.ForecastPV;TerminalPV=$v.TerminalPV;Excess=$v.Excess;OpeningWC=$v.OpeningWC;Invested=$v.Invested
        Revenue5=$v.Revenue5;Revenue10=$v.Revenue10;Gap5=$v.Revenue5/$scenarioSizes[$id][0]-1;Gap10=$v.Revenue10/$scenarioSizes[$id][1]-1
        TerminalR=$v.TerminalR;TermNOPAT=$v.TerminalNOPAT;TermInvestment=$v.TerminalInvestment
        IncrementalEBIT2to5=($v.Rows[4].EBIT-$v.Rows[1].EBIT)/($v.Rows[4].Revenue-$v.Rows[1].Revenue) }
})
$check | ConvertTo-Csv -NoTypeInformation
if($Save){
    $results | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    $check | Export-Csv (Join-Path $PSScriptRoot '03-refute-recheck.csv') -NoTypeInformation -Encoding UTF8
    foreach($id in @('A','B','C','D')) {
        $final[$id].Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id.csv") -NoTypeInformation -Encoding UTF8
    }
    $json = "[`n" + (($results | ForEach-Object {
        '  {"name": "'+$_.Name+'", "probability": '+$_.Probability.ToString('0.00',[cultureinfo]::InvariantCulture)+', "fair_value": '+$_.Corrected.ToString('0.00',[cultureinfo]::InvariantCulture)+'}'
    }) -join ",`n") + "`n]"
    $decoded = ConvertFrom-Json -InputObject $json
    if($decoded.Count -ne $results.Count){throw 'JSON row count'}
    for($i=0;$i -lt $results.Count;$i++){
        $keys=@($decoded[$i].PSObject.Properties.Name)
        if(($keys -join ',') -ne 'name,probability,fair_value' -or $decoded[$i].name -ne $results[$i].Name -or
           (D $decoded[$i].probability) -ne $results[$i].Probability -or (D $decoded[$i].fair_value) -ne $results[$i].Corrected){throw 'JSON mismatch'}
    }
    if((RoundCent (Sum @($decoded | ForEach-Object { (D $_.probability)*(D $_.fair_value) }))) -ne (RoundCent $weightFinal)){throw 'JSON weight mismatch'}
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Value $json -Encoding UTF8
}
