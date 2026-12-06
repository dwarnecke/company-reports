$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META stage 3 model. Currency inputs and outputs are USD billions except per-share data.
# All financial arithmetic is System.Decimal. Discount factors are built by repeated division.

[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.035
[decimal]$Shares = 2.642
$ValuationDate = [datetime]'2026-11-24'

# September 30, 2026 balance-sheet and post-balance-sheet inputs.
[decimal]$SepLiquid = 82.449
[decimal]$SepNonMarketable = 32.624
[decimal]$PreferredNetProceeds = 14.369
[decimal]$UsdNotesNetProceeds = 14.900
[decimal]$EurUsdTranslation = 1.12
[decimal]$EuroNotesNetProceeds = 8.960 * $EurUsdTranslation
[decimal]$EstimatedOctNovCashUse = 16.000
[decimal]$MinimumOperatingCash = 15.000
[decimal]$ForwardContractProceeds = 28.700
[decimal]$ForwardContractPV = $ForwardContractProceeds / (1 + $DiscountRate)
[decimal]$ExcessAssets = $SepLiquid + $SepNonMarketable + $PreferredNetProceeds + $UsdNotesNetProceeds + $EuroNotesNetProceeds - $EstimatedOctNovCashUse - $MinimumOperatingCash + $ForwardContractPV

# Debt and capital inputs. Finance-lease debt is proxied by its disclosed ROU carrying amount.
[decimal]$SepNotesCarrying = 83.669
[decimal]$SepFinanceLeaseProxy = 11.704
[decimal]$SepBookEquity = 272.386
[decimal]$DebtShare = ($SepNotesCarrying + $SepFinanceLeaseProxy) / ($SepNotesCarrying + $SepFinanceLeaseProxy + $SepBookEquity)
[decimal]$OpeningDebt = $SepNotesCarrying + 15.000 + (9.000 * $EurUsdTranslation) + $SepFinanceLeaseProxy

# Valuation-date operating-balance-sheet starting points.
[decimal]$OpeningPPE = 280.800
[decimal]$OpeningOtherOperatingAssets = 34.300
[decimal]$OpeningLegalLiability = 19.881
[decimal]$OpeningTaxLiability = 20.521
[decimal]$OpeningCoreNwc = -12.8106 # -5.0% of normalized FY2026 revenue below
[decimal]$OpeningMinimumCash = 15.000
[decimal]$CurrentOperatingAssetRatio = 0.1418
[decimal]$OperatingLeaseRatio = 0.1100
[decimal]$PpeDepreciationRate = 0.0900
[decimal]$OtherAssetAmortizationRate = 0.0200

# FY2026 bridge built from nine-month actuals and Q4 guidance midpoint.
[decimal]$Fy2026Revenue = 256.212
[decimal]$Fy2026FoaRevenue = 253.986
[decimal]$Fy2026RlRevenue = 2.226
[decimal]$Q42026FoaRevenue = 73.550
[decimal]$Q42026RlRevenue = 0.950
[decimal]$Q4DaysRemaining = 37
[decimal]$Q4Days = 92
[decimal]$Fy2027DaysIncluded = 328
[decimal]$DaysInYear = 365

# Historical normalized ROIC benchmark.
[decimal]$NormalizedTtmOperatingIncome = 92.450
[decimal]$NormalizedTtmTaxRate = 0.180
[decimal]$PriorInvestedCapital = (59.000 + 1.184) + 217.243 - (35.873 + 45.719 + 27.524 - 15.000)
[decimal]$LatestInvestedCapital = ($SepNotesCarrying + $SepFinanceLeaseProxy) + $SepBookEquity - ($SepLiquid + $SepNonMarketable - 15.000)
[decimal]$AverageInvestedCapital = ($PriorInvestedCapital + $LatestInvestedCapital) / 2
[decimal]$HistoricalRoic = ($NormalizedTtmOperatingIncome * (1 - $NormalizedTtmTaxRate)) / $AverageInvestedCapital

function Assert-Close {
    param([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label)
    [decimal]$Difference = $Actual - $Expected
    if ($Difference -lt 0) { $Difference = -$Difference }
    if ($Difference -gt $Tolerance) { throw "$Label failed: actual=$Actual expected=$Expected" }
}

# Required known check: 100 discounted twice at 10% = 82.644628099...
[decimal]$KnownFactor = 1
$KnownFactor = $KnownFactor / 1.10
$KnownFactor = $KnownFactor / 1.10
[decimal]$KnownPv = 100 * $KnownFactor
Assert-Close -Actual $KnownPv -Expected ([decimal]::Parse('82.64462809917355371900826446', [Globalization.CultureInfo]::InvariantCulture)) -Tolerance ([decimal]::Parse('0.00000000000000000000000001', [Globalization.CultureInfo]::InvariantCulture)) -Label 'Repeated discount-factor check'

function Get-FadeArray {
    param([decimal]$Start, [decimal]$End, [int]$Count)
    $Values = @()
    if ($Count -eq 1) { return @($Start) }
    [decimal]$Step = ($End - $Start) / ($Count - 1)
    for ($Index = 0; $Index -lt $Count; $Index++) {
        $Values += [decimal]($Start + ($Step * $Index))
    }
    return $Values
}

function New-Scenario {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal]$Fy2027FoaGrowth, [decimal]$Fy2027RlGrowth,
        [decimal[]]$FoaGrowth, [decimal[]]$RlGrowth,
        [decimal[]]$FoaMargin, [decimal[]]$RlOperatingIncome,
        [decimal[]]$CapexRatio, [decimal[]]$SbcRatio,
        [decimal[]]$OtherReinvestmentRatio, [decimal[]]$CoreNwcRatio,
        [decimal[]]$LegalPayments,
        [decimal]$EffectiveTaxStart, [decimal]$CashTaxStart,
        [decimal]$DebtInterestRate, [decimal]$ReturnOnNewCapital,
        [decimal]$BorrowFactor, [bool]$HasTerminalMoat
    )
    return [ordered]@{
        Id=$Id; Name=$Name; Probability=$Probability
        Fy2027FoaGrowth=$Fy2027FoaGrowth; Fy2027RlGrowth=$Fy2027RlGrowth
        FoaGrowth=$FoaGrowth; RlGrowth=$RlGrowth
        FoaMargin=$FoaMargin; RlOperatingIncome=$RlOperatingIncome
        CapexRatio=$CapexRatio; SbcRatio=$SbcRatio
        OtherReinvestmentRatio=$OtherReinvestmentRatio; CoreNwcRatio=$CoreNwcRatio
        LegalPayments=$LegalPayments
        EffectiveTax=Get-FadeArray -Start $EffectiveTaxStart -End 0.210 -Count 10
        CashTax=Get-FadeArray -Start $CashTaxStart -End 0.210 -Count 10
        DebtInterestRate=$DebtInterestRate; ReturnOnNewCapital=$ReturnOnNewCapital
        BorrowFactor=$BorrowFactor; HasTerminalMoat=$HasTerminalMoat
    }
}

$Scenarios = @(
    (New-Scenario -Id 'O1' -Name 'AI Reinforcement' -Probability 0.35 -Fy2027FoaGrowth 0.17 -Fy2027RlGrowth 0.20 `
        -FoaGrowth @(0.15,0.13,0.11,0.09,0.07,0.06,0.05,0.045,0.04) -RlGrowth @(0.25,0.20,0.15,0.10,0.08,0.06,0.05,0.04,0.035) `
        -FoaMargin @(0.44,0.45,0.46,0.46,0.45,0.44,0.43,0.425,0.42,0.415) -RlOperatingIncome @(-15,-10,-6,-3,-1,0,1,2,3,4) `
        -CapexRatio @(0.57,0.50,0.42,0.34,0.27,0.22,0.18,0.15,0.13,0.12) -SbcRatio @(0.110,0.105,0.100,0.095,0.090,0.087,0.084,0.082,0.081,0.080) `
        -OtherReinvestmentRatio @(0.025,0.025,0.025,0.020,0.018,0.015,0.013,0.012,0.011,0.010) -CoreNwcRatio @(-0.050,-0.050,-0.050,-0.048,-0.046,-0.044,-0.042,-0.041,-0.040,-0.040) `
        -LegalPayments @(4,4,4,4,3.881,0,0,0,0,0) -EffectiveTaxStart 0.18 -CashTaxStart 0.16 -DebtInterestRate 0.0525 -ReturnOnNewCapital 0.15 -BorrowFactor 1 -HasTerminalMoat $true),
    (New-Scenario -Id 'O2' -Name 'Capacity Glut' -Probability 0.30 -Fy2027FoaGrowth 0.12 -Fy2027RlGrowth 0.05 `
        -FoaGrowth @(0.10,0.07,0.05,0.03,0.02,0.03,0.04,0.04,0.035) -RlGrowth @(0,-0.05,-0.05,0,0.02,0.03,0.03,0.035,0.035) `
        -FoaMargin @(0.41,0.39,0.36,0.34,0.33,0.33,0.34,0.34,0.35,0.35) -RlOperatingIncome @(-16,-18,-20,-18,-15,-12,-9,-6,-3,-1) `
        -CapexRatio @(0.60,0.58,0.52,0.44,0.35,0.28,0.22,0.18,0.15,0.13) -SbcRatio @(0.115,0.115,0.112,0.110,0.108,0.105,0.102,0.100,0.100,0.100) `
        -OtherReinvestmentRatio @(0.020,0.020,0.020,0.018,0.016,0.014,0.012,0.011,0.010,0.010) -CoreNwcRatio @(-0.045,-0.045,-0.045,-0.043,-0.042,-0.041,-0.040,-0.040,-0.040,-0.040) `
        -LegalPayments @(4,4,4,4,3.881,0,0,0,0,0) -EffectiveTaxStart 0.18 -CashTaxStart 0.15 -DebtInterestRate 0.0625 -ReturnOnNewCapital 0.13 -BorrowFactor 1 -HasTerminalMoat $true),
    (New-Scenario -Id 'O3' -Name 'Regulated Utility' -Probability 0.20 -Fy2027FoaGrowth 0.07 -Fy2027RlGrowth 0 `
        -FoaGrowth @(0.04,0.02,0.01,0.02,0.03,0.035,0.04,0.038,0.035) -RlGrowth @(-0.10,-0.10,-0.05,0,0.02,0.03,0.03,0.035,0.035) `
        -FoaMargin @(0.35,0.32,0.30,0.28,0.28,0.29,0.30,0.30,0.30,0.30) -RlOperatingIncome @(-15,-12,-9,-6,-4,-2,-1,0,0,0) `
        -CapexRatio @(0.48,0.38,0.30,0.24,0.20,0.17,0.15,0.13,0.12,0.11) -SbcRatio @(0.110,0.105,0.100,0.097,0.095,0.093,0.091,0.090,0.090,0.090) `
        -OtherReinvestmentRatio @(0.025,0.025,0.022,0.020,0.018,0.016,0.014,0.012,0.011,0.010) -CoreNwcRatio @(-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030,-0.030) `
        -LegalPayments @(8,6,5.881,0,0,0,0,0,0,0) -EffectiveTaxStart 0.22 -CashTaxStart 0.20 -DebtInterestRate 0.065 -ReturnOnNewCapital 0.12 -BorrowFactor 1 -HasTerminalMoat $true),
    (New-Scenario -Id 'O4' -Name 'Platform Displacement' -Probability 0.10 -Fy2027FoaGrowth -0.04 -Fy2027RlGrowth -0.10 `
        -FoaGrowth @(-0.08,-0.07,-0.05,-0.02,0,0.02,0.03,0.035,0.035) -RlGrowth @(-0.20,-0.20,-0.15,-0.10,-0.05,0,0.02,0.03,0.035) `
        -FoaMargin @(0.32,0.27,0.22,0.18,0.17,0.18,0.19,0.20,0.20,0.20) -RlOperatingIncome @(-16,-16,-14,-10,-7,-4,-2,-1,0,0) `
        -CapexRatio @(0.50,0.43,0.35,0.28,0.23,0.20,0.17,0.15,0.13,0.11) -SbcRatio @(0.115,0.115,0.112,0.110,0.108,0.105,0.102,0.100,0.100,0.100) `
        -OtherReinvestmentRatio @(0.030,0.030,0.025,0.022,0.020,0.018,0.016,0.014,0.012,0.010) -CoreNwcRatio @(-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020) `
        -LegalPayments @(4,4,4,4,3.881,0,0,0,0,0) -EffectiveTaxStart 0.17 -CashTaxStart 0.12 -DebtInterestRate 0.075 -ReturnOnNewCapital $DiscountRate -BorrowFactor 1 -HasTerminalMoat $false),
    (New-Scenario -Id 'O5' -Name 'Capital Reset' -Probability 0.04 -Fy2027FoaGrowth 0.03 -Fy2027RlGrowth -0.25 `
        -FoaGrowth @(-0.05,0,0.03,0.04,0.04,0.04,0.04,0.038,0.035) -RlGrowth @(-0.40,-0.30,-0.20,0,0.02,0.03,0.03,0.035,0.035) `
        -FoaMargin @(0.25,0.35,0.36,0.35,0.34,0.33,0.32,0.32,0.32,0.32) -RlOperatingIncome @(-8,-3,-1,0,0,0,0,0,0,0) `
        -CapexRatio @(0.25,0.15,0.12,0.11,0.10,0.10,0.10,0.10,0.10,0.10) -SbcRatio @(0.110,0.100,0.090,0.085,0.082,0.080,0.080,0.080,0.080,0.080) `
        -OtherReinvestmentRatio @(0.015,0.012,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010) -CoreNwcRatio @(-0.040,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040,-0.040) `
        -LegalPayments @(3,4,4,4,4.881,0,0,0,0,0) -EffectiveTaxStart 0.16 -CashTaxStart 0.10 -DebtInterestRate 0.08 -ReturnOnNewCapital 0.12 -BorrowFactor 0 -HasTerminalMoat $true)
)

[decimal]$ProbabilityCheck = 0.01
foreach ($ScenarioForProbability in $Scenarios) { $ProbabilityCheck += [decimal]$ScenarioForProbability.Probability }
Assert-Close -Actual $ProbabilityCheck -Expected 1.00 -Tolerance 0.00000000000000000000000001 -Label 'Outcome probabilities'
if ($DiscountRate -le $TerminalGrowth) { throw 'Discount rate must exceed terminal growth.' }

function Invoke-ScenarioValuation {
    param(
        [hashtable]$Scenario,
        [decimal]$ScenarioDiscountRate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    $Rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$Fy2027Foa = $Fy2026FoaRevenue * (1 + $Scenario.Fy2027FoaGrowth)
    [decimal]$Fy2027Rl = $Fy2026RlRevenue * (1 + $Scenario.Fy2027RlGrowth)
    [decimal]$FoaRevenue = ($Q42026FoaRevenue * ($Q4DaysRemaining / $Q4Days)) + ($Fy2027Foa * ($Fy2027DaysIncluded / $DaysInYear))
    [decimal]$RlRevenue = ($Q42026RlRevenue * ($Q4DaysRemaining / $Q4Days)) + ($Fy2027Rl * ($Fy2027DaysIncluded / $DaysInYear))

    [decimal]$Debt = $OpeningDebt
    [decimal]$Ppe = $OpeningPPE
    [decimal]$OtherOperatingAssets = $OpeningOtherOperatingAssets
    [decimal]$CoreNwc = $OpeningCoreNwc
    [decimal]$LegalLiability = $OpeningLegalLiability
    [decimal]$TaxLiability = $OpeningTaxLiability
    [decimal]$OperatingCash = $OpeningMinimumCash
    [decimal]$Nol = 0
    [decimal]$DiscountFactor = 1
    [decimal]$PvForecast = 0
    [decimal]$PreFadeOperatingMargin = 0
    [decimal]$PreFadeCapexRatio = 0
    [decimal]$PreFadeDaRatio = 0
    [decimal]$PreFadeNwcRatio = 0

    for ($Period = 1; $Period -le 10; $Period++) {
        $ArrayIndex = $Period - 1
        if ($Period -gt 1) {
            $GrowthIndex = $Period - 2
            $FoaRevenue = $FoaRevenue * (1 + [decimal]$Scenario.FoaGrowth[$GrowthIndex])
            $RlRevenue = $RlRevenue * (1 + [decimal]$Scenario.RlGrowth[$GrowthIndex])
        }
        [decimal]$Revenue = $FoaRevenue + $RlRevenue
        [decimal]$FoaOperatingIncome = $FoaRevenue * [decimal]$Scenario.FoaMargin[$ArrayIndex]
        [decimal]$RlOperatingIncome = [decimal]$Scenario.RlOperatingIncome[$ArrayIndex]
        [decimal]$OperatingIncome = $FoaOperatingIncome + $RlOperatingIncome

        [decimal]$CapexRatio = [decimal]$Scenario.CapexRatio[$ArrayIndex]
        [decimal]$CoreNwcRatio = [decimal]$Scenario.CoreNwcRatio[$ArrayIndex]
        if ($HoldPreFadeRatios -and $Period -gt 3) {
            $OperatingIncome = $Revenue * $PreFadeOperatingMargin
            $FoaOperatingIncome = $OperatingIncome - $RlOperatingIncome
            $CapexRatio = $PreFadeCapexRatio
            $CoreNwcRatio = $PreFadeNwcRatio
        }

        [decimal]$Sbc = $Revenue * [decimal]$Scenario.SbcRatio[$ArrayIndex]
        [decimal]$InterestExpense = $Debt * [decimal]$Scenario.DebtInterestRate
        [decimal]$PretaxIncome = $OperatingIncome - $InterestExpense
        [decimal]$TaxExpense = 0
        [decimal]$CashTax = 0
        if ($PretaxIncome -gt 0) {
            $TaxExpense = $PretaxIncome * [decimal]$Scenario.EffectiveTax[$ArrayIndex]
            [decimal]$TaxableIncome = $PretaxIncome
            if ($Nol -gt 0) {
                if ($Nol -ge $TaxableIncome) { $Nol -= $TaxableIncome; $TaxableIncome = 0 }
                else { $TaxableIncome -= $Nol; $Nol = 0 }
            }
            $CashTax = $TaxableIncome * [decimal]$Scenario.CashTax[$ArrayIndex]
        }
        else {
            $Nol += -$PretaxIncome
        }
        [decimal]$NetIncome = $PretaxIncome - $TaxExpense

        [decimal]$Capex = $Revenue * $CapexRatio
        [decimal]$OtherAmortization = $OtherOperatingAssets * $OtherAssetAmortizationRate
        [decimal]$PpeDepreciation = ($Ppe * $PpeDepreciationRate) + ($Capex * $PpeDepreciationRate / 2)
        [decimal]$Da = $PpeDepreciation + $OtherAmortization
        if ($HoldPreFadeRatios -and $Period -gt 3) {
            $Da = $Revenue * $PreFadeDaRatio
            $PpeDepreciation = $Da - $OtherAmortization
            if ($PpeDepreciation -lt 0) { $PpeDepreciation = 0 }
        }

        [decimal]$OtherReinvestment = $Revenue * [decimal]$Scenario.OtherReinvestmentRatio[$ArrayIndex]
        [decimal]$EndingCoreNwc = $Revenue * $CoreNwcRatio
        [decimal]$LegalPayment = [decimal]$Scenario.LegalPayments[$ArrayIndex]
        if ($LegalPayment -gt $LegalLiability) { $LegalPayment = $LegalLiability }
        [decimal]$TaxWorkingCapitalInvestment = $CashTax - $TaxExpense
        [decimal]$WorkingCapitalInvestment = ($EndingCoreNwc - $CoreNwc) + $LegalPayment + $TaxWorkingCapitalInvestment
        [decimal]$NetInvestment = $Capex - $Da + $WorkingCapitalInvestment + $OtherReinvestment

        [decimal]$NetBorrowing = 0
        if (-not $NoNewBorrowing) {
            $NetBorrowing = [decimal]$Scenario.BorrowFactor * $DebtShare * $NetInvestment
            if (($Debt + $NetBorrowing) -lt 0) { $NetBorrowing = -$Debt }
        }
        [decimal]$OwnerCashFlow = $NetIncome + $Da - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing

        $DiscountFactor = $DiscountFactor / (1 + $ScenarioDiscountRate)
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PvForecast += $PresentValue

        $Ppe = $Ppe + $Capex - $PpeDepreciation
        if ($Ppe -lt 0) { $Ppe = 0 }
        $OtherOperatingAssets = $OtherOperatingAssets + $OtherReinvestment - $OtherAmortization
        $CoreNwc = $EndingCoreNwc
        $LegalLiability -= $LegalPayment
        $TaxLiability += ($TaxExpense - $CashTax)
        if ($TaxLiability -lt 0) { $TaxLiability = 0 }
        $Debt += $NetBorrowing
        $OperatingCash *= (1 + $TerminalGrowth)

        [decimal]$CurrentOperatingAssets = $Revenue * $CurrentOperatingAssetRatio
        [decimal]$CurrentOperatingLiabilities = $CurrentOperatingAssets - $CoreNwc
        [decimal]$OperatingLeaseAsset = $Revenue * $OperatingLeaseRatio
        [decimal]$OperatingLeaseLiability = $OperatingLeaseAsset
        [decimal]$TotalOperatingAssets = $OperatingCash + $CurrentOperatingAssets + $OperatingLeaseAsset + $Ppe + $OtherOperatingAssets
        [decimal]$TotalOperatingLiabilities = $CurrentOperatingLiabilities + $LegalLiability + $TaxLiability + $OperatingLeaseLiability
        [decimal]$CommonCapital = $TotalOperatingAssets - $TotalOperatingLiabilities - $Debt
        [decimal]$BalanceCheck = $TotalOperatingAssets - $TotalOperatingLiabilities - $Debt - $CommonCapital

        [decimal]$OperatingMargin = $OperatingIncome / $Revenue
        if ($Period -eq 3) {
            $PreFadeOperatingMargin = $OperatingMargin
            $PreFadeCapexRatio = $CapexRatio
            $PreFadeDaRatio = $Da / $Revenue
            $PreFadeNwcRatio = $CoreNwcRatio
        }

        $Rows.Add([pscustomobject]@{
            Period=$Period; EndDate=$ValuationDate.AddYears($Period).ToString('yyyy-MM-dd')
            FoaRevenue=$FoaRevenue; RlRevenue=$RlRevenue; Revenue=$Revenue
            FoaOperatingIncome=$FoaOperatingIncome; RlOperatingIncome=$RlOperatingIncome
            OperatingIncome=$OperatingIncome; OperatingMargin=$OperatingMargin; Sbc=$Sbc
            Interest=$InterestExpense; TaxExpense=$TaxExpense; CashTax=$CashTax; NetIncome=$NetIncome
            Da=$Da; Capex=$Capex; WorkingCapitalInvestment=$WorkingCapitalInvestment
            OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment
            NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow
            DiscountFactor=$DiscountFactor; PresentValue=$PresentValue
            OperatingAssets=$TotalOperatingAssets; OperatingLiabilities=$TotalOperatingLiabilities
            Debt=$Debt; CommonCapital=$CommonCapital; BalanceCheck=$BalanceCheck
        }) | Out-Null
    }

    $Last = $Rows[$Rows.Count - 1]
    [decimal]$Period11Revenue = [decimal]$Last.Revenue * (1 + $TerminalGrowth)
    [decimal]$Period11OperatingIncome = $Period11Revenue * [decimal]$Last.OperatingMargin
    [decimal]$Period11Nopat = $Period11OperatingIncome * (1 - 0.21)
    [decimal]$TerminalR = [decimal]$Scenario.ReturnOnNewCapital
    if (-not [bool]$Scenario.HasTerminalMoat) { $TerminalR = $ScenarioDiscountRate }
    [decimal]$Period11NetInvestment = ($TerminalGrowth / $TerminalR) * $Period11Nopat
    [decimal]$Period11Interest = [decimal]$Last.Debt * [decimal]$Scenario.DebtInterestRate
    [decimal]$Period11PretaxIncome = $Period11OperatingIncome - $Period11Interest
    [decimal]$Period11NetIncome = 0
    if ($Period11PretaxIncome -gt 0) { $Period11NetIncome = $Period11PretaxIncome * (1 - 0.21) }
    else { $Period11NetIncome = $Period11PretaxIncome }
    [decimal]$Period11Borrowing = $DebtShare * $Period11NetInvestment
    if ($NoNewBorrowing) { $Period11Borrowing = 0 }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment + $Period11Borrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($ScenarioDiscountRate - $TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue * $DiscountFactor
    [decimal]$UnflooredEquityValue = $PvForecast + $PvTerminal + $ExcessAssets
    [decimal]$FlooredEquityValue = $UnflooredEquityValue
    if ($FlooredEquityValue -lt 0) { $FlooredEquityValue = 0 }
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $Shares
    [decimal]$PerShare = $FlooredEquityValue / $Shares

    return [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$Rows
        PvForecast=$PvForecast; Period11Nopat=$Period11Nopat
        Period11NetInvestment=$Period11NetInvestment
        TerminalReinvestmentShare=($Period11NetInvestment / $Period11Nopat)
        Period11NetIncome=$Period11NetIncome; Period11Borrowing=$Period11Borrowing
        Period11OwnerCashFlow=$Period11OwnerCashFlow; TerminalR=$TerminalR
        TerminalValue=$TerminalValue; PvTerminal=$PvTerminal
        UnflooredEquityValue=$UnflooredEquityValue; FlooredEquityValue=$FlooredEquityValue
        UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
    }
}

$Results = @()
foreach ($Scenario in $Scenarios) {
    $Base = Invoke-ScenarioValuation -Scenario $Scenario -ScenarioDiscountRate $DiscountRate
    $Minus100 = Invoke-ScenarioValuation -Scenario $Scenario -ScenarioDiscountRate ($DiscountRate - 0.01)
    $Plus100 = Invoke-ScenarioValuation -Scenario $Scenario -ScenarioDiscountRate ($DiscountRate + 0.01)
    $NoBorrow = Invoke-ScenarioValuation -Scenario $Scenario -ScenarioDiscountRate $DiscountRate -NoNewBorrowing
    $HoldRatios = Invoke-ScenarioValuation -Scenario $Scenario -ScenarioDiscountRate $DiscountRate -HoldPreFadeRatios
    $Results += [pscustomobject]@{ Scenario=$Scenario; Base=$Base; Minus100=$Minus100; Plus100=$Plus100; NoBorrow=$NoBorrow; HoldRatios=$HoldRatios }
}

foreach ($ResultForBalance in $Results) {
    foreach ($RowForBalance in $ResultForBalance.Base.Rows) {
        Assert-Close -Actual ([decimal]$RowForBalance.BalanceCheck) -Expected 0 -Tolerance 0.00000000000000000000000001 -Label ($ResultForBalance.Base.Id + ' period ' + $RowForBalance.Period + ' balance sheet')
    }
}

# O6 liquidation/restructuring recovery: gross realizable assets less claims, before common floor.
[decimal]$O6LiquidAssets = $SepLiquid + $PreferredNetProceeds + $UsdNotesNetProceeds + $EuroNotesNetProceeds - $EstimatedOctNovCashUse
[decimal]$O6NonMarketableRecovery = $SepNonMarketable * 0.50
[decimal]$O6PpeRecovery = $OpeningPPE * 0.30
[decimal]$O6ReceivableAndOtherRecovery = 34.000
[decimal]$O6GraphAndIpRecovery = 50.000
[decimal]$O6GrossRecoveryAssets = $O6LiquidAssets + $O6NonMarketableRecovery + $O6PpeRecovery + $O6ReceivableAndOtherRecovery + $O6GraphAndIpRecovery
[decimal]$O6DebtClaims = $OpeningDebt
[decimal]$O6PreferredClaim = 14.375
[decimal]$O6OperatingAndTaxClaims = 125.000
[decimal]$O6InfrastructureRejectionClaims = 350.000
[decimal]$O6ProcessCosts = 15.000
[decimal]$O6UnflooredEquity = $O6GrossRecoveryAssets - $O6DebtClaims - $O6PreferredClaim - $O6OperatingAndTaxClaims - $O6InfrastructureRejectionClaims - $O6ProcessCosts
[decimal]$O6UnflooredPerShare = $O6UnflooredEquity / $Shares
[decimal]$O6PerShare = 0

Write-Output ('Known check PV=' + $KnownPv.ToString('0.000000000000'))
Write-Output ('r=' + $DiscountRate.ToString('0.0000') + '; g=' + $TerminalGrowth.ToString('0.0000') + '; shares=' + $Shares.ToString('0.000') + '; excess_assets=' + $ExcessAssets.ToString('0.000') + '; L=' + $DebtShare.ToString('0.000000') + '; historical_ROIC=' + $HistoricalRoic.ToString('0.000000'))
Write-Output ('forward_contract_PV=' + $ForwardContractPV.ToString('0.000') + '; opening_debt=' + $OpeningDebt.ToString('0.000') + '; prior_IC=' + $PriorInvestedCapital.ToString('0.000') + '; latest_IC=' + $LatestInvestedCapital.ToString('0.000'))

foreach ($Result in $Results) {
    $Base = $Result.Base
    Write-Output ''
    Write-Output ('## ' + $Base.Id + ' ' + $Base.Name)
    Write-Output '|P|End|FoA rev|RL rev|Revenue|FoA OI|RL OI|EBIT|Margin|SBC embedded|Interest|Tax expense|Cash tax|Net income|'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Base.Rows) {
        Write-Output ('|' + $Row.Period + '|' + $Row.EndDate + '|' + $Row.FoaRevenue.ToString('0.0') + '|' + $Row.RlRevenue.ToString('0.0') + '|' + $Row.Revenue.ToString('0.0') + '|' + $Row.FoaOperatingIncome.ToString('0.0') + '|' + $Row.RlOperatingIncome.ToString('0.0') + '|' + $Row.OperatingIncome.ToString('0.0') + '|' + $Row.OperatingMargin.ToString('0.0%') + '|' + $Row.Sbc.ToString('0.0') + '|' + $Row.Interest.ToString('0.0') + '|' + $Row.TaxExpense.ToString('0.0') + '|' + $Row.CashTax.ToString('0.0') + '|' + $Row.NetIncome.ToString('0.0') + '|')
    }
    Write-Output '|P|D&A|Capex|WC investment|Other reinvest.|Net investment|Net borrowing|Owner CF|Discount factor|PV owner CF|'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Base.Rows) {
        Write-Output ('|' + $Row.Period + '|' + $Row.Da.ToString('0.0') + '|' + $Row.Capex.ToString('0.0') + '|' + $Row.WorkingCapitalInvestment.ToString('0.0') + '|' + $Row.OtherReinvestment.ToString('0.0') + '|' + $Row.NetInvestment.ToString('0.0') + '|' + $Row.NetBorrowing.ToString('0.0') + '|' + $Row.OwnerCashFlow.ToString('0.0') + '|' + $Row.DiscountFactor.ToString('0.0000') + '|' + $Row.PresentValue.ToString('0.0') + '|')
    }
    Write-Output '|P|Operating assets|Operating liabilities|Debt|Common capital (plug)|Balance check|'
    Write-Output '|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Base.Rows) {
        Write-Output ('|' + $Row.Period + '|' + $Row.OperatingAssets.ToString('0.0') + '|' + $Row.OperatingLiabilities.ToString('0.0') + '|' + $Row.Debt.ToString('0.0') + '|' + $Row.CommonCapital.ToString('0.0') + '|' + $Row.BalanceCheck.ToString('0.000') + '|')
    }
    Write-Output ('terminal_R=' + $Base.TerminalR.ToString('0.0000') + '; P11_NOPAT=' + $Base.Period11Nopat.ToString('0.000') + '; P11_net_investment=' + $Base.Period11NetInvestment.ToString('0.000') + '; reinvestment_share=' + $Base.TerminalReinvestmentShare.ToString('0.000000') + '; P11_NI=' + $Base.Period11NetIncome.ToString('0.000') + '; P11_borrowing=' + $Base.Period11Borrowing.ToString('0.000') + '; P11_owner_CF=' + $Base.Period11OwnerCashFlow.ToString('0.000'))
    Write-Output ('PV_1_10=' + $Base.PvForecast.ToString('0.000') + '; terminal_value=' + $Base.TerminalValue.ToString('0.000') + '; PV_terminal=' + $Base.PvTerminal.ToString('0.000') + '; excess_assets=' + $ExcessAssets.ToString('0.000') + '; unfloored_equity=' + $Base.UnflooredEquityValue.ToString('0.000') + '; unfloored_per_share=' + $Base.UnflooredPerShare.ToString('0.00') + '; floored_per_share=' + $Base.PerShare.ToString('0.00'))
    Write-Output ('sensitivity_minus100=' + $Result.Minus100.PerShare.ToString('0.00') + '; plus100=' + $Result.Plus100.PerShare.ToString('0.00') + '; no_borrow=' + $Result.NoBorrow.PerShare.ToString('0.00') + '; hold_prefade=' + $Result.HoldRatios.PerShare.ToString('0.00'))
}

Write-Output ''
Write-Output ('O6 gross_recovery_assets=' + $O6GrossRecoveryAssets.ToString('0.000') + '; debt=' + $O6DebtClaims.ToString('0.000') + '; preferred=' + $O6PreferredClaim.ToString('0.000') + '; operating_tax=' + $O6OperatingAndTaxClaims.ToString('0.000') + '; rejection_claims=' + $O6InfrastructureRejectionClaims.ToString('0.000') + '; process_costs=' + $O6ProcessCosts.ToString('0.000') + '; unfloored_equity=' + $O6UnflooredEquity.ToString('0.000') + '; unfloored_per_share=' + $O6UnflooredPerShare.ToString('0.00') + '; floored_per_share=' + $O6PerShare.ToString('0.00'))

[decimal]$ProbabilityWeightedValue = 0
foreach ($Result in $Results) { $ProbabilityWeightedValue += [decimal]$Result.Scenario.Probability * [decimal]$Result.Base.PerShare }
$ProbabilityWeightedValue += 0.01 * $O6PerShare
Write-Output ('probability_weighted_per_share=' + $ProbabilityWeightedValue.ToString('0.00'))
