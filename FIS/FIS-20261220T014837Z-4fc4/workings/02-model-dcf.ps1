param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$Rate = [decimal]$Model.Treasury + [decimal]$Model.RiskPremium
$FY26Total = ($FY26Revenue | Measure-Object -Sum).Sum
$FY26Q4Revenue = $FY26Total - $Model.FY26NineMonthRevenue
$Q4Start = [datetime]'2026-09-30'
$Q4End = [datetime]'2026-12-31'
$ElapsedQuarter = ($Model.ValuationDate - $Q4Start).Days / ($Q4End - $Q4Start).Days
$RemainingQuarter = 1 - $ElapsedQuarter
$StubCash = $Model.FY26QuarterFourCashFlow * $ElapsedQuarter + $Model.DivestitureNetCash - $Model.PaidOutDividends - $Model.OtherDatedCashUse
$DebtAtValuation = $Model.CarryingDebt - $StubCash
$FiledInvestedCapital = $Model.TotalAssets - $Model.EquityPositions - $Model.FinancingHedgeAssets -
    ($Model.TotalLiabilities - $Model.CarryingDebt - $Model.AcquisitionClaim - $Model.FinancingHedgeLiabilities)
$LeverageShare = $Model.CarryingDebt / $FiledInvestedCapital
$OpeningCorePlant = $Model.TangibleAndSoftware - $Model.PurchasedSoftwareRemaining
$OpeningAcquired = $Model.OtherAcquiredIntangibles + $Model.PurchasedSoftwareRemaining
$OpeningSettlementNet = $Model.SettlementAssets - $Model.SettlementLiabilities
$OpeningWorkingCapital = $Model.CurrentCashMinimum + $Model.TradeAndOtherReceivables + $Model.ModelCurrentPrepaids -
    $Model.ModelOperatingAccruals - $Model.CurrentDeferredRevenue + $OpeningSettlementNet
$OtherOperatingNet = $FiledInvestedCapital - $Model.Goodwill - $OpeningCorePlant - $OpeningAcquired - $Model.Contracts - $OpeningWorkingCapital
$NonOperatingAtValuation = $Model.EquityPositions - $Model.AcquisitionClaim

if ([math]::Abs($Model.TotalAssets - $Model.TotalLiabilities - $Model.TotalEquity) -gt 0.001) {
    throw 'The September balance sheet does not balance.'
}

function Get-Interpolated($Start, $End, $Weight) {
    $Start + ($End - $Start) * $Weight
}

function Get-ComponentRevenues($Case, $DisableCycle) {
    $Components = [ordered]@{}
    for ($i = 0; $i -lt $RevenueNames.Count; $i++) {
        $FY27 = $FY27Revenue[$i] + $Case.P1Shift[$i]
        $Q426 = $FY26Revenue[$i] * $FY26Q4Revenue / $FY26Total
        $Components[$RevenueNames[$i]] = $FY27 + $RemainingQuarter * ($Q426 - $FY27 / 4)
    }
    $Trend = @($Components)
    for ($i = 0; $i -lt 9; $i++) {
        $Prior = $Trend[$i]
        $CoreAccounts = 1 + $Case.CoreAccounts[$i] / 100
        $CoreYield = 1 + $Case.CoreYield / 100
        $PayAccounts = 1 + $Case.PayAccounts[$i] / 100
        $PayAccountYield = 1 + $Case.PayAccountYield / 100
        $CardVolume = 1 + $Case.CardVolume[$i] / 100
        $CardYield = 1 + $Case.CardYield[$i] / 100
        $Trend += [ordered]@{
            CoreRecurring = $Prior.CoreRecurring * $CoreAccounts * $CoreYield
            CoreNon = $Prior.CoreNon * (1 + $Case.CoreNon[$i] / 100)
            PayAccount = $Prior.PayAccount * $PayAccounts * $PayAccountYield
            PayTxn = $Prior.PayTxn * $CardVolume * $CardYield
            PayService = $Prior.PayService * (1 + $Case.PayService[$i] / 100)
            PayNon = $Prior.PayNon * (1 + $Case.PayNon[$i] / 100)
            MarketRecurring = $Prior.MarketRecurring * (1 + $Case.MarketRecurring[$i] / 100)
            MarketNon = $Prior.MarketNon * (1 + $Case.MarketNon[$i] / 100)
            Other = $Prior.Other * 0.75
        }
    }
    for ($i = 0; $i -lt $Trend.Count; $i++) {
        $Normal = $Trend[$i]
        $Actual = [ordered]@{}
        foreach ($Name in $RevenueNames) {
            $Factor = 1.0
            if (!$DisableCycle -and ($i + 1 -eq $Cycle.Year)) { $Factor = $Cycle[$Name] }
            $Actual[$Name] = $Normal[$Name] * $Factor
        }
        [pscustomobject]@{
            Core = $Actual.CoreRecurring + $Actual.CoreNon
            Payments = $Actual.PayAccount + $Actual.PayTxn + $Actual.PayService + $Actual.PayNon
            Markets = $Actual.MarketRecurring + $Actual.MarketNon
            Other = $Actual.Other
            TrendCore = $Normal.CoreRecurring + $Normal.CoreNon
            TrendPayments = $Normal.PayAccount + $Normal.PayTxn + $Normal.PayService + $Normal.PayNon
            TrendMarkets = $Normal.MarketRecurring + $Normal.MarketNon
            Components = $Actual
        }
    }
}

function Get-FutureTaxAsset($DiscountRate) {
    $Value = 0.0
    for ($Year = 11; $Year -le $Model.LastTaxShieldYear; $Year++) {
        $Value += $Model.AnnualFiniteTaxShield / [math]::Pow(1 + $DiscountRate, $Year)
    }
    $Value
}

function Get-Valuation($Case, $DiscountRate, [switch]$NoBorrow, $Peak, [switch]$DisableCycle) {
    $RevenuePeriods = @(Get-ComponentRevenues $Case $DisableCycle)
    $WorkingCapital = $OpeningWorkingCapital
    $CorePlant = $OpeningCorePlant
    $Acquired = $OpeningAcquired
    $Contracts = $Model.Contracts
    $Debt = $DebtAtValuation
    $OperatingEquity = $FiledInvestedCapital - $Debt
    $PV = 0.0
    $Results = @()
    for ($Index = 0; $Index -lt $RevenuePeriods.Count; $Index++) {
        $Year = $Index + 1
        $Maturity = $Index / 9.0
        $BreakProgress = [math]::Min(1.0, ($Index + 0.6) / 4.6)
        $Period = $RevenuePeriods[$Index]
        $SegmentRevenue = @($Period.Core, $Period.Payments, $Period.Markets)
        $SegmentTrend = @($Period.TrendCore, $Period.TrendPayments, $Period.TrendMarkets)
        $TotalRevenue = $Period.Core + $Period.Payments + $Period.Markets + $Period.Other
        $CycleNow = !$DisableCycle -and ($Year -eq $Cycle.Year)

        $SegmentCosts = @()
        $SegmentCapital = @()
        $SegmentRegularDA = @()
        $SegmentContractAdd = @()
        $SegmentContractDA = @()
        $SegmentDetails = @()
        for ($j = 0; $j -lt 3; $j++) {
            $Sales = $SegmentRevenue[$j]
            $BudgetSales = $SegmentTrend[$j]
            $Start = $CashCostStart[$j]
            $End = $CashCostMature[$j]
            $Direct = $Sales * (Get-Interpolated $Start[0] $End[0] $Maturity)
            $Personnel = (0.55 * $Sales + 0.45 * $BudgetSales) * ((Get-Interpolated $Start[1] $End[1] $Maturity) + 0.55 * $Case.CostPremium[$j] * $BreakProgress)
            $Infrastructure = (0.32 * $Sales + 0.68 * $BudgetSales) * ((Get-Interpolated $Start[2] $End[2] $Maturity) + 0.30 * $Case.CostPremium[$j] * $BreakProgress)
            $Shared = $BudgetSales * ((Get-Interpolated $Start[3] $End[3] $Maturity) + 0.15 * $Case.CostPremium[$j] * $BreakProgress)
            $CycleCost = 0.0
            if ($CycleNow) { $CycleCost = $BudgetSales * $OperatingCostShock[$j] }
            $SegmentCosts += $Direct + $Personnel + $Infrastructure + $Shared + $CycleCost
            $SegmentCapital += $Sales * ((Get-Interpolated $CapexStart[$j] $CapexMature[$j] $Maturity) + $Case.CapitalPremium[$j] * $BreakProgress)
            $SegmentRegularDA += $Sales * (Get-Interpolated $RegularAmortStart[$j] $RegularAmortMature[$j] $Maturity)
            $SegmentContractDA += $Sales * (Get-Interpolated $ContractAmortStart[$j] $ContractAmortMature[$j] $Maturity)
            $SegmentContractAdd += $Sales * (Get-Interpolated $ContractAddStart[$j] $ContractAddMature[$j] $Maturity)
            $SegmentDetails += [pscustomobject]@{ Direct = $Direct; Personnel = $Personnel; Infra = $Infrastructure; Shared = $Shared; CycleCost = $CycleCost }
        }
        $CycleAveraging = [math]::Max(0.0, ($Year - 7) / 3.0) * $StableCycleCost
        $CorporateCost = (Get-Interpolated $CorporateGrossCostStart ($TotalRevenue * ($CorporateMarginMature + $Case.CorporatePremium)) $Maturity) + $TotalRevenue * $CycleAveraging
        $CorporateCapital = $CorporateCapex * [math]::Pow(1.025, $Index)
        $CorporateDA = $CorporateAmortization * [math]::Pow(1.025, $Index)
        $OrdinaryOperatingCost = ($SegmentCosts | Measure-Object -Sum).Sum + $CorporateCost
        $Integration = $Case.Integration[$Index]
        $AdjustedEBITDA = $TotalRevenue - $OrdinaryOperatingCost
        $Capex = ($SegmentCapital | Measure-Object -Sum).Sum + $CorporateCapital
        $RegularDA = ($SegmentRegularDA | Measure-Object -Sum).Sum + $CorporateDA
        $ContractDA = ($SegmentContractDA | Measure-Object -Sum).Sum
        $ContractAdd = ($SegmentContractAdd | Measure-Object -Sum).Sum + $CorporateReinvestment
        $PurchaseDA = [math]::Min([math]::Max(0.0, $Acquired), $Model.PurchaseAmortization[$Index])
        $DA = $RegularDA + $PurchaseDA + $ContractDA
        $EBIT = $AdjustedEBITDA - $Integration - $DA

        $ARDays = Get-Interpolated 69 66 $Maturity
        switch ($Case.ID) {
            'B' { $ARDays -= 1.5 * $Maturity }
            'C' { $ARDays += 6.0 * $BreakProgress }
            'D' { $ARDays += 2.0 * $BreakProgress }
            'E' { $ARDays += 3.0 * $BreakProgress }
        }
        if ($CycleNow) { $ARDays += 3 }
        $Receivables = $TotalRevenue * $ARDays / 365
        $Prepaids = $TotalRevenue * $Model.ModelCurrentPrepaids / $FY26Total
        $Payables = $TotalRevenue * $Model.ModelOperatingAccruals / $FY26Total
        $Deferred = $TotalRevenue * ($Model.CurrentDeferredRevenue / $FY26Total + 0.006 * $Maturity)
        $SettlementNet = $TotalRevenue * $OpeningSettlementNet / $FY26Total
        $OperatingCash = $TotalRevenue * $Model.CurrentCashMinimum / $FY26Total

        if ($null -ne $Peak -and $Year -ge $Peak.Year) {
            $Factor = $TotalRevenue / $Peak.Revenue
            $Capex = $Peak.Capex * $Factor
            $DA = $Peak.DA * $Factor
            $ContractDA = $Peak.ContractDA * $Factor
            $PurchaseDA = [math]::Min([math]::Max(0.0, $Acquired), $Peak.PurchaseDA * $Factor)
            $RegularDA = $DA - $ContractDA - $PurchaseDA
            $EBIT = $Peak.EBIT * $Factor
            $AdjustedEBITDA = $EBIT + $DA + $Integration
            $Receivables = $Peak.Receivables * $Factor
            $Prepaids = $Peak.Prepaids * $Factor
            $Payables = $Peak.Payables * $Factor
            $Deferred = $Peak.Deferred * $Factor
            $SettlementNet = $Peak.SettlementNet * $Factor
            $OperatingCash = $Peak.OperatingCash * $Factor
        }

        $ClosingWC = $OperatingCash + $Receivables + $Prepaids + $SettlementNet - $Payables - $Deferred
        $WCInvestment = $ClosingWC - $WorkingCapital
        $NetInvestment = $Capex - $DA + $WCInvestment + $ContractAdd
        $Interest = $Debt * $Case.Rates[$Index]
        $Pretax = $EBIT - $Interest
        $NormalizedTax = [math]::Max(0, $Pretax * $Model.TaxRate)
        $FiniteBenefit = [math]::Min($NormalizedTax, $Model.AnnualFiniteTaxShield + $Model.NOLBenefits[$Index])
        $Tax = $NormalizedTax - $FiniteBenefit
        $NetIncome = $Pretax - $Tax - $Model.MinorityEarnings

        $PlannedBorrowing = $LeverageShare * $NetInvestment
        $Capacity = $Case.DebtCap[$Index] * $AdjustedEBITDA + 600
        $Borrowing = [math]::Min($PlannedBorrowing, $Capacity - $Debt)
        if ($NoBorrow) { $Borrowing = [math]::Min($Borrowing, 0.0) }
        $OwnerCashFlow = $NetIncome - $NetInvestment + $Borrowing
        $OpeningDebt = $Debt
        $Debt += $Borrowing

        $WorkingCapital = $ClosingWC
        $CorePlant += $Capex - $RegularDA
        $Acquired -= $PurchaseDA
        $Contracts += $ContractAdd - $ContractDA
        $InvestedCapital = $Model.Goodwill + $CorePlant + $Acquired + $Contracts + $OtherOperatingNet + $WorkingCapital
        $OperatingEquity += $NetIncome - $OwnerCashFlow
        $BalanceCheck = $InvestedCapital - $Debt - $OperatingEquity
        if ([math]::Abs($BalanceCheck) -gt 0.001) {
            throw ('Operating balance sheet out of balance in {0} year {1}: {2}' -f $Case.ID,$Year,$BalanceCheck)
        }
        $Discounted = $OwnerCashFlow / [math]::Pow(1 + $DiscountRate, $Year)
        $PV += $Discounted
        $Results += [pscustomobject]@{
            ID=$Case.ID; Year=$Year; PeriodEnd=$Model.ValuationDate.AddYears($Year).ToString('yyyy-MM-dd')
            CoreRevenue=$Period.Core; PaymentsRevenue=$Period.Payments; MarketsRevenue=$Period.Markets; OtherRevenue=$Period.Other; Revenue=$TotalRevenue
            CoreRecurring=$Period.Components.CoreRecurring; CoreNonrec=$Period.Components.CoreNon
            PayAccount=$Period.Components.PayAccount; PayTxn=$Period.Components.PayTxn; PayServices=$Period.Components.PayService; PayNonrec=$Period.Components.PayNon
            MarketsRecurring=$Period.Components.MarketRecurring; MarketsNonrec=$Period.Components.MarketNon
            CoreCosts=$SegmentCosts[0]; PaymentsCosts=$SegmentCosts[1]; MarketsCosts=$SegmentCosts[2]; CorporateCosts=$CorporateCost
            CoreDirect=$SegmentDetails[0].Direct; CorePersonnel=$SegmentDetails[0].Personnel; CoreInfra=$SegmentDetails[0].Infra; CoreShared=$SegmentDetails[0].Shared; CoreCycleCost=$SegmentDetails[0].CycleCost
            PayDirect=$SegmentDetails[1].Direct; PayPersonnel=$SegmentDetails[1].Personnel; PayInfra=$SegmentDetails[1].Infra; PayShared=$SegmentDetails[1].Shared; PayCycleCost=$SegmentDetails[1].CycleCost
            MarketDirect=$SegmentDetails[2].Direct; MarketPersonnel=$SegmentDetails[2].Personnel; MarketInfra=$SegmentDetails[2].Infra; MarketShared=$SegmentDetails[2].Shared; MarketCycleCost=$SegmentDetails[2].CycleCost
            Integration=$Integration; SBCInOperatingCost=($TotalRevenue * 0.0145); AdjustedEBITDA=$AdjustedEBITDA; EBIT=$EBIT; Margin=($EBIT/$TotalRevenue)
            Interest=$Interest; Pretax=$Pretax; CashTax=$Tax; FiniteTaxBenefit=$FiniteBenefit; NetIncome=$NetIncome
            CoreCapex=$SegmentCapital[0]; PaymentsCapex=$SegmentCapital[1]; MarketsCapex=$SegmentCapital[2]; CorporateCapex=$CorporateCapital
            Capex=$Capex; RegularDA=$RegularDA; ContractDA=$ContractDA; PurchaseDA=$PurchaseDA; DA=$DA
            WorkingCapitalInvestment=$WCInvestment; OtherReinvestment=$ContractAdd; NetInvestment=$NetInvestment
            DebtOpening=$OpeningDebt; NetBorrowing=$Borrowing; Debt=$Debt; DebtCapacity=$Capacity
            OwnerCashFlow=$OwnerCashFlow; PVCashFlow=$Discounted
            OperatingCash=$OperatingCash; Receivables=$Receivables; Prepaids=$Prepaids; SettlementNet=$SettlementNet; Payables=$Payables; Deferred=$Deferred
            WorkingCapital=$WorkingCapital; NetCorePlant=$CorePlant; AcquiredIntangibles=$Acquired; DeferredContractCosts=$Contracts
            Goodwill=$Model.Goodwill; OtherOperatingNet=$OtherOperatingNet; InvestedCapital=$InvestedCapital; OperatingEquity=$OperatingEquity; BalanceCheck=$BalanceCheck
        }
    }

    $Last = $Results[-1]
    $Growth = $Model.StableGrowth
    $Return = $DiscountRate
    if ($Case.Durable) { $Return = $Model.DurableReturn }
    $TRevenue = $Last.Revenue * (1 + $Growth)
    $TEbit = $Last.EBIT * (1 + $Growth)
    $TNopat = $TEbit * (1 - $Model.TaxRate)
    $TInterest = $Last.Debt * $Case.Rates[-1]
    $TTax = [math]::Max(0, ($TEbit - $TInterest) * $Model.TaxRate)
    $TNetIncome = $TEbit - $TInterest - $TTax - $Model.MinorityEarnings * (1 + $Growth)
    $TInvestment = $Growth / $Return * $TNopat
    $TBorrowing = $LeverageShare * $TInvestment
    if ($NoBorrow) { $TBorrowing = 0.0 }
    $TOwnerCash = $TNetIncome - $TInvestment + $TBorrowing
    $TV = $TOwnerCash / ($DiscountRate - $Growth)
    $PVTV = $TV / [math]::Pow(1 + $DiscountRate, $Last.Year)
    $TaxAsset = Get-FutureTaxAsset $DiscountRate
    $RawEquity = $PV + $PVTV + $NonOperatingAtValuation + $TaxAsset
    [pscustomobject]@{
        ID=$Case.ID; Rows=$Results; Return=$Return; Growth=$Growth; StableRevenue=$TRevenue; StableEBIT=$TEbit; NOPAT=$TNopat
        TerminalInterest=$TInterest; TerminalTax=$TTax; TerminalNetIncome=$TNetIncome; TerminalInvestment=$TInvestment
        TerminalBorrowing=$TBorrowing; TerminalCash=$TOwnerCash; TV=$TV; PVTV=$PVTV; PVExplicit=$PV; TailTax=$TaxAsset
        RawEquity=$RawEquity; Value=([math]::Max(0.0,$RawEquity)/$Model.Shares)
    }
}

function Get-Recovery($DiscountRate) {
    $Enterprise = $Model.RecoveryEBITDA * $Model.RecoveryMultiple
    $Raw = $Enterprise + $Model.RecoveryAssetProceeds - $Model.RecoveryFaceDebt - $Model.RecoveryOtherClaims - $Model.RecoveryCosts
    $Unfloored = $Raw / [math]::Pow(1 + $DiscountRate,$Model.RecoveryYear)
    [pscustomobject]@{ ID='F'; Enterprise=$Enterprise; Raw=$Raw; Unfloored=$Unfloored; Value=([math]::Max(0,$Unfloored)/$Model.Shares) }
}

'R = {0:P4}; Treasury = {1:P2}; ERP = {2:P2}; shares = {3:F6}m; opening debt = {4:F3}m; L = {5:P6}' -f $Rate,$Model.Treasury,$Model.RiskPremium,$Model.Shares,$DebtAtValuation,$LeverageShare
'Latest IC {0:F0}; opening working capital {1:F0}; other net operating assets {2:F0}; Q4 revenue {3:F0}; estimated pre-cutoff cash used for debt {4:F3}; excess portfolio {5:F0}; acquisition claim {6:F0}; PV tax tail {7:F3}.' -f $FiledInvestedCapital,$OpeningWorkingCapital,$OtherOperatingNet,$FY26Q4Revenue,$StubCash,$Model.EquityPositions,$Model.AcquisitionClaim,(Get-FutureTaxAsset $Rate)

$Summary = @()
$AllRows = @()
$TerminalRows = @()
$Weighted = 0.0
foreach ($Case in $Cases) {
    $Base = Get-Valuation $Case $Rate
    $Peak = $Base.Rows | Sort-Object @{ Expression = 'Margin'; Descending = $true },Year | Select-Object -First 1
    $Minus = Get-Valuation $Case ($Rate - 0.01)
    $Plus = Get-Valuation $Case ($Rate + 0.01)
    $CashOnly = Get-Valuation $Case $Rate -NoBorrow
    $PeakRun = Get-Valuation $Case $Rate -Peak $Peak
    $CycleCounterfactual = Get-Valuation $Case $Rate -DisableCycle
    $Year5 = $Base.Rows[4].Revenue
    $Year10 = $Base.Rows[9].Revenue
    $LastGrowth = $Year10 / $Base.Rows[8].Revenue - 1
    if ([math]::Abs($Year5 / $Case.Target5 - 1) -gt 0.25 -or [math]::Abs($Year10 / $Case.Target10 - 1) -gt 0.25) {
        throw ('Research size comparison fails for ' + $Case.ID)
    }
    $Weighted += $Case.Probability * $Base.Value
    $Summary += [pscustomobject]@{
        ID=$Case.ID; Name=$Case.Name; Probability=$Case.Probability; Value=$Base.Value; Unfloored=$Base.RawEquity/$Model.Shares
        Minus100=$Minus.Value; Plus100=$Plus.Value; NoNewDebt=$CashOnly.Value; PeakMargin=$PeakRun.Value; PeakYear=$Peak.Year
        Year1=$Base.Rows[0].Revenue; Year5=$Year5; Year10=$Year10; Size5Gap=($Year5/$Case.Target5-1); Size10Gap=($Year10/$Case.Target10-1)
        Year10Growth=$LastGrowth; MarginYear10=$Base.Rows[9].Margin; RecessionMarginImpact=($Base.Rows[2].Margin-$CycleCounterfactual.Rows[2].Margin); Return=$Base.Return
    }
    $AllRows += $Base.Rows
    $TerminalRows += $Base | Select-Object -Property * -ExcludeProperty Rows
}
$Recovery = Get-Recovery $Rate
$Summary += [pscustomobject]@{
    ID='F'; Name='Credit Restructuring'; Probability=0.02; Value=$Recovery.Value; Unfloored=$Recovery.Unfloored/$Model.Shares
    Minus100=(Get-Recovery ($Rate-0.01)).Value; Plus100=(Get-Recovery ($Rate+0.01)).Value
    NoNewDebt=$Recovery.Value; PeakMargin=$Recovery.Value
}
$Weighted += 0.02 * $Recovery.Value
if ([math]::Abs(($Summary | Measure-Object -Sum -Property Probability).Sum - 1) -gt 0.000001) {
    throw 'Outcome probabilities do not sum to one.'
}
$Summary | Format-Table ID,Probability,Value,Unfloored,Minus100,Plus100,NoNewDebt,PeakMargin,PeakYear -AutoSize
$Summary | Format-Table ID,Year1,Year5,Year10,Size5Gap,Size10Gap,Year10Growth,MarginYear10,RecessionMarginImpact,Return -AutoSize
$TerminalRows | Format-Table ID,StableRevenue,StableEBIT,NOPAT,TerminalNetIncome,TerminalInvestment,TerminalBorrowing,TerminalCash,PVExplicit,PVTV,TailTax,RawEquity -AutoSize
$Recovery | Format-List
'Probability-weighted value per share = {0:F4}' -f $Weighted
if ($WriteSchedules) {
    $AllRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-annual.csv')
    $Summary | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-outcomes.csv')
    $TerminalRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-terminal.csv')
}
