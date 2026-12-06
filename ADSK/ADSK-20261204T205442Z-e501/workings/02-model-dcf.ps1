param(
    [ValidateSet('Base','Rank','Export')][string]$Mode = 'Base',
    [string]$Parameter,
    [decimal]$InputValue
)
$ErrorActionPreference = 'Stop'
# Reporting units: USD millions, millions of shares. Rates in decimals or explicitly in percentage points.
$ValueDate = [datetime]'2026-12-04'
$Treasury = [decimal]0.0508
$ERP = [decimal]0.0462
$Shares = [decimal]209
$MinimumCash = [decimal]450
$ForeignCashReserve = [decimal]50
$CashAndMarketables = [decimal]1901
$PrivateBook = [decimal]392
$PrivateSoldBook = [decimal]180
$PrivateSale = [decimal]286
$TaxOnSale = [decimal]0.21
$ShareOfRemainingPrivateBook = [decimal]0.50
$OtherPredateOwnerCash = [decimal]0
$Debt0 = [decimal]4500
$BookDebt = [decimal]4469
$FiledEquity = [decimal]3819
$Opening = [ordered]@{
    Receivables = [decimal]939; OperatingOther = [decimal]658; Accrued = [decimal]1303
    DeferredRevenue = [decimal]4231; ContractCost = [decimal]794
    Host = [decimal]185; LeaseAsset = [decimal]152; LeaseDebt = [decimal]234
    TaxAssetNet = [decimal]506; PPE = [decimal]127; Intangibles = [decimal]957; Goodwill = [decimal]7445
}
$FirstGrossInterest = [decimal]178.75
$TaxRelief = @(65,55,40,25,10,0,0,0,0,0)
$OldIntangAmort = @(194,159,126,106,83,57,49,45,44,42)
$RevenueCodes = @('DesignAEC','AutoCAD','Construction','Manufacturing','MaintainX','MediaOther')
$SeedYield = @(2100,975,30000,1200,16000,900) # USD per worker-equivalent, account or site, in code order
$Q4FY27 = @(900,540,218,431.5,27,111)
$NineFY27 = @(2515,1533,589,1163,33,307)
$NineFY28Growth = @(10.5,8,19,11,0,5)
$Q4FY28Growth = @(10,7,18,10.5,0,4)
$NineFY28MaintainX = [decimal]125
$Q4FY28MaintainX = [decimal]46
$EarlyCycle = @(0,-0.02,-0.07,-0.09,-0.05,-0.02,0,0,0,0)
$CycleExposure = @(0.70,0.30,1.00,0.45,0.15,0.10)
$Distress = [ordered]@{ CashAndSecurities=600; ReceivablesOther=350; SoftwareAndCustomers=3050; Debt=4500; ClaimsAndCosts=450 }
$Sizes = @{ A=@(11500,15500); B=@(14000,22000); C=@(8800,9500) }
$Weights = [ordered]@{ A=[decimal]0.59; B=[decimal]0.25; C=[decimal]0.15; D=[decimal]0.01 }
$Base = [ordered]@{
    StableGrowth=[decimal]0.025; MatureTax=[decimal]0.22; MoatReturn=[decimal]0.15
    CoreAECVolumes=[decimal]0; LifecycleVolumes=[decimal]0; DisplacedAECVolumes=[decimal]0
    CoreSales=[decimal]0.248; LifecycleSales=[decimal]0.227
    DeliveryCost=[decimal]0; PhysicalCapex=[decimal]0
    DeferredRevenue=[decimal]0; IntangiblePurchases=[decimal]0
    RefinanceSpread=[decimal]0; FirstYearBookings=[decimal]0; CashTaxRelief=[decimal]155
    CycleSeverity=[decimal]1; MinimumCash=[decimal]450; StrategicResidual=[decimal]0.50
    CoreYield=[decimal]0; NonAECVolumes=[decimal]0; DisplacedYield=[decimal]0; CorporateOverhead=[decimal]0; ContractAssets=[decimal]0; HostingImplementation=[decimal]0
    DisplacedSales=[decimal]0.279; RnD=[decimal]0; SBC=[decimal]0; DistressedIP=[decimal]3050
}
# Each range is in the driver unit, in low, high order. Percent changes use decimals.
$Ranges = [ordered]@{
    StableGrowth=@(0.018,0.032); MatureTax=@(0.185,0.255); MoatReturn=@(0.12,0.19)
    CoreAECVolumes=@(-0.018,0.025); LifecycleVolumes=@(-0.055,0.035); DisplacedAECVolumes=@(-0.035,0.025)
    CoreSales=@(0.218,0.280); LifecycleSales=@(0.201,0.250)
    DeliveryCost=@(-0.012,0.018); PhysicalCapex=@(-0.0015,0.0035)
    DeferredRevenue=@(-0.065,0.045); IntangiblePurchases=@(-0.004,0.012)
    RefinanceSpread=@(-0.008,0.017); FirstYearBookings=@(-0.036,0.027); CashTaxRelief=@(55,240)
    CycleSeverity=@(0.4,1.9); MinimumCash=@(300,650); StrategicResidual=@(0.25,0.75)
    CoreYield=@(-0.008,0.010); NonAECVolumes=@(-0.023,0.028); DisplacedYield=@(-0.015,0.012); CorporateOverhead=@(-0.008,0.012); ContractAssets=@(-0.016,0.021); HostingImplementation=@(-0.003,0.006)
    DisplacedSales=@(0.248,0.312); RnD=@(-0.015,0.020); SBC=@(-0.014,0.019); DistressedIP=@(2150,4100)
}
# Volume = renewed plus new paid roles/projects/sites, net of seats or projects lost.
# Sequences for periods 2 to 10, in percentage points. Yields are realized monetization at each unit.
$Volume = @{
    A=@{
        DesignAEC=@(4,3,3.5,4,5,4.5,3.6,2.8,1.7); AutoCAD=@(2,1,1,1.5,2.5,2.5,2.1,1.7,1.3)
        Construction=@(11,10,10,11,12,10,8,5,2.5); Manufacturing=@(6,5,5,5.5,6,5.5,4.5,3.5,2.3)
        MaintainX=@(25,20,17,15,13,11,9,5,3); MediaOther=@(3,2,2,2,3,3,2.5,2,1.7)
    }
    B=@{
        DesignAEC=@(6,7,7,8,8.5,7.8,6.5,4.1,2.0); AutoCAD=@(4,4,4,4,4.5,4,3.5,2.4,1.4)
        Construction=@(20,22,23,22,20,17,13,8,3.0); Manufacturing=@(8,8,8,8,8,7,5.8,4,2.3)
        MaintainX=@(35,39,40,38,35,29,22,11,4); MediaOther=@(4,4,4,4,4,3.5,3,2.5,1.7)
    }
    C=@{
        DesignAEC=@(1,-4,-5,-4,-0.5,0.3,1,1.2,1.5); AutoCAD=@(0,-4,-5.5,-4,0,1,1,1.1,1.2)
        Construction=@(5,0,-3,-2,2.5,3,3,2.8,2); Manufacturing=@(4,2,1,1,3,3,3,2.5,1.8)
        MaintainX=@(18,12,8,6,6,6,5,4,3); MediaOther=@(2,1.5,1,1,2,2,2,2,1.7)
    }
}
$Yield = @{
    A=@{DesignAEC=@(3,3,3,3,2.8,2.7,2.5,2.3,2.0);AutoCAD=@(3,2.8,2.7,2.5,2.4,2.3,2.2,2.0,1.8);Construction=@(3,3,3,3,3,3,2.8,2.4,1.9);Manufacturing=@(3,3,3,3,2.8,2.8,2.5,2.2,2);MaintainX=@(4,4,4,4,3.5,3,2.7,2.4,1.7);MediaOther=@(2,2,2,2,2,2,2,2,1.7)}
    B=@{DesignAEC=@(4,4,4,4,4,3.8,3.5,2.8,2.0);AutoCAD=@(3.5,3.5,3.5,3.3,3,2.8,2.6,2.1,1.8);Construction=@(4,4,4,4.5,5,5,4,3,1.8);Manufacturing=@(3.5,4,4,4,4,3.6,3.1,2.5,2);MaintainX=@(5,6,6,6,6,5.8,5,3.4,1.8);MediaOther=@(2,2,2,2,2,2,2,2,1.7)}
    C=@{DesignAEC=@(2,0,-1,-1,0.25,0.5,1,1.25,1.5);AutoCAD=@(2,0,-1,-1,0.25,0.5,1,1.25,1.5);Construction=@(3,1,0,0,1,1,1.2,1.4,1.5);Manufacturing=@(2,1,0.5,0.5,1,1.5,1.5,1.5,1.5);MaintainX=@(3,3,2,2,2,2,2,2,1.7);MediaOther=@(2,2,2,2,2,2,2,2,1.7)}
}
# Operating cost percentages are ex allocated SBC and separately shown D&A. Starting levels are calibrated to Q3/FY26.
$Cost = @{
    A=@{Delivery=@(7.6,7.9,8.1,8.3,8.55,8.7,8.8,8.9,9.0,9.0);Sales=@(26.5,26.1,26.7,26.8,25.6,25.0,24.5,24.6,24.7,24.8);RD=@(18.2,18.4,18.8,19.0,18.8,18.6,18.5,18.7,18.8,19.0);GA=@(7.7,7.5,7.5,7.6,7.3,7.0,6.8,6.9,7.0,7.0);SBC=@(9.0,8.8,8.7,8.7,8.5,8.4,8.2,8.2,8.2,8.2)}
    B=@{Delivery=@(7.6,8.5,9.1,9.6,10.1,10.4,10.4,10.4,10.4,10.3);Sales=@(26.5,26.7,26.8,26.1,24.7,23.5,22.3,22.4,22.6,22.7);RD=@(18.2,19.3,20.0,20.0,19.2,18.6,17.5,17.4,17.5,17.5);GA=@(7.7,7.6,7.5,7.2,6.9,6.5,6.1,6.1,6.2,6.2);SBC=@(9.0,9.0,9.0,8.9,8.5,8.2,8.0,8.0,8.0,8.0)}
    C=@{Delivery=@(7.6,8.0,8.7,9.2,9.7,9.8,9.8,9.8,9.8,9.8);Sales=@(26.5,27.2,28.6,29.4,29.7,29.1,28.5,28.0,27.9,27.9);RD=@(18.2,18.8,20.0,21.4,22.0,21.7,21.5,21.4,21.2,21.2);GA=@(7.7,7.9,8.2,8.5,8.5,8.3,8.1,8.0,7.9,7.9);SBC=@(9.0,9.0,9.2,9.4,9.3,9.1,9.0,8.9,8.8,8.8)}
}
$Fin = @{
    A=@{Physical=@(0.85,0.90,0.95,0.98,1.00,1.00,1.00,0.98,0.96,0.95);Buy=@(1.1,1.0,1.0,1.0,1.0,1.1,1.2,1.2,1.2,1.2);Host=@(0.60,0.62,0.65,0.68,0.68,0.69,0.70,0.70,0.70,0.70);Deferred=@(49,48.8,47.8,47,47,47,47.5,47.5,47.5,47.5);Contract=9.0; DebtRate=@(0,4.25,4.45,4.55,4.70,4.75,4.95,5.10,5.2,5.35)}
    B=@{Physical=@(0.85,0.96,1.05,1.16,1.24,1.28,1.25,1.23,1.20,1.20);Buy=@(1.1,1.4,1.7,1.8,1.8,1.7,1.7,1.7,1.6,1.6);Host=@(0.60,0.69,0.78,0.88,0.94,0.93,0.90,0.88,0.85,0.85);Deferred=@(49,49.0,48.5,48.2,48.8,49.2,49.7,50.1,50.3,50.5);Contract=9.5; DebtRate=@(0,4.25,4.4,4.5,4.6,4.65,4.80,4.85,4.90,5.0)}
    C=@{Physical=@(0.85,0.90,0.94,0.87,0.77,0.77,0.78,0.80,0.80,0.80);Buy=@(1.1,1.1,1.1,1.0,0.95,0.95,0.95,0.95,0.95,0.95);Host=@(0.60,0.64,0.68,0.68,0.65,0.62,0.61,0.60,0.60,0.60);Deferred=@(49,47,44,41,38,37,36.5,36.5,36.5,36.5);Contract=8.5; DebtRate=@(0,4.55,4.95,5.3,5.75,5.85,6.00,6.20,6.30,6.40)}
}
$FadeIndex = 6 # Zero indexed, period 7
$ReplacementRamp = @(0,0,0,0,0,0,0,0.25,0.60,1.0)
$ReplacementAmortRate = [decimal]0.12
$PriorCap = [decimal]2621 + [decimal]2287 - ([decimal]1599+[decimal]287+[decimal]267-$MinimumCash) - [decimal]168
$LatestFYCap = [decimal]3045 + [decimal]2483 - ([decimal]2973-$MinimumCash) - [decimal]346
$RiskBase = $Treasury + $ERP
function DecimalRound([decimal]$Number, [int]$Digits = 2) { [decimal]::Round($Number, $Digits) }
function CopyInputs($Source) {
    $Copy = @{}
    foreach ($key in $Source.Keys) { $Copy[$key] = $Source[$key] }
    $Copy
}
$KnownPV = [decimal]100
for ($j=0; $j -lt 2; $j++) { $KnownPV /= [decimal]1.10 }
if ((DecimalRound $KnownPV) -ne [decimal]82.64) { throw 'Discount factor test failed' }
$Q4Days = ([datetime]'2027-01-31' - [datetime]'2026-10-31').Days
$Rest = [decimal](([datetime]'2027-01-31' - $ValueDate).Days) / $Q4Days
$Early = 1 - $Rest
$FirstRevenue = @{}
$PeriodOneBridge = foreach ($j in 0..5) {
    $name = $RevenueCodes[$j]
    $nine = [decimal]$NineFY27[$j] * (1 + [decimal]$NineFY28Growth[$j] / 100)
    $q4next = [decimal]$Q4FY27[$j] * (1 + [decimal]$Q4FY28Growth[$j] / 100)
    if ($name -eq 'MaintainX') { $nine = $NineFY28MaintainX; $q4next = $Q4FY28MaintainX }
    $FirstRevenue[$name] = $Rest*[decimal]$Q4FY27[$j] + $nine + $Early*$q4next
    [pscustomobject]@{ Driver=$name; Q4FY27=$Q4FY27[$j]; Rest=$Rest*[decimal]$Q4FY27[$j]; NineFY28=$nine; Q4FY28=$q4next; Early=$Early*$q4next; P1=$FirstRevenue[$name] }
}
$Lease0 = $Opening.LeaseAsset - $Opening.LeaseDebt
$KnownOperatingCapital = $FiledEquity + $BookDebt - ($CashAndMarketables - $MinimumCash) - $PrivateBook
function GetValue($Inputs, [decimal]$DiscountRate, [bool]$NoBorrow = $false, [bool]$Freeze = $false) {
    $L0 = $Debt0 / ($KnownOperatingCapital + $Inputs.MinimumCash - $MinimumCash)
    $Ltv = $L0
    if ($NoBorrow) { $Ltv = [decimal]0 }
    $Excess = $CashAndMarketables - $Inputs.MinimumCash - $ForeignCashReserve + $PrivateSale - ($PrivateSale - $PrivateSoldBook)*$TaxOnSale + ($PrivateBook - $PrivateSoldBook)*$Inputs.StrategicResidual + $OtherPredateOwnerCash
    $Result = @{}
    foreach ($id in @('A','B','C')) {
        $FinCase = $Fin[$id]
        $CostCase = $Cost[$id]
        $Unit = @{}
        $Price = @{}
        $CashFloor = $Inputs.MinimumCash
        $BaseWorkingCore = $Inputs.MinimumCash + $Opening.Receivables + $Opening.OperatingOther - $Opening.Accrued - $Opening.DeferredRevenue
        $Working = $BaseWorkingCore + $Opening.ContractCost + $Lease0 + $Opening.TaxAssetNet
        $ReplacementAsset = [decimal]0; $PPE = $Opening.PPE; $Intangible = $Opening.Intangibles; $HostingAsset = $Opening.Host; $TaxAsset = $Opening.TaxAssetNet
        $Debt = $Debt0; $Equity = $KnownOperatingCapital + $Inputs.MinimumCash - $MinimumCash - $Debt0
        $R = $Inputs.MoatReturn
        if ($id -eq 'C') { $R = $DiscountRate }
        $PV = [decimal]0; $Factor = [decimal]1; $PreviousRevenue = [decimal]0
        $Rows = [System.Collections.Generic.List[object]]::new()
        for ($i=0; $i -lt 10; $i++) {
            $Revenue = [decimal]0
            $Line = @{}
            for ($j=0; $j -lt $RevenueCodes.Count; $j++) {
                $name = $RevenueCodes[$j]
                if ($i -eq 0) {
                    $Price[$name] = [decimal]$SeedYield[$j]
                    $Unit[$name] = $FirstRevenue[$name] * (1 + $Inputs.FirstYearBookings) / $Price[$name]
                } else {
                    $v = [decimal]$Volume[$id][$name][$i-1]/100
                    if ($i -lt 7) {
                        if ($id -eq 'A' -and $name -in @('DesignAEC','AutoCAD')) { $v += $Inputs.CoreAECVolumes }
                        if ($id -eq 'B' -and $name -in @('Construction','MaintainX')) { $v += $Inputs.LifecycleVolumes }
                        if ($id -eq 'C' -and $name -in @('DesignAEC','AutoCAD')) { $v += $Inputs.DisplacedAECVolumes }
                    }
                    $p = [decimal]$Yield[$id][$name][$i-1]/100
                    if ($i -lt 7) {
                        if ($name -in @('Manufacturing','MediaOther')) { $v += $Inputs.NonAECVolumes }
                        if ($name -in @('DesignAEC','AutoCAD')) {
                            if ($id -eq 'C') { $p += $Inputs.DisplacedYield } else { $p += $Inputs.CoreYield }
                        }
                    }
                    $Unit[$name] *= (1+$v)
                    $Price[$name] *= (1+$p)
                }
                $Line[$name] = $Unit[$name]*$Price[$name]*(1+[decimal]$CycleExposure[$j]*[decimal]$EarlyCycle[$i]*$Inputs.CycleSeverity)
                $Revenue += $Line[$name]
            }
            $Timing = [decimal]$i / 9
            $SalesMove = [decimal]0
            switch ($id) {
                'A' { $SalesMove = $Inputs.CoreSales - $Base.CoreSales }
                'B' { $SalesMove = $Inputs.LifecycleSales - $Base.LifecycleSales }
                'C' { $SalesMove = $Inputs.DisplacedSales - $Base.DisplacedSales }
            }
            $Delivery = $Revenue*([decimal]$CostCase.Delivery[$i]/100 + $Inputs.DeliveryCost*$Timing)
            $Sales = $Revenue*([decimal]$CostCase.Sales[$i]/100 + $SalesMove*$Timing)
            $RD = $Revenue*([decimal]$CostCase.RD[$i]/100 + $Inputs.RnD*$Timing)
            $GA = $Revenue*([decimal]$CostCase.GA[$i]/100+$Inputs.CorporateOverhead*$Timing)
            $SBC = $Revenue*([decimal]$CostCase.SBC[$i]/100 + $Inputs.SBC*$Timing)
            $Capex = $Revenue*([decimal]$FinCase.Physical[$i]/100 + $Inputs.PhysicalCapex)
            $Purchased = $Revenue*([decimal]$FinCase.Buy[$i]/100 + $Inputs.IntangiblePurchases)
            $HostingAdd = $Revenue*([decimal]$FinCase.Host[$i]/100+$Inputs.HostingImplementation*$Timing)
            $Dep = [decimal]0.23*$PPE + [decimal]0.25*$Capex
            $IntAmort = [decimal]$OldIntangAmort[$i]+[decimal]0.17*$Purchased
            $HostAmort = [decimal]0.25*$HostingAsset+[decimal]0.2*$HostingAdd
            if ($Freeze -and $i -gt $FadeIndex) {
                $F = $Rows[$FadeIndex]
                $Capex=$Revenue*$F.Capex/$F.Revenue
                $Dep=$Revenue*$F.Dep/$F.Revenue
                $IntAmort=$Revenue*$F.IntAmort/$F.Revenue
                $HostAmort=$Revenue*$F.HostAmort/$F.Revenue
            }
            $IntAmort = [Math]::Min($Intangible + $Purchased,$IntAmort)
            $Dep = [Math]::Min($PPE+$Capex,$Dep)
            $HostAmort = [Math]::Min($HostingAsset+$HostingAdd,$HostAmort)
            $ReplacementAmort = $ReplacementAsset*$ReplacementAmortRate
            if ($Freeze -and $i -gt $FadeIndex) { $ReplacementAmort = [decimal]0 }
            $DA = $Dep + $IntAmort + $HostAmort + $ReplacementAmort
            $EBIT = $Revenue-$Delivery-$Sales-$RD-$GA-$SBC-$DA
            if ($Freeze -and $i -gt $FadeIndex) { $EBIT=$Revenue*$Rows[$FadeIndex].Margin }
            $BookRate = [decimal]0.205 + ($Inputs.MatureTax-[decimal]0.205)*[Math]::Min([decimal]1,([decimal]$i/4))
            $Benefit = [decimal]$TaxRelief[$i]*$Inputs.CashTaxRelief/155
            $TaxAsset -= $Benefit
            $CashFloor = $Inputs.MinimumCash * $Revenue / [decimal]9200
            $AR = $Revenue*[decimal]0.125
            $Other = $Revenue*[decimal]0.074
            $Accrued = $Revenue*[decimal]0.153
            $Def = $Revenue*([decimal]$FinCase.Deferred[$i]/100 + $Inputs.DeferredRevenue*$Timing)
            $Contract = $Revenue*([decimal]0.089+([decimal]$FinCase.Contract/100-[decimal]0.089+$Inputs.ContractAssets)*$Timing)
            $LeaseAsset = $Revenue*[decimal]0.0175
            $LeaseDebt = $Revenue*[decimal]0.0265
            $WorkingNew = $CashFloor+$AR+$Other-$Accrued-$Def+$Contract+$LeaseAsset-$LeaseDebt+$TaxAsset
            if ($Freeze -and $i -gt $FadeIndex) {
                $freezeWC = $Rows[$FadeIndex].WC / $Rows[$FadeIndex].Revenue
                $WorkingNew = $Working + $Revenue*$freezeWC
                $Def = $CashFloor+$AR+$Other-$Accrued+$Contract+$LeaseAsset-$LeaseDebt+$TaxAsset-$WorkingNew
            }
            $WC = $WorkingNew - $Working
            $OrganicNetI = $Capex-$DA+$WC+$Purchased+$HostingAdd
            $StableNetI = $EBIT*(1-$Inputs.MatureTax)*$Inputs.StableGrowth/$R
            $Replacement = [decimal]$ReplacementRamp[$i]*[Math]::Max([decimal]0,$StableNetI-$OrganicNetI)
            $NetI = $OrganicNetI+$Replacement
            $Borrow = $L0*$NetI
            if ($NoBorrow -and $Borrow -gt 0) { $Borrow = [decimal]0 }
            $Rate = [decimal]$FinCase.DebtRate[$i]/100 + $Inputs.RefinanceSpread*$Timing
            if ($i -eq 0) { $Rate=$FirstGrossInterest/$Debt0 }
            $Interest = $Debt*$Rate
            $PBT = $EBIT-$Interest
            $BookTax = $PBT*$BookRate
            $NI = $PBT-$BookTax
            $Owner = $NI-$NetI+$Borrow
            $Factor /= (1+$DiscountRate)
            $PV += $Factor*$Owner
            $PPE += $Capex-$Dep
            $Intangible += $Purchased-$IntAmort
            $ReplacementAsset += $Replacement-$ReplacementAmort
            $HostingAsset += $HostingAdd-$HostAmort
            $Debt += $Borrow
            $Equity += $NI-$Owner
            $OpAssets = $CashFloor+$AR+$Other+$Contract+$LeaseAsset+$TaxAsset+$PPE+$Intangible+$HostingAsset+$ReplacementAsset+$Opening.Goodwill
            $OpLiab = $Accrued+$Def+$LeaseDebt
            $Check = $OpAssets-$OpLiab-$Debt-$Equity
            if ([Math]::Abs($Check) -gt [decimal]0.000001) { throw "Unbalanced $id P$($i+1): $Check" }
            $Growth = [decimal]0
            if ($i -gt 0) { $Growth = $Revenue/$PreviousRevenue-1 }
            $Record = [ordered]@{
                ID=$id; P=$i+1; End=$ValueDate.AddYears($i+1).ToString('yyyy-MM-dd')
                Revenue=$Revenue; Growth=$Growth; Delivery=$Delivery; Sales=$Sales; RD=$RD; GA=$GA; SBC=$SBC
                DA=$DA; EBIT=$EBIT; Margin=$EBIT/$Revenue; Interest=$Interest; PBT=$PBT; BookTax=$BookTax; CashTax=$BookTax-$Benefit; NI=$NI
                Capex=$Capex; WC=$WC; Purchased=$Purchased; HostingAdd=$HostingAdd; Replacement=$Replacement; NetInvestment=$NetI; Borrow=$Borrow; OwnerCF=$Owner; Factor=$Factor; PV=$Factor*$Owner
                CashFloor=$CashFloor; AR=$AR; OperatingOther=$Other; ContractAsset=$Contract; LeaseAsset=$LeaseAsset; NetTaxAsset=$TaxAsset
                PPE=$PPE; Intangibles=$Intangible; ReplacementAsset=$ReplacementAsset; HostedAsset=$HostingAsset; Goodwill=$Opening.Goodwill; OperatingAssets=$OpAssets
                OperatingAccrued=$Accrued; DeferredRevenue=$Def; OperatingLeaseDebt=$LeaseDebt; OperatingLiabilities=$OpLiab
                Debt=$Debt; OperatingEquity=$Equity; BalanceCheck=$Check; Dep=$Dep; IntAmort=$IntAmort; HostAmort=$HostAmort; ReplacementAmort=$ReplacementAmort; DebtRate=$Rate; TaxRate=$BookRate
            }
            for ($j=0; $j -lt $RevenueCodes.Count; $j++) {
                $name=$RevenueCodes[$j]
                $Record[$name]=$Line[$name]
                $Record["${name}Units"]=$Line[$name]/$Price[$name]
                $Record["${name}Yield"]=$Price[$name]
            }
            $Rows.Add([pscustomobject]$Record)
            $PreviousRevenue = $Revenue
            $Working = $WorkingNew
        }
        $Last = $Rows[9]
        $g = $Inputs.StableGrowth
        $TVRevenue = $Last.Revenue*(1+$g)
        $TVEBIT = $TVRevenue*$Last.Margin
        $NOPAT = $TVEBIT*(1-$Inputs.MatureTax)
        $TVNI = ($TVEBIT-$Debt*$Last.DebtRate)*(1-$Inputs.MatureTax)
        $NetInvest = $NOPAT*$g/$R
        if (!$Freeze -and [Math]::Abs($Last.NetInvestment*(1+$g)-$NetInvest) -gt [decimal]0.00001) {
            throw "Terminal investment fails to converge for $id"
        }
        $TermOwner = $TVNI-$NetInvest+$Ltv*$NetInvest
        $TV = $TermOwner/($DiscountRate-$g)
        $Raw = ($TV*$Factor+$PV+$Excess)/$Shares
        $Floor = [Math]::Max([decimal]0,$Raw)
        $Result[$id] = [pscustomobject]@{ID=$id; Value=$Floor; Raw=$Raw; ExplicitPV=$PV; TerminalPV=$TV*$Factor
            Excess=$Excess; Leverage=$L0; R=$R; ReinvestShare=$g/$R; TVRevenue=$TVRevenue; TVEBIT=$TVEBIT; TVNOPAT=$NOPAT; TVNI=$TVNI
            TVInvestment=$NetInvest; TVBorrow=$Ltv*$NetInvest; TVOwner=$TermOwner; TerminalValue=$TV; Rows=$Rows
        }
    }
    $DRaw = ([decimal]$Distress.CashAndSecurities+$Distress.ReceivablesOther+$Inputs.DistressedIP-$Distress.Debt-$Distress.ClaimsAndCosts)/$Shares
    $Result['D']=[pscustomobject]@{ID='D'; Value=[Math]::Max([decimal]0,$DRaw); Raw=$DRaw}
    [decimal]$PriceWeighted=0
    foreach ($id in $Weights.Keys) { $PriceWeighted += $Weights[$id]*$Result[$id].Value }
    [pscustomobject]@{Weighted=$PriceWeighted; Cases=$Result; DiscountRate=$DiscountRate; Excess=$Excess; Leverage=$L0}
}
$Inputs = CopyInputs $Base
if ($Parameter) {
    if (!$Inputs.ContainsKey($Parameter)) { throw "Unknown driver $Parameter" }
    $Inputs[$Parameter]=$InputValue
}
$Valuation = GetValue $Inputs $RiskBase
$SensitivityRows = @()
if ($Mode -ne 'Rank') {
    $LowRate = GetValue $Inputs ($RiskBase-[decimal]0.01)
    $HighRate = GetValue $Inputs ($RiskBase+[decimal]0.01)
    $Unfunded = GetValue $Inputs $RiskBase $true
    $Frozen = GetValue $Inputs $RiskBase $false $true
    $SensitivityRows = foreach ($id in $Weights.Keys) {
        $End=$Valuation.Cases[$id]
        [pscustomobject]@{ ID=$id; Weight=$Weights[$id]; Base=(DecimalRound $End.Value); Raw=(DecimalRound $End.Raw); LowRate=(DecimalRound $LowRate.Cases[$id].Value); HighRate=(DecimalRound $HighRate.Cases[$id].Value); NoNewBorrowing=(DecimalRound $Unfunded.Cases[$id].Value); Frozen=(DecimalRound $Frozen.Cases[$id].Value) }
    }
}
if ($Mode -eq 'Rank' -or $Mode -eq 'Export') {
    $RangesTable = foreach ($key in $Ranges.Keys) {
        $Trial = CopyInputs $Inputs
        $Trial[$key]=[decimal]$Ranges[$key][0]
        $VL=(GetValue $Trial $RiskBase).Weighted
        $Trial[$key]=[decimal]$Ranges[$key][1]
        $VH=(GetValue $Trial $RiskBase).Weighted
        [pscustomobject]@{Driver=$key; Base=$Inputs[$key]; Low=$Ranges[$key][0]; ValueLow=(DecimalRound $VL); High=$Ranges[$key][1]; ValueHigh=(DecimalRound $VH); Spread=(DecimalRound ([Math]::Abs($VL-$VH)))}
    }
    $Ranked = $RangesTable | Sort-Object Spread -Descending
    if ($Mode -eq 'Export') { $Ranked | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-range-runs.csv') }
    $Ranked | Format-Table -AutoSize
}
if ($Mode -ne 'Rank') {
    "r $RiskBase | L $($Valuation.Leverage) | excess $($Valuation.Excess) | weighted value $(DecimalRound $Valuation.Weighted)"
    $HistoricalROIC = [decimal]1578*(1-[decimal]479/1603)/(($PriorCap+$LatestFYCap)/2)
    $NormalizedHistoricalROIC = [decimal]1794*(1-$Base.MatureTax)/(($PriorCap+$LatestFYCap)/2)
    "Historical invested capital FY25 $PriorCap and FY26 $LatestFYCap"
    "FY26 reported and normalized ROIC: $(DecimalRound (100*$HistoricalROIC))% / $(DecimalRound (100*$NormalizedHistoricalROIC))%"
    $SensitivityRows | Format-Table -AutoSize
    if ($Mode -eq 'Export') {
        $SensitivityRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-value-summary.csv')
        $PeriodOneBridge | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '02-model-period-one.csv')
    }
    foreach ($id in @('A','B','C')) {
        $Case = $Valuation.Cases[$id]
        $p5=$Case.Rows[4]; $p10=$Case.Rows[9]
        "ID $id P5 $(DecimalRound $p5.Revenue) against $($Sizes[$id][0]); P10 $(DecimalRound $p10.Revenue) against $($Sizes[$id][1]); P10 growth $(DecimalRound (100*$p10.Growth))%"
        $Case | Select-Object ID,R,ReinvestShare,ExplicitPV,TerminalPV,TVRevenue,TVEBIT,TVNOPAT,TVNI,TVInvestment,TVBorrow,TVOwner,TerminalValue | Format-List
        if ($Mode -eq 'Export') {
            $Case.Rows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
        }
    }
}
