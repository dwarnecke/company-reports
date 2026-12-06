param(
    [ValidateSet('Base','Before','Screen')][string]$Mode = 'Base',
    [string]$Assumption = '',
    [decimal]$Endpoint = 0
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

. (Join-Path $PSScriptRoot '02-model-parameters.ps1')

if (([decimal]110 / [decimal]1.10) -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }
$BaseRate = $Treasury + $EquityPremium
$DebtAtSnapshot = $ReportedNotes + $EstimatedFinanceLease
$OpeningHoldingsBook = $ReportedStrategicHoldings + $ReportedSwaps
$InitialCapital = $DebtAtSnapshot + $ReportedEquity + $RedeemableEquity -
    ($ReportedCash - $Inputs.MinimumCash) - $OpeningHoldingsBook
$L = $DebtAtSnapshot / $InitialCapital
$TradeAtSnapshot = $OpeningTradeAssets - $OpeningTradeLiability
$OpeningCashQuarter = $Quarter.NormalizedEBIT - $Quarter.Interest - $Quarter.CashTax +
    $Quarter.DA - $Quarter.Capex - $Quarter.TradeInvestment - $Quarter.InsuranceNetInvestment -
    $Quarter.ContractInvestment
$StubCashChange = $Q4FractionBefore * ($OpeningCashQuarter - $Quarter.ShareRepurchasesAndOtherNetOutflows)
$DBooked = $DealFullEquityEur * $UsdPerEur
$SellerCash = $DBooked * ($DealSecuredOwnership - $DealCurrentOwnership)
$NewTargetMinority = $DBooked * (1 - $DealSecuredOwnership)
$DealCashCost = $SellerCash - $DealSellerProceeds - $ReportedSwaps
$AvailableBase = $ReportedCash + $StubCashChange - $Inputs.MinimumCash +
    ($ReportedStrategicHoldings - $TargetDirectStake - $PledgedAurora) * $Inputs.PortfolioRecovery
$AvailableBlocked = $AvailableBase + ($TargetDirectStake + $ReportedSwaps) * $Inputs.BlockStakeRecovery

function Get-MaxDecimal([decimal]$A,[decimal]$B) { if ($A -ge $B) { return $A }; return $B }
function Get-MinDecimal([decimal]$A,[decimal]$B) { if ($A -le $B) { return $A }; return $B }

function Get-Income([hashtable]$Case,[int]$Index) {
    $Path = $Mobility[$Case.Path]
    $Labor = $Case.Path -eq 'Labor'
    $Stage = [decimal]$Index / 9
    $Rides = $Path.Rides[$Index] * (1 + $Inputs.MobilityVolume * $Stage)
    $OrdersPath = $DeliveryOrders
    if ($Labor) { $OrdersPath = $LaborOrders }
    $Orders = $OrdersPath[$Index] * (1 + $Inputs.DeliveryVolume * $Stage)
    $AvRides = $Path.Av[$Index] * (1 + $Inputs.MobilityVolume * $Stage)
    $Fare = $MobilityFare[$Index]
    $Basket = $DeliveryBasket[$Index]
    $Loads = $FreightLoads[$Index]
    $FRevenue = $Loads * $ShipperRate[$Index]
    $DRevenue = $Orders * $Basket * ($DeliveryFee[$Index] + $DeliveryAncillary[$Index])
    $MRevenue = ($Rides - $AvRides) * $Fare * ($Path.Fee[$Index] + [decimal]0.004) +
        $AvRides * $AvFare[$Index] * $Path.AvFee[$Index]
    if ($Index -eq 0) {
        $Rides = $Quarter.Rides * $Q4FractionAfter + $FY27.Rides * $FY27Fraction
        $Orders = $Quarter.Orders * $Q4FractionAfter + $FY27.Orders * $FY27Fraction
        $Fare = ($Quarter.MobilityBooked * $Q4FractionAfter +
            $FY27.Rides * $FY27.MobilityFare * $FY27Fraction) / $Rides
        $Basket = ($Quarter.DeliveryBooked * $Q4FractionAfter +
            $FY27.Orders * $FY27.DeliveryBasket * $FY27Fraction) / $Orders
        $MRevenue = $Quarter.MobilityRecognized * $Q4FractionAfter +
            $FY27.Rides * $FY27.MobilityRecognizedPerRide * $FY27Fraction
        $DRevenue = $Quarter.DeliveryRecognized * $Q4FractionAfter +
            $FY27.Orders * $FY27.DeliveryRecognizedPerOrder * $FY27Fraction
        $FRevenue = $Quarter.FreightRevenue * $Q4FractionAfter +
            $FY27.Loads * $FY27.FreightRate * $FY27Fraction
        $Loads = $Quarter.Loads * $Q4FractionAfter + $FY27.Loads * $FY27Fraction
    }
    $TargetOrderUnits = [decimal]0
    if ($Case.Close) { $TargetOrderUnits = $TargetOrders[$Index] * (1 + $Inputs.TargetVolume * $Stage) }
    $TargetBooked = $TargetOrderUnits * $TargetBasket[$Index]
    $TargetRevenue = $TargetBooked * $TargetTake[$Index]
    $HumanBooked = ($Rides - $AvRides) * $Fare
    $AvBooked = $AvRides * $AvFare[$Index]
    $InsuranceRate = [decimal]0.036
    if ($Labor) { $InsuranceRate += [decimal]0.001 * $Stage }
    $LaborDeliveryAddOn = [decimal]0
    if ($Labor) { $LaborDeliveryAddOn = [decimal]0.014 * $Stage }
    $HumanDirect = $HumanBooked * $Path.Direct[$Index]
    $AvDirect = $AvBooked * $Path.AvDirect
    $InsuranceCost = $HumanBooked * $InsuranceRate + $AvBooked * [decimal]0.011
    $MobilityProcessing = ($HumanBooked + $AvBooked) * $FarePayment
    $MobilitySupport = ($Rides - $AvRides) * $Path.Support[$Index] +
        $AvRides * $Path.AvSupport
    $MobilityContribution = $MRevenue - $HumanDirect - $AvDirect - $InsuranceCost -
        $MobilityProcessing - $MobilitySupport + $MRevenue * $Inputs.MobilitySpread * $Stage
    $DeliveryBooked = $Orders * $Basket
    $DeliveryDirect = $DeliveryBooked * ($DeliveryPayout[$Index] + $LaborDeliveryAddOn)
    $DeliveryPayments = $DeliveryBooked * $PaymentDelivery[$Index]
    $DeliveryFulfillment = $Orders * $DeliveryService[$Index]
    $DeliveryContribution = $DRevenue - $DeliveryDirect - $DeliveryPayments -
        $DeliveryFulfillment + $DRevenue * $Inputs.DeliverySpread * $Stage
    $TargetCost = $TargetBooked * ($TargetDirect[$Index] + $PaymentDelivery[$Index]) +
        $TargetOrderUnits * $TargetService[$Index]
    $TargetContribution = $TargetRevenue - $TargetCost + $TargetRevenue * $Inputs.TargetSpread * $Stage
    $CarrierExpense = $Loads * $CarrierRate[$Index]
    if ($Index -eq 0) { $CarrierExpense = $FRevenue * [decimal]0.916 }
    $FreightExpense = $Loads * $FreightOverhead[$Index]
    $FreightContribution = $FRevenue - $CarrierExpense - $FreightExpense
    $Revenue = $MRevenue + $DRevenue + $TargetRevenue + $FRevenue
    $Fixed = $CorporateBase
    for ($Step=0; $Step -lt $Index; $Step++) { $Fixed *= 1 + $CorporateInflation }
    $Corporate = $Revenue * ($CorporateVariable[$Index] + $Inputs.CorporateCosts * $Stage) + $Fixed
    $Legal = $Revenue * $LegalRunRate
    $Ppa = [decimal]0
    $Integration = [decimal]0
    if ($Case.Close) { $Ppa = $TargetPpaDA[$Index]; $Integration = $DealIntegration[$Index] }
    $EBIT = $MobilityContribution + $DeliveryContribution + $TargetContribution + $FreightContribution -
        $Corporate - $Legal - $Ppa - $Integration
    $SBC = $Revenue * $CoreSbcRates[$Index] * $PlatformSbcShareInCost
    return @{
        Revenue=$Revenue; Mobility=$MRevenue; Delivery=$DRevenue; Target=$TargetRevenue; Freight=$FRevenue
        EBIT=$EBIT; Rides=$Rides; AvRides=$AvRides; Orders=$Orders; TargetOrders=$TargetOrderUnits; Loads=$Loads
        HumanBooked=$HumanBooked; AvBooked=$AvBooked; DeliveryBooked=$DeliveryBooked
        TargetBooked=$TargetBooked; Fare=$Fare; Basket=$Basket
        HumanDirect=$HumanDirect; AvDirect=$AvDirect; Insurance=$InsuranceCost
        MobilityProcessing=$MobilityProcessing; MobilitySupport=$MobilitySupport; DeliveryDirect=$DeliveryDirect
        DeliveryPayments=$DeliveryPayments; DeliveryFulfillment=$DeliveryFulfillment; TargetCost=$TargetCost
        CarrierExpense=$CarrierExpense; FreightExpense=$FreightExpense; Corporate=$Corporate; Legal=$Legal
        MobilityContribution=$MobilityContribution; DeliveryContribution=$DeliveryContribution
        TargetContribution=$TargetContribution; FreightContribution=$FreightContribution
        Integration=$Integration; Ppa=$Ppa; SBC=$SBC
    }
}

function Get-Valuation([hashtable]$Case,[decimal]$Rate,[switch]$NoBorrow,[switch]$Freeze) {
    if ($Case.Path -eq 'Distress') {
        $StressEBITDA = [decimal]2.1
        $SaleMultiple = [decimal]3
        $Waterfall = $StressEBITDA * $SaleMultiple + [decimal]5.5 + [decimal]5.8 + [decimal]0.65 -
            [decimal]2.5 - [decimal]4 - $DebtAtSnapshot - [decimal]4 - [decimal]0.4
        $Rescue = $Waterfall / (1 + $Rate) / (1 + $Rate)
        return [pscustomobject]@{
            ID=$Case.ID; Probability=$Case.Probability; Value=(Get-MaxDecimal 0 ($Rescue / $Shares))
            Raw=$Rescue/$Shares; ExplicitPV=0; TerminalPV=0; Excess=0; Year10Growth=0; TerminalMargin=0
            R=$Rate; ReinvestPct=0; TerminalNOPAT=0; TerminalIncome=0; TerminalInterest=0
            TerminalNetInvest=0; TerminalOwnerCash=0; Schedule=@()
        }
    }

    $Path = $Mobility[$Case.Path]
    $InitialTrade = $TradeAtSnapshot + $Quarter.TradeInvestment * $Q4FractionBefore
    $Claims = $OpeningClaims + [decimal]0.391 * $Q4FractionBefore
    $Collateral = $OpeningCollateral + ([decimal]0.391 + $Quarter.InsuranceNetInvestment) * $Q4FractionBefore
    $InitialInsurance = $Collateral - $Claims
    $Plant = $OpeningPlant + ($Quarter.Capex - $Quarter.DA) * $Q4FractionBefore
    $IntangibleAndOtherCapital = $OpeningGoodwill + $Quarter.ContractInvestment * $Q4FractionBefore
    $DeferredTax = $OpeningTaxAssets
    $OperatingCash = $Inputs.MinimumCash
    $OtherOperating = $InitialCapital - $Inputs.MinimumCash - $TradeAtSnapshot -
        ($OpeningCollateral - $OpeningClaims) - $OpeningPlant - $OpeningGoodwill - $OpeningTaxAssets
    $Trade = $InitialTrade
    $Debt = $DebtAtSnapshot
    $NciEquity = $LegacyMinority
    $ConsolidatedEquity = $OperatingCash + $OtherOperating + $Trade + $InitialInsurance +
        $Plant + $IntangibleAndOtherCapital + $DeferredTax - $Debt
    $ParentEquity = $ConsolidatedEquity - $NciEquity
    $PreviousOwnedFleet = [decimal]8
    $LastRevenue = [decimal]0
    $Factor = [decimal]1
    $ExplicitPv = [decimal]0
    $Rows = @()
    $MarginHold = [decimal]0
    $CapexHold = [decimal]0
    $DaHold = [decimal]0
    $WcHold = [decimal]0
    $Prev = $null

    for ($Index=0; $Index -lt 10; $Index++) {
        $Period = $Index + 1
        $Stage = [decimal]$Index / 9
        $Income = Get-Income $Case $Index
        $Revenue = $Income.Revenue
        $EBIT = $Income.EBIT
        $Growth = [decimal]0
        if ($LastRevenue -gt 0) { $Growth = $Revenue / $LastRevenue - 1 }
        $LastRevenue = $Revenue

        # Retained fleet vehicles per annual paid trip. Other robotaxis are carried by counterparties.
        $OwnedShare = $Path.Owned[$Index] + ($Inputs.AvOwnership - [decimal]0.11) * $Stage
        $OwnedShare = Get-MaxDecimal ([decimal]0.025) $OwnedShare
        $Fleet = $Income.AvRides * [decimal]1000000000 / $AnnualTripsPerRobotaxi * $OwnedShare
        $FleetPurchases = Get-MaxDecimal 0 ($Fleet - $PreviousOwnedFleet + $PreviousOwnedFleet * $AvReplacementRate)
        $FleetCapex = $FleetPurchases * $AvUnitPrice / [decimal]1000000000
        $FleetDa = ($PreviousOwnedFleet + $Fleet) / 2 * $AvUnitPrice * $AvReplacementRate / [decimal]1000000000
        $PreviousOwnedFleet = $Fleet
        $OrganicSales = $Revenue - $Income.Target
        $Capex = $OrganicSales * ($CoreCapexRate[$Index] + ($Inputs.CoreCapex - [decimal]0.011) * $Stage) +
            $Income.Target * $TargetCapexRate + $FleetCapex
        $DA = $OrganicSales * $CoreDARate[$Index] + $Income.Target * $TargetDA + $FleetDa + $Income.Ppa

        $NewClaims = ($Income.HumanBooked + $Income.AvBooked * [decimal]0.35) * $ReserveRate
        $CollateralPercentage = $CollateralRatio[$Index] + ($Inputs.ReserveCollateral - [decimal]0.90) * $Stage
        $NewCollateral = $NewClaims * $CollateralPercentage
        $ClaimNetChange = ($NewCollateral - $NewClaims) - ($Collateral - $Claims)
        $TradeRate = $TradeNetRate[$Index] + $Inputs.TradeCapital * $Stage
        if ($Case.Path -eq 'Labor') { $TradeRate += [decimal]0.020 * $Stage }
        $TradeTarget = $OrganicSales * $TradeRate + $Income.Target * $TargetTradeRate
        $CashTarget = Get-MaxDecimal $Inputs.MinimumCash ($Revenue * $OperatingCashSalesRate)
        $TradeChange = $TradeTarget - $Trade + $CashTarget - $OperatingCash
        if ($Freeze -and $Period -ge 8) {
            $EBIT = $Revenue * $MarginHold
            $Capex = $Revenue * $CapexHold
            $DA = $Revenue * $DaHold
            $NetOperatingWc = $Revenue * $WcHold
            $TradeTarget = $NetOperatingWc - ($NewCollateral - $NewClaims)
            $TradeChange = $TradeTarget - $Trade + $CashTarget - $OperatingCash
        }
        $WorkingInvestment = $TradeChange + $ClaimNetChange
        $Trade = $TradeTarget
        $Claims = $NewClaims
        $CollateralIncome = ($Collateral + $NewCollateral) / 2 * [decimal]0.027
        $Collateral = $NewCollateral
        $OperatingCash = $CashTarget

        if ($Period -eq 7) {
            $MarginHold = $EBIT / $Revenue
            $CapexHold = $Capex / $Revenue
            $DaHold = $DA / $Revenue
            $WcHold = ($Trade + $Collateral - $Claims) / $Revenue
        }

        $PartnerCapital = $Path.PartnerSpend[$Index] * $Inputs.PartnerCapital
        $OrdinaryOther = $PartnerCapital + $OrganicSales * [decimal]0.0015
                if ($Period -ge 8) {
            $TransitionR = $BaseRate
            if ($Case.Path -ne 'Labor') {
                $TransitionR = $Inputs.TerminalReturn
                if ($Case.Path -eq 'Bypass') { $TransitionR -= [decimal]0.015 }
                $TransitionR = Get-MaxDecimal ($BaseRate + [decimal]0.001) $TransitionR
            }
            $RequiredInvestment = ($EBIT + $CollateralIncome) * (1 - $Inputs.NormalCashTax) *
                $Inputs.TerminalGrowth / $TransitionR
            $RecurringCapitalGap = Get-MaxDecimal 0 ($RequiredInvestment -
                ($Capex - $DA + $WorkingInvestment + $OrdinaryOther))
            $OrdinaryOther += $RecurringCapitalGap * ([decimal]($Period - 7) / 3)
        }
        $RegularInvestment = $Capex - $DA + $WorkingInvestment + $OrdinaryOther
        $VatMovement = [decimal]0
        $VatBookLoss = [decimal]0
        $VatRecovery = [decimal]0
        if ($Period -eq 1) { $VatMovement = $VATP1 }
        if ($Period -eq 3) {
            $VatRecovery = ([decimal]1.90 + $VatCashPayment) * $Inputs.VatRecovery
            $VatMovement = -$VatRecovery
            $VatBookLoss = [decimal]1.90 + $VatCashPayment - $VatRecovery
        }

        $Purchase = [decimal]0
        $OtherNoncashAcq = [decimal]0
        $AcqDebt = [decimal]0
        $OpeningTargetDebt = [decimal]0
        $NewNci = [decimal]0
        $AcqAlreadyOwned = [decimal]0
        if ($Case.Close -and $Period -eq 1) {
            $Purchase = $DealCashCost
            $AcqDebt = $Inputs.DealFunding
            $OpeningTargetDebt = $DealInheritedNetDebt
            $NewNci = $NewTargetMinority
            $AcqAlreadyOwned = $TargetDirectStake + $ReportedSwaps
            $OtherNoncashAcq = $OpeningTargetDebt + $NewNci + $AcqAlreadyOwned
        }

        $Finance = $L * $RegularInvestment + $AcqDebt
        if ($NoBorrow) { $Finance = [decimal]0 }
        $InterestRate = $InterestRates[$Index] + ($Inputs.DebtRate - [decimal]0.057) * $Stage
        $Interest = $Debt * $InterestRate
        $PreTax = $EBIT + $CollateralIncome - $Interest
        $EffectiveTax = Get-MaxDecimal 0 ($TaxRatePath[$Index] + ($Inputs.NormalCashTax - $BaseCashNormalTax) * $Stage)
        $Taxable = Get-MaxDecimal 0 $PreTax
        $TaxShield = Get-MinDecimal $DeferredTax ((Get-MaxDecimal 0 ($Inputs.NormalCashTax - $EffectiveTax)) * $Taxable)
        $CashTax = $Taxable * $Inputs.NormalCashTax - $TaxShield
        $DeferredTax -= $TaxShield
        $NciIncome = $OrganicSales * [decimal]0.0025 +
            $Income.TargetContribution * (1 - $EffectiveTax) * (1 - $DealSecuredOwnership)
        $NetIncome = $PreTax - $CashTax - $NciIncome
        $MinorityRegularShare = [decimal]0.01 + ($Income.Target / $Revenue) * (1 - $DealSecuredOwnership)
        $MinorityCapitalNet = ($RegularInvestment - $L * $RegularInvestment) * $MinorityRegularShare
        if ($NoBorrow) { $MinorityCapitalNet = $RegularInvestment * $MinorityRegularShare }
        $MinorityCF = $NciIncome - $MinorityCapitalNet

        $OtherInvestment = $OrdinaryOther + $Purchase + $VatMovement - $MinorityCapitalNet
        $OwnerCF = $NetIncome + $DA - $Capex - $WorkingInvestment - $OtherInvestment + $Finance
        $ReleasedPledge = [decimal]0
        if ($Period -eq 2) {
            $ReleasedPledge = $PledgedAurora * $Inputs.PortfolioRecovery
        }
        # The pledged stocks sit outside the operating balance sheet. Show the later release explicitly.
        $TotalCashToCommon = $OwnerCF + $ReleasedPledge
        $ExplicitPv += $TotalCashToCommon / ($Factor * (1 + $Rate))
        $Factor *= 1 + $Rate

        $Plant += $Capex - $DA
        $IntangibleAndOtherCapital += $OrdinaryOther
        $OtherOperating += $VatMovement - $VatBookLoss
        if ($Purchase -gt 0) {
            $Trade += $DealOpeningWorkingCapital
            $Plant += $DealPurchaseIntangibles
            $IntangibleAndOtherCapital += $Purchase + $OtherNoncashAcq -
                $DealOpeningWorkingCapital - $DealPurchaseIntangibles
        }
        $Debt += $Finance + $OpeningTargetDebt
        $ParentEquity += $NetIncome - $TaxShield - $VatBookLoss - $OwnerCF + $AcqAlreadyOwned
        $NciEquity += $NciIncome - $MinorityCF + $NewNci

        $Assets = $OperatingCash + $OtherOperating + $Trade + $Collateral - $Claims +
            $Plant + $IntangibleAndOtherCapital + $DeferredTax
        $Check = $Assets - $Debt - $ParentEquity - $NciEquity
        if ([math]::Abs($Check) -gt [decimal]0.000001) {
            throw "Operating balance sheet does not balance in $($Case.ID) period ${Period}: $Check"
        }
        $Prev = [pscustomobject]@{
            ID=$Case.ID; Period=$Period; End=$DateValued.AddYears($Period).ToString('yyyy-MM-dd')
            Revenue=$Revenue; Growth=$Growth; Mobility=$Income.Mobility; Delivery=$Income.Delivery
            Target=$Income.Target; Freight=$Income.Freight; EBIT=$EBIT; Margin=($EBIT/$Revenue)
            InsuranceIncome=$CollateralIncome; Interest=$Interest; CashTax=$CashTax; TaxShield=$TaxShield
            NCIIncome=$NciIncome; NetIncome=$NetIncome; SBC=$Income.SBC; DA=$DA; Capex=$Capex
            WC=$WorkingInvestment; Other=$OtherInvestment; Borrow=$Finance
            OwnerCF=$OwnerCF; ReleasedPledge=$ReleasedPledge; PV=($TotalCashToCommon/$Factor)
            RideUnits=$Income.Rides; AVUnits=$Income.AvRides; OrderUnits=$Income.Orders
            TargetOrders=$Income.TargetOrders; FreightLoads=$Income.Loads
            MobilityBooked=($Income.HumanBooked+$Income.AvBooked); DeliveryBooked=$Income.DeliveryBooked
            TargetBooked=$Income.TargetBooked; HumanDirect=$Income.HumanDirect; AVDirect=$Income.AvDirect
            InsuranceCost=$Income.Insurance; MobilityProcessing=$Income.MobilityProcessing
            MobilitySupport=$Income.MobilitySupport; DeliveryDirect=$Income.DeliveryDirect
            DeliveryProcessing=$Income.DeliveryPayments; DeliveryFulfillment=$Income.DeliveryFulfillment
            TargetCosts=$Income.TargetCost; CarrierCosts=$Income.CarrierExpense
            FreightSupport=$Income.FreightExpense; Corporate=$Income.Corporate; Legal=$Income.Legal
            DealCosts=($Income.Integration+$Income.Ppa)
            FleetCapex=$FleetCapex; FleetDA=$FleetDa; OwnedFleet=$Fleet
            TargetAcquiredDebt=$OpeningTargetDebt; AcquisitionCash=$Purchase
            OperatingCash=$OperatingCash; TradeNet=$Trade; ClaimReserves=$Claims; ClaimCollateral=$Collateral
            Plant=$Plant; GoodwillAndOtherCapital=$IntangibleAndOtherCapital; DeferredTax=$DeferredTax
            OtherOpAssetsNet=$OtherOperating; OperatingCapital=$Assets; Debt=$Debt
            CommonBook=$ParentEquity; MinorityBook=$NciEquity; Difference=$Check
        }
        $Rows += $Prev
    }

    $G = $Inputs.TerminalGrowth
    if ($G -ge $Rate) { throw 'Terminal growth must be below the discount rate.' }
    $R = $Rate
    if ($Case.Path -ne 'Labor') {
        $R = $Inputs.TerminalReturn
        if ($Case.Path -eq 'Bypass') { $R -= [decimal]0.015 }
        $R = Get-MaxDecimal ($Rate + [decimal]0.001) $R
    }
    $TerminalInterest = $Debt * $Inputs.DebtRate
    $TerminalOperatingProfit = ($Prev.EBIT + $Prev.InsuranceIncome) * (1 + $G)
    $TerminalNciIncome = $Prev.NCIIncome * (1 + $G)
    $TerminalIncome = ($TerminalOperatingProfit - $TerminalInterest) * (1 - $Inputs.NormalCashTax) -
        $TerminalNciIncome
    $TerminalNOPAT = $TerminalOperatingProfit * (1 - $Inputs.NormalCashTax) - $TerminalNciIncome
    $TerminalNetInvest = $TerminalNOPAT * $G / $R
    $TerminalBorrow = $L * $TerminalNetInvest
    if ($NoBorrow) { $TerminalBorrow = 0 }
    $TerminalCash = $TerminalIncome - $TerminalNetInvest + $TerminalBorrow
    $TerminalPV = $TerminalCash / ($Rate - $G) / $Factor
    $AssetsToCommon = $AvailableBlocked
    if ($Case.Close) { $AssetsToCommon = $AvailableBase }
    $Value = ($ExplicitPv + $TerminalPV + $AssetsToCommon) / $Shares

    return [pscustomobject]@{
        ID=$Case.ID; Probability=$Case.Probability; Value=(Get-MaxDecimal 0 $Value); Raw=$Value
        ExplicitPV=$ExplicitPv; TerminalPV=$TerminalPV; Excess=$AssetsToCommon
        Year10Growth=$Prev.Growth; TerminalMargin=$Prev.Margin; R=$R; ReinvestPct=($G/$R)
        TerminalNOPAT=$TerminalNOPAT; TerminalIncome=$TerminalIncome; TerminalInterest=$TerminalInterest
        TerminalNetInvest=$TerminalNetInvest; TerminalOwnerCash=$TerminalCash; Schedule=$Rows
    }
}

function Get-Portfolio([decimal]$Rate,[switch]$NoBorrow,[switch]$Freeze) {
    $Results = foreach ($Case in $Cases) { Get-Valuation $Case $Rate -NoBorrow:$NoBorrow -Freeze:$Freeze }
    $Weighted = [decimal]0
    $TotalProb = [decimal]0
    foreach ($Value in $Results) {
        $Weighted += $Value.Value * $Value.Probability
        $TotalProb += $Value.Probability
    }
    if ($TotalProb -ne 1) { throw 'Probabilities do not sum to one.' }
    return @{ Results=$Results; Weighted=$Weighted }
}

$Base = Get-Portfolio $BaseRate
if ($Mode -eq 'Screen') {
    foreach ($Name in $Ranges.Keys) {
        $Original = $Inputs[$Name]
        # By design the screen uses the same cash-flow engine as the base and overrides one input at a time.
        $Low = & $PSCommandPath -Mode Before -Assumption $Name -Endpoint $Ranges[$Name][0]
        $High = & $PSCommandPath -Mode Before -Assumption $Name -Endpoint $Ranges[$Name][2]
        [pscustomobject]@{
            Name=$Name; Low=$Ranges[$Name][0]; Start=$Original; High=$Ranges[$Name][2]
            LowValue=$Low.Weighted; HighValue=$High.Weighted
            Move=[math]::Abs($High.Weighted - $Low.Weighted)
        }
    }
    return
}
if ($Assumption) { return $Base }

$Down = Get-Portfolio ($BaseRate - [decimal]0.01)
$Up = Get-Portfolio ($BaseRate + [decimal]0.01)
$UnleveredIncrement = Get-Portfolio $BaseRate -NoBorrow
$Hold = Get-Portfolio $BaseRate -Freeze
$Schedules = foreach ($CaseResult in $Base.Results) { $CaseResult.Schedule }
$OutcomeSummary = for ($Index=0; $Index -lt $Cases.Count; $Index++) {
    $V = $Base.Results[$Index]
    $P5 = [decimal]0
    $P10 = [decimal]0
    $M5 = [decimal]0
    $M10 = [decimal]0
    if ($V.Schedule.Count) {
        $P5 = $V.Schedule[4].Revenue; $P10 = $V.Schedule[9].Revenue
        $M5 = $P5 / $Cases[$Index].Size5 - 1; $M10 = $P10 / $Cases[$Index].Size10 - 1
        if ([math]::Abs($M5) -gt [decimal]0.25 -or [math]::Abs($M10) -gt [decimal]0.25) {
            throw "Outcome $($V.ID) revenue differs from its research size by more than 25 percent."
        }
    }
    [pscustomobject]@{
        ID=$V.ID; Probability=$V.Probability; Base=$V.Value; Raw=$V.Raw
        ExplicitPV=$V.ExplicitPV; TerminalPV=$V.TerminalPV; Excess=$V.Excess
        Revenue5=$P5; Revenue10=$P10; DeltaResearch5=$M5; DeltaResearch10=$M10
        Minus100=$Down.Results[$Index].Value; Plus100=$Up.Results[$Index].Value
        NoBorrow=$UnleveredIncrement.Results[$Index].Value; Freeze=$Hold.Results[$Index].Value
        Growth10=$V.Year10Growth; Margin10=$V.TerminalMargin; R=$V.R
        ReinvestPct=$V.ReinvestPct; TerminalNOPAT=$V.TerminalNOPAT; TerminalIncome=$V.TerminalIncome
        TerminalInterest=$V.TerminalInterest; TerminalNetInvest=$V.TerminalNetInvest
        TerminalOwnerCash=$V.TerminalOwnerCash
    }
}
$OutcomeSummary | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.csv') -NoTypeInformation
$Schedules | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
[pscustomobject]@{
    Rate=$BaseRate; Shares=$Shares; InitialCapital=$InitialCapital; L=$L; SnapshotDebt=$DebtAtSnapshot
    StubCashChange=$StubCashChange; CloseExcess=$AvailableBase; BlockExcess=$AvailableBlocked
    DealSellerCash=$SellerCash; DealNetCash=$DealCashCost; TargetMinority=$NewTargetMinority
    InitialOperatingEquity=($InitialCapital - $DebtAtSnapshot)
    Base=$Base.Weighted; Minus100=$Down.Weighted; Plus100=$Up.Weighted
    NoBorrow=$UnleveredIncrement.Weighted; Freeze=$Hold.Weighted
} | Tee-Object -Variable Constants | Format-List
$Constants | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-constants.csv') -NoTypeInformation
$OutcomeSummary | Select-Object ID,Probability,Base,Raw,Revenue5,Revenue10,Growth10,Margin10,Minus100,Plus100,NoBorrow,Freeze |
    Format-Table -AutoSize



