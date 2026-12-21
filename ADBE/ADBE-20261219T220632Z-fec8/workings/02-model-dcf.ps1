param([string]$OutputTag = '', [hashtable]$Overrides = @{}, [switch]$SkipSensitivity)
$ErrorActionPreference = 'Stop'

# USD billions and billions of common shares. Rates in decimals unless a driver is marked percent.
$Inputs = @{
    Treasury = [decimal]0.0498; Erp = [decimal]0.0462; Growth = [decimal]0.03
    Shares = [decimal]0.385; MinCash = [decimal]1.500; Cash = [decimal]4.726; ShortInvestments = [decimal]1.221
    Debt = [decimal]6.092; BookEquity = [decimal]12.161; HistoricalRevenue = [decimal]26.642
    Receivables = [decimal]2.381; ContractAssets = [decimal]0.238; Commissions = [decimal]0.815
    Prepaids = [decimal]1.055; Deployment = [decimal]1.300; DeferredTaxes = [decimal]1.839
    Ppe = [decimal]1.862; AcquiredIntangibles = [decimal]0.954; Goodwill = [decimal]14.273; Rou = [decimal]0.337
    TradePayable = [decimal]0.518; Accruals = [decimal]3.098; DeferredRevenue = [decimal]7.452
    Lease = [decimal]0.451; TaxPayable = [decimal]0.650; OtherLiabilities = [decimal]0.579
    FulfilmentShift = [decimal]0.006; OperatingExpenseShift = [decimal]0; CommercialGrowthShift = [decimal]0
    PriceShift = [decimal]0; TerminalReturnScale = [decimal]1; DeferredRatioShift = [decimal]0
    TaxShift = [decimal]0; CapexShift = [decimal]0; DepreciationShift = [decimal]0; RightsShift = [decimal]0; InterestShift = [decimal]0; SbcShift = [decimal]0
    Cycle = [decimal]11.354 / [decimal]12.949; MaturityScale = [decimal]1; CycleMarginReserve = [decimal]0.004
    DefaultPeriod = 7; DefaultSale = [decimal]6.0; DefaultCash = [decimal]0.4; DefaultOther = [decimal]0.9
    DefaultDebt = [decimal]10.0; DefaultOtherClaims = [decimal]1.0
}
foreach ($Key in $Overrides.Keys) { $Inputs[$Key] = $Overrides[$Key] }

# Fiscal FY27, FY27 Q1, 53rd-week incremental allocation, FY28 Q1 normalized growth.
# Columns are Creativity, Productivity, CXO, remainder. FY27 $28.0 and Q1 $7.325 are management midpoints.
$FiscalYear = [decimal[]]@(11.88,8.09,7.17,0.86)
$FiscalQuarter = [decimal[]]@(3.090,2.110,1.910,0.215)
$ExtraWeek = [decimal[]]@(0.221,0.150,0.134,0.015)
$NextQuarterGrowth = [decimal[]]@(0.025,0.080,0.100,0.000)
$P1 = [decimal[]]@(0,0,0,0)
for ($Group=0; $Group -lt 4; $Group++) {
    $P1[$Group] = $FiscalYear[$Group] - $FiscalQuarter[$Group] * 22 / 98 +
        ($FiscalQuarter[$Group] - $ExtraWeek[$Group]) * (1 + $NextQuarterGrowth[$Group]) * 16 / 91
}
$P1Metered = [decimal[]]@(0.38,0.18,0.32)
$P1Legacy = [decimal]0.325
$P1Services = [decimal]0.420
# Legacy units, legacy yield, services/advertising, other subscriptions, and gross CXO retention.
$ResidualDrivers = @{
    A=@(-0.045,0.010,0.035,0.030,0.94); B=@(-0.040,0.010,0.048,0.040,0.95)
    C=@(-0.050,0.010,0.030,0.030,0.93); D=@(-0.080,0.010,0.020,0.015,0.92)
    E=@(-0.050,0.010,0.025,0.023,0.91)
}
$P1Cost = [decimal[]]@(0.061,0.063,0.171,0.60,0.30,0.0040,0.184,0.276,0.067)
# Costs at P4/P7/P10: C/P/X core serving ratios, residual cost rate, metered cost/revenue,
# bundled AI cost/total revenue, R&D/revenue, S&M/revenue, G&A/revenue. Interpolate rates between knots.
# Revenue arrays P2 to P10: net paid seats C/P, realized price C/P, separately billed usage C/P/X,
# then retained-with-expansion core CXO and newly acquired CXO as a percentage of last year's core.
$Cases = [ordered]@{
    A = @{
        Name='Workflow Continuity'; Weight=[decimal]0.40; R=[decimal]0.17; Coverage='M1, M2 and M3'
        CSeat=@(1.7,3,3.5,3.4,2.8,2.7,2.5,2.3,2.2); CPrice=@(1,1.7,1.8,1.7,1.7,1.5,1.3,1.1,1); CAi=@(32,26,22,18,16,12,10,8,6)
        PSeat=@(5,5,4.5,4.5,4.3,4,3.5,3.1,2.6); PPrice=@(2.2,2,2,1.8,1.6,1.5,1.5,1.4,1.2); PAi=@(32,27,23,18,15,12,10,8,6)
        XRet=@(105.5,105.5,105.2,104.8,104.5,104,103.8,103.4,102.7); XNew=@(4.5,5,5,4.8,4.7,4.4,3.7,3.2,2.1); XAi=@(37,32,27,22,18,15,13,10,7)
        Churn=@(0.067,0.084); Interest=0.055; Deferred=0.275; Receivable=0.09; Capex=0.0105; Rights=0.0036; Sbc=0.074
        P4=@(.065,.066,.176,.60,.29,.0050,.183,.274,.067); P7=@(.063,.064,.164,.58,.26,.0045,.177,.270,.065); P10=@(.060,.061,.158,.58,.23,.0042,.175,.266,.065)
    }
    B = @{
        Name='Adobe Orchestration'; Weight=[decimal]0.20; R=[decimal]0.22; Coverage='M1, M2 and M3'
        CSeat=@(4,8,10,9.5,7.5,6.5,5.5,4,2.7); CPrice=@(2,3,3.5,3.6,3,2.7,2.4,1.7,1.3); CAi=@(79,72,55,40,30,23,16,10,6)
        PSeat=@(6.5,7,7.3,6.8,6.4,5.8,5.1,3.7,2.7); PPrice=@(2.5,2.5,2.3,2.3,2.2,1.9,1.6,1.5,1.1); PAi=@(55,45,37,30,22,18,14,10,6)
        XRet=@(108,109,109,108.5,107,106,105.5,104,102.8); XNew=@(7,8,8,7,6.5,5.5,4.5,3.5,1.8); XAi=@(65,55,44,35,28,22,16,10,7)
        Churn=@(0.055,0.074); Interest=0.053; Deferred=0.287; Receivable=0.096; Capex=0.0135; Rights=0.0048; Sbc=0.075
        P4=@(.064,.065,.174,.59,.30,.0065,.194,.273,.066); P7=@(.061,.061,.159,.56,.25,.0058,.179,.258,.061); P10=@(.057,.059,.151,.55,.21,.0050,.169,.250,.059)
    }
    C = @{
        Name='Agent Gatekeepers'; Weight=[decimal]0.15; R=[decimal]0.125; Coverage='M1 in finishing and M2/M3 in direct accounts'
        CSeat=@(-1,-3,-4,-4,-3.5,-2.4,-1.5,0,0.8); CPrice=@(.1,-.4,-1,-1,-.5,0,.3,.7,1); CAi=@(40,35,27,21,16,13,11,8,6)
        PSeat=@(3.8,3.5,3,3,2.7,2.4,2.3,2.2,2); PPrice=@(1.5,1.3,1.2,1.1,1.1,1.1,1.1,1,1); PAi=@(27,25,20,16,13,11,9,7,5)
        XRet=@(104,104,103.5,103,102.8,102.6,102.7,102.6,102.5); XNew=@(3.5,3.6,3.5,3.4,3.2,3,2.8,2.5,1.9); XAi=@(32,26,22,17,14,12,10,8,6)
        Churn=@(0.099,0.104); Interest=0.060; Deferred=0.242; Receivable=0.101; Capex=0.011; Rights=0.0040; Sbc=0.082
        P4=@(.077,.078,.190,.63,.44,.0060,.199,.286,.073); P7=@(.080,.079,.188,.64,.45,.0060,.193,.278,.073); P10=@(.073,.075,.181,.63,.42,.0050,.188,.270,.073)
    }
    D = @{
        Name='Portable Production'; Weight=[decimal]0.15; R=[decimal]0.13; Coverage='M2 and M3 in retained deployments'
        CSeat=@(-6,-10,-12,-11,-9,-7,-4.5,-2.5,-1); CPrice=@(-1,-2,-2.5,-2,-1.5,-1,-.5,0,.5); CAi=@(4,1,-4,-4,-3,-2,0,2,3)
        PSeat=@(2.6,1.8,1,.6,.6,.6,.8,1.1,1.6); PPrice=@(1.1,.7,.5,.5,.5,.6,.6,.7,.8); PAi=@(15,13,10,8,7,6,5,4,4)
        XRet=@(103,102,101.7,101.2,101.0,101.0,101.2,101.6,102); XNew=@(3,2.8,2.5,2.2,2.1,1.8,1.5,1.6,1.6); XAi=@(20,16,12,10,8,7,6,5,5)
        Churn=@(0.177,0.107); Interest=0.064; Deferred=0.244; Receivable=0.103; Capex=0.0095; Rights=0.0029; Sbc=0.080
        P4=@(.096,.077,.185,.65,.39,.0050,.209,.298,.092); P7=@(.093,.077,.183,.65,.37,.0045,.204,.291,.090); P10=@(.087,.071,.178,.64,.33,.0040,.193,.279,.085)
    }
    E = @{
        Name='Enterprise Consolidation'; Weight=[decimal]0.09; R=[decimal]0.155; Coverage='M1 in professional Creativity'
        CSeat=@(1.7,3,3.5,3.4,2.8,2.7,2.5,2.3,2.2); CPrice=@(1,1.7,1.8,1.7,1.7,1.5,1.3,1.1,1); CAi=@(32,26,22,18,16,12,10,8,6)
        PSeat=@(1.5,.5,0,-.5,-.6,.2,.5,1,1.4); PPrice=@(1,.8,.4,0,-.2,.3,.7,.9,1); PAi=@(22,17,12,9,7,6,6,5,5)
        XRet=@(102,100.5,99,98.2,98.7,99.6,100.5,101.1,101.6); XNew=@(3.2,3,2.8,2.7,2.6,2.5,2.4,2.2,1.9); XAi=@(21,15,12,8,7,6,5,5,5)
        Churn=@(0.069,0.128); Interest=0.059; Deferred=0.239; Receivable=0.105; Capex=0.010; Rights=0.0033; Sbc=0.079
        P4=@(.067,.086,.202,.62,.35,.0057,.194,.292,.076); P7=@(.065,.082,.197,.62,.33,.0049,.191,.284,.075); P10=@(.061,.078,.188,.61,.31,.0046,.185,.275,.074)
    }
    F = @{Name='Acquisition Led Default'; Weight=[decimal]0.01}
}

$OpeningExcess = $Inputs.Cash + $Inputs.ShortInvestments - $Inputs.MinCash
$OpeningCapital = $Inputs.BookEquity + $Inputs.Debt - $OpeningExcess
$DebtShare = $Inputs.Debt / $OpeningCapital
$Rate = $Inputs.Treasury + $Inputs.Erp
$Cycles = [decimal[]]@(1,1,1,1,$Inputs.Cycle,0.955,0.985,1,1,1)
$ReinvestmentFade = [decimal[]]@(0,0,0,0,0,0,0,0.35,0.70,1)

function Get-Discount([decimal]$Rate, [int]$Period) {
    $Discount = [decimal]1
    for ($Year=0; $Year -lt $Period; $Year++) { $Discount *= 1 + $Rate }
    1 / $Discount
}

function Get-Blend([decimal]$Start,[decimal]$End,[int]$Period,[int]$First,[int]$Last) {
    $Start + ($End - $Start) * ($Period - $First) / ($Last - $First)
}

function Get-CostRates($Case,[int]$Period) {
    $Start = $P1Cost; $End = $Case.P4; $First = 1; $Last = 4
    if ($Period -gt 4) { $Start = $Case.P4; $End = $Case.P7; $First = 4; $Last = 7 }
    if ($Period -gt 7) { $Start = $Case.P7; $End = $Case.P10; $First = 7; $Last = 10 }
    for ($Column=0; $Column -lt $Start.Count; $Column++) {
        Get-Blend $Start[$Column] $End[$Column] $Period $First $Last
    }
}

function Get-CaseValue($Id,[decimal]$DiscountRate,[bool]$NoBorrow,[bool]$Freeze) {
    $Case = $Cases[$Id]
    if ($Id -eq 'F') {
        $Recovery = $Inputs.DefaultSale + $Inputs.DefaultCash + $Inputs.DefaultOther - $Inputs.DefaultDebt - $Inputs.DefaultOtherClaims
        $Raw = $Recovery * (Get-Discount $DiscountRate $Inputs.DefaultPeriod) / $Inputs.Shares
        return [pscustomobject]@{ID=$Id; Name=$Case.Name; Probability=$Case.Weight; Raw=$Raw; Value=[math]::Max([decimal]0,$Raw); Recovery=$Recovery}
    }
    $SeatC = [decimal]100; $SeatP = [decimal]100; $YieldC = $P1[0] - $P1Metered[0]; $YieldP = $P1[1] - $P1Metered[1]
    $UseC = $P1Metered[0]; $UseP = $P1Metered[1]; $UseX = $P1Metered[2]; $CoreX = $P1[2] - $UseX
    $LegacyUnits = [decimal]100; $LegacyYield = $P1Legacy; $Services = $P1Services; $OtherSub = $P1[3] - $P1Legacy - $P1Services
    $ResidualProfile = [decimal[]]$ResidualDrivers[$Id]
    $Ppe = $Inputs.Ppe; $Intangibles = $Inputs.AcquiredIntangibles; $Deployment = $Inputs.Deployment
    $EndR = $Rate + ([decimal]$Case.R - $Rate)*$Inputs.TerminalReturnScale
    $OpeningWC = $Inputs.MinCash + $Inputs.Receivables + $Inputs.ContractAssets + $Inputs.Commissions + $Inputs.Prepaids -
        ($Inputs.TradePayable + $Inputs.Accruals + $Inputs.DeferredRevenue + $Inputs.OtherLiabilities)
    $Working = $OpeningWC; $Debt = $Inputs.Debt; $Equity = $Inputs.BookEquity - $OpeningExcess
    $PriorRevenue = $Inputs.HistoricalRevenue; $DiscountFactor = [decimal]1; $Explicit = [decimal]0
    $Annual = @(for ($Period=1; $Period -le 10; $Period++) {
        $Idx = $Period - 2
        $FnC = [decimal]0; $FnP = [decimal]0; $XNew = [decimal]0; $XRet = $CoreX; $XExpansion = [decimal]0
        if ($Period -gt 1) {
            $GrowthAdj = $Inputs.CommercialGrowthShift * [math]::Min([decimal]1, [decimal](11-$Period)/3)
            $FnC = $SeatC * ($Case.Churn[0] + [decimal]$Case.CSeat[$Idx]/100 + $GrowthAdj)
            $FnP = $SeatP * ($Case.Churn[1] + [decimal]$Case.PSeat[$Idx]/100 + $GrowthAdj)
            $SeatC = $SeatC * (1 - [decimal]$Case.Churn[0]) + $FnC
            $SeatP = $SeatP * (1 - [decimal]$Case.Churn[1]) + $FnP
            $YieldC *= 1 + [decimal]$Case.CPrice[$Idx]/100 + $Inputs.PriceShift
            $YieldP *= 1 + [decimal]$Case.PPrice[$Idx]/100 + $Inputs.PriceShift
            $XRet = $CoreX * $ResidualProfile[4]
            $XExpansion = $CoreX * ([decimal]$Case.XRet[$Idx]/100 - $ResidualProfile[4])
            $XNew = $CoreX * ([decimal]$Case.XNew[$Idx]/100 + $GrowthAdj + $Inputs.PriceShift)
            $CoreX = $XRet + $XExpansion + $XNew
            $UseC *= 1 + [decimal]$Case.CAi[$Idx]/100
            $UseP *= 1 + [decimal]$Case.PAi[$Idx]/100
            $UseX *= 1 + [decimal]$Case.XAi[$Idx]/100
            $LegacyUnits *= 1 + $ResidualProfile[0]
            $LegacyYield *= 1 + $ResidualProfile[1]
            $Services *= 1 + $ResidualProfile[2]
            $OtherSub *= 1 + $ResidualProfile[3]
        }
        $Legacy = $LegacyUnits / 100 * $LegacyYield
        $Other = $Legacy + $Services + $OtherSub
        $CycleFactor = $Cycles[$Period-1]
        $C = ($SeatC/100 * $YieldC + $UseC) * $CycleFactor
        $P = ($SeatP/100 * $YieldP + $UseP) * $CycleFactor
        $X = ($CoreX + $UseX) * $CycleFactor
        $Revenue = $C + $P + $X + $Other * $CycleFactor
        $Unstressed = $Revenue / $CycleFactor
        $Shortfall = $Unstressed - $Revenue
        $Metered = ($UseC+$UseP+$UseX) * $CycleFactor
        $Rates = @(Get-CostRates $Case $Period)
        $CostCore = $C*$Rates[0] + $P*$Rates[1] + $X*$Rates[2] + $Other*$CycleFactor*$Rates[3]
        $CostAi = $Metered*$Rates[4] + $Revenue*$Rates[5] + $Revenue*$Inputs.FulfilmentShift*[math]::Min([decimal]1,[decimal]($Period-1)/3)
        $Research = ($Revenue + $Shortfall*[decimal]0.52) * $Rates[6]
        $Sales = ($Revenue + $Shortfall*[decimal]0.30) * $Rates[7]
        $General = ($Revenue + $Shortfall*[decimal]0.68) * $Rates[8]
        $CapexRate = Get-Blend 0.010 $Case.Capex $Period 1 10
        $PpeDaRate = (Get-Blend 0.009 0.0095 $Period 1 10) + $Inputs.DepreciationShift
        $Capex = $Revenue * ($CapexRate + $Inputs.CapexShift)
        $PpeDa = [math]::Min($Ppe + $Capex,$Revenue*$PpeDaRate)
        $AcqSpend = $Revenue * ((Get-Blend 0.0035 $Case.Rights $Period 1 10) + $Inputs.RightsShift)
        $AcqAmort = [math]::Min($Intangibles + $AcqSpend, [decimal]0.22*$Intangibles + [decimal]0.10*$AcqSpend)
        $DeploymentSpend = $Revenue * (Get-Blend 0.0052 0.0060 $Period 1 10)
        $DeploymentAmort = [math]::Min($Deployment + $DeploymentSpend, [decimal]0.145*$Deployment + [decimal]0.08*$DeploymentSpend)
        $Da = $PpeDa + $AcqAmort + $DeploymentAmort
        $OtherInvestment = $AcqSpend + $DeploymentSpend
        # 60% of purchased-intangible amortization in opex, 40% in core serving.
        $CostCore += $AcqAmort * [decimal]0.40 + $Shortfall * [decimal]0.022
        $AmortOpex = $AcqAmort * [decimal]0.60
        $CycleReserve = $Revenue * $Inputs.CycleMarginReserve * $ReinvestmentFade[$Period-1]
        $OpExpense = $Research + $Sales + $General + $Revenue*$Inputs.OperatingExpenseShift*[math]::Min([decimal]1,[decimal]($Period-1)/4) + $AmortOpex + $CycleReserve
        $EmbeddedSbc = $Revenue * (Get-Blend 0.080 $Case.Sbc $Period 1 10)
        $Sbc = $EmbeddedSbc + $Revenue*$Inputs.SbcShift
        $NonSbcCosts = $CostCore + $CostAi + $OpExpense - $EmbeddedSbc
        $Ebit = $Revenue - $NonSbcCosts - $Sbc
        $Tax = (Get-Blend 0.205 0.215 $Period 1 10) + $Inputs.TaxShift
        $InterestRate = (Get-Blend 0.044 $Case.Interest $Period 1 8) + $Inputs.InterestShift
        if ($Period -gt 8) { $InterestRate = [decimal]$Case.Interest + $Inputs.InterestShift }
        $Interest = $Debt * $InterestRate
        $Nopat = $Ebit * (1 - $Tax)
        $Ni = ($Ebit - $Interest) * (1 - $Tax)
        $CashOperating = $Revenue * ($Inputs.MinCash / $Inputs.HistoricalRevenue)
        $Ar = ($Revenue + [decimal]0.35*$Shortfall) * (Get-Blend 0.089 $Case.Receivable $Period 1 10)
        $Ca = $Revenue * (Get-Blend 0.009 0.008 $Period 1 10)
        $Commission = ($Revenue + [decimal]0.55*$Shortfall) * (Get-Blend 0.031 0.033 $Period 1 10)
        $Prepaid = $Revenue * [decimal]0.0395
        $Payable = $Revenue * [decimal]0.0195
        $Accrued = ($Revenue + [decimal]0.35*$Shortfall) * [decimal]0.115
        $Deferred = $Revenue * ((Get-Blend 0.270 $Case.Deferred $Period 1 10) + $Inputs.DeferredRatioShift * $Period / 10)
        $OtherLiability = $Revenue * [decimal]0.0217
        $EndWC = $CashOperating+$Ar+$Ca+$Commission+$Prepaid-$Payable-$Accrued-$Deferred-$OtherLiability
        if ($Freeze -and $Period -gt 7) {
            $Ebit = $Revenue * $Frozen.Margin
            $Nopat = $Ebit * (1 - $Tax)
            $Ni = ($Ebit - $Interest) * (1 - $Tax)
            $Capex = $Revenue * $Frozen.Capex
            $PpeDa = $Revenue * $Frozen.PpeDa
            $AcqAmort = $Revenue * $Frozen.AcqAmort
            $DeploymentAmort = $Revenue * $Frozen.DeploymentAmort
            $Da = $PpeDa + $AcqAmort + $DeploymentAmort
            $FrozenComponent = $Revenue / $Frozen.Revenue
            $CashOperating = $Frozen.Cash * $FrozenComponent; $Ar = $Frozen.Ar * $FrozenComponent
            $Ca = $Frozen.Contract * $FrozenComponent; $Commission = $Frozen.Commission * $FrozenComponent
            $Prepaid = $Frozen.Prepaid * $FrozenComponent; $Payable = $Frozen.Payable * $FrozenComponent
            $Accrued = $Frozen.Accrued * $FrozenComponent; $Deferred = $Frozen.Deferred * $FrozenComponent
            $OtherLiability = $Frozen.OtherLiability * $FrozenComponent
            $EndWC = $CashOperating+$Ar+$Ca+$Commission+$Prepaid-$Payable-$Accrued-$Deferred-$OtherLiability
        }
        if ($Period -eq 7) {
            $Frozen = @{Revenue=$Revenue; Margin=$Ebit/$Revenue; Capex=$Capex/$Revenue; PpeDa=$PpeDa/$Revenue;
                AcqAmort=$AcqAmort/$Revenue; DeploymentAmort=$DeploymentAmort/$Revenue; Cash=$CashOperating;
                Ar=$Ar; Contract=$Ca; Commission=$Commission; Prepaid=$Prepaid; Payable=$Payable;
                Accrued=$Accrued; Deferred=$Deferred; OtherLiability=$OtherLiability}
        }
        $WcInvestment = $EndWC - $Working
        # Bring explicit investment toward the maturity requirement through separately paid long-lived deployment.
        # Investment occurs at year-end, so amortization on the added assets begins in the following period.
        $OrganicNetInvestment = $Capex - $Da + $WcInvestment + $OtherInvestment
        $MaturityInvestment = [math]::Max([decimal]0, $Inputs.Growth/$EndR*$Nopat - $OrganicNetInvestment) *
            $ReinvestmentFade[$Period-1] * $Inputs.MaturityScale
        $DeploymentSpend += $MaturityInvestment
        $OtherInvestment += $MaturityInvestment
        $NetInvestment = $Capex - $Da + $WcInvestment + $OtherInvestment
        $NewDebt = [decimal]0
        if (-not $NoBorrow) { $NewDebt = $DebtShare*$NetInvestment }
        $Owner = $Ni - $NetInvestment + $NewDebt
        $DebtOpen = $Debt
        $Debt += $NewDebt
        $Equity += $Ni - $Owner
        $Ppe += $Capex - $PpeDa
        $Intangibles += $AcqSpend - $AcqAmort
        $Deployment += $DeploymentSpend - $DeploymentAmort
        $Assets = $CashOperating + $Ar + $Ca + $Commission + $Prepaid + $Ppe + $Intangibles + $Deployment + $Inputs.Goodwill + $Inputs.Rou + $Inputs.DeferredTaxes
        $OpLiabilities = $Payable + $Accrued + $Deferred + $OtherLiability + $Inputs.Lease + $Inputs.TaxPayable
        $BalanceError = $Assets - $OpLiabilities - $Debt - $Equity
        if ([math]::Abs($BalanceError) -gt [decimal]0.00000001) { throw "Balance error $Id P$Period $BalanceError" }
        if ($Ppe -lt 0 -or $Intangibles -lt 0 -or $Deployment -lt 0) { throw "Negative asset $Id P$Period" }
        $DiscountFactor /= 1 + $DiscountRate
        $Pv = $Owner*$DiscountFactor
        $Explicit += $Pv
        [pscustomobject]@{
            ID=$Id; P=$Period; EndDate=([datetime]'2026-12-19').AddYears($Period).ToString('yyyy-MM-dd')
            Revenue=$Revenue; Growth=$Revenue/$PriorRevenue-1; Creativity=$C; Productivity=$P; CXO=$X; Residual=$Other*$CycleFactor
            SeatC=$SeatC; SeatP=$SeatP; AddsC=$FnC; AddsP=$FnP; YieldC=$YieldC; YieldP=$YieldP; Metered=$Metered; MeteredC=$UseC*$CycleFactor; MeteredP=$UseP*$CycleFactor; MeteredX=$UseX*$CycleFactor; CXORetained=$XRet; CXOExpansion=$XExpansion; CXONew=$XNew
            LegacyLicenses=$Legacy*$CycleFactor; ServiceAdvertising=$Services*$CycleFactor; OtherSubscription=$OtherSub*$CycleFactor
            DirectCost=$CostCore; Inference=$CostAi; Research=$Research; Sales=$Sales; General=$General; IntangibleOpex=$AmortOpex; CycleReserve=$CycleReserve; NonSbcCosts=$NonSbcCosts; Sbc=$Sbc; Ebit=$Ebit; Margin=$Ebit/$Revenue
            Interest=$Interest; Tax=$Tax; IncomeTax=($Ebit-$Interest)*$Tax; Nopat=$Nopat; NetIncome=$Ni; Da=$Da; Capex=$Capex; WcInvestment=$WcInvestment; OtherInvestment=$OtherInvestment; MaturityInvestment=$MaturityInvestment; NetInvestment=$NetInvestment
            OpeningDebt=$DebtOpen; NetBorrowing=$NewDebt; OwnerCash=$Owner; DiscountFactor=$DiscountFactor; Pv=$Pv
            OperatingCash=$CashOperating; Receivables=$Ar; ContractAssets=$Ca; Commissions=$Commission; Prepaids=$Prepaid; Ppe=$Ppe; Intangibles=$Intangibles; DeploymentAssets=$Deployment; Goodwill=$Inputs.Goodwill; Rou=$Inputs.Rou; DeferredTaxAssets=$Inputs.DeferredTaxes; Assets=$Assets
            TradePayable=$Payable; Accrued=$Accrued; DeferredRevenue=$Deferred; Lease=$Inputs.Lease; TaxPayable=$Inputs.TaxPayable; OtherLiabilities=$OtherLiability; OperatingLiabilities=$OpLiabilities; Debt=$Debt; Equity=$Equity; InvestedCapital=($Assets-$OpLiabilities); BalanceError=$BalanceError
        }
        $Working = $EndWC; $PriorRevenue = $Revenue
    })
    $Last = $Annual[-1]
    $TRevenue = $Last.Revenue*(1 + $Inputs.Growth)
    $TEbit = $TRevenue*$Last.Margin
    $TNopat = $TEbit*(1 - $Last.Tax)
    $TInterest = $Debt * ([decimal]$Case.Interest + $Inputs.InterestShift)
    $TNi = ($TEbit - $TInterest) * (1 - $Last.Tax)
    $TInvestment = $Inputs.Growth/$EndR*$TNopat
    $TBorrowing = [decimal]0
    if (-not $NoBorrow) { $TBorrowing = $TInvestment*$DebtShare }
    $TOwner = $TNi - $TInvestment + $TBorrowing
    $PvTerminal = $TOwner / ($DiscountRate - $Inputs.Growth) * $DiscountFactor
    $Raw = ($Explicit+$PvTerminal+$OpeningExcess)/$Inputs.Shares
    [pscustomobject]@{ID=$Id; Name=$Case.Name; Probability=$Case.Weight; Raw=$Raw; Value=[math]::Max([decimal]0,$Raw)
        ExplicitPv=$Explicit; PvTerminal=$PvTerminal; TerminalValue=$TOwner/($DiscountRate-$Inputs.Growth); Excess=$OpeningExcess; Coverage=$Case.Coverage; R=$EndR
        TerminalRevenue=$TRevenue; TerminalEbit=$TEbit; TerminalNopat=$TNopat; TerminalInterest=$TInterest; TerminalNi=$TNi; TerminalInvestment=$TInvestment
        TerminalBorrow=$TBorrowing; TerminalOwner=$TOwner; ReinvestmentShare=$Inputs.Growth/$EndR; Annual=$Annual }
}

if ((Get-Discount ([decimal]0.1) 2) -ne ([decimal]1/[decimal]1.21)) { throw 'Known discount calculation failed.' }
if (($Inputs.Growth -ge ($Rate - [decimal]0.01)) -or $Inputs.Shares -le 0) { throw 'Invalid growth or share input.' }
$Sum = [decimal]0; $Weighted = [decimal]0
$Base = @(foreach ($Id in $Cases.Keys) {
    $Result = Get-CaseValue $Id $Rate $false $false
    $Sum += $Result.Probability; $Weighted += $Result.Probability*$Result.Value
    $Result
})
if ($Sum -ne 1) { throw "Probabilities sum to $Sum" }
$Sens = @()
if (-not $SkipSensitivity) {
    $Sens = @(foreach ($Id in $Cases.Keys) {
        [pscustomobject]@{ID=$Id
            Minus100=(Get-CaseValue $Id ($Rate-[decimal]0.01) $false $false).Value
            Plus100=(Get-CaseValue $Id ($Rate+[decimal]0.01) $false $false).Value
            NoBorrow=(Get-CaseValue $Id $Rate $true $false).Value
            PreFade=(Get-CaseValue $Id $Rate $false $true).Value }
    })
}
if ($OutputTag) {
    if ($OutputTag -notmatch '^[a-z0-9-]+$') { throw 'OutputTag must use lowercase letters, digits or hyphens.' }
    $AnnualRows = foreach ($Result in $Base) { if ($Result.Annual) { $Result.Annual } }
    $AnnualRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-$OutputTag-annual.csv") -ErrorAction Stop
    $Base | Select-Object * -ExcludeProperty Annual | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-$OutputTag-values.csv") -ErrorAction Stop
    $Sens | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-$OutputTag-sensitivities.csv") -ErrorAction Stop
}
[pscustomobject]@{Rate=$Rate; Growth=$Inputs.Growth; Shares=$Inputs.Shares; Excess=$OpeningExcess; Capital=$OpeningCapital; DebtShare=$DebtShare;
    Weighted=$Weighted; Base=$Base; Sensitivities=$Sens; FiscalYear=$FiscalYear; FiscalQuarter=$FiscalQuarter; ExtraWeek=$ExtraWeek;
    NextQuarterGrowth=$NextQuarterGrowth; FirstPeriod=$P1}
