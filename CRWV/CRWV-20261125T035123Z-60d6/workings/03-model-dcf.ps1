# CoreWeave model-stage outcome DCF.
# All financial amounts are USD millions, except per-share values.
# All model arithmetic is [decimal]. Discount factors are built by repeated
# multiplication; [math]::Pow is intentionally not used.

# ------------------------- Inputs -----------------------------------------
[decimal]$Treasury10Year = 0.0491       # U.S. Treasury, 2026-11-24
[decimal]$EquityRiskPremium = 0.0441    # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$DiscountRate = $Treasury10Year + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0350
[decimal]$DebtCost = 0.0790
[decimal]$TaxRate = 0.2500
[decimal]$OpeningNol = 4300
[decimal]$DilutedShares = 614.125724

# September 30, 2026 balance sheet.
[decimal]$Cash = 4122
[decimal]$MarketableSecurities = 62
[decimal]$MinimumOperatingCash = 1000
[decimal]$ExcessAssets = $Cash + $MarketableSecurities - $MinimumOperatingCash
[decimal]$DebtCarryingAmount = 46873
[decimal]$FinanceLeaseDebt = 649
[decimal]$OpeningDebt = $DebtCarryingAmount + $FinanceLeaseDebt
[decimal]$BookEquity = 4025
[decimal]$InvestedCapital = $OpeningDebt + $BookEquity
[decimal]$DebtShare = $OpeningDebt / $InvestedCapital

# Opening net operating balance sheet. Operating leases are operating; their
# ROU asset and liability are contained in OtherOperatingCapital. Finance
# leases are financing and included in OpeningDebt.
[decimal]$OpeningNetPpe = 56778
[decimal]$OpeningOperatingNwc = 4280 + 937 + $MinimumOperatingCash - 2928 - 5641 - 10002
[decimal]$OpeningOtherOperatingCapital = $InvestedCapital - $OpeningNetPpe - $OpeningOperatingNwc

# Period 1 is 2026-11-24 to 2027-11-24. It blends 37 days of the annualized
# midpoint of Q4 2026 guidance with 328 days of outcome-specific next-year
# activity. FY26 revenue midpoint less 9M actual supplies Q4.
[decimal]$Fy26RevenueGuideMidpoint = 13150
[decimal]$NineMonth2026Revenue = 8314
[decimal]$TtmRevenue = 9886
[decimal]$Q4RevenueGuide = $Fy26RevenueGuideMidpoint - $NineMonth2026Revenue
[decimal]$Q4AnnualizedRevenue = $Q4RevenueGuide * 4
[decimal]$DaysOfQ4InPeriod1 = 37
[decimal]$DaysOf2027InPeriod1 = 328

# Restructuring recovery inputs.
[decimal]$BookAssets = 91481
[decimal]$BookLiabilities = 87456
[decimal]$PpeRecoveryHaircut = 0.10

$OutcomeInputs = [ordered]@{
    O1 = [ordered]@{
        Name = 'Durable platform'; Probability = [decimal]0.15; NextYearRevenue = [decimal]25000
        Growth = @([decimal]0, .40, .30, .24, .18, .14, .10, .08, .06, .05)
        OperatingMargin = @(.10, .20, .24, .27, .29, .30, .30, .30, .30, .30)
        Capex = @(40000, 40000, 36000, 32000, 28000, 24000, 22000, 21000, 21000, 22000)
        Depreciation = @(11000, 17000, 22000, 26000, 29000, 31000, 32000, 32000, 32000, 32000)
        WorkingCapitalInvestment = @(-6000, -3000, -1500, -500, 0, 300, 500, 600, 700, 800)
        OtherReinvestmentPct = @(.020, .020, .015, .010, .010, .0075, .0075, .005, .005, .005)
        StockCompPct = @(.040, .035, .030, .025, .022, .020, .020, .020, .020, .020)
        ReturnOnNewCapital = [decimal]0.1500
    }
    O2 = [ordered]@{
        Name = 'Contracted utility'; Probability = [decimal]0.40; NextYearRevenue = [decimal]23500
        Growth = @([decimal]0, .30, .23, .17, .12, .09, .07, .06, .05, .04)
        OperatingMargin = @(.10, .18, .21, .22, .22, .21, .20, .19, .185, .18)
        Capex = @(38000, 35000, 30000, 26000, 23000, 20000, 18000, 17000, 17000, 18000)
        Depreciation = @(11000, 16500, 21000, 24500, 27000, 28500, 29000, 29000, 28500, 28000)
        WorkingCapitalInvestment = @(-5500, -2000, -500, 0, 300, 500, 600, 700, 800, 900)
        OtherReinvestmentPct = @(.020, .015, .010, .010, .0075, .005, .005, .005, .005, .005)
        StockCompPct = @(.040, .038, .035, .032, .030, .028, .027, .025, .025, .025)
        ReturnOnNewCapital = $DiscountRate
    }
    O3 = [ordered]@{
        Name = 'Capacity glut'; Probability = [decimal]0.20; NextYearRevenue = [decimal]22000
        Growth = @([decimal]0, .20, .08, -.05, -.10, -.05, 0, .02, .03, .03)
        OperatingMargin = @(.06, .08, .05, 0, -.05, -.02, .01, .03, .04, .05)
        Capex = @(34000, 22000, 12000, 6000, 5000, 6000, 7000, 8000, 8500, 9000)
        Depreciation = @(10500, 15000, 18000, 18500, 17000, 14000, 11500, 10000, 9000, 8500)
        WorkingCapitalInvestment = @(-4500, -500, 2000, 3000, 2500, 1500, 500, 300, 300, 300)
        OtherReinvestmentPct = @(.015, .010, .005, 0, 0, 0, .0025, .005, .005, .005)
        StockCompPct = @(.040, .040, .040, .040, .040, .040, .035, .035, .030, .030)
        ReturnOnNewCapital = $DiscountRate
    }
    O4 = [ordered]@{
        Name = 'Delivery stall'; Probability = [decimal]0.15; NextYearRevenue = [decimal]17000
        Growth = @([decimal]0, .08, .18, .16, .12, .09, .07, .06, .05, .04)
        OperatingMargin = @(-.02, -.04, -.01, .03, .06, .08, .09, .10, .11, .11)
        Capex = @(28000, 30000, 28000, 25000, 22000, 19000, 17000, 16000, 16000, 17000)
        Depreciation = @(10000, 14000, 17500, 20000, 21500, 22000, 21500, 20500, 19500, 18500)
        WorkingCapitalInvestment = @(-2500, 1000, 1500, 1000, 500, 300, 300, 300, 300, 300)
        OtherReinvestmentPct = @(.020, .020, .015, .010, .010, .0075, .005, .005, .005, .005)
        StockCompPct = @(.050, .050, .045, .040, .038, .035, .035, .035, .035, .035)
        ReturnOnNewCapital = $DiscountRate
    }
}

# ------------------------- Functions --------------------------------------
function Convert-ToDecimalArray {
    param([object[]]$Values)
    [decimal[]]$Result = @()
    foreach ($Value in $Values) { $Result += [decimal]$Value }
    return $Result
}

function Get-PeriodOneRevenue {
    param([decimal]$NextYearRevenue)
    return (($DaysOfQ4InPeriod1 / [decimal]365) * $Q4AnnualizedRevenue) +
        (($DaysOf2027InPeriod1 / [decimal]365) * $NextYearRevenue)
}

function Invoke-OutcomeModel {
    param(
        [string]$Id,
        [System.Collections.IDictionary]$ModelInput,
        [decimal]$Rate = $DiscountRate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal[]]$Growth = Convert-ToDecimalArray $ModelInput.Growth
    [decimal[]]$Margins = Convert-ToDecimalArray $ModelInput.OperatingMargin
    [decimal[]]$Capex = Convert-ToDecimalArray $ModelInput.Capex
    [decimal[]]$Depreciation = Convert-ToDecimalArray $ModelInput.Depreciation
    [decimal[]]$WcInvestment = Convert-ToDecimalArray $ModelInput.WorkingCapitalInvestment
    [decimal[]]$OtherPct = Convert-ToDecimalArray $ModelInput.OtherReinvestmentPct
    [decimal[]]$SbcPct = Convert-ToDecimalArray $ModelInput.StockCompPct

    [decimal[]]$Revenue = [decimal[]]::new(10)
    $Revenue[0] = Get-PeriodOneRevenue ([decimal]$ModelInput.NextYearRevenue)
    $Growth[0] = ($Revenue[0] / $TtmRevenue) - 1
    for ($Index = 1; $Index -lt 10; $Index++) {
        $Revenue[$Index] = $Revenue[$Index - 1] * (1 + $Growth[$Index])
    }

    if ($HoldPreFadeRatios) {
        # Period 4 is the last explicit build/contract-conversion year. Hold its
        # operating margin and reinvestment ratios in periods 5-10.
        [int]$PreFadeIndex = 3
        [decimal]$CapexPct = $Capex[$PreFadeIndex] / $Revenue[$PreFadeIndex]
        [decimal]$DepreciationPct = $Depreciation[$PreFadeIndex] / $Revenue[$PreFadeIndex]
        [decimal]$WcPct = $WcInvestment[$PreFadeIndex] / $Revenue[$PreFadeIndex]
        for ($Index = 4; $Index -lt 10; $Index++) {
            $Margins[$Index] = $Margins[$PreFadeIndex]
            $Capex[$Index] = $Revenue[$Index] * $CapexPct
            $Depreciation[$Index] = $Revenue[$Index] * $DepreciationPct
            $WcInvestment[$Index] = $Revenue[$Index] * $WcPct
        }
    }

    [decimal]$OpeningDebtBalance = $OpeningDebt
    [decimal]$NetPpe = $OpeningNetPpe
    [decimal]$OperatingNwc = $OpeningOperatingNwc
    [decimal]$OtherOperatingCapital = $OpeningOtherOperatingCapital
    [decimal]$Nol = $OpeningNol
    [decimal]$DiscountDenominator = 1
    [decimal]$PvExplicit = 0
    $Schedule = @()

    for ($Index = 0; $Index -lt 10; $Index++) {
        [int]$Period = $Index + 1
        [decimal]$OperatingIncome = $Revenue[$Index] * $Margins[$Index]
        [decimal]$OperatingExpenseExDa = $Revenue[$Index] - $OperatingIncome - $Depreciation[$Index]
        [decimal]$StockComp = $Revenue[$Index] * $SbcPct[$Index]
        [decimal]$Interest = $OpeningDebtBalance * $DebtCost
        [decimal]$PretaxIncome = $OperatingIncome - $Interest
        [decimal]$TaxableIncome = 0
        [decimal]$Taxes = 0
        if ($PretaxIncome -gt 0) {
            if ($PretaxIncome -gt $Nol) {
                $TaxableIncome = $PretaxIncome - $Nol
                $Nol = 0
            } else {
                $Nol -= $PretaxIncome
            }
            $Taxes = $TaxableIncome * $TaxRate
        }
        [decimal]$NetIncome = $PretaxIncome - $Taxes
        [decimal]$OtherReinvestment = $Revenue[$Index] * $OtherPct[$Index]
        [decimal]$NetInvestment = $Capex[$Index] - $Depreciation[$Index] +
            $WcInvestment[$Index] + $OtherReinvestment
        [decimal]$NetBorrowing = $DebtShare * $NetInvestment
        if ($NoNewBorrowing -and $NetBorrowing -gt 0) { $NetBorrowing = 0 }
        if (($OpeningDebtBalance + $NetBorrowing) -lt 0) { $NetBorrowing = -$OpeningDebtBalance }
        [decimal]$EndingDebt = $OpeningDebtBalance + $NetBorrowing
        [decimal]$OwnerCashFlow = $NetIncome + $Depreciation[$Index] - $Capex[$Index] -
            $WcInvestment[$Index] - $OtherReinvestment + $NetBorrowing

        $DiscountDenominator *= (1 + $Rate)
        [decimal]$DiscountFactor = 1 / $DiscountDenominator
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PvExplicit += $PresentValue

        $NetPpe += $Capex[$Index] - $Depreciation[$Index]
        $OperatingNwc += $WcInvestment[$Index]
        $OtherOperatingCapital += $OtherReinvestment
        [decimal]$OperatingAssets = $NetPpe + $OperatingNwc + $OtherOperatingCapital
        [decimal]$OwnersBookCapital = $OperatingAssets - $EndingDebt
        [decimal]$FinancingSide = $EndingDebt + $OwnersBookCapital
        [decimal]$BalanceCheck = $OperatingAssets - $FinancingSide

        $Schedule += [pscustomobject]@{
            Period = $Period; Revenue = $Revenue[$Index]; Growth = $Growth[$Index]
            OperatingMargin = $Margins[$Index]; OperatingIncome = $OperatingIncome
            OperatingExpenseExDa = $OperatingExpenseExDa; StockComp = $StockComp
            Depreciation = $Depreciation[$Index]; Interest = $Interest
            PretaxIncome = $PretaxIncome; Taxes = $Taxes; NetIncome = $NetIncome
            Capex = $Capex[$Index]; WcInvestment = $WcInvestment[$Index]
            OtherReinvestment = $OtherReinvestment; NetInvestment = $NetInvestment
            NetBorrowing = $NetBorrowing; OwnerCashFlow = $OwnerCashFlow
            DiscountFactor = $DiscountFactor; PresentValue = $PresentValue
            NetPpe = $NetPpe; OperatingNwc = $OperatingNwc
            OtherOperatingCapital = $OtherOperatingCapital; OperatingAssets = $OperatingAssets
            EndingDebt = $EndingDebt; OwnersBookCapital = $OwnersBookCapital
            BalanceCheck = $BalanceCheck; RemainingNol = $Nol
        }
        $OpeningDebtBalance = $EndingDebt
    }

    [decimal]$TerminalR = [decimal]$ModelInput.ReturnOnNewCapital
    if ($Id -ne 'O1') { $TerminalR = $Rate }
    [decimal]$Period11Revenue = $Revenue[9] * (1 + $TerminalGrowth)
    [decimal]$Period11OperatingIncome = $Period11Revenue * $Margins[9]
    [decimal]$Period11Nopat = $Period11OperatingIncome * (1 - $TaxRate)
    [decimal]$Period11NetInvestment = ($TerminalGrowth / $TerminalR) * $Period11Nopat
    [decimal]$Period11Interest = $OpeningDebtBalance * $DebtCost
    [decimal]$Period11PretaxIncome = $Period11OperatingIncome - $Period11Interest
    [decimal]$Period11NetIncome = $Period11PretaxIncome * (1 - $TaxRate)
    [decimal]$Period11Borrowing = $DebtShare * $Period11NetInvestment
    if ($NoNewBorrowing -and $Period11Borrowing -gt 0) { $Period11Borrowing = 0 }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment + $Period11Borrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue / $DiscountDenominator
    [decimal]$EquityValueUnfloored = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$PerShareUnfloored = $EquityValueUnfloored / $DilutedShares
    [decimal]$EquityValueFloored = $EquityValueUnfloored
    if ($EquityValueFloored -lt 0) { $EquityValueFloored = 0 }
    [decimal]$PerShareFloored = $EquityValueFloored / $DilutedShares

    return [pscustomobject]@{
        Id = $Id; Name = $ModelInput.Name; Probability = [decimal]$ModelInput.Probability
        Rate = $Rate; TerminalR = $TerminalR; Schedule = $Schedule
        PvExplicit = $PvExplicit; Period11Revenue = $Period11Revenue
        Period11Nopat = $Period11Nopat; Period11NetInvestment = $Period11NetInvestment
        Period11ReinvestmentShare = $TerminalGrowth / $TerminalR
        Period11NetIncome = $Period11NetIncome; Period11Borrowing = $Period11Borrowing
        Period11OwnerCashFlow = $Period11OwnerCashFlow; TerminalValue = $TerminalValue
        PvTerminal = $PvTerminal; EquityValueUnfloored = $EquityValueUnfloored
        PerShareUnfloored = $PerShareUnfloored; PerShare = $PerShareFloored
    }
}

# Small known calculation required by protocol.
[decimal]$KnownDenominator = 1
for ($Index = 0; $Index -lt 2; $Index++) { $KnownDenominator *= [decimal]1.10 }
[decimal]$KnownPv = [decimal]121 / $KnownDenominator
if ([decimal]::Round($KnownPv, 8) -ne [decimal]100) {
    throw "Known repeated-multiplication discount check failed: $KnownPv"
}

# ------------------------- Run --------------------------------------------
$Results = [ordered]@{}
$Sensitivities = [ordered]@{}
foreach ($Entry in $OutcomeInputs.GetEnumerator()) {
    $Id = $Entry.Key
    $ModelInput = $Entry.Value
    $Results[$Id] = Invoke-OutcomeModel -Id $Id -ModelInput $ModelInput
    $Sensitivities[$Id] = [pscustomobject]@{
        Minus100 = Invoke-OutcomeModel -Id $Id -ModelInput $ModelInput -Rate ($DiscountRate - [decimal]0.01)
        Plus100 = Invoke-OutcomeModel -Id $Id -ModelInput $ModelInput -Rate ($DiscountRate + [decimal]0.01)
        NoBorrowing = Invoke-OutcomeModel -Id $Id -ModelInput $ModelInput -NoNewBorrowing
        HoldRatios = Invoke-OutcomeModel -Id $Id -ModelInput $ModelInput -HoldPreFadeRatios
    }
}

[decimal]$RestructuringUnflooredEquity = $BookAssets - ($OpeningNetPpe * $PpeRecoveryHaircut) - $BookLiabilities
[decimal]$RestructuringUnflooredPerShare = $RestructuringUnflooredEquity / $DilutedShares
[decimal]$ProbabilityTotal = 0
[decimal]$ProbabilityWeightedPerShare = 0
foreach ($Result in $Results.Values) {
    $ProbabilityTotal += $Result.Probability
    $ProbabilityWeightedPerShare += $Result.Probability * $Result.PerShare
}
$ProbabilityTotal += [decimal]0.10
if ($ProbabilityTotal -ne [decimal]1.00) { throw "Probabilities do not sum to 1.00." }
# O5 floored value is zero, so it adds nothing to the weighted value.

# Historical ROIC checks, using financing debt plus equity/preferred capital.
[decimal]$Fy24InvestedCapital = 7926 + 92 - 414 + 1722
[decimal]$Fy25InvestedCapital = 21373 + 254 + 3335
[decimal]$Fy25AverageInvestedCapital = ($Fy24InvestedCapital + $Fy25InvestedCapital) / 2
[decimal]$TtmAverageInvestedCapital = ($Fy25InvestedCapital + $InvestedCapital) / 2
[decimal]$Fy24Roic = (324 * (1 - $TaxRate)) / $Fy24InvestedCapital
[decimal]$Fy25Roic = -46 / $Fy25AverageInvestedCapital
[decimal]$TtmRoic = -76 / $TtmAverageInvestedCapital

Write-Output ("Known check: PV of 121 in two years at 10% = {0:N2}" -f $KnownPv)
Write-Output ("r={0:P2}; Treasury={1:P2}; ERP={2:P2}; g={3:P2}; L={4:P4}; shares={5:N6}m; excess assets=USD {6:N0}m" -f $DiscountRate,$Treasury10Year,$EquityRiskPremium,$TerminalGrowth,$DebtShare,$DilutedShares,$ExcessAssets)
Write-Output ("Opening operating balance sheet: net PPE={0:N0}; operating NWC={1:N0}; other operating capital={2:N0}; total={3:N0}; debt+equity={4:N0}" -f $OpeningNetPpe,$OpeningOperatingNwc,$OpeningOtherOperatingCapital,($OpeningNetPpe+$OpeningOperatingNwc+$OpeningOtherOperatingCapital),$InvestedCapital)
Write-Output ("Historical ROIC: FY24={0:P2}; FY25={1:P2}; TTM Sep-26={2:P2}" -f $Fy24Roic,$Fy25Roic,$TtmRoic)
foreach ($Result in $Results.Values) {
    Write-Output ""
    Write-Output ("{0} {1}: PV explicit={2:N0}; PV terminal={3:N0}; equity={4:N0}; per share={5:N2}; unfloored={6:N2}; R={7:P2}; P11 reinvestment/NOPAT={8:P2}" -f $Result.Id,$Result.Name,$Result.PvExplicit,$Result.PvTerminal,$Result.EquityValueUnfloored,$Result.PerShare,$Result.PerShareUnfloored,$Result.TerminalR,$Result.Period11ReinvestmentShare)
    $Result.Schedule | Format-Table Period,@{L='Rev';E={"{0:N0}" -f $_.Revenue}},@{L='Grow';E={"{0:P1}" -f $_.Growth}},@{L='OpM';E={"{0:P1}" -f $_.OperatingMargin}},@{L='EBIT';E={"{0:N0}" -f $_.OperatingIncome}},@{L='NI';E={"{0:N0}" -f $_.NetIncome}},@{L='D&A';E={"{0:N0}" -f $_.Depreciation}},@{L='Capex';E={"{0:N0}" -f $_.Capex}},@{L='WCinv';E={"{0:N0}" -f $_.WcInvestment}},@{L='Other';E={"{0:N0}" -f $_.OtherReinvestment}},@{L='Borrow';E={"{0:N0}" -f $_.NetBorrowing}},@{L='OwnerCF';E={"{0:N0}" -f $_.OwnerCashFlow}},@{L='Debt';E={"{0:N0}" -f $_.EndingDebt}},@{L='BScheck';E={"{0:N2}" -f $_.BalanceCheck}} -AutoSize | Out-String | Write-Output
    $Sensitivity = $Sensitivities[$Result.Id]
    Write-Output ("Sensitivity/share: r-100={0:N2}; r+100={1:N2}; no borrowing={2:N2}; hold P4 ratios={3:N2}" -f $Sensitivity.Minus100.PerShare,$Sensitivity.Plus100.PerShare,$Sensitivity.NoBorrowing.PerShare,$Sensitivity.HoldRatios.PerShare)
}
Write-Output ""
Write-Output ("O5 Capital restructuring: 10% PPE haircut unfloored equity={0:N0}; unfloored/share={1:N2}; floored/share=0.00" -f $RestructuringUnflooredEquity,$RestructuringUnflooredPerShare)
Write-Output ("Probability total={0:N2}; probability-weighted value/share={1:N2}" -f $ProbabilityTotal,$ProbabilityWeightedPerShare)
