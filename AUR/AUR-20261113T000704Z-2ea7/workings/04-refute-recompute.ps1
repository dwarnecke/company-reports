$ErrorActionPreference = 'Stop'

# Aurora Innovation (AUR) refute-stage independent reconstruction.
# All monetary inputs and outputs are USD millions unless stated otherwise.
# This script re-enters the filed/model inputs and does not call 03-model-dcf.ps1.

$KnownTest = [decimal]1.25 + [decimal]2.75
if ($KnownTest -ne [decimal]4.00) { throw 'Decimal arithmetic test failed.' }

# Trailing-twelve-month reconstruction from FY2025, 9M2026 and 9M2025.
$Baseline = [ordered]@{
    Revenue = [decimal[]]@(3,6,2)
    NetIncome = [decimal[]]@(-816,-727,-610)
    OperatingIncome = [decimal[]]@(-901,-767,-663)
    DepreciationAmortization = [decimal[]]@(30,18,17)
    CapitalExpenditures = [decimal[]]@(31,92,23)
    WorkingCapitalInvestment = [decimal[]]@(-58,0,-40)
    StockCompensation = [decimal[]]@(188,160,140)
    CostOfRevenue = [decimal[]]@(17,21,11)
    DerivativeGain = [decimal[]]@(29,-4,12)
}

function Get-Ttm {
    param([decimal[]]$Values)
    return $Values[0] + $Values[1] - $Values[2]
}

$Ttm = [ordered]@{}
foreach ($line in $Baseline.Keys) { $Ttm[$line] = Get-Ttm -Values $Baseline[$line] }
$TtmOwnerCash = $Ttm.NetIncome + $Ttm.DepreciationAmortization - $Ttm.CapitalExpenditures - $Ttm.WorkingCapitalInvestment
$TtmNormalizedNetIncome = $Ttm.NetIncome - $Ttm.DerivativeGain
$TtmNormalizedOwnerCash = $TtmNormalizedNetIncome + $Ttm.DepreciationAmortization - $Ttm.CapitalExpenditures - $Ttm.WorkingCapitalInvestment

# Common valuation inputs.
$Treasury10Y = [decimal]0.0510
$ImpliedERP = [decimal]0.0441
$Hurdle = $Treasury10Y + $ImpliedERP
$TerminalGrowth = [decimal]0.0350
$TaxRate = [decimal]0.25
$NolOffsetLimit = [decimal]0.80
$OpeningNol = [decimal]2688
$Shares = [decimal]2211.447857
$ReportedExcessAssets = [decimal]234
$OpeningBookEquity = [decimal]1796
$OpeningDebt = [decimal]0
$OpeningInvestedCapital = $OpeningBookEquity - $ReportedExcessAssets
$Leverage = $OpeningDebt / $OpeningInvestedCapital
$OpeningNwc = [decimal]-73
$OperatingLiquidity = [decimal]800
$OpeningProductiveAssets = $OpeningInvestedCapital - $OperatingLiquidity - $OpeningNwc
$TaaSRevenuePerTruck = [decimal]0.4000
$DaaSRevenuePerTruck = [decimal]0.2125

# September 30 liquidity rolled to the November 12 valuation date using the
# company's Q4 cash-use guide and an even-spend timing judgment.
$Q4CashUseGuide = [decimal]250
$Q4Days = [decimal]92
$DaysElapsedThroughValuationDate = [decimal]43
$EstimatedPreValuationCashUse = $Q4CashUseGuide * $DaysElapsedThroughValuationDate / $Q4Days
$CorrectedExcessAssets = $ReportedExcessAssets - $EstimatedPreValuationCashUse

$Probabilities = [ordered]@{
    O1 = [decimal]0.22
    O2 = [decimal]0.36
    O3 = [decimal]0.27
    O4 = [decimal]0.15
}
$RevisedProbabilities = [ordered]@{
    O1 = [decimal]0.20
    O2 = [decimal]0.33
    O3 = [decimal]0.25
    O4 = [decimal]0.22
}

function Get-DiscountFactor {
    param([int]$Period)
    $factor = [decimal]1
    for ($i = 1; $i -le $Period; $i++) { $factor = $factor * ([decimal]1 + $Hurdle) }
    return [decimal]1 / $factor
}

function Get-Tax {
    param([decimal]$PretaxIncome, [decimal]$Nol)
    if ($PretaxIncome -le 0) {
        return [pscustomobject]@{ Tax = [decimal]0; EndingNol = $Nol - $PretaxIncome; Used = [decimal]0 }
    }
    $MaximumUse = $PretaxIncome * $NolOffsetLimit
    $Used = if ($Nol -lt $MaximumUse) { $Nol } else { $MaximumUse }
    $Tax = ($PretaxIncome - $Used) * $TaxRate
    return [pscustomobject]@{ Tax = $Tax; EndingNol = $Nol - $Used; Used = $Used }
}

function New-IndependentOperatingCase {
    param(
        [string]$Id,
        [decimal[]]$TaaS,
        [decimal[]]$DaaS,
        [decimal[]]$GrossMargin,
        [decimal[]]$RAndD,
        [decimal[]]$SgAndA,
        [decimal[]]$DA,
        [decimal[]]$Capex,
        [decimal[]]$Nwc
    )

    $Rows = @()
    $Nol = $OpeningNol
    $PriorNwc = $OpeningNwc
    $ProductiveAssets = $OpeningProductiveAssets
    $PvForecast = [decimal]0
    $Funding = [decimal]0
    $MaximumBalanceDifference = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $Revenue = $TaaS[$i] * $TaaSRevenuePerTruck + $DaaS[$i] * $DaaSRevenuePerTruck
        $GrossProfit = $Revenue * $GrossMargin[$i]
        $OperatingIncome = $GrossProfit - $RAndD[$i] - $SgAndA[$i]
        $TaxResult = Get-Tax -PretaxIncome $OperatingIncome -Nol $Nol
        $NetIncome = $OperatingIncome - $TaxResult.Tax
        $WcInvestment = $Nwc[$i] - $PriorNwc
        $NetInvestment = $Capex[$i] - $DA[$i] + $WcInvestment
        $NetBorrowing = $Leverage * $NetInvestment
        $OwnerCash = $NetIncome + $DA[$i] - $Capex[$i] - $WcInvestment + $NetBorrowing
        $ProductiveAssets += $Capex[$i] - $DA[$i]
        $InvestedCapital = $OperatingLiquidity + $Nwc[$i] + $ProductiveAssets
        $ExpectedInvestedCapital = $OpeningInvestedCapital
        for ($j = 0; $j -le $i; $j++) {
            if ($j -eq 0) { $PriorCheckNwc = $OpeningNwc } else { $PriorCheckNwc = $Nwc[$j-1] }
            $ExpectedInvestedCapital += $Capex[$j] - $DA[$j] + ($Nwc[$j] - $PriorCheckNwc)
        }
        $BalanceDifference = $InvestedCapital - $ExpectedInvestedCapital
        if ($BalanceDifference -lt 0) { $BalanceDifference = -$BalanceDifference }
        if ($BalanceDifference -gt $MaximumBalanceDifference) { $MaximumBalanceDifference = $BalanceDifference }
        $PvOwnerCash = $OwnerCash * (Get-DiscountFactor -Period ($i + 1))
        $PvForecast += $PvOwnerCash
        if ($OwnerCash -lt 0) { $Funding += -$OwnerCash }
        $Rows += [pscustomobject]@{
            Period = $i + 1; Revenue = $Revenue; GrossMargin = $GrossMargin[$i]; OperatingIncome = $OperatingIncome
            Tax = $TaxResult.Tax; NetIncome = $NetIncome; EndingNol = $TaxResult.EndingNol
            DA = $DA[$i]; Capex = $Capex[$i]; Nwc = $Nwc[$i]; WcInvestment = $WcInvestment
            NetInvestment = $NetInvestment; OwnerCash = $OwnerCash; InvestedCapital = $InvestedCapital
            PvOwnerCash = $PvOwnerCash
        }
        $Nol = $TaxResult.EndingNol
        $PriorNwc = $Nwc[$i]
    }

    $P10 = $Rows[9]
    $TerminalRevenue = $P10.Revenue * ([decimal]1 + $TerminalGrowth)
    $TerminalOperatingIncome = $TerminalRevenue * ($GrossMargin[9] - $RAndD[9] / $P10.Revenue - $SgAndA[9] / $P10.Revenue)
    $TerminalNormalizedTax = if ($TerminalOperatingIncome -gt 0) { $TerminalOperatingIncome * $TaxRate } else { [decimal]0 }
    $TerminalNormalizedNetIncome = $TerminalOperatingIncome - $TerminalNormalizedTax
    $TerminalDA = $TerminalRevenue * ($DA[9] / $P10.Revenue)
    $TerminalCapex = $TerminalRevenue * ($Capex[9] / $P10.Revenue)
    $TerminalNwc = $TerminalRevenue * ($Nwc[9] / $P10.Revenue)
    $TerminalWcInvestment = $TerminalNwc - $P10.Nwc
    $TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWcInvestment
    $TerminalOwnerCash = $TerminalNormalizedNetIncome + $TerminalDA - $TerminalCapex - $TerminalWcInvestment
    $TerminalValueAtP10 = $TerminalOwnerCash / ($Hurdle - $TerminalGrowth)
    $PvTerminal = $TerminalValueAtP10 * (Get-DiscountFactor -Period 10)

    # The original terminal value is a full-tax perpetuity. Add the finite,
    # explicitly modeled NOL tax savings in periods 11 onward until depletion.
    $TaxShieldPv = [decimal]0
    $TerminalNol = $P10.EndingNol
    $FutureOperatingIncome = $TerminalOperatingIncome
    $TaxShieldYears = 0
    for ($period = 11; $period -le 500 -and $TerminalNol -gt 0; $period++) {
        $NormalTax = if ($FutureOperatingIncome -gt 0) { $FutureOperatingIncome * $TaxRate } else { [decimal]0 }
        $ActualTaxResult = Get-Tax -PretaxIncome $FutureOperatingIncome -Nol $TerminalNol
        $TaxSaving = $NormalTax - $ActualTaxResult.Tax
        $TaxShieldPv += $TaxSaving * (Get-DiscountFactor -Period $period)
        $TerminalNol = $ActualTaxResult.EndingNol
        $FutureOperatingIncome *= ([decimal]1 + $TerminalGrowth)
        $TaxShieldYears++
    }
    if ($TerminalNol -gt 0) { throw "$Id NOL shield did not run off within 500 years." }

    $OriginalUnfloored = ($PvForecast + $PvTerminal + $ReportedExcessAssets) / $Shares
    $OriginalValue = if ($OriginalUnfloored -lt 0) { [decimal]0 } else { $OriginalUnfloored }
    $CorrectedUnfloored = ($PvForecast + $PvTerminal + $TaxShieldPv + $CorrectedExcessAssets) / $Shares
    $CorrectedValue = if ($CorrectedUnfloored -lt 0) { [decimal]0 } else { $CorrectedUnfloored }
    $NolEffectBeforeFloor = $TaxShieldPv / $Shares
    $CashTimingEffectBeforeFloor = ($CorrectedExcessAssets - $ReportedExcessAssets) / $Shares

    $ReinvestmentRate = if ($TerminalNormalizedNetIncome -eq 0) { [decimal]0 } else { $TerminalNetInvestment / $TerminalNormalizedNetIncome }
    $ImpliedRonic = if ($ReinvestmentRate -eq 0) { [decimal]0 } else { $TerminalGrowth / $ReinvestmentRate }

    # Standalone, unapplied sensitivity: require reinvestment equal to g/r of
    # terminal NOPAT, with forecast cash flow and finite NOL shield unchanged.
    $HurdleReinvestment = if ($TerminalNormalizedNetIncome -gt 0) { $TerminalNormalizedNetIncome * $TerminalGrowth / $Hurdle } else { $TerminalNetInvestment }
    $HurdleReturnTerminalOwnerCash = $TerminalNormalizedNetIncome - $HurdleReinvestment
    $HurdleReturnTerminalValue = $HurdleReturnTerminalOwnerCash / ($Hurdle - $TerminalGrowth)
    $HurdleReturnPvTerminal = $HurdleReturnTerminalValue * (Get-DiscountFactor -Period 10)
    $HurdleReturnUnfloored = ($PvForecast + $HurdleReturnPvTerminal + $TaxShieldPv + $CorrectedExcessAssets) / $Shares
    $HurdleReturnValue = if ($HurdleReturnUnfloored -lt 0) { [decimal]0 } else { $HurdleReturnUnfloored }

    # Independent reconstruction of the model's stated pre-fade sensitivity:
    # periods 8-10 retain period-7 growth and operating/capital ratios.
    $PreFadePvForecast = [decimal]0
    for ($i = 0; $i -lt 7; $i++) { $PreFadePvForecast += $Rows[$i].PvOwnerCash }
    $Anchor = $Rows[6]
    $PreFadeGrowth = $Anchor.Revenue / $Rows[5].Revenue - [decimal]1
    $PreFadeGrossMargin = $GrossMargin[6]
    $PreFadeRndRatio = $RAndD[6] / $Anchor.Revenue
    $PreFadeSgaRatio = $SgAndA[6] / $Anchor.Revenue
    $PreFadeDaRatio = $DA[6] / $Anchor.Revenue
    $PreFadeCapexRatio = $Capex[6] / $Anchor.Revenue
    $PreFadeNwcRatio = $Nwc[6] / $Anchor.Revenue
    $PreFadeNol = $Anchor.EndingNol
    $PreFadePriorRevenue = $Anchor.Revenue
    $PreFadePriorNwc = $Anchor.Nwc
    $PreFadeP10 = $null
    for ($period = 8; $period -le 10; $period++) {
        $PreFadeRevenue = $PreFadePriorRevenue * ([decimal]1 + $PreFadeGrowth)
        $PreFadeOperatingIncome = $PreFadeRevenue * ($PreFadeGrossMargin - $PreFadeRndRatio - $PreFadeSgaRatio)
        $PreFadeTax = Get-Tax -PretaxIncome $PreFadeOperatingIncome -Nol $PreFadeNol
        $PreFadeNetIncome = $PreFadeOperatingIncome - $PreFadeTax.Tax
        $PreFadeDa = $PreFadeRevenue * $PreFadeDaRatio
        $PreFadeCapex = $PreFadeRevenue * $PreFadeCapexRatio
        $PreFadeNwc = $PreFadeRevenue * $PreFadeNwcRatio
        $PreFadeWcInvestment = $PreFadeNwc - $PreFadePriorNwc
        $PreFadeOwnerCash = $PreFadeNetIncome + $PreFadeDa - $PreFadeCapex - $PreFadeWcInvestment
        $PreFadePvForecast += $PreFadeOwnerCash * (Get-DiscountFactor -Period $period)
        $PreFadeP10 = [pscustomobject]@{ Revenue=$PreFadeRevenue; Nwc=$PreFadeNwc }
        $PreFadeNol = $PreFadeTax.EndingNol
        $PreFadePriorRevenue = $PreFadeRevenue
        $PreFadePriorNwc = $PreFadeNwc
    }
    $PreFadeTerminalRevenue = $PreFadeP10.Revenue * ([decimal]1 + $TerminalGrowth)
    $PreFadeTerminalOperatingIncome = $PreFadeTerminalRevenue * ($PreFadeGrossMargin - $PreFadeRndRatio - $PreFadeSgaRatio)
    $PreFadeTerminalNetIncome = if ($PreFadeTerminalOperatingIncome -gt 0) { $PreFadeTerminalOperatingIncome * ([decimal]1 - $TaxRate) } else { $PreFadeTerminalOperatingIncome }
    $PreFadeTerminalDa = $PreFadeTerminalRevenue * $PreFadeDaRatio
    $PreFadeTerminalCapex = $PreFadeTerminalRevenue * $PreFadeCapexRatio
    $PreFadeTerminalNwc = $PreFadeTerminalRevenue * $PreFadeNwcRatio
    $PreFadeTerminalWcInvestment = $PreFadeTerminalNwc - $PreFadeP10.Nwc
    $PreFadeTerminalOwnerCash = $PreFadeTerminalNetIncome + $PreFadeTerminalDa - $PreFadeTerminalCapex - $PreFadeTerminalWcInvestment
    $PreFadePvTerminal = ($PreFadeTerminalOwnerCash / ($Hurdle - $TerminalGrowth)) * (Get-DiscountFactor -Period 10)
    $PreFadeUnfloored = ($PreFadePvForecast + $PreFadePvTerminal + $ReportedExcessAssets) / $Shares
    $PreFadeValue = if ($PreFadeUnfloored -lt 0) { [decimal]0 } else { $PreFadeUnfloored }

    return [pscustomobject]@{
        Id = $Id; Rows = $Rows; PvForecast = $PvForecast; TerminalOwnerCash = $TerminalOwnerCash
        PvTerminal = $PvTerminal; EndingNolP10 = $P10.EndingNol; TaxShieldPv = $TaxShieldPv
        TaxShieldYears = $TaxShieldYears; OriginalUnfloored = $OriginalUnfloored
        OriginalValue = $OriginalValue; CorrectedUnfloored = $CorrectedUnfloored
        CorrectedValue = $CorrectedValue; NolEffectBeforeFloor = $NolEffectBeforeFloor
        CashTimingEffectBeforeFloor = $CashTimingEffectBeforeFloor; Funding = $Funding
        MaximumBalanceDifference = $MaximumBalanceDifference; TerminalNetInvestment = $TerminalNetInvestment
        ReinvestmentRate = $ReinvestmentRate; ImpliedRonic = $ImpliedRonic
        HurdleReturnValue = $HurdleReturnValue; HurdleReturnEffect = $HurdleReturnValue - $CorrectedValue
        PreFadeValue = $PreFadeValue; PreFadeUnfloored = $PreFadeUnfloored
    }
}

$O1 = New-IndependentOperatingCase -Id 'O1' `
    -TaaS ([decimal[]]@(300,450,500,500,500,500,500,500,500,500)) `
    -DaaS ([decimal[]]@(282,1506,4706,22588,27294,31506,35106,37915,40325,42391)) `
    -GrossMargin ([decimal[]]@(0.05,0.20,0.40,0.60,0.59,0.58,0.57,0.56,0.55,0.54)) `
    -RAndD ([decimal[]]@(650,620,650,714.2857142857142857,800,880,950,1000,1050,1100)) `
    -SgAndA ([decimal[]]@(190,210,260,350,420,470,520,580,630,680)) `
    -DA ([decimal[]]@(40,55,70,85,75,65,60,60,65,70)) `
    -Capex ([decimal[]]@(120,140,120,50,55,60,65,70,75,85)) `
    -Nwc ([decimal[]]@(-50,-20,24,100,120,138,153.2,165.46,175.38,184.16))

$O2 = New-IndependentOperatingCase -Id 'O2' `
    -TaaS ([decimal[]]@(250,450,500,500,500,500,500,500,500,500)) `
    -DaaS ([decimal[]]@(141,565,2118,6000,8471,10824,12941,14588,15671,16501)) `
    -GrossMargin ([decimal[]]@(-0.10,0.00,0.10,0.25,0.30,0.33,0.35,0.36,0.37,0.38)) `
    -RAndD ([decimal[]]@(670,640,610,560,530,510,490,470,450,430)) `
    -SgAndA ([decimal[]]@(200,215,240,270,300,320,330,330,325,320)) `
    -DA ([decimal[]]@(38,55,75,95,105,110,110,105,95,95)) `
    -Capex ([decimal[]]@(130,150,160,150,140,130,120,120,125,130)) `
    -Nwc ([decimal[]]@(-50,-15,13,59,100,125,147.5,165,176.5,185.325))

$O3 = New-IndependentOperatingCase -Id 'O3' `
    -TaaS ([decimal[]]@(100,200,350,500,500,500,500,500,500,500)) `
    -DaaS ([decimal[]]@(24,47,94,500,847,1129,1365,1529,1653,1757)) `
    -GrossMargin ([decimal[]]@(-0.50,-0.20,0.00,0.15,0.22,0.27,0.30,0.32,0.33,0.34)) `
    -RAndD ([decimal[]]@(650,500,400,300,230,190,160,140,125,115)) `
    -SgAndA ([decimal[]]@(180,160,145,125,105,90,80,72,68,65)) `
    -DA ([decimal[]]@(32,35,38,42,42,40,38,36,34,32)) `
    -Capex ([decimal[]]@(60,55,50,45,45,44,43,42,41,40)) `
    -Nwc ([decimal[]]@(-60,-45,-20,15.3125,19,22,24.5,26.25,27.5625,28.665))

function New-IndependentExitCase {
    $Revenue = [decimal[]]@(20,10)
    $GrossMargin = [decimal[]]@(-0.75,-1.00)
    $RAndD = [decimal[]]@(600,300)
    $SgAndA = [decimal[]]@(180,120)
    $DA = [decimal[]]@(28,20)
    $Capex = [decimal[]]@(30,10)
    $Nwc = [decimal[]]@(-60,0)
    $PriorNwc = $OpeningNwc
    $PvForecast = [decimal]0
    $Funding = [decimal]0
    for ($i = 0; $i -lt 2; $i++) {
        $OperatingIncome = $Revenue[$i] * $GrossMargin[$i] - $RAndD[$i] - $SgAndA[$i]
        $WcInvestment = $Nwc[$i] - $PriorNwc
        $OwnerCash = $OperatingIncome + $DA[$i] - $Capex[$i] - $WcInvestment
        $PvForecast += $OwnerCash * (Get-DiscountFactor -Period ($i + 1))
        if ($OwnerCash -lt 0) { $Funding += -$OwnerCash }
        $PriorNwc = $Nwc[$i]
    }
    $CommonRecovery = [decimal]61.7 + [decimal]87.2 + [decimal]17 - [decimal]100
    $PvRecovery = $CommonRecovery * (Get-DiscountFactor -Period 2)
    $OriginalUnfloored = ($PvForecast + $PvRecovery + $ReportedExcessAssets) / $Shares
    $CorrectedUnfloored = ($PvForecast + $PvRecovery + $CorrectedExcessAssets) / $Shares
    return [pscustomobject]@{
        Id = 'O4'; PvForecast = $PvForecast; PvRecovery = $PvRecovery
        OriginalUnfloored = $OriginalUnfloored; OriginalValue = $(if ($OriginalUnfloored -lt 0) { [decimal]0 } else { $OriginalUnfloored })
        CorrectedUnfloored = $CorrectedUnfloored; CorrectedValue = $(if ($CorrectedUnfloored -lt 0) { [decimal]0 } else { $CorrectedUnfloored })
        Funding = $Funding; CashTimingEffectBeforeFloor = ($CorrectedExcessAssets - $ReportedExcessAssets) / $Shares
        P1Revenue = $Revenue[0]; P1GrossMargin = $GrossMargin[0]; P1Capex = $Capex[0]; P1DA = $DA[0]
    }
}

$O4 = New-IndependentExitCase
$Outcomes = @($O1,$O2,$O3,$O4)

$ProbabilitySum = [decimal]0
$OriginalWeighted = [decimal]0
$CorrectedWeighted = [decimal]0
$NolWeightedEffect = [decimal]0
$CashWeightedEffect = [decimal]0
$HurdleReturnWeightedEffect = [decimal]0
foreach ($Outcome in $Outcomes) {
    $Probability = $Probabilities[$Outcome.Id]
    $ProbabilitySum += $Probability
    $OriginalWeighted += $Probability * $Outcome.OriginalValue
    $CorrectedWeighted += $Probability * $Outcome.CorrectedValue
    $CashFloorEffect = $Outcome.CorrectedValue - $(if (($Outcome.CorrectedValue - $Outcome.CashTimingEffectBeforeFloor) -lt 0) { [decimal]0 } else { $Outcome.CorrectedValue - $Outcome.CashTimingEffectBeforeFloor })
    # For the ledger, the cash timing effect is computed against the original
    # value plus any tax correction, respecting the common-equity floor.
    $ValueBeforeCash = if ($Outcome.Id -eq 'O2') { $Outcome.OriginalValue + $Outcome.NolEffectBeforeFloor } else { $Outcome.OriginalValue }
    $ValueAfterCash = if (($ValueBeforeCash + $Outcome.CashTimingEffectBeforeFloor) -lt 0) { [decimal]0 } else { $ValueBeforeCash + $Outcome.CashTimingEffectBeforeFloor }
    $CashWeightedEffect += $Probability * ($ValueAfterCash - $ValueBeforeCash)
    if ($Outcome.Id -eq 'O2') { $NolWeightedEffect += $Probability * $Outcome.NolEffectBeforeFloor }
    if ($Outcome.Id -ne 'O4') { $HurdleReturnWeightedEffect += $Probability * $Outcome.HurdleReturnEffect }
}
if (($ProbabilitySum - [decimal]1) -gt [decimal]0.000000001) { throw 'Probability sum exceeds tolerance.' }

$MaximumCashTimingEffectPerShare = -$Q4CashUseGuide / $Shares
$MaximumCashTimingWeightedEffect = $MaximumCashTimingEffectPerShare * ($Probabilities.O1 + $Probabilities.O2)

$RevisedProbabilitySum = [decimal]0
$RevisedWeighted = [decimal]0
foreach ($Outcome in $Outcomes) {
    $RevisedProbabilitySum += $RevisedProbabilities[$Outcome.Id]
    $RevisedWeighted += $RevisedProbabilities[$Outcome.Id] * $Outcome.CorrectedValue
}
if (($RevisedProbabilitySum - [decimal]1) -gt [decimal]0.000000001) { throw 'Revised probability sum exceeds tolerance.' }
$ProbabilityFindingEffect = $RevisedWeighted - $CorrectedWeighted
$RevisedHurdleReturnWeightedEffect = $RevisedProbabilities.O1 * $O1.HurdleReturnEffect + $RevisedProbabilities.O2 * $O2.HurdleReturnEffect + $RevisedProbabilities.O3 * $O3.HurdleReturnEffect

# Standalone, unapplied denominator sensitivity: exclude all 77m options and
# 5m earnout shares. This is not a correction because the securities exist.
$ReducedShareCount = $Shares - [decimal]77 - [decimal]5
$ReducedShareO1 = $O1.CorrectedValue * $Shares / $ReducedShareCount
$ReducedShareO2 = $O2.CorrectedValue * $Shares / $ReducedShareCount
$ReducedShareO1Effect = $ReducedShareO1 - $O1.CorrectedValue
$ReducedShareO2Effect = $ReducedShareO2 - $O2.CorrectedValue
$ReducedShareWeightedEffect = $RevisedProbabilities.O1 * $ReducedShareO1Effect + $RevisedProbabilities.O2 * $ReducedShareO2Effect

$Period1RevenueGuidanceBenchmark = ([decimal]9 - [decimal]6) * [decimal]49 / [decimal]92 + [decimal]200 * [decimal]316 / [decimal]365
$Q3AnnualizedRevenue = [decimal]12
$Q3AnnualizedGrossMargin = [decimal]-5 / [decimal]3
$Q3AnnualizedCapex = [decimal]144
$Q3AnnualizedDA = [decimal]24

Write-Output "KNOWN_TEST=$KnownTest"
Write-Output "TTM Revenue=$($Ttm.Revenue) NI=$($Ttm.NetIncome) OI=$($Ttm.OperatingIncome) DA=$($Ttm.DepreciationAmortization) Capex=$($Ttm.CapitalExpenditures) WCInv=$($Ttm.WorkingCapitalInvestment) SBC=$($Ttm.StockCompensation) CostRev=$($Ttm.CostOfRevenue) DerivativeGain=$($Ttm.DerivativeGain) OCF=$TtmOwnerCash NormalizedNI=$TtmNormalizedNetIncome NormalizedOCF=$TtmNormalizedOwnerCash"
Write-Output "RATE Treasury=$Treasury10Y ERP=$ImpliedERP Hurdle=$Hurdle ProbabilitySum=$ProbabilitySum"
Write-Output "CASH ReportedExcess=$ReportedExcessAssets Guide=$Q4CashUseGuide ElapsedDays=$DaysElapsedThroughValuationDate QuarterDays=$Q4Days EstimatedPreValuationUse=$EstimatedPreValuationCashUse CorrectedExcess=$CorrectedExcessAssets EffectPerShare=$($O1.CashTimingEffectBeforeFloor) MaximumEffectPerShare=$MaximumCashTimingEffectPerShare"
foreach ($Outcome in $Outcomes) {
    if ($Outcome.Id -eq 'O4') {
        Write-Output "CASE $($Outcome.Id) PVForecast=$($Outcome.PvForecast) PVRecovery=$($Outcome.PvRecovery) Funding=$($Outcome.Funding) OriginalUnfloored=$($Outcome.OriginalUnfloored) Original=$($Outcome.OriginalValue) CorrectedUnfloored=$($Outcome.CorrectedUnfloored) Corrected=$($Outcome.CorrectedValue)"
    } else {
        Write-Output "CASE $($Outcome.Id) PVForecast=$($Outcome.PvForecast) PVTerminal=$($Outcome.PvTerminal) P10NOL=$($Outcome.EndingNolP10) NOLShieldPV=$($Outcome.TaxShieldPv) NOLYears=$($Outcome.TaxShieldYears) Funding=$($Outcome.Funding) BalanceDiff=$($Outcome.MaximumBalanceDifference) OriginalUnfloored=$($Outcome.OriginalUnfloored) Original=$($Outcome.OriginalValue) CorrectedUnfloored=$($Outcome.CorrectedUnfloored) Corrected=$($Outcome.CorrectedValue) ReinvRate=$($Outcome.ReinvestmentRate) RONIC=$($Outcome.ImpliedRonic) HurdleReturnValue=$($Outcome.HurdleReturnValue) HurdleReturnEffect=$($Outcome.HurdleReturnEffect) PreFade=$($Outcome.PreFadeValue) PreFadeUnfloored=$($Outcome.PreFadeUnfloored)"
    }
}
$P1Cases = @(
    [pscustomobject]@{Id='O1';Revenue=$O1.Rows[0].Revenue;GrossMargin=$O1.Rows[0].GrossMargin;Capex=$O1.Rows[0].Capex;DA=$O1.Rows[0].DA},
    [pscustomobject]@{Id='O2';Revenue=$O2.Rows[0].Revenue;GrossMargin=$O2.Rows[0].GrossMargin;Capex=$O2.Rows[0].Capex;DA=$O2.Rows[0].DA},
    [pscustomobject]@{Id='O3';Revenue=$O3.Rows[0].Revenue;GrossMargin=$O3.Rows[0].GrossMargin;Capex=$O3.Rows[0].Capex;DA=$O3.Rows[0].DA},
    [pscustomobject]@{Id='O4';Revenue=$O4.P1Revenue;GrossMargin=$O4.P1GrossMargin;Capex=$O4.P1Capex;DA=$O4.P1DA}
)
Write-Output "P1_BENCHMARK Revenue=$Period1RevenueGuidanceBenchmark Q3AnnualRevenue=$Q3AnnualizedRevenue Q3AnnualGM=$Q3AnnualizedGrossMargin Q3AnnualCapex=$Q3AnnualizedCapex Q3AnnualDA=$Q3AnnualizedDA"
foreach ($P1 in $P1Cases) {
    Write-Output "P1 $($P1.Id) Revenue=$($P1.Revenue) VsGuidance=$(($P1.Revenue/$Period1RevenueGuidanceBenchmark)-1) VsRunRate=$(($P1.Revenue/$Q3AnnualizedRevenue)-1) GM=$($P1.GrossMargin) Capex=$($P1.Capex) CapexVsRun=$(($P1.Capex/$Q3AnnualizedCapex)-1) DA=$($P1.DA) DAVsRun=$(($P1.DA/$Q3AnnualizedDA)-1) Tax=0"
}
Write-Output "WEIGHTED Original=$OriginalWeighted CorrectedOldProbabilities=$CorrectedWeighted RevisedProbabilitySum=$RevisedProbabilitySum Final=$RevisedWeighted TotalChange=$($RevisedWeighted-$OriginalWeighted) NOLFinding=$NolWeightedEffect CashFinding=$CashWeightedEffect ProbabilityFinding=$ProbabilityFindingEffect CashMaximumBound=$MaximumCashTimingWeightedEffect HurdleReturnUnappliedEffectOriginalProbabilities=$HurdleReturnWeightedEffect HurdleReturnUnappliedEffectFinalProbabilities=$RevisedHurdleReturnWeightedEffect"
Write-Output "SHARE_BOUND ReducedShares=$ReducedShareCount O1Value=$ReducedShareO1 O1Effect=$ReducedShareO1Effect O2Value=$ReducedShareO2 O2Effect=$ReducedShareO2Effect WeightedEffect=$ReducedShareWeightedEffect"
