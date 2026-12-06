param(
    [ValidateSet('Original','Corrected','Both')] [string]$Run = 'Both',
    [ValidateSet('Summary','Rows','Sensitivity')] [string]$Output = 'Summary'
)
$ErrorActionPreference = 'Stop'

# Inputs from the audited FY2026 statements and the written model assumptions.
$CashAtAug = [decimal]394
$DebtAtAug = [decimal]7137
$CommonAtAug = [decimal]3852
$NciAtAug = [decimal]304
$SellerAtAug = [decimal]135
$InterestAccrued = [decimal]110
$OperatingCash = [decimal]200 + 92
$BaseOperatingWC = [decimal]578+1612+136-1377-(860-135-110)-4
$BaseFixedAssets = [decimal]2868+4198
$OtherOperating = [decimal]5321+541-1393-603
$BookDebtShare = $DebtAtAug / ($DebtAtAug+$CommonAtAug+$NciAtAug+$SellerAtAug-($CashAtAug-$OperatingCash))
$OpeningCash = $CashAtAug+234+135-115-150-9-118-75-4
$OpeningWC = $BaseOperatingWC+115
$OpeningFixed = $BaseFixedAssets+150-135+9
$OpeningEquity = $CommonAtAug+234-75-4
$Excess = $OpeningCash-$OperatingCash
$ShareCount = [decimal]300
$TaxRate = [decimal]0.24
$Growth = [decimal]0.0225
$MoatReturn = [decimal]0.12
$TreasuryYield = [decimal]0.0508
$RiskPremium = [decimal]0.0462
$Discount = $TreasuryYield+$RiskPremium
$HybridPrin = [decimal]300
$HybridCoupon = [decimal]0.085
$HybridResetDate = [datetime]'2032-04-05'
$Period6Start = [datetime]'2031-12-04'
$Period6End = [datetime]'2032-12-04'
$ResetFraction = [decimal](360*($HybridResetDate.Year-$Period6Start.Year) + 30*($HybridResetDate.Month-$Period6Start.Month) + $HybridResetDate.Day-$Period6Start.Day) / 360
$Periods = 10
$Weights = [decimal[]]@(0.55,0.20,0.20,0.05)

# Load only the raw case-driver data assignments. No valuation functions or result schedules
# from 02-model are loaded or run by this script.
$ModelPath = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$TokenList = $null
$ParseErrors = $null
$SyntaxTree = [System.Management.Automation.Language.Parser]::ParseFile($ModelPath,[ref]$TokenList,[ref]$ParseErrors)
if($ParseErrors.Count){throw 'Could not parse the driver file.'}
$DriverNames = @(
    'MealsNames','MealsMix','MealsVolumeDiff','MealsPriceDiff','SnacksNames','SnacksMix','SnacksVolumeDiff','SnacksPriceDiff',
    'A','B','C','MealsCostStart','SnacksCostStart','MealsCostMove','MealsLossMove','SnacksCostMoveA','SnacksCostMoveB',
    'SnacksCostMoveC','CorpStart','CorpEnd','SteadyCapexMove'
)
$DriverDefinitions = foreach($Statement in $SyntaxTree.EndBlock.Statements) {
    if($Statement -is [System.Management.Automation.Language.AssignmentStatementAst] -and
       $Statement.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
       $Statement.Left.VariablePath.UserPath -in $DriverNames) {
        $Statement.Extent.Text
    }
}
if($DriverDefinitions.Count -ne $DriverNames.Count){throw 'Case drivers missing.'}
. ([scriptblock]::Create($DriverDefinitions -join [Environment]::NewLine))

if(([decimal]121/[decimal]1.10/[decimal]1.10) -ne [decimal]100){throw 'Discount factor check failed.'}
if(($Weights[0]+$Weights[1]+$Weights[2]+$Weights[3]) -ne 1){throw 'Probability check failed.'}
if($OpeningCash+$OpeningWC+$OpeningFixed+$OtherOperating -ne $DebtAtAug+$SellerAtAug+$NciAtAug+$InterestAccrued+$OpeningEquity){
    throw 'Opening balance sheet failed.'
}

function Get-ProductSales([decimal]$SalesBase,[decimal]$AugDecShare,$Mix,$VolDiff,$PriceDiff,$Vol,$Price,[decimal]$PriceAdjustment) {
    $EarlyFY27=[decimal]0; $EarlyFY28=[decimal]0; $RestFY27=[decimal]0; $FullFY27=[decimal]0; $FullFY28=[decimal]0
    $ByYear = [decimal[]]::new(10)
    for($Product=0;$Product -lt $Mix.Length;$Product++){
        $PriorReference = $SalesBase * $Mix[$Product]
        $Fiscal27 = $PriorReference*(1+$Vol[0]+$VolDiff[$Product])*(1+$Price[0]+$PriceDiff[$Product])
        $Fiscal28 = $Fiscal27*(1+$Vol[1]+$VolDiff[$Product])*(1+$Price[1]+$PriceDiff[$Product])
        $FullFY27 += $Fiscal27
        $FullFY28 += $Fiscal28
        $EarlyFY27 += $AugDecShare*$Fiscal27
        $EarlyFY28 += $AugDecShare*$Fiscal28
        $RestFY27 += (1-$AugDecShare)*$Fiscal27
        $LastRevenue = (1-$AugDecShare)*$Fiscal27+$AugDecShare*$Fiscal28
        $ByYear[0]+=$LastRevenue
        for($Index=1;$Index -lt 10;$Index++){
            $Phase=[decimal]$Index/9
            $AdjWeight=1-[decimal]0.8*$Phase
            $LastRevenue*=(1+$Vol[$Index]+$VolDiff[$Product]*$AdjWeight)*(1+$Price[$Index]+$PriceDiff[$Product]*$AdjWeight+$PriceAdjustment*$Phase)
            $ByYear[$Index]+=$LastRevenue
        }
    }
    [pscustomobject]@{ Revenue=$ByYear; FY27=$FullFY27; FY28=$FullFY28; Rest=$RestFY27; New=$EarlyFY28 }
}

function Get-HybridWeight([int]$Period,[bool]$ApplyResetTiming) {
    if($Period -le 5){return [decimal]1}
    if($Period -eq 6 -and $ApplyResetTiming){return $ResetFraction}
    return [decimal]0
}
function Get-CompetitiveCost($Base,$Move,[decimal]$Progress,[decimal]$Fade,[decimal]$Pressure) {
    $Rate=[decimal]0
    for($Item=0;$Item -lt 4;$Item++){$Rate+=$Base[$Item]+$Move[$Item]*$Progress}
    $Rate+$Pressure*$Fade
}
function Get-AuditCase($Case,[decimal]$R,[bool]$ApplyResetTiming,[bool]$NoInvestmentLoans,[bool]$FreezeAtFive) {
    $ID=$Case.ID
    $M=Get-ProductSales 5928 0.36 $MealsMix $MealsVolumeDiff $MealsPriceDiff $Case.MV $Case.MP -0.0015
    $S=Get-ProductSales 3816 0.33 $SnacksMix $SnacksVolumeDiff $SnacksPriceDiff $Case.SV $Case.SP 0
    $MImprovements = $MealsCostMove
    $SImprovements = $SnacksCostMoveA
    switch($ID) {
        'B' {$SImprovements=$SnacksCostMoveB}
        'C' {$MImprovements=$MealsLossMove;$SImprovements=$SnacksCostMoveC}
    }
    $BorrowShare = $BookDebtShare
    if($NoInvestmentLoans){$BorrowShare=[decimal]0}
    $Debt=$DebtAtAug
    $Work=$OpeningWC
    $Fixed=$OpeningFixed
    $Equity=$OpeningEquity
    $Seller=$SellerAtAug
    $Minority=$NciAtAug
    $DiscountFactor=[decimal]1
    $PV=[decimal]0
    $Schedule=[System.Collections.Generic.List[object]]::new()
    $MaxBalanceError=[decimal]0
    for($I=0;$I -lt $Periods;$I++) {
        $Period=$I+1
        $CostPeriod=$I
        if($FreezeAtFive -and $I -ge 5){$CostPeriod=4}
        $CostPhase=[decimal]$CostPeriod/9
        $Timing=[decimal]$I/9
        $MealSales=$M.Revenue[$I]
        $SnackSales=$S.Revenue[$I]
        $Sales=$MealSales+$SnackSales
        $MealContribution=$MealSales*(1-(Get-CompetitiveCost $MealsCostStart $MImprovements $Case.MS[$CostPeriod] $CostPhase 0.0035))
        $SnackContribution=$SnackSales*(1-(Get-CompetitiveCost $SnacksCostStart $SImprovements $Case.SS[$CostPeriod] $CostPhase 0.0030))
        $FixedOverhead=($CorpStart+($CorpEnd-$CorpStart)*$CostPhase)*$Sales
        $Program=$Case.Programs[$CostPeriod]
        $Operating=$MealContribution+$SnackContribution-$FixedOverhead-$Program
        if($FreezeAtFive -and $I -ge 5) {
            $Operating=$Sales*$Schedule[4].EBIT/$Schedule[4].Sales
            $Program=$Sales*$Schedule[4].Program/$Schedule[4].Sales
        }

        $DebtOpen=$Debt
        $SeniorCoupon=$Case.Int[$I]+[decimal]0.0045*$Timing
        $HybridWeight=Get-HybridWeight $Period $ApplyResetTiming
        $DebtInterest=$DebtOpen*$SeniorCoupon+$HybridPrin*($HybridCoupon-$SeniorCoupon)*$HybridWeight
        $Tax=($Operating-$DebtInterest)*$TaxRate
        if($Period -in @(3,4)){$Tax-=1}
        if($Tax -lt 0){$Tax=[decimal]0}
        $NciNI=[decimal]0
        if($Period -le 3){$NciNI=[decimal]8}
        if($Period -eq 4){$NciNI=[decimal]3.3}
        $Income=$Operating-$DebtInterest-$Tax-$NciNI

        $CatchUp=[decimal]0
        if($CostPeriod -gt 4){$CatchUp=$SteadyCapexMove[$ID]*([decimal]$CostPeriod-4)/5}
        $PlantSpend=$Sales*($Case.Capex[$CostPeriod]+$CatchUp)
        $Depreciation=$Sales*$Case.DA[$CostPeriod]
        $WCClosing=$Sales*$Case.WC[$CostPeriod]
        $WCInvestment=$WCClosing-$Work
        $RouteSpend=$SnackSales*[decimal]0.0018
        $Settlement=[decimal]0
        $BookRelease=[decimal]0
        if($Period -eq 1){$Settlement=140;$BookRelease=$Seller;$Seller=0}
        if($Period -eq 4){$Settlement=357;$BookRelease=$Minority;$Minority=0}
        $OperatingInvestment=$PlantSpend-$Depreciation+$WCInvestment+$RouteSpend+$Settlement
        $NewDebt=$BorrowShare*$OperatingInvestment
        if($ID -eq 'C') {
            $NextIndex=$I+1
            if($NextIndex -gt 9){$NextIndex=9}
            $NextCoupon=$Case.Int[$NextIndex]+[decimal]0.0045*([decimal]$NextIndex/9)
            $NextHybridWeight=Get-HybridWeight ($Period+1) $ApplyResetTiming
            $CapacityNumerator=$Operating+$Depreciation+$Program/2
            if($Period -lt 6){$CapacityNumerator*=[decimal]0.975}
            $Capacity=($CapacityNumerator/[decimal]3.35-$HybridPrin*($HybridCoupon-$NextCoupon)*$NextHybridWeight)/$NextCoupon
            if($DebtOpen+$NewDebt -gt $Capacity){$NewDebt=$Capacity-$DebtOpen}
        }
        $OwnerCash=$Income-$OperatingInvestment+$NewDebt
        $Debt=$DebtOpen+$NewDebt
        $Work=$WCClosing
        $Fixed+=$PlantSpend-$Depreciation+$RouteSpend
        $Equity+=$Income-$OwnerCash+$BookRelease-$Settlement
        $Assets=$OperatingCash+$Work+$Fixed+$OtherOperating
        $Claims=$Debt+$Equity+$Seller+$Minority+$InterestAccrued
        $BalanceError=[math]::Abs($Assets-$Claims)
        if($BalanceError -gt $MaxBalanceError){$MaxBalanceError=$BalanceError}
        if($BalanceError -gt [decimal]0.000001){throw "Balance sheet failed for $ID P$Period."}
        $DiscountFactor/=(1+$R)
        $PresentCash=$OwnerCash*$DiscountFactor
        $PV+=$PresentCash
        $Schedule.Add([pscustomobject]@{
            ID=$ID; P=$Period; Sales=$Sales; Meals=$MealSales; Snacks=$SnackSales; EBIT=$Operating; Program=$Program
            Interest=$DebtInterest; Tax=$Tax; CommonNI=$Income; DA=$Depreciation; Capex=$PlantSpend; WCInvest=$WCInvestment
            Other=($RouteSpend+$Settlement); Borrow=$NewDebt; OwnerCash=$OwnerCash; PVCash=$PresentCash
            WC=$Work; Fixed=$Fixed; ClosingDebt=$Debt; CommonEquity=$Equity; Total=$Assets
        })
    }
    $Last=$Schedule[9]
    $TermEBIT=$Last.EBIT*(1+$Growth)
    $TermInterest=$Debt*$SeniorCoupon
    $TermIncome=($TermEBIT-$TermInterest)*(1-$TaxRate)
    $TermNOPAT=$TermEBIT*(1-$TaxRate)
    $Return=$MoatReturn
    if($ID -eq 'C'){$Return=$R}
    $Investment=$TermNOPAT*$Growth/$Return
    $TermOwner=$TermIncome+$BorrowShare*$Investment-$Investment
    $TerminalValue=$TermOwner/($R-$Growth)
    $Unfloored=($PV+$DiscountFactor*$TerminalValue+$Excess)/$ShareCount
    $Fair=$Unfloored
    if($Fair -lt 0){$Fair=0}
    [pscustomobject]@{
        ID=$ID; Value=$Fair; Unfloored=$Unfloored; PV=$PV; TV=$TerminalValue; TerminalPV=($DiscountFactor*$TerminalValue)
        TermNI=$TermIncome; NOPAT=$TermNOPAT; R=$Return; Investment=$Investment; Owner=$TermOwner; TerminalInterest=$TermInterest
        FY27=($M.FY27+$S.FY27); Old=($M.Rest+$S.Rest); New=($M.New+$S.New); P5=$Schedule[4].Sales; P10=$Last.Sales
        EquityBSMaxError=$MaxBalanceError; Schedule=$Schedule
    }
}
function Get-Recovery([decimal]$R) {
    $Assets=[decimal]578*[decimal]0.90+[decimal]1612*[decimal]0.55+[decimal]2868*[decimal]0.45+[decimal]4198*[decimal]0.55+150+250
    $Operating=[decimal]545/$R+250
    $Gross=$Assets
    if($Operating -gt $Gross){$Gross=$Operating}
    $Left=$Gross-$DebtAtAug-450
    for($I=1;$I -le 4;$I++){$Left/=(1+$R)}
    $Fair=[decimal]0
    if($Left -gt 0){$Fair=$Left/$ShareCount}
    [pscustomobject]@{ID='D';Value=$Fair;Unfloored=($Left/$ShareCount);Gross=$Gross}
}
function Get-Total($Values,[switch]$UsePrinted) {
    $Result=[decimal]0
    for($I=0;$I -lt 4;$I++){
        $V=$Values[$I].Value
        if($UsePrinted){$V=[decimal]::Round($V,2)}
        $Result+=$Weights[$I]*$V
    }
    return $Result
}
$ModeList = @($Run)
if($Run -eq 'Both'){$ModeList=@('Original','Corrected')}
foreach($Mode in $ModeList) {
    $FixedTiming=$Mode -eq 'Corrected'
    $Result=@(foreach($Case in @($A,$B,$C)){ Get-AuditCase $Case $Discount $FixedTiming $false $false })
    $Result+=Get-Recovery $Discount
    if($Output -eq 'Rows'){
        $Result | Where-Object ID -ne D | ForEach-Object {$_.Schedule} | ConvertTo-Csv -NoTypeInformation
    } elseif($Output -eq 'Sensitivity'){
        foreach($Case in @($A,$B,$C)){
            [pscustomobject]@{
                Version=$Mode; ID=$Case.ID
                Minus=(Get-AuditCase $Case ($Discount-[decimal]0.01) $FixedTiming $false $false).Value
                Plus=(Get-AuditCase $Case ($Discount+[decimal]0.01) $FixedTiming $false $false).Value
                NoBorrow=(Get-AuditCase $Case $Discount $FixedTiming $true $false).Value
                Freeze=(Get-AuditCase $Case $Discount $FixedTiming $false $true).Value
            }
        }
    } else {
        [pscustomobject]@{Version=$Mode;Discount=$Discount;DebtShare=$BookDebtShare;ResetWeight=$ResetFraction;Weighted=(Get-Total $Result);FromPrinted=(Get-Total $Result -UsePrinted)}
        foreach($CaseResult in $Result){
            $CaseResult | Select-Object ID, Value, Unfloored, FY27, Old, New, P5, P10, PV, TV, TerminalPV, NOPAT, Investment, TermNI, TerminalInterest, Owner, Gross, EquityBSMaxError
            $CaseResult.Schedule | Where-Object {$_.P -in @(1,2,5,6,10)}
        }
    }
}


