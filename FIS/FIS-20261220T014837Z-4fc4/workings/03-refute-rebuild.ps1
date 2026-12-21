param([switch]$Write)
$ErrorActionPreference = 'Stop'
# Load the agreed commercial assumptions only. No model engine, cash-flow schedules or valuation output is used here.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# September 10-Q and November earnings exhibit, in USD millions unless specified.
$Filed = @{
    Assets=43735.0; Liabilities=27504.0; Equity=16231.0; Debt=16865.0+3904.0
    Portfolio=196.0+13.0; Earnout=125.0
    DerivativeAssets=16.0+65.0+171.0+51.0; DerivativeLiabilities=482.0+326.0
    Cash=740.0; TradeAndOtherAR=2357.0+247.0; DeferredRevenue=939.0
    SettlementNet=587.0-638.0; ContractAsset=1306.0; Goodwill=25002.0
    SoftwareAndPP=5119.0+1103.0; AcquiredIntangibles=4127.0
    NineMonthRevenue=10126.0; FY26MidRevenue=13475.0
    YtdFreeCashBeforeTransactionTax=1861.0; FY26MidFreeCash=2200.0
    FY26ScheduledSwapCoupons=112.0; FY26YtdSwapCoupons=87.0
    FY25NoncurrentSoftwarePayables=98.0; FY25PensionLiability=164.0
    DividendPerShare=0.44; ReportedShares=515.470244
}
$Treasury = 0.0498
$EquityPremium = 0.0462
$Discount = $Treasury + $EquityPremium
$AfterCutoff = 12.0 / 92.0
$AcquiredAssetOpening = $Filed.AcquiredIntangibles + $Model.PurchasedSoftwareRemaining
$ProductiveOpening = $Filed.SoftwareAndPP - $Model.PurchasedSoftwareRemaining
$OperatingClaims = $Filed.Liabilities - $Filed.Debt - $Filed.Earnout - $Filed.DerivativeLiabilities
$OperatingAssets = $Filed.Assets - $Filed.Portfolio - $Filed.DerivativeAssets
$OpeningIC = $OperatingAssets - $OperatingClaims
$DebtShare = $Filed.Debt / $OpeningIC
$InitialWC = $Filed.Cash + $Filed.TradeAndOtherAR - $Filed.DeferredRevenue + $Filed.SettlementNet +
    $Model.ModelCurrentPrepaids - $Model.ModelOperatingAccruals
$FixedOperating = $OpeningIC - $InitialWC - $ProductiveOpening - $AcquiredAssetOpening - $Filed.ContractAsset

function Get-StartDebt([int]$Corrections) {
    # The annual contractual schedule and the prior full year both give $112m. The current YTD filing shows $87m paid.
    $QuarterCash = $Model.FY26QuarterFourCashFlow
    if ($Corrections -ge 1) { $QuarterCash = $Filed.FY26MidFreeCash - $Filed.YtdFreeCashBeforeTransactionTax }
    if ($Corrections -ge 2) { $QuarterCash -= $Filed.FY26ScheduledSwapCoupons - $Filed.FY26YtdSwapCoupons }
    $SoftwareDebt = if ($Corrections -ge 4) { $Filed.FY25NoncurrentSoftwarePayables } else { 0.0 }
    $Filed.Debt + $SoftwareDebt - ($QuarterCash * (1 - $AfterCutoff) + $Model.DivestitureNetCash - $Model.PaidOutDividends)
}

function Get-OpRows($Path) {
    $Organic = [double[]]::new(9)
    $Heads = @('CoreAccounts','CoreNon','PayAccounts','CardVolume','PayService','PayNon','MarketRecurring','MarketNon','Other')
    for ($Bucket = 0; $Bucket -lt 9; $Bucket++) {
        $CalendarNext = $FY27Revenue[$Bucket] + $Path.P1Shift[$Bucket]
        $YearEndBase = $FY26Revenue[$Bucket] * ($Filed.FY26MidRevenue - $Filed.NineMonthRevenue) / $Filed.FY26MidRevenue
        $Organic[$Bucket] = $CalendarNext * (1 - $AfterCutoff/4) + $AfterCutoff * $YearEndBase
    }
    $AcquisitionBalance = $AcquiredAssetOpening
    for ($i=0; $i -lt 10; $i++) {
        $Year = $i + 1
        $W = $i/9.0
        $ProcessChange = [math]::Min(1.0, ($i+0.6)/4.6)
        $Disruption = $Year -eq $Cycle.Year
        if ($i -gt 0) {
            for ($k=0; $k -lt 9; $k++) {
                $Volume = if ($k -eq 8) { -25 } else { $Path[$Heads[$k]][$i-1] }
                $Mix = switch ($k) { 0 {$Path.CoreYield} 2 {$Path.PayAccountYield} 3 {$Path.CardYield[$i-1]} default {0} }
                $Organic[$k] *= (1+$Volume/100.0)*(1+$Mix/100.0)
            }
        }
        $Actual = [double[]]$Organic.Clone()
        if ($Disruption) {
            for ($k=0; $k -lt $Actual.Count; $k++) { $Actual[$k] *= $Cycle[$RevenueNames[$k]] }
        }
        $Core=$Actual[0]+$Actual[1]
        $Pay=$Actual[2]+$Actual[3]+$Actual[4]+$Actual[5]
        $Markets=$Actual[6]+$Actual[7]
        $Total=$Core+$Pay+$Markets+$Actual[8]
        $Booked=@($Core,$Pay,$Markets)
        $Planned=@(($Organic[0]+$Organic[1]),($Organic[2]+$Organic[3]+$Organic[4]+$Organic[5]),($Organic[6]+$Organic[7]))
        $Corporate = (1-$W)*$CorporateGrossCostStart+$W*$Total*($CorporateMarginMature+$Path.CorporatePremium) +
            [math]::Max(0.0,($Year-7)/3.0)*$StableCycleCost*$Total
        $Costs=@()
        $Investment=@()
        $OrdinaryDA=$CorporateAmortization*[math]::Pow(1.025,$i)
        $Capital=$CorporateCapex*[math]::Pow(1.025,$i)
        $Origination=$CorporateReinvestment
        $ContractDA=0.0
        for ($j=0; $j -lt 3; $j++) {
            $Rates=[double[]]::new(4)
            $PassThrough=@(0,0.55,0.30,0.15)
            $VolumeExposure=@(1,0.55,0.32,0)
            $SumCost=0.0
            for ($k=0; $k -lt 4; $k++) {
                $Rates[$k]=(1-$W)*$CashCostStart[$j][$k]+$W*$CashCostMature[$j][$k]+$Path.CostPremium[$j]*$ProcessChange*$PassThrough[$k]
                $SumCost += ($Planned[$j]+$VolumeExposure[$k]*($Booked[$j]-$Planned[$j]))*$Rates[$k]
            }
            if ($Disruption) { $SumCost += $Planned[$j]*$OperatingCostShock[$j] }
            $Costs += $SumCost
            $Capex = $Booked[$j]*((1-$W)*$CapexStart[$j]+$W*$CapexMature[$j]+$Path.CapitalPremium[$j]*$ProcessChange)
            $Investment += $Capex
            $Capital += $Capex
            $OrdinaryDA += $Booked[$j]*((1-$W)*$RegularAmortStart[$j]+$W*$RegularAmortMature[$j])
            $ContractDA += $Booked[$j]*((1-$W)*$ContractAmortStart[$j]+$W*$ContractAmortMature[$j])
            $Origination += $Booked[$j]*((1-$W)*$ContractAddStart[$j]+$W*$ContractAddMature[$j])
        }
        $PurchaseDA=[math]::Min($Model.PurchaseAmortization[$i],$AcquisitionBalance)
        $AcquisitionBalance-=$PurchaseDA
        $DA=$PurchaseDA+$ContractDA+$OrdinaryDA
        $OpCashProfit=$Total-$Corporate-$Costs[0]-$Costs[1]-$Costs[2]
        $EBIT=$OpCashProfit-$Path.Integration[$i]-$DA
        $Days=69-3*$W
        if ($Disruption) { $Days+=3 }
        $Days += switch ($Path.ID) { 'B' {-1.5*$W} 'C' {6*$ProcessChange} 'D' {2*$ProcessChange} 'E' {3*$ProcessChange} default {0} }
        $WC=$Total*($Days/365.0+($Filed.Cash+$Model.ModelCurrentPrepaids-$Model.ModelOperatingAccruals-$Filed.DeferredRevenue+$Filed.SettlementNet)/$Filed.FY26MidRevenue-0.006*$W)
        [pscustomobject]@{
            ID=$Path.ID; P=$Year; Revenue=$Total; Core=$Core; Payments=$Pay; CapitalMarkets=$Markets; Other=$Actual[8]
            CoreCost=$Costs[0]; PayCost=$Costs[1]; MarketCost=$Costs[2]; CorporateCost=$Corporate
            CoreCapex=$Investment[0]; PayCapex=$Investment[1]; MarketsCapex=$Investment[2]
            EBIT=$EBIT; Margin=$EBIT/$Total; EBITDA=$OpCashProfit; Capex=$Capital; DA=$DA; WC=$WC
            ContractSpend=$Origination; PurchaseDA=$PurchaseDA; RegularDA=$OrdinaryDA; ContractDA=$ContractDA
        }
    }
}

function Run-OwnerDCF($Path,$Rows,[int]$Stage,[double]$Rate,[switch]$NoBorrow,[switch]$Peak,[switch]$ReturnAtDiscount) {
    $CurrentDebt=Get-StartDebt $Stage
    $PreviousWC=$InitialWC
    $SoftwareDebt=if ($Stage -ge 4) { $Filed.FY25NoncurrentSoftwarePayables } else { 0.0 }
    $Pension=if ($Stage -ge 5) { $Filed.FY25PensionLiability } else { 0.0 }
    $CurrentIC=$OpeningIC+$SoftwareDebt+$Pension
    $LeverageShare=($Filed.Debt+$SoftwareDebt)/$CurrentIC
    $Equity=$CurrentIC-$CurrentDebt-$Pension
    $Present=0.0
    $PeakObservation=$Rows | Sort-Object @{Expression='Margin';Descending=$true},P | Select-Object -First 1
    $NetRows=@()
    foreach ($Observation in $Rows) {
        $P=$Observation.P
        $Index=$P-1
        $EBIT=$Observation.EBIT
        $Capex=$Observation.Capex
        $DA=$Observation.DA
        $WC=$Observation.WC
        if ($Peak -and $P -ge $PeakObservation.P) {
            $Factor=$Observation.Revenue/$PeakObservation.Revenue
            $EBIT=$PeakObservation.EBIT*$Factor
            $Capex=$PeakObservation.Capex*$Factor
            $DA=$PeakObservation.DA*$Factor
            $WC=$PeakObservation.WC*$Factor
        }
        $ChangeWC=$WC-$PreviousWC
        $NetInvestment=$Capex-$DA+$ChangeWC+$Observation.ContractSpend
        $Interest=$CurrentDebt*$Path.Rates[$Index]
        $OrdinaryTax=($EBIT-$Interest)*$Model.TaxRate
        $TaxFloor=if ($Stage -ge 3) {[math]::Max(0.0,$OrdinaryTax)} else {[math]::Max(0,$OrdinaryTax)}
        $CashTax=$TaxFloor-[math]::Min($TaxFloor,$Model.AnnualFiniteTaxShield+$Model.NOLBenefits[$Index])
        $Income=$EBIT-$Interest-$CashTax-$Model.MinorityEarnings
        $Borrow=[math]::Min($LeverageShare*$NetInvestment,600+$Path.DebtCap[$Index]*($EBIT+$DA+$Path.Integration[$Index])-$CurrentDebt)
        if ($NoBorrow) { $Borrow=[math]::Min(0.0,$Borrow) }
        $Owner=$Income-$NetInvestment+$Borrow
        $CurrentDebt+=$Borrow
        $CurrentIC+=$NetInvestment
        $Equity+=$Income-$Owner
        $PreviousWC=$WC
        $Balance=$CurrentIC-$CurrentDebt-$Pension-$Equity
        if ([math]::Abs($Balance) -gt 0.000001) { throw "Operating balance failed for $($Path.ID) P$P" }
        $Discounted=$Owner/[math]::Pow(1+$Rate,$P)
        $Present+=$Discounted
        $NetRows+=[pscustomobject]@{
            ID=$Path.ID; P=$P; Revenue=$Observation.Revenue; EBIT=$EBIT; Interest=$Interest; Tax=$CashTax; NetIncome=$Income
            Capex=$Capex; DA=$DA; ChangeWC=$ChangeWC; ContractSpend=$Observation.ContractSpend; NetInvestment=$NetInvestment
            Borrowing=$Borrow; Debt=$CurrentDebt; Owner=$Owner; PV=$Discounted; IC=$CurrentIC; Equity=$Equity
        }
    }
    $LastEBIT=$NetRows[-1].EBIT*(1+$Model.StableGrowth)
    $TerminalNOPAT=$LastEBIT*(1-$Model.TaxRate)
    $Return=if ($Path.Durable -and -not $ReturnAtDiscount) {$Model.DurableReturn} else {$Rate}
    $TerminalInvestment=$TerminalNOPAT*$Model.StableGrowth/$Return
    $TerminalDebtFlow=if ($NoBorrow) {0} else {$LeverageShare*$TerminalInvestment}
    $TerminalPretax=$LastEBIT-$CurrentDebt*$Path.Rates[-1]
    $TerminalTax=if ($Stage -ge 3) {[math]::Max(0.0,$TerminalPretax*$Model.TaxRate)} else {[math]::Max(0,$TerminalPretax*$Model.TaxRate)}
    $TerminalIncome=$TerminalPretax-$TerminalTax-$Model.MinorityEarnings*(1+$Model.StableGrowth)
    $TerminalCF=$TerminalIncome-$TerminalInvestment+$TerminalDebtFlow
    $PresentTerminal=$TerminalCF/($Rate-$Model.StableGrowth)/[math]::Pow(1+$Rate,10)
    $PostTenTaxPV=0.0
    foreach ($n in 11..$Model.LastTaxShieldYear) { $PostTenTaxPV+=$Model.AnnualFiniteTaxShield/[math]::Pow(1+$Rate,$n) }
    [pscustomobject]@{
        Share=[math]::Max(0.0,$Present+$PresentTerminal+$Filed.Portfolio-$Filed.Earnout-$Pension+$PostTenTaxPV)/$Model.Shares
        ExplicitPV=$Present; TerminalPV=$PresentTerminal; TerminalEBIT=$LastEBIT; TerminalCF=$TerminalCF
        TerminalNOPAT=$TerminalNOPAT; TerminalInterest=$CurrentDebt*$Path.Rates[-1]; TerminalTax=$TerminalTax
        TerminalNetIncome=$TerminalIncome; TerminalInvestment=$TerminalInvestment; TerminalBorrowing=$TerminalDebtFlow
        Years=$NetRows
    }
}

$ResultRows=@()
$FinalSchedules=@()
$Stages=@(0.0,0.0,0.0,0.0,0.0,0.0)
$Old=@{A=67.53;B=94.29;C=33.96;D=50.27;E=53.89;F=0}
foreach ($Path in $Cases) {
    $Op=@(Get-OpRows $Path)
    $Version=@(foreach ($Stage in 0..5) { Run-OwnerDCF $Path $Op $Stage $Discount })
    for ($i=0;$i -lt $Stages.Count;$i++) { $Stages[$i]+=$Path.Probability*$Version[$i].Share }
    $Final=$Version[5]
    $ResultRows+=[pscustomobject]@{
        ID=$Path.ID; Name=$Path.Name; Probability=$Path.Probability; Published=$Old[$Path.ID]
        Rebuilt=$Version[0].Share; F1=$Version[1].Share; F2=$Version[2].Share; F3=$Version[3].Share; F4=$Version[4].Share; Corrected=$Final.Share
        Minus100=(Run-OwnerDCF $Path $Op 5 ($Discount-0.01)).Share
        Plus100=(Run-OwnerDCF $Path $Op 5 ($Discount+0.01)).Share
        NoDebt=(Run-OwnerDCF $Path $Op 5 $Discount -NoBorrow).Share
        Peak=(Run-OwnerDCF $Path $Op 5 $Discount -Peak).Share
        P1Revenue=$Op[0].Revenue; P2Revenue=$Op[1].Revenue; P5Revenue=$Op[4].Revenue; P10Revenue=$Op[9].Revenue
        P1Income=$Final.Years[0].NetIncome; P2Income=$Final.Years[1].NetIncome
        ExplicitPV=$Final.ExplicitPV; TerminalPV=$Final.TerminalPV; TerminalCF=$Final.TerminalCF
        TerminalEBIT=$Final.TerminalEBIT; TerminalNOPAT=$Final.TerminalNOPAT; TerminalInterest=$Final.TerminalInterest
        TerminalTax=$Final.TerminalTax; TerminalNetIncome=$Final.TerminalNetIncome; TerminalInvestment=$Final.TerminalInvestment
        TerminalBorrowing=$Final.TerminalBorrowing; ReturnAtDiscount=(Run-OwnerDCF $Path $Op 5 $Discount -ReturnAtDiscount).Share
    }
    $FinalSchedules+=$Final.Years
}
$RecoveryGross=$Model.RecoveryEBITDA*$Model.RecoveryMultiple+$Model.RecoveryAssetProceeds-$Model.RecoveryFaceDebt-$Model.RecoveryOtherClaims-$Model.RecoveryCosts
$RecoveryRaw=$RecoveryGross/[math]::Pow(1+$Discount,$Model.RecoveryYear)/$Model.Shares
$Recovery=[math]::Max(0.0,$RecoveryRaw)
$ResultRows+=[pscustomobject]@{ID='F'; Name='Credit Restructuring'; Probability=0.02; Published=$Old.F; Rebuilt=$Recovery; F1=$Recovery; F2=$Recovery; Corrected=$Recovery; Minus100=0; Plus100=0; NoDebt=0; Peak=0; P1Revenue=$null; P2Revenue=$null; P5Revenue=$null; P10Revenue=$null; P1Income=$null; P2Income=$null; ExplicitPV=0; TerminalPV=0; TerminalCF=0}
$SumProbability=[decimal](($ResultRows | Measure-Object Probability -Sum).Sum)
if ([math]::Abs([double]($SumProbability-1)) -gt 0.000001) { throw 'Probability sum is not 1.' }
$AllJSON=@($ResultRows | ForEach-Object {
    [pscustomobject]@{name=$_.Name; probability=[decimal]$_.Probability; fair_value=[math]::Round([decimal]$_.Corrected,2)}
})
$PrintedWeighted=[decimal]0
foreach ($Entry in $AllJSON) { $PrintedWeighted += $Entry.probability*$Entry.fair_value }
'Weighted effect of F1/F2/F3/F4/F5: {0:F7}, {1:F7}, {2:F7}, {3:F7}, {4:F7}' -f ($Stages[1]-$Stages[0]),($Stages[2]-$Stages[1]),($Stages[3]-$Stages[2]),($Stages[4]-$Stages[3]),($Stages[5]-$Stages[4])
'Independent rebuild weighted {0:N7}; final {1:N7}; table-weighted {2:N7}' -f $Stages[0],$Stages[5],$PrintedWeighted
'Opening debt from original to F1, F2 and F4: {0:N4}, {1:N4}, {2:N4}, {3:N4}. Recovery unfloored {4:N4} per share.' -f (Get-StartDebt 0),(Get-StartDebt 1),(Get-StartDebt 2),(Get-StartDebt 4),$RecoveryRaw
'Final debt share {0:P8}' -f (($Filed.Debt+$Filed.FY25NoncurrentSoftwarePayables)/($OpeningIC+$Filed.FY25NoncurrentSoftwarePayables+$Filed.FY25PensionLiability))
$ResultRows | Format-Table ID,Published,Rebuilt,F1,Corrected,Minus100,Plus100,NoDebt,Peak -AutoSize
if ($Write) {
    $ResultRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-workings.csv')
    $FinalSchedules | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-revised-schedules.csv')
    $Culture=[Globalization.CultureInfo]::InvariantCulture
    $Lines=@(foreach ($Entry in $AllJSON) {
        '  {"name": "'+$Entry.name+'", "probability": '+$Entry.probability.ToString('0.00',$Culture)+', "fair_value": '+$Entry.fair_value.ToString('0.00',$Culture)+'}'
    })
    $Json='['+[Environment]::NewLine+($Lines -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
    $Json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-outcomes.json')
    $Interim=[pscustomobject]@{OriginalUnrounded=$Stages[0]; F1Unrounded=$Stages[1]; F2Unrounded=$Stages[2]; F3Unrounded=$Stages[3]; F4Unrounded=$Stages[4]; F5Unrounded=$Stages[5]; PrintedTableWeighted=$PrintedWeighted; FVToCent=[math]::Round($PrintedWeighted,2)}
    $Interim | Format-List
}
