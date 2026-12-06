$ErrorActionPreference = 'Stop'
$Mode = 'Base'
$Assumption = ''
. (Join-Path $PSScriptRoot '02-model-parameters.ps1')

# Use filed ledger and offer inputs separately from the previous model's calculations.
$FiledBasic = [decimal]2.041898070
$QuarterAwards = [decimal]0.009595
$QuarterContingent = [decimal]0.002174
$TargetMarketStake = [decimal]3.100
$TargetBookStake = [decimal]3.372
$RemedyEur = [decimal]1.4
$RegulatoryFeeEur = [decimal]0.700
$EzPurchase = [decimal]2.3
$EzBookingsStart = [decimal]2.5
$EzP1Proportion = [decimal]0.75
$EzRevenueRate = [decimal]0.125
$EzDirectCostRatio = [decimal]0.78
$EzGrowth = [decimal[]]@(0.10,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
$TreasuryRechecked = [decimal]0.0508
$ErpRechecked = [decimal]0.0462
$RateRechecked = $TreasuryRechecked + $ErpRechecked
$ShareBasis = $FiledBasic + $QuarterAwards + $QuarterContingent
$FiledDays = [decimal]65 / 92
$PostDays = [decimal]27 / 92
$YearDays = [decimal]338 / 365
$Tolerance = [decimal]0.00000001
if (([decimal]110 / (1 + [decimal]0.10)) -ne 100) { throw 'Known calculation failed.' }
if ($ShareBasis -ne $Shares -or $FiledDays + $PostDays -ne 1) { throw 'Opening check failed.' }

function Rebuild([hashtable]$Case, [int]$Corrections, [decimal]$Rate, [bool]$WithoutBorrowing, [bool]$HoldRatios) {
    $OpeningDebt = [decimal]15.664 + $EstimatedFinanceLease
    $NearCash = [decimal]9.558 + [decimal]0.510
    $Restricted = [decimal]0.616 + [decimal]1.988 + [decimal]8.768
    $AllHoldings = [decimal]7.975 + [decimal]3.498
    $SwapValue = [decimal]1.50
    $SecuritiesExCash = $AllHoldings + $SwapValue
    $Capital = $OpeningDebt + $ReportedEquity + $RedeemableEquity -
        ($NearCash - $MinimumCash) - $SecuritiesExCash
    $DebtFraction = $OpeningDebt / $Capital
    if ($Case.Path -eq 'Distress') {
        $Recovery = ([decimal]2.1 * 3 + [decimal]5.5 + [decimal]5.8 + [decimal]0.65 -
            ([decimal]2.5 + 4 + $OpeningDebt + 4 + [decimal]0.4)) / (1 + $Rate) / (1 + $Rate)
        return [pscustomobject]@{ID=$Case.ID; Probability=$Case.Probability; Fair=0; Raw=($Recovery/$ShareBasis); Rows=@()}
    }

    $K = $Mobility[$Case.Path]
    $Labor = $Case.Path -eq 'Labor'
    $Deal = [int]$Case.Close
    $LegacyStaple = $TargetMarketStake
    if ($Corrections -ge 1) { $LegacyStaple = $TargetBookStake }
    $RemedyPayment = [decimal]1.6
    if ($Corrections -ge 4) { $RemedyPayment = $RemedyEur * $UsdPerEur }
    $TenderBill = [decimal]13 * $UsdPerEur
    $TenderCash = $TenderBill * ([decimal]0.8713 - [decimal]0.245)
    $TargetFraction = [decimal]0.8713
    $TargetMinorityOpening = $TenderBill * (1 - $TargetFraction)
    $ClosingUse = $TenderCash - $RemedyPayment - $SwapValue
    $StubCash = $FiledDays * ($Quarter.NormalizedEBIT + $Quarter.DA - $Quarter.Interest -
        $Quarter.CashTax - $Quarter.Capex - $Quarter.TradeInvestment -
        $Quarter.InsuranceNetInvestment - $Quarter.ContractInvestment - $Quarter.ShareRepurchasesAndOtherNetOutflows)
    $Surplus = $NearCash - $MinimumCash + $StubCash +
        ($AllHoldings - $LegacyStaple - $PledgedAurora) * $Inputs.PortfolioRecovery +
        (1 - $Deal) * ($TargetMarketStake + $SwapValue) * $Inputs.BlockStakeRecovery
    $Debt = $OpeningDebt
    $Trade = $OpeningTradeAssets - $OpeningTradeLiability + $FiledDays * $Quarter.TradeInvestment
    $Cash = $MinimumCash
    $Claims = $OpeningClaims + [decimal]0.391 * $FiledDays
    $Collateral = $Restricted + ([decimal]0.391 + $Quarter.InsuranceNetInvestment) * $FiledDays
    $Plant = $OpeningPlant + ($Quarter.Capex - $Quarter.DA) * $FiledDays
    $OtherCapital = $OpeningGoodwill + $Quarter.ContractInvestment * $FiledDays
    $Deferred = $OpeningTaxAssets
    $OtherAssets = $Capital - ($MinimumCash + $OpeningTradeAssets - $OpeningTradeLiability +
        $Restricted - $OpeningClaims + $OpeningPlant + $OpeningGoodwill + $OpeningTaxAssets)
    $Minority = $LegacyMinority
    $Common = $Cash + $Trade + $Collateral - $Claims + $Plant + $OtherCapital + $Deferred + $OtherAssets -
        $Debt - $Minority
    $OwnedVehicles = [decimal]8
    $CateringBookings = $EzBookingsStart
    $ValueOfYears = [decimal]0
    $Discount = [decimal]1
    $Fixed = $CorporateBase
    $LastRevenue = [decimal]0
    $g = $Inputs.TerminalGrowth
    $TerminalReturn = $Rate
    $FadeReturn = $RateRechecked
    if (!$Labor) {
        $TerminalReturn = $Inputs.TerminalReturn
        if ($Case.Path -eq 'Bypass') { $TerminalReturn -= [decimal]0.015 }
        $FadeReturn = [math]::Max($RateRechecked + [decimal]0.001, $TerminalReturn)
        $TerminalReturn = [math]::Max($Rate + [decimal]0.001, $TerminalReturn)
    }
    $DeliveryPath = $DeliveryOrders
    if ($Labor) { $DeliveryPath = $LaborOrders }

    $Years = for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $Blend = [decimal]$i / 9
        $Rides = $K.Rides[$i]
        $Driverless = $K.Av[$i]
        $Orders = $DeliveryPath[$i] * (1 + $Inputs.DeliveryVolume * $Blend)
        $Loads = $FreightLoads[$i]
        $Fare = $MobilityFare[$i]
        $Basket = $DeliveryBasket[$i]
        $TargetCount = $Deal * $TargetOrders[$i]
        $TargetBookings = $TargetCount * $TargetBasket[$i]
        $TargetSales = $TargetBookings * $TargetTake[$i]
        $AvBookings = $Driverless * $AvFare[$i]
        if ($p -eq 1) {
            $Rides = [decimal]2.55 * $PostDays + [decimal]11.2 * $YearDays
            $Orders = [decimal]1.83 * $PostDays + [decimal]7.20 * $YearDays
            $Loads = [decimal]0.00108 * $PostDays + [decimal]0.0042 * $YearDays
            $Fare = (32 * $PostDays + [decimal]11.2 * [decimal]12.80 * $YearDays) / $Rides
            $Basket = ([decimal]30.4 * $PostDays + [decimal]7.2 * [decimal]16.8 * $YearDays) / $Orders
            $MSales = [decimal]8.24 * $PostDays + [decimal]11.2 * [decimal]3.28 * $YearDays
            $DSales = [decimal]5.95 * $PostDays + [decimal]7.2 * [decimal]3.51 * $YearDays
            $FSales = [decimal]1.85 * $PostDays + [decimal]0.0042 * 1680 * $YearDays
        } else {
            $MSales = ($Rides - $Driverless) * $Fare * ($K.Fee[$i] + [decimal]0.004) +
                $AvBookings * $K.AvFee[$i]
            $DSales = $Orders * $Basket * ($DeliveryFee[$i] + $DeliveryAncillary[$i])
            $FSales = $Loads * $ShipperRate[$i]
        }
        $Catering = [decimal]0
        if ($Corrections -ge 6) {
            $CateringBookings *= 1 + $EzGrowth[$i]
            $Catering = $CateringBookings * $EzRevenueRate
            if ($p -eq 1) { $Catering *= $EzP1Proportion }
        }
        $Sales = $MSales + $DSales + $FSales + $TargetSales + $Catering
        $ExTargetSales = $Sales - $TargetSales
        $Human = $Rides - $Driverless
        $HumanBookings = $Human * $Fare
        $DeliveryBookings = $Orders * $Basket
        $InsuranceRate = [decimal]0.036 + [int]$Labor * [decimal]0.001 * $Blend
        $DeliveryCost = $DeliveryPayout[$i] + [int]$Labor * [decimal]0.014 * $Blend
        $MCosts = $HumanBookings * ($K.Direct[$i] + $InsuranceRate + $FarePayment) +
            $AvBookings * ($K.AvDirect + [decimal]0.011 + $FarePayment) +
            $Human * $K.Support[$i] + $Driverless * $K.AvSupport
        $DCosts = $DeliveryBookings * ($DeliveryCost + $PaymentDelivery[$i]) + $Orders * $DeliveryService[$i] +
            $Catering * $EzDirectCostRatio
        $TargetCosts = $TargetBookings * ($TargetDirect[$i] + $PaymentDelivery[$i]) + $TargetCount * $TargetService[$i]
        $Carrier = $Loads * $CarrierRate[$i]
        if ($p -eq 1) { $Carrier = $FSales * [decimal]0.916 }
        $FCosts = $Carrier + $Loads * $FreightOverhead[$i]
        $Overhead = $Fixed + $Sales * ($CorporateVariable[$i] + $LegalRunRate)
        $Fixed *= 1 + $CorporateInflation
        $Ppa = $Deal * $TargetPpaDA[$i]
        $Integration = $Deal * $DealIntegration[$i]
        $EBIT = $Sales - ($MCosts + $DCosts + $TargetCosts + $FCosts + $Overhead + $Ppa + $Integration)
        $Fleet = $Driverless * 1000000000 * $K.Owned[$i] / $AnnualTripsPerRobotaxi
        $FleetReplacement = $OwnedVehicles * $AvReplacementRate
        $FleetBuy = [math]::Max([decimal]0, $Fleet - $OwnedVehicles + $FleetReplacement) * $AvUnitPrice / 1000000000
        $FleetDep = ($OwnedVehicles + $Fleet) / 2 * $AvUnitPrice * $AvReplacementRate / 1000000000
        $OwnedVehicles = $Fleet
        if ($Corrections -ge 2) { $EBIT -= $FleetDep }
        $InvestmentFixed = $ExTargetSales * $CoreCapexRate[$i] + $TargetSales * $TargetCapexRate + $FleetBuy
        $Dep = $ExTargetSales * $CoreDARate[$i] + $TargetSales * $TargetDA + $FleetDep + $Ppa
        $NewClaims = ($HumanBookings + [decimal]0.35 * $AvBookings) * $ReserveRate
        $NewCollateral = $NewClaims * $CollateralRatio[$i]
        $RestrictedIncome = ($Collateral + $NewCollateral) * [decimal]0.027 / 2
        $NewCash = [math]::Max($MinimumCash, $Sales * $OperatingCashSalesRate)
        $NewTrade = $ExTargetSales * ($TradeNetRate[$i] + [int]$Labor * [decimal]0.020 * $Blend) +
            $TargetSales * $TargetTradeRate
        if ($HoldRatios -and $p -ge 8) {
            $EBIT = $Sales * $HoldMargin
            $Dep = $Sales * $HoldDep
            $InvestmentFixed = $Sales * $HoldCapex
            $NewTrade = $Sales * $HoldWc - ($NewCollateral - $NewClaims)
        }
        $Nwc = $NewCash + $NewTrade + $NewCollateral - $NewClaims - ($Cash + $Trade + $Collateral - $Claims)
        $Cash = $NewCash
        $Trade = $NewTrade
        $Collateral = $NewCollateral
        $Claims = $NewClaims
        if ($p -eq 7) {
            $HoldMargin = $EBIT / $Sales
            $HoldDep = $Dep / $Sales
            $HoldCapex = $InvestmentFixed / $Sales
            $HoldWc = ($Trade + $Collateral - $Claims) / $Sales
        }
        $OtherRecurring = $K.PartnerSpend[$i] + $ExTargetSales * [decimal]0.0015
        if ($p -ge 8) {
            $Desired = ($EBIT + $RestrictedIncome) * (1 - $Inputs.NormalCashTax) * $g / $FadeReturn
            $OtherRecurring += [math]::Max([decimal]0, $Desired - ($InvestmentFixed - $Dep + $Nwc + $OtherRecurring)) *
                ([decimal]($p - 7) / 3)
        }
        $Investment = $InvestmentFixed - $Dep + $Nwc + $OtherRecurring
        $Acquisition = [decimal]0
        $CashDraw = [decimal]0
        $AcquiredDebt = [decimal]0
        $AddedMinority = [decimal]0
        $PriorPosition = [decimal]0
        if ($Deal -and $p -eq 1) {
            $Acquisition = $ClosingUse
            $CashDraw = $Inputs.DealFunding
            $AcquiredDebt = $DealInheritedNetDebt
            $AddedMinority = $TargetMinorityOpening
            $PriorPosition = $LegacyStaple + $SwapValue
        }
        $CashBorrow = $Investment * $DebtFraction + $CashDraw
        if ($WithoutBorrowing) { $CashBorrow = 0 }
        $Interest = $Debt * $InterestRates[$i]
        $PreTax = $EBIT + $RestrictedIncome - $Interest
        $TaxBase = [math]::Max([decimal]0, $PreTax)
        $TaxRelief = [math]::Min($Deferred, $TaxBase * ($Inputs.NormalCashTax - $TaxRatePath[$i]))
        $Tax = $TaxBase * $Inputs.NormalCashTax - $TaxRelief
        $Deferred -= $TaxRelief
        $MinorityProfit = ($ExTargetSales - $Catering) * [decimal]0.0025 +
            ($TargetSales - $TargetCosts) * (1 - $TaxRatePath[$i]) * (1 - $TargetFraction)
        $CommonIncome = $PreTax - $Tax - $MinorityProfit
        $MinorityInvestment = ($Investment - $Investment * $DebtFraction) *
            ([decimal]0.01 + ($TargetSales / $Sales) * (1 - $TargetFraction))
        if ($WithoutBorrowing) {
            $MinorityInvestment = $Investment * ([decimal]0.01 + ($TargetSales / $Sales) * (1 - $TargetFraction))
        }
        $VatCash = [decimal]0
        $VatWriteDown = [decimal]0
        if ($p -eq 1) { $VatCash = $VATP1 }
        if ($p -eq 3) {
            $VatCash = -([decimal]1.90 + $VatCashPayment) * $Inputs.VatRecovery
            $VatWriteDown = [decimal]1.90 + $VatCashPayment + $VatCash
        }
        $BreakFee = [decimal]0
        if ($Corrections -ge 5 -and !$Deal -and $p -eq 2) { $BreakFee = $RegulatoryFeeEur * $UsdPerEur }
        $EzCash = [decimal]0
        if ($Corrections -ge 6 -and $p -eq 1) { $EzCash = $EzPurchase }
        $OtherNet = $OtherRecurring + $VatCash + $Acquisition + $BreakFee + $EzCash - $MinorityInvestment
        $OwnerCash = $CommonIncome + $Dep - $InvestmentFixed - $Nwc - $OtherNet + $CashBorrow
        $Pledge = [decimal]0
        if ($p -eq 2) { $Pledge = $PledgedAurora * $Inputs.PortfolioRecovery }
        $Discount /= 1 + $Rate
        $ValueOfYears += ($OwnerCash + $Pledge) * $Discount
        $Plant += $InvestmentFixed - $Dep
        $OtherCapital += $OtherRecurring + $EzCash
        $OtherAssets += $VatCash - $VatWriteDown
        if ($Acquisition -gt 0) {
            $Trade += $DealOpeningWorkingCapital
            $Plant += $DealPurchaseIntangibles
            $OtherCapital += $Acquisition + $AcquiredDebt + $AddedMinority + $PriorPosition -
                $DealOpeningWorkingCapital - $DealPurchaseIntangibles
        }
        $Debt += $CashBorrow + $AcquiredDebt
        $Common += $CommonIncome - $TaxRelief - $VatWriteDown - $BreakFee - $OwnerCash + $PriorPosition
        $Minority += $MinorityInvestment + $AddedMinority
        $OperatingAssets = $Cash + $Trade + $Collateral - $Claims + $Plant + $OtherCapital + $Deferred + $OtherAssets
        $ErrorInBalance = $OperatingAssets - ($Debt + $Common + $Minority)
        if ([math]::Abs($ErrorInBalance) -gt $Tolerance) { throw "Balance fails $($Case.ID) period $p" }
        if ([math]::Abs($Sales - ($MSales + $DSales + $TargetSales + $FSales + $Catering)) -gt $Tolerance) { throw 'Segment total fails.' }
        $Growth = 0
        if ($LastRevenue -gt 0) { $Growth = $Sales / $LastRevenue - 1 }
        $LastRevenue = $Sales
        [pscustomobject]@{
            ID=$Case.ID; Period=$p; End=$DateValued.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$Sales
            Mobility=$MSales; Delivery=($DSales+$Catering); Catering=$Catering; Target=$TargetSales
            Freight=$FSales; EBIT=$EBIT; Growth=$Growth
            RestrictedIncome=$RestrictedIncome; Interest=$Interest; Tax=$Tax; MinorityIncome=$MinorityProfit
            NetIncome=$CommonIncome; DA=$Dep; Capex=$InvestmentFixed; WorkingCapital=$Nwc; Other=$OtherNet
            Borrowing=$CashBorrow; OwnerCF=$OwnerCash; Pledge=$Pledge; PV=(($OwnerCash+$Pledge)*$Discount)
            OperatingAssets=$OperatingAssets; Debt=$Debt; Equity=$Common; Minority=$Minority
            BalanceError=$ErrorInBalance; FleetDep=$FleetDep; Ppa=$Ppa
            OperatingCash=$Cash; Trade=$Trade; Restricted=$Collateral; InsuranceClaims=$Claims
            NetPlant=$Plant; GoodwillAndOther=$OtherCapital; DeferredTax=$Deferred; OtherAssets=$OtherAssets
            Acquisition=($Acquisition+$EzCash); BreakFee=$BreakFee; RegularInvestment=$Investment
            MobilityContribution=($MSales-$MCosts)
            DeliveryContribution=($DSales+$Catering-$DCosts); TargetContribution=($TargetSales-$TargetCosts)
        }
    }
    $EndYear = $Years[-1]
    $TerminalEBIT = $EndYear.EBIT
    if ($Corrections -ge 3) { $TerminalEBIT += $EndYear.Ppa }
    $TerminalOps = ($TerminalEBIT + $EndYear.RestrictedIncome) * (1 + $g)
    $MinorityForward = $EndYear.MinorityIncome * (1 + $g)
    $TaxRetention = 1 - $Inputs.NormalCashTax
    $NOPAT = $TerminalOps * $TaxRetention - $MinorityForward
    $TerminalInterest = $Debt * $Inputs.DebtRate
    $TerminalNI = $NOPAT - $TerminalInterest * $TaxRetention
    $TerminalInvestment = $g / $TerminalReturn * $NOPAT
    $TerminalFunding = $DebtFraction * $TerminalInvestment
    if ($WithoutBorrowing) { $TerminalFunding = 0 }
    $TerminalOwnerCash = $TerminalNI - $TerminalInvestment + $TerminalFunding
    $TerminalPV = $TerminalOwnerCash / ($Rate - $g) * $Discount
    $Raw = ($ValueOfYears + $TerminalPV + $Surplus) / $ShareBasis
    return [pscustomobject]@{
        ID=$Case.ID; Probability=$Case.Probability; Fair=[math]::Max([decimal]0,$Raw); Raw=$Raw
        ExplicitPV=$ValueOfYears; TerminalPV=$TerminalPV; Excess=$Surplus; R=$TerminalReturn
        TerminalNI=$TerminalNI; TerminalNOPAT=$NOPAT; TerminalInvestment=$TerminalInvestment
        TerminalBorrow=$TerminalFunding; TerminalOwnerCash=$TerminalOwnerCash; TerminalEBIT=($TerminalEBIT*(1+$g))
        Rows=$Years; P5Gap=($Years[4].Revenue / $Case.Size5 - 1); P10Gap=($EndYear.Revenue / $Case.Size10 - 1)
    }
}

$Recorded = Import-Csv (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$MaximumStep = 6
$AllStages = for ($Stage = 0; $Stage -le $MaximumStep; $Stage++) {
    $Step = foreach ($Case in $Cases) { Rebuild $Case $Stage $RateRechecked $false $false }
    foreach ($Result in $Step) {
        [pscustomobject]@{ Stage=$Stage; ID=$Result.ID; Probability=$Result.Probability; Fair=$Result.Fair; Raw=$Result.Raw }
    }
}
$AllStages | Export-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation
$Audit = foreach ($Case in $Cases) {
    $Base = Rebuild $Case 0 $RateRechecked $false $false
    $Prior = $Recorded | Where-Object ID -eq $Case.ID
    if ([math]::Abs($Base.Fair - [decimal]$Prior.Base) -gt $Tolerance) { throw "Audit mismatch $($Case.ID): $($Base.Fair) versus $($Prior.Base)" }
    $Base
}
$Final = foreach ($Case in $Cases) { Rebuild $Case $MaximumStep $RateRechecked $false $false }
$AllYears = foreach ($Result in $Final) { $Result.Rows }
$AllYears | Export-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
$Summary = foreach ($Case in $Cases) {
    $Base = $Audit | Where-Object ID -eq $Case.ID
    $Latest = $Final | Where-Object ID -eq $Case.ID
    $Down = Rebuild $Case $MaximumStep ($RateRechecked-[decimal]0.01) $false $false
    $Up = Rebuild $Case $MaximumStep ($RateRechecked+[decimal]0.01) $false $false
    $NoBorrow = Rebuild $Case $MaximumStep $RateRechecked $true $false
    $Hold = Rebuild $Case $MaximumStep $RateRechecked $false $true
    [pscustomobject]@{
        ID=$Case.ID; Probability=$Case.Probability; Recomputed=$Base.Fair; Value=$Latest.Fair; Raw=$Latest.Raw
        Minus100=$Down.Fair; Plus100=$Up.Fair; NoBorrow=$NoBorrow.Fair; Frozen=$Hold.Fair
        ExplicitPV=$Latest.ExplicitPV; TerminalPV=$Latest.TerminalPV; Excess=$Latest.Excess
        R=$Latest.R; TerminalNOPAT=$Latest.TerminalNOPAT; TerminalInvestment=$Latest.TerminalInvestment
        TerminalBorrow=$Latest.TerminalBorrow; TerminalNI=$Latest.TerminalNI
        TerminalOwnerCash=$Latest.TerminalOwnerCash; TerminalEBIT=$Latest.TerminalEBIT
        P5Gap=$Latest.P5Gap; P10Gap=$Latest.P10Gap
    }
}
$Summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-outcomes.csv') -NoTypeInformation
$Summary | Format-Table ID,Probability,Recomputed,Value,Minus100,Plus100,NoBorrow,Frozen -AutoSize
foreach ($Group in ($AllStages | Group-Object Stage)) {
    $Fair = [decimal]0
    $RoundedFair = [decimal]0
    $Mass = [decimal]0
    foreach ($Result in $Group.Group) {
        $Fair += $Result.Fair * $Result.Probability
        $RoundedFair += [decimal]::Round($Result.Fair,2) * $Result.Probability
        $Mass += $Result.Probability
        if ($Result.Probability -ge [decimal]0.10 -and $Result.Probability % [decimal]0.05 -ne 0) { throw 'Invalid probability step.' }
        if ($Result.Probability % [decimal]0.01 -ne 0) { throw 'Invalid probability precision.' }
    }
    if ($Mass -ne 1) { throw 'Weights must sum to one.' }
    "Stage=$($Group.Name), exact=$Fair, weighted from displayed outcomes=$RoundedFair"
}
"Annual rows=$($AllYears.Count), maximum absolute balance error=$((($AllYears | ForEach-Object { [math]::Abs($_.BalanceError) }) | Measure-Object -Maximum).Maximum)"

