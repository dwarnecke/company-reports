param([switch]$PrintAll)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Total($values) { [double](($values | Measure-Object -Sum).Sum) }
function Mix($from, $to, $fraction) { $from + ($to - $from) * $fraction }
function Driver($path, $period) {
    for ($index=1; $index -lt $AnchorPeriods.Count; $index++) {
        if ($period -le $AnchorPeriods[$index]) {
            $elapsed = ($period - $AnchorPeriods[$index-1])/($AnchorPeriods[$index]-$AnchorPeriods[$index-1])
            return (Mix $path[$index-1] $path[$index] $elapsed)
        }
    }
    throw 'Forecast period exceeds driver path.'
}
function CapacityCost($base, $billed, $underlying, $ratio, $variable, $period) {
    $inflatedBase = $base * [math]::Pow(1+$OperatingCostInflation,$period)
    $capacityScale = [math]::Pow($underlying/$inflatedBase,$FixedPersonnelRetention)
    $ratio*($variable*$billed + (1-$variable)*$inflatedBase*$capacityScale)
}
function RefiSpread($assumptions, $period) {
    if ($period -eq $CyclePeriod) { return ($assumptions.Spread+$CycleCreditSpread) }
    $assumptions.Spread
}
function SecuredFundingRate($period) {
    if ($period -eq $CyclePeriod) { return ($NormalizedLocalFundingCost + .035) }
    if ($period -eq 1) { return (($SubsidiaryFinancingCost+$NormalizedLocalFundingCost)/2) }
    $NormalizedLocalFundingCost
}

$balanceCheck = $September.Assets - $September.TotalLiabilities - $September.TotalEquity
if ([math]::Abs($balanceCheck) -gt 0.000001) { throw 'Filed balance sheet does not balance.' }
$workingBase = [ordered]@{
    Cash=($September.AvailableCash+$September.UnavailableCash)
    Trade=$September.TradeReceivables
    Prepaid=($September.OtherCurrentAssets-$September.MerchantAdvances-$September.SettlementAdvances)
    Contracts=$September.ContractCosts; Payable=$September.Payables
    Deferred=($September.CurrentContractLiabilities+$September.LongContractLiabilities)
}
$wc0 = $workingBase.Cash+$workingBase.Trade+$workingBase.Prepaid+$workingBase.Contracts-$workingBase.Payable-$workingBase.Deferred
$advances0 = $September.MerchantAdvances+$September.SettlementAdvances-$September.LocalAdvanceFunding
$longAssets0 = $September.Property+$September.CustomerIntangibles+$September.OtherIntangibles+$September.OtherLongAssets+$September.Goodwill-$September.OtherInvestments
$investedCapitalSep = $wc0+$advances0+$longAssets0-$StartingLongNet
$debtSep = $September.Debt-$September.LocalAdvanceFunding
$openingDebt = $debtSep-$StubDebtPaydown
$openingLongAssets = $longAssets0+$StubOperatingInvestment
$bookInvestments = $September.Affiliates+$September.OtherInvestments
$unassignedAffiliate = $September.Affiliates-$September.MerchantAlliances-$September.LendingJVs-$September.MoneyPass
$investmentBook = @($September.MerchantAlliances,$September.LendingJVs,$September.MoneyPass,$unassignedAffiliate,$September.OtherInvestments)
$excessInvestments = Total @(for ($i=0; $i -lt $investmentBook.Count; $i++) { $investmentBook[$i]*$InvestmentRecovery[$i] })
$excessCash = $StubFreeCash-$StubDebtPaydown
$excessAssets = $excessInvestments+$excessCash
$Leverage = $debtSep/$investedCapitalSep
$openOperatingCommon = $investedCapitalSep+$StubOperatingInvestment-$openingDebt-$September.MinorityEquity
if ([math]::Abs($investedCapitalSep - ($debtSep+$September.TotalEquity-$bookInvestments)) -gt .000001) { throw 'Invested-capital bridge failed.' }

$baseFY = [ordered]@{}; $q4FY25=[ordered]@{}
foreach ($line in $Q4RevenueFY26.Keys) {
    $baseFY[$line] = $ReportedNineMonths26[$line]+$Q4RevenueFY26[$line]
    $q4FY25[$line] = $ReportedFY25[$line]-$ReportedNineMonths25[$line]
}
$baseFYRevenue = Total $baseFY.Values
$baseMerchant = $baseFY.Small+$baseFY.Enterprise+$baseFY.Processing
$baseFinancial = $baseFY.Digital+$baseFY.Issuing+$baseFY.Banking
$q4ActualMerchant = $Q4RevenueFY26.Small+$Q4RevenueFY26.Enterprise+$Q4RevenueFY26.Processing
$q4ActualFinancial = $Q4RevenueFY26.Digital+$Q4RevenueFY26.Issuing+$Q4RevenueFY26.Banking
$q4Amount = Total $Q4RevenueFY26.Values
$q4NormalizedM = .840
$q4NormalizedF = .990
$q4NormalizedCorporate = -.622
$stubPortion = $StubRemainingDays/$StubAnnualQuarterDays
$annualQ4Weight = $FY27Q4ShareOfYear*$stubPortion
$cloverWithoutAdvances = $StartingClover - .100
$cloverStartingVAS = $cloverWithoutAdvances*$StartingCloverVASShare
$cloverStartingFee = $cloverWithoutAdvances-$cloverStartingVAS
$baseRevenueLines = [ordered]@{
    Clover=$cloverWithoutAdvances
    SMB=($baseFY.Small - $StartingClover*$StartingCloverBusinessMix[0] - ($StartingAdvanceTotalRevenue-.100))
    Enterprise=($baseFY.Enterprise - $StartingClover*$StartingCloverBusinessMix[1])
    Processing=($baseFY.Processing - $StartingClover*$StartingCloverBusinessMix[2])
    Advances=$StartingAdvanceTotalRevenue; Digital=$baseFY.Digital; Issuing=$baseFY.Issuing; Banking=$baseFY.Banking; Postage=$baseFY.Postage
}

function Get-RevenuePath($assumptions) {
    $underlying = @{}
    foreach ($line in @('SMB','Enterprise','Processing','Digital','Issuing','Banking','Postage')) { $underlying[$line]=$baseRevenueLines[$line] }
    $cloverLocations=1.0; $cloverTicket=1.0; $cloverYield=1.0; $cloverAttach=1.0
    $previous = $baseRevenueLines
    $forecast = for ($period=1; $period -le $LastPeriod; $period++) {
        $cycle = 0.0
        if ($period -eq $CyclePeriod) { $cycle=1.0 }
        if ($period -eq ($CyclePeriod+1)) { $cycle=$CycleRecoveryFraction }
        $phase = [math]::Min(1.0,$period/6.0)
        $cloverLocations *= 1+(Driver $assumptions.CloverLoc $period)
        $cloverTicket *= 1+(Driver $assumptions.CloverTicket $period)
        $cloverYield *= 1+(Driver $assumptions.FeeYield $period)
        $cloverAttach *= 1+(Driver $assumptions.Attach $period)
        $cloverFee = $cloverStartingFee*$cloverLocations*$cloverTicket*$cloverYield
        $cloverVAS = $cloverStartingVAS*$cloverLocations*$cloverAttach
        $current = [ordered]@{ Clover=(($cloverFee+$cloverVAS)*(1+$cycle*$CycleSales.Clover)) }
        foreach ($line in @('SMB','Enterprise','Processing','Digital','Issuing','Banking')) {
            $underlying[$line] *= 1+(Driver $assumptions[$line] $period)
            $current[$line] = $underlying[$line]*(1+$cycle*$CycleSales[$line])
        }
        $underlying.Postage *= 1+$TerminalGrowth
        $current.Postage=$underlying.Postage*(1+$cycle*$CycleSales.Postage)
        $advanceScaled = Mix 1 $assumptions.AdvanceScale $phase
        $scaledMerchant = $advanceScaled * [math]::Pow(($cloverLocations*$cloverTicket),.55)
        $scaledSettlement = $advanceScaled * [math]::Pow(($underlying.SMB+$underlying.Enterprise)/($baseRevenueLines.SMB+$baseRevenueLines.Enterprise),.75)
        $merchantAdvance = $September.MerchantAdvances*$scaledMerchant*(1-$cycle*$FundedAdvanceCycleShock)
        $settlementAdvance = $September.SettlementAdvances*$scaledSettlement*(1-$cycle*$FundedAdvanceCycleShock)
        $localFunding = $settlementAdvance*$AdvanceFundingRatio
        $settlementYield = $StartingSettlementAdvanceYield*(1-.14*$phase) # remove exceptional inflation-linked monetization.
        $merchantYield = $StartingMerchantAdvanceYield*(1-.06*$phase)
        $current.Advances = ($merchantAdvance*$merchantYield+$settlementAdvance*$settlementYield)*(1-.05*$cycle)
        $blended = [ordered]@{}
        foreach ($line in $current.Keys) {
            if ($period -eq 1) {
                # Q4 2026 uses disclosed FY25 sub-line seasonality plus the continuing Q4 forecast.
                $q4Revenue = $q4Amount*$baseRevenueLines[$line]/$baseFYRevenue
                if ($line -in @('Digital','Issuing','Banking','Postage')) { $q4Revenue = $Q4RevenueFY26[$line] }
                if ($line -eq 'Clover') { $q4Revenue = $q4ActualMerchant*$baseRevenueLines.Clover/$baseMerchant }
                if ($line -eq 'SMB') { $q4Revenue = $Q4RevenueFY26.Small - ($q4ActualMerchant*$StartingClover/$baseMerchant)*$StartingCloverBusinessMix[0] - $q4ActualMerchant*($StartingAdvanceTotalRevenue-.100)/$baseMerchant }
                if ($line -eq 'Enterprise') { $q4Revenue = $Q4RevenueFY26.Enterprise - ($q4ActualMerchant*$StartingClover/$baseMerchant)*$StartingCloverBusinessMix[1] }
                if ($line -eq 'Processing') { $q4Revenue = $Q4RevenueFY26.Processing - ($q4ActualMerchant*$StartingClover/$baseMerchant)*$StartingCloverBusinessMix[2] }
                if ($line -eq 'Advances') { $q4Revenue = $q4ActualMerchant*$StartingAdvanceTotalRevenue/$baseMerchant }
                $blended[$line]=$current[$line]*(1-$annualQ4Weight)+$q4Revenue*$stubPortion
            } else { $blended[$line]=Mix $current[$line] $previous[$line] $annualQ4Weight }
        }
        $previous=$current
        $gross = Total $blended.Values
        [pscustomobject]@{ Period=$period; EndDate=$ValuationDate.AddYears($period).ToString('yyyy-MM-dd'); Revenue=$gross
            M=($blended.Clover+$blended.SMB+$blended.Enterprise+$blended.Processing+$blended.Advances)
            F=($blended.Digital+$blended.Issuing+$blended.Banking); Postage=$blended.Postage; Business=$blended
            UnderlyingM=($cloverFee+$cloverVAS+$underlying.SMB+$underlying.Enterprise+$underlying.Processing+$current.Advances)
            UnderlyingF=($underlying.Digital+$underlying.Issuing+$underlying.Banking); FiscalRevenue=(Total $current.Values)
            GPV=($StartingCloverGPV*$cloverLocations*$cloverTicket*(1+$cycle*$CycleSales.Clover)); CloverYield=($cloverStartingFee/$StartingCloverGPV*$cloverYield)
            CloverVAS=$cloverVAS; Cycle=$cycle; LocalFunding=$localFunding; GrossAdvances=($merchantAdvance+$settlementAdvance) }
    }
    $forecast
}

function Get-OperatingPath($assumptions) {
    $previousRevenue=$baseFYRevenue
    foreach ($r in (Get-RevenuePath $assumptions)) {
        $p=$r.Period
        $phase=[math]::Min(1.0,($p-1)/5.0)
        $terminalPhase=($p-1)/($LastPeriod-1)
        $costM = [ordered]@{
            Personnel=(CapacityCost $baseMerchant $r.M $r.UnderlyingM $StartingCostM.Personnel .52 $p)
            Direct=($r.M*($StartingCostM.Direct+$assumptions.CostDeltas[0]*$phase+$r.Cycle*$MerchantDirectCycleLoss))
            Other=((CapacityCost $baseMerchant $r.M $r.UnderlyingM ($StartingCostM.Other+$assumptions.CostDeltas[2]*$phase) .45 $p)+$r.Cycle*$AdvanceLossCycle)
            Allocated=(CapacityCost $baseMerchant $r.M $r.UnderlyingM $StartingCostM.Allocated .38 $p)
            DA=($r.M*(Mix $StartingCostM.DA .047 $terminalPhase))
            AdvanceFunding=($r.LocalFunding*(SecuredFundingRate $p))
        }
        $costF = [ordered]@{
            Personnel=(CapacityCost $baseFinancial $r.F $r.UnderlyingF $StartingCostF.Personnel .48 $p)
            Direct=($r.F*($StartingCostF.Direct+$assumptions.CostDeltas[1]*$phase))
            Other=((CapacityCost $baseFinancial $r.F $r.UnderlyingF ($StartingCostF.Other+$assumptions.CostDeltas[3]*$phase) .57 $p)+$r.F*$r.Cycle*$FinancialCycleCost)
            Allocated=(CapacityCost $baseFinancial $r.F $r.UnderlyingF $StartingCostF.Allocated .34 $p)
            DA=($r.F*(Mix $StartingCostF.DA .055 $terminalPhase))
        }
        $grossSavings=$assumptions.Savings*(Driver @(.20,.70,1,1) $p)*[math]::Pow(1.025,[math]::Max(0,$p-6))
        $totalTransformation=Driver @(.40,.23,.09,.08) $p
        $remediation=0.0; $penalty=0.0
        if ($assumptions.Legal -gt 0) {
            $remediation=Driver @(.10,.19,.08,.04) $p
            if ($p -eq 2) { $penalty=$assumptions.Legal }
        }
        $legacy=$LegacyAmortization[$p-1]
        $corporateDA=(Mix $CorporateDAFirst ($r.Revenue*$CorporateDATerminalRate) $terminalPhase)
        $corpRecurring=$CoreSharedCashCost*[math]::Pow(1+$OperatingCostInflation,$p)
        $mEbit=$r.M-(Total $costM.Values)+.38*$grossSavings
        $fEbit=$r.F-(Total $costF.Values)+.48*$grossSavings
        $corpEbit=-$corpRecurring-$totalTransformation-$remediation-$corporateDA-$legacy+.14*$grossSavings
        if ($p -eq 1) {
            $mEbit += $q4NormalizedM*$stubPortion-$mEbit*$annualQ4Weight
            $fEbit += $q4NormalizedF*$stubPortion-$fEbit*$annualQ4Weight
            $corpEbit += $q4NormalizedCorporate*$stubPortion-$corpEbit*$annualQ4Weight
        }
        $ebit=$mEbit+$fEbit+$corpEbit
        $ebitdaDA=$costM.DA+$costF.DA+$corporateDA+$legacy
        $operatingCash=$workingBase.Cash*[math]::Pow(1+$CashFloorGrowth,$p)
        $cashAndWorking = [ordered]@{
            Cash=$operatingCash
            Trade=($r.Revenue*($workingBase.Trade/$baseFYRevenue+$WorkingCapitalRatioAdjustments.Trade+$assumptions.WC))
            Prepaid=($r.Revenue*($workingBase.Prepaid/$baseFYRevenue+$WorkingCapitalRatioAdjustments.Prepaid))
            Contracts=($r.Revenue*($workingBase.Contracts/$baseFYRevenue+$WorkingCapitalRatioAdjustments.Contracts+.002*$assumptions.CapexBoost/.010*$phase))
            Payable=($r.Revenue*($workingBase.Payable/$baseFYRevenue+$WorkingCapitalRatioAdjustments.Payable))
            Deferred=($r.Revenue*($workingBase.Deferred/$baseFYRevenue+$WorkingCapitalRatioAdjustments.Deferred))
        }
        $working=$cashAndWorking.Cash+$cashAndWorking.Trade+$cashAndWorking.Prepaid+$cashAndWorking.Contracts-$cashAndWorking.Payable-$cashAndWorking.Deferred
        $earlyBoost=$assumptions.CapexBoost*(1-$terminalPhase)
        $capexM=$r.M*((Mix .125 $assumptions.CapexEnd[0] $terminalPhase)+$earlyBoost-.005*$r.Cycle)
        $capexF=$r.F*((Mix .123 $assumptions.CapexEnd[1] $terminalPhase)+.7*$earlyBoost)
        $capexShared=$r.Revenue*(Mix .008 .007 $terminalPhase)
        $customerAssets=$r.Revenue*(Mix $OtherReinvestmentStart $assumptions.OtherEnd $terminalPhase)
        [pscustomobject]@{ Period=$p; EndDate=$r.EndDate; Revenue=$r.Revenue; RevenueGrowth=($r.Revenue/$previousRevenue-1); FiscalRevenue=$r.FiscalRevenue
            MRevenue=$r.M; FRevenue=$r.F; Postage=$r.Postage; MEbit=$mEbit; FEbit=$fEbit; CorpEbit=$corpEbit; EBIT=$ebit; Margin=($ebit/$r.Revenue)
            DAndA=$ebitdaDA; LegacyDA=$legacy; CapexM=$capexM; CapexF=$capexF; CapexShared=$capexShared; Capex=($capexM+$capexF+$capexShared)
            CashAndWorking=$cashAndWorking; Working=$working; Advances=($r.GrossAdvances-$r.LocalFunding); LocalFunding=$r.LocalFunding
            CustomerAssets=$customerAssets; LegalPenalty=$penalty; Remediation=$remediation; Transformation=$totalTransformation; Savings=$grossSavings
            RevenueLines=$r.Business; GPV=$r.GPV; CloverYield=$r.CloverYield; CloverVAS=$r.CloverVAS; MerchantCosts=$costM; FinancialCosts=$costF
        }
        $previousRevenue=$r.Revenue
    }
}

function Value-Outcome($id, $inputs, $operating, $costEquity, $mode='Base') {
    $return = $costEquity
    if ($inputs.Right -eq 1) { $return=$MoatReturn }
    $peak = $operating | Sort-Object -Property @{Expression='Margin';Descending=$true},@{Expression='Period';Ascending=$true} | Select-Object -First 1
    $leverageUsed = $Leverage
    if ($mode -eq 'NoNewDebt') { $leverageUsed=0.0 }
    $debt=$openingDebt; $coupon=$OpeningCorporateRate; $workingClose=$wc0; $advanceClose=$advances0
    $longAssets=$openingLongAssets; $common=$openOperatingCommon
    $records=foreach ($o in $operating) {
        $p=$o.Period; $debtOpen=$debt; $interest=$debtOpen*$coupon
        $margin=$o.Margin; $capex=$o.Capex; $da=$o.DAndA; $working=$o.Working
        if ($mode -eq 'Peak') {
            $margin=$peak.Margin
            $capex=$peak.Capex/$peak.Revenue*$o.Revenue
            $da=$peak.DAndA/$peak.Revenue*$o.Revenue
            $working=$peak.Working/$peak.Revenue*$o.Revenue
        }
        $ebit=$o.Revenue*$margin
        $incomeBeforeTax=$ebit-$interest-$o.LegalPenalty
        $cashTax=[math]::Max(0.0,($ebit-$interest)*($TaxRate+$CashTaxTimingPremium[$p-1])-$TaxRelief[$p-1])
        $minority=$o.Revenue*$MinorityProfitRate
        $ni=$incomeBeforeTax-$cashTax-$minority
        $wcInvestment=$working-$workingClose
        $advChange=$o.Advances-$advanceClose
        $other=$o.CustomerAssets+$advChange
        $investment=$capex-$da+$wcInvestment+$other
        # Phase in enough productive spending to support the case's steady-state growth.
        # For sensitivities the base investment plan remains in place, independent of discount-rate changes.
        if ($p -ge 8 -and $mode -ne 'Peak') {
            $phase = @(0.25,0.55,1.00)[$p-8]
            $steadyReturn = $DiscountRate
            if ($inputs.Right -eq 1) { $steadyReturn=$MoatReturn }
            $steadyInvestment = $TerminalGrowth/$steadyReturn * $ebit * (1-$TaxRate)
            $productiveChange = $phase*($steadyInvestment-$investment)
            $capex += $productiveChange
            $investment += $productiveChange
        }
        $newDebt=$Leverage*$investment
        if ($mode -eq 'NoNewDebt') { $newDebt=[math]::Min(0.0,$newDebt) }
        $debt=$debtOpen+$newDebt
        $owner=$ni-$investment+$newDebt
        $newCoupon=$NewDebtBaseRate+(RefiSpread $inputs $p)
        $maturingPrincipal=[math]::Min([double]$Maturity[$p-1],[double]$debtOpen)
        $financingCoupon=$newCoupon
        if ($newDebt -lt 0) { $financingCoupon=$coupon }
        $coupon=($interest+$maturingPrincipal*($newCoupon-$MaturingCoupon[$p-1])+$newDebt*$financingCoupon)/$debt
        $longAssets += $capex-$da+$o.CustomerAssets
        $common += $ni-$owner
        $capital=$working+$o.Advances+$longAssets-$StartingLongNet
        $check=$capital-$debt-$common-$September.MinorityEquity
        if ([math]::Abs($check) -gt .0000001) { throw "Balance sheet rolls incorrectly for $id P$p ($check)." }
        $workingClose=$working; $advanceClose=$o.Advances
        [pscustomobject]@{ ID=$id; Period=$p; EndDate=$o.EndDate; Revenue=$o.Revenue; Growth=$o.RevenueGrowth; M=$o.MRevenue; F=$o.FRevenue; Postage=$o.Postage
            MEbit=$o.MEbit; FEbit=$o.FEbit; CorpEbit=$o.CorpEbit; EBIT=$ebit; Margin=$margin; DAndA=$da; SBCIncluded=($o.Revenue*$SBCShareOfRevenue)
            Interest=$interest; Tax=$cashTax; Minority=$minority; LegalPenalty=$o.LegalPenalty; NetIncome=$ni
            Capex=$capex; CapexM=($capex*$o.CapexM/$o.Capex); CapexF=($capex*$o.CapexF/$o.Capex); CapexShared=($capex*$o.CapexShared/$o.Capex)
            WCInvestment=$wcInvestment; OtherInvestment=$other; Investment=$investment; NewDebt=$newDebt; OwnerCash=$owner
            PV=($owner/[math]::Pow(1+$costEquity,$p)); Working=$working; NetAdvances=$o.Advances; LongAssets=$longAssets
            LongOperatingLiabilities=$StartingLongNet; InvestedCapital=$capital; OpeningDebt=$debtOpen; ClosingDebt=$debt; EconomicCommon=$common; MinorityEquity=$September.MinorityEquity
            OpeningInterestYield=($interest/$debtOpen); ClosingInterestYield=$coupon; GrossDebtToEbitda=($debt/($ebit+$da))
            CovenantProxy=(($debt+$o.LocalFunding+$CovenantGuaranteeProxy-$September.AvailableCash)/($ebit+$da+$o.Revenue*$SBCShareOfRevenue+$o.LocalFunding*(SecuredFundingRate $p))); Check=$check }
    }
    $last=$records[-1]; $terminalRevenue=$last.Revenue*(1+$TerminalGrowth); $terminalEbit=$terminalRevenue*$last.Margin
    $terminalNOPAT=$terminalEbit*(1-$TaxRate)
    $terminalInterest=$last.ClosingDebt*$last.ClosingInterestYield
    $terminalTax=($terminalEbit-$terminalInterest)*$TaxRate
    $terminalMinority=$terminalRevenue*$MinorityProfitRate
    $terminalNI=$terminalEbit-$terminalInterest-$terminalTax-$terminalMinority
    $terminalReinvestment=$TerminalGrowth/$return*$terminalNOPAT
    $terminalBorrowing=$leverageUsed*$terminalReinvestment
    $terminalOwner=$terminalNI-$terminalReinvestment+$terminalBorrowing
    $terminalDA=$last.DAndA*(1+$TerminalGrowth)
    $terminalWCInvestment=$last.Working*$TerminalGrowth
    $terminalOtherInvestment=$operating[-1].CustomerAssets*(1+$TerminalGrowth)+$last.NetAdvances*$TerminalGrowth
    $terminalCapex=$terminalReinvestment+$terminalDA-$terminalWCInvestment-$terminalOtherInvestment
    $terminalCapital=$last.InvestedCapital+$terminalReinvestment
    $terminalDebt=$last.ClosingDebt+$terminalBorrowing
    $terminalCommon=$last.EconomicCommon+$terminalNI-$terminalOwner
    if ([math]::Abs($terminalCapital-$terminalDebt-$terminalCommon-$September.MinorityEquity) -gt .0000001) { throw "Terminal balance sheet failed for $id." }
    $terminalValue=$terminalOwner/($costEquity-$TerminalGrowth)
    $pvt=$terminalValue/[math]::Pow(1+$costEquity,$LastPeriod)
    $pv=Total ($records | ForEach-Object PV)
    [pscustomobject]@{ ID=$id; Name=$inputs.Name; Weight=$inputs.Weight; R=$return; PayoutReinvest=($TerminalGrowth/$return); PerShare=(1000*($pv+$pvt+$excessAssets)/$DilutedShares)
        CorePV=$pv; TerminalPV=$pvt; TerminalValue=$terminalValue; TerminalOwner=$terminalOwner; TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; TerminalNOPAT=$terminalNOPAT
        TerminalCapex=$terminalCapex; TerminalDAndA=$terminalDA; TerminalWCInvestment=$terminalWCInvestment; TerminalOtherInvestment=$terminalOtherInvestment
        TerminalCapital=$terminalCapital; TerminalDebt=$terminalDebt; TerminalCommon=$terminalCommon; TerminalTax=$terminalTax; TerminalEBIT=$terminalEbit; TerminalRevenue=$terminalRevenue
        TerminalInvestment=$terminalReinvestment; TerminalBorrow=$terminalBorrowing; Peak=$peak.Period; PeakMargin=$peak.Margin
        TerminalShare=($pvt/($pv+$pvt+$excessAssets)); Records=$records }
}

function Value-Workout($rate) {
    $enterprise=$Workout.EBITDA*$Workout.Multiple
    $totalAssets=$enterprise+$Workout.TransferableCash+$Workout.SeparatelyRealizableInvestments
    $claims=$openingDebt-$Workout.PreDefaultDeleveraging+$Workout.NewMoney+$Workout.ProcessCost+$Workout.GuaranteeClaim
    $unfloored=$totalAssets-$claims
    $pv=$unfloored/[math]::Pow(1+$rate,$Workout.Period)
    [pscustomobject]@{ ID=$Workout.ID; Name=$Workout.Name; Weight=$Workout.Weight; Enterprise=$enterprise; RecoveryAssets=$totalAssets; Claims=$claims; UnflooredEquity=$unfloored
        UnflooredPerShare=(1000*$pv/$DilutedShares); PerShare=(1000*[math]::Max(0.0,$pv)/$DilutedShares) }
}

$operatingCases=@{}; $valuations=@(); $sensitivity=@(); $comparisons=@()
foreach ($id in $Scenario.Keys) {
    $assumptions=$Scenario[$id]
    $operatingCases[$id]=@(Get-OperatingPath $assumptions)
    $operating=$operatingCases[$id]
    $value=Value-Outcome $id $assumptions $operating $DiscountRate
    $valuations += $value
    $sales5=$value.Records[4].Revenue; $sales10=$value.Records[9].Revenue
    $comparisons += [pscustomobject]@{ ID=$id; P5=$sales5; Research5=$assumptions.Size[0]; Gap5=($sales5/$assumptions.Size[0]-1); P10=$sales10; Research10=$assumptions.Size[1]; Gap10=($sales10/$assumptions.Size[1]-1); Growth10=$value.Records[9].Growth }
    $sensitivity += [pscustomobject]@{ ID=$id; Minus100=(Value-Outcome $id $assumptions $operating ($DiscountRate-.01)).PerShare
        Plus100=(Value-Outcome $id $assumptions $operating ($DiscountRate+.01)).PerShare
        NoNewBorrowing=(Value-Outcome $id $assumptions $operating $DiscountRate 'NoNewDebt').PerShare
        Peak=(Value-Outcome $id $assumptions $operating $DiscountRate 'Peak').PerShare }
}
$workoutValue=Value-Workout $DiscountRate
$sensitivity += [pscustomobject]@{ ID=$Workout.ID; Minus100=(Value-Workout ($DiscountRate-.01)).PerShare; Plus100=(Value-Workout ($DiscountRate+.01)).PerShare; NoNewBorrowing=$workoutValue.PerShare; Peak=$workoutValue.PerShare }
$sumWeights=Total (@($valuations.Weight)+$Workout.Weight)
if ([math]::Abs($sumWeights-1) -gt .0000001) { throw 'Outcome weights do not sum to one.' }
$weighted=Total (@(foreach ($v in $valuations) { $v.Weight*$v.PerShare })+$workoutValue.Weight*$workoutValue.PerShare)
$weightedSensitivity=foreach ($column in 'Minus100','Plus100','NoNewBorrowing','Peak') {
    $contributions=foreach ($s in $sensitivity) {
        $weight=$Workout.Weight
        if ($s.ID -ne $Workout.ID) { $weight=$Scenario[$s.ID].Weight }
        $weight*$s.$column
    }
    [pscustomobject]@{ Sensitivity=$column; PerShare=(Total $contributions) }
}
$peerCapital=($Peer.OpeningDebt+$Peer.EndingDebt+$Peer.OpeningEquity+$Peer.EndingEquity-$Peer.OpeningCash-$Peer.EndingCash)/2
$peerROIC=$Peer.EBIT*(1-$Peer.EffectiveTax)/$peerCapital

function Fmt($number,$digits=2) { $number.ToString("F$digits",[cultureinfo]::InvariantCulture) }
function Pct($number,$digits=1) { (Fmt (100*$number) $digits)+'%' }

$output = [System.Collections.Generic.List[string]]::new()
$output.Add('# Fiserv model schedules')
$output.Add('')
$output.Add("r $(Pct $DiscountRate 2), g $(Pct $TerminalGrowth), L $(Pct $Leverage 3), $DilutedShares million shares, excess cash and investments `$$((Fmt $excessAssets 4))B. Money in USD billions except per-share figures.")
$output.Add('')
foreach ($v in $valuations) {
    $output.Add("## $($v.ID) - $($v.Name)"); $output.Add('')
    $output.Add('| Period | Merchant / Financial / Other sales | Revenue | EBIT (margin) | Interest / tax / NCI | NI to common | Capex / D&A / WC investment / other | Net investment | Net debt raised | Owner CF | PV |')
    $output.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $v.Records) {
        $output.Add("| $($row.Period) | $(Fmt $row.M)/$(Fmt $row.F)/$(Fmt $row.Postage) | $(Fmt $row.Revenue) | $(Fmt $row.EBIT) ($(Pct $row.Margin)) | $(Fmt $row.Interest)/$(Fmt $row.Tax)/$(Fmt $row.Minority 3) | $(Fmt $row.NetIncome) | $(Fmt $row.Capex)/$(Fmt $row.DAndA)/$(Fmt $row.WCInvestment)/$(Fmt $row.OtherInvestment) | $(Fmt $row.Investment) | $(Fmt $row.NewDebt) | $(Fmt $row.OwnerCash) | $(Fmt $row.PV) |")
    }
    $output.Add('')
    $output.Add('| Period | Operating WC | Net advances | Productive and other long assets | Long operating liabilities | Invested capital | Debt | Economic common book | NCI book | Balance check |')
    $output.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $v.Records) {
        $output.Add("| $($row.Period) | $(Fmt $row.Working) | $(Fmt $row.NetAdvances) | $(Fmt $row.LongAssets) | $(Fmt $row.LongOperatingLiabilities) | $(Fmt $row.InvestedCapital) | $(Fmt $row.ClosingDebt) | $(Fmt $row.EconomicCommon) | $(Fmt $row.MinorityEquity 3) | $(Fmt ([math]::Abs($row.Check)) 3) |")
    }
    $output.Add('')
    $output.Add("Terminal sales $(Fmt $v.TerminalRevenue), EBIT $(Fmt $v.TerminalEBIT), interest $(Fmt $v.TerminalInterest), tax $(Fmt $v.TerminalTax), NOPAT $(Fmt $v.TerminalNOPAT), NI $(Fmt $v.TerminalNI), investment $(Fmt $v.TerminalInvestment), borrowing $(Fmt $v.TerminalBorrow), owner cash $(Fmt $v.TerminalOwner), terminal value $(Fmt $v.TerminalValue), PV of terminal $(Fmt $v.TerminalPV), PV of explicit cash $(Fmt $v.CorePV), equity value per share `$$((Fmt $v.PerShare)).")
    $output.Add('')
}
$output.Add('## X - Creditor Led Workout'); $output.Add('')
$output.Add("Enterprise recovery $(Fmt $workoutValue.Enterprise), total realizations $(Fmt $workoutValue.RecoveryAssets), claims $(Fmt $workoutValue.Claims), unfloored common $(Fmt $workoutValue.UnflooredEquity) or `$$((Fmt $workoutValue.UnflooredPerShare)) per share on the valuation date, floored to zero.")
$output.Add('')
$output.Add("Probability-weighted value `$$((Fmt $weighted)) per common share.")
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8

$detail=foreach ($v in $valuations) {
    foreach ($o in $operatingCases[$v.ID]) {
        $line = [ordered]@{ ID=$v.ID; Period=$o.Period; EndDate=$o.EndDate; CalendarRevenue=$o.FiscalRevenue; WorldwideCloverGPV=$o.GPV; CloverNetProcessingYield=$o.CloverYield; CloverVAS=$o.CloverVAS }
        foreach ($key in $o.RevenueLines.Keys) { $line["Revenue_$key"]=$o.RevenueLines[$key] }
        foreach ($key in $o.MerchantCosts.Keys) { $line["MerchantCost_$key"]=$o.MerchantCosts[$key] }
        foreach ($key in $o.FinancialCosts.Keys) { $line["FinancialCost_$key"]=$o.FinancialCosts[$key] }
        foreach ($key in $o.CashAndWorking.Keys) { $line["WorkingCapital_$key"]=$o.CashAndWorking[$key] }
        foreach ($key in @('MEbit','FEbit','CorpEbit','LegacyDA','CapexM','CapexF','CapexShared','CustomerAssets','Savings','Transformation','LegalPenalty','Remediation','LocalFunding')) { $line[$key]=$o.$key }
        [pscustomobject]$line
    }
}
$detail | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-operations.csv') -NoTypeInformation -Encoding UTF8
$valuations.Records | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation -Encoding UTF8
$sensitivity | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation -Encoding UTF8
$valuations | Select-Object -Property * -ExcludeProperty Records | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv') -NoTypeInformation -Encoding UTF8

[pscustomobject]@{ R=$DiscountRate; G=$TerminalGrowth; L=$Leverage; Shares=$DilutedShares; ExcessCash=$excessCash; ExcessInvestments=$excessInvestments; ExcessAssets=$excessAssets; OperatingCapitalSept=$investedCapitalSep; FinanceDebtSept=$debtSep
    OpeningDebt=$openingDebt; OpeningCommon=$openOperatingCommon; OpeningWorkingCapital=$wc0; OpeningNetAdvances=$advances0; OpeningLongAssets=$openingLongAssets; OpeningLongLiabilities=$StartingLongNet
    Q4Revenue=$q4Amount; FY26Revenue=$baseFYRevenue; FY26EconomicRevenue=($baseFYRevenue-$baseFY.Postage); Q4UnderlyingEbit=($q4NormalizedM+$q4NormalizedF+$q4NormalizedCorporate); ProbabilitySum=$sumWeights; Weighted=$weighted; PeerROIC=$peerROIC } | Format-List
$comparisons | Format-Table -AutoSize
$valuations | Select-Object ID,PerShare,R,CorePV,TerminalPV,TerminalShare,TerminalNOPAT,TerminalNI,TerminalInvestment,TerminalBorrow,TerminalOwner,Peak,PeakMargin | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
$weightedSensitivity | Format-Table -AutoSize
$workoutValue | Format-List
if ($PrintAll) { $output }
