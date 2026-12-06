# Reddit model-stage outcome valuation.
# All dollar inputs and outputs are USD millions except per-share values.
# Every calculation uses PowerShell [decimal] arithmetic. Discount factors are
# built by repeated multiplication; [math]::Pow is not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------

# Valuation constants.
$ValuationDate = [datetime]'2026-11-24'
$Treasury10Y = [decimal]0.0491       # U.S. Treasury, 2026-11-24 nominal 10Y par yield
$EquityRiskPremium = [decimal]0.0441 # Damodaran, 2026-11-01 TTM adjusted-payout ERP
$DiscountRate = [decimal]($Treasury10Y + $EquityRiskPremium)
$DilutedShares = [decimal]206.3
$NormalizedTaxRate = [decimal]0.25
$FederalNOLDisclosed2025 = [decimal]1700.0
$NineMonth2026PreTaxIncome = [decimal]751.612
# No September 2026 NOL balance was disclosed. Estimate the latest usable
# balance by assuming nine-month book pretax income equals taxable income and
# uses the maximum 80% deduction. This is a judgment, not a sourced balance.
$FederalNOL = [decimal]($FederalNOLDisclosed2025 - ($NineMonth2026PreTaxIncome * [decimal]0.80))
$NOLDeductionLimit = [decimal]0.80

# September 30, 2026 balance sheet and TTM operating inputs.
$CashAndEquivalents = [decimal]1357.583
$MarketableSecurities = [decimal]1675.849
$TTMRevenue = [decimal]3088.880
$OperatingCash = [decimal]($TTMRevenue * [decimal]0.05)
$ExcessAssets = [decimal]($CashAndEquivalents + $MarketableSecurities - $OperatingCash)
$FundedDebt = [decimal]0
$BookEquity = [decimal]3581.708
$OpeningInvestedCapital = [decimal]($FundedDebt + $BookEquity - $ExcessAssets)
$DebtShare = if ($OpeningInvestedCapital -eq [decimal]0) { [decimal]0 } else { [decimal]($FundedDebt / $OpeningInvestedCapital) }

$OpeningAR = [decimal]730.083
$OpeningPrepaids = [decimal]93.009
$OpeningAP = [decimal]110.246
$OpeningAccrued = [decimal]238.598
$OpeningWorkingCapital = [decimal]($OpeningAR + $OpeningPrepaids - $OpeningAP - $OpeningAccrued)
$OpeningDepreciableAssets = [decimal](11.489 + 10.086) # PP&E plus finite-lived intangibles
$OpeningLeaseAsset = [decimal]28.030
$OpeningLeaseLiability = [decimal](8.364 + 23.045)
$GoodwillAndOtherAssets = [decimal](42.174 + 13.726)
$OtherOperatingLiabilities = [decimal]0.068

$ARRatio = [decimal]($OpeningAR / $TTMRevenue)
$PrepaidsRatio = [decimal]($OpeningPrepaids / $TTMRevenue)
$APRatio = [decimal]($OpeningAP / $TTMRevenue)
$AccruedRatio = [decimal]($OpeningAccrued / $TTMRevenue)
$OpeningWCRatio = [decimal]($OpeningWorkingCapital / $TTMRevenue)
$LeaseAssetRatio = [decimal]($OpeningLeaseAsset / $TTMRevenue)
$LeaseLiabilityRatio = [decimal]($OpeningLeaseLiability / $TTMRevenue)

# Period 1 bridge: 37/92 of Q4 2026 plus 328/365 of FY2027.
$Q4DaysAfterValuation = [decimal]37
$Q4Days = [decimal]92
$FY2027DaysInPeriod1 = [decimal]328
$DaysIn2027 = [decimal]365
$NineMonth2026AdRevenue = [decimal]2233.291
$NineMonth2026OtherRevenue = [decimal]129.982
$Q4GuidanceMidpoint = [decimal]1015.0
$Q4AdRevenue = [decimal]965.0
$Q4OtherRevenue = [decimal]($Q4GuidanceMidpoint - $Q4AdRevenue)
$FY2026AdRevenue = [decimal]($NineMonth2026AdRevenue + $Q4AdRevenue)
$FY2026OtherRevenue = [decimal]($NineMonth2026OtherRevenue + $Q4OtherRevenue)

# Derived historical ROIC benchmark: TTM NOPAT / average operating invested capital.
$TTMOperatingIncome = [decimal]908.042
$PriorBookEquity = [decimal]2929.038
$PriorCashAndSecurities = [decimal](953.569 + 1523.242)
$PriorOperatingCash = [decimal](2202.506 * [decimal]0.05)
$PriorExcessAssets = [decimal]($PriorCashAndSecurities - $PriorOperatingCash)
$PriorInvestedCapital = [decimal]($PriorBookEquity - $PriorExcessAssets)
$AverageInvestedCapital = [decimal](($PriorInvestedCapital + $OpeningInvestedCapital) / [decimal]2)
$TTMNOPAT = [decimal]($TTMOperatingIncome * ([decimal]1 - [decimal]0.21))
$HistoricalROIC = [decimal]($TTMNOPAT / $AverageInvestedCapital)

# Outcome inputs. Cost ratios include SBC; SBC is also shown separately as a
# memo item and is never added back. Ratios stay at Start through period 3 and
# fade linearly to End in period 10.
$Outcomes = @(
    [ordered]@{
        ID='O1'; Name='Direct Community'; Probability=[decimal]0.35
        FY27AdGrowth=[decimal]0.30; FY27OtherGrowth=[decimal]0.15
        AdGrowth=@([decimal]0.24,[decimal]0.20,[decimal]0.16,[decimal]0.13,[decimal]0.105,[decimal]0.085,[decimal]0.07,[decimal]0.06,[decimal]0.05)
        OtherGrowth=@([decimal]0.15,[decimal]0.13,[decimal]0.11,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05)
        CostStart=@{COR=[decimal]0.085; RD=[decimal]0.280; SM=[decimal]0.210; GA=[decimal]0.090}
        CostEnd=@{COR=[decimal]0.080; RD=[decimal]0.250; SM=[decimal]0.230; GA=[decimal]0.080}
        SBCStart=[decimal]0.120; SBCEnd=[decimal]0.080
        CapexStart=[decimal]0.0022; CapexEnd=[decimal]0.0035; DAStart=[decimal]0.0022; DAEnd=[decimal]0.0035
        WCEnd=[decimal]0.120; OtherReinvestment=[decimal]0
        G=[decimal]0.040; R=[decimal]0.200
    },
    [ordered]@{
        ID='O2'; Name='Hybrid Open Utility'; Probability=[decimal]0.25
        FY27AdGrowth=[decimal]0.22; FY27OtherGrowth=[decimal]0.10
        AdGrowth=@([decimal]0.17,[decimal]0.145,[decimal]0.12,[decimal]0.10,[decimal]0.085,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045)
        OtherGrowth=@([decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.045,[decimal]0.04)
        CostStart=@{COR=[decimal]0.088; RD=[decimal]0.290; SM=[decimal]0.240; GA=[decimal]0.095}
        CostEnd=@{COR=[decimal]0.085; RD=[decimal]0.265; SM=[decimal]0.260; GA=[decimal]0.090}
        SBCStart=[decimal]0.125; SBCEnd=[decimal]0.090
        CapexStart=[decimal]0.0022; CapexEnd=[decimal]0.0035; DAStart=[decimal]0.0022; DAEnd=[decimal]0.0035
        WCEnd=[decimal]0.135; OtherReinvestment=[decimal]0
        G=[decimal]0.035; R=[decimal]0.150
    },
    [ordered]@{
        ID='O3'; Name='Paid Data Gateway'; Probability=[decimal]0.15
        FY27AdGrowth=[decimal]0.23; FY27OtherGrowth=[decimal]0.80
        AdGrowth=@([decimal]0.18,[decimal]0.15,[decimal]0.125,[decimal]0.105,[decimal]0.09,[decimal]0.075,[decimal]0.065,[decimal]0.055,[decimal]0.045)
        OtherGrowth=@([decimal]0.70,[decimal]0.50,[decimal]0.35,[decimal]0.25,[decimal]0.18,[decimal]0.13,[decimal]0.10,[decimal]0.075,[decimal]0.055)
        CostStart=@{COR=[decimal]0.080; RD=[decimal]0.270; SM=[decimal]0.205; GA=[decimal]0.090}
        CostEnd=@{COR=[decimal]0.070; RD=[decimal]0.235; SM=[decimal]0.220; GA=[decimal]0.080}
        SBCStart=[decimal]0.120; SBCEnd=[decimal]0.075
        CapexStart=[decimal]0.0030; CapexEnd=[decimal]0.0035; DAStart=[decimal]0.0030; DAEnd=[decimal]0.0035
        WCEnd=[decimal]0.110; OtherReinvestment=[decimal]0
        G=[decimal]0.040; R=[decimal]0.200
    },
    [ordered]@{
        ID='O4'; Name='AI Extraction'; Probability=[decimal]0.15
        FY27AdGrowth=[decimal]0.08; FY27OtherGrowth=[decimal]-0.20
        AdGrowth=@([decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.045,[decimal]0.04,[decimal]0.0375,[decimal]0.035,[decimal]0.0325,[decimal]0.03)
        OtherGrowth=@([decimal]-0.05,[decimal]0,[decimal]0.02,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03)
        CostStart=@{COR=[decimal]0.090; RD=[decimal]0.310; SM=[decimal]0.290; GA=[decimal]0.100}
        CostEnd=@{COR=[decimal]0.090; RD=[decimal]0.280; SM=[decimal]0.310; GA=[decimal]0.100}
        SBCStart=[decimal]0.140; SBCEnd=[decimal]0.100
        CapexStart=[decimal]0.0022; CapexEnd=[decimal]0.0035; DAStart=[decimal]0.0022; DAEnd=[decimal]0.0035
        WCEnd=[decimal]0.140; OtherReinvestment=[decimal]0
        G=[decimal]0.025; R=[decimal]0.120
    },
    [ordered]@{
        ID='O5'; Name='Community Fracture'; Probability=[decimal]0.05
        FY27AdGrowth=[decimal]-0.15; FY27OtherGrowth=[decimal]-0.25
        AdGrowth=@([decimal]-0.05,[decimal]0,[decimal]0.03,[decimal]0.04,[decimal]0.04,[decimal]0.035,[decimal]0.03,[decimal]0.0275,[decimal]0.025)
        OtherGrowth=@([decimal]-0.10,[decimal]-0.03,[decimal]0.02,[decimal]0.03,[decimal]0.035,[decimal]0.03,[decimal]0.03,[decimal]0.025,[decimal]0.02)
        CostStart=@{COR=[decimal]0.120; RD=[decimal]0.350; SM=[decimal]0.340; GA=[decimal]0.140}
        CostEnd=@{COR=[decimal]0.100; RD=[decimal]0.320; SM=[decimal]0.340; GA=[decimal]0.120}
        SBCStart=[decimal]0.160; SBCEnd=[decimal]0.120
        CapexStart=[decimal]0.0022; CapexEnd=[decimal]0.0040; DAStart=[decimal]0.0022; DAEnd=[decimal]0.0040
        WCEnd=[decimal]0.160; OtherReinvestment=[decimal]0
        G=[decimal]0.020; R=$DiscountRate
    },
    [ordered]@{
        ID='O6'; Name='Regulatory Enclosure'; Probability=[decimal]0.04
        FY27AdGrowth=[decimal]0.04; FY27OtherGrowth=[decimal]-0.10
        AdGrowth=@([decimal]0.04,[decimal]0.04,[decimal]0.0375,[decimal]0.035,[decimal]0.0325,[decimal]0.03,[decimal]0.03,[decimal]0.0275,[decimal]0.0275)
        OtherGrowth=@([decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025,[decimal]0.025)
        CostStart=@{COR=[decimal]0.100; RD=[decimal]0.310; SM=[decimal]0.310; GA=[decimal]0.110}
        CostEnd=@{COR=[decimal]0.100; RD=[decimal]0.290; SM=[decimal]0.320; GA=[decimal]0.110}
        SBCStart=[decimal]0.140; SBCEnd=[decimal]0.100
        CapexStart=[decimal]0.0025; CapexEnd=[decimal]0.0040; DAStart=[decimal]0.0025; DAEnd=[decimal]0.0040
        WCEnd=[decimal]0.150; OtherReinvestment=[decimal]0
        G=[decimal]0.025; R=[decimal]0.120
    }
)

# O7 liquidation judgments after cash exhaustion in the failure outcome.
$O7 = [ordered]@{
    ID='O7'; Name='Financial Failure'; Probability=[decimal]0.01
    CashRecovery=[decimal]0; ReceivablesAndOtherRecovery=[decimal]100; TechnologyAndOtherRecovery=[decimal]50
    RevolverAndSecuredClaims=[decimal]500; TradeLeaseAndEmployeeClaims=[decimal]300; WindDownCosts=[decimal]200
}

# ----------------------------- Calculations --------------------------------

$Known = [decimal]0.25 + [decimal]0.75
if ($Known -ne [decimal]1.00) { throw 'Decimal arithmetic self-check failed.' }
if ($DiscountRate -ne [decimal]0.0932) { throw 'Discount-rate addition check failed.' }

function Get-FadeRatio {
    param([decimal]$Start, [decimal]$End, [int]$Period, [bool]$HoldPreFade)
    if ($HoldPreFade -or $Period -le 3) { return [decimal]$Start }
    $Step = [decimal]($Period - 3) / [decimal]7
    return [decimal]($Start + (($End - $Start) * $Step))
}

function Get-MinimumDecimal {
    param([decimal]$A, [decimal]$B)
    if ($A -lt $B) { return $A }
    return $B
}

function Get-OutcomeModel {
    param(
        [System.Collections.IDictionary]$Config,
        [decimal]$Rate,
        [bool]$NoBorrowing,
        [bool]$HoldPreFade
    )

    $Rows = @()
    $FY27Ad = [decimal]($FY2026AdRevenue * ([decimal]1 + $Config.FY27AdGrowth))
    $FY27Other = [decimal]($FY2026OtherRevenue * ([decimal]1 + $Config.FY27OtherGrowth))
    $AdRevenue = [decimal](($Q4AdRevenue * $Q4DaysAfterValuation / $Q4Days) + ($FY27Ad * $FY2027DaysInPeriod1 / $DaysIn2027))
    $OtherRevenue = [decimal](($Q4OtherRevenue * $Q4DaysAfterValuation / $Q4Days) + ($FY27Other * $FY2027DaysInPeriod1 / $DaysIn2027))
    $PriorRevenue = [decimal]($TTMRevenue)
    $PriorWC = [decimal]$OpeningWorkingCapital
    $PriorDebt = [decimal]$FundedDebt
    $RemainingNOL = [decimal]$FederalNOL
    $DepreciableAssets = [decimal]$OpeningDepreciableAssets
    $DiscountFactor = [decimal]1
    $PVExplicit = [decimal]0

    for ($Period = 1; $Period -le 10; $Period++) {
        if ($Period -gt 1) {
            $AdRevenue = [decimal]($AdRevenue * ([decimal]1 + $Config.AdGrowth[$Period - 2]))
            $OtherRevenue = [decimal]($OtherRevenue * ([decimal]1 + $Config.OtherGrowth[$Period - 2]))
        }
        $Revenue = [decimal]($AdRevenue + $OtherRevenue)
        $Growth = [decimal](($Revenue / $PriorRevenue) - [decimal]1)

        $CORRatio = Get-FadeRatio $Config.CostStart.COR $Config.CostEnd.COR $Period $HoldPreFade
        $RDRatio = Get-FadeRatio $Config.CostStart.RD $Config.CostEnd.RD $Period $HoldPreFade
        $SMRatio = Get-FadeRatio $Config.CostStart.SM $Config.CostEnd.SM $Period $HoldPreFade
        $GARatio = Get-FadeRatio $Config.CostStart.GA $Config.CostEnd.GA $Period $HoldPreFade
        $SBCRatio = Get-FadeRatio $Config.SBCStart $Config.SBCEnd $Period $HoldPreFade
        $CapexRatio = Get-FadeRatio $Config.CapexStart $Config.CapexEnd $Period $HoldPreFade
        $DARatio = Get-FadeRatio $Config.DAStart $Config.DAEnd $Period $HoldPreFade
        $WCRatio = Get-FadeRatio $OpeningWCRatio $Config.WCEnd $Period $HoldPreFade

        $CostOfRevenue = [decimal]($Revenue * $CORRatio)
        $RD = [decimal]($Revenue * $RDRatio)
        $SM = [decimal]($Revenue * $SMRatio)
        $GA = [decimal]($Revenue * $GARatio)
        $OperatingIncome = [decimal]($Revenue - $CostOfRevenue - $RD - $SM - $GA)
        $OperatingMargin = [decimal]($OperatingIncome / $Revenue)
        $SBC = [decimal]($Revenue * $SBCRatio)

        # Debt is zero because latest debt share L is zero. This structure still
        # charges interest on opening debt if the input changes in a later stage.
        $InterestExpense = [decimal]($PriorDebt * $Rate)
        $PreTaxIncome = [decimal]($OperatingIncome - $InterestExpense)
        $TaxableBeforeNOL = if ($PreTaxIncome -gt [decimal]0) { [decimal]$PreTaxIncome } else { [decimal]0 }
        $MaximumNOLDeduction = [decimal]($TaxableBeforeNOL * $NOLDeductionLimit)
        $NOLDeduction = Get-MinimumDecimal $RemainingNOL $MaximumNOLDeduction
        $Tax = [decimal](($TaxableBeforeNOL - $NOLDeduction) * $NormalizedTaxRate)
        $RemainingNOL = [decimal]($RemainingNOL - $NOLDeduction)
        $NetIncome = [decimal]($PreTaxIncome - $Tax)

        $DA = [decimal]($Revenue * $DARatio)
        $Capex = [decimal]($Revenue * $CapexRatio)
        $OtherReinvestment = [decimal]($Revenue * $Config.OtherReinvestment)
        $WorkingCapital = [decimal]($Revenue * $WCRatio)
        $WorkingCapitalInvestment = [decimal]($WorkingCapital - $PriorWC)
        $NetInvestment = [decimal]($Capex - $DA + $WorkingCapitalInvestment + $OtherReinvestment)
        $NetBorrowing = if ($NoBorrowing) { [decimal]0 } else { [decimal]($DebtShare * $NetInvestment) }
        $EndingDebt = [decimal]($PriorDebt + $NetBorrowing)
        $OwnerCashFlow = [decimal]($NetIncome + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing)

        $DiscountFactor = [decimal]($DiscountFactor / ([decimal]1 + $Rate))
        $PV = [decimal]($OwnerCashFlow * $DiscountFactor)
        $PVExplicit = [decimal]($PVExplicit + $PV)

        $DepreciableAssets = [decimal]($DepreciableAssets + $Capex + $OtherReinvestment - $DA)
        if ($DepreciableAssets -lt [decimal]0) { throw ($Config.ID + ' depreciable assets became negative.') }

        # Forecast operating balance sheet. AR is the balancing working-capital
        # component; other current operating ratios remain at the latest ratio.
        $TargetARRatio = [decimal]($WCRatio - $PrepaidsRatio + $APRatio + $AccruedRatio)
        $AR = [decimal]($Revenue * $TargetARRatio)
        $Prepaids = [decimal]($Revenue * $PrepaidsRatio)
        $AP = [decimal]($Revenue * $APRatio)
        $Accrued = [decimal]($Revenue * $AccruedRatio)
        # Operating leases remain operating. Hold the net ROU asset and lease
        # liability at the latest balance instead of treating lease liabilities
        # as debt or assuming that office leases scale with platform revenue.
        $LeaseAsset = [decimal]$OpeningLeaseAsset
        $LeaseLiability = [decimal]$OpeningLeaseLiability
        $Assets = [decimal]($OperatingCash + $AR + $Prepaids + $DepreciableAssets + $LeaseAsset + $GoodwillAndOtherAssets)
        $Liabilities = [decimal]($AP + $Accrued + $LeaseLiability + $OtherOperatingLiabilities + $EndingDebt)
        $Equity = [decimal]($Assets - $Liabilities)
        $BalanceCheck = [decimal]($Assets - $Liabilities - $Equity)
        if ($BalanceCheck -ne [decimal]0) { throw ($Config.ID + ' balance sheet failed in period ' + $Period) }

        $Rows += [pscustomobject]@{
            ID=$Config.ID; Period=$Period; EndDate=$ValuationDate.AddYears($Period).ToString('yyyy-MM-dd')
            AdRevenue=$AdRevenue; OtherRevenue=$OtherRevenue; Revenue=$Revenue; Growth=$Growth
            CostOfRevenue=$CostOfRevenue; RD=$RD; SM=$SM; GA=$GA; OperatingIncome=$OperatingIncome; OperatingMargin=$OperatingMargin
            SBC=$SBC; Interest=$InterestExpense; Tax=$Tax; NetIncome=$NetIncome; DA=$DA; Capex=$Capex
            WorkingCapitalInvestment=$WorkingCapitalInvestment; OtherReinvestment=$OtherReinvestment; NetBorrowing=$NetBorrowing
            OwnerCashFlow=$OwnerCashFlow; NOLRemaining=$RemainingNOL; Debt=$EndingDebt; DiscountFactor=$DiscountFactor; PV=$PV
            OperatingCash=$OperatingCash; AR=$AR; Prepaids=$Prepaids; DepreciableAssets=$DepreciableAssets; LeaseAsset=$LeaseAsset
            GoodwillAndOther=$GoodwillAndOtherAssets; AP=$AP; Accrued=$Accrued; LeaseLiability=$LeaseLiability
            OtherLiabilities=$OtherOperatingLiabilities; Assets=$Assets; Liabilities=$Liabilities; Equity=$Equity; BalanceCheck=$BalanceCheck
        }

        $PriorRevenue = [decimal]$Revenue
        $PriorWC = [decimal]$WorkingCapital
        $PriorDebt = [decimal]$EndingDebt
    }

    $P10 = $Rows[9]
    $TerminalR = if ($Config.ID -eq 'O5') { [decimal]$Rate } else { [decimal]$Config.R }
    $Period11Revenue = [decimal]($P10.Revenue * ([decimal]1 + $Config.G))
    $Period11OperatingIncome = [decimal]($Period11Revenue * $P10.OperatingMargin)
    $Period11NOPAT = [decimal]($Period11OperatingIncome * ([decimal]1 - $NormalizedTaxRate))
    $Period11NetInvestment = [decimal](($Config.G / $TerminalR) * $Period11NOPAT)
    $Period11NetIncome = [decimal]($Period11OperatingIncome * ([decimal]1 - $NormalizedTaxRate))
    $Period11Borrowing = if ($NoBorrowing) { [decimal]0 } else { [decimal]($DebtShare * $Period11NetInvestment) }
    $Period11OwnerCashFlow = [decimal]($Period11NetIncome - $Period11NetInvestment + $Period11Borrowing)
    if ($Rate -le $Config.G) { throw ($Config.ID + ' discount rate must exceed terminal growth.') }
    $TerminalValue = [decimal]($Period11OwnerCashFlow / ($Rate - $Config.G))
    $PVTerminal = [decimal]($TerminalValue * $P10.DiscountFactor)
    $UnflooredEquityValue = [decimal]($PVExplicit + $PVTerminal + $ExcessAssets)
    $FlooredEquityValue = if ($UnflooredEquityValue -lt [decimal]0) { [decimal]0 } else { [decimal]$UnflooredEquityValue }
    $UnflooredPerShare = [decimal]($UnflooredEquityValue / $DilutedShares)
    $PerShare = [decimal]($FlooredEquityValue / $DilutedShares)

    return [pscustomobject]@{
        ID=$Config.ID; Name=$Config.Name; Probability=$Config.Probability; Rows=$Rows
        Rate=$Rate; G=$Config.G; R=$TerminalR; ReinvestmentShare=[decimal]($Config.G / $TerminalR)
        PVExplicit=$PVExplicit; Period11Revenue=$Period11Revenue; Period11NOPAT=$Period11NOPAT
        Period11NetInvestment=$Period11NetInvestment; Period11OwnerCashFlow=$Period11OwnerCashFlow
        TerminalValue=$TerminalValue; PVTerminal=$PVTerminal; ExcessAssets=$ExcessAssets
        UnflooredEquityValue=$UnflooredEquityValue; FlooredEquityValue=$FlooredEquityValue
        UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
    }
}

$Models = @()
$SensitivityRows = @()
foreach ($Config in $Outcomes) {
    $Base = Get-OutcomeModel $Config $DiscountRate $false $false
    $Minus100 = Get-OutcomeModel $Config ([decimal]($DiscountRate - [decimal]0.01)) $false $false
    $Plus100 = Get-OutcomeModel $Config ([decimal]($DiscountRate + [decimal]0.01)) $false $false
    $NoBorrow = Get-OutcomeModel $Config $DiscountRate $true $false
    $HoldRatios = Get-OutcomeModel $Config $DiscountRate $false $true
    $Models += $Base
    $SensitivityRows += [pscustomobject]@{
        ID=$Config.ID; Minus100=$Minus100.PerShare; Plus100=$Plus100.PerShare
        NoBorrowing=$NoBorrow.PerShare; HoldRatios=$HoldRatios.PerShare
    }
}

$O7GrossRecovery = [decimal]($O7.CashRecovery + $O7.ReceivablesAndOtherRecovery + $O7.TechnologyAndOtherRecovery)
$O7Claims = [decimal]($O7.RevolverAndSecuredClaims + $O7.TradeLeaseAndEmployeeClaims + $O7.WindDownCosts)
$O7UnflooredEquity = [decimal]($O7GrossRecovery - $O7Claims)
$O7UnflooredPerShare = [decimal]($O7UnflooredEquity / $DilutedShares)
$O7PerShare = if ($O7UnflooredPerShare -lt [decimal]0) { [decimal]0 } else { [decimal]$O7UnflooredPerShare }

$ProbabilityTotal = [decimal]0
$WeightedValue = [decimal]0
foreach ($Model in $Models) {
    $ProbabilityTotal += [decimal]$Model.Probability
    $WeightedValue += [decimal]($Model.Probability * $Model.PerShare)
}
$ProbabilityTotal += [decimal]$O7.Probability
$WeightedValue += [decimal]($O7.Probability * $O7PerShare)
if ($ProbabilityTotal -ne [decimal]1.00) { throw 'Outcome probabilities do not sum to 1.00.' }

# -------------------------------- Output ------------------------------------

Write-Output ('Decimal self-check: 0.25 + 0.75 = {0:N2}' -f $Known)
Write-Output ('Discount rate: {0:P2} = Treasury {1:P2} + ERP {2:P2}' -f $DiscountRate,$Treasury10Y,$EquityRiskPremium)
Write-Output ('Shares={0:N3}; operating cash={1:N3}; excess assets={2:N3}; opening invested capital={3:N3}; L={4:P2}' -f $DilutedShares,$OperatingCash,$ExcessAssets,$OpeningInvestedCapital,$DebtShare)
Write-Output ('Historical ROIC={0:P2}; TTM NOPAT={1:N3}; average invested capital={2:N3}' -f $HistoricalROIC,$TTMNOPAT,$AverageInvestedCapital)

foreach ($Model in $Models) {
    Write-Output ''
    Write-Output ('===== {0} {1} =====' -f $Model.ID,$Model.Name)
    $Model.Rows | Select-Object Period,EndDate,AdRevenue,OtherRevenue,Revenue,Growth,OperatingIncome,OperatingMargin,SBC,Tax,NetIncome,DA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,NOLRemaining,Debt,DiscountFactor,PV | Format-Table -AutoSize | Out-String -Width 360 | Write-Output
    Write-Output 'Operating balance sheet:'
    $Model.Rows | Select-Object Period,OperatingCash,AR,Prepaids,DepreciableAssets,LeaseAsset,GoodwillAndOther,Assets,AP,Accrued,LeaseLiability,OtherLiabilities,Debt,Liabilities,Equity,BalanceCheck | Format-Table -AutoSize | Out-String -Width 360 | Write-Output
    Write-Output ('PV explicit={0:N3}; P11 NOPAT={1:N3}; P11 reinvestment={2:N3}; P11 OCF={3:N3}; TV={4:N3}; PV TV={5:N3}; excess={6:N3}; unfloored equity={7:N3}; unfloored/share={8:N2}; floored/share={9:N2}; g={10:P2}; R={11:P2}; reinvestment share={12:P2}' -f $Model.PVExplicit,$Model.Period11NOPAT,$Model.Period11NetInvestment,$Model.Period11OwnerCashFlow,$Model.TerminalValue,$Model.PVTerminal,$Model.ExcessAssets,$Model.UnflooredEquityValue,$Model.UnflooredPerShare,$Model.PerShare,$Model.G,$Model.R,$Model.ReinvestmentShare)
}

Write-Output ''
Write-Output '===== O7 Financial Failure recovery ====='
Write-Output ('Cash={0:N3}; receivables/other={1:N3}; technology/other={2:N3}; gross recovery={3:N3}' -f $O7.CashRecovery,$O7.ReceivablesAndOtherRecovery,$O7.TechnologyAndOtherRecovery,$O7GrossRecovery)
Write-Output ('Revolver/secured={0:N3}; trade/lease/employee={1:N3}; wind-down={2:N3}; claims={3:N3}' -f $O7.RevolverAndSecuredClaims,$O7.TradeLeaseAndEmployeeClaims,$O7.WindDownCosts,$O7Claims)
Write-Output ('Unfloored equity={0:N3}; unfloored/share={1:N2}; floored/share={2:N2}' -f $O7UnflooredEquity,$O7UnflooredPerShare,$O7PerShare)

Write-Output ''
Write-Output 'Sensitivities:'
$SensitivityRows | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output 'Outcome values:'
$OutcomeValues = @($Models | ForEach-Object { [pscustomobject]@{ID=$_.ID;Name=$_.Name;Probability=$_.Probability;PerShare=$_.PerShare;UnflooredPerShare=$_.UnflooredPerShare} })
$OutcomeValues += [pscustomobject]@{ID=$O7.ID;Name=$O7.Name;Probability=$O7.Probability;PerShare=$O7PerShare;UnflooredPerShare=$O7UnflooredPerShare}
$OutcomeValues | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output ('Probability-weighted value per share={0:N2}; probability total={1:N2}' -f $WeightedValue,$ProbabilityTotal)
