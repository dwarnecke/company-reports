# ServiceNow (NOW) probability-outcome valuation model
# Units: USD millions except per-share amounts, rates, and share counts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ----------------------------- Inputs ---------------------------------------
[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$BaseDiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TaxRate = 0.23
[decimal]$RefinancingRate = 0.05
[decimal]$CurrentWeightedEffectiveDebtRate = ((1500*0.0153) + (750*0.0468) + (600*0.05) + (650*0.0536) + (1250*0.0568) + (750*0.0657) + (2100*0.0405)) / 7600
[decimal]$DilutedShares = 1043.011
[decimal]$OpeningDebt = 7524
[decimal]$OpeningEquity = 13096
[decimal]$DebtShare = $OpeningDebt / ($OpeningDebt + $OpeningEquity)

# Period 1 is 25-Nov-2026 through 24-Nov-2027: 37 days of Q4 2026 and
# 328 days of calendar 2027. Fiscal-year guidance and the forecast are prorated.
[decimal]$FY26Subscription = 15785
[decimal]$FY26Professional = 447
[decimal]$Q4FY26Subscription = 4250
[decimal]$Q4FY26Professional = 120
[decimal]$Q4StubDays = 37
[decimal]$Q4Days = 92
[decimal]$FY27Days = 328
[decimal]$CalendarYearDays = 365
[decimal]$ReportedCash = 2393
[decimal]$CurrentMarketableSecurities = 2214
[decimal]$LongTermMarketableSecurities = 2354
[decimal]$StrategicInvestments = 2050
[decimal]$MinimumOperatingCash = ($FY26Subscription + $FY26Professional) * 0.05
[decimal]$ExcessAssets = $ReportedCash + $CurrentMarketableSecurities + $LongTermMarketableSecurities + $StrategicInvestments - $MinimumOperatingCash

# Opening normalized operating balance-sheet amounts at 30-Sep-2026.
[decimal]$OpeningPPE = 2145
[decimal]$OpeningIntangibles = 3594
[decimal]$OpeningGoodwill = 10012
[decimal]$OpeningOperatingCash = $MinimumOperatingCash
[decimal]$OpeningOtherOperatingAssets = 7068
[decimal]$OpeningOperatingLiabilities = 11210
[decimal]$OpeningOperatingWorkingCapital = $OpeningOperatingCash + $OpeningOtherOperatingAssets - $OpeningOperatingLiabilities
[decimal]$OperatingLiabilityRevenueRatio = $OpeningOperatingLiabilities / 15431
[decimal]$OperatingCashRevenueRatio = 0.05
[decimal[]]$AcquiredAmortization = @(780,730,700,650,530,204,0,0,0,0)

# Peer/reference inputs and restructuring recovery assumptions.
[decimal]$AdobeFY25Revenue = 23769
[decimal]$AdobeFY25OperatingIncome = 8706
[decimal]$AdobeFY25OperatingMargin = $AdobeFY25OperatingIncome / $AdobeFY25Revenue
[decimal]$SalesforceQ2FY27OperatingMargin = 0.205
[decimal]$O5Probability = 0.01
[decimal]$TotalLiabilities = 18734
[decimal]$AccountsReceivable = 2222
[decimal]$Prepaids = 1042
[decimal]$DeferredCommissions = 1764
[decimal]$ROUAssets = 779
[decimal]$DeferredTaxAssets = 804
[decimal]$OtherAssets = 457
[decimal]$GrossLiquidationRecovery = `
    ($ReportedCash + $CurrentMarketableSecurities + $LongTermMarketableSecurities) + `
    ($StrategicInvestments * 0.50) + ($AccountsReceivable * 0.80) + `
    ($OpeningPPE * 0.40) + ($Prepaids * 0.20) + ($DeferredCommissions * 0) + `
    ($ROUAssets * 0) + ($OpeningIntangibles * 0.10) + `
    ($OpeningGoodwill * 0) + ($DeferredTaxAssets * 0) + ($OtherAssets * 0.25)
[decimal]$WindDownCosts = $GrossLiquidationRecovery * 0.10
[decimal]$NetLiquidationRecovery = $GrossLiquidationRecovery - $WindDownCosts
[decimal]$O5UnflooredEquity = $NetLiquidationRecovery - $TotalLiabilities
[decimal]$O5UnflooredPerShare = $O5UnflooredEquity / $DilutedShares

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Control Tower'; Probability=[decimal]0.35
        FY27SubGrowth=[decimal]0.18; FY27ProGrowth=[decimal]0.10
        SubGrowth=[decimal[]]@(0.17,0.15,0.13,0.11,0.09,0.07,0.055,0.045,0.04)
        ProGrowth=[decimal[]]@(0.08,0.07,0.06,0.05,0.04,0.03,0.03,0.03,0.03)
        OpMargin=[decimal[]]@(0.12,0.14,0.16,0.18,0.20,0.22,0.23,0.24,0.25,0.26)
        SBCRatio=[decimal[]]@(0.145,0.14,0.13,0.12,0.11,0.10,0.09,0.08,0.07,0.06)
        DARatio=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        CapexRatio=[decimal[]]@(0.035,0.038,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04)
        WCRatio=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.0048,0.0046,0.0044,0.0042,0.004)
        OtherRatio=[decimal[]]@(0.02,0.02,0.02,0.02,0.02,0.018,0.016,0.014,0.012,0.01)
        G=[decimal]0.03; R=[decimal]0.15; HasTerminalMoat=$true
    },
    [pscustomobject]@{
        ID='O2'; Name='Captive Core'; Probability=[decimal]0.40
        FY27SubGrowth=[decimal]0.14; FY27ProGrowth=[decimal]0.08
        SubGrowth=[decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
        ProGrowth=[decimal[]]@(0.06,0.05,0.04,0.04,0.03,0.03,0.03,0.03,0.03)
        OpMargin=[decimal[]]@(0.105,0.11,0.12,0.13,0.14,0.15,0.16,0.17,0.18,0.19)
        SBCRatio=[decimal[]]@(0.15,0.145,0.14,0.13,0.12,0.11,0.10,0.09,0.08,0.07)
        DARatio=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        CapexRatio=[decimal[]]@(0.032,0.033,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035)
        WCRatio=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.0048,0.0046,0.0044,0.0042,0.004)
        OtherRatio=[decimal[]]@(0.01,0.01,0.01,0.01,0.01,0.009,0.008,0.007,0.006,0.005)
        G=[decimal]0.025; R=[decimal]0.12; HasTerminalMoat=$true
    },
    [pscustomobject]@{
        ID='O3'; Name='Agent Bypass'; Probability=[decimal]0.20
        FY27SubGrowth=[decimal]0.07; FY27ProGrowth=[decimal]0.00
        SubGrowth=[decimal[]]@(0.03,-0.02,-0.04,-0.03,-0.01,0.01,0.02,0.025,0.03)
        ProGrowth=[decimal[]]@(0.00,-0.03,-0.05,-0.04,-0.02,0.00,0.01,0.02,0.02)
        OpMargin=[decimal[]]@(0.08,0.06,0.02,-0.02,-0.03,-0.01,0.02,0.05,0.08,0.10)
        SBCRatio=[decimal[]]@(0.155,0.155,0.15,0.15,0.14,0.13,0.12,0.11,0.105,0.10)
        DARatio=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        CapexRatio=[decimal[]]@(0.03,0.028,0.025,0.025,0.025,0.028,0.03,0.03,0.03,0.03)
        WCRatio=[decimal[]]@(0.003,0.003,0.003,0.003,0.003,0.0028,0.0026,0.0024,0.0022,0.002)
        OtherRatio=[decimal[]]@(0.005,0.005,0.005,0.003,0.002,0.001,0,0,0,0)
        G=[decimal]0.02; R=$BaseDiscountRate; HasTerminalMoat=$false
    },
    [pscustomobject]@{
        ID='O4'; Name='Federal Exclusion'; Probability=[decimal]0.04
        FY27SubGrowth=[decimal]0.05; FY27ProGrowth=[decimal]0.00
        SubGrowth=[decimal[]]@(-0.02,0.02,0.04,0.05,0.05,0.045,0.04,0.035,0.03)
        ProGrowth=[decimal[]]@(-0.05,0.00,0.02,0.03,0.03,0.03,0.03,0.025,0.025)
        OpMargin=[decimal[]]@(0.06,0.04,0.05,0.07,0.09,0.11,0.13,0.14,0.15,0.16)
        SBCRatio=[decimal[]]@(0.15,0.15,0.145,0.14,0.13,0.12,0.11,0.10,0.09,0.08)
        DARatio=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        CapexRatio=[decimal[]]@(0.032,0.03,0.03,0.03,0.032,0.033,0.035,0.035,0.035,0.035)
        WCRatio=[decimal[]]@(0.006,0.006,0.006,0.006,0.006,0.0055,0.005,0.0045,0.0042,0.004)
        OtherRatio=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.004,0.003,0.002,0.001,0)
        G=[decimal]0.025; R=[decimal]0.11; HasTerminalMoat=$true
    }
)

# ----------------------------- Functions ------------------------------------
function Get-DiscountFactors {
    param([decimal]$Rate, [int]$Periods)
    [decimal[]]$factors = @()
    [decimal]$factor = 1
    [decimal]$onePlus = 1 + $Rate
    for ($i = 1; $i -le $Periods; $i++) {
        $factor = $factor / $onePlus
        $factors += $factor
    }
    return $factors
}

function Copy-DecimalArray {
    param([decimal[]]$Values)
    [decimal[]]$copy = @()
    foreach ($value in $Values) { $copy += [decimal]$value }
    return $copy
}

function Invoke-OutcomeValuation {
    param(
        [pscustomobject]$Outcome,
        [decimal]$DiscountRate = $BaseDiscountRate,
        [decimal]$BorrowingShare = $DebtShare,
        [switch]$HoldPreFadeRatios
    )

    [decimal[]]$opMargins = Copy-DecimalArray $Outcome.OpMargin
    [decimal[]]$daRatios = Copy-DecimalArray $Outcome.DARatio
    [decimal[]]$capexRatios = Copy-DecimalArray $Outcome.CapexRatio
    [decimal[]]$wcRatios = Copy-DecimalArray $Outcome.WCRatio
    if ($HoldPreFadeRatios) {
        for ($j = 5; $j -lt 10; $j++) {
            $opMargins[$j] = $opMargins[4]
            $daRatios[$j] = $daRatios[4]
            $capexRatios[$j] = $capexRatios[4]
            $wcRatios[$j] = $wcRatios[4]
        }
    }

    [decimal]$terminalR = if ($Outcome.HasTerminalMoat) { $Outcome.R } else { $DiscountRate }
    [decimal[]]$discountFactors = Get-DiscountFactors -Rate $DiscountRate -Periods 10
    [decimal]$fy27Sub = $FY26Subscription * (1 + $Outcome.FY27SubGrowth)
    [decimal]$fy27Pro = $FY26Professional * (1 + $Outcome.FY27ProGrowth)
    [decimal]$subscription = (($Q4FY26Subscription * $Q4StubDays) / $Q4Days) + (($fy27Sub * $FY27Days) / $CalendarYearDays)
    [decimal]$professional = (($Q4FY26Professional * $Q4StubDays) / $Q4Days) + (($fy27Pro * $FY27Days) / $CalendarYearDays)

    [decimal]$debt = $OpeningDebt
    [decimal]$ppe = $OpeningPPE
    [decimal]$intangibles = $OpeningIntangibles
    [decimal]$workingCapital = $OpeningOperatingWorkingCapital
    [decimal]$otherReinvestmentAsset = 0
    [decimal]$nol = 0
    [decimal]$pvCashFlows = 0
    $schedule = @()

    for ($period = 1; $period -le 10; $period++) {
        $idx = $period - 1
        if ($period -gt 1) {
            $subscription = $subscription * (1 + $Outcome.SubGrowth[$idx - 1])
            $professional = $professional * (1 + $Outcome.ProGrowth[$idx - 1])
        }
        [decimal]$revenue = $subscription + $professional
        [decimal]$sbc = $revenue * $Outcome.SBCRatio[$idx]
        [decimal]$operatingIncome = $revenue * $opMargins[$idx]
        [decimal]$operatingCostsExSBC = $revenue - $operatingIncome - $sbc
        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * $RefinancingRate
        [decimal]$pretax = $operatingIncome - $interest

        [decimal]$tax = 0
        if ($pretax -gt 0) {
            [decimal]$nolUsed = if ($nol -lt $pretax) { $nol } else { $pretax }
            $nol = $nol - $nolUsed
            $tax = ($pretax - $nolUsed) * $TaxRate
        } else {
            $nol = $nol + (-1 * $pretax)
        }
        [decimal]$netIncome = $pretax - $tax

        [decimal]$da = $revenue * $daRatios[$idx]
        [decimal]$capex = $revenue * $capexRatios[$idx]
        [decimal]$wcInvestment = $revenue * $wcRatios[$idx]
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherRatio[$idx]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $BorrowingShare * $netInvestment
        if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -1 * $debt }
        $debt = $debt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactors[$idx]
        $pvCashFlows = $pvCashFlows + $pvOwnerCashFlow

        # Operating balance-sheet roll-forward. Working capital includes minimum
        # operating cash, so its change equals the cash-flow investment above.
        $workingCapital = $workingCapital + $wcInvestment
        [decimal]$operatingLiabilities = $revenue * $OperatingLiabilityRevenueRatio
        [decimal]$operatingCash = $revenue * $OperatingCashRevenueRatio
        [decimal]$otherOperatingAssets = $operatingLiabilities + $workingCapital - $operatingCash
        [decimal]$amortization = $AcquiredAmortization[$idx]
        if ($amortization -gt $intangibles) { $amortization = $intangibles }
        if ($amortization -gt $da) { $amortization = $da }
        [decimal]$depreciation = $da - $amortization
        $ppe = $ppe + $capex - $depreciation
        $intangibles = $intangibles - $amortization
        $otherReinvestmentAsset = $otherReinvestmentAsset + $otherReinvestment
        [decimal]$totalAssets = $operatingCash + $otherOperatingAssets + $ppe + $intangibles + $OpeningGoodwill + $otherReinvestmentAsset + $ExcessAssets
        [decimal]$equity = $totalAssets - $operatingLiabilities - $debt
        [decimal]$balanceCheck = $totalAssets - ($operatingLiabilities + $debt + $equity)

        $schedule += [pscustomobject]@{
            Period=$period; Subscription=$subscription; Professional=$professional; Revenue=$revenue
            SBC=$sbc; CostsExSBC=$operatingCostsExSBC; OperatingIncome=$operatingIncome
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; DandA=$da; Capex=$capex
            WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; EndingDebt=$debt
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactors[$idx]; PV=$pvOwnerCashFlow
            NOL=$nol; OperatingCash=$operatingCash; OtherOperatingAssets=$otherOperatingAssets
            PPE=$ppe; Intangibles=$intangibles; Goodwill=$OpeningGoodwill
            OtherReinvestmentAsset=$otherReinvestmentAsset; ExcessAssets=$ExcessAssets
            TotalAssets=$totalAssets; OperatingLiabilities=$operatingLiabilities; Equity=$equity
            BalanceCheck=$balanceCheck; OpMargin=$opMargins[$idx]
        }
    }

    $last = $schedule[-1]
    [decimal]$period11Revenue = $last.Revenue * (1 + $Outcome.G)
    [decimal]$period11OperatingIncome = $period11Revenue * $opMargins[9]
    [decimal]$period11NOPAT = $period11OperatingIncome * (1 - $TaxRate)
    [decimal]$period11Interest = $last.EndingDebt * $RefinancingRate
    [decimal]$period11Pretax = $period11OperatingIncome - $period11Interest
    [decimal]$period11Tax = if ($period11Pretax -gt 0) { $period11Pretax * $TaxRate } else { 0 }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax
    [decimal]$period11NetInvestment = ($Outcome.G / $terminalR) * $period11NOPAT
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + ($BorrowingShare * $period11NetInvestment)
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $Outcome.G)
    [decimal]$pvTerminal = $terminalValue * $discountFactors[9]
    [decimal]$unflooredEquityValue = $pvCashFlows + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { 0 }
    [decimal]$unflooredPerShare = $unflooredEquityValue / $DilutedShares
    [decimal]$perShare = $equityValue / $DilutedShares

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Schedule=$schedule; DiscountRate=$DiscountRate
        BorrowingShare=$BorrowingShare; TerminalR=$terminalR; G=$Outcome.G
        Period11Revenue=$period11Revenue; Period11OperatingIncome=$period11OperatingIncome
        Period11NOPAT=$period11NOPAT; Period11NetIncome=$period11NetIncome
        Period11NetInvestment=$period11NetInvestment; Period11OwnerCashFlow=$period11OwnerCashFlow
        TerminalValue=$terminalValue; PVCashFlows=$pvCashFlows; PVTerminal=$pvTerminal
        ExcessAssets=$ExcessAssets; UnflooredEquityValue=$unflooredEquityValue
        EquityValue=$equityValue; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        ReinvestmentShareNOPAT=($Outcome.G / $terminalR); Period10Growth=(($last.Revenue / $schedule[-2].Revenue) - 1)
    }
}

function Fmt([decimal]$Value) { return $Value.ToString('0.0') }
function Fmt2([decimal]$Value) { return $Value.ToString('0.00') }
function Pct([decimal]$Value) { return ($Value * 100).ToString('0.00') + '%' }

# ----------------------------- Checks ---------------------------------------
# Known check: at 10%, two repeated discount steps equal 100 / 1.1 / 1.1.
[decimal[]]$knownFactors = Get-DiscountFactors -Rate 0.10 -Periods 2
[decimal]$knownPV = 100 * $knownFactors[1]
if ([decimal]::Round($knownPV, 6) -ne [decimal]82.644628) {
    throw "Repeated-multiplication discount-factor check failed: $knownPV"
}
[decimal]$probabilityCheck = $O5Probability
foreach ($outcome in $Outcomes) { $probabilityCheck = $probabilityCheck + $outcome.Probability }
if ($probabilityCheck -ne [decimal]1.00) { throw "Outcome probabilities do not total 1.00: $probabilityCheck" }

# ----------------------------- Run and print --------------------------------
$BaseResults = @()
$SensitivityResults = @()
foreach ($outcome in $Outcomes) {
    $base = Invoke-OutcomeValuation -Outcome $outcome
    $minus = Invoke-OutcomeValuation -Outcome $outcome -DiscountRate ($BaseDiscountRate - 0.01)
    $plus = Invoke-OutcomeValuation -Outcome $outcome -DiscountRate ($BaseDiscountRate + 0.01)
    $noBorrow = Invoke-OutcomeValuation -Outcome $outcome -BorrowingShare 0
    $held = Invoke-OutcomeValuation -Outcome $outcome -HoldPreFadeRatios
    $BaseResults += $base
    $SensitivityResults += [pscustomobject]@{
        ID=$outcome.ID; Minus100=$minus.PerShare; Plus100=$plus.PerShare
        NoBorrow=$noBorrow.PerShare; HeldRatios=$held.PerShare
        Minus100Unfloored=$minus.UnflooredPerShare; Plus100Unfloored=$plus.UnflooredPerShare
        NoBorrowUnfloored=$noBorrow.UnflooredPerShare; HeldUnfloored=$held.UnflooredPerShare
    }
}

[decimal]$weightedValue = 0
foreach ($outcome in $Outcomes) {
    $result = $BaseResults | Where-Object ID -eq $outcome.ID
    $weightedValue = $weightedValue + ($outcome.Probability * $result.PerShare)
}

[decimal]$openingInvestedCapital2026 = $OpeningDebt + $OpeningEquity - $ExcessAssets
[decimal]$openingInvestedCapital2025 = 1491 + 12964 - 10933.1
[decimal]$averageInvestedCapital = ($openingInvestedCapital2026 + $openingInvestedCapital2025) / 2
[decimal]$ttmNOPAT = 1493 * (1 - $TaxRate)
[decimal]$pastROIC = $ttmNOPAT / $averageInvestedCapital

Write-Output "KNOWN_CHECK|PV100_YEAR2_AT10=$(Fmt2 $knownPV)"
Write-Output "CONSTANTS|r=$(Pct $BaseDiscountRate)|Treasury=$(Pct $Treasury10Y)|ERP=$(Pct $EquityRiskPremium)|Shares=$(Fmt $DilutedShares)|MinOperatingCash=$(Fmt $MinimumOperatingCash)|ExcessAssets=$(Fmt $ExcessAssets)|L=$(Pct $DebtShare)|CurrentDebtRate=$(Pct $CurrentWeightedEffectiveDebtRate)|RefinanceRate=$(Pct $RefinancingRate)|PastROIC=$(Pct $pastROIC)|AdobeMargin=$(Pct $AdobeFY25OperatingMargin)|SalesforceMargin=$(Pct $SalesforceQ2FY27OperatingMargin)|ProbabilityCheck=$(Fmt2 $probabilityCheck)"
foreach ($result in $BaseResults) {
    Write-Output "OUTCOME|$($result.ID)|$($result.Name)|P10Growth=$(Pct $result.Period10Growth)|R=$(Pct $result.TerminalR)|g=$(Pct $result.G)|ReinvestNOPAT=$(Pct $result.ReinvestmentShareNOPAT)|PV10CF=$(Fmt $result.PVCashFlows)|PVTV=$(Fmt $result.PVTerminal)|Excess=$(Fmt $result.ExcessAssets)|UnflooredPS=$(Fmt2 $result.UnflooredPerShare)|PS=$(Fmt2 $result.PerShare)"
    Write-Output "Period|Subscription|Professional|Revenue|SBC|CostsExSBC|OpIncome|Interest|Tax|NetIncome|DandA|Capex|WCInv|OtherReinv|NetInv|NetBorrow|Debt|OwnerCF|DF|PV|NOL"
    foreach ($row in $result.Schedule) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}" -f `
            $row.Period,(Fmt $row.Subscription),(Fmt $row.Professional),(Fmt $row.Revenue),(Fmt $row.SBC),(Fmt $row.CostsExSBC),(Fmt $row.OperatingIncome),(Fmt $row.Interest),(Fmt $row.Tax),(Fmt $row.NetIncome),(Fmt $row.DandA),(Fmt $row.Capex),(Fmt $row.WCInvestment),(Fmt $row.OtherReinvestment),(Fmt $row.NetInvestment),(Fmt $row.NetBorrowing),(Fmt $row.EndingDebt),(Fmt $row.OwnerCashFlow),($row.DiscountFactor.ToString('0.000000')),(Fmt $row.PV),(Fmt $row.NOL))
        [decimal]$absoluteBalanceCheck = if ($row.BalanceCheck -lt 0) { -1 * $row.BalanceCheck } else { $row.BalanceCheck }
        if ($absoluteBalanceCheck -gt [decimal]0.0001) { throw "Balance sheet does not balance for $($result.ID), period $($row.Period)" }
    }
    Write-Output "BS_Period|OpCash|OtherOpAssets|PPE|Intangibles|Goodwill|OtherReinvAsset|ExcessAssets|TotalAssets|OpLiabilities|Debt|Equity|Check"
    foreach ($row in $result.Schedule) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}" -f `
            $row.Period,(Fmt $row.OperatingCash),(Fmt $row.OtherOperatingAssets),(Fmt $row.PPE),(Fmt $row.Intangibles),(Fmt $row.Goodwill),(Fmt $row.OtherReinvestmentAsset),(Fmt $row.ExcessAssets),(Fmt $row.TotalAssets),(Fmt $row.OperatingLiabilities),(Fmt $row.EndingDebt),(Fmt $row.Equity),(Fmt $row.BalanceCheck))
    }
    Write-Output "BS_P10|OpCash=$(Fmt $result.Schedule[-1].OperatingCash)|OtherOpAssets=$(Fmt $result.Schedule[-1].OtherOperatingAssets)|PPE=$(Fmt $result.Schedule[-1].PPE)|Intangibles=$(Fmt $result.Schedule[-1].Intangibles)|Goodwill=$(Fmt $result.Schedule[-1].Goodwill)|OtherReinvAsset=$(Fmt $result.Schedule[-1].OtherReinvestmentAsset)|ExcessAssets=$(Fmt $result.Schedule[-1].ExcessAssets)|TotalAssets=$(Fmt $result.Schedule[-1].TotalAssets)|OpLiabilities=$(Fmt $result.Schedule[-1].OperatingLiabilities)|Debt=$(Fmt $result.Schedule[-1].EndingDebt)|Equity=$(Fmt $result.Schedule[-1].Equity)|Check=$(Fmt $result.Schedule[-1].BalanceCheck)"
    Write-Output "TERMINAL|P11Revenue=$(Fmt $result.Period11Revenue)|P11OpIncome=$(Fmt $result.Period11OperatingIncome)|P11NOPAT=$(Fmt $result.Period11NOPAT)|P11NetIncome=$(Fmt $result.Period11NetIncome)|P11NetInv=$(Fmt $result.Period11NetInvestment)|P11OwnerCF=$(Fmt $result.Period11OwnerCashFlow)|TV=$(Fmt $result.TerminalValue)"
}
foreach ($sens in $SensitivityResults) {
    Write-Output "SENS|$($sens.ID)|Minus100=$(Fmt2 $sens.Minus100)|Plus100=$(Fmt2 $sens.Plus100)|NoBorrow=$(Fmt2 $sens.NoBorrow)|Held=$(Fmt2 $sens.HeldRatios)|HeldUnfloored=$(Fmt2 $sens.HeldUnfloored)"
}
Write-Output "O5_RECOVERY|CashAndMarketable=$(Fmt ($ReportedCash + $CurrentMarketableSecurities + $LongTermMarketableSecurities))|Strategic=$(Fmt ($StrategicInvestments * 0.50))|AR=$(Fmt ($AccountsReceivable * 0.80))|PPE=$(Fmt ($OpeningPPE * 0.40))|Prepaids=$(Fmt ($Prepaids * 0.20))|Intangibles=$(Fmt ($OpeningIntangibles * 0.10))|Other=$(Fmt ($OtherAssets * 0.25))|Gross=$(Fmt $GrossLiquidationRecovery)|WindDown=$(Fmt $WindDownCosts)|NetRecovery=$(Fmt $NetLiquidationRecovery)|Liabilities=$(Fmt $TotalLiabilities)|UnflooredEquity=$(Fmt $O5UnflooredEquity)|UnflooredPS=$(Fmt2 $O5UnflooredPerShare)|FlooredPS=0.00"
Write-Output "WEIGHTED_VALUE_PER_SHARE|$(Fmt2 $weightedValue)"
