# CoreWeave (CRWV) refute-stage independent audit and corrected DCF.
# Valuation date: 2026-11-24. USD millions except per-share data and rates.
# This script deliberately does not import or execute the model-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs -----------------------------------
[datetime]$ValuationDate = [datetime]'2026-11-24'
[decimal]$ModeledTreasury10Y = [decimal]0.0492
[decimal]$CorrectedTreasury10Y = [decimal]0.0491
[decimal]$EquityRiskPremium = [decimal]0.0441
[decimal]$ModeledDiscountRate = $ModeledTreasury10Y + $EquityRiskPremium
[decimal]$CorrectedDiscountRate = $CorrectedTreasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = [decimal]0.0350
[decimal]$TerminalTaxRate = [decimal]0.25
[decimal]$Shares = [decimal]614.125724

[decimal]$Cash = [decimal]4122
[decimal]$MarketableSecurities = [decimal]62
[decimal]$ModelMinimumCash = [decimal]1500
[decimal]$ModelExcessAssets = $Cash + $MarketableSecurities - $ModelMinimumCash
[decimal]$CorrectedExcessAssets = [decimal]0

[decimal]$DebtCarryingValue = [decimal]46873
[decimal]$FinanceLeaseDebt = [decimal]649
[decimal]$OpeningDebt = $DebtCarryingValue + $FinanceLeaseDebt
[decimal]$BookEquity = [decimal]4025
[decimal]$ModelInvestedCapital = $OpeningDebt + $BookEquity - $ModelExcessAssets
[decimal]$CorrectedInvestedCapital = $OpeningDebt + $BookEquity - $CorrectedExcessAssets
[decimal]$ModelDebtShare = $OpeningDebt / $ModelInvestedCapital
[decimal]$CorrectedDebtShare = $OpeningDebt / $CorrectedInvestedCapital
[decimal]$December2025Debt = [decimal]21627
[decimal]$December2025BookEquity = [decimal]3335
[decimal]$December2025CashAndSecurities = [decimal]3161
[decimal]$December2025ModelExcess = $December2025CashAndSecurities - $ModelMinimumCash
[decimal]$December2025ModelInvestedCapital = $December2025Debt + $December2025BookEquity - $December2025ModelExcess
[decimal]$December2025CorrectedInvestedCapital = $December2025Debt + $December2025BookEquity
[decimal]$TtmNopat = [decimal]-76
[decimal]$ModelTtmRoic = $TtmNopat / (($December2025ModelInvestedCapital + $ModelInvestedCapital) / [decimal]2)
[decimal]$CorrectedTtmRoic = $TtmNopat / (($December2025CorrectedInvestedCapital + $CorrectedInvestedCapital) / [decimal]2)

[decimal]$OpeningNwc = [decimal]-15369
[decimal]$OpeningNetPpe = [decimal]56778
[decimal]$OpeningFederalNol = [decimal]4300
[decimal]$OpeningStateNol = [decimal]905
[decimal]$FederalTaxRate = [decimal]0.21
[decimal]$StateTaxRate = [decimal]0.05
[decimal]$FederalNolUseLimit = [decimal]0.80

[decimal]$Fy2026GuidanceMidpoint = [decimal]13150
[decimal]$NineMonth2026Revenue = [decimal]8314
[decimal]$Q4StubDays = [decimal]37
[decimal]$Q4Days = [decimal]92
[decimal]$Fy2027StubDays = [decimal]328
[decimal]$Fy2027Days = [decimal]365

# Reported annual and nine-month inputs used to rebuild the TTM baseline.
$BaselineInputs = [ordered]@{
    Revenue       = @([decimal]5131, [decimal]8314, [decimal]3559)
    OperatingLoss = @([decimal]-46, [decimal]14, [decimal]44)
    NetLoss       = @([decimal]-1167, [decimal]-2075, [decimal]-715)
    DA            = @([decimal]2454, [decimal]4429, [decimal]1633)
    CashCapex     = @([decimal]10309, [decimal]23558, [decimal]6249)
    SBC           = @([decimal]630, [decimal]478, [decimal]473)
    Acquisitions  = @([decimal]108, [decimal]0, [decimal]56)
    RAndD         = @([decimal]352, [decimal]375, [decimal]243)
    JVStrategic   = @([decimal]0, [decimal]1133, [decimal]35)
}

# Cash-flow statement signs for AR, prepaids, AP/accruals and deferred revenue.
$Fy2025WcCashImpact = @([decimal]-2749, [decimal]-784, [decimal]253, [decimal]4174)
$NineMonth2026WcCashImpact = @([decimal]-1134, [decimal]-1053, [decimal]613, [decimal]3492)
$NineMonth2025WcCashImpact = @([decimal]-1253, [decimal]-516, [decimal]333, [decimal]1402)

$Outcomes = @(
    [pscustomobject]@{
        Id='A'; Name='Durable Platform'; Probability=[decimal]0.25
        Fy2027Revenue=[decimal]26000; DebtRate=[decimal]0.070; DurableMoat=$true; TerminalR=[decimal]0.150
        Growth=@([decimal]0,[decimal]0.30,[decimal]0.22,[decimal]0.16,[decimal]0.12,[decimal]0.09,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045)
        OpMargin=@([decimal]0.12,[decimal]0.16,[decimal]0.19,[decimal]0.21,[decimal]0.22,[decimal]0.23,[decimal]0.23,[decimal]0.23,[decimal]0.22,[decimal]0.22)
        DaRatio=@([decimal]0.45,[decimal]0.40,[decimal]0.35,[decimal]0.31,[decimal]0.28,[decimal]0.25,[decimal]0.22,[decimal]0.20,[decimal]0.19,[decimal]0.18)
        CapexRatio=@([decimal]0.95,[decimal]0.75,[decimal]0.60,[decimal]0.50,[decimal]0.42,[decimal]0.35,[decimal]0.30,[decimal]0.26,[decimal]0.23,[decimal]0.20)
        NwcRatio=@([decimal]-0.80,[decimal]-0.65,[decimal]-0.55,[decimal]-0.45,[decimal]-0.38,[decimal]-0.33,[decimal]-0.29,[decimal]-0.27,[decimal]-0.26,[decimal]-0.25)
        SbcRatio=@([decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.0275,[decimal]0.025,[decimal]0.0225,[decimal]0.020,[decimal]0.020,[decimal]0.020,[decimal]0.020)
        OtherRatio=@([decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.025,[decimal]0.020,[decimal]0.0175,[decimal]0.015,[decimal]0.0125,[decimal]0.010,[decimal]0.010)
    },
    [pscustomobject]@{
        Id='B'; Name='Contracted Operator'; Probability=[decimal]0.40
        Fy2027Revenue=[decimal]22000; DebtRate=[decimal]0.079; DurableMoat=$false; TerminalR=$ModeledDiscountRate
        Growth=@([decimal]0,[decimal]0.20,[decimal]0.16,[decimal]0.12,[decimal]0.09,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045,[decimal]0.040)
        OpMargin=@([decimal]0.08,[decimal]0.10,[decimal]0.12,[decimal]0.13,[decimal]0.14,[decimal]0.14,[decimal]0.14,[decimal]0.14,[decimal]0.14,[decimal]0.14)
        DaRatio=@([decimal]0.46,[decimal]0.41,[decimal]0.36,[decimal]0.33,[decimal]0.30,[decimal]0.28,[decimal]0.26,[decimal]0.24,[decimal]0.23,[decimal]0.22)
        CapexRatio=@([decimal]0.70,[decimal]0.55,[decimal]0.45,[decimal]0.38,[decimal]0.34,[decimal]0.31,[decimal]0.29,[decimal]0.27,[decimal]0.25,[decimal]0.24)
        NwcRatio=@([decimal]-0.75,[decimal]-0.60,[decimal]-0.48,[decimal]-0.38,[decimal]-0.30,[decimal]-0.24,[decimal]-0.20,[decimal]-0.18,[decimal]-0.16,[decimal]-0.15)
        SbcRatio=@([decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.030,[decimal]0.0275,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025)
        OtherRatio=@([decimal]0.020,[decimal]0.018,[decimal]0.015,[decimal]0.012,[decimal]0.010,[decimal]0.008,[decimal]0.006,[decimal]0.005,[decimal]0.005,[decimal]0.005)
    },
    [pscustomobject]@{
        Id='C'; Name='Capacity Reset'; Probability=[decimal]0.25
        Fy2027Revenue=[decimal]17000; DebtRate=[decimal]0.110; DurableMoat=$false; TerminalR=$ModeledDiscountRate
        Growth=@([decimal]0,[decimal]0.05,[decimal]0.00,[decimal]-0.05,[decimal]0.00,[decimal]0.03,[decimal]0.04,[decimal]0.04,[decimal]0.035,[decimal]0.030)
        OpMargin=@([decimal]-0.05,[decimal]-0.02,[decimal]0.02,[decimal]0.04,[decimal]0.05,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06,[decimal]0.06)
        DaRatio=@([decimal]0.50,[decimal]0.46,[decimal]0.42,[decimal]0.38,[decimal]0.35,[decimal]0.32,[decimal]0.30,[decimal]0.28,[decimal]0.27,[decimal]0.26)
        CapexRatio=@([decimal]0.35,[decimal]0.25,[decimal]0.18,[decimal]0.12,[decimal]0.12,[decimal]0.12,[decimal]0.13,[decimal]0.14,[decimal]0.15,[decimal]0.15)
        NwcRatio=@([decimal]-0.65,[decimal]-0.45,[decimal]-0.30,[decimal]-0.15,[decimal]-0.05,[decimal]0.00,[decimal]0.02,[decimal]0.02,[decimal]0.02,[decimal]0.02)
        SbcRatio=@([decimal]0.050,[decimal]0.045,[decimal]0.040,[decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.030,[decimal]0.030,[decimal]0.030,[decimal]0.030)
        OtherRatio=@([decimal]0.005,[decimal]0.005,[decimal]0.004,[decimal]0.003,[decimal]0.003,[decimal]0.0025,[decimal]0.0025,[decimal]0.0025,[decimal]0.0025,[decimal]0.0025)
    }
)

# ------------------------------ Functions ---------------------------------
function Get-Ttm([decimal[]]$Values) {
    return $Values[0] + $Values[1] - $Values[2]
}

function Get-WcInvestment([decimal[]]$CashImpacts) {
    [decimal]$CashImpact = [decimal]0
    foreach ($Item in $CashImpacts) { $CashImpact += $Item }
    return -$CashImpact
}

function Get-Period1Revenue([decimal]$Fy2027Revenue) {
    [decimal]$Q4Revenue = $Fy2026GuidanceMidpoint - $NineMonth2026Revenue
    return ($Q4Revenue * $Q4StubDays / $Q4Days) + ($Fy2027Revenue * $Fy2027StubDays / $Fy2027Days)
}

function Get-TaxPayment {
    param([decimal]$Pretax, [ref]$FederalNol, [ref]$StateNol)
    if ($Pretax -le [decimal]0) {
        $FederalNol.Value += -$Pretax
        $StateNol.Value += -$Pretax
        return [decimal]0
    }
    [decimal]$FederalUseCap = $Pretax * $FederalNolUseLimit
    [decimal]$FederalUse = if ($FederalNol.Value -lt $FederalUseCap) { $FederalNol.Value } else { $FederalUseCap }
    $FederalNol.Value -= $FederalUse
    [decimal]$StateUse = if ($StateNol.Value -lt $Pretax) { $StateNol.Value } else { $Pretax }
    $StateNol.Value -= $StateUse
    return (($Pretax - $FederalUse) * $FederalTaxRate) + (($Pretax - $StateUse) * $StateTaxRate)
}

function Get-IndependentValue {
    param(
        [Parameter(Mandatory)]$Outcome,
        [decimal]$Rate,
        [decimal]$ExcessAssets,
        [decimal]$DebtShare,
        [decimal]$InvestedCapital,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$Revenue = Get-Period1Revenue $Outcome.Fy2027Revenue
    [decimal]$PriorNwc = $OpeningNwc
    [decimal]$NetPpe = $OpeningNetPpe
    [decimal]$OtherOperatingCapital = $InvestedCapital - $OpeningNwc - $OpeningNetPpe
    [decimal]$Debt = $OpeningDebt
    [decimal]$FederalNol = $OpeningFederalNol
    [decimal]$StateNol = $OpeningStateNol
    [decimal]$DiscountFactor = [decimal]1
    [decimal]$PresentValueExplicit = [decimal]0
    [decimal]$MaximumAbsBalanceCheck = [decimal]0
    $Rows = @()

    for ($Index = 0; $Index -lt 10; $Index++) {
        [int]$Period = $Index + 1
        if ($Index -gt 0) { $Revenue *= ([decimal]1 + [decimal]$Outcome.Growth[$Index]) }
        [int]$RatioIndex = if ($HoldPreFadeRatios -and $Index -gt 2) { 2 } else { $Index }

        [decimal]$OperatingIncome = $Revenue * [decimal]$Outcome.OpMargin[$RatioIndex]
        [decimal]$DA = $Revenue * [decimal]$Outcome.DaRatio[$RatioIndex]
        [decimal]$SBC = $Revenue * [decimal]$Outcome.SbcRatio[$Index]
        [decimal]$Interest = $Debt * [decimal]$Outcome.DebtRate
        [decimal]$Pretax = $OperatingIncome - $Interest
        [decimal]$CashTax = Get-TaxPayment -Pretax $Pretax -FederalNol ([ref]$FederalNol) -StateNol ([ref]$StateNol)
        [decimal]$NetIncome = $Pretax - $CashTax

        [decimal]$Capex = $Revenue * [decimal]$Outcome.CapexRatio[$RatioIndex]
        [decimal]$Nwc = $Revenue * [decimal]$Outcome.NwcRatio[$RatioIndex]
        [decimal]$WcInvestment = $Nwc - $PriorNwc
        [decimal]$OtherReinvestment = $Revenue * [decimal]$Outcome.OtherRatio[$Index]
        [decimal]$NetInvestment = $Capex - $DA + $WcInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = $DebtShare * $NetInvestment
        if ($NoNewBorrowing -and $NetBorrowing -gt [decimal]0) { $NetBorrowing = [decimal]0 }
        if ($NetBorrowing -lt -$Debt) { $NetBorrowing = -$Debt }
        [decimal]$OwnerCashFlow = $NetIncome + $DA - $Capex - $WcInvestment - $OtherReinvestment + $NetBorrowing

        $NetPpe += $Capex - $DA
        $OtherOperatingCapital += $OtherReinvestment
        [decimal]$NetOperatingAssets = $Nwc + $NetPpe + $OtherOperatingCapital
        $Debt += $NetBorrowing
        [decimal]$OwnerOperatingCapital = $NetOperatingAssets - $Debt
        [decimal]$BalanceCheck = $NetOperatingAssets - ($Debt + $OwnerOperatingCapital)
        [decimal]$AbsBalanceCheck = if ($BalanceCheck -lt [decimal]0) { -$BalanceCheck } else { $BalanceCheck }
        if ($AbsBalanceCheck -gt $MaximumAbsBalanceCheck) { $MaximumAbsBalanceCheck = $AbsBalanceCheck }

        # Repeated multiplication/division only; no binary floating-point Pow call.
        $DiscountFactor /= ([decimal]1 + $Rate)
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PresentValueExplicit += $PresentValue
        $Rows += [pscustomobject]@{
            Period=$Period; Revenue=$Revenue; OperatingIncome=$OperatingIncome; DA=$DA; SBC=$SBC
            OpeningDebt=$Debt-$NetBorrowing; Interest=$Interest; NetIncome=$NetIncome
            Capex=$Capex; WcInvestment=$WcInvestment; OtherReinvestment=$OtherReinvestment
            NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow
            EndingDebt=$Debt; DiscountFactor=$DiscountFactor; PresentValue=$PresentValue; BalanceCheck=$BalanceCheck
        }
        $PriorNwc = $Nwc
    }

    $Period10 = $Rows[-1]
    [decimal]$TerminalR = if ($Outcome.DurableMoat) { [decimal]$Outcome.TerminalR } else { $Rate }
    [decimal]$Revenue11 = [decimal]$Period10.Revenue * ([decimal]1 + $TerminalGrowth)
    [decimal]$OperatingIncome11 = $Revenue11 * [decimal]$Outcome.OpMargin[9]
    if ($HoldPreFadeRatios) { $OperatingIncome11 = $Revenue11 * [decimal]$Outcome.OpMargin[2] }
    [decimal]$Nopat11 = $OperatingIncome11 * ([decimal]1 - $TerminalTaxRate)
    [decimal]$Interest11 = [decimal]$Period10.EndingDebt * [decimal]$Outcome.DebtRate
    [decimal]$NetIncome11 = ($OperatingIncome11 - $Interest11) * ([decimal]1 - $TerminalTaxRate)
    [decimal]$NetInvestment11 = ($TerminalGrowth / $TerminalR) * $Nopat11
    [decimal]$TerminalFormulaCheck = $NetInvestment11 - (($TerminalGrowth / $TerminalR) * $Nopat11)
    [decimal]$NetBorrowing11 = if ($NoNewBorrowing) { [decimal]0 } else { $DebtShare * $NetInvestment11 }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $NetInvestment11 + $NetBorrowing11
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$PresentValueTerminal = $TerminalValue * [decimal]$Period10.DiscountFactor
    [decimal]$UnflooredEquityValue = $PresentValueExplicit + $PresentValueTerminal + $ExcessAssets
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $Shares
    [decimal]$PerShare = if ($UnflooredPerShare -gt [decimal]0) { $UnflooredPerShare } else { [decimal]0 }

    return [pscustomobject]@{
        Rows=$Rows; PresentValueExplicit=$PresentValueExplicit; Nopat11=$Nopat11
        NetInvestment11=$NetInvestment11; TerminalFormulaCheck=$TerminalFormulaCheck
        OwnerCashFlow11=$OwnerCashFlow11; TerminalValue=$TerminalValue
        PresentValueTerminal=$PresentValueTerminal; UnflooredEquityValue=$UnflooredEquityValue
        UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
        MaximumAbsBalanceCheck=$MaximumAbsBalanceCheck; TerminalR=$TerminalR
    }
}

function N([decimal]$Value, [int]$Digits = 2) { return $Value.ToString("N$Digits") }
function P([decimal]$Value, [int]$Digits = 4) { return ($Value * [decimal]100).ToString("N$Digits") + '%' }

# ------------------------------ Validation --------------------------------
# Known check: $100 one year from now at 10% has PV $90.9090909...
[decimal]$KnownPv = [decimal]100 / ([decimal]1 + [decimal]0.10)
[decimal]$KnownExpected = [decimal]90.90909090909090909090909091
[decimal]$KnownDifference = $KnownPv - $KnownExpected
if ($KnownDifference -lt [decimal]0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]0.000001) { throw 'Known decimal discount check failed.' }

[decimal]$ProbabilityTotal = [decimal]0.10
foreach ($Outcome in $Outcomes) { $ProbabilityTotal += [decimal]$Outcome.Probability }
if ($ProbabilityTotal -ne [decimal]1) { throw 'Probabilities do not sum to one.' }

$Ttm = [ordered]@{}
foreach ($Entry in $BaselineInputs.GetEnumerator()) { $Ttm[$Entry.Key] = Get-Ttm $Entry.Value }
[decimal]$Fy2025WcInvestment = Get-WcInvestment $Fy2025WcCashImpact
[decimal]$NineMonth2026WcInvestment = Get-WcInvestment $NineMonth2026WcCashImpact
[decimal]$NineMonth2025WcInvestment = Get-WcInvestment $NineMonth2025WcCashImpact
$Ttm['WcInvestment'] = $Fy2025WcInvestment + $NineMonth2026WcInvestment - $NineMonth2025WcInvestment

$ModelResults = @{}
$RateCorrectedResults = @{}
$CorrectedResults = @{}
$CorrectedSensitivities = @{}
foreach ($Outcome in $Outcomes) {
    $ModelResults[$Outcome.Id] = Get-IndependentValue -Outcome $Outcome -Rate $ModeledDiscountRate -ExcessAssets $ModelExcessAssets -DebtShare $ModelDebtShare -InvestedCapital $ModelInvestedCapital
    $RateCorrectedResults[$Outcome.Id] = Get-IndependentValue -Outcome $Outcome -Rate $CorrectedDiscountRate -ExcessAssets $ModelExcessAssets -DebtShare $ModelDebtShare -InvestedCapital $ModelInvestedCapital
    $CorrectedResults[$Outcome.Id] = Get-IndependentValue -Outcome $Outcome -Rate $CorrectedDiscountRate -ExcessAssets $CorrectedExcessAssets -DebtShare $CorrectedDebtShare -InvestedCapital $CorrectedInvestedCapital
    $CorrectedSensitivities[$Outcome.Id] = [pscustomobject]@{
        Minus100 = Get-IndependentValue -Outcome $Outcome -Rate ($CorrectedDiscountRate-[decimal]0.01) -ExcessAssets $CorrectedExcessAssets -DebtShare $CorrectedDebtShare -InvestedCapital $CorrectedInvestedCapital
        Plus100 = Get-IndependentValue -Outcome $Outcome -Rate ($CorrectedDiscountRate+[decimal]0.01) -ExcessAssets $CorrectedExcessAssets -DebtShare $CorrectedDebtShare -InvestedCapital $CorrectedInvestedCapital
        NoNewBorrowing = Get-IndependentValue -Outcome $Outcome -Rate $CorrectedDiscountRate -ExcessAssets $CorrectedExcessAssets -DebtShare $CorrectedDebtShare -InvestedCapital $CorrectedInvestedCapital -NoNewBorrowing
        HoldPreFade = Get-IndependentValue -Outcome $Outcome -Rate $CorrectedDiscountRate -ExcessAssets $CorrectedExcessAssets -DebtShare $CorrectedDebtShare -InvestedCapital $CorrectedInvestedCapital -HoldPreFadeRatios
    }
}

foreach ($Outcome in $Outcomes) {
    foreach ($AuditResult in @($ModelResults[$Outcome.Id], $CorrectedResults[$Outcome.Id])) {
        if ($AuditResult.MaximumAbsBalanceCheck -ne [decimal]0) { throw "Balance sheet failed for $($Outcome.Id)." }
        if ($AuditResult.TerminalFormulaCheck -ne [decimal]0) { throw "Terminal reinvestment formula failed for $($Outcome.Id)." }
    }
}

# ------------------------------- Output -----------------------------------
Write-Output ("KNOWN_CHECK={0}" -f (N $KnownPv 12))
Write-Output ("PROBABILITY_SUM={0}" -f (N $ProbabilityTotal 2))
Write-Output ("MODELED_R={0}; CORRECTED_R={1}; MODEL_EXCESS={2}; CORRECTED_EXCESS={3}; MODEL_L={4}; CORRECTED_L={5}" -f (P $ModeledDiscountRate 2),(P $CorrectedDiscountRate 2),(N $ModelExcessAssets 1),(N $CorrectedExcessAssets 1),(P $ModelDebtShare 4),(P $CorrectedDebtShare 4))
Write-Output ("MODEL_TTM_ROIC={0}; CORRECTED_TTM_ROIC={1}" -f (P $ModelTtmRoic 4),(P $CorrectedTtmRoic 4))
Write-Output 'TTM_BASELINE_USD_MILLIONS'
foreach ($Entry in $Ttm.GetEnumerator()) { Write-Output ("{0}={1}" -f $Entry.Key,(N ([decimal]$Entry.Value) 1)) }
Write-Output ''

[decimal]$ModeledWeightedValue = [decimal]0
[decimal]$RateCorrectedWeightedValue = [decimal]0
[decimal]$CorrectedWeightedValue = [decimal]0
foreach ($Outcome in $Outcomes) {
    $Original = $ModelResults[$Outcome.Id]
    $RateCorrected = $RateCorrectedResults[$Outcome.Id]
    $Corrected = $CorrectedResults[$Outcome.Id]
    $ModeledWeightedValue += [decimal]$Outcome.Probability * [decimal]$Original.PerShare
    $RateCorrectedWeightedValue += [decimal]$Outcome.Probability * [decimal]$RateCorrected.PerShare
    $CorrectedWeightedValue += [decimal]$Outcome.Probability * [decimal]$Corrected.PerShare
    Write-Output ("OUTCOME {0}: original={1}; original_unfloored={2}; original_P1_OCF={3}; original_P10_OCF={4}; original_PV_explicit={5}; original_PV_TV={6}; rate_corrected={7}; corrected={8}; corrected_unfloored={9}; PV_explicit_corrected={10}; PV_TV_corrected={11}; terminal_net_investment_corrected={12}; max_balance_check={13}" -f $Outcome.Id,(N $Original.PerShare 4),(N $Original.UnflooredPerShare 4),(N $Original.Rows[0].OwnerCashFlow 1),(N $Original.Rows[9].OwnerCashFlow 1),(N $Original.PresentValueExplicit 1),(N $Original.PresentValueTerminal 1),(N $RateCorrected.PerShare 4),(N $Corrected.PerShare 4),(N $Corrected.UnflooredPerShare 4),(N $Corrected.PresentValueExplicit 1),(N $Corrected.PresentValueTerminal 1),(N $Corrected.NetInvestment11 1),(N $Corrected.MaximumAbsBalanceCheck 6))
}
Write-Output ("WEIGHTED: original={0}; rate_corrected={1}; final={2}; rate_effect={3}; excess_and_L_effect={4}; total_effect={5}" -f (N $ModeledWeightedValue 4),(N $RateCorrectedWeightedValue 4),(N $CorrectedWeightedValue 4),(N ($RateCorrectedWeightedValue-$ModeledWeightedValue) 4),(N ($CorrectedWeightedValue-$RateCorrectedWeightedValue) 4),(N ($CorrectedWeightedValue-$ModeledWeightedValue) 4))
Write-Output ''
Write-Output 'CORRECTED_SENSITIVITIES'
foreach ($Outcome in $Outcomes) {
    $S = $CorrectedSensitivities[$Outcome.Id]
    Write-Output ("{0}: minus100={1}; plus100={2}; no_new_borrowing={3}; hold_prefade={4}" -f $Outcome.Id,(N $S.Minus100.PerShare 4),(N $S.Plus100.PerShare 4),(N $S.NoNewBorrowing.PerShare 4),(N $S.HoldPreFade.PerShare 4))
}
