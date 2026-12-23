$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest

# Copy only the prior driver declarations. The refutation calculation does not source
# the prior forecast functions, read its schedules, or use its DCF outputs.
$model = Get-Content -Raw -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$boundary = $model.IndexOf('# Compute valuation-date cash and debt')
if ($boundary -lt 0) { throw 'The delimiter after the original model inputs is missing.' }
. ([scriptblock]::Create($model.Substring(0,$boundary)))

# Original source controls. Amounts are USD millions. Sources and locations are in the findings.
$publishedNineMonthsRevenue=864.378
$publishedNineMonthsContract=555.949
$publishedNineMonthsTx=292.857
$publishedNineMonthsServices=15.572
$publishedNineMonthsOperatingCash=284.244
$publishedNineMonthsPP=7.320
$publishedNineMonthsDevelopment=38.635
$publishedSeptemberCash=35.734
$publishedSeptemberDebt=1044.797
$publishedSeptemberEquity=119.485
$publishedSeptemberStakes=13.618
$publishedSwapAssets=11.203
$publishedDecRevolver=633.0
$publishedSepRevolver=225.800
$q3Revenue=292.641
$q3Ebit=59.951
$reportedOctober26Shares=44.978875
$completedBlockShares=8.0
$quarterlyDilutionProxy=.693772
$preBlockConsensusShares=46.2

$stress=@{
    Name='Public Funding Retreat'; P=.05; P5=1290; P10=1510; Moat=$true
    Churn=@(.255,.276,.283,.280,.267,.250,.243,.234,.226,.220)
    New=@(.074,.067,.069,.064,.065,.067,.067,.067,.066,.065)
    Attach=@(.010,.009,.008,.007,.006,.005,.004,.003,.002,.002)
    Price=@(.013,.004,.006,.007,.006,.005,.004,.003,.002,.002)
    PriceSub=-.010; RevenueShock=@(0,0,0,0,0,0,0,0,0,0)
    DemandShock=@(-.010,-.022,-.022,-.021,-.017,-.013,-.009,-.006,-.004,-.002)
    GrowthElasticity=@(.60,.70,.76,.55); LongAdjustment=@(-.006,-.005,-.007,-.004)
    DeliveryShock=@(0,.003,.006,.006,.003,.002,0,0,0,0); Charges=@(0,3,5,3,0,0,0,0,0,0)
    Software=.045; RefiCost=15; Paydown=@(170,55,70); Rates=@(.064,.063,.070,.065,.063,.062,.062,.062,.062,.062)
}

# Opening balances reconstructed from the primary controls and the reported
# acquisition, derivative, customer settlement and debt lines.
$rate=[double]($treasury+$erp)
$shareCount=$reportedOctober26Shares-$completedBlockShares+$quarterlyDilutionProxy
$quartersElapsed=82.0/92
$quarterStub=10.0/92
$cashFloor=$foreignOperatingCash+$domesticOperatingCash
$q4FcfControl=$fy26FcfCase-($publishedNineMonthsOperatingCash-$publishedNineMonthsPP-$publishedNineMonthsDevelopment)
$revolverDelta=$publishedDecRevolver-$publishedSepRevolver-$blockLoan
$cash=$publishedSeptemberCash+$quartersElapsed*($q4FcfControl-$q4CashAwardWithholding)+$revolverDelta-$ordinaryRepurchaseProxy-$supplierScheduledPrincipal-20*$blockLoan*$periodOneStubInterestRate/365
$otherExcess=$publishedSeptemberStakes*$investmentRealization
$extra=[math]::Max(0.0,$cash-$cashFloor)+$otherExcess
$levShare=$publishedSeptemberDebt/($publishedSeptemberDebt+$publishedSeptemberEquity-$publishedSeptemberStakes-$publishedSwapAssets-[math]::Max(0.0,$publishedSeptemberCash-$cashFloor))
$startingDebt=$publishedDecRevolver+$balance.Term+$balance.RealEstate+$balance.Supplier-$supplierScheduledPrincipal
$historicalFlows=@(($publishedNineMonthsContract+$q4Revenue.Contract),($publishedNineMonthsTx+$q4Revenue.Transaction),($publishedNineMonthsServices+$q4Revenue.Service))
$q4Total=$fy26GuidanceCase-$publishedNineMonthsRevenue
$q4Dep=$q4DA[0]+$q4DA[1]+$q4DA[2]
$q4Operating=$fy26AdjEbitdaCase-$reported9m.EBITDA-$q4Dep-$q4Sbc-$q4Special
$q4WorkingCapital=$q4Operating-$q4GrossInterestBeforeBlock-$q4CashTaxes-$q4FcfControl+$q4Sbc-$q4Capex[0]-$q4Capex[1]+$q4Dep
$prepaid0=$balance.Prepaid-$balance.ContractCurrent-$balance.SwapCurrent+$q4WorkingCapital*$quartersElapsed
$wc0=($balance.AR+$prepaid0)-($balance.AP+$balance.Accrued+$balance.Deferred)
$pp0=$balance.PP+$quartersElapsed*($q4Capex[0]-$q4DA[0])
$software0=$balance.Software+$quartersElapsed*($q4Capex[1]-$q4DA[1])
$acq0=$balance.Acquired-$quartersElapsed*$q4DA[2]
$fixedOther=$balance.Goodwill+$balance.LongOther-$publishedSeptemberStakes-($publishedSwapAssets-$balance.SwapCurrent)-($balance.ContractAsset-$balance.ContractCurrent)-$balance.Cloud+$balance.Escrow-$balance.DeferredTax-$balance.LongLiabilities
$startingCapital=$cashFloor+$wc0+$pp0+$software0+$acq0+$fixedOther+$balance.ContractAsset+$balance.Cloud

function Rebuild-Outcome($d,$costOfEquity,$funding='Original',$freezeAfter=$null,$refinanceOverride=$null) {
    $annualContract=$historicalFlows[0]
    $annualServices=$historicalFlows[2]
    $amountAtBase=$historicalFlows[1]/$grossTransactionFee
    $amount=@(foreach($weight in $volumeWeights){$amountAtBase*$weight})
    $cumulativePrice=$grossTransactionFee
    $priorVolume=$amountAtBase
    $priorAnnualContract=$historicalFlows[0]; $priorAnnualTx=$historicalFlows[1]; $priorAnnualServices=$historicalFlows[2]
    $capital=$startingCapital; $debt=$startingDebt; $workingCapital=$wc0
    $pp=$pp0; $software=$software0; $acquired=$acq0
    $commission=$balance.ContractAsset; $implementation=$balance.Cloud; $growthAsset=0.0
    $interestPool=0.0; $wageIndex=1.0; $supplierCost=$grossTransactionFee*$startingNetworkCostShare
    $pv=0.0
    $series=foreach($index in 0..9) {
        $year=$index+1
        $cohort=$renewal[$index]
        $retained=$cohort*(1-$d.Churn[$index])
        $growthRecurring=$retained*(1+$contractHike[$index]+$d.PriceSub)+(1-$cohort)*(1+$termHike[$index])+$d.New[$index]
        $annualContract*=$growthRecurring*(1+$d.RevenueShock[$index])
        $activityGrowth=@($donationDemand[$index],$consumerDemand[$index],$tuitionDemand[$index],$otherDemand[$index])
        $sectorShock=if($d.ContainsKey('DemandShock')){$d.DemandShock[$index]}else{0.0}
        foreach($j in 0..3) {
            $thisShock=if($j -eq 2){$sectorShock/4}else{$sectorShock}
            $amount[$j]*=(1+$activityGrowth[$j])*(1+$d.Attach[$index])*(1+$thisShock)
        }
        $calendarVolume=$amount[0]+$amount[1]+$amount[2]+$amount[3]
        $annualServices*=1+$serviceGrowth[$index]
        $cumulativePrice*=1+$d.Price[$index]
        $annualTx=$calendarVolume*$cumulativePrice
        $contract=$annualContract-($annualContract-$priorAnnualContract)*$quarterStub*$q4Revenue.Contract/$historicalFlows[0]
        $tx=$annualTx-($annualTx-$priorAnnualTx)*$quarterStub*$q4Revenue.Transaction/$historicalFlows[1]
        $services=$annualServices-($annualServices-$priorAnnualServices)*$quarterStub*$q4Revenue.Service/$historicalFlows[2]
        $volume=$calendarVolume-($calendarVolume-$priorVolume)*$quarterStub*$q4Revenue.Transaction/$historicalFlows[1]
        $rev=$contract+$tx+$services
        $wageIndex*=1+$opexGrowth[$index]
        $supplierCost*=1+$networkInflation[$index]
        $network=$volume*$supplierCost
        $ratio=$rev/$fy26GuidanceCase
        $costs=@()
        $bases=@($yearEnd26CashCosts.Delivery,$yearEnd26CashCosts.Sales,$yearEnd26CashCosts.Research,$yearEnd26CashCosts.Admin)
        foreach($j in 0..3){
            $e=$d.GrowthElasticity[$j]
            $costs+=($bases[$j]*[math]::Pow($ratio,$e)*[math]::Pow($wageIndex,1-$e)+$rev*$d.LongAdjustment[$j]*$year/10)
        }
        $costs[0]+=$rev*$d.DeliveryShock[$index]
        $costs[3]+=$rev*$commonAdversity[$index]+$d.Charges[$index]
        $plantSpend=$rev*$capexSharesPP[$index]; $devSpend=$rev*$d.Software
        $plantDA=[math]::Min($pp+$plantSpend,.13*$pp+.12*$plantSpend)
        $softwareDA=[math]::Min($software+$devSpend,.255*$software+.125*$devSpend)
        $purchasedDA=[math]::Min($acquired,$intAmort[$index])
        if($year -eq 1) {
            $runWeight=$q4Total/$fy26GuidanceCase
            $lastQuarterNetwork=$q4Revenue.Transaction*$startingNetworkCostShare
            $lastQuarterCosts=@(45.0,41.0,36.0,($q4Total-$q4Operating-$q4Dep-$lastQuarterNetwork-122.0))
            $network=(1-$quarterStub*$runWeight)*$network+$lastQuarterNetwork*$quarterStub
            foreach($j in 0..3){$costs[$j]=(1-$quarterStub*$runWeight)*$costs[$j]+$lastQuarterCosts[$j]*$quarterStub}
            $plantSpend=(1-$quarterStub/4)*$plantSpend+$quarterStub*$q4Capex[0]
            $devSpend=(1-$quarterStub/4)*$devSpend+$quarterStub*$q4Capex[1]
            $plantDA=(1-$quarterStub/4)*$plantDA+$quarterStub*$q4DA[0]
            $softwareDA=(1-$quarterStub/4)*$softwareDA+$quarterStub*$q4DA[1]
            $purchasedDA=(1-$quarterStub/4)*$purchasedDA+$quarterStub*$q4DA[2]
        }
        $da=$plantDA+$softwareDA+$purchasedDA
        $ebit=$rev-$network-$costs[0]-$costs[1]-$costs[2]-$costs[3]-$da
        $ar=$rev*(76.214/$fy26GuidanceCase+$downturnDaysAR[$index]/365)
        $prepaid=$prepaid0*$ratio*.96
        $accountsPayable=.082*($network+$costs[0]+.85*$da)
        $accrued=$balance.Accrued*$ratio
        $deferred=$contract*$balance.Deferred/$historicalFlows[0]*(1+.35*(.232-$d.Churn[$index]))
        $wc=$ar+$prepaid-$accountsPayable-$accrued-$deferred
        if($null -ne $freezeAfter -and $year -gt $freezeAfter.Year) {
            $plantSpend=$rev*$freezeAfter.Plant/$freezeAfter.Revenue
            $devSpend=$rev*$freezeAfter.Dev/$freezeAfter.Revenue
            $wc=$rev*$freezeAfter.WC/$freezeAfter.Revenue
            $da=$rev*$freezeAfter.DA/$freezeAfter.Revenue
            $ebit=$rev*$freezeAfter.Margin
        }
        $float=$floatIncomeFY26*[math]::Pow($volume/$amountAtBase,.7)
        $operatingAfterTax=($ebit+$float)*(1-$taxRate)
        $discretionaryGrowth=[math]::Max(0.0,$operatingAfterTax)*$termGrowthProvision[$index]
        $newContractAsset=$contract*$investCommission
        $newCloud=$rev*$investCloud
        $other=$newContractAsset-$commission+$newCloud-$implementation+$discretionaryGrowth
        $netReinvest=$plantSpend+$devSpend-$da+$wc-$workingCapital+$other
        $loanMovement=if($year -le 3){-$d.Paydown[$index]}else{$levShare*$netReinvest}
        if($funding -eq 'NoBorrow'){$loanMovement=[math]::Min(0.0,$loanMovement)}
        if($null -ne $refinanceOverride -and $year -ge 4){$loanMovement=[math]::Min($loanMovement,$refinanceOverride*$netReinvest)}
        $coupon=if($year -eq 1){$d.Rates[$index]*(1-$quarterStub)+$periodOneStubInterestRate*$quarterStub}else{$d.Rates[$index]}
        $interest=$coupon*$debt
        $financingFee=if($year -eq 3){$d.RefiCost}elseif($year -eq 2 -and $d.Name -eq 'Trust Shock'){8.0}else{0.0}
        $pretax=$ebit+$float-$interest-$financingFee
        $bookTax=[math]::Max(0.0,$pretax)*$taxRate
        $limit=.30*[math]::Max(0.0,$ebit+$da+$float)
        $disallowed=[math]::Max(0.0,$interest-$limit)
        $deductPrevious=[math]::Min($interestPool,[math]::Max(0.0,$limit-$interest))
        $interestPool+=$disallowed-$deductPrevious
        $nol=if($year -eq 1){[math]::Min($fedLossAvailable,.8*[math]::Max(0.0,$pretax))}else{0.0}
        $cashTax=[math]::Max(0.0,$bookTax+($disallowed-$deductPrevious-$nol)*$statutory-$stateCredit[$index]-$acceleratedDeductionTax[$index]+$temporaryReversalTax[$index])
        $commonIncome=$pretax-$cashTax
        $distribution=$commonIncome+$loanMovement-$netReinvest
        $dollarsToday=$distribution*[math]::Pow(1+$costOfEquity,-$year)
        $pv+=$dollarsToday
        $debt+=$loanMovement
        $capital+=$netReinvest
        $growthAsset+=$discretionaryGrowth
        $pp+=$plantSpend-$plantDA
        $software+=$devSpend+$plantDA+$purchasedDA-$da
        $acquired-=$purchasedDA
        $exactCapital=$cashFloor+$wc+$fixedOther+$pp+$software+$acquired+$newContractAsset+$newCloud+$growthAsset
        if([math]::Abs($capital-$exactCapital) -gt 0.000001){throw "Independent operating capital mismatch in $($d.Name) P$year."}
        [pscustomobject][ordered]@{
            Year=$year; Contract=$contract; Transactions=$tx; Services=$services; Revenue=$rev; AnnualRevenue=$annualContract+$annualTx+$annualServices
            Network=$network; Delivery=$costs[0]; Selling=$costs[1]; Research=$costs[2]; GA=$costs[3]; DA=$da; EBIT=$ebit; Margin=$ebit/$rev
            Float=$float; Interest=$interest; Fee=$financingFee; CashTax=$cashTax; BookNI=$pretax-$bookTax; NI=$commonIncome
            Plant=$plantSpend; Dev=$devSpend; WC=$wc; WCInvestment=$wc-$workingCapital; Other=$other; NetInvestment=$netReinvest
            NetBorrowing=$loanMovement; OCF=$distribution; PV=$dollarsToday; Debt=$debt; Capital=$capital; Equity=$capital-$debt
            NetLeverageProxy=($debt-$domesticOperatingCash)/($ebit+$da+$rev*(.077-.010*$year/10)+$float)
        }
        $priorVolume=$calendarVolume; $priorAnnualContract=$annualContract; $priorAnnualTx=$annualTx; $priorAnnualServices=$annualServices
        $workingCapital=$wc; $commission=$newContractAsset; $implementation=$newCloud
    }
    $final=$series[-1]
    $terminalEbit=$final.EBIT*(1+$g)
    $terminalNopat=($terminalEbit+$final.Float*(1+$g))*(1-$taxRate)
    $terminalInterest=$final.Debt*$d.Rates[-1]
    $terminalIncome=$terminalNopat-$terminalInterest*(1-$taxRate)
    $R=if($d.Moat){$moatReturn}else{$costOfEquity}
    $terminalInvestment=$terminalNopat*$g/$R
    $terminalBorrow=if($funding -eq 'NoBorrow'){0.0}elseif($null -ne $refinanceOverride){$terminalInvestment*$refinanceOverride}else{$terminalInvestment*$levShare}
    $terminalOwner=$terminalIncome-$terminalInvestment+$terminalBorrow
    $terminalPresent=$terminalOwner*[math]::Pow(1+$costOfEquity,-10)/($costOfEquity-$g)
    $terminalCapital=$final.Capital+$terminalInvestment
    $terminalDebt=$final.Debt+$terminalBorrow
    [pscustomobject]@{ Rows=$series; PresentOwner=$pv; PVTerminal=$terminalPresent; PerShare=($pv+$terminalPresent+$extra)/$shareCount
        TerminalRevenue=$final.Revenue*(1+$g); TerminalEBIT=$terminalEbit; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest
        TerminalNI=$terminalIncome; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOwner
        TerminalCapital=$terminalCapital; TerminalDebt=$terminalDebt; TerminalEquity=$terminalCapital-$terminalDebt; R=$R }
}

$audited=[ordered]@{}
$diagnosticSeries=[ordered]@{}
$results=foreach ($id in @('A','B','C','D','E','F','G','H')) {
    if($id -eq 'F') {
        $f=$cases.F
        $surplus=$f.EBITDA*$f.Multiple+$publishedSeptemberStakes*$f.MinorityRecovery-($startingDebt-$f.CumulativeDebtReduction)-$f.PriorityAndCosts
        $years=($f.Date-$valuationDate).Days/365.25
        $audited.F=[pscustomobject]@{Unfloored=$surplus; UnflooredPerShare=$surplus*[math]::Pow(1+$rate,-$years)/$shareCount; PerShare=[math]::Max(0.0,$surplus)*[math]::Pow(1+$rate,-$years)/$shareCount}
        [pscustomobject]@{ID=$id; Name=$f.Name; BeforeP=$f.P; AfterP=$f.P; Value=$audited.F.PerShare; Printed=0.0; P5=$null; P10=$null}
        continue
    }
    $d=if($id -eq 'H'){$stress}else{$cases[$id]}
    $val=Rebuild-Outcome $d $rate
    $audited[$id]=$val
    $diagnosticSeries[$id]=$val.Rows
    $before=if($id -eq 'H'){0.0}else{$d.P}
    $after=if($id -eq 'A'){$d.P-.05}else{$d.P}
    [pscustomobject]@{ ID=$id; Name=$d.Name; BeforeP=$before; AfterP=$after; Value=$val.PerShare; Printed=[math]::Round($val.PerShare,2)
        P5=$val.Rows[4].Revenue; P10=$val.Rows[9].Revenue }
}
$peakH=$audited.H.Rows|Sort-Object @{Expression='Margin';Descending=$true},Year|Select-Object -First 1
$HSensitivity=[pscustomobject]@{Low=(Rebuild-Outcome $stress ($rate-.01)).PerShare; High=(Rebuild-Outcome $stress ($rate+.01)).PerShare; NoBorrow=(Rebuild-Outcome $stress $rate 'NoBorrow').PerShare; Peak=(Rebuild-Outcome $stress $rate 'Original' $peakH).PerShare; PeakPeriod=$peakH.Year}
$beforePrinted=($results|ForEach-Object {[decimal]$_.BeforeP*[decimal]$_.Printed}|Measure-Object -Sum).Sum
$afterPrinted=($results|ForEach-Object {[decimal]$_.AfterP*[decimal]$_.Printed}|Measure-Object -Sum).Sum
$changePrinted=[math]::Round($afterPrinted,2)-[math]::Round($beforePrinted,2)
if ([decimal](($results|Measure-Object AfterP -Sum).Sum) -ne 1){throw 'Final probability mass must be 1.'}

if ($MyInvocation.InvocationName -ne '.') {
    [pscustomobject]@{ Rate=$rate; L=$levShare; OpeningDebt=$startingDebt; OpeningCash=$cash; Excess=$extra; Dilution=$shareCount; Q3Revenue=$q3Revenue; Q3EBIT=$q3Ebit; Q4Revenue=$q4Total; BeforePrinted=$beforePrinted; AfterPrinted=$afterPrinted; ChangePrinted=$changePrinted } | Format-List
    $results | Format-Table -AutoSize
    $HSensitivity | Format-List
    $audited.F | Format-List
    $audited.H.Rows | Format-Table -AutoSize
}

