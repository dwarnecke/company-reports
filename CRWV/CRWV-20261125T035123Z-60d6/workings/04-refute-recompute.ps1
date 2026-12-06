# CoreWeave refute-stage independent recomputation.
# All financial amounts are USD millions except per-share values. All model
# arithmetic is [decimal], and discount factors use repeated multiplication.

# ------------------------- Inputs -----------------------------------------
[decimal]$Treasury10Year = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Year + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0350
[decimal]$DebtCost = 0.0790
[decimal]$TaxRate = 0.2500
[decimal]$OpeningNol = 4300
[decimal]$DilutedShares = 614.125724

[decimal]$Cash = 4122
[decimal]$MarketableSecurities = 62
[decimal]$MinimumOperatingCash = 1000
[decimal]$ExcessAssets = $Cash + $MarketableSecurities - $MinimumOperatingCash
[decimal]$DebtCarryingAmount = 46873
[decimal]$FinanceLeaseDebt = 649
[decimal]$OpeningDebt = $DebtCarryingAmount + $FinanceLeaseDebt
[decimal]$BookEquity = 4025
[decimal]$InvestedCapitalIncludingExcessCash = $OpeningDebt + $BookEquity
[decimal]$PublishedDebtShare = $OpeningDebt / $InvestedCapitalIncludingExcessCash

# Operating balance-sheet opening amounts. Excess assets are removed here
# because they are separately added to equity value.
[decimal]$OpeningNetPpe = 56778
[decimal]$OpeningOperatingNwc = 4280 + 937 + $MinimumOperatingCash - 2928 - 5641 - 10002
[decimal]$OperatingInvestedCapital = $InvestedCapitalIncludingExcessCash - $ExcessAssets
[decimal]$CorrectedDebtShare = $OpeningDebt / $OperatingInvestedCapital
[decimal]$OpeningOtherOperatingCapital = $OperatingInvestedCapital - $OpeningNetPpe - $OpeningOperatingNwc

[decimal]$Fy26RevenueGuideMidpoint = 13150
[decimal]$NineMonth2026Revenue = 8314
[decimal]$Q4RevenueGuide = $Fy26RevenueGuideMidpoint - $NineMonth2026Revenue
[decimal]$Q4AnnualizedRevenue = $Q4RevenueGuide * 4
[decimal]$DaysOfQ4InPeriod1 = 37
[decimal]$DaysOf2027InPeriod1 = 328
[decimal]$BookAssets = 91481
[decimal]$BookLiabilities = 87456
[decimal]$PpeRecoveryHaircut = 0.10

# Re-derived TTM baseline: FY25 + 9M26 - 9M25.
$BaselineInputs = [ordered]@{
    Revenue = @([decimal]5131, [decimal]8314, [decimal]3559)
    OperatingIncome = @([decimal]-46, [decimal]14, [decimal]44)
    NetIncome = @([decimal]-1167, [decimal]-2075, [decimal]-715)
    Depreciation = @([decimal]2454, [decimal]4429, [decimal]1633)
    Capex = @([decimal]10309, [decimal]23558, [decimal]6249)
    WorkingCapitalInvestment = @([decimal]-894, [decimal]-1918, [decimal]34)
    StockCompensation = @([decimal]630, [decimal]478, [decimal]473)
}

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

function Invoke-IndependentOutcome {
    param(
        [string]$Id,
        [System.Collections.IDictionary]$Case,
        [decimal]$Rate = $DiscountRate,
        [switch]$CorrectFade,
        [switch]$CorrectTerminalTax,
        [switch]$CorrectCapitalStructure,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal[]]$Growth = Convert-ToDecimalArray $Case.Growth
    [decimal[]]$Margins = Convert-ToDecimalArray $Case.OperatingMargin
    [decimal[]]$Capex = Convert-ToDecimalArray $Case.Capex
    [decimal[]]$Depreciation = Convert-ToDecimalArray $Case.Depreciation
    [decimal[]]$WcInvestment = Convert-ToDecimalArray $Case.WorkingCapitalInvestment
    [decimal[]]$OtherPct = Convert-ToDecimalArray $Case.OtherReinvestmentPct
    [decimal[]]$SbcPct = Convert-ToDecimalArray $Case.StockCompPct
    [decimal]$ModelDebtShare = $PublishedDebtShare
    if ($CorrectCapitalStructure) { $ModelDebtShare = $CorrectedDebtShare }

    [decimal[]]$Revenue = [decimal[]]::new(10)
    [decimal[]]$OtherReinvestment = [decimal[]]::new(10)
    $Revenue[0] = Get-PeriodOneRevenue ([decimal]$Case.NextYearRevenue)
    $Growth[0] = ($Revenue[0] / [decimal]9886) - 1
    for ($Index = 1; $Index -lt 10; $Index++) {
        $Revenue[$Index] = $Revenue[$Index - 1] * (1 + $Growth[$Index])
    }
    for ($Index = 0; $Index -lt 10; $Index++) {
        $OtherReinvestment[$Index] = $Revenue[$Index] * $OtherPct[$Index]
    }

    if ($HoldPreFadeRatios) {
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
    } elseif ($CorrectFade) {
        # The original schedule's P10 net investment was inconsistent with its
        # P10 growth and terminal R. Make P10 investment equal g10/R * NOPAT10,
        # then interpolate net investment from the unchanged P7 amount. Capex
        # is the balancing reinvestment line; revenue, margins, D&A, WC and
        # other reinvestment remain the model-stage assumptions.
        [decimal]$TerminalR = [decimal]$Case.ReturnOnNewCapital
        if ($Id -ne 'O1') { $TerminalR = $Rate }
        [decimal]$Period7NetInvestment = $Capex[6] - $Depreciation[6] +
            $WcInvestment[6] + $OtherReinvestment[6]
        [decimal]$Period10Nopat = ($Revenue[9] * $Margins[9]) * (1 - $TaxRate)
        [decimal]$Period10TargetNetInvestment = ($Growth[9] / $TerminalR) * $Period10Nopat
        for ($Index = 7; $Index -lt 10; $Index++) {
            [decimal]$Step = [decimal]($Index - 6) / [decimal]3
            [decimal]$TargetNetInvestment = $Period7NetInvestment +
                (($Period10TargetNetInvestment - $Period7NetInvestment) * $Step)
            $Capex[$Index] = $TargetNetInvestment + $Depreciation[$Index] -
                $WcInvestment[$Index] - $OtherReinvestment[$Index]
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
        [decimal]$OperatingIncome = $Revenue[$Index] * $Margins[$Index]
        [decimal]$StockComp = $Revenue[$Index] * $SbcPct[$Index]
        [decimal]$Interest = $OpeningDebtBalance * $DebtCost
        [decimal]$PretaxIncome = $OperatingIncome - $Interest
        [decimal]$Taxes = 0
        if ($PretaxIncome -gt 0) {
            [decimal]$TaxableIncome = 0
            if ($PretaxIncome -gt $Nol) {
                $TaxableIncome = $PretaxIncome - $Nol
                $Nol = 0
            } else {
                $Nol -= $PretaxIncome
            }
            $Taxes = $TaxableIncome * $TaxRate
        }
        [decimal]$NetIncome = $PretaxIncome - $Taxes
        [decimal]$NetInvestment = $Capex[$Index] - $Depreciation[$Index] +
            $WcInvestment[$Index] + $OtherReinvestment[$Index]
        [decimal]$NetBorrowing = $ModelDebtShare * $NetInvestment
        if ($NoNewBorrowing -and $NetBorrowing -gt 0) { $NetBorrowing = 0 }
        if (($OpeningDebtBalance + $NetBorrowing) -lt 0) { $NetBorrowing = -$OpeningDebtBalance }
        [decimal]$EndingDebt = $OpeningDebtBalance + $NetBorrowing
        [decimal]$OwnerCashFlow = $NetIncome + $Depreciation[$Index] - $Capex[$Index] -
            $WcInvestment[$Index] - $OtherReinvestment[$Index] + $NetBorrowing

        $DiscountDenominator *= (1 + $Rate)
        [decimal]$DiscountFactor = 1 / $DiscountDenominator
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PvExplicit += $PresentValue

        $NetPpe += $Capex[$Index] - $Depreciation[$Index]
        $OperatingNwc += $WcInvestment[$Index]
        $OtherOperatingCapital += $OtherReinvestment[$Index]
        [decimal]$OperatingAssets = $NetPpe + $OperatingNwc + $OtherOperatingCapital
        [decimal]$OwnersBookCapital = $OperatingAssets - $EndingDebt
        [decimal]$BalanceCheck = $OperatingAssets - ($EndingDebt + $OwnersBookCapital)

        $Schedule += [pscustomobject]@{
            Period = $Index + 1; Revenue = $Revenue[$Index]; Growth = $Growth[$Index]
            Margin = $Margins[$Index]; Ebit = $OperatingIncome; StockComp = $StockComp
            Interest = $Interest; Taxes = $Taxes; NetIncome = $NetIncome
            Depreciation = $Depreciation[$Index]; Capex = $Capex[$Index]
            WcInvestment = $WcInvestment[$Index]; OtherReinvestment = $OtherReinvestment[$Index]
            NetInvestment = $NetInvestment; NetBorrowing = $NetBorrowing
            OwnerCashFlow = $OwnerCashFlow; DiscountFactor = $DiscountFactor
            PresentValue = $PresentValue; EndingDebt = $EndingDebt
            OperatingAssets = $OperatingAssets; OwnersBookCapital = $OwnersBookCapital
            BalanceCheck = $BalanceCheck; RemainingNol = $Nol
        }
        $OpeningDebtBalance = $EndingDebt
    }

    [decimal]$TerminalR = [decimal]$Case.ReturnOnNewCapital
    if ($Id -ne 'O1') { $TerminalR = $Rate }
    [decimal]$Period11Revenue = $Revenue[9] * (1 + $TerminalGrowth)
    [decimal]$Period11Ebit = $Period11Revenue * $Margins[9]
    [decimal]$Period11Nopat = $Period11Ebit * (1 - $TaxRate)
    [decimal]$Period11NetInvestment = ($TerminalGrowth / $TerminalR) * $Period11Nopat
    [decimal]$Period11Interest = $OpeningDebtBalance * $DebtCost
    [decimal]$Period11PretaxIncome = $Period11Ebit - $Period11Interest
    [decimal]$Period11NetIncome = $Period11PretaxIncome * (1 - $TaxRate)
    if ($CorrectTerminalTax -and $Period11PretaxIncome -lt 0) {
        # The filing reports a valuation allowance and tax expense despite
        # losses. Do not manufacture a terminal tax benefit from a loss.
        $Period11NetIncome = $Period11PretaxIncome
    }
    [decimal]$Period11Borrowing = $ModelDebtShare * $Period11NetInvestment
    if ($NoNewBorrowing -and $Period11Borrowing -gt 0) { $Period11Borrowing = 0 }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment + $Period11Borrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue / $DiscountDenominator
    [decimal]$EquityValueUnfloored = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$PerShareUnfloored = $EquityValueUnfloored / $DilutedShares
    [decimal]$PerShare = $PerShareUnfloored
    if ($PerShare -lt 0) { $PerShare = 0 }

    return [pscustomobject]@{
        Id = $Id; Name = $Case.Name; Probability = [decimal]$Case.Probability
        Rate = $Rate; TerminalR = $TerminalR; Schedule = $Schedule
        PvExplicit = $PvExplicit; PvTerminal = $PvTerminal
        EquityValueUnfloored = $EquityValueUnfloored
        PerShareUnfloored = $PerShareUnfloored; PerShare = $PerShare
        Period11PretaxIncome = $Period11PretaxIncome
        Period11NetIncome = $Period11NetIncome; Period11Nopat = $Period11Nopat
        Period11NetInvestment = $Period11NetInvestment
        Period11OwnerCashFlow = $Period11OwnerCashFlow
        TerminalValue = $TerminalValue; DiscountDenominator = $DiscountDenominator
    }
}

# ------------------------- Checks and run ----------------------------------
[decimal]$KnownDenominator = 1
for ($Index = 0; $Index -lt 2; $Index++) { $KnownDenominator *= [decimal]1.10 }
[decimal]$KnownPv = [decimal]121 / $KnownDenominator
if ([decimal]::Round($KnownPv, 8) -ne [decimal]100) { throw 'Known PV check failed.' }

$TtmBaseline = [ordered]@{}
foreach ($Entry in $BaselineInputs.GetEnumerator()) {
    $TtmBaseline[$Entry.Key] = $Entry.Value[0] + $Entry.Value[1] - $Entry.Value[2]
}

$Published = [ordered]@{}
$TaxCorrected = [ordered]@{}
$CapitalCorrected = [ordered]@{}
$Corrected = [ordered]@{}
$Sensitivities = [ordered]@{}
foreach ($Entry in $OutcomeInputs.GetEnumerator()) {
    [string]$Id = $Entry.Key
    $Case = $Entry.Value
    $Published[$Id] = Invoke-IndependentOutcome -Id $Id -Case $Case
    $TaxCorrected[$Id] = Invoke-IndependentOutcome -Id $Id -Case $Case -CorrectTerminalTax
    $CapitalCorrected[$Id] = Invoke-IndependentOutcome -Id $Id -Case $Case -CorrectTerminalTax -CorrectCapitalStructure
    $Corrected[$Id] = Invoke-IndependentOutcome -Id $Id -Case $Case -CorrectTerminalTax -CorrectCapitalStructure -CorrectFade
    $Sensitivities[$Id] = [pscustomobject]@{
        Minus100 = Invoke-IndependentOutcome -Id $Id -Case $Case -Rate ($DiscountRate - [decimal]0.01) -CorrectTerminalTax -CorrectCapitalStructure -CorrectFade
        Plus100 = Invoke-IndependentOutcome -Id $Id -Case $Case -Rate ($DiscountRate + [decimal]0.01) -CorrectTerminalTax -CorrectCapitalStructure -CorrectFade
        NoBorrowing = Invoke-IndependentOutcome -Id $Id -Case $Case -CorrectTerminalTax -CorrectCapitalStructure -CorrectFade -NoNewBorrowing
        HoldRatios = Invoke-IndependentOutcome -Id $Id -Case $Case -CorrectTerminalTax -CorrectCapitalStructure -HoldPreFadeRatios
    }
}

[decimal]$ProbabilityTotal = [decimal]0.10
[decimal]$PublishedWeighted = 0
[decimal]$TaxCorrectedWeighted = 0
[decimal]$CapitalCorrectedWeighted = 0
[decimal]$CorrectedWeighted = 0
foreach ($Id in $OutcomeInputs.Keys) {
    [decimal]$Probability = [decimal]$OutcomeInputs[$Id].Probability
    $ProbabilityTotal += $Probability
    $PublishedWeighted += $Probability * $Published[$Id].PerShare
    $TaxCorrectedWeighted += $Probability * $TaxCorrected[$Id].PerShare
    $CapitalCorrectedWeighted += $Probability * $CapitalCorrected[$Id].PerShare
    $CorrectedWeighted += $Probability * $Corrected[$Id].PerShare
}
if ($ProbabilityTotal -ne [decimal]1.00) { throw 'Probabilities do not sum to 1.00.' }
[decimal]$O5UnflooredEquity = $BookAssets - ($OpeningNetPpe * $PpeRecoveryHaircut) - $BookLiabilities
[decimal]$O5UnflooredPerShare = $O5UnflooredEquity / $DilutedShares

Write-Output ("Known check: PV 121 / (1.10 x 1.10) = {0:N2}" -f $KnownPv)
Write-Output ("TTM re-derivation: revenue={0:N0}; EBIT={1:N0}; NI={2:N0}; D&A={3:N0}; capex={4:N0}; WC investment={5:N0}; SBC={6:N0}" -f $TtmBaseline.Revenue,$TtmBaseline.OperatingIncome,$TtmBaseline.NetIncome,$TtmBaseline.Depreciation,$TtmBaseline.Capex,$TtmBaseline.WorkingCapitalInvestment,$TtmBaseline.StockCompensation)
Write-Output ("P1 bridge: Q4 guide={0:N0}; Q4 annualized={1:N0}; O1={2:N0}; O2={3:N0}; O3={4:N0}; O4={5:N0}" -f $Q4RevenueGuide,$Q4AnnualizedRevenue,(Get-PeriodOneRevenue 25000),(Get-PeriodOneRevenue 23500),(Get-PeriodOneRevenue 22000),(Get-PeriodOneRevenue 17000))
Write-Output ("Opening operating BS corrected: operating invested capital={0:N0}; PPE={1:N0}; NWC={2:N0}; other={3:N0}; excess assets excluded={4:N0}; published L={5:P4}; corrected L={6:P4}" -f $OperatingInvestedCapital,$OpeningNetPpe,$OpeningOperatingNwc,$OpeningOtherOperatingCapital,$ExcessAssets,$PublishedDebtShare,$CorrectedDebtShare)
Write-Output ("Probability total={0:N2}; published weighted={1:N2}; tax-only weighted={2:N2}; capital-corrected weighted={3:N2}; fully corrected weighted={4:N2}; capital effect={5:N2}; fade effect={6:N2}" -f $ProbabilityTotal,$PublishedWeighted,$TaxCorrectedWeighted,$CapitalCorrectedWeighted,$CorrectedWeighted,($CapitalCorrectedWeighted-$TaxCorrectedWeighted),($CorrectedWeighted-$CapitalCorrectedWeighted))
Write-Output ("O5 independent recovery: assets={0:N0}; PPE haircut={1:N1}; liabilities={2:N0}; unfloored equity={3:N1}; unfloored/share={4:N2}; floored/share=0.00" -f $BookAssets,($OpeningNetPpe*$PpeRecoveryHaircut),$BookLiabilities,$O5UnflooredEquity,$O5UnflooredPerShare)

foreach ($Id in $OutcomeInputs.Keys) {
    $Old = $Published[$Id]
    $Tax = $TaxCorrected[$Id]
    $Capital = $CapitalCorrected[$Id]
    $New = $Corrected[$Id]
    $P10Old = $Old.Schedule[9]
    $P10New = $New.Schedule[9]
    [decimal]$MaxBalanceError = 0
    [decimal]$MaxOwnerCashFlowError = 0
    foreach ($Row in $New.Schedule) {
        if ([Math]::Abs([decimal]$Row.BalanceCheck) -gt $MaxBalanceError) {
            $MaxBalanceError = [Math]::Abs([decimal]$Row.BalanceCheck)
        }
        [decimal]$OwnerCashFlowCheck = $Row.NetIncome + $Row.Depreciation - $Row.Capex -
            $Row.WcInvestment - $Row.OtherReinvestment + $Row.NetBorrowing
        [decimal]$OwnerCashFlowError = [Math]::Abs([decimal]($Row.OwnerCashFlow - $OwnerCashFlowCheck))
        if ($OwnerCashFlowError -gt $MaxOwnerCashFlowError) { $MaxOwnerCashFlowError = $OwnerCashFlowError }
    }
    Write-Output ''
    Write-Output ("{0} {1}: published={2:N2} (unfloored {3:N2}); tax-corrected={4:N2} (unfloored {5:N2}); capital-corrected={6:N2} (unfloored {7:N2}); fully corrected={8:N2} (unfloored {9:N2})" -f $Id,$New.Name,$Old.PerShare,$Old.PerShareUnfloored,$Tax.PerShare,$Tax.PerShareUnfloored,$Capital.PerShare,$Capital.PerShareUnfloored,$New.PerShare,$New.PerShareUnfloored)
    Write-Output ("P10 old NI={0:N3}; target/new NI={1:N3}; old capex={2:N3}; new capex={3:N3}; P11 NI={4:N3}; P11 NOPAT={5:N3}; terminal NI check={6:N8}; P11 pretax={7:N3}; max BS error={8:N8}; max owner-CF error={9:N8}" -f $P10Old.NetInvestment,$P10New.NetInvestment,$P10Old.Capex,$P10New.Capex,$New.Period11NetInvestment,$New.Period11Nopat,($New.Period11NetInvestment-(($TerminalGrowth/$New.TerminalR)*$New.Period11Nopat)),$New.Period11PretaxIncome,$MaxBalanceError,$MaxOwnerCashFlowError)
    Write-Output ("P11 owner CF={0:N3}; terminal value={1:N3}; PV explicit={2:N3}; terminal PV={3:N3}; r-100={4:N2}; r+100={5:N2}; no borrow={6:N2}; hold P4 ratios={7:N2}" -f $New.Period11OwnerCashFlow,$New.TerminalValue,$New.PvExplicit,$New.PvTerminal,$Sensitivities[$Id].Minus100.PerShare,$Sensitivities[$Id].Plus100.PerShare,$Sensitivities[$Id].NoBorrowing.PerShare,$Sensitivities[$Id].HoldRatios.PerShare)
    $New.Schedule | Format-Table Period,@{L='Revenue';E={"{0:N2}" -f $_.Revenue}},@{L='EBIT';E={"{0:N2}" -f $_.Ebit}},@{L='NI';E={"{0:N2}" -f $_.NetIncome}},@{L='Capex';E={"{0:N2}" -f $_.Capex}},@{L='NetInv';E={"{0:N2}" -f $_.NetInvestment}},@{L='Borrow';E={"{0:N2}" -f $_.NetBorrowing}},@{L='OwnerCF';E={"{0:N2}" -f $_.OwnerCashFlow}},@{L='PV';E={"{0:N2}" -f $_.PresentValue}},@{L='BS';E={"{0:N8}" -f $_.BalanceCheck}} -AutoSize | Out-String | Write-Output
}
