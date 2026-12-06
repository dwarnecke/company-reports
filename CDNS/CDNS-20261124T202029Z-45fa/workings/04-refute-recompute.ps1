# CDNS refute-stage independent DCF recomputation
# Units: USD millions except per-share amounts. All arithmetic uses [decimal].
# Inputs are stated here; this script does not invoke the model-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function DecimalArray([string]$Text) {
    [decimal[]]$result = @()
    foreach ($item in $Text.Split(',')) {
        $result += [decimal]::Parse($item.Trim(), [Globalization.CultureInfo]::InvariantCulture)
    }
    return $result
}

function MaxDecimal([decimal]$Left, [decimal]$Right) {
    if ($Left -gt $Right) { return $Left }
    return $Right
}

# ----- Independently entered source and policy inputs -----
[decimal]$TreasuryYield = 0.0491 # Treasury's 2026-11-24 row, now published
[decimal]$ImpliedEquityPremium = 0.0441
[decimal]$BaseRate = $TreasuryYield + $ImpliedEquityPremium
[decimal]$DilutedShares = 275.278

[decimal]$TtmRevenue = 6132.096
[decimal]$TtmOperatingIncome = 1773.695
[decimal]$TtmNetIncomeReported = 1380.619
[decimal]$TtmDa = 384.718
[decimal]$TtmCapex = 204.295
[decimal]$TtmWcInvestment = 311.745
[decimal]$TtmAcquisitions = 2322.272
[decimal]$TtmPurchasedIntangibles = 6.975
[decimal]$TtmNetBorrowing = 150.000
[decimal]$TtmInterestExpense = 126.564
[decimal]$NormalizedTaxRate = 0.27

[decimal]$Cash = 1452.020
[decimal]$LongTermInvestments = 145.037
[decimal]$CurrentMarketableEquityInvestments = 10.530
[decimal]$CurrentDebtInvestments = 80.663
[decimal]$CurrentInvestments = $CurrentMarketableEquityInvestments + $CurrentDebtInvestments
[decimal]$MinimumCashRatio = 0.05
[decimal]$DebtAtValuation = 2633.242
[decimal]$BookEquity = 6875.251
[decimal]$DebtCoupon = 0.048

# Prior-year inputs used only to recheck the model's historical ROIC benchmark.
[decimal]$PriorRevenue = 5296.759
[decimal]$PriorCash = 3001.317
[decimal]$PriorLongTermInvestments = 67.517
[decimal]$PriorCurrentMarketableEquityInvestments = 83.244
[decimal]$PriorCurrentDebtInvestments = 70.970
[decimal]$PriorDebt = 2480.150
[decimal]$PriorBookEquity = 5474.181

[decimal]$Receivables = 1110.591
[decimal]$Inventory = 448.824
[decimal]$Prepaids = 342.452
[decimal]$AccountsPayableAndAccrued = 805.365
[decimal]$CurrentDeferredRevenue = 1012.305

[decimal]$Fy26Revenue = 6402.000
[decimal]$Fy26OperatingMargin = 0.287
[decimal]$NineMonthRevenue = 4691.982
[decimal]$NineMonthOperatingIncome = 1310.360
[decimal[]]$CategoryMix = DecimalArray '0.69,0.15,0.16'
[decimal]$Q4BridgeDays = 37
[decimal]$Q4Days = 92
[decimal]$Fy27BridgeDays = 328
[decimal]$YearDays = 365

[decimal]$MinimumCash = $TtmRevenue * $MinimumCashRatio
[decimal]$ExcessAssets = $Cash - $MinimumCash + $LongTermInvestments + $CurrentInvestments
[decimal]$InvestedCapital = $DebtAtValuation + $BookEquity - $ExcessAssets
[decimal]$DebtShare = $DebtAtValuation / $InvestedCapital
[decimal]$OpeningCurrentOperatingAssets = $Receivables + $Inventory + $Prepaids - $CurrentInvestments
[decimal]$OpeningCurrentOperatingLiabilities = $AccountsPayableAndAccrued + $CurrentDeferredRevenue
[decimal]$OpeningWorkingCapital = $MinimumCash + $OpeningCurrentOperatingAssets - $OpeningCurrentOperatingLiabilities
[decimal]$OpeningLongLivedAssets = $InvestedCapital - $OpeningWorkingCapital
[decimal]$CurrentOperatingAssetRatio = $OpeningCurrentOperatingAssets / $TtmRevenue
[decimal]$PriorMinimumCash = $PriorRevenue * $MinimumCashRatio
[decimal]$PriorExcessAssets = $PriorCash - $PriorMinimumCash + $PriorLongTermInvestments + $PriorCurrentMarketableEquityInvestments + $PriorCurrentDebtInvestments
[decimal]$PriorInvestedCapital = $PriorDebt + $PriorBookEquity - $PriorExcessAssets
[decimal]$HistoricalRoic = ($TtmOperatingIncome * (1 - $NormalizedTaxRate)) / (($InvestedCapital + $PriorInvestedCapital) / 2)

[decimal]$ImpliedQ4Revenue = $Fy26Revenue - $NineMonthRevenue
[decimal]$ImpliedQ4OperatingIncome = ($Fy26Revenue * $Fy26OperatingMargin) - $NineMonthOperatingIncome
[decimal[]]$Fy26CategoryRevenue = @(
    $Fy26Revenue * $CategoryMix[0]
    $Fy26Revenue * $CategoryMix[1]
    $Fy26Revenue * $CategoryMix[2]
)
[decimal[]]$Q4CategoryRevenue = @(
    $ImpliedQ4Revenue * $CategoryMix[0]
    $ImpliedQ4Revenue * $CategoryMix[1]
    $ImpliedQ4Revenue * $CategoryMix[2]
)

[decimal[]]$CommonTax = DecimalArray '0.27,0.265,0.26,0.255,0.25,0.2475,0.245,0.2425,0.24,0.24'

$Cases = @(
    [ordered]@{
        ID='1'; Name='Platform convergence'; Probability=[decimal]0.40; G=[decimal]0.035; R=[decimal]0.18; RAtRate=$false
        Fy27Growth=@(DecimalArray '0.12,0.15,0.18')
        CoreGrowth=@(DecimalArray '0,0.11,0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.045')
        IpGrowth=@(DecimalArray '0,0.14,0.13,0.11,0.09,0.08,0.07,0.06,0.055,0.05')
        SdaGrowth=@(DecimalArray '0,0.16,0.14,0.12,0.10,0.09,0.08,0.07,0.06,0.055')
        Fy27Margin=[decimal]0.31; Margin=@(DecimalArray '0,0.32,0.33,0.33,0.328,0.325,0.32,0.317,0.313,0.31')
        Tax=$CommonTax; Sbc=@(DecimalArray '0.09,0.09,0.088,0.085,0.082,0.08,0.078,0.075,0.0725,0.07')
        Da=@(DecimalArray '0.062,0.058,0.054,0.05,0.046,0.042,0.038,0.035,0.033,0.032')
        Capex=@(DecimalArray '0.033,0.033,0.032,0.032,0.031,0.031,0.03,0.03,0.03,0.03')
        Other=@(DecimalArray '0.02,0.02,0.02,0.018,0.016,0.014,0.012,0.01,0.008,0.0075')
        WorkingCapital=@(DecimalArray '0.07,0.07,0.07,0.069,0.068,0.067,0.066,0.065,0.065,0.065')
    },
    [ordered]@{
        ID='2'; Name='Core fortress'; Probability=[decimal]0.40; G=[decimal]0.03; R=[decimal]0.15; RAtRate=$false
        Fy27Growth=@(DecimalArray '0.10,0.12,0.08')
        CoreGrowth=@(DecimalArray '0,0.09,0.08,0.07,0.065,0.06,0.055,0.05,0.045,0.04')
        IpGrowth=@(DecimalArray '0,0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.045,0.04')
        SdaGrowth=@(DecimalArray '0,0.07,0.06,0.05,0.045,0.04,0.035,0.03,0.03,0.03')
        Fy27Margin=[decimal]0.295; Margin=@(DecimalArray '0,0.30,0.305,0.305,0.303,0.302,0.30,0.30,0.30,0.30')
        Tax=$CommonTax; Sbc=@(DecimalArray '0.09,0.09,0.088,0.087,0.085,0.084,0.082,0.08,0.078,0.075')
        Da=@(DecimalArray '0.062,0.058,0.054,0.05,0.046,0.042,0.038,0.035,0.033,0.032')
        Capex=@(DecimalArray '0.032,0.031,0.03,0.03,0.029,0.029,0.028,0.028,0.028,0.028')
        Other=@(DecimalArray '0.01,0.01,0.01,0.009,0.008,0.007,0.006,0.005,0.005,0.005')
        WorkingCapital=@(DecimalArray '0.07,0.07,0.07,0.068,0.066,0.064,0.062,0.06,0.06,0.06')
    },
    [ordered]@{
        ID='3'; Name='Workflow erosion'; Probability=[decimal]0.15; G=[decimal]0.02; R=[decimal]0; RAtRate=$true
        Fy27Growth=@(DecimalArray '0.04,0.05,0.05')
        CoreGrowth=@(DecimalArray '0,0.02,0,-0.02,-0.01,0,0.01,0.015,0.02,0.02')
        IpGrowth=@(DecimalArray '0,0.03,0.01,-0.01,0,0.01,0.015,0.02,0.02,0.02')
        SdaGrowth=@(DecimalArray '0,0.03,0.01,-0.01,0,0.01,0.015,0.02,0.02,0.02')
        Fy27Margin=[decimal]0.26; Margin=@(DecimalArray '0,0.24,0.21,0.19,0.19,0.195,0.20,0.205,0.21,0.21')
        Tax=$CommonTax; Sbc=@(DecimalArray '0.09,0.092,0.095,0.095,0.093,0.092,0.09,0.088,0.086,0.085')
        Da=@(DecimalArray '0.065,0.063,0.06,0.055,0.05,0.045,0.04,0.036,0.033,0.03')
        Capex=@(DecimalArray '0.03,0.03,0.028,0.027,0.026,0.025,0.025,0.025,0.025,0.025')
        Other=@(DecimalArray '0.015,0.015,0.015,0.013,0.011,0.009,0.007,0.005,0.005,0.005')
        WorkingCapital=@(DecimalArray '0.085,0.09,0.09,0.088,0.085,0.082,0.08,0.075,0.07,0.07')
    },
    [ordered]@{
        ID='4'; Name='Regulatory retreat'; Probability=[decimal]0.05; G=[decimal]0.025; R=[decimal]0.14; RAtRate=$false
        Fy27Growth=@(DecimalArray '0,-0.08,0.04')
        CoreGrowth=@(DecimalArray '0,0.06,0.07,0.06,0.06,0.055,0.05,0.045,0.035,0.03')
        IpGrowth=@(DecimalArray '0,0.07,0.08,0.07,0.06,0.055,0.05,0.045,0.035,0.03')
        SdaGrowth=@(DecimalArray '0,0.07,0.08,0.07,0.06,0.055,0.05,0.045,0.035,0.03')
        Fy27Margin=[decimal]0.25; Margin=@(DecimalArray '0,0.26,0.27,0.28,0.28,0.285,0.29,0.29,0.29,0.29')
        Tax=@(DecimalArray '0.28,0.28,0.27,0.265,0.26,0.255,0.25,0.25,0.25,0.25')
        Sbc=@(DecimalArray '0.09,0.092,0.092,0.09,0.088,0.086,0.084,0.082,0.081,0.08')
        Da=@(DecimalArray '0.065,0.062,0.058,0.053,0.048,0.044,0.04,0.036,0.033,0.032')
        Capex=@(DecimalArray '0.032,0.031,0.03,0.029,0.028,0.028,0.027,0.027,0.027,0.027')
        Other=@(DecimalArray '0.012,0.012,0.012,0.01,0.009,0.008,0.007,0.006,0.005,0.005')
        WorkingCapital=@(DecimalArray '0.08,0.085,0.085,0.082,0.08,0.077,0.074,0.07,0.067,0.065')
    }
)

function Measure-Case {
    param(
        [hashtable]$Case,
        [decimal]$Rate,
        [ValidateSet('Base','NoPositiveBorrowing','ZeroNetBorrowing')][string]$Funding = 'Base',
        [bool]$HoldPreFade = $false
    )

    [decimal[]]$fy27 = @(0,0,0)
    [decimal[]]$category = @(0,0,0)
    for ($c = 0; $c -lt 3; $c++) {
        $fy27[$c] = $Fy26CategoryRevenue[$c] * (1 + $Case.Fy27Growth[$c])
        $category[$c] = ($Q4CategoryRevenue[$c] * $Q4BridgeDays / $Q4Days) + ($fy27[$c] * $Fy27BridgeDays / $YearDays)
    }
    [decimal]$p1Revenue = $category[0] + $category[1] + $category[2]
    [decimal]$p1OperatingIncome = ($ImpliedQ4OperatingIncome * $Q4BridgeDays / $Q4Days) + (($fy27[0] + $fy27[1] + $fy27[2]) * $Case.Fy27Margin * $Fy27BridgeDays / $YearDays)
    [decimal]$p1Margin = $p1OperatingIncome / $p1Revenue

    [decimal]$debt = $DebtAtValuation
    [decimal]$workingCapital = $OpeningWorkingCapital
    [decimal]$longLivedAssets = $OpeningLongLivedAssets
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$maximumBalanceError = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        [int]$i = $period - 1
        if ($period -gt 1) {
            $category[0] *= 1 + $Case.CoreGrowth[$i]
            $category[1] *= 1 + $Case.IpGrowth[$i]
            $category[2] *= 1 + $Case.SdaGrowth[$i]
        }
        [decimal]$revenue = $category[0] + $category[1] + $category[2]
        [decimal]$margin = if ($period -eq 1) { $p1Margin } else { $Case.Margin[$i] }
        [decimal]$daRatio = $Case.Da[$i]
        [decimal]$capexRatio = $Case.Capex[$i]
        [decimal]$wcRatio = $Case.WorkingCapital[$i]
        if ($HoldPreFade -and $period -ge 4) {
            $margin = $Case.Margin[2]
            $daRatio = $Case.Da[2]
            $capexRatio = $Case.Capex[2]
            $wcRatio = $Case.WorkingCapital[2]
        }

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$interest = $debt * $DebtCoupon
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = (MaxDecimal $pretax 0) * $Case.Tax[$i]
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$other = $revenue * $Case.Other[$i]
        [decimal]$endingWorkingCapital = $revenue * $wcRatio
        [decimal]$wcInvestment = $endingWorkingCapital - $workingCapital
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$plannedBorrowing = $DebtShare * $netInvestment
        [decimal]$netBorrowing = $plannedBorrowing
        if ($Funding -eq 'NoPositiveBorrowing' -and $plannedBorrowing -gt 0) { $netBorrowing = 0 }
        if ($Funding -eq 'ZeroNetBorrowing') { $netBorrowing = 0 }
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome - $netInvestment + $netBorrowing

        [decimal]$endingLongLivedAssets = $longLivedAssets + $capex + $other - $da
        [decimal]$endingInvestedCapital = $endingWorkingCapital + $endingLongLivedAssets
        [decimal]$endingEquity = $endingInvestedCapital - $endingDebt
        [decimal]$periodMinimumCash = $revenue * $MinimumCashRatio
        [decimal]$currentAssets = $revenue * $CurrentOperatingAssetRatio
        [decimal]$currentLiabilities = $periodMinimumCash + $currentAssets - $endingWorkingCapital
        [decimal]$balanceError = ($periodMinimumCash + $currentAssets + $endingLongLivedAssets) - ($currentLiabilities + $endingDebt + $endingEquity)
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maximumBalanceError) { $maximumBalanceError = $balanceError }

        $discountFactor /= 1 + $Rate
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvExplicit += $presentValue
        $rows += [pscustomobject]@{
            Period=$period; Core=$category[0]; IP=$category[1]; SDA=$category[2]
            Revenue=$revenue; Margin=$margin; OperatingIncome=$operatingIncome
            NetIncome=$netIncome; DA=$da; Capex=$capex; WorkingCapitalInvestment=$wcInvestment
            OtherReinvestment=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PresentValue=$presentValue
            Debt=$endingDebt; InvestedCapital=$endingInvestedCapital; BalanceError=$balanceError
        }
        $debt = $endingDebt
        $workingCapital = $endingWorkingCapital
        $longLivedAssets = $endingLongLivedAssets
    }

    $p10 = $rows[-1]
    [decimal]$terminalR = if ($Case.RAtRate) { $Rate } else { $Case.R }
    [decimal]$p11Revenue = $p10.Revenue * (1 + $Case.G)
    [decimal]$p11OperatingIncome = $p11Revenue * $p10.Margin
    [decimal]$p11Nopat = $p11OperatingIncome * (1 - $Case.Tax[9])
    [decimal]$p11NetIncome = ($p11OperatingIncome - ($p10.Debt * $DebtCoupon)) * (1 - $Case.Tax[9])
    [decimal]$p11NetInvestment = ($Case.G / $terminalR) * $p11Nopat
    [decimal]$p11PlannedBorrowing = $DebtShare * $p11NetInvestment
    [decimal]$p11NetBorrowing = $p11PlannedBorrowing
    if ($Funding -eq 'NoPositiveBorrowing' -and $p11PlannedBorrowing -gt 0) { $p11NetBorrowing = 0 }
    if ($Funding -eq 'ZeroNetBorrowing') { $p11NetBorrowing = 0 }
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11NetBorrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($Rate - $Case.G)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$equity = MaxDecimal $unflooredEquity 0

    return [pscustomobject]@{
        ID=$Case.ID; Name=$Case.Name; Probability=$Case.Probability; Rows=$rows
        G=$Case.G; R=$terminalR
        PerShare=$equity/$DilutedShares; UnflooredPerShare=$unflooredEquity/$DilutedShares
        PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; TerminalValue=$terminalValue
        P11NetIncome=$p11NetIncome; P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment
        P11NetBorrowing=$p11NetBorrowing; P11OwnerCashFlow=$p11OwnerCashFlow
        TerminalReinvestmentShare=$p11NetInvestment/$p11Nopat
        MaximumBalanceError=$maximumBalanceError
    }
}

# Small known check required by policy.
[decimal]$KnownPv = [decimal]100 / (1 + [decimal]0.10)
if ($KnownPv -lt [decimal]90.90 -or $KnownPv -gt [decimal]90.92) { throw 'Decimal discount check failed.' }

# Independently recomputed trailing owner cash flow, including reported acquisition reinvestment.
[decimal]$TtmNormalizedNetIncome = ($TtmOperatingIncome - $TtmInterestExpense) * (1 - $NormalizedTaxRate)
[decimal]$TtmOtherReinvestment = $TtmAcquisitions + $TtmPurchasedIntangibles
[decimal]$TtmNetInvestment = $TtmCapex - $TtmDa + $TtmWcInvestment + $TtmOtherReinvestment
[decimal]$TtmOwnerCashFlow = $TtmNormalizedNetIncome - $TtmNetInvestment + $TtmNetBorrowing

[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
$BaseResults = @{}
$SensitivityResults = @{}
foreach ($case in $Cases) {
    $probabilitySum += $case.Probability
    $base = Measure-Case -Case $case -Rate $BaseRate
    $minus = Measure-Case -Case $case -Rate ($BaseRate - [decimal]0.01)
    $plus = Measure-Case -Case $case -Rate ($BaseRate + [decimal]0.01)
    $noNewBorrowing = Measure-Case -Case $case -Rate $BaseRate -Funding NoPositiveBorrowing
    $zeroNetBorrowing = Measure-Case -Case $case -Rate $BaseRate -Funding ZeroNetBorrowing
    $held = Measure-Case -Case $case -Rate $BaseRate -HoldPreFade $true
    $BaseResults[$case.ID] = $base
    $SensitivityResults[$case.ID] = [pscustomobject]@{
        Minus100=$minus.PerShare; Plus100=$plus.PerShare
        NoNewBorrowing=$noNewBorrowing.PerShare; ZeroNetBorrowing=$zeroNetBorrowing.PerShare; HoldRatios=$held.PerShare
    }
    $weightedValue += $case.Probability * $base.PerShare
}

Write-Output ('Known_PV={0:N12}' -f $KnownPv)
Write-Output ('r={0:P4}; probability_sum={1:N4}; shares={2:N3}; excess_assets={3:N3}; L={4:P6}' -f $BaseRate,$probabilitySum,$DilutedShares,$ExcessAssets,$DebtShare)
Write-Output ('current_IC={0:N3}; prior_IC={1:N3}; historical_ROIC={2:P6}' -f $InvestedCapital,$PriorInvestedCapital,$HistoricalRoic)
Write-Output ('implied_Q4_revenue={0:N3}; implied_Q4_margin={1:P6}; opening_operating_WC={2:N3}; opening_long_lived={3:N3}' -f $ImpliedQ4Revenue,($ImpliedQ4OperatingIncome/$ImpliedQ4Revenue),$OpeningWorkingCapital,$OpeningLongLivedAssets)
Write-Output ('TTM reported_NI={0:N3}; normalized_NI={1:N3}; net_investment={2:N3}; owner_cash_flow={3:N3}' -f $TtmNetIncomeReported,$TtmNormalizedNetIncome,$TtmNetInvestment,$TtmOwnerCashFlow)

foreach ($case in $Cases) {
    $result = $BaseResults[$case.ID]
    Write-Output ('OUTCOME {0} {1}' -f $case.ID,$case.Name)
    foreach ($row in $result.Rows) {
        Write-Output ('P{0}: Rev={1:N3}; OM={2:P4}; NI={3:N3}; DA={4:N3}; Capex={5:N3}; WCInv={6:N3}; Other={7:N3}; NetInv={8:N3}; Borrow={9:N3}; OCF={10:N3}; DF={11:N10}; PV={12:N3}; Debt={13:N3}; IC={14:N3}' -f $row.Period,$row.Revenue,$row.Margin,$row.NetIncome,$row.DA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PresentValue,$row.Debt,$row.InvestedCapital)
    }
    Write-Output ('Terminal: P10_core_share={0:P6}; g={1:P4}; R={2:P4}; P11_NI={3:N3}; NOPAT={4:N3}; NetInv={5:N3}; Borrow={6:N3}; OCF={7:N3}; reinvestment_share={8:P6}; TV={9:N3}; PV_explicit={10:N3}; PV_TV={11:N3}; per_share={12:N6}; unfloored={13:N6}; max_balance_error={14:N12}' -f ($result.Rows[-1].Core/$result.Rows[-1].Revenue),$result.G,$result.R,$result.P11NetIncome,$result.P11Nopat,$result.P11NetInvestment,$result.P11NetBorrowing,$result.P11OwnerCashFlow,$result.TerminalReinvestmentShare,$result.TerminalValue,$result.PvExplicit,$result.PvTerminal,$result.PerShare,$result.UnflooredPerShare,$result.MaximumBalanceError)
    $sensitivity = $SensitivityResults[$case.ID]
    Write-Output ('Sensitivity: minus100={0:N6}; plus100={1:N6}; no_positive_borrowing={2:N6}; old_zero_net_borrowing={3:N6}; held_ratios={4:N6}' -f $sensitivity.Minus100,$sensitivity.Plus100,$sensitivity.NoNewBorrowing,$sensitivity.ZeroNetBorrowing,$sensitivity.HoldRatios)
}
Write-Output ('Probability_weighted_value={0:N6}' -f $weightedValue)
