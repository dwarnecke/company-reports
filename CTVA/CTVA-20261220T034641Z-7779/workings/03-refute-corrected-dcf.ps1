param([ValidateRange(0,7)][int]$Correction=7,[switch]$DataOnly)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions except rates and per-share data. Product order: herbicide,
# insecticide, fungicide, biologicals, other crop protection.
$Valuation = [datetime]'2026-12-19'
$Treasury = [decimal]'0.0498'
$Premium = [decimal]'0.0462'
$Discount = [double]($Treasury + $Premium)
$Growth = 0.0225
$Shares = 668.523
$Sep = @{Cash=1798; Securities=1; AR=4106; Inventory=2661; AP=2514; Deferred=67; PPE=1729; Intangibles=978; Goodwill=5152; Affiliates=69; Debt=1004; Preferred=239}
$Opening = @{Cash=1530; Minimum=375; AR=4325; Inventory=2540; TradeAP=1000; Rebates=1450; Deferred=95; PPE=1729; Intangibles=978}
$CashMoves = @{Insurance=39; Dividend=(667.323*0.05); FTC=35}
$Pension = @{Noncurrent=789; Current=16; MatchedTrust=150; DeductionRate=0.25}
$FY25Products = @(3730,1669,1140,519,782)
$Nine25Products = @(2668,1181,868,328,474)
$Nine26Products = @(2690,1172,768,271,635)
$Nine26ProForma = 5357
$Q426Sales = 1940
$Q426EBITDA = ((1100+1125)/2)-943
$Q426Mix = @(0.95,1.00,1.04,0.91,1.05)
$Stub = 12/92
$BaseVolumes = @(@(0.037,0.024,0.030,0.075,0.036),@(0.031,0.035,0.046,0.085,0.045),@(0.025,0.029,0.038,0.065,0.036),@(0.020,0.021,0.026,0.044,0.029))
$BasePrices = @(@(-0.027,-0.009,-0.010,-0.012,0),@(0.001,0,0.006,0,0),@(0,0,0.004,0,0),@(0,0,0.002,0,0))
$CycleAfter = @(1,1,1,1,1,0,0.94,0.985,1,1)
$CyclePrice = @(1,1,1,1,1,0.945,0.975,0.993,1,1)
$CashCostRate = @(0.540,0.507,0.484,0.469,0.541)
$UnitCostAnnual = @(-0.004,-0.002,-0.002,0,0)
$FixedPlant = 695
$FixedCommercial = 520
$VariableCommercial = 0.109
$Savings = @(25,55,85,107,130,124,136,141,145,145)
$CycleFactoryBurden = @(0,0,0,0,0,0.002,0.001,0,0,0.017)
$CycleVariableCostPassThrough = .40
$SBC = 0.006
$EquipmentDARate = 0.0265
$OldAmort = @(151,128,105,97,96,77,65,58,46,39)
$RightsLife = 9
$Legacy = @(125,105,90,60,50,35,30,29,27,25)
$LegacyTail = 180
$Separation = @(110,25,0,0,0,0,0,0,0,0)
$CreditUse = @(10,10,5,5,0,0,0,0,0,0)
$NewSettlement = @(450,550,400,300,200,100,50,0,0,0)
$Collateral = @(500,0,0,0,-500,0,0,0,0,0)
$PreferredDividend = 1.673*4.50+.700*3.50
$CommonCapex = @(0.028,0.029,0.030,0.030,0.029,0.026,0.026,0.027,0.029,0.028)
$Cases = [ordered]@{
 A=@{Name='Portfolio Renewal'; Probability=.40; Size=@(8600,10100); Add=@(0,0,0,0,0,0,0,0,0,0); Mix=@(0,0,0,0,0); RD=.065; Rights=.006; RightsRamp=@(25,60,100); Tax=.26; CashCost=0; Capex=0}
 B=@{Name='Launch Breakthrough'; Probability=.20; Size=@(9600,12100); Add=@(0,100,330,600,940,1120,1350,1530,1710,1790); Mix=@(0.04,0.30,0.43,0.18,0.05); RD=.069; Rights=.010; RightsRamp=@(40,85,130); Tax=.26; CashCost=-.004; Capex=.002}
 C=@{Name='Label Retrenchment'; Probability=.10; Size=@(7700,8800); Add=@(0,0,-300,-600,-810,-900,-980,-1040,-1120,-1170); Mix=@(.77,.13,.10,0,0); RD=.067; Rights=.007; RightsRamp=@(15,30,47); Tax=.27; CashCost=.006; Capex=0}
 D=@{Name='Binding Settlement'; Probability=.15; Size=@(8300,9700); Add=@(0,-25,-70,-125,-215,-270,-325,-365,-400,-430); Mix=@(.08,.22,.34,.22,.14); RD=.062; Rights=.0045; RightsRamp=@(0,25,95); Tax=.27; CashCost=.005; Capex=-.002}
 E=@{Name='Court Restructuring'; Probability=.05}
 F=@{Name='Vylor Rebid'; Probability=.05; Size=@(8400,9900); Add=@(0,0,0,-35,-155,-175,-190,-190,-195,-195); Mix=@(0,0,0,0,1); RD=.065; Rights=.006; RightsRamp=@(25,55,92); Tax=.26; CashCost=.002; Capex=0}
 G=@{Name='Trait Displacement'; Probability=.05; Size=@(8350,9800); Add=@(0,-30,-105,-170,-230,-250,-265,-270,-275,-280); Mix=@(1,0,0,0,0); RD=.065; Rights=.006; RightsRamp=@(25,55,91); Tax=.26; CashCost=.003; Capex=0}
}
$Recovery = @{Years=2; Multiple=6.25; SalesTrough=.87; Claims=8250; TaxAndOther=200; Administration=325; CollateralRecovery=0}

# Findings apply sequentially so each contribution can be audited.
$NonoperatingReceivable=0.0
$PrepayOpening=0.0
$PrepayBalances=@(0,0,0,0,0,0,0,0,0,0)
$OtherSecurities=0.0
if($Correction -ge 2){$Opening.Intangibles-=39*(80/92)}
if($Correction -ge 3){
    $NonoperatingReceivable=58.0
    $Sep.AR-=$NonoperatingReceivable
    $Opening.AR-=$NonoperatingReceivable
}
if($Correction -ge 4){$Pension.Current+=107}
if($Correction -ge 5){
    $Cases['A'].Probability=.35
    $Cases['H']=@{Name='Precision Substitution'; Probability=.05; Size=@(8440,9590); Add=@(0,-15,-40,-85,-160,-235,-325,-410,-475,-510); Mix=@(1,0,0,0,0); RD=.066; Rights=.006; RightsRamp=@(20,50,85); Tax=.26; CashCost=.004; Capex=0}
}
if($Correction -ge 6){
    $PrepayOpening=200.0
    $PrepayBalances=@(200,200,200,160,100,40,0,0,0,0)
    $Recovery.CollateralRecovery=100.0
}
if($Correction -ge 7){$OtherSecurities=24.0}

function Sum-Items($Values) {
    return [double](($Values | Measure-Object -Sum).Sum)
}

function Format-Number([double]$Value, [int]$Places=0) {
    return $Value.ToString("F$Places", [System.Globalization.CultureInfo]::InvariantCulture)
}

function Format-Cells($Values, [int]$Places=0) {
    return (($Values | ForEach-Object { Format-Number $_ $Places }) -join '/')
}

$SepWC = $Sep.AR+$Sep.Inventory-$Sep.AP-$Sep.Deferred
$IC = $SepWC+$Sep.PPE+$Sep.Intangibles+$Sep.Goodwill+$Sep.Affiliates+$Opening.Minimum+$PrepayOpening
$Leverage = $Sep.Debt/$IC
$Excess = $Opening.Cash-$Opening.Minimum+$Sep.Securities+$OtherSecurities
$NetPension = $Pension.Noncurrent+$Pension.Current-$Pension.MatchedTrust
$PensionPV = $NetPension*(1-$Pension.DeductionRate)
$OtherCashMove = $Opening.Cash-$Sep.Cash-$CashMoves.Insurance+$CashMoves.Dividend+$CashMoves.FTC
$OpeningWC = $Opening.AR+$Opening.Inventory-$Opening.TradeAP-$Opening.Rebates-$Opening.Deferred
$OpeningIC = $OpeningWC+$Opening.PPE+$Opening.Intangibles+$Sep.Goodwill+$Sep.Affiliates+$Opening.Minimum+$PrepayOpening
$Q4Weights = @(for($j=0;$j -lt 5;$j++){($FY25Products[$j]-$Nine25Products[$j])*$Q426Mix[$j]})
$Q4WeightTotal = Sum-Items $Q4Weights
$Q4Products = @(for($j=0;$j -lt 5;$j++){$Q426Sales*$Q4Weights[$j]/$Q4WeightTotal})
$Nine26Total = Sum-Items $Nine26Products
$FY26Products = @(for($j=0;$j -lt 5;$j++){$Nine26Products[$j]*$Nine26ProForma/$Nine26Total+$Q4Products[$j]})
$FY26Sales = Sum-Items $FY26Products
$Q4SGA = $FixedCommercial/4 + $VariableCommercial*$Q426Sales
$Q4RD = .066*$Q426Sales
$Q4SBC = $SBC*$Q426Sales
$Q4Cost = $Q426Sales-$Q4SGA-$Q4RD-$Q4SBC-$Q426EBITDA
$HistoricalFactory = $Nine26ProForma-943-1011-346+$Q4Cost
$VariablePlantBase = Sum-Items @(for($j=0;$j -lt 5;$j++){$FY26Products[$j]*$CashCostRate[$j]})
$FactoryScalar=1.0
if($Correction -ge 1){$FactoryScalar=($HistoricalFactory-$FixedPlant)/$VariablePlantBase}

function Get-Operations($Id) {
    $Case = $Cases[$Id]
    $Base = [double[]]$FY26Products.Clone()
    $PriceIndex = @(1.0,1.0,1.0,1.0,1.0)
    $LastSales = $FY26Sales
    $LastPrices = 1.0
    for($i=0;$i -lt 10;$i++) {
        $Year=$i+1
        $Phase = if($i -eq 0){0} elseif($i -le 2){1} elseif($i -le 4){2} else{3}
        $Raw = @(for($j=0;$j -lt 5;$j++) {
            $Base[$j] *= (1+$BaseVolumes[$Phase][$j])*(1+$BasePrices[$Phase][$j])
            $PriceIndex[$j] *= (1+$BasePrices[$Phase][$j])
            $Base[$j]+$Case.Add[$i]*$Case.Mix[$j]
        })
        $Cycle = $CycleAfter[$i]
        if($Year -eq 6){ $Cycle = .87*$LastSales/(Sum-Items $Raw) }
        $Product = @($Raw | ForEach-Object {$_*$Cycle})
        $Sales = Sum-Items $Product
        $VariablePlant = 0.0
        for($j=0;$j -lt 5;$j++) {
            $VariablePlant += $Product[$j]/($PriceIndex[$j]*$CyclePrice[$i])*$CashCostRate[$j]*$FactoryScalar*[math]::Pow(1+$UnitCostAnnual[$j],$Year)
        }
        $Inflation = [math]::Pow(1+$Growth,$Year)
        $CaseCost = if($Id -in @('C','F','G','H') -and $Case.Add[$i] -eq 0){0} else{$Case.CashCost}
        $VariablePlant *= 1-(1-$CyclePrice[$i])*$CycleVariableCostPassThrough
        $Cost = $VariablePlant+$FixedPlant*$Inflation-$Savings[$i]+$Sales*($CaseCost+$CycleFactoryBurden[$i])
        $SGA = $FixedCommercial*$Inflation+$VariableCommercial*$Sales
        $RD = $Case.RD*$Sales
        $Comp = $SBC*$Sales
        $Amort = $OldAmort[$i]
        $Capex = ($CommonCapex[$i]+$Case.Capex)*$Sales
        $InterestRate = if($Id -eq 'D' -and $Year -le 5){.0725} elseif($Id -eq 'D' -and $Year -le 8){.066} else{.0585}
        if($Year -eq 1) {
            $Weights = @(for($j=0;$j -lt 5;$j++){($FY25Products[$j]-$Nine25Products[$j])/(Sum-Items $FY25Products)})
            $NewStubSales = 0.0
            for($j=0;$j -lt 5;$j++) {
                $NewStub = $Stub*$Sales*$Weights[$j]
                $NewStubSales += $NewStub
                $Product[$j] += $Stub*$Q4Products[$j]-$NewStub
            }
            $OldSales = $Sales
            $Sales = Sum-Items $Product
            # Spread fixed costs uniformly across days; vary the remaining cost with the seasonal stub.
            $CalendarShare = 12/365
            $FixedCost = $FixedPlant*$Inflation-$Savings[$i]
            $Cost += $Stub*$Q4Cost - ($FixedCost*$CalendarShare+($Cost-$FixedCost)*$NewStubSales/$OldSales)
            $SGA += $Stub*$Q4SGA - ($FixedCommercial*$Inflation*$CalendarShare+$VariableCommercial*$NewStubSales)
            $RD += $Stub*$Q4RD-$Case.RD*$NewStubSales
            $Comp = $SBC*$Sales
            $Capex += $Stub*50-$Capex*$CalendarShare
        }
        $ReceivablesRate = @(0.587,0.581,0.569,0.559,0.551,0.578,0.562,0.554,0.55,0.55)[$i]
        $ReceivablesRate-=$NonoperatingReceivable/$FY26Sales
        $InventoryRate = @(0.565,0.562,0.555,0.55,0.547,0.607,0.565,0.552,0.547,0.55)[$i]
        $PayableRate = @(0.223,0.223,0.224,0.225,0.225,0.215,0.220,0.224,0.225,0.225)[$i]
        $RebateRate = @(0.197,0.196,0.194,0.192,0.191,0.181,0.188,0.19,0.191,0.190)[$i]
        if($Id -eq 'D' -and $Year -le 5){$ReceivablesRate -= .011}
        $TaxRate = if($Year -le 2){.27}else{$Case.Tax}
        $Settlement = 0.0
        $Security = 0.0
        if($Id -eq 'D'){$Settlement=$NewSettlement[$i];$Security=$Collateral[$i]}
        $Rights=$Case.Rights*$Sales
        if($Year -ge 8){$Rights+=$Case.RightsRamp[$Year-8]}
        [pscustomobject]@{Year=$Year; Product=$Product; Sales=$Sales; Growth=$Sales/$LastSales-1; CyclePriceChange=$CyclePrice[$i]/$LastPrices-1; CashCOGS=$Cost; CashSGA=$SGA; RD=$RD; SBC=$Comp; EquipDA=$EquipmentDARate*$Sales; OldAmort=$Amort; Capex=$Capex; Rights=$Rights; ARRate=$ReceivablesRate; InventoryRate=$InventoryRate; APRate=$PayableRate; RebateRate=$RebateRate; DeferredRate=.012; TaxRate=$TaxRate; Credit=$CreditUse[$i]; InterestRate=$InterestRate; Legacy=$Legacy[$i]; Separation=$Separation[$i]; Settlement=$Settlement; Security=$Security}
        $LastSales = $Sales
        $LastPrices = $CyclePrice[$i]
    }
}

function Get-Valuation($Ops, [double]$Rate, [double]$BorrowShare, $Peak=$null) {
    $Debt=$Sep.Debt
    $PPE=$Opening.PPE
    $Intangibles=$Opening.Intangibles
    $WC=$OpeningWC
    $Prepaid=$PrepayOpening
    $Capital=$OpeningIC
    $Common=$Capital-$Debt-$Sep.Preferred
    $Rows = [System.Collections.Generic.List[object]]::new()
    $PV = 0.0
    $PVLegacy = 0.0
    $PriorRights = [System.Collections.Generic.List[double]]::new()
    foreach($Op in $Ops) {
        $Sales=$Op.Sales
        $CashCOGS=$Op.CashCOGS
        $CashSGA=$Op.CashSGA
        $RD=$Op.RD
        $SBCExpense=$Op.SBC
        $Dep=$Op.EquipDA
        $Amort=$Op.OldAmort+$Op.Rights/(2*$RightsLife)
        for($j=[math]::Max(0,$PriorRights.Count-$RightsLife);$j -lt $PriorRights.Count;$j++) {
            $Fraction=1.0
            if($Correction -ge 2 -and ($PriorRights.Count-$j) -eq $RightsLife){$Fraction=.5}
            $Amort += $Fraction*$PriorRights[$j]/$RightsLife
        }
        $Capex=$Op.Capex
        $ARRate=$Op.ARRate
        $InventoryRate=$Op.InventoryRate
        $APRate=$Op.APRate
        $RebateRate=$Op.RebateRate
        $DeferredRate=$Op.DeferredRate
        if($null -ne $Peak -and $Op.Year -ge $Peak.Year) {
            $Scale=$Sales/$Peak.Sales
            $CashCOGS=$Peak.CashCOGS*$Scale
            $CashSGA=$Peak.CashSGA*$Scale
            $RD=$Peak.RD*$Scale
            $SBCExpense=$Peak.SBC*$Scale
            $Dep=$Peak.Dep*$Scale
            $Amort=$Peak.Amort*$Scale
            $Capex=$Peak.Capex*$Scale
            $ARRate=$Peak.AR/$Peak.Sales
            $InventoryRate=$Peak.Inventory/$Peak.ReportedCOGS
            $APRate=$Peak.TradeAP/$Peak.ReportedCOGS
            $RebateRate=$Peak.Rebates/$Peak.Sales
            $DeferredRate=$Peak.Deferred/$Peak.Sales
        }
        $PriorRights.Add($Op.Rights)
        $DA=$Dep+$Amort
        $EBITDA=$Sales-$CashCOGS-$CashSGA-$RD-$SBCExpense
        $EBIT=$EBITDA-$DA
        $Interest=$Debt*$Op.InterestRate
        $Pretax=$EBIT-$Interest
        $Tax=$Pretax*$Op.TaxRate-$Op.Credit
        $Income=$Pretax-$Tax-$PreferredDividend
        $ReportedCOGS=$CashCOGS+$Dep
        $AR=$Sales*$ARRate
        $Inventory=$ReportedCOGS*$InventoryRate
        $TradeAP=$ReportedCOGS*$APRate
        $Rebates=$Sales*$RebateRate
        $Deferred=$Sales*$DeferredRate
        $NewWC=$AR+$Inventory-$TradeAP-$Rebates-$Deferred
        $WCInvest=$NewWC-$WC
        $NewPrepaid=$PrepayBalances[$Op.Year-1]
        $PrepayInvestment=$NewPrepaid-$Prepaid
        $Invest=$Capex-$DA+$WCInvest+$Op.Rights+$PrepayInvestment
        $Borrow=$BorrowShare*$Invest
        $OperatingOwner=$Income-$Invest+$Borrow
        $Finite=$Op.Legacy+$Op.Separation+$Op.Settlement+$Op.Security
        $Owner=$OperatingOwner-$Finite
        $PPE+=$Capex-$Dep
        $Intangibles+=$Op.Rights-$Amort
        if($Intangibles -lt 0 -and $null -ne $Peak){$PPE+=$Intangibles;$Intangibles=0}
        $NewCapital=$NewWC+$PPE+$Intangibles+$Sep.Goodwill+$Sep.Affiliates+$Opening.Minimum+$NewPrepaid
        $OpeningDebt=$Debt
        $Debt+=$Borrow
        $Common+=$Income-$OperatingOwner
        if([math]::Abs($NewCapital-$Capital-$Invest) -gt .00001 -or [math]::Abs($NewCapital-$Debt-$Sep.Preferred-$Common) -gt .00001 -or $PPE -lt 0 -or $Intangibles -lt 0){throw "Balance sheet does not roll in period $($Op.Year)"}
        $Capital=$NewCapital
        $WC=$NewWC
        $Prepaid=$NewPrepaid
        $DCF=1/[math]::Pow(1+$Rate,$Op.Year)
        $PV+=$Owner*$DCF
        $PVLegacy+=$Finite*$DCF
        $Rows.Add([pscustomobject]@{Year=$Op.Year; Date=$Valuation.AddYears($Op.Year).ToString('yyyy-MM-dd'); Product=$Op.Product; Sales=$Sales; Growth=$Op.Growth; CashCOGS=$CashCOGS; CashSGA=$CashSGA; RD=$RD; SBC=$SBCExpense; Dep=$Dep; Amort=$Amort; DA=$DA; EBITDA=$EBITDA; EBIT=$EBIT; Margin=$EBIT/$Sales; Interest=$Interest; Tax=$Tax; PreferredDividend=$PreferredDividend; Income=$Income; ReportedCOGS=$ReportedCOGS; AR=$AR; Inventory=$Inventory; TradeAP=$TradeAP; Rebates=$Rebates; Deferred=$Deferred; WC=$WC; WCInvest=$WCInvest; Capex=$Capex; Rights=$Op.Rights; Prepaid=$Prepaid; PrepayInvestment=$PrepayInvestment; Invest=$Invest; OpeningDebt=$OpeningDebt; Borrow=$Borrow; Debt=$Debt; PPE=$PPE; Intangibles=$Intangibles; Common=$Common; Capital=$Capital; Legacy=$Op.Legacy; Separation=$Op.Separation; Settlement=$Op.Settlement; Security=$Op.Security; Finite=$Finite; Owner=$Owner; PV=$Owner*$DCF; InterestRate=$Op.InterestRate; TaxRate=$Op.TaxRate})
    }
    $Last=$Rows[$Rows.Count-1]
    $TermSales=$Last.Sales*(1+$Growth)
    $TermEBIT=$Last.EBIT*(1+$Growth)
    $TermInterest=$Last.Debt*$Last.InterestRate
    $TermNOPAT=$TermEBIT*(1-$Last.TaxRate)
    $TermNI=$TermNOPAT-$TermInterest*(1-$Last.TaxRate)-$PreferredDividend
    $TermInvest=$Growth/$Rate*$TermNOPAT
    $TermBorrow=$BorrowShare*$TermInvest
    $TermOwner=$TermNI-$TermInvest+$TermBorrow
    $Terminal=$TermOwner/($Rate-$Growth)
    $TermDCF=1/[math]::Pow(1+$Rate,$Last.Year)
    $TerminalPV=$Terminal*$TermDCF
    $TailPV=$LegacyTail*$TermDCF
    $TermOrganic=$Last.Capex*(1+$Growth)-$Last.DA*(1+$Growth)+$Growth*$Last.WC+$Last.Rights*(1+$Growth)
    $Raw=$PV+$TerminalPV+$Excess-$PensionPV-$TailPV
    return @{Rows=$Rows; PV=$PV; PVLegacy=$PVLegacy; TermSales=$TermSales; TermEBIT=$TermEBIT; NOPAT=$TermNOPAT; TermInterest=$TermInterest; TermNI=$TermNI; TermInvest=$TermInvest; TermBorrow=$TermBorrow; TermOwner=$TermOwner; Terminal=$Terminal; TerminalPV=$TerminalPV; TailPV=$TailPV; TermOrganic=$TermOrganic; Raw=$Raw; Value=([math]::Max(0,$Raw)/$Shares); Rate=$Rate}
}

function Get-Recovery([double]$StressedSales, [double]$StressedMargin, [double]$Rate) {
    $EBITDA=$StressedSales*$StressedMargin
    $Operating=$EBITDA*$Recovery.Multiple
    $Raw=$Operating+$Excess+$Recovery.CollateralRecovery-$Sep.Debt-$NetPension-$Sep.Preferred-$Recovery.Claims-$Recovery.TaxAndOther-$Recovery.Administration
    $PV=$Raw/[math]::Pow(1+$Rate,$Recovery.Years)
    return @{Operating=$Operating; EBITDA=$EBITDA; Sales=$StressedSales; Raw=$Raw; PV=$PV; RawPS=$PV/$Shares; Value=([math]::Max(0,$PV)/$Shares)}
}

$Models=[ordered]@{}
$Sensitivity=[ordered]@{}
foreach($Id in $Cases.Keys) {
    if($Id -eq 'E'){continue}
    $Ops=@(Get-Operations $Id)
    $Models[$Id]=Get-Valuation $Ops $Discount $Leverage
    $Peak=$Models[$Id].Rows | Sort-Object -Property @{Expression='Margin';Descending=$true},Year | Select-Object -First 1
    $Sensitivity[$Id]=@{Low=(Get-Valuation $Ops ($Discount-.01) $Leverage).Value; High=(Get-Valuation $Ops ($Discount+.01) $Leverage).Value; NoBorrow=(Get-Valuation $Ops $Discount 0).Value; Peak=(Get-Valuation $Ops $Discount $Leverage $Peak).Value; PeakYear=$Peak.Year}
}
$Trough=$Models['D'].Rows[5]
$StressMargin=$Trough.EBITDA/$Trough.Sales
$StressSales=$Models['D'].Rows[0].Sales*$Recovery.SalesTrough
$Models['E']=Get-Recovery $StressSales $StressMargin $Discount
$Sensitivity['E']=@{Low=(Get-Recovery $StressSales $StressMargin ($Discount-.01)).Value; High=(Get-Recovery $StressSales $StressMargin ($Discount+.01)).Value; NoBorrow=$Models['E'].Value; Peak=$Models['E'].Value; PeakYear=0}

$Weight=0.0
$Probability=0.0
foreach($Id in $Cases.Keys) {
    $Weight+=$Models[$Id].Value*$Cases[$Id].Probability
    $Probability+=$Cases[$Id].Probability
}
if([math]::Abs($Probability-1) -gt .00000001){throw 'Probabilities do not sum to 1'}

if($DataOnly){
    return [pscustomobject]@{Cases=$Cases; Models=$Models; Sensitivity=$Sensitivity; Weight=$Weight; Shares=$Shares; BaseFactory=$HistoricalFactory; OldFactory=($VariablePlantBase+$FixedPlant); FactoryScalar=$FactoryScalar; L=$Leverage; Pension=$NetPension; Opening=$Opening; Capital=$OpeningIC; Excess=$Excess}
}

$ModelFile=Join-Path $PSScriptRoot '03-refute-04-corrected-schedules.md'
$ValueFile=Join-Path $PSScriptRoot '03-refute-05-corrected-valuation.md'
$Numbers=[System.Collections.Generic.List[string]]::new()
$Numbers.Add("r=$(Format-Number $Discount 4), g=$(Format-Number $Growth 4), L=$(Format-Number ($Leverage*100) 4)%, shares=$(Format-Number $Shares 3), excess=$Excess, opening WC=$OpeningWC, September WC=$SepWC, Sept. capital=$IC, Dec. capital=$OpeningIC, pension gross/net PV=$NetPension/$PensionPV, other opening cash=$(Format-Number $OtherCashMove 3)")
$Numbers.Add("FY26 $FY26Sales sales and $($Q426EBITDA+943) EBITDA. Products $(Format-Cells $FY26Products 1), Q4 products $(Format-Cells $Q4Products 1), Q4 operating costs $(Format-Cells @($Q4Cost,$Q4SGA,$Q4RD,$Q4SBC) 1)")
$Numbers.Add("Factory cash base from history and guidance $(Format-Number $HistoricalFactory 2), old implicit base $(Format-Number ($VariablePlantBase+$FixedPlant) 2), scalable variable unit-cost factor $(Format-Number $FactoryScalar 6)")
$Schedules=[System.Collections.Generic.List[string]]::new()
$Valuations=[System.Collections.Generic.List[string]]::new()
$Valuations.Add('| ID | Outcome | Probability | Value | r - 100 bp | r + 100 bp | No new borrowing | Peak ratios from peak onward | Peak period |')
$Valuations.Add('|---|---|---:|---:|---:|---:|---:|---:|---:|')
foreach($Id in $Cases.Keys) {
    $Model=$Models[$Id]
    $Case=$Cases[$Id]
    $Valuations.Add("| $Id | $($Case.Name) | $(Format-Number $Case.Probability 2) | $(Format-Number $Model.Value 2) | $(Format-Number $Sensitivity[$Id].Low 2) | $(Format-Number $Sensitivity[$Id].High 2) | $(Format-Number $Sensitivity[$Id].NoBorrow 2) | $(Format-Number $Sensitivity[$Id].Peak 2) | $($Sensitivity[$Id].PeakYear) |")
    if($Id -eq 'E') {
        $Numbers.Add("E stress sales / EBITDA / sale / underwater claims / PV / per share = $(Format-Cells @($Model.Sales,$Model.EBITDA,$Model.Operating,$Model.Raw,$Model.PV,$Model.RawPS) 2)")
        continue
    }
    $Schedules.Add("`n### $Id $($Case.Name)")
    $Schedules.Add('| P | Products | Sales | Growth % | COGS / SG&A / R&D / SBC | D&A / EBIT / margin % | Interest / tax / NI | Capex / change in WC / rights and prepay / net investment / borrowing | Finite / owner / PV |')
    $Schedules.Add('|---:|---|---:|---:|---|---|---|---|---|')
    foreach($Row in $Model.Rows) {
        $Schedules.Add("| $($Row.Year) | $(Format-Cells $Row.Product) | $(Format-Number $Row.Sales) | $(Format-Number ($Row.Growth*100) 1) | $(Format-Cells @($Row.CashCOGS,$Row.CashSGA,$Row.RD,$Row.SBC)) | $(Format-Cells @($Row.DA,$Row.EBIT))/$(Format-Number ($Row.Margin*100) 1) | $(Format-Cells @($Row.Interest,$Row.Tax,$Row.Income)) | $(Format-Cells @($Row.Capex,$Row.WCInvest,($Row.Rights+$Row.PrepayInvestment),$Row.Invest,$Row.Borrow)) | $(Format-Cells @($Row.Finite,$Row.Owner,$Row.PV)) |")
    }
    $Schedules.Add('')
    $Schedules.Add('| P | AR / inventory | trade AP / rebates / deferred | WC / PP&E / intangibles / prepay | operating capital / debt / common capital |')
    $Schedules.Add('|---:|---|---|---|---|')
    foreach($Row in $Model.Rows) {
        $Schedules.Add("| $($Row.Year) | $(Format-Cells @($Row.AR,$Row.Inventory)) | $(Format-Cells @($Row.TradeAP,$Row.Rebates,$Row.Deferred)) | $(Format-Cells @($Row.WC,$Row.PPE,$Row.Intangibles,$Row.Prepaid)) | $(Format-Cells @($Row.Capital,$Row.Debt,$Row.Common)) |")
    }
    $First=$Model.Rows[0]
    $Five=$Model.Rows[4]
    $Six=$Model.Rows[5]
    $Last=$Model.Rows[9]
    $Numbers.Add("$Id P5/P10 gaps $(Format-Cells @((100*($Five.Sales/$Case.Size[0]-1)),(100*($Last.Sales/$Case.Size[1]-1))) 2)%, trough margin compression $(Format-Number (100*($Five.Margin-$Six.Margin)) 2) pp, 2026-P5/P5-P10/P10 growth $(Format-Cells @((100*([math]::Pow($Five.Sales/$FY26Sales,.2)-1)),(100*([math]::Pow($Last.Sales/$Five.Sales,.2)-1)),(100*$Last.Growth)) 2)%, peak year $($Sensitivity[$Id].PeakYear)")
    $Cut=$Model.Rows | Where-Object {$_.Year -ge 5}
    $CycleMean=(($Cut | Measure-Object -Property Margin -Average).Average)*100
    $CycleCapex=(Sum-Items $Cut.Capex)/(Sum-Items $Cut.Sales)*100
    $Numbers.Add("$Id late-cycle mean EBIT margin and Capex share $(Format-Cells @($CycleMean,$CycleCapex) 2)%; P1/P5/P10 EBITDA $(Format-Cells @($First.EBITDA,$Five.EBITDA,$Last.EBITDA) 1); P10 NOPAT ROIC $(Format-Number (100*$Last.EBIT*(1-$Last.TaxRate)/$Model.Rows[8].Capital) 2)%; terminal net reinvest residual $(Format-Number ($Model.TermInvest-$Model.TermOrganic) 1)")
    $Numbers.Add("$Id PV flows/inc finite; PV finite; terminal sales/EBIT/NOPAT/interest/NI/invest/borrow/owner/TV/PV TV/PV tail/equity/term bottom-up reinvest: $(Format-Cells @($Model.PV,$Model.PVLegacy,$Model.TermSales,$Model.TermEBIT,$Model.NOPAT,$Model.TermInterest,$Model.TermNI,$Model.TermInvest,$Model.TermBorrow,$Model.TermOwner,$Model.Terminal,$Model.TerminalPV,$Model.TailPV,$Model.Raw,$Model.TermOrganic) 1)")
}
$Numbers.Add("Probability-weighted model = $(Format-Number $Weight 4)")
$Schedules | Set-Content -LiteralPath $ModelFile -Encoding utf8
$Valuations | Set-Content -LiteralPath $ValueFile -Encoding utf8
$Numbers.Insert(0,'')
$Numbers | Add-Content -LiteralPath $ValueFile -Encoding utf8
$Numbers
$Valuations
