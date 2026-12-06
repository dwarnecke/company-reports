$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent refutation of the Shift4 model. USD millions except per-share values and ratios.
# No values or functions are imported from 03-model-dcf.ps1.

# Reported history used to re-derive the trailing twelve months.
[decimal]$Fy2025Revenue = 4180
[decimal]$NineMonth2026Revenue = 3735
[decimal]$NineMonth2025Revenue = 2991
[decimal]$Fy2025Ebit = 351
[decimal]$NineMonth2026Ebit = 275
[decimal]$NineMonth2025Ebit = 223
[decimal]$Fy2025NetIncome = 147
[decimal]$NineMonth2026NetIncome = 76
[decimal]$NineMonth2025NetIncome = 94
[decimal]$Fy2025Cfo = 634
[decimal]$NineMonth2026Cfo = 418
[decimal]$NineMonth2025Cfo = 410
[decimal]$Fy2025Da = 432
[decimal]$NineMonth2026Da = 403
[decimal]$NineMonth2025Da = 298
[decimal]$Fy2025Capex = 135
[decimal]$NineMonth2026Capex = 113
[decimal]$NineMonth2025Capex = 98
[decimal]$Fy2025Sbc = 82
[decimal]$NineMonth2026Sbc = 66
[decimal]$NineMonth2025Sbc = 57
[decimal]$Fy2025Software = 99
[decimal]$NineMonth2026Software = 90
[decimal]$NineMonth2025Software = 68
[decimal]$Fy2025CustomerAcquisition = 61
[decimal]$NineMonth2026CustomerAcquisition = 56
[decimal]$NineMonth2025CustomerAcquisition = 41
[decimal]$Fy2025ResidualBuyouts = 27
[decimal]$NineMonth2026ResidualBuyouts = 4
[decimal]$NineMonth2025ResidualBuyouts = 20
[decimal]$Fy2025Acquisitions = 2745
[decimal]$NineMonth2026Acquisitions = -42 # cash inflow is a negative outlay
[decimal]$NineMonth2025Acquisitions = 2568
[decimal]$Fy2025WorkingCapitalInvestment = 6
[decimal]$NineMonth2026WorkingCapitalInvestment = 40
[decimal]$NineMonth2025WorkingCapitalInvestment = 18

# Valuation and capital inputs.
[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0300
[decimal]$Shares = 90.374997
[decimal]$DebtCarrying = 5483
[decimal]$TotalEquity = 1575
[decimal]$DebtShare = $DebtCarrying / ($DebtCarrying + $TotalEquity)
[decimal]$ContinuingDebt = 4906
[decimal]$ConvertiblePrincipal = 633
[decimal]$ConvertibleEffectiveRate = 0.0090
[decimal]$ConvertibleDays = 250
[decimal]$ContinuingDebtRate = ((1990 * 0.0635) + (1650 * 0.0690) + (1266 * 0.0555)) / $ContinuingDebt
[decimal]$MinimumCash = 400
[decimal]$OtherFinancingClaims = 227 + 15 + 87
[decimal]$OriginalExcessAssets = (1242 - $ConvertiblePrincipal - 143 - $MinimumCash) - $OtherFinancingClaims
[decimal]$CorrectedExcessAssets = (1242 - 143 - $MinimumCash) - $OtherFinancingClaims

# Operating opening balances and period-one revenue construction.
[decimal]$OpeningNwc = -51
[decimal]$OpeningNetDepreciableAssets = 3235
[decimal]$Goodwill = 2739
[decimal]$OtherNetOperatingAssets = 130
[decimal]$SettlementAssetRatio = 0.1400
[decimal]$CurrentOperatingAssetRatio = 0.1640
[decimal]$NciShare = 0.0100
[decimal]$StubWeight = 37 / 365
[decimal]$NextYearWeight = 328 / 365
[decimal]$PaymentsExit = 4280
[decimal]$TfsExit = 500
[decimal]$SubscriptionExit = 400

function Decimal-Array([object[]]$Values) {
    [decimal[]]$Output = @()
    foreach ($Value in $Values) { $Output += [decimal]$Value }
    return ,$Output
}

$Cases = @{
    O1 = @{
        Name = 'Platform Flywheel'; Probability = [decimal]0.35; HasMoat = $true; TerminalR = [decimal]0.17
        PayGrowth = Decimal-Array @(0.12,0.11,0.10,0.09,0.08,0.07,0.06,0.05,0.045,0.04)
        TfsGrowth = Decimal-Array @(0.08,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.0325,0.03)
        SubGrowth = Decimal-Array @(0.03,0.05,0.05,0.05,0.045,0.04,0.035,0.0325,0.03,0.03)
        Margin = Decimal-Array @(0.10,0.11,0.12,0.13,0.14,0.145,0.15,0.15,0.15,0.15)
        Da = Decimal-Array @(0.105,0.095,0.085,0.075,0.065,0.055,0.05,0.045,0.04,0.04)
        Capex = Decimal-Array @(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025)
        Other = Decimal-Array @(0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.031,0.03,0.03)
        Nwc = Decimal-Array @(-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005)
        Tax = Decimal-Array @(0.20,0.22,0.23,0.24,0.25,0.25,0.25,0.25,0.25,0.25)
    }
    O2 = @{
        Name = 'Processor Equilibrium'; Probability = [decimal]0.40; HasMoat = $false; TerminalR = $DiscountRate
        PayGrowth = Decimal-Array @(0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.035,0.0325,0.03)
        TfsGrowth = Decimal-Array @(0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        SubGrowth = Decimal-Array @(0.00,0.02,0.025,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        Margin = Decimal-Array @(0.09,0.0925,0.095,0.0975,0.10,0.10,0.10,0.10,0.10,0.10)
        Da = Decimal-Array @(0.105,0.095,0.085,0.075,0.065,0.055,0.05,0.045,0.04,0.04)
        Capex = Decimal-Array @(0.03,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.023,0.023)
        Other = Decimal-Array @(0.04,0.039,0.038,0.037,0.035,0.033,0.031,0.029,0.028,0.028)
        Nwc = Decimal-Array @(-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01)
        Tax = Decimal-Array @(0.18,0.20,0.22,0.24,0.25,0.25,0.25,0.25,0.25,0.25)
    }
    O3 = @{
        Name = 'Roll-up Retrenchment'; Probability = [decimal]0.20; HasMoat = $false; TerminalR = $DiscountRate
        PayGrowth = Decimal-Array @(0.02,0.01,0.00,0.01,0.02,0.025,0.03,0.03,0.03,0.03)
        TfsGrowth = Decimal-Array @(-0.12,-0.08,-0.05,0.00,0.02,0.03,0.03,0.03,0.03,0.03)
        SubGrowth = Decimal-Array @(-0.05,-0.03,-0.02,0.00,0.02,0.03,0.03,0.03,0.03,0.03)
        Margin = Decimal-Array @(0.055,0.045,0.04,0.045,0.05,0.055,0.06,0.06,0.06,0.06)
        Da = Decimal-Array @(0.105,0.10,0.095,0.09,0.08,0.07,0.06,0.05,0.045,0.04)
        Capex = Decimal-Array @(0.025,0.024,0.023,0.022,0.021,0.02,0.02,0.02,0.02,0.02)
        Other = Decimal-Array @(0.03,0.029,0.028,0.027,0.026,0.025,0.025,0.025,0.025,0.025)
        Nwc = Decimal-Array @(0.005,0.005,0.004,0.003,0.002,0.001,0.00,0.00,0.00,0.00)
        Tax = Decimal-Array @(0.00,0.00,0.00,0.10,0.15,0.20,0.23,0.25,0.25,0.25)
    }
}

function Invoke-IndependentDcf {
    param(
        [string]$Id,
        [hashtable]$Case,
        [decimal]$Rate,
        [bool]$CorrectConvertibleTiming,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$Debt = if ($CorrectConvertibleTiming) { $ContinuingDebt + $ConvertiblePrincipal } else { $ContinuingDebt }
    [decimal]$Nwc = $OpeningNwc
    [decimal]$NetDepAssets = $OpeningNetDepreciableAssets
    [decimal]$PayRevenue = 0
    [decimal]$TfsRevenue = 0
    [decimal]$SubRevenue = 0
    [decimal]$DiscountFactor = 1
    [decimal]$PvExplicit = 0
    [decimal]$MaximumBalanceDifference = 0
    $Rows = @()

    for ($Year = 0; $Year -lt 10; $Year++) {
        if ($Year -eq 0) {
            $PayRevenue = $PaymentsExit * ($StubWeight + ($NextYearWeight * (1 + $Case.PayGrowth[$Year])))
            $TfsRevenue = $TfsExit * ($StubWeight + ($NextYearWeight * (1 + $Case.TfsGrowth[$Year])))
            $SubRevenue = $SubscriptionExit * ($StubWeight + ($NextYearWeight * (1 + $Case.SubGrowth[$Year])))
        } else {
            $PayRevenue *= 1 + $Case.PayGrowth[$Year]
            $TfsRevenue *= 1 + $Case.TfsGrowth[$Year]
            $SubRevenue *= 1 + $Case.SubGrowth[$Year]
        }

        [decimal]$Revenue = $PayRevenue + $TfsRevenue + $SubRevenue
        [decimal]$Margin = if ($HoldPreFadeRatios) { $Case.Margin[0] } else { $Case.Margin[$Year] }
        [decimal]$DaRatio = if ($HoldPreFadeRatios) { $Case.Da[0] } else { $Case.Da[$Year] }
        [decimal]$CapexRatio = if ($HoldPreFadeRatios) { $Case.Capex[0] } else { $Case.Capex[$Year] }
        [decimal]$NwcRatio = if ($HoldPreFadeRatios) { $Case.Nwc[0] } else { $Case.Nwc[$Year] }
        [decimal]$Ebit = $Revenue * $Margin

        [decimal]$Interest = 0
        if ($CorrectConvertibleTiming -and $Year -eq 0) {
            $Interest = ($ContinuingDebt * $ContinuingDebtRate) + ($ConvertiblePrincipal * $ConvertibleEffectiveRate * $ConvertibleDays / 365)
        } else {
            $Interest = $Debt * $ContinuingDebtRate
        }
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $Case.Tax[$Year] } else { 0 }
        [decimal]$ConsolidatedNi = $Pretax - $Tax
        [decimal]$Nci = if ($ConsolidatedNi -gt 0) { $ConsolidatedNi * $NciShare } else { 0 }
        [decimal]$PreferredDividend = if ($Year -eq 0) { 61 } elseif ($Year -eq 1) { 25 } else { 0 }
        [decimal]$CommonNi = $ConsolidatedNi - $Nci - $PreferredDividend

        [decimal]$Capex = $Revenue * $CapexRatio
        [decimal]$OtherReinvestment = $Revenue * $Case.Other[$Year]
        [decimal]$Da = $Revenue * $DaRatio
        [decimal]$AvailableDepreciableAssets = $NetDepAssets + $Capex + $OtherReinvestment
        if ($Da -gt $AvailableDepreciableAssets) { $Da = $AvailableDepreciableAssets }
        [decimal]$EndingNwc = $Revenue * $NwcRatio
        [decimal]$WorkingCapitalInvestment = $EndingNwc - $Nwc
        [decimal]$NetInvestment = $Capex - $Da + $WorkingCapitalInvestment + $OtherReinvestment
        [decimal]$GrowthBorrowing = if ($NoNewBorrowing) { 0 } else { $DebtShare * $NetInvestment }
        [decimal]$MaturityRepayment = if ($CorrectConvertibleTiming -and $Year -eq 0) { $ConvertiblePrincipal } else { 0 }
        [decimal]$NetBorrowing = $GrowthBorrowing - $MaturityRepayment
        [decimal]$EndingDebt = $Debt + $NetBorrowing
        if ($EndingDebt -lt 0) { throw "$Id year $($Year + 1) has negative debt." }
        [decimal]$OwnerCashFlow = $CommonNi + $Da - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing

        $DiscountFactor /= 1 + $Rate
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PvExplicit += $PresentValue

        [decimal]$EndingNetDepAssets = $NetDepAssets + $Capex + $OtherReinvestment - $Da
        [decimal]$SettlementAssets = $Revenue * $SettlementAssetRatio
        [decimal]$CurrentOperatingAssets = $Revenue * $CurrentOperatingAssetRatio
        [decimal]$PayablesAndAccruals = $CurrentOperatingAssets - $EndingNwc
        [decimal]$NetOperatingAssets = $MinimumCash + $EndingNwc + $EndingNetDepAssets + $Goodwill + $OtherNetOperatingAssets
        [decimal]$EquityFunding = $NetOperatingAssets - $EndingDebt
        [decimal]$Assets = $MinimumCash + $SettlementAssets + $CurrentOperatingAssets + $EndingNetDepAssets + $Goodwill + $OtherNetOperatingAssets
        [decimal]$LiabilitiesAndEquity = $SettlementAssets + $PayablesAndAccruals + $EndingDebt + $EquityFunding
        [decimal]$Difference = $Assets - $LiabilitiesAndEquity
        [decimal]$AbsoluteDifference = if ($Difference -lt 0) { -$Difference } else { $Difference }
        if ($AbsoluteDifference -gt $MaximumBalanceDifference) { $MaximumBalanceDifference = $AbsoluteDifference }
        if ($AbsoluteDifference -gt [decimal]'0.000001') { throw "$Id year $($Year + 1) does not balance." }

        $Rows += [pscustomobject]@{
            Period = $Year + 1; Revenue = $Revenue; EBIT = $Ebit; Interest = $Interest; CommonNI = $CommonNi
            DA = $Da; Capex = $Capex; WorkingCapitalInvestment = $WorkingCapitalInvestment
            OtherReinvestment = $OtherReinvestment; NetBorrowing = $NetBorrowing
            OwnerCashFlow = $OwnerCashFlow; DiscountFactor = $DiscountFactor; PresentValue = $PresentValue
            DebtEnd = $EndingDebt; BalanceDifference = $Difference
        }
        $Debt = $EndingDebt
        $Nwc = $EndingNwc
        $NetDepAssets = $EndingNetDepAssets
    }

    $Last = $Rows[-1]
    [decimal]$R = if ($Case.HasMoat) { $Case.TerminalR } else { $Rate }
    [decimal]$Year11Revenue = $Last.Revenue * (1 + $TerminalGrowth)
    [decimal]$Year11Ebit = $Year11Revenue * $Case.Margin[9]
    if ($HoldPreFadeRatios) { $Year11Ebit = $Year11Revenue * $Case.Margin[0] }
    [decimal]$Year11Nopat = $Year11Ebit * (1 - [decimal]0.25)
    [decimal]$Year11Interest = $Last.DebtEnd * $ContinuingDebtRate
    [decimal]$Year11Pretax = $Year11Ebit - $Year11Interest
    [decimal]$Year11Tax = if ($Year11Pretax -gt 0) { $Year11Pretax * [decimal]0.25 } else { 0 }
    [decimal]$Year11ConsolidatedNi = $Year11Pretax - $Year11Tax
    [decimal]$Year11Nci = if ($Year11ConsolidatedNi -gt 0) { $Year11ConsolidatedNi * $NciShare } else { 0 }
    [decimal]$Year11CommonNi = $Year11ConsolidatedNi - $Year11Nci
    [decimal]$Year11NetInvestment = ($TerminalGrowth / $R) * $Year11Nopat
    [decimal]$Year11Borrowing = if ($NoNewBorrowing) { 0 } else { $DebtShare * $Year11NetInvestment }
    [decimal]$Year11OwnerCashFlow = $Year11CommonNi - $Year11NetInvestment + $Year11Borrowing
    [decimal]$TerminalValue = $Year11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue * $DiscountFactor
    [decimal]$ExcessAssets = if ($CorrectConvertibleTiming) { $CorrectedExcessAssets } else { $OriginalExcessAssets }
    [decimal]$UnflooredEquity = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$Equity = if ($UnflooredEquity -gt 0) { $UnflooredEquity } else { 0 }

    return [pscustomobject]@{
        Id = $Id; Rows = $Rows; PvExplicit = $PvExplicit; Year11Nopat = $Year11Nopat
        Year11NetInvestment = $Year11NetInvestment; Year11OwnerCashFlow = $Year11OwnerCashFlow
        TerminalValue = $TerminalValue; PvTerminal = $PvTerminal; ExcessAssets = $ExcessAssets
        UnflooredEquity = $UnflooredEquity; PerShare = $Equity / $Shares; R = $R
        ReinvestmentShare = $TerminalGrowth / $R; MaximumBalanceDifference = $MaximumBalanceDifference
    }
}

function Number([decimal]$Value) { $Value.ToString('0.00') }
function Percent([decimal]$Value) { ($Value * 100).ToString('0.00') + '%' }

# Required small known decimal check.
[decimal]$Known = 100
$Known *= [decimal]1.10
$Known *= [decimal]1.10
if ($Known -ne [decimal]121) { throw "Known decimal check failed: $Known" }
Write-Output ('KNOWN CHECK: 100 x 1.10 x 1.10 = ' + (Number $Known))

$Baseline = [ordered]@{
    Revenue = $Fy2025Revenue + $NineMonth2026Revenue - $NineMonth2025Revenue
    EBIT = $Fy2025Ebit + $NineMonth2026Ebit - $NineMonth2025Ebit
    NetIncome = $Fy2025NetIncome + $NineMonth2026NetIncome - $NineMonth2025NetIncome
    CFO = $Fy2025Cfo + $NineMonth2026Cfo - $NineMonth2025Cfo
    DA = $Fy2025Da + $NineMonth2026Da - $NineMonth2025Da
    Capex = $Fy2025Capex + $NineMonth2026Capex - $NineMonth2025Capex
    SBC = $Fy2025Sbc + $NineMonth2026Sbc - $NineMonth2025Sbc
    Software = $Fy2025Software + $NineMonth2026Software - $NineMonth2025Software
    CustomerAcquisition = $Fy2025CustomerAcquisition + $NineMonth2026CustomerAcquisition - $NineMonth2025CustomerAcquisition
    ResidualBuyouts = $Fy2025ResidualBuyouts + $NineMonth2026ResidualBuyouts - $NineMonth2025ResidualBuyouts
    Acquisitions = $Fy2025Acquisitions + $NineMonth2026Acquisitions - $NineMonth2025Acquisitions
    WorkingCapitalInvestment = $Fy2025WorkingCapitalInvestment + $NineMonth2026WorkingCapitalInvestment - $NineMonth2025WorkingCapitalInvestment
}
Write-Output ('BASELINE: ' + (($Baseline.GetEnumerator() | ForEach-Object { $_.Key + '=' + (Number $_.Value) }) -join '; '))

[decimal]$ProbabilityTotal = $Cases.O1.Probability + $Cases.O2.Probability + $Cases.O3.Probability + [decimal]0.05
if ($ProbabilityTotal -ne [decimal]1) { throw "Probabilities sum to $ProbabilityTotal" }
Write-Output ('CHECKS: r=' + (Percent $DiscountRate) + '; probabilities=' + (Number $ProbabilityTotal) + '; L=' + (Percent $DebtShare) + '; original excess=' + (Number $OriginalExcessAssets) + '; corrected excess=' + (Number $CorrectedExcessAssets))

$Original = @{}
$Corrected = @{}
$Sensitivities = @{}
foreach ($Id in @('O1','O2','O3')) {
    $Case = $Cases[$Id]
    $Original[$Id] = Invoke-IndependentDcf -Id $Id -Case $Case -Rate $DiscountRate -CorrectConvertibleTiming $false
    $Corrected[$Id] = Invoke-IndependentDcf -Id $Id -Case $Case -Rate $DiscountRate -CorrectConvertibleTiming $true
    $Sensitivities[$Id] = [pscustomobject]@{
        Minus = Invoke-IndependentDcf -Id $Id -Case $Case -Rate ($DiscountRate - [decimal]0.01) -CorrectConvertibleTiming $true
        Plus = Invoke-IndependentDcf -Id $Id -Case $Case -Rate ($DiscountRate + [decimal]0.01) -CorrectConvertibleTiming $true
        NoBorrow = Invoke-IndependentDcf -Id $Id -Case $Case -Rate $DiscountRate -CorrectConvertibleTiming $true -NoNewBorrowing $true
        PreFade = Invoke-IndependentDcf -Id $Id -Case $Case -Rate $DiscountRate -CorrectConvertibleTiming $true -HoldPreFadeRatios $true
    }
    $Result = $Corrected[$Id]
    Write-Output ''
    Write-Output ("$Id PERIOD|Revenue|EBIT|Interest|NI common|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Owner CF|DF|PV|Debt end|Balance check")
    foreach ($Row in $Result.Rows) {
        Write-Output ((@($Row.Period,(Number $Row.Revenue),(Number $Row.EBIT),(Number $Row.Interest),(Number $Row.CommonNI),(Number $Row.DA),(Number $Row.Capex),(Number $Row.WorkingCapitalInvestment),(Number $Row.OtherReinvestment),(Number $Row.NetBorrowing),(Number $Row.OwnerCashFlow),$Row.DiscountFactor.ToString('0.000000'),(Number $Row.PresentValue),(Number $Row.DebtEnd),(Number $Row.BalanceDifference)) -join '|'))
    }
    Write-Output ("$Id ORIGINAL=" + (Number $Original[$Id].PerShare) + '; CORRECTED=' + (Number $Result.PerShare) + '; PV explicit=' + (Number $Result.PvExplicit) + '; P11 NOPAT=' + (Number $Result.Year11Nopat) + '; P11 net investment=' + (Number $Result.Year11NetInvestment) + '; P11 OCF=' + (Number $Result.Year11OwnerCashFlow) + '; TV=' + (Number $Result.TerminalValue) + '; PV TV=' + (Number $Result.PvTerminal) + '; R=' + (Percent $Result.R) + '; g/R=' + (Percent $Result.ReinvestmentShare) + '; max balance difference=' + (Number $Result.MaximumBalanceDifference))
    Write-Output ("$Id SENSITIVITIES: -100bp=" + (Number $Sensitivities[$Id].Minus.PerShare) + '; +100bp=' + (Number $Sensitivities[$Id].Plus.PerShare) + '; no new borrowing=' + (Number $Sensitivities[$Id].NoBorrow.PerShare) + '; pre-fade ratios=' + (Number $Sensitivities[$Id].PreFade.PerShare))
}

# O4: independently reproduce the recovery and apply the same contingent claims used in excess assets.
[decimal]$OriginalO4Assets = 466 + 10 + (740 * [decimal]0.70) + (127 * [decimal]0.25) + (265 * [decimal]0.30) + (42 * [decimal]0.50) + (109 * [decimal]0.10) + (2764 * [decimal]0.05) + (78 * [decimal]0.25)
[decimal]$OriginalO4Claims = 4906 + 648 + 270 + 227 + 57 + 37 + 1000
[decimal]$OriginalO4Unfloored = $OriginalO4Assets - $OriginalO4Claims
[decimal]$CorrectedO4Assets = $OriginalO4Assets + $ConvertiblePrincipal
[decimal]$CorrectedO4Claims = $OriginalO4Claims + $ConvertiblePrincipal + 15 + 87
[decimal]$CorrectedO4Unfloored = $CorrectedO4Assets - $CorrectedO4Claims
[decimal]$O4PerShare = 0
Write-Output ''
Write-Output ('O4: original assets=' + (Number $OriginalO4Assets) + '; original claims=' + (Number $OriginalO4Claims) + '; original unfloored=' + (Number $OriginalO4Unfloored) + '; corrected assets=' + (Number $CorrectedO4Assets) + '; corrected claims=' + (Number $CorrectedO4Claims) + '; corrected unfloored=' + (Number $CorrectedO4Unfloored) + '; floored/share=' + (Number $O4PerShare))

[decimal]$OriginalWeighted = ($Original.O1.PerShare * $Cases.O1.Probability) + ($Original.O2.PerShare * $Cases.O2.Probability) + ($Original.O3.PerShare * $Cases.O3.Probability)
[decimal]$CorrectedWeighted = ($Corrected.O1.PerShare * $Cases.O1.Probability) + ($Corrected.O2.PerShare * $Cases.O2.Probability) + ($Corrected.O3.PerShare * $Cases.O3.Probability)
Write-Output ('WEIGHTED: original=' + (Number $OriginalWeighted) + '; corrected=' + (Number $CorrectedWeighted) + '; change=' + (Number ($CorrectedWeighted - $OriginalWeighted)))
