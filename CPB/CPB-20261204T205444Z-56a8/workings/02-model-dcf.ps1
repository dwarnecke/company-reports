param(
    [ValidateSet('Initial','Final')] [string]$Version = 'Final',
    [ValidateSet('Summary','Full','Rank','Groups')] [string]$Output = 'Full'
)
$ErrorActionPreference = 'Stop'

# USD millions, except ratios and per-share amounts. Historical inputs from FY2026 Form 10-K.
$Treasury = [decimal]0.0508
$ERP = [decimal]0.0462
$Rate = $Treasury + $ERP
$Shares = [decimal]300
$AuditedDebt = [decimal]7137
$AuditedCash = [decimal]394
$AuditedCommon = [decimal]3852
$MinorityBook = [decimal]304
$SellerDeferred = [decimal]135
$InterestPayable = [decimal]110
$DividendPayable = [decimal]118
$VIECash = [decimal]92
$MinParentCash = [decimal]200
$AuditedWC = [decimal]578 + 1612 + 136 - 1377 - (860 - 135 - 110) - 4
$AuditedFixed = [decimal]2868 + 4198
$OtherNetOpAssets = [decimal]5321 + 541 - 1393 - 603
$L = $AuditedDebt / ($AuditedDebt + $AuditedCommon + $MinorityBook + $SellerDeferred - ($AuditedCash - $VIECash - $MinParentCash))

# Aug. 2–Dec. 4 cut-off. Prior seasonal charge and conversion guide the estimated bridge.
$StubCommonIncome = [decimal]234
$StubWC = [decimal]115
$StubCapex = [decimal]150
$StubDA = [decimal]135
$StubRoutes = [decimal]9
$StubDividend = [decimal]75
$HybridFace = [decimal]300
$HybridFee = [decimal]4
$BaseHybridCoupon = [decimal]0.085
$TaxCreditUsage = [decimal[]]@(0,0,1,1,0,0,0,0,0,0)
$SupplierSettlement = [decimal]140
$MinoritySettlement = [decimal]357
$MinorityCashIncome = [decimal]8
$MinorityIncomeAtClosing = [decimal]3.3
$MealsBase = [decimal]5928
$SnacksBase = [decimal]3816
$MealsSeason = [decimal]0.36
$SnacksSeason = [decimal]0.33

# Group shares are working allocations. Deviations from segment unit/price growth are constant
# except for the first fiscal year, when stronger promotion and availability headwinds dominate.
$MealsNames = @('Soup and broth','Sauces','Other meals','Beverages')
$MealsMix = [decimal[]]@(0.43,0.31,0.17,0.09)
$MealsVolumeDiff = [decimal[]]@(-0.010,0.023,-0.005,-0.019)
$MealsPriceDiff = [decimal[]]@(-0.001,0.004,0,-0.009)
$SnacksNames = @('Crackers and cookies','Pretzels and chips','Bakery and other')
$SnacksMix = [decimal[]]@(0.48,0.36,0.16)
$SnacksVolumeDiff = [decimal[]]@(0.005,-0.004,-0.006)
$SnacksPriceDiff = [decimal[]]@(0.003,-0.003,-0.002)

# Paths have P1 through P10 entries. Period 1 segment revenue is built from the fiscal bridge
# using the first entries as FY27 volume and price and the second entries as FY28 growth.
$A = @{
    ID='A'; Name='Pantry Brands Hold'; Probability=[decimal]0.55
    MV=[decimal[]]@(-0.021,0.002,0.001,0,0,0,0,0,0,0)
    MP=[decimal[]]@(0.010,0.018,0.019,0.020,0.020,0.020,0.020,0.020,0.020,0.020)
    SV=[decimal[]]@(-0.063,-0.012,-0.008,-0.004,0,0,0,0,0,0)
    SP=[decimal[]]@(0.014,0.012,0.013,0.014,0.015,0.015,0.016,0.017,0.018,0.019)
    MS=[decimal[]]@(0.20,0.37,0.58,0.80,1,0.94,0.89,0.84,0.79,0.74)
    SS=[decimal[]]@(0.12,0.31,0.52,0.76,1,0.94,0.88,0.82,0.76,0.70)
    Programs=[decimal[]]@(80,75,65,46,30,27,25,25,25,25)
    Capex=[decimal[]]@(0.042,0.041,0.040,0.040,0.041,0.041,0.042,0.042,0.043,0.043)
    DA=[decimal[]]@(0.043,0.043,0.043,0.043,0.0425,0.042,0.042,0.042,0.042,0.042)
    WC=[decimal[]]@(0.044,0.044,0.043,0.043,0.042,0.042,0.041,0.040,0.039,0.039)
    Int=[decimal[]]@(0.048,0.049,0.050,0.051,0.051,0.051,0.051,0.051,0.051,0.051)
}
$B = @{
    ID='B'; Name='Snacks Route Recovery'; Probability=[decimal]0.20
    MV=$A.MV; MP=$A.MP
    SV=[decimal[]]@(-0.063,0.018,0.031,0.034,0.031,0.025,0.021,0.018,0.015,0.010)
    SP=[decimal[]]@(0.014,0.013,0.014,0.015,0.016,0.017,0.017,0.017,0.017,0.017)
    MS=$A.MS
    SS=[decimal[]]@(0.12,0.28,0.52,0.74,1,0.98,0.96,0.94,0.92,0.90)
    Programs=[decimal[]]@(80,82,75,54,35,30,27,25,25,25)
    Capex=[decimal[]]@(0.042,0.045,0.046,0.047,0.047,0.045,0.044,0.043,0.043,0.043)
    DA=[decimal[]]@(0.043,0.043,0.044,0.044,0.044,0.043,0.043,0.042,0.042,0.042)
    WC=[decimal[]]@(0.044,0.046,0.046,0.045,0.044,0.043,0.042,0.041,0.041,0.041)
    Int=[decimal[]]@(0.048,0.049,0.050,0.050,0.050,0.050,0.050,0.050,0.050,0.050)
}
$C = @{
    ID='C'; Name='Retailer Substitution'; Probability=[decimal]0.20
    MV=[decimal[]]@(-0.033,-0.030,-0.026,-0.022,-0.018,-0.015,-0.012,-0.009,-0.007,-0.005)
    MP=[decimal[]]@(0.010,0.011,0.011,0.011,0.012,0.013,0.014,0.014,0.014,0.014)
    SV=[decimal[]]@(-0.082,-0.054,-0.048,-0.041,-0.035,-0.031,-0.027,-0.023,-0.020,-0.016)
    SP=[decimal[]]@(0.013,0.012,0.012,0.013,0.013,0.014,0.014,0.015,0.015,0.016)
    MS=[decimal[]]@(0.1,0.26,0.42,0.58,0.75,0.80,0.85,0.90,0.95,1)
    SS=[decimal[]]@(0.1,0.26,0.42,0.58,0.75,0.80,0.85,0.90,0.95,1)
    Programs=[decimal[]]@(95,105,94,85,66,54,50,45,42,40)
    Capex=[decimal[]]@(0.040,0.037,0.035,0.034,0.035,0.037,0.039,0.040,0.041,0.042)
    DA=[decimal[]]@(0.043,0.043,0.043,0.042,0.041,0.041,0.041,0.041,0.041,0.041)
    WC=[decimal[]]@(0.049,0.052,0.052,0.051,0.050,0.049,0.047,0.046,0.046,0.046)
    Int=[decimal[]]@(0.048,0.052,0.056,0.059,0.061,0.062,0.062,0.062,0.062,0.062)
}
$Cases = @($A,$B,$C)

# Cost starting points: input/packaging, conversion/utilization, freight/route, brand/overhead.
# It is the disclosed total ratios, rather than the allocation, that are historical.
$MealsCostStart = [decimal[]]@(0.468,0.163,0.084,0.139)
$SnacksCostStart = [decimal[]]@(0.449,0.179,0.113,0.169)
$MealsCostMove = [decimal[]]@(-0.008,-0.007,-0.004,0.002)
$MealsLossMove = [decimal[]]@(0.006,0.012,0.005,0.002)
$SnacksCostMoveA = [decimal[]]@(-0.003,-0.007,-0.010,0.005)
$SnacksCostMoveB = [decimal[]]@(-0.006,-0.019,-0.025,0.002)
$SnacksCostMoveC = [decimal[]]@(0.005,0.016,0.009,0.002)
$CorpStart = [decimal]0.0145
$CorpEnd = [decimal]0.0125
$SBCEmbedded = [decimal]0.0058
$CreditFloor = [decimal]3.25
$CreditCushion = [decimal]0.10
$CreditProgramAddback = [decimal]0.5
$CreditForwardHaircut = [decimal]0.025
$SteadyCapexMove = @{A=[decimal]0.012;B=[decimal]0.013;C=[decimal]0.009}

# Sensitivity input changes are absolute amounts to terminal-ramp targets unless stated.
$Inputs = @{
    G=[decimal]0.0225; MoatR=[decimal]0.12; Tax=[decimal]0.24; MealsMargin=[decimal]0
    SnacksMargin=[decimal]0; MealsPrice=[decimal]0; SnacksUnits=[decimal]0
    Capex=[decimal]0; WC=[decimal]0; DA=[decimal]0; CreditSpread=[decimal]0
    MinorityPrice=[decimal]357; ConversionCost=[decimal]1; StubShift=[decimal]0
}
if ($Version -eq 'Final') {
    $Inputs.MealsMargin = [decimal]-0.0035
    $Inputs.SnacksMargin = [decimal]-0.0030
    $Inputs.CreditSpread = [decimal]0.0045
    $Inputs.MealsPrice = [decimal]-0.0015
}
$Ranges = [ordered]@{
    MealsMargin=[decimal[]]@(-0.022,0.018)
    SnacksMargin=[decimal[]]@(-0.023,0.025)
    MealsPrice=[decimal[]]@(-0.009,0.007)
    SnacksUnits=[decimal[]]@(-0.013,0.013)
    G=[decimal[]]@(0.0125,0.030)
    MoatR=[decimal[]]@(0.103,0.15)
    Capex=[decimal[]]@(-0.007,0.010)
    DA=[decimal[]]@(-0.004,0.003)
    WC=[decimal[]]@(-0.012,0.022)
    CreditSpread=[decimal[]]@(-0.005,0.012)
    Tax=[decimal[]]@(0.225,0.26)
    MinorityPrice=[decimal[]]@(298,357)
    ConversionCost=[decimal[]]@(0.60,1.45)
    StubShift=[decimal[]]@(-60,75)
}
$RecoveryProbability = [decimal]0.05
$RecoveryYear = 4
$DistressFCFF = [decimal]545
$DistressCash = [decimal]250
$DistressDebt = [decimal]7137
$DistressPriority = [decimal]450
$AssetRecovery = [decimal]578*0.90 + [decimal]1612*0.55 + [decimal]2868*0.45 + [decimal]4198*0.55 + [decimal]150 + $DistressCash

if (([decimal]3 * [decimal]0.1) -ne [decimal]0.3) { throw 'Decimal check failed.' }
if (([decimal]121/[decimal]1.10/[decimal]1.10) -ne [decimal]100) { throw 'Discounting check failed.' }
if (($A.Probability + $B.Probability + $C.Probability + $RecoveryProbability) -ne 1) { throw 'Probabilities must sum to one.' }
function Round-N([decimal]$Value, [int]$Places=1) { [decimal]::Round($Value,$Places) }
function Sum-Dec($Values) {
    $Total = [decimal]0
    foreach($V in $Values) { $Total += $V }
    $Total
}
function Max-Dec([decimal]$AValue,[decimal]$BValue) {
    if($AValue -ge $BValue){ return $AValue }
    $BValue
}
function New-Inputs($Map, [string]$Key, [decimal]$Value) {
    $Result = $Map.Clone(); $Result[$Key] = $Value; $Result
}
function New-GroupState($Name,$Mix,$VolumeDiff,$PriceDiff,[decimal]$Base,[decimal]$Season,[decimal]$V27,[decimal]$P27,[decimal]$V28,[decimal]$P28) {
    for($J=0;$J -lt $Mix.Count;$J++) {
        $Q27 = [decimal]1 + $V27 + $VolumeDiff[$J]
        $Price27 = [decimal]1 + $P27 + $PriceDiff[$J]
        $Q28 = $Q27 * (1 + $V28 + $VolumeDiff[$J])
        $Price28 = $Price27 * (1 + $P28 + $PriceDiff[$J])
        $BaseGroup = $Base * $Mix[$J]
        $Q1 = (1-$Season)*$Q27 + $Season*$Q28
        $P1 = ((1-$Season)*$Q27*$Price27 + $Season*$Q28*$Price28) / $Q1
        [pscustomobject]@{
            Name=$Name[$J]; Q=$Q1; P=$P1; Base=$BaseGroup; VD=$VolumeDiff[$J]; PD=$PriceDiff[$J]
            FY27=$BaseGroup*$Q27*$Price27; FY28=$BaseGroup*$Q28*$Price28
        }
    }
}
function Step-Groups($Groups,[decimal]$V,[decimal]$P,[decimal]$Weight) {
    foreach($Group in $Groups) {
        $Group.Q *= 1+$V+$Weight*$Group.VD
        $Group.P *= 1+$P+$Weight*$Group.PD
    }
}
function Get-Interest([decimal]$Debt,[decimal]$Senior,[int]$Period) {
    if($Period -le 5) { return ($Debt-$HybridFace)*$Senior+$HybridFace*$BaseHybridCoupon }
    $Debt*$Senior
}
function Run-Case($Case,$In,[decimal]$Discount,[switch]$NoBorrow,[switch]$Freeze) {
    $M = @(New-GroupState $MealsNames $MealsMix $MealsVolumeDiff $MealsPriceDiff $MealsBase $MealsSeason $Case.MV[0] $Case.MP[0] $Case.MV[1] $Case.MP[1])
    $S = @(New-GroupState $SnacksNames $SnacksMix $SnacksVolumeDiff $SnacksPriceDiff $SnacksBase $SnacksSeason $Case.SV[0] $Case.SP[0] $Case.SV[1] $Case.SP[1])
    $StubIncome = $StubCommonIncome+$In.StubShift
    $Cash = $AuditedCash + $StubIncome + $StubDA - $StubCapex - $StubWC - $StubRoutes - $DividendPayable - $StubDividend - $HybridFee
    $Excess = $Cash - $VIECash - $MinParentCash
    $Cash -= $Excess
    $Debt = $AuditedDebt
    $OpeningDebt = $Debt
    $Working = $AuditedWC + $StubWC
    $Fixed = $AuditedFixed + $StubCapex - $StubDA + $StubRoutes
    $Supplier = $SellerDeferred
    $Minority = $MinorityBook
    $Equity = $AuditedCommon + $StubIncome - $StubDividend - $HybridFee - $Excess
    if([math]::Abs($Cash+$Working+$Fixed+$OtherNetOpAssets-$Debt-$Supplier-$Minority-$InterestPayable-$Equity) -gt [decimal]0.00001){throw 'Opening BS does not balance.'}
    $Rows = [System.Collections.Generic.List[object]]::new()
    $GroupsOut = [System.Collections.Generic.List[object]]::new()
    $DF = [decimal]1; $PV = [decimal]0; $LastSales = [decimal]0
    $BorrowShare = $L
    if($NoBorrow){$BorrowShare = [decimal]0}
    for($I=0;$I -lt 10;$I++){
        $Y = $I+1
        $Fade = [decimal]$I / 9
        $CostIndex = $I
        if($Freeze -and $I -gt 4){$CostIndex=4}
        if($Y -gt 1){
            $DifferenceWeight = 1-$Fade*[decimal]0.8
            Step-Groups $M $Case.MV[$I] ($Case.MP[$I]+$In.MealsPrice*$Fade) $DifferenceWeight
            Step-Groups $S ($Case.SV[$I]+$In.SnacksUnits*$Fade) $Case.SP[$I] $DifferenceWeight
        }
        $Meal = Sum-Dec $(foreach($K in $M){$K.Base*$K.Q*$K.P})
        $Snack = Sum-Dec $(foreach($K in $S){$K.Base*$K.Q*$K.P})
        foreach($K in @($M+$S)){
            $GroupsOut.Add([pscustomobject]@{ID=$Case.ID;Y=$Y;Group=$K.Name;Units=(Round-N ($K.Q*100) 3);NetPrice=(Round-N ($K.P*100) 3);Sales=(Round-N ($K.Base*$K.Q*$K.P) 3)})
        }
        $Sales = $Meal+$Snack
        $MealMove = $MealsCostMove
        $SnackMove = $SnacksCostMoveA
        if($Case.ID -eq 'B'){$SnackMove=$SnacksCostMoveB}
        if($Case.ID -eq 'C'){$MealMove=$MealsLossMove;$SnackMove=$SnacksCostMoveC}
        $CostFade = [decimal]$CostIndex/9
        $MC = [decimal[]]@(for($J=0;$J -lt 4;$J++){$MealsCostStart[$J]+$MealMove[$J]*$Case.MS[$CostIndex]})
        $SC = [decimal[]]@(for($J=0;$J -lt 4;$J++){$SnacksCostStart[$J]+$SnackMove[$J]*$Case.SS[$CostIndex]})
        $MC[3]-=$In.MealsMargin*$CostFade
        $SC[3]-=$In.SnacksMargin*$CostFade
        $MealEBIT = $Meal*(1-(Sum-Dec $MC))
        $SnackEBIT = $Snack*(1-(Sum-Dec $SC))
        $CompanyCorpRate = $CorpStart+($CorpEnd-$CorpStart)*([decimal]$CostIndex/9)
        $Programs = $Case.Programs[$CostIndex]*$In.ConversionCost
        if($Freeze -and $I -gt 4){$Programs = $Rows[4].ProgramRatio*$Sales}
        $Corporate = $Sales*$CompanyCorpRate
        $EBIT = $MealEBIT+$SnackEBIT-$Corporate-$Programs
        if($Freeze -and $I -gt 4){$EBIT=$Sales*$Rows[4].Margin}
        $SBC = $Sales*$SBCEmbedded
        $Senior = $Case.Int[$I]+$In.CreditSpread*$Fade
        $Interest = Get-Interest $Debt $Senior $Y
        $EBT = $EBIT-$Interest
        $Taxes = (Max-Dec 0 ($EBT*$In.Tax-$TaxCreditUsage[$I]))
        $NCIEarnings = [decimal]0
        if($Y -lt 4){$NCIEarnings=$MinorityCashIncome}
        if($Y -eq 4){$NCIEarnings=$MinorityIncomeAtClosing}
        $Common = $EBT-$Taxes-$NCIEarnings
        $LateCapital = Max-Dec 0 (([decimal]$CostIndex-4)/5)
        $Capex = $Sales*($Case.Capex[$CostIndex]+$SteadyCapexMove[$Case.ID]*$LateCapital+$In.Capex*$CostFade)
        $DA = $Sales*($Case.DA[$CostIndex]+$In.DA*$CostFade)
        $EndWC = $Sales*($Case.WC[$CostIndex]+$In.WC*$CostFade)
        $DeltaWC = $EndWC-$Working
        $Routes = $Snack*[decimal]0.0018
        $SellerPay=[decimal]0; $NciPay=[decimal]0; $Released=[decimal]0
        if($Y -eq 1){$SellerPay=$SupplierSettlement;$Released+=$Supplier;$Supplier=0}
        if($Y -eq 4){$NciPay=$In.MinorityPrice;$Released+=$Minority;$Minority=0}
        $Other = $Routes+$SellerPay+$NciPay
        $NetInvestment = $Capex-$DA+$DeltaWC+$Other
        $Borrow = $NetInvestment*$BorrowShare
        if($Case.ID -eq 'C'){
            $NextIndex = $I+1
            if($NextIndex -gt 9){$NextIndex=9}
            $NextRate = $Case.Int[$NextIndex]+$In.CreditSpread*([decimal]$NextIndex/9)
            $CreditEBITDA = $EBIT+$DA+$Programs*$CreditProgramAddback
            if($Y -lt 6){$CreditEBITDA*=(1-$CreditForwardHaircut)}
            $MaxInterest = $CreditEBITDA/($CreditFloor+$CreditCushion)
            $MaxDebt = $MaxInterest/$NextRate
            if($Y -lt 5){$MaxDebt=($MaxInterest-$HybridFace*$BaseHybridCoupon)/$NextRate+$HybridFace}
            if($Debt+$Borrow -gt $MaxDebt){$Borrow=$MaxDebt-$Debt}
        }
        $OCF = $Common-$NetInvestment+$Borrow
        $DF /= 1+$Discount
        $PV += $OCF*$DF
        $Growth = [decimal]0
        if($Y -gt 1){$Growth=$Sales/$LastSales-1}
        $LastSales=$Sales
        $Debt += $Borrow
        $Fixed += $Capex-$DA+$Routes
        $Working = $EndWC
        $Equity += $Common-$OCF+$Released-$SellerPay-$NciPay
        $Assets = $Cash+$Working+$Fixed+$OtherNetOpAssets
        $Funding = $Debt+$Supplier+$Minority+$InterestPayable+$Equity
        if([math]::Abs($Assets-$Funding) -gt [decimal]0.00001){throw "BS does not balance for $($Case.ID) period $Y."}
        $Rows.Add([pscustomobject]@{
            ID=$Case.ID;Y=$Y;Meal=$Meal;Snack=$Snack;Sales=$Sales;Growth=$Growth;MealEBIT=$MealEBIT;SnackEBIT=$SnackEBIT
            MealCogs=($MC[0]+$MC[1]+$MC[2]);SnackCogs=($SC[0]+$SC[1]+$SC[2])
            Corporate=$Corporate;Program=$Programs;ProgramRatio=$Programs/$Sales;EBIT=$EBIT;Margin=$EBIT/$Sales;SBC=$SBC
            Interest=$Interest;Tax=$Taxes;MinorityNI=$NCIEarnings;Common=$Common;DA=$DA;Capex=$Capex;DeltaWC=$DeltaWC
            Routes=$Routes;SellerPay=$SellerPay;NciPay=$NciPay;Borrow=$Borrow;OCF=$OCF;PVCF=$OCF*$DF
            Cash=$Cash;WC=$EndWC;Fixed=$Fixed;OtherNet=$OtherNetOpAssets;Assets=$Assets
            Debt=$Debt;Supplier=$Supplier;NCI=$Minority;InterestPayable=$InterestPayable;Equity=$Equity;Funding=$Funding
        })
    }
    $Last=$Rows[9]
    $TermSales=$Last.Sales*(1+$In.G)
    $TermEBIT=$TermSales*$Last.Margin
    $TermInterest=Get-Interest $Debt $Senior 11
    $TermTax=Max-Dec 0 (($TermEBIT-$TermInterest)*$In.Tax)
    $TermNopat=$TermEBIT*(1-$In.Tax)
    $TermNI=$TermEBIT-$TermInterest-$TermTax
    $R=$Discount
    if($Case.ID -ne 'C'){$R=$In.MoatR}
    $TermInvest=$In.G/$R*$TermNopat
    $TermDA=$Last.DA*(1+$In.G)
    $TermCapex=$Last.Capex*(1+$In.G)
    $TermWC=$Last.WC*$In.G
    $TermRoutes=$Last.Routes*(1+$In.G)
    $TermGrowthInvestment=$TermInvest-($TermCapex-$TermDA+$TermWC+$TermRoutes)
    $TermOCF=$TermNI-$TermInvest+$BorrowShare*$TermInvest
    $TV=$TermOCF/($Discount-$In.G)
    $EquityValue=$PV+$TV*$DF+$Excess
    [pscustomobject]@{
        ID=$Case.ID; Name=$Case.Name; Probability=$Case.Probability; Rows=$Rows; Groups=$GroupsOut
        Value=(Max-Dec 0 $EquityValue)/$Shares; Unfloored=$EquityValue/$Shares; ExplicitPV=$PV; TerminalPV=$TV*$DF
        Excess=$Excess; OpeningDebt=$OpeningDebt; CashBeforeExcess=$Cash+$Excess; TermR=$R; Reinvest=$In.G/$R
        TermSales=$TermSales; TermEBIT=$TermEBIT; TermNOPAT=$TermNopat; TermInterest=$TermInterest; TermTax=$TermTax
        TermDA=$TermDA; TermCapex=$TermCapex; TermWC=$TermWC; TermRoutes=$TermRoutes; TermGrowthInvestment=$TermGrowthInvestment
        TermNI=$TermNI; TermInvest=$TermInvest; TermBorrow=$BorrowShare*$TermInvest; TermOCF=$TermOCF; TV=$TV
        FY27Meal=(Sum-Dec $M.FY27);FY28Meal=(Sum-Dec $M.FY28);FY27Snack=(Sum-Dec $S.FY27);FY28Snack=(Sum-Dec $S.FY28)
    }
}
function Run-Recovery([decimal]$Discount){
    $DF=[decimal]1
    for($J=1;$J -le $RecoveryYear;$J++){$DF/=1+$Discount}
    $DistressGoing=$DistressFCFF/$Discount+$DistressCash
    $Gross=Max-Dec $AssetRecovery $DistressGoing
    $Residual=$Gross-$DistressDebt-$DistressPriority
    [pscustomobject]@{ID='D';Name='Creditor Restructuring';Probability=$RecoveryProbability;Value=(Max-Dec 0 $Residual)*$DF/$Shares;Unfloored=$Residual*$DF/$Shares;Going=$DistressGoing;Assets=$AssetRecovery;Claims=$DistressDebt+$DistressPriority;Gross=$Gross}
}
function Run-All($In,[decimal]$Discount,[switch]$NoBorrow,[switch]$Freeze){
    foreach($Case in $Cases){Run-Case $Case $In $Discount -NoBorrow:$NoBorrow -Freeze:$Freeze}
    Run-Recovery $Discount
}
function Weighted($Results) { Sum-Dec $(foreach($Result in $Results){$Result.Value*$Result.Probability}) }

$Base=@(Run-All $Inputs $Rate)
if($Output -eq 'Groups'){
    $Base | Where-Object ID -ne 'D' | ForEach-Object { $_.Groups } | ConvertTo-Csv -NoTypeInformation
} elseif($Output -eq 'Rank'){
    $Ranked=foreach($Key in $Ranges.Keys){
        $Low = Weighted @(Run-All (New-Inputs $Inputs $Key $Ranges[$Key][0]) $Rate)
        $High = Weighted @(Run-All (New-Inputs $Inputs $Key $Ranges[$Key][1]) $Rate)
        [pscustomobject]@{Factor=$Key;Low=$Ranges[$Key][0];High=$Ranges[$Key][1];LowValue=(Round-N $Low 3);HighValue=(Round-N $High 3);Swing=(Round-N ([math]::Abs($Low-$High)) 3)}
    }
    $Ranked | Sort-Object Swing -Descending | Format-Table -AutoSize
} else {
    $Minus=@(Run-All $Inputs ($Rate-[decimal]0.01))
    $Plus=@(Run-All $Inputs ($Rate+[decimal]0.01))
    $NoBorrow=@(Run-All $Inputs $Rate -NoBorrow)
    $Freeze=@(Run-All $Inputs $Rate -Freeze)
    [pscustomobject]@{Treasury=$Treasury;ERP=$ERP;Rate=$Rate;TerminalGrowth=$Inputs.G;Shares=$Shares;Excess=$Base[0].Excess;OpeningCash=$Base[0].CashBeforeExcess;L=$L;Weighted=(Round-N (Weighted $Base) 4)} | Format-List
    for($J=0;$J -lt 4;$J++){
        $O=$Base[$J]
        [pscustomobject]@{
            ID=$O.ID;Probability=$O.Probability;Value=(Round-N $O.Value 4);Unfloored=(Round-N $O.Unfloored 4)
            ExplicitPV=(Round-N $O.ExplicitPV);TerminalPV=(Round-N $O.TerminalPV)
            Minus=(Round-N $Minus[$J].Value 4);Plus=(Round-N $Plus[$J].Value 4)
            NoBorrow=(Round-N $NoBorrow[$J].Value 4);Freeze=(Round-N $Freeze[$J].Value 4)
        } | Format-List
        if($Output -eq 'Full' -and $J -lt 3){
            $O | Select-Object FY27Meal,FY27Snack,FY28Meal,FY28Snack,TermR,Reinvest,TermSales,TermEBIT,TermNOPAT,TermInterest,TermTax,TermNI,TermDA,TermCapex,TermWC,TermRoutes,TermGrowthInvestment,TermInvest,TermBorrow,TermOCF,TV | Format-List
            foreach($Columns in @(
                'Y Meal Snack Sales Growth MealEBIT SnackEBIT Corporate Program EBIT Margin SBC Interest Tax MinorityNI Common'
                'Y Common DA Capex DeltaWC Routes SellerPay NciPay Borrow OCF PVCF'
                'Y Cash WC Fixed OtherNet Assets Debt Supplier NCI InterestPayable Equity Funding'
            )){
                $Names=$Columns.Split(' ')
                $O.Rows | ForEach-Object {
                    $Row=[ordered]@{}
                    foreach($Name in $Names){
                        $V=$_.$Name
                        if($Name -in @('Margin','Growth')){$V=Round-N (100*$V) 2}
                        elseif($Name -ne 'Y'){$V=Round-N $V}
                        $Row[$Name]=$V
                    }
                    [pscustomobject]$Row
                } | ConvertTo-Csv -Delimiter '|' -NoTypeInformation | ForEach-Object {$_ -replace '"',''}
            }
        }
        if($Output -eq 'Full' -and $J -eq 3){$O | Format-List}
    }
}







