param([switch]$CompareOnly)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '03-refute-inputs.ps1')
function Sum($numbers) {
    $amount=0.0
    foreach ($number in $numbers) { $amount += [double]$number }
    $amount
}
function Line($from,$to,$fraction) { $from*(1-$fraction)+$to*$fraction }
function Read-Driver($anchors,[int]$year) {
    if ($year -le 3) { return (Line $anchors[0] $anchors[1] (($year-1)/2)) }
    if ($year -le 6) { return (Line $anchors[1] $anchors[2] (($year-3)/3)) }
    Line $anchors[2] $anchors[3] (($year-6)/4)
}
function Expense($billed,$normal,$base,$rate,$variable,$year) {
    $fixedOutlay=[math]::Pow($base*[math]::Pow(1.025,$year),.18)*[math]::Pow($normal,.82)
    $rate*($billed*$variable+$fixedOutlay*(1-$variable))
}
function LocalRate($year) {
    switch ($year) { 1 { (.16548+.12)/2 }; 3 { .155 }; default { .12 } }
}
function Round-Price($value) { [math]::Round([decimal]$value,2,[MidpointRounding]::AwayFromZero) }

$balances = @{
    Debt=27.063-.641-.700
    NetAdvance=.350+1.004-.641
    Working=.545+3.826+(3.030-.350-1.004)+1.056-4.435-1.014
    Productive=3.367+4.274+5.190+30.953+2.885-.109+.050
    Liabilities=1.434+1.218
    NCI=.024
}
$capitalStart=$balances.NetAdvance+$balances.Working+$balances.Productive-$balances.Liabilities
$leverage=(27.063-.641)/($capitalStart-.050)
$excess=.950-.700+.705*.75+.096*.65+.107*.85+(1.122-.705-.096-.107)*.65+.109*.70
# September 10-Q Note 3, FY26 Q4 judgments explicitly shared with the model.
$base = @{
    SMB=(5.082+1.820-3.500*.85-.290)
    Enterprise=(1.657+.600-3.500*.06)
    Processing=(.763+.260-3.500*.09)
    Digital=(2.854+.960); Issuing=(2.393+.915); Banking=(1.741+.635)
    Postage=(1.025+.390); Advances=.390; Clover=3.400
}
$baseSales=Sum $base.Values
$merchantBase=$base.SMB+$base.Enterprise+$base.Processing+$base.Clover+$base.Advances
$financialBase=$base.Digital+$base.Issuing+$base.Banking
$Q4Merchant=1.820+.600+.260
$Q4 = @{
    Clover=($Q4Merchant*3.400/$merchantBase)
    SMB=(1.820-$Q4Merchant*(3.500*.85+.290)/$merchantBase)
    Enterprise=(.600-$Q4Merchant*(3.500*.06)/$merchantBase)
    Processing=(.260-$Q4Merchant*(3.500*.09)/$merchantBase)
    Advances=($Q4Merchant*.39/$merchantBase)
    Digital=.960; Issuing=.915; Banking=.635; Postage=.390
}
$priorQ4=12/92
$newQ4=$priorQ4*.265
$merchantCostRates=@(.144,.360,.077,.081,.052)
$financialCostRates=@(.227,.081,.053,.187,.061)
$growthLines=@('SMB','Enterprise','Processing','Digital','Issuing','Banking','Postage')
$cycleFractions=@(0.0,0.0,1.0,.22,0.0,0.0,0.0,0.0,0.0,0.0)
$termPhase=@(0,0,0,0,0,0,0,.25,.55,1)
$oldCouponDollars=@(for ($j=0;$j -lt 10;$j++) { $Maturity[$j]*$MaturingCoupon[$j] })
$filedCouponDollars=@(for ($j=1;$j -le 10;$j++) {
    Sum @(foreach ($note in $Notes) { if ($note[0] -eq $j) { $note[1]*$note[2] } })
})
for ($j=1;$j -le 10;$j++) {
    $principal=Sum @(foreach ($note in $Notes) { if ($note[0] -eq $j) { $note[1] } })
    if ([math]::Abs($Maturity[$j-1]-$principal) -gt .000001) { throw "Reported principal discrepancy at $j." }
}

function Forecast($id,$case,[bool]$classify) {
    $steadySales=$base.Clone()
    $previous=$base.Clone()
    $location=1.0; $ticket=1.0; $yield=1.0; $attach=1.0
    $priorAllSales=$baseSales
    for ($yr=1;$yr -le 10;$yr++) {
        $cycle=$cycleFractions[$yr-1]
        $runOff=[math]::Min(1.0,$yr/6.0)
        $phase=[math]::Min(1.0,($yr-1)/5.0)
        $mature=($yr-1)/9.0
        $location *= 1+(Read-Driver $case.CloverLoc $yr)
        $ticket *= 1+(Read-Driver $case.CloverTicket $yr)
        $yield *= 1+(Read-Driver $case.FeeYield $yr)
        $attach *= 1+(Read-Driver $case.Attach $yr)
        $paymentRevenue=3.4*.76*$location*$ticket*$yield
        $softwareRevenue=3.4*.24*$location*$attach
        $current=@{ Clover=(($paymentRevenue+$softwareRevenue)*(1-.05*$cycle)) }
        foreach ($line in $growthLines) {
            $drift=$TerminalGrowth
            if ($line -ne 'Postage') { $drift=Read-Driver $case[$line] $yr }
            $steadySales[$line] *= 1+$drift
            $current[$line]=$steadySales[$line]*(1+$cycle*$CycleSales[$line])
        }
        $advanceNormalization=(Line 1 $case.AdvanceScale $runOff)*(1-.08*$cycle)
        $merchantLoans=.350*$advanceNormalization*[math]::Pow($location*$ticket,.55)
        $settlementLoans=1.004*$advanceNormalization*[math]::Pow(($steadySales.SMB+$steadySales.Enterprise)/($base.SMB+$base.Enterprise),.75)
        $localDebt=$settlementLoans*.641/1.004
        $current.Advances=($merchantLoans*.30*(1-.06*$runOff)+$settlementLoans*.29*(1-.14*$runOff))*(1-.05*$cycle)
        $sales=@{}
        foreach ($line in $current.Keys) {
            $old=$previous[$line]*$newQ4
            if ($yr -eq 1) { $old=$Q4[$line]*$priorQ4 }
            $sales[$line]=$current[$line]*(1-$newQ4)+$old
        }
        $mSales=$sales.Clover+$sales.SMB+$sales.Enterprise+$sales.Processing+$sales.Advances
        $fSales=$sales.Digital+$sales.Issuing+$sales.Banking
        $salesAll=$mSales+$fSales+$sales.Postage
        $normalM=$paymentRevenue+$softwareRevenue+$steadySales.SMB+$steadySales.Enterprise+$steadySales.Processing+$current.Advances
        $normalF=$steadySales.Digital+$steadySales.Issuing+$steadySales.Banking
        $mPeople=Expense $mSales $normalM $merchantBase $merchantCostRates[0] .52 $yr
        $mDistribution=$mSales*($merchantCostRates[1]+$case.CostDeltas[0]*$phase+.0045*$cycle)
        $mOther=(Expense $mSales $normalM $merchantBase ($merchantCostRates[2]+$case.CostDeltas[2]*$phase) .45 $yr)+.028*$cycle
        $mShared=Expense $mSales $normalM $merchantBase $merchantCostRates[3] .38 $yr
        $mDA=$mSales*(Line $merchantCostRates[4] .047 $mature)
        $fPeople=Expense $fSales $normalF $financialBase $financialCostRates[0] .48 $yr
        $fVendors=$fSales*($financialCostRates[1]+$case.CostDeltas[1]*$phase)
        $fOther=(Expense $fSales $normalF $financialBase ($financialCostRates[2]+$case.CostDeltas[3]*$phase) .57 $yr)+$fSales*.0025*$cycle
        $fShared=Expense $fSales $normalF $financialBase $financialCostRates[3] .34 $yr
        $fDA=$fSales*(Line $financialCostRates[4] .055 $mature)
        $corpDA=Line 1.0 ($salesAll*.048) $mature
        $purchased=$LegacyAmortization[$yr-1]
        $localInterest=$localDebt*(LocalRate $yr)
        $projectSavings=$case.Savings*(Read-Driver @(.20,.70,1.0,1.0) $yr)*[math]::Pow(1.025,[math]::Max(0,$yr-6))
        $overhaul=Read-Driver @(.40,.23,.09,.08) $yr
        $remediation=0.0
        $settlement=0.0
        if ($case.Legal -gt 0) {
            $remediationPath=@(.10,.19,.08,.04)
            if ($case.ContainsKey('Remediation')) { $remediationPath=$case.Remediation }
            $remediation=Read-Driver $remediationPath $yr
            if ($yr -eq 2) { $settlement=$case.Legal }
        }
        $mProfit=$mSales-(Sum @($mPeople,$mDistribution,$mOther,$mShared,$mDA,$localInterest))+.38*$projectSavings
        $fProfit=$fSales-(Sum @($fPeople,$fVendors,$fOther,$fShared,$fDA))+.48*$projectSavings
        $corpProfit=-.43*[math]::Pow(1.025,$yr)-$overhaul-$remediation-$corpDA-$purchased+.14*$projectSavings
        if ($yr -eq 1) {
            $mProfit=(1-$newQ4)*$mProfit+$priorQ4*$Q4UnderlyingEbit[0]
            $fProfit=(1-$newQ4)*$fProfit+$priorQ4*$Q4UnderlyingEbit[1]
            $corpProfit=(1-$newQ4)*$corpProfit+$priorQ4*$Q4UnderlyingEbit[2]
        }
        $profit=$mProfit+$fProfit+$corpProfit
        $trendCapex=$case.CapexBoost*(1-$mature)
        $capitalSpend=$mSales*((Line .125 $case.CapexEnd[0] $mature)+$trendCapex-.005*$cycle)
        $capitalSpend+=$fSales*((Line .123 $case.CapexEnd[1] $mature)+.7*$trendCapex)+$salesAll*(Line .008 .007 $mature)
        $deferredAsset=$salesAll*($ContractBalance/$baseSales+.002*$case.CapexBoost/.010*$phase)
        $assets=$salesAll*(3.826/$baseSales+$case.WC+(3.030-.350-1.004)/$baseSales)
        $working=.545*[math]::Pow(1.032,$yr)+$assets-$salesAll*(4.435+1.014)/$baseSales
        $da=$mDA+$fDA+$corpDA+$purchased
        $contractAmort=0.0
        if ($classify) {
            $contractAmort=$mSales*$MerchantContractAmortRatio+$fSales*$FinancialContractAmortRatio
            $da += $contractAmort
        } else { $working += $deferredAsset; $deferredAsset=0.0 }
        [pscustomobject]@{
            ID=$id; Period=$yr; Revenue=$salesAll; AdjustedRevenue=($salesAll-$sales.Postage); Growth=($salesAll/$priorAllSales-1)
            Merchant=$mSales; Financial=$fSales; MProfit=$mProfit; FProfit=$fProfit; CorpProfit=$corpProfit
            EBIT=$profit; Margin=($profit/$salesAll); Capex=$capitalSpend; Dep=$da; ContractAmort=$contractAmort
            ContractAsset=$deferredAsset; Working=$working; NetAdvances=($merchantLoans+$settlementLoans-$localDebt)
            CustomerAdditions=($salesAll*(Line .004 $case.OtherEnd $mature))
            Penalty=$settlement; LossTiming=$remediation; Fee=$yield; LocalInterest=$localInterest; LocalDebt=$localDebt
            LegacyAmort=$purchased; Transformation=$overhaul; SalesLines=$sales
            MCashCosts=@($mPeople,$mDistribution,$mOther,$mShared); FCashCosts=@($fPeople,$fVendors,$fOther,$fShared)
        }
        $previous=$current
        $priorAllSales=$salesAll
    }
}
function Price-Path($id,$case,$forecast,[double]$rate,[bool]$newCoupons,[bool]$classification,$mode='Base',$peak=$null) {
    $couponCash=$oldCouponDollars
    if ($newCoupons) { $couponCash=$filedCouponDollars }
    $R=$rate
    $explicitR=$DiscountRate
    if ($case.Right -eq 1) { $R=$MoatReturn; $explicitR=$MoatReturn }
    $capital=$capitalStart
    $debt=$balances.Debt
    $interest=$debt*$OpeningCorporateRate
    $common=$capital-$debt-$balances.NCI
    $working=$balances.Working
    $productive=$balances.Productive
    $advances=$balances.NetAdvance
    $contractNet=0.0
    if ($classification) {
        $contractNet=$ContractBalance
        $working-=$contractNet
        $productive+=$contractNet
    }
    $pv=0.0
    $rows=foreach ($period in $forecast) {
        $y=$period.Period
        $sales=$period.Revenue
        $margin=$period.Margin; $capex=$period.Capex; $da=$period.Dep; $nextWC=$period.Working
        if ($mode -eq 'Peak') {
            $margin=$peak.Margin
            $capex=$sales*$peak.Capex/$peak.Revenue
            $da=$sales*$peak.Dep/$peak.Revenue
            $nextWC=$sales*$peak.Working/$peak.Revenue
        }
        $op=$sales*$margin
        $taxable=$op-$interest
        $tax=[math]::Max(0.0,$taxable*($TaxRate+$CashTaxTimingPremium[$y-1])-$TaxRelief[$y-1])
        $nonControl=$sales*$MinorityProfitRate
        $profit=$taxable-$period.Penalty-$tax-$nonControl
        $newContracts=$period.ContractAsset-$contractNet+$period.ContractAmort
        if ($mode -eq 'Peak' -and $classification) {
            $newContracts=$period.ContractAsset-$contractNet+$sales*$peak.ContractAmort/$peak.Revenue
        }
        $changeWC=$nextWC-$working
        $advanceInvest=$period.NetAdvances-$advances
        $otherGross=$period.CustomerAdditions+$newContracts+$advanceInvest
        $organicInvestment=$capex-$da+$changeWC+$otherGross
        if ($mode -ne 'Peak') {
            $phase=$termPhase[$y-1]
            $target=($TerminalGrowth/$explicitR)*$op*(1-$TaxRate)
            $increment=$phase*($target-$organicInvestment)
            $capex+=$increment
            $organicInvestment+=$increment
        }
        $assetSale=0.0
        if ($id -eq 'H' -and $y -eq $SalePeriod) { $assetSale=$SaleCash }
        $investment=$organicInvestment-$assetSale
        $borrow=$leverage*$organicInvestment
        if ($mode -eq 'NoDebt') { $borrow=[math]::Min(0.0,$borrow) }
        $borrow-=$assetSale
        $owner=$profit-$investment+$borrow
        $yearPV=$owner/[math]::Pow(1+$rate,$y)
        $pv+=$yearPV
        $interestRate=$interest/$debt
        $refi=$NewDebtBaseRate+$case.Spread
        if ($y -eq $CyclePeriod) { $refi += .004 }
        $additionCoupon=$interestRate
        if ($borrow -ge 0) { $additionCoupon=$refi }
        $retired=[math]::Min([double]$Maturity[$y-1],$debt)
        $rolledInterest=$interest+$retired*($refi-$couponCash[$y-1]/$Maturity[$y-1])+$borrow*$additionCoupon
        $openingDebt=$debt
        $debt+=$borrow
        $working=$nextWC
        $advances=$period.NetAdvances
        $contractNet=$period.ContractAsset
        $productive+=$capex-$da+$period.CustomerAdditions+$newContracts-$assetSale
        $capital=$working+$advances+$productive-$balances.Liabilities
        $common+=$profit-$owner
        $error=$capital-$debt-$common-$balances.NCI
        if ([math]::Abs($error) -gt 1e-8) { throw "Balance fails for $id $mode P$y." }
        [pscustomobject]@{
            ID=$id; Period=$y; Revenue=$sales; AdjustedRevenue=$period.AdjustedRevenue; Growth=$period.Growth
            Merchant=$period.Merchant; Financial=$period.Financial; MProfit=$period.MProfit; FProfit=$period.FProfit; CorpProfit=$period.CorpProfit
            EBIT=$op; Margin=$margin; Dep=$da; ContractAmort=$period.ContractAmort
            Interest=$interest; Tax=$tax; NCI=$nonControl; NetIncome=$profit; Penalty=$period.Penalty
            Capex=$capex; WCInvestment=$changeWC; Other=($otherGross-$assetSale); ContractSpend=$newContracts; Proceeds=$assetSale; Investment=$investment
            Borrowing=$borrow; Owner=$owner; PV=$yearPV; Working=$working; Advances=$advances; Productive=$productive
            OperatingLiabilities=$balances.Liabilities; Capital=$capital; OpeningDebt=$openingDebt; Debt=$debt; Common=$common; Check=$error
            LegacyAmort=$period.LegacyAmort; Transformation=$period.Transformation; Remediation=$period.LossTiming
            Covenant=(($debt+$period.LocalDebt+.262-.193)/($op+$da+.019*$sales+$period.LocalInterest)) }
        $interest=$rolledInterest
    }
    $last=$rows[-1]
    $terminalSales=$last.Revenue*(1+$TerminalGrowth)
    $terminalEbit=$terminalSales*$last.Margin
    $terminalTax=($terminalEbit-$interest)*$TaxRate
    $terminalProfit=$terminalEbit-$interest-$terminalTax-$terminalSales*$MinorityProfitRate
    $nopat=$terminalEbit*(1-$TaxRate)
    $terminalInvestment=$nopat*$TerminalGrowth/$R
    $terminalDebt=$leverage*$terminalInvestment
    if ($mode -eq 'NoDebt') { $terminalDebt=0.0 }
    $terminalOwner=$terminalProfit-$terminalInvestment+$terminalDebt
    $terminalPV=$terminalOwner/(($rate-$TerminalGrowth)*[math]::Pow(1+$rate,10))
    [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Weight; Value=(1000*($pv+$terminalPV+$excess)/$DilutedShares)
        ExplicitPV=$pv; TerminalPV=$terminalPV; TerminalRevenue=$terminalSales; TerminalEbit=$terminalEbit
        TerminalInterest=$interest; TerminalNI=$terminalProfit; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalDebt
        NOPAT=$nopat; TerminalOwner=$terminalOwner; R=$R; Rows=@($rows)
        PeakPeriod=($rows | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1).Period }
}

$scenarioOrder=@($Scenario.Keys)
$original=[ordered]@{}; $withCoupons=[ordered]@{}; $audit=[ordered]@{}; $sensitivities=@()
foreach ($id in $scenarioOrder) {
    $case=$Scenario[$id]
    $operations=@(Forecast $id $case $false)
    $original[$id]=Price-Path $id $case $operations $DiscountRate $false $false
    $withCoupons[$id]=Price-Path $id $case $operations $DiscountRate $true $false
    # Base holding and accounting classification verified independently.
    $gross=@(Forecast $id $case $true)
    $audit[$id]=Price-Path $id $case $gross $DiscountRate $true $true
}
$oldEv=4.15*5.60
$oldClaims=$balances.Debt-.70+.30+.55+.20
$oldRecovery=$oldEv+.12+.40-$oldClaims
$original['X']=[pscustomobject]@{ ID='X'; Name=$Workout.Name; Probability=$Workout.Weight; Value=0.0 }
$before=Sum @(foreach ($row in $original.Values) { $row.Probability*$row.Value })
$afterRefi=Sum @(foreach ($row in $audit.Values) { $row.Probability*$row.Value })
$Scenario.A.Weight-=($SecurityCase.Weight+$SaleCaseWeight)
$Scenario['G']=$SecurityCase
$divest=$Scenario.A.Clone()
$divest.Name='Debit Network Sale'
$divest.Weight=$SaleCaseWeight
$Scenario['H']=$divest
foreach ($id in $Scenario.Keys) {
    $case=$Scenario[$id]
    $annual=@(Forecast $id $case $true)
    $price=Price-Path $id $case $annual $DiscountRate $true $true
    $audit[$id]=$price
    $maxMargin=$price.Rows | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    $sensitivities += [pscustomobject]@{
        ID=$id
        Minus100=(Price-Path $id $case $annual ($DiscountRate-.01) $true $true).Value
        Plus100=(Price-Path $id $case $annual ($DiscountRate+.01) $true $true).Value
        NoBorrow=(Price-Path $id $case $annual $DiscountRate $true $true 'NoDebt').Value
        Peak=(Price-Path $id $case $annual $DiscountRate $true $true 'Peak' $maxMargin).Value
        PeakYear=$maxMargin.Period }
}
$audit['X']=$original['X']
$sensitivities += [pscustomobject]@{ ID='X'; Minus100=0; Plus100=0; NoBorrow=0; Peak=0; PeakYear=0 }
$table=@(foreach ($outcome in $audit.Values) {
    [pscustomobject]@{ ID=$outcome.ID; Name=$outcome.Name; Probability=[decimal]$outcome.Probability; FairValue=(Round-Price $outcome.Value) }
})
$probability=[decimal]0
$weighted=[decimal]0
foreach ($row in $table) { $probability+=$row.Probability; $weighted+=$row.Probability*$row.FairValue }
$fullValue=Sum @(foreach ($row in $audit.Values) { $row.Probability*$row.Value })
if ($probability -ne 1 -or (Round-Price $weighted) -ne (Round-Price $fullValue)) { throw 'Probability or displayed-value reconciliation failed.' }
$p5p10=foreach ($id in $Scenario.Keys) {
    $c=$Scenario[$id]
    if ($id -eq 'H') { $c.Size=$Scenario.A.Size }
    [pscustomobject]@{ ID=$id; P5=$audit[$id].Rows[4].Revenue; Gap5=($audit[$id].Rows[4].Revenue/$c.Size[0]-1)
        P10=$audit[$id].Rows[9].Revenue; Gap10=($audit[$id].Rows[9].Revenue/$c.Size[1]-1); ExitGrowth=$audit[$id].Rows[9].Growth }
}
[pscustomobject]@{
    Before=$before; CouponEffect=($afterRefi-$before)
    SecurityEffect=($SecurityCase.Weight*($audit.G.Value-$audit.A.Value))
    SaleEffect=($SaleCaseWeight*($audit.H.Value-$audit.A.Value))
    ExactWeighted=$fullValue; PrintedWeighted=$weighted; Shares=$DilutedShares; Probability=$probability
    ExcessAssets=$excess; DebtFraction=$leverage; WorkoutUnflooredB=$oldRecovery
    WorkoutUnflooredPerShare=(1000*$oldRecovery/([math]::Pow(1+$DiscountRate,3)*$DilutedShares))
} | Format-List
$table | Format-Table -AutoSize
$p5p10 | Format-Table -AutoSize
$sensitivities | Format-Table -AutoSize
if ($CompareOnly) { return }
$allRows=@(foreach ($id in $Scenario.Keys) { $audit[$id].Rows })
$allRows | Export-Csv .\03-refute-annual.csv -NoTypeInformation -Encoding UTF8
$audit.Values | Select-Object -Property * -ExcludeProperty Rows | Export-Csv .\03-refute-terminal.csv -NoTypeInformation -Encoding UTF8
$table | Export-Csv .\03-refute-outcomes.csv -NoTypeInformation -Encoding UTF8
$sensitivities | Export-Csv .\03-refute-sensitivities.csv -NoTypeInformation -Encoding UTF8
. (Join-Path $PSScriptRoot '03-refute-tables.ps1')
