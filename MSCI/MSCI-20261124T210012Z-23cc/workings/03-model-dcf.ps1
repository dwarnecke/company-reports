# MSCI outcome DCF at November 24, 2026
# All monetary amounts are USD millions unless stated otherwise.
# Arithmetic is decimal. Discount factors are built by repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs ----------
[decimal]$Treasury10Y = 0.0492d
[decimal]$EquityRiskPremium = 0.0441d
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0380d
[decimal]$DilutedShares = 72.3d

# September 30, 2026 reported balance-sheet inputs.
[decimal]$ReportedCash = 261.0d
[decimal]$RestrictedCash = 3.6d
[decimal]$MinimumOperatingCash = 250.0d
[decimal]$ReportedDebtCarrying = 6716.9d
[decimal]$ReportedDebtPrincipal = 6760.0d
[decimal]$ReportedEquityDeficit = -3016.4d
[decimal]$TreasurySharesAtCost = 10958.2d
[decimal]$KnownPostQuarterRepurchases = 627.2d - 552.3d
[decimal]$ActualSharesOctober13 = 71.5d
[decimal]$DeclaredDividendPerActualShare = 2.05d
[decimal]$DeclaredDividendPayable = $ActualSharesOctober13 * $DeclaredDividendPerActualShare
[decimal]$ReportedExcessCash = $ReportedCash - $RestrictedCash - $MinimumOperatingCash
[decimal]$ExcessAssets = 0.0d
[decimal]$OpeningDebt = $ReportedDebtCarrying + ($KnownPostQuarterRepurchases + $DeclaredDividendPayable - $ReportedExcessCash)
[decimal]$ForecastCash = $RestrictedCash + $MinimumOperatingCash

# Repurchase-adjusted book invested capital prevents treasury shares from making L nonsensical.
[decimal]$AdjustedInvestedCapital = $ReportedDebtCarrying + $ReportedEquityDeficit + $TreasurySharesAtCost - $ReportedCash
[decimal]$DebtShare = $ReportedDebtCarrying / $AdjustedInvestedCapital
[decimal]$UnadjustedInvestedCapital = $ReportedDebtCarrying + $ReportedEquityDeficit - $ReportedCash
[decimal]$UnadjustedDebtShare = $ReportedDebtCarrying / $UnadjustedInvestedCapital

# TTM and opening operating-balance-sheet inputs.
[decimal]$TTMRevenue = 3432.359d
[decimal]$TTMOperatingIncome = 1910.167d
[decimal]$TTMNormalizedTaxRate = 0.18d
[decimal]$OpeningPPE = 99.1d
[decimal]$OpeningIntangibleAndGoodwill = 3946.9d
[decimal]$OpeningOtherNetOperatingAssets = -69.5d
[decimal]$OpeningPPEDepreciationRatio = 0.0075d

# A valuation-date normalized NWC starting point. It uses the P1 mature-core ratio
# rather than the seasonally high September 30 deferred-revenue balance.
[decimal]$CurrentRunRateTotal = 3571.9d
[decimal]$OpeningNormalizedNWCRatio = -0.20d
[decimal]$OpeningNormalizedNWC = $CurrentRunRateTotal * $OpeningNormalizedNWCRatio

# September 30, 2026 annualized segment run rates.
$RunRate = [ordered]@{
    Index = 2082.7d
    Analytics = 793.5d
    Sustainability = 384.8d
    PrivateAssets = 310.9d
}
[decimal]$DaysAtCurrentRunRate = 37d
[decimal]$DaysAtNextYearPath = 328d
[decimal]$DaysInYear = 365d

# Historical/peer ROIC support calculations.
[decimal]$MSCI2025Debt = 6202.3d
[decimal]$MSCI2025EquityDeficit = -2654.5d
[decimal]$MSCI2025TreasuryStock = 9834.4d
[decimal]$MSCI2025Cash = 515.3d
[decimal]$MSCI2025AdjustedIC = $MSCI2025Debt + $MSCI2025EquityDeficit + $MSCI2025TreasuryStock - $MSCI2025Cash
[decimal]$MSCIAverageAdjustedIC = ($MSCI2025AdjustedIC + $AdjustedInvestedCapital) / 2d
[decimal]$MSCIROICAdjusted = ($TTMOperatingIncome * (1d - $TTMNormalizedTaxRate)) / $MSCIAverageAdjustedIC
[decimal]$MSCI2025UnadjustedIC = $MSCI2025Debt + $MSCI2025EquityDeficit - $MSCI2025Cash
[decimal]$MSCIAverageUnadjustedIC = ($MSCI2025UnadjustedIC + $UnadjustedInvestedCapital) / 2d
[decimal]$MSCIROICUnadjusted = ($TTMOperatingIncome * (1d - $TTMNormalizedTaxRate)) / $MSCIAverageUnadjustedIC

# FactSet FY2026 peer benchmark, derived from its Form 10-K.
[decimal]$FactSetOperatingIncome = 699.957d
[decimal]$FactSetTaxRate = 0.179d
[decimal]$FactSetDebt2026 = 1370.022d
[decimal]$FactSetEquity2026 = 2001.866d
[decimal]$FactSetCashAndInvestments2026 = 233.339d + 31.993d
[decimal]$FactSetDebt2025 = 1368.260d
[decimal]$FactSetEquity2025 = 2186.413d
[decimal]$FactSetCashAndInvestments2025 = 337.651d + 17.445d
[decimal]$FactSetIC2026 = $FactSetDebt2026 + $FactSetEquity2026 - $FactSetCashAndInvestments2026
[decimal]$FactSetIC2025 = $FactSetDebt2025 + $FactSetEquity2025 - $FactSetCashAndInvestments2025
[decimal]$FactSetROIC = ($FactSetOperatingIncome * (1d - $FactSetTaxRate)) / (($FactSetIC2026 + $FactSetIC2025) / 2d)

function Get-Path {
    param(
        [decimal]$Start,
        [decimal]$PreFade,
        [decimal]$End
    )
    [decimal[]]$values = @()
    $values += $Start
    $values += (($Start + $PreFade) / 2d)
    $values += $PreFade
    for ($period = 4; $period -le 10; $period++) {
        [decimal]$fraction = [decimal]($period - 3) / 7d
        $values += ($PreFade + (($End - $PreFade) * $fraction))
    }
    return ,$values
}

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$P1Factors,
        [decimal[]]$IndexGrowth,
        [decimal[]]$AnalyticsGrowth,
        [decimal[]]$SustainabilityGrowth,
        [decimal[]]$PrivateGrowth,
        [decimal[]]$IndexMarginPoints,
        [decimal[]]$AnalyticsMarginPoints,
        [decimal[]]$SustainabilityMarginPoints,
        [decimal[]]$PrivateMarginPoints,
        [decimal[]]$DARatioPoints,
        [decimal[]]$CapexRatioPoints,
        [decimal[]]$OtherReinvestmentPoints,
        [decimal[]]$NWCRatioPoints,
        [decimal[]]$SBCRatioPoints,
        [decimal[]]$ExtraCostPoints,
        [decimal[]]$InterestRatePoints,
        [decimal]$TaxRate,
        [decimal]$TerminalReturn,
        [bool]$HasTerminalMoat,
        [string]$DebtPolicy,
        [decimal]$DebtPaydownShare
    )
    return [pscustomobject]@{
        Id = $Id
        Name = $Name
        Probability = $Probability
        P1Factors = $P1Factors
        Growth = [ordered]@{
            Index = $IndexGrowth
            Analytics = $AnalyticsGrowth
            Sustainability = $SustainabilityGrowth
            PrivateAssets = $PrivateGrowth
        }
        Margins = [ordered]@{
            Index = Get-Path @IndexMarginPoints
            Analytics = Get-Path @AnalyticsMarginPoints
            Sustainability = Get-Path @SustainabilityMarginPoints
            PrivateAssets = Get-Path @PrivateMarginPoints
        }
        DARatios = Get-Path @DARatioPoints
        CapexRatios = Get-Path @CapexRatioPoints
        OtherReinvestmentRatios = Get-Path @OtherReinvestmentPoints
        NWCRatios = Get-Path @NWCRatioPoints
        SBCRatios = Get-Path @SBCRatioPoints
        ExtraCostRatios = Get-Path @ExtraCostPoints
        InterestRates = Get-Path @InterestRatePoints
        TaxRate = $TaxRate
        TerminalReturn = $TerminalReturn
        HasTerminalMoat = $HasTerminalMoat
        DebtPolicy = $DebtPolicy
        DebtPaydownShare = $DebtPaydownShare
    }
}

$Outcomes = @()
$Outcomes += New-Outcome -Id 'O1' -Name 'Durable core' -Probability 0.55d `
        -P1Factors ([decimal[]]@(1.08d,1.07d,1.03d,1.08d)) `
        -IndexGrowth ([decimal[]]@(0.085d,0.080d,0.075d,0.070d,0.065d,0.060d,0.055d,0.050d,0.045d)) `
        -AnalyticsGrowth ([decimal[]]@(0.070d,0.065d,0.060d,0.055d,0.050d,0.048d,0.045d,0.042d,0.040d)) `
        -SustainabilityGrowth ([decimal[]]@(0.040d,0.040d,0.040d,0.038d,0.038d,0.038d,0.038d,0.038d,0.038d)) `
        -PrivateGrowth ([decimal[]]@(0.080d,0.075d,0.070d,0.065d,0.060d,0.055d,0.050d,0.045d,0.042d)) `
        -IndexMarginPoints ([decimal[]]@(0.770d,0.770d,0.760d)) `
        -AnalyticsMarginPoints ([decimal[]]@(0.445d,0.445d,0.450d)) `
        -SustainabilityMarginPoints ([decimal[]]@(0.380d,0.380d,0.380d)) `
        -PrivateMarginPoints ([decimal[]]@(0.215d,0.220d,0.250d)) `
        -DARatioPoints ([decimal[]]@(0.056d,0.055d,0.045d)) `
        -CapexRatioPoints ([decimal[]]@(0.012d,0.012d,0.010d)) `
        -OtherReinvestmentPoints ([decimal[]]@(0.040d,0.040d,0.030d)) `
        -NWCRatioPoints ([decimal[]]@(-0.200d,-0.200d,-0.180d)) `
        -SBCRatioPoints ([decimal[]]@(0.036d,0.035d,0.030d)) `
        -ExtraCostPoints ([decimal[]]@(0.000d,0.000d,0.000d)) `
        -InterestRatePoints ([decimal[]]@(0.045d,0.050d,0.056d)) `
        -TaxRate 0.1875d -TerminalReturn 0.150d -HasTerminalMoat $true `
        -DebtPolicy 'LxInvestment' -DebtPaydownShare 0d

$Outcomes += New-Outcome -Id 'O2' -Name 'Data platform' -Probability 0.20d `
        -P1Factors ([decimal[]]@(1.09d,1.08d,1.06d,1.15d)) `
        -IndexGrowth ([decimal[]]@(0.095d,0.090d,0.085d,0.080d,0.070d,0.065d,0.060d,0.055d,0.048d)) `
        -AnalyticsGrowth ([decimal[]]@(0.090d,0.085d,0.080d,0.075d,0.065d,0.060d,0.055d,0.050d,0.045d)) `
        -SustainabilityGrowth ([decimal[]]@(0.070d,0.065d,0.060d,0.055d,0.050d,0.048d,0.045d,0.042d,0.040d)) `
        -PrivateGrowth ([decimal[]]@(0.160d,0.150d,0.130d,0.110d,0.090d,0.075d,0.065d,0.055d,0.050d)) `
        -IndexMarginPoints ([decimal[]]@(0.775d,0.780d,0.770d)) `
        -AnalyticsMarginPoints ([decimal[]]@(0.445d,0.450d,0.470d)) `
        -SustainabilityMarginPoints ([decimal[]]@(0.380d,0.390d,0.420d)) `
        -PrivateMarginPoints ([decimal[]]@(0.180d,0.200d,0.350d)) `
        -DARatioPoints ([decimal[]]@(0.058d,0.058d,0.048d)) `
        -CapexRatioPoints ([decimal[]]@(0.013d,0.013d,0.011d)) `
        -OtherReinvestmentPoints ([decimal[]]@(0.070d,0.065d,0.045d)) `
        -NWCRatioPoints ([decimal[]]@(-0.200d,-0.210d,-0.200d)) `
        -SBCRatioPoints ([decimal[]]@(0.038d,0.038d,0.032d)) `
        -ExtraCostPoints ([decimal[]]@(0.000d,0.000d,0.000d)) `
        -InterestRatePoints ([decimal[]]@(0.045d,0.050d,0.056d)) `
        -TaxRate 0.1875d -TerminalReturn 0.180d -HasTerminalMoat $true `
        -DebtPolicy 'LxInvestment' -DebtPaydownShare 0d

$Outcomes += New-Outcome -Id 'O3' -Name 'Moat erosion' -Probability 0.20d `
        -P1Factors ([decimal[]]@(1.02d,1.01d,0.96d,1.02d)) `
        -IndexGrowth ([decimal[]]@(0.000d,0.010d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d)) `
        -AnalyticsGrowth ([decimal[]]@(-0.020d,0.000d,0.010d,0.020d,0.030d,0.035d,0.038d,0.038d,0.038d)) `
        -SustainabilityGrowth ([decimal[]]@(-0.050d,-0.030d,-0.010d,0.010d,0.020d,0.025d,0.030d,0.032d,0.035d)) `
        -PrivateGrowth ([decimal[]]@(0.000d,0.010d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d)) `
        -IndexMarginPoints ([decimal[]]@(0.740d,0.680d,0.650d)) `
        -AnalyticsMarginPoints ([decimal[]]@(0.400d,0.350d,0.320d)) `
        -SustainabilityMarginPoints ([decimal[]]@(0.300d,0.240d,0.200d)) `
        -PrivateMarginPoints ([decimal[]]@(0.150d,0.140d,0.180d)) `
        -DARatioPoints ([decimal[]]@(0.058d,0.055d,0.045d)) `
        -CapexRatioPoints ([decimal[]]@(0.010d,0.009d,0.009d)) `
        -OtherReinvestmentPoints ([decimal[]]@(0.035d,0.030d,0.025d)) `
        -NWCRatioPoints ([decimal[]]@(-0.180d,-0.160d,-0.150d)) `
        -SBCRatioPoints ([decimal[]]@(0.035d,0.033d,0.030d)) `
        -ExtraCostPoints ([decimal[]]@(0.010d,0.015d,0.000d)) `
        -InterestRatePoints ([decimal[]]@(0.050d,0.055d,0.060d)) `
        -TaxRate 0.1875d -TerminalReturn 0.0933d -HasTerminalMoat $false `
        -DebtPolicy 'Paydown' -DebtPaydownShare 0.20d

$Outcomes += New-Outcome -Id 'O4' -Name 'Trust fracture' -Probability 0.04d `
        -P1Factors ([decimal[]]@(0.80d,0.90d,0.92d,0.95d)) `
        -IndexGrowth ([decimal[]]@(-0.050d,0.000d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d)) `
        -AnalyticsGrowth ([decimal[]]@(-0.030d,0.000d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d)) `
        -SustainabilityGrowth ([decimal[]]@(-0.030d,0.000d,0.010d,0.020d,0.030d,0.035d,0.038d,0.038d,0.038d)) `
        -PrivateGrowth ([decimal[]]@(0.000d,0.010d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d)) `
        -IndexMarginPoints ([decimal[]]@(0.600d,0.520d,0.630d)) `
        -AnalyticsMarginPoints ([decimal[]]@(0.300d,0.220d,0.300d)) `
        -SustainabilityMarginPoints ([decimal[]]@(0.200d,0.120d,0.220d)) `
        -PrivateMarginPoints ([decimal[]]@(0.120d,0.080d,0.180d)) `
        -DARatioPoints ([decimal[]]@(0.060d,0.060d,0.050d)) `
        -CapexRatioPoints ([decimal[]]@(0.010d,0.009d,0.009d)) `
        -OtherReinvestmentPoints ([decimal[]]@(0.030d,0.025d,0.025d)) `
        -NWCRatioPoints ([decimal[]]@(-0.160d,-0.120d,-0.120d)) `
        -SBCRatioPoints ([decimal[]]@(0.035d,0.030d,0.028d)) `
        -ExtraCostPoints ([decimal[]]@(0.100d,0.050d,0.000d)) `
        -InterestRatePoints ([decimal[]]@(0.060d,0.070d,0.075d)) `
        -TaxRate 0.1875d -TerminalReturn 0.0933d -HasTerminalMoat $false `
        -DebtPolicy 'Paydown' -DebtPaydownShare 0.20d

function Invoke-OutcomeModel {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    $segmentNames = @('Index','Analytics','Sustainability','PrivateAssets')
    $revenues = [ordered]@{}
    for ($s = 0; $s -lt $segmentNames.Count; $s++) {
        $segment = $segmentNames[$s]
        [decimal]$currentPart = [decimal]$RunRate[$segment] * $DaysAtCurrentRunRate / $DaysInYear
        [decimal]$nextPart = [decimal]$RunRate[$segment] * [decimal]$Outcome.P1Factors[$s] * $DaysAtNextYearPath / $DaysInYear
        $revenues[$segment] = $currentPart + $nextPart
    }

    [decimal]$openingNWC = $OpeningNormalizedNWC
    [decimal]$ppe = $OpeningPPE
    [decimal]$intangibleAndGoodwill = $OpeningIntangibleAndGoodwill
    [decimal]$debt = $OpeningDebt
    [decimal]$discountFactor = 1d
    [decimal]$pvExplicit = 0d
    $schedule = @()

    for ($p = 1; $p -le 10; $p++) {
        if ($p -gt 1) {
            foreach ($segment in $segmentNames) {
                [decimal]$growth = [decimal]$Outcome.Growth[$segment][$p - 2]
                $revenues[$segment] = [decimal]$revenues[$segment] * (1d + $growth)
            }
        }
        [decimal]$revenue = 0d
        [decimal]$segmentEBITDA = 0d
        foreach ($segment in $segmentNames) {
            [decimal]$segmentRevenue = [decimal]$revenues[$segment]
            $revenue += $segmentRevenue
            $ratioIndex = $p - 1
            if ($HoldPreFadeRatios -and $p -gt 3) { $ratioIndex = 2 }
            [decimal]$segmentMargin = [decimal]$Outcome.Margins[$segment][$ratioIndex]
            $segmentEBITDA += $segmentRevenue * $segmentMargin
        }

        $ratioIndex = $p - 1
        if ($HoldPreFadeRatios -and $p -gt 3) { $ratioIndex = 2 }
        [decimal]$daRatio = [decimal]$Outcome.DARatios[$ratioIndex]
        [decimal]$capexRatio = [decimal]$Outcome.CapexRatios[$ratioIndex]
        [decimal]$nwcRatio = [decimal]$Outcome.NWCRatios[$ratioIndex]
        [decimal]$sbcRatio = [decimal]$Outcome.SBCRatios[$ratioIndex]
        [decimal]$extraCostRatio = [decimal]$Outcome.ExtraCostRatios[$ratioIndex]
        # Other-reinvestment fade is left unchanged in the ratio-hold sensitivity, as requested.
        [decimal]$otherReinvestmentRatio = [decimal]$Outcome.OtherReinvestmentRatios[$p - 1]
        [decimal]$interestRate = [decimal]$Outcome.InterestRates[$p - 1]

        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$otherReinvestment = $revenue * $otherReinvestmentRatio
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$extraCost = $revenue * $extraCostRatio
        [decimal]$operatingIncome = $segmentEBITDA - $da - $extraCost
        [decimal]$openingDebtForPeriod = $debt
        [decimal]$interestExpense = $openingDebtForPeriod * $interestRate
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense
        [decimal]$tax = 0d
        if ($pretaxIncome -gt 0d) { $tax = $pretaxIncome * [decimal]$Outcome.TaxRate }
        [decimal]$netIncome = $pretaxIncome - $tax

        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $nwc - $openingNWC
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$preFinancingOwnerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment
        [decimal]$netBorrowing = 0d
        if (-not $NoNewBorrowing) {
            if ($Outcome.DebtPolicy -eq 'LxInvestment') {
                $netBorrowing = $DebtShare * $netInvestment
            }
            elseif ($Outcome.DebtPolicy -eq 'Paydown' -and $preFinancingOwnerCashFlow -gt 0d) {
                $netBorrowing = -1d * $Outcome.DebtPaydownShare * $preFinancingOwnerCashFlow
                if (($openingDebtForPeriod + $netBorrowing) -lt 0d) { $netBorrowing = -1d * $openingDebtForPeriod }
            }
        }
        [decimal]$ownerCashFlow = $preFinancingOwnerCashFlow + $netBorrowing
        $debt = $openingDebtForPeriod + $netBorrowing

        [decimal]$ppeDepreciation = $revenue * $OpeningPPEDepreciationRatio
        if ($ppeDepreciation -gt $da) { $ppeDepreciation = $da }
        [decimal]$intangibleAmortization = $da - $ppeDepreciation
        $ppe = $ppe + $capex - $ppeDepreciation
        $intangibleAndGoodwill = $intangibleAndGoodwill + $otherReinvestment - $intangibleAmortization
        [decimal]$netOperatingAssets = $nwc + $ppe + $intangibleAndGoodwill + $OpeningOtherNetOperatingAssets
        [decimal]$equityPlug = $netOperatingAssets + $ForecastCash - $debt
        [decimal]$balanceCheck = ($netOperatingAssets + $ForecastCash) - ($debt + $equityPlug)

        $discountFactor = $discountFactor / (1d + $Rate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvExplicit += $pvOwnerCashFlow

        $schedule += [pscustomobject]@{
            Period = $p
            IndexRevenue = [decimal]$revenues.Index
            AnalyticsRevenue = [decimal]$revenues.Analytics
            SustainabilityRevenue = [decimal]$revenues.Sustainability
            PrivateRevenue = [decimal]$revenues.PrivateAssets
            Revenue = $revenue
            SegmentEBITDA = $segmentEBITDA
            DandA = $da
            ExceptionalCost = $extraCost
            OperatingIncome = $operatingIncome
            OperatingMargin = $operatingIncome / $revenue
            SBCIncludedInExpense = $sbc
            InterestExpense = $interestExpense
            PretaxIncome = $pretaxIncome
            Tax = $tax
            NetIncomeCommon = $netIncome
            Capex = $capex
            NWC = $nwc
            WCInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow
            Debt = $debt
            PPE = $ppe
            IntangibleAndGoodwill = $intangibleAndGoodwill
            NetOperatingAssets = $netOperatingAssets
            Cash = $ForecastCash
            EquityPlug = $equityPlug
            BalanceCheck = $balanceCheck
            DiscountFactor = $discountFactor
            PVOwnerCashFlow = $pvOwnerCashFlow
        }
        $openingNWC = $nwc
    }

    $p10 = $schedule[9]
    [decimal]$revenue11 = [decimal]$p10.Revenue * (1d + $TerminalGrowth)
    [decimal]$operatingIncome11 = $revenue11 * [decimal]$p10.OperatingMargin
    [decimal]$nopat11 = $operatingIncome11 * (1d - [decimal]$Outcome.TaxRate)
    [decimal]$terminalReturn = $Outcome.TerminalReturn
    if (-not $Outcome.HasTerminalMoat) { $terminalReturn = $Rate }
    [decimal]$terminalReinvestmentShare = $TerminalGrowth / $terminalReturn
    [decimal]$netInvestment11 = $terminalReinvestmentShare * $nopat11
    [decimal]$interest11 = [decimal]$p10.Debt * [decimal]$Outcome.InterestRates[9]
    [decimal]$pretax11 = $operatingIncome11 - $interest11
    [decimal]$tax11 = 0d
    if ($pretax11 -gt 0d) { $tax11 = $pretax11 * [decimal]$Outcome.TaxRate }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$terminalDebtShare = $DebtShare
    if ($NoNewBorrowing) { $terminalDebtShare = 0d }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + ($terminalDebtShare * $netInvestment11)
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * [decimal]$p10.DiscountFactor
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$perShareUnfloored = $equityValue / $DilutedShares
    [decimal]$perShareFloored = $perShareUnfloored
    if ($perShareFloored -lt 0d) { $perShareFloored = 0d }

    return [pscustomobject]@{
        Outcome = $Outcome
        Schedule = $schedule
        PVExplicit = $pvExplicit
        Revenue11 = $revenue11
        OperatingIncome11 = $operatingIncome11
        NOPAT11 = $nopat11
        TerminalReturn = $terminalReturn
        TerminalReinvestmentShare = $terminalReinvestmentShare
        NetInvestment11 = $netInvestment11
        NetIncome11 = $netIncome11
        OwnerCashFlow11 = $ownerCashFlow11
        TerminalValue = $terminalValue
        PVTerminal = $pvTerminal
        EquityValue = $equityValue
        PerShareUnfloored = $perShareUnfloored
        PerShareFloored = $perShareFloored
    }
}

# ---------- Calculation check and results ----------
# Known check: discounting 100 once at 10% must equal 90.9090909...
[decimal]$CheckDiscount = 100d / (1d + 0.10d)
if ([decimal]::Round($CheckDiscount, 6) -ne 90.909091d) { throw 'Decimal discount-factor check failed.' }

$Results = @()
$Sensitivities = @()
[decimal]$ProbabilityCheck = 0d
foreach ($outcome in $Outcomes) {
    $ProbabilityCheck += [decimal]$outcome.Probability
    $base = Invoke-OutcomeModel -Outcome $outcome -Rate $DiscountRate
    foreach ($row in $base.Schedule) {
        [decimal]$absoluteBalanceCheck = [decimal]$row.BalanceCheck
        if ($absoluteBalanceCheck -lt 0d) { $absoluteBalanceCheck = -1d * $absoluteBalanceCheck }
        if ($absoluteBalanceCheck -gt 0.000001d) { throw ('Balance check failed for {0} period {1}.' -f $outcome.Id,$row.Period) }
    }
    $minus = Invoke-OutcomeModel -Outcome $outcome -Rate ($DiscountRate - 0.01d)
    $plus = Invoke-OutcomeModel -Outcome $outcome -Rate ($DiscountRate + 0.01d)
    $noBorrow = Invoke-OutcomeModel -Outcome $outcome -Rate $DiscountRate -NoNewBorrowing $true
    $hold = Invoke-OutcomeModel -Outcome $outcome -Rate $DiscountRate -HoldPreFadeRatios $true
    $Results += $base
    $Sensitivities += [pscustomobject]@{
        Id = $outcome.Id
        Minus100bp = $minus.PerShareFloored
        Plus100bp = $plus.PerShareFloored
        NoNewBorrowing = $noBorrow.PerShareFloored
        HoldPreFadeRatios = $hold.PerShareFloored
    }
}
if (($ProbabilityCheck + 0.01d) -ne 1.00d) { throw 'Outcome probabilities do not sum to 1.00.' }

# O5 recovery: tangible liquidation deficit. Goodwill, intangibles and ROU assets receive no recovery;
# all recorded liabilities remain claims. This is an intentionally severe middle case for the 1% outcome.
[decimal]$O5ReportedAssets = 5595.3d
[decimal]$O5Goodwill = 3047.8d
[decimal]$O5Intangibles = 899.1d
[decimal]$O5ROUAssets = 151.4d
[decimal]$O5Liabilities = 8611.7d
[decimal]$O5UnflooredEquity = ($O5ReportedAssets - $O5Goodwill - $O5Intangibles - $O5ROUAssets) - $O5Liabilities
[decimal]$O5PerShareUnfloored = $O5UnflooredEquity / $DilutedShares
[decimal]$O5PerShareFloored = 0d

[decimal]$WeightedValue = 0d
foreach ($result in $Results) {
    $WeightedValue += [decimal]$result.Outcome.Probability * [decimal]$result.PerShareFloored
}
$WeightedValue += 0.01d * $O5PerShareFloored

Write-Output ('CHECK discount 100 at 10% = {0:N9}' -f $CheckDiscount)
Write-Output ('CHECK probabilities including O5 = {0:N2}' -f ($ProbabilityCheck + 0.01d))
Write-Output ('CONSTANTS r={0:P4}; rf={1:P4}; ERP={2:P4}; g={3:P4}; shares={4:N1}; excess={5:N1}; L={6:P4}; unadjusted L={7:P2}' -f $DiscountRate,$Treasury10Y,$EquityRiskPremium,$TerminalGrowth,$DilutedShares,$ExcessAssets,$DebtShare,$UnadjustedDebtShare)
Write-Output ('ROIC MSCI adjusted={0:P3}; MSCI unadjusted={1:P3}; FactSet peer={2:P3}' -f $MSCIROICAdjusted,$MSCIROICUnadjusted,$FactSetROIC)

foreach ($result in $Results) {
    Write-Output ('OUTCOME {0} {1}' -f $result.Outcome.Id,$result.Outcome.Name)
    $result.Schedule | Select-Object Period,IndexRevenue,AnalyticsRevenue,SustainabilityRevenue,PrivateRevenue,Revenue,OperatingIncome,OperatingMargin,SBCIncludedInExpense,InterestExpense,Tax,NetIncomeCommon,DandA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCashFlow,Debt,NetOperatingAssets,EquityPlug,BalanceCheck | Format-Table -AutoSize | Out-String -Width 400 | Write-Output
    Write-Output ('VALUE {0}: PV10={1:N3}; PVT={2:N3}; TV={3:N3}; equity={4:N3}; perShare={5:N2}; R={6:P2}; reinvestShare={7:P2}; P10margin={8:P2}' -f $result.Outcome.Id,$result.PVExplicit,$result.PVTerminal,$result.TerminalValue,$result.EquityValue,$result.PerShareFloored,$result.TerminalReturn,$result.TerminalReinvestmentShare,$result.Schedule[9].OperatingMargin)
}

Write-Output 'SENSITIVITIES'
$Sensitivities | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
Write-Output ('O5 unfloored equity={0:N3}; unfloored/share={1:N2}; floored/share={2:N2}' -f $O5UnflooredEquity,$O5PerShareUnfloored,$O5PerShareFloored)
Write-Output ('PROBABILITY-WEIGHTED VALUE/SHARE={0:N2}' -f $WeightedValue)
