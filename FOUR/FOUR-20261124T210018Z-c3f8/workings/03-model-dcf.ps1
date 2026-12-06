$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Shift4 Payments model. Currency is USD millions except per-share values and ratios.
# Inputs are deliberately collected here so later stages can alter and rerun them.

# Valuation constants
[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$BaseDiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0300
[decimal]$DilutedShares = 90.374997

# Latest balance sheet and pro-forma adjustments
[decimal]$ReportedDebtCarrying = 5483.0
[decimal]$ReportedTotalEquity = 1575.0
[decimal]$DebtShare = $ReportedDebtCarrying / ($ReportedDebtCarrying + $ReportedTotalEquity)
[decimal]$OpeningDebt = 4906.0       # $5,539 principal less $633m convertible prefunded for repayment
[decimal]$OpeningCoreNwc = -51.0     # AR + prepaid - AP - accrued at 2026-09-30
[decimal]$OpeningNetDepreciableAssets = 3235.0
[decimal]$OpeningGoodwill = 2739.0
[decimal]$OtherNetOperatingAssets = 130.0
[decimal]$MinimumOperatingCash = 400.0
[decimal]$SettlementAssetRatio = 0.1400
[decimal]$CurrentOperatingAssetRatio = 0.1640
[decimal]$NciShare = 0.0100
[decimal]$OngoingDebtRate = ((1990.0 * 0.0635) + (1650.0 * 0.0690) + (1266.0 * 0.0555)) / 4906.0

# Excess-asset bridge: $1,242 cash less $633 convertible settlement, $143 Paramount initial cash,
# and $400 minimum cash, less $227 TRA, $15 existing contingent consideration, and a judgmental
# $87 midpoint for Paramount's $0-$174 contingent consideration.
[decimal]$GrossExcessCash = 1242.0 - 633.0 - 143.0 - $MinimumOperatingCash
[decimal]$OtherFinancingClaims = 227.0 + 15.0 + 87.0
[decimal]$NetExcessAssets = $GrossExcessCash - $OtherFinancingClaims

# Period 1 spans 2026-11-25 through 2027-11-24: 37 days of 2026 and 328 days of 2027.
[decimal]$StubWeight = 37.0 / 365.0
[decimal]$NextYearWeight = 328.0 / 365.0
[decimal]$ExitPaymentsRevenue = 4280.0
[decimal]$ExitTfsRevenue = 500.0
[decimal]$ExitSubscriptionRevenue = 400.0

# Opening operating-balance-sheet financing.
[decimal]$OpeningNetOperatingAssets = $MinimumOperatingCash + $OpeningCoreNwc + $OpeningNetDepreciableAssets + $OpeningGoodwill + $OtherNetOperatingAssets
[decimal]$OpeningEquityFunding = $OpeningNetOperatingAssets - $OpeningDebt

# O4 liquidation/restructuring recovery inputs. Settlement assets and liabilities are matched.
# Recovery haircuts are judgments for a processor after loss of network/funding access.
[decimal]$O4ProFormaCash = 466.0
[decimal]$O4NetSettlementAssets = 10.0
[decimal]$O4AccountsReceivable = 740.0
[decimal]$O4Prepaids = 127.0
[decimal]$O4LeaseEquipment = 265.0
[decimal]$O4Ppe = 42.0
[decimal]$O4CustomerAcquisitionAssets = 109.0
[decimal]$O4OtherIntangibles = 2764.0
[decimal]$O4OtherAssets = 78.0
[decimal]$O4AccountsPayable = 648.0
[decimal]$O4AccruedLiabilities = 270.0
[decimal]$O4Tra = 227.0
[decimal]$O4LeaseLiabilities = 57.0
[decimal]$O4OtherLiabilities = 37.0
[decimal]$O4PreferredPreference = 1000.0

function DArray([object[]]$Values) {
    [decimal[]]$Result = @()
    foreach ($Value in $Values) { $Result += [decimal]$Value }
    return ,$Result
}

$Scenarios = @{
    O1 = @{
        Name = 'Platform Flywheel'; Probability = [decimal]0.35; HasMoat = $true; TerminalR = [decimal]0.1700
        PaymentsGrowth = DArray @(0.12,0.11,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04)
        TfsGrowth = DArray @(0.08,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.0325,0.03)
        SubscriptionGrowth = DArray @(0.03,0.05,0.05,0.05,0.045,0.04,0.035,0.0325,0.03,0.03)
        OperatingMargin = DArray @(0.10,0.11,0.12,0.13,0.14,0.145,0.15,0.15,0.15,0.15)
        DaRatio = DArray @(0.105,0.095,0.085,0.075,0.065,0.055,0.050,0.045,0.040,0.040)
        CapexRatio = DArray @(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025)
        OtherReinvestmentRatio = DArray @(0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.031,0.030,0.030)
        NwcRatio = DArray @(-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005)
        TaxRate = DArray @(0.20,0.22,0.23,0.24,0.25,0.25,0.25,0.25,0.25,0.25)
        SbcRatio = [decimal]0.018
    }
    O2 = @{
        Name = 'Processor Equilibrium'; Probability = [decimal]0.40; HasMoat = $false; TerminalR = $BaseDiscountRate
        PaymentsGrowth = DArray @(0.07,0.065,0.060,0.055,0.050,0.045,0.040,0.035,0.0325,0.030)
        TfsGrowth = DArray @(0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        SubscriptionGrowth = DArray @(0.00,0.02,0.025,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        OperatingMargin = DArray @(0.090,0.0925,0.095,0.0975,0.10,0.10,0.10,0.10,0.10,0.10)
        DaRatio = DArray @(0.105,0.095,0.085,0.075,0.065,0.055,0.050,0.045,0.040,0.040)
        CapexRatio = DArray @(0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.023,0.023)
        OtherReinvestmentRatio = DArray @(0.040,0.039,0.038,0.037,0.035,0.033,0.031,0.029,0.028,0.028)
        NwcRatio = DArray @(-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010)
        TaxRate = DArray @(0.18,0.20,0.22,0.24,0.25,0.25,0.25,0.25,0.25,0.25)
        SbcRatio = [decimal]0.018
    }
    O3 = @{
        Name = 'Roll-up Retrenchment'; Probability = [decimal]0.20; HasMoat = $false; TerminalR = $BaseDiscountRate
        PaymentsGrowth = DArray @(0.02,0.01,0.00,0.01,0.02,0.025,0.03,0.03,0.03,0.03)
        TfsGrowth = DArray @(-0.12,-0.08,-0.05,0.00,0.02,0.03,0.03,0.03,0.03,0.03)
        SubscriptionGrowth = DArray @(-0.05,-0.03,-0.02,0.00,0.02,0.03,0.03,0.03,0.03,0.03)
        OperatingMargin = DArray @(0.055,0.045,0.040,0.045,0.050,0.055,0.060,0.060,0.060,0.060)
        DaRatio = DArray @(0.105,0.100,0.095,0.090,0.080,0.070,0.060,0.050,0.045,0.040)
        CapexRatio = DArray @(0.025,0.024,0.023,0.022,0.021,0.020,0.020,0.020,0.020,0.020)
        OtherReinvestmentRatio = DArray @(0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025,0.025,0.025)
        NwcRatio = DArray @(0.005,0.005,0.004,0.003,0.002,0.001,0.000,0.000,0.000,0.000)
        TaxRate = DArray @(0.00,0.00,0.00,0.10,0.15,0.20,0.23,0.25,0.25,0.25)
        SbcRatio = [decimal]0.020
    }
}

function Invoke-Scenario {
    param(
        [string]$Id,
        [hashtable]$Scenario,
        [decimal]$DiscountRate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$TerminalR = if ($Scenario.HasMoat) { $Scenario.TerminalR } else { $DiscountRate }
    [decimal]$Debt = $OpeningDebt
    [decimal]$CoreNwc = $OpeningCoreNwc
    [decimal]$NetDepAssets = $OpeningNetDepreciableAssets
    [decimal]$EquityFunding = $OpeningEquityFunding
    [decimal]$PaymentsRevenue = 0.0
    [decimal]$TfsRevenue = 0.0
    [decimal]$SubscriptionRevenue = 0.0
    [decimal]$DiscountFactor = 1.0
    [decimal]$PvCashFlows = 0.0
    $Rows = @()
    $BalanceRows = @()

    for ($Index = 0; $Index -lt 10; $Index++) {
        [decimal]$PaymentsGrowth = $Scenario.PaymentsGrowth[$Index]
        [decimal]$TfsGrowth = $Scenario.TfsGrowth[$Index]
        [decimal]$SubscriptionGrowth = $Scenario.SubscriptionGrowth[$Index]

        if ($Index -eq 0) {
            $PaymentsRevenue = $ExitPaymentsRevenue * ($StubWeight + ($NextYearWeight * (1.0 + $PaymentsGrowth)))
            $TfsRevenue = $ExitTfsRevenue * ($StubWeight + ($NextYearWeight * (1.0 + $TfsGrowth)))
            $SubscriptionRevenue = $ExitSubscriptionRevenue * ($StubWeight + ($NextYearWeight * (1.0 + $SubscriptionGrowth)))
        } else {
            $PaymentsRevenue *= (1.0 + $PaymentsGrowth)
            $TfsRevenue *= (1.0 + $TfsGrowth)
            $SubscriptionRevenue *= (1.0 + $SubscriptionGrowth)
        }

        [decimal]$Revenue = $PaymentsRevenue + $TfsRevenue + $SubscriptionRevenue
        [decimal]$OperatingMargin = if ($HoldPreFadeRatios) { $Scenario.OperatingMargin[0] } else { $Scenario.OperatingMargin[$Index] }
        [decimal]$DaRatio = if ($HoldPreFadeRatios) { $Scenario.DaRatio[0] } else { $Scenario.DaRatio[$Index] }
        [decimal]$CapexRatio = if ($HoldPreFadeRatios) { $Scenario.CapexRatio[0] } else { $Scenario.CapexRatio[$Index] }
        [decimal]$NwcRatio = if ($HoldPreFadeRatios) { $Scenario.NwcRatio[0] } else { $Scenario.NwcRatio[$Index] }
        [decimal]$OtherReinvestmentRatio = $Scenario.OtherReinvestmentRatio[$Index]
        [decimal]$TaxRate = $Scenario.TaxRate[$Index]

        [decimal]$Ebit = $Revenue * $OperatingMargin
        [decimal]$InterestExpense = $Debt * $OngoingDebtRate
        [decimal]$PretaxIncome = $Ebit - $InterestExpense
        [decimal]$TaxExpense = if ($PretaxIncome -gt 0.0) { $PretaxIncome * $TaxRate } else { 0.0 }
        [decimal]$NetIncomeConsolidated = $PretaxIncome - $TaxExpense
        [decimal]$NciIncome = if ($NetIncomeConsolidated -gt 0.0) { $NetIncomeConsolidated * $NciShare } else { 0.0 }
        [decimal]$PreferredDividend = if ($Index -eq 0) { 61.0 } elseif ($Index -eq 1) { 25.0 } else { 0.0 }
        [decimal]$NetIncomeCommon = $NetIncomeConsolidated - $NciIncome - $PreferredDividend

        [decimal]$Capex = $Revenue * $CapexRatio
        [decimal]$OtherReinvestment = $Revenue * $OtherReinvestmentRatio
        [decimal]$DepreciationAmortization = $Revenue * $DaRatio
        [decimal]$MaximumDa = $NetDepAssets + $Capex + $OtherReinvestment
        if ($DepreciationAmortization -gt $MaximumDa) { $DepreciationAmortization = $MaximumDa }
        [decimal]$EndingCoreNwc = $Revenue * $NwcRatio
        [decimal]$WorkingCapitalInvestment = $EndingCoreNwc - $CoreNwc
        [decimal]$NetInvestment = $Capex - $DepreciationAmortization + $WorkingCapitalInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = if ($NoNewBorrowing) { 0.0 } else { $DebtShare * $NetInvestment }
        if (($Debt + $NetBorrowing) -lt 0.0) { $NetBorrowing = -$Debt }
        [decimal]$EndingDebt = $Debt + $NetBorrowing
        [decimal]$OwnerCashFlow = $NetIncomeCommon + $DepreciationAmortization - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing

        $DiscountFactor /= (1.0 + $DiscountRate)
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PvCashFlows += $PresentValue

        [decimal]$EndingNetDepAssets = $NetDepAssets + $Capex + $OtherReinvestment - $DepreciationAmortization
        [decimal]$NetOperatingAssets = $MinimumOperatingCash + $EndingCoreNwc + $EndingNetDepAssets + $OpeningGoodwill + $OtherNetOperatingAssets
        [decimal]$EndingEquityFunding = $NetOperatingAssets - $EndingDebt
        [decimal]$SettlementAssets = $Revenue * $SettlementAssetRatio
        [decimal]$CurrentOperatingAssets = $Revenue * $CurrentOperatingAssetRatio
        [decimal]$PayablesAccrued = $CurrentOperatingAssets - $EndingCoreNwc
        [decimal]$TotalOperatingAssets = $MinimumOperatingCash + $SettlementAssets + $CurrentOperatingAssets + $EndingNetDepAssets + $OpeningGoodwill + $OtherNetOperatingAssets
        [decimal]$TotalLiabilitiesEquity = $SettlementAssets + $PayablesAccrued + $EndingDebt + $EndingEquityFunding
        [decimal]$BalanceCheck = $TotalOperatingAssets - $TotalLiabilitiesEquity
        [decimal]$AbsoluteBalanceCheck = $BalanceCheck
        if ($AbsoluteBalanceCheck -lt 0.0) { $AbsoluteBalanceCheck = -$AbsoluteBalanceCheck }
        if ($AbsoluteBalanceCheck -gt [decimal]'0.000001') {
            throw "$Id period $($Index + 1) operating balance sheet does not balance: $BalanceCheck"
        }

        $Rows += [pscustomobject]@{
            Period = $Index + 1; Payments = $PaymentsRevenue; TFS = $TfsRevenue; Subscription = $SubscriptionRevenue
            Revenue = $Revenue; Margin = $OperatingMargin; EBIT = $Ebit; Interest = $InterestExpense; Tax = $TaxExpense
            NCI = $NciIncome; PreferredDividend = $PreferredDividend; NetIncomeCommon = $NetIncomeCommon
            SBC = $Revenue * $Scenario.SbcRatio; DA = $DepreciationAmortization; Capex = $Capex
            WorkingCapitalInvestment = $WorkingCapitalInvestment; OtherReinvestment = $OtherReinvestment
            NetBorrowing = $NetBorrowing; OwnerCashFlow = $OwnerCashFlow; DiscountFactor = $DiscountFactor
            PresentValue = $PresentValue; DebtEnd = $EndingDebt
        }
        $BalanceRows += [pscustomobject]@{
            Period = $Index + 1; OperatingCash = $MinimumOperatingCash; SettlementAssets = $SettlementAssets
            CurrentOperatingAssets = $CurrentOperatingAssets; NetDepreciableAssets = $EndingNetDepAssets
            Goodwill = $OpeningGoodwill; OtherNetOperatingAssets = $OtherNetOperatingAssets
            TotalOperatingAssets = $TotalOperatingAssets; SettlementLiabilities = $SettlementAssets
            PayablesAccrued = $PayablesAccrued; Debt = $EndingDebt; EquityFunding = $EndingEquityFunding
            TotalLiabilitiesEquity = $TotalLiabilitiesEquity; BalanceCheck = $BalanceCheck
        }

        $Debt = $EndingDebt
        $CoreNwc = $EndingCoreNwc
        $NetDepAssets = $EndingNetDepAssets
        $EquityFunding = $EndingEquityFunding
    }

    $Last = $Rows[-1]
    [decimal]$Period11Revenue = $Last.Revenue * (1.0 + $TerminalGrowth)
    [decimal]$Period11Ebit = $Period11Revenue * $Last.Margin
    [decimal]$Period11Nopat = $Period11Ebit * (1.0 - [decimal]0.25)
    [decimal]$Period11Interest = $Last.DebtEnd * $OngoingDebtRate
    [decimal]$Period11Pretax = $Period11Ebit - $Period11Interest
    [decimal]$Period11Tax = if ($Period11Pretax -gt 0.0) { $Period11Pretax * [decimal]0.25 } else { 0.0 }
    [decimal]$Period11ConsolidatedNi = $Period11Pretax - $Period11Tax
    [decimal]$Period11Nci = if ($Period11ConsolidatedNi -gt 0.0) { $Period11ConsolidatedNi * $NciShare } else { 0.0 }
    [decimal]$Period11NetIncomeCommon = $Period11ConsolidatedNi - $Period11Nci
    [decimal]$Period11NetInvestment = ($TerminalGrowth / $TerminalR) * $Period11Nopat
    [decimal]$Period11Borrowing = if ($NoNewBorrowing) { 0.0 } else { $DebtShare * $Period11NetInvestment }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncomeCommon - $Period11NetInvestment + $Period11Borrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($DiscountRate - $TerminalGrowth)
    [decimal]$PvTerminalValue = $TerminalValue * $DiscountFactor
    [decimal]$UnflooredEquityValue = $PvCashFlows + $PvTerminalValue + $NetExcessAssets
    [decimal]$EquityValue = if ($UnflooredEquityValue -gt 0.0) { $UnflooredEquityValue } else { 0.0 }
    [decimal]$PerShareValue = $EquityValue / $DilutedShares
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        Id = $Id; Name = $Scenario.Name; Rows = $Rows; BalanceRows = $BalanceRows
        DiscountRate = $DiscountRate; TerminalR = $TerminalR; Period11Nopat = $Period11Nopat
        Period11NetInvestment = $Period11NetInvestment; Period11OwnerCashFlow = $Period11OwnerCashFlow
        PvCashFlows = $PvCashFlows; TerminalValue = $TerminalValue; PvTerminalValue = $PvTerminalValue
        NetExcessAssets = $NetExcessAssets; UnflooredEquityValue = $UnflooredEquityValue
        EquityValue = $EquityValue; PerShareValue = $PerShareValue; UnflooredPerShare = $UnflooredPerShare
        ReinvestmentShare = $TerminalGrowth / $TerminalR
    }
}

function Show-Number([decimal]$Value) { return $Value.ToString('0.00') }
function Show-Percent([decimal]$Value) { return ($Value * 100.0).ToString('0.00') + '%' }

# Required arithmetic check before the model: three periods at 10% must produce 0.7513148009.
[decimal]$KnownFactor = 1.0
for ($CheckPeriod = 1; $CheckPeriod -le 3; $CheckPeriod++) { $KnownFactor /= 1.10 }
[decimal]$KnownDifference = $KnownFactor - [decimal]'0.7513148009015777610818933133'
if ($KnownDifference -lt 0.0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]'0.0000000000000000000000000100') {
    throw "Repeated-multiplication discount-factor check failed: $KnownFactor"
}

Write-Output ('KNOWN CHECK: 3-period discount factor at 10% = ' + $KnownFactor.ToString('0.0000000000'))
Write-Output ('CONSTANTS: r=' + (Show-Percent $BaseDiscountRate) + '; Treasury=' + (Show-Percent $Treasury10Y) + '; ERP=' + (Show-Percent $EquityRiskPremium) + '; g=' + (Show-Percent $TerminalGrowth) + '; shares=' + (Show-Number $DilutedShares) + 'm; L=' + (Show-Percent $DebtShare) + '; net excess assets=' + (Show-Number $NetExcessAssets) + 'm; debt rate=' + (Show-Percent $OngoingDebtRate))

$BaseResults = @{}
$SensitivityResults = @{}
foreach ($Id in @('O1','O2','O3')) {
    $Scenario = $Scenarios[$Id]
    $Base = Invoke-Scenario -Id $Id -Scenario $Scenario -DiscountRate $BaseDiscountRate
    $Minus = Invoke-Scenario -Id $Id -Scenario $Scenario -DiscountRate ($BaseDiscountRate - [decimal]0.0100)
    $Plus = Invoke-Scenario -Id $Id -Scenario $Scenario -DiscountRate ($BaseDiscountRate + [decimal]0.0100)
    $NoBorrow = Invoke-Scenario -Id $Id -Scenario $Scenario -DiscountRate $BaseDiscountRate -NoNewBorrowing $true
    $PreFade = Invoke-Scenario -Id $Id -Scenario $Scenario -DiscountRate $BaseDiscountRate -HoldPreFadeRatios $true
    $BaseResults[$Id] = $Base
    $SensitivityResults[$Id] = [pscustomobject]@{ Minus = $Minus; Plus = $Plus; NoBorrow = $NoBorrow; PreFade = $PreFade }

    Write-Output ''
    Write-Output ("=== {0} {1} ===" -f $Id, $Scenario.Name)
    Write-Output 'Period|Payments|TFS|Subscription|Revenue|EBIT margin|EBIT|Interest|Tax|NCI|Pref div|NI common|SBC in expense|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Owner CF|PV owner CF|Debt end'
    foreach ($Row in $Base.Rows) {
        Write-Output ((@(
            $Row.Period, (Show-Number $Row.Payments), (Show-Number $Row.TFS), (Show-Number $Row.Subscription), (Show-Number $Row.Revenue),
            (Show-Percent $Row.Margin), (Show-Number $Row.EBIT), (Show-Number $Row.Interest), (Show-Number $Row.Tax), (Show-Number $Row.NCI),
            (Show-Number $Row.PreferredDividend), (Show-Number $Row.NetIncomeCommon), (Show-Number $Row.SBC), (Show-Number $Row.DA),
            (Show-Number $Row.Capex), (Show-Number $Row.WorkingCapitalInvestment), (Show-Number $Row.OtherReinvestment),
            (Show-Number $Row.NetBorrowing), (Show-Number $Row.OwnerCashFlow), (Show-Number $Row.PresentValue), (Show-Number $Row.DebtEnd)
        ) -join '|'))
    }
    Write-Output 'BALANCE SHEET: Period|Operating cash|Settlement assets/liabilities|Current op assets|Net depreciable assets|Goodwill|Other net op assets|Total op assets|Payables/accrued|Debt|Equity funding|Total L+E|Check'
    foreach ($Row in $Base.BalanceRows) {
        Write-Output ((@(
            $Row.Period, (Show-Number $Row.OperatingCash), (Show-Number $Row.SettlementAssets), (Show-Number $Row.CurrentOperatingAssets),
            (Show-Number $Row.NetDepreciableAssets), (Show-Number $Row.Goodwill), (Show-Number $Row.OtherNetOperatingAssets),
            (Show-Number $Row.TotalOperatingAssets), (Show-Number $Row.PayablesAccrued), (Show-Number $Row.Debt),
            (Show-Number $Row.EquityFunding), (Show-Number $Row.TotalLiabilitiesEquity), (Show-Number $Row.BalanceCheck)
        ) -join '|'))
    }
    Write-Output ('VALUATION: PV explicit=' + (Show-Number $Base.PvCashFlows) + '; P11 NOPAT=' + (Show-Number $Base.Period11Nopat) + '; P11 net investment=' + (Show-Number $Base.Period11NetInvestment) + '; P11 owner CF=' + (Show-Number $Base.Period11OwnerCashFlow) + '; TV=' + (Show-Number $Base.TerminalValue) + '; PV TV=' + (Show-Number $Base.PvTerminalValue) + '; excess assets=' + (Show-Number $NetExcessAssets) + '; equity=' + (Show-Number $Base.EquityValue) + '; unfloored equity=' + (Show-Number $Base.UnflooredEquityValue) + '; per share=' + (Show-Number $Base.PerShareValue) + '; unfloored/share=' + (Show-Number $Base.UnflooredPerShare) + '; R=' + (Show-Percent $Base.TerminalR) + '; terminal reinvestment share=' + (Show-Percent $Base.ReinvestmentShare))
    Write-Output ('SENSITIVITY: -100bp=' + (Show-Number $Minus.PerShareValue) + '; +100bp=' + (Show-Number $Plus.PerShareValue) + '; no new borrowing=' + (Show-Number $NoBorrow.PerShareValue) + '; pre-fade ratios=' + (Show-Number $PreFade.PerShareValue))
}

# O4 is a restructuring recovery, not a going-concern DCF. Cash and matched settlement assets are
# taken at 100%; AR 70%; prepaids 25%; leased equipment 30%; PPE 50%; capitalized customer assets
# 10%; acquired intangibles 5%; other assets 25%; goodwill, ROU and deferred tax assets 0%.
[decimal]$O4RecoveredAssets = $O4ProFormaCash + $O4NetSettlementAssets +
    ($O4AccountsReceivable * 0.70) + ($O4Prepaids * 0.25) +
    ($O4LeaseEquipment * 0.30) + ($O4Ppe * 0.50) +
    ($O4CustomerAcquisitionAssets * 0.10) + ($O4OtherIntangibles * 0.05) +
    ($O4OtherAssets * 0.25)
[decimal]$O4ClaimsAheadOfCommon = $OpeningDebt + $O4AccountsPayable + $O4AccruedLiabilities +
    $O4Tra + $O4LeaseLiabilities + $O4OtherLiabilities + $O4PreferredPreference
[decimal]$O4UnflooredEquityValue = $O4RecoveredAssets - $O4ClaimsAheadOfCommon
[decimal]$O4EquityValue = 0.0
[decimal]$O4PerShare = 0.0
Write-Output ''
Write-Output ('O4 FINANCIAL RESTRUCTURING: recovered assets=' + (Show-Number $O4RecoveredAssets) + '; claims ahead of common=' + (Show-Number $O4ClaimsAheadOfCommon) + '; unfloored equity=' + (Show-Number $O4UnflooredEquityValue) + '; floored equity=' + (Show-Number $O4EquityValue) + '; per share=' + (Show-Number $O4PerShare))

[decimal]$ProbabilityTotal = $Scenarios.O1.Probability + $Scenarios.O2.Probability + $Scenarios.O3.Probability + [decimal]0.05
if ($ProbabilityTotal -ne [decimal]1.00) { throw "Outcome probabilities do not sum to one: $ProbabilityTotal" }
[decimal]$ProbabilityWeightedValue = 0.0
foreach ($Id in @('O1','O2','O3')) { $ProbabilityWeightedValue += $Scenarios[$Id].Probability * $BaseResults[$Id].PerShareValue }
$ProbabilityWeightedValue += [decimal]0.05 * $O4PerShare
Write-Output ('PROBABILITY-WEIGHTED VALUE PER SHARE=' + (Show-Number $ProbabilityWeightedValue))

# Historical ROIC approximation for comparison: TTM EBIT after FY2025 effective tax over average invested capital.
[decimal]$HistoricalNopat = 403.0 * (1.0 - (48.0 / 195.0))
[decimal]$InvestedCapital2025 = 4589.0 + 1947.0 - 964.0
[decimal]$InvestedCapital2026 = 5539.0 + 1575.0 - 1242.0
[decimal]$HistoricalRoic = $HistoricalNopat / (($InvestedCapital2025 + $InvestedCapital2026) / 2.0)
Write-Output ('HISTORICAL ROIC: NOPAT=' + (Show-Number $HistoricalNopat) + '; IC 2025=' + (Show-Number $InvestedCapital2025) + '; IC 2026=' + (Show-Number $InvestedCapital2026) + '; ROIC=' + (Show-Percent $HistoricalRoic))

# O1 terminal-return benchmark derived from Adyen's 2025 filing, EUR millions.
[decimal]$AdyenEbit = 1109.902
[decimal]$AdyenEffectiveTaxRate = 0.2378
[decimal]$AdyenInvestedCapital2025 = 12256.849 - 6787.358
[decimal]$AdyenInvestedCapital2024 = 11425.279 - 7017.697
[decimal]$AdyenRoic = ($AdyenEbit * (1.0 - $AdyenEffectiveTaxRate)) / (($AdyenInvestedCapital2025 + $AdyenInvestedCapital2024) / 2.0)
Write-Output ('ADYEN ROIC BENCHMARK: NOPAT=' + (Show-Number ($AdyenEbit * (1.0 - $AdyenEffectiveTaxRate))) + '; average IC=' + (Show-Number (($AdyenInvestedCapital2025 + $AdyenInvestedCapital2024) / 2.0)) + '; ROIC=' + (Show-Percent $AdyenRoic))
