# Cadence Design Systems (CDNS) model-stage DCF
# All monetary inputs and outputs are USD millions except per-share values.
# All calculations use [decimal]; discount factors are built by repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function DA([string]$Text) {
    [decimal[]]$values = @()
    foreach ($part in $Text.Split(',')) {
        $values += [decimal]::Parse($part.Trim(), [Globalization.CultureInfo]::InvariantCulture)
    }
    return $values
}

function MaxD([decimal]$A, [decimal]$B) { if ($A -gt $B) { return $A }; return $B }

# ----- Valuation and reported-company inputs -----
[decimal]$Treasury10Y = 0.0492       # 2026-11-23 Treasury nominal par yield
[decimal]$EquityRiskPremium = 0.0441 # 2026-11-01 Damodaran TTM adjusted-payout implied ERP
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$Shares = 275.278            # Q3 2026 diluted weighted-average shares

[decimal]$TtmRevenue = 6132.096
[decimal]$TtmOperatingIncome = 1773.695
[decimal]$NormalizedTaxRate = 0.27
[decimal]$Cash = 1452.020
[decimal]$LongTermInvestments = 145.037
[decimal]$MinimumCashRatio = 0.05
[decimal]$MinimumCash = $TtmRevenue * $MinimumCashRatio
[decimal]$ExcessAssets = ($Cash - $MinimumCash) + $LongTermInvestments
[decimal]$Debt = 150.000 + 498.809 + 1984.433 # carrying value at 2026-09-30
[decimal]$BookEquity = 6875.251
[decimal]$InvestedCapital = $Debt + $BookEquity - $ExcessAssets
[decimal]$DebtShare = $Debt / $InvestedCapital
[decimal]$DebtInterestRate = 0.0480

# Prior-year invested capital for the historical ROIC benchmark.
[decimal]$PriorRevenue = 5296.759
[decimal]$PriorCash = 3001.317
[decimal]$PriorLongTermInvestments = 67.517
[decimal]$PriorDebt = 2480.150
[decimal]$PriorBookEquity = 5474.181
[decimal]$PriorMinimumCash = $PriorRevenue * $MinimumCashRatio
[decimal]$PriorExcessAssets = ($PriorCash - $PriorMinimumCash) + $PriorLongTermInvestments
[decimal]$PriorInvestedCapital = $PriorDebt + $PriorBookEquity - $PriorExcessAssets
[decimal]$AverageInvestedCapital = ($InvestedCapital + $PriorInvestedCapital) / 2
[decimal]$TtmNopat = $TtmOperatingIncome * (1 - $NormalizedTaxRate)
[decimal]$TtmRoic = $TtmNopat / $AverageInvestedCapital

# Latest operating-balance-sheet inputs, excluding financing debt and excess cash.
[decimal]$Receivables = 1110.591
[decimal]$Inventory = 448.824
[decimal]$Prepaids = 342.452
[decimal]$AccountsPayableAccrued = 805.365
[decimal]$CurrentDeferredRevenue = 1012.305
[decimal]$OpeningCurrentOperatingAssets = $Receivables + $Inventory + $Prepaids
[decimal]$OpeningCurrentOperatingLiabilities = $AccountsPayableAccrued + $CurrentDeferredRevenue
[decimal]$OpeningWorkingCapital = $MinimumCash + $OpeningCurrentOperatingAssets - $OpeningCurrentOperatingLiabilities
[decimal]$OpeningLongLivedNetOperatingAssets = $InvestedCapital - $OpeningWorkingCapital
[decimal]$CurrentOperatingAssetRatio = $OpeningCurrentOperatingAssets / $TtmRevenue

# FY2026 guidance and period-one bridge inputs.
[decimal]$Fy2026Revenue = (6387 + 6417) / 2
[decimal]$Fy2026OperatingMargin = (0.282 + 0.292) / 2
[decimal]$NineMonth2026Revenue = 4691.982
[decimal]$NineMonth2026OperatingIncome = 1310.360
[decimal]$ImpliedQ4Revenue = $Fy2026Revenue - $NineMonth2026Revenue
[decimal]$ImpliedQ4OperatingIncome = ($Fy2026Revenue * $Fy2026OperatingMargin) - $NineMonth2026OperatingIncome
[decimal]$ImpliedQ4OperatingMargin = $ImpliedQ4OperatingIncome / $ImpliedQ4Revenue
[decimal]$Q4BridgeDays = 37
[decimal]$Q4Days = 92
[decimal]$Fy2027BridgeDays = 328
[decimal]$YearDays = 365

# Product-category mix (not reportable segments) reported for Q3 and nine months 2026.
[decimal[]]$CategoryMix = DA '0.69,0.15,0.16'
[decimal[]]$Fy2026CategoryRevenue = @(
    ($Fy2026Revenue * $CategoryMix[0])
    ($Fy2026Revenue * $CategoryMix[1])
    ($Fy2026Revenue * $CategoryMix[2])
)
[decimal[]]$Q4CategoryRevenue = @(
    ($ImpliedQ4Revenue * $CategoryMix[0])
    ($ImpliedQ4Revenue * $CategoryMix[1])
    ($ImpliedQ4Revenue * $CategoryMix[2])
)

# Common tax path: the FY2026 effective rate fades toward a normalized blended rate.
[decimal[]]$CommonTax = DA '0.27,0.265,0.26,0.255,0.25,0.2475,0.245,0.2425,0.24,0.24'

# Each outcome has FY2027 growth followed by period 2-10 growth, and ten annual ratios.
$Outcomes = @(
    [ordered]@{
        ID='1'; Name='Platform convergence'; Probability=[decimal]0.40; G=[decimal]0.035; R=[decimal]0.18; RMode='fixed'
        Fy2027Growth=@(DA '0.12,0.15,0.18')
        CoreGrowth=@(DA '0,0.11,0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.045')
        IpGrowth=@(DA '0,0.14,0.13,0.11,0.09,0.08,0.07,0.06,0.055,0.05')
        SdaGrowth=@(DA '0,0.16,0.14,0.12,0.10,0.09,0.08,0.07,0.06,0.055')
        Fy2027Margin=[decimal]0.31
        Margin=@(DA '0,0.32,0.33,0.33,0.328,0.325,0.32,0.317,0.313,0.31')
        Tax=$CommonTax
        Sbc=@(DA '0.09,0.09,0.088,0.085,0.082,0.08,0.078,0.075,0.0725,0.07')
        Da=@(DA '0.062,0.058,0.054,0.05,0.046,0.042,0.038,0.035,0.033,0.032')
        Capex=@(DA '0.033,0.033,0.032,0.032,0.031,0.031,0.03,0.03,0.03,0.03')
        Other=@(DA '0.02,0.02,0.02,0.018,0.016,0.014,0.012,0.01,0.008,0.0075')
        WorkingCapital=@(DA '0.07,0.07,0.07,0.069,0.068,0.067,0.066,0.065,0.065,0.065')
    },
    [ordered]@{
        ID='2'; Name='Core fortress'; Probability=[decimal]0.40; G=[decimal]0.03; R=[decimal]0.15; RMode='fixed'
        Fy2027Growth=@(DA '0.10,0.12,0.08')
        CoreGrowth=@(DA '0,0.09,0.08,0.07,0.065,0.06,0.055,0.05,0.045,0.04')
        IpGrowth=@(DA '0,0.10,0.09,0.08,0.07,0.06,0.055,0.05,0.045,0.04')
        SdaGrowth=@(DA '0,0.07,0.06,0.05,0.045,0.04,0.035,0.03,0.03,0.03')
        Fy2027Margin=[decimal]0.295
        Margin=@(DA '0,0.30,0.305,0.305,0.303,0.302,0.30,0.30,0.30,0.30')
        Tax=$CommonTax
        Sbc=@(DA '0.09,0.09,0.088,0.087,0.085,0.084,0.082,0.08,0.078,0.075')
        Da=@(DA '0.062,0.058,0.054,0.05,0.046,0.042,0.038,0.035,0.033,0.032')
        Capex=@(DA '0.032,0.031,0.03,0.03,0.029,0.029,0.028,0.028,0.028,0.028')
        Other=@(DA '0.01,0.01,0.01,0.009,0.008,0.007,0.006,0.005,0.005,0.005')
        WorkingCapital=@(DA '0.07,0.07,0.07,0.068,0.066,0.064,0.062,0.06,0.06,0.06')
    },
    [ordered]@{
        ID='3'; Name='Workflow erosion'; Probability=[decimal]0.15; G=[decimal]0.02; R=[decimal]0; RMode='rate'
        Fy2027Growth=@(DA '0.04,0.05,0.05')
        CoreGrowth=@(DA '0,0.02,0,-0.02,-0.01,0,0.01,0.015,0.02,0.02')
        IpGrowth=@(DA '0,0.03,0.01,-0.01,0,0.01,0.015,0.02,0.02,0.02')
        SdaGrowth=@(DA '0,0.03,0.01,-0.01,0,0.01,0.015,0.02,0.02,0.02')
        Fy2027Margin=[decimal]0.26
        Margin=@(DA '0,0.24,0.21,0.19,0.19,0.195,0.20,0.205,0.21,0.21')
        Tax=$CommonTax
        Sbc=@(DA '0.09,0.092,0.095,0.095,0.093,0.092,0.09,0.088,0.086,0.085')
        Da=@(DA '0.065,0.063,0.06,0.055,0.05,0.045,0.04,0.036,0.033,0.03')
        Capex=@(DA '0.03,0.03,0.028,0.027,0.026,0.025,0.025,0.025,0.025,0.025')
        Other=@(DA '0.015,0.015,0.015,0.013,0.011,0.009,0.007,0.005,0.005,0.005')
        WorkingCapital=@(DA '0.085,0.09,0.09,0.088,0.085,0.082,0.08,0.075,0.07,0.07')
    },
    [ordered]@{
        ID='4'; Name='Regulatory retreat'; Probability=[decimal]0.05; G=[decimal]0.025; R=[decimal]0.14; RMode='fixed'
        Fy2027Growth=@(DA '0,-0.08,0.04')
        CoreGrowth=@(DA '0,0.06,0.07,0.06,0.06,0.055,0.05,0.045,0.035,0.03')
        IpGrowth=@(DA '0,0.07,0.08,0.07,0.06,0.055,0.05,0.045,0.035,0.03')
        SdaGrowth=@(DA '0,0.07,0.08,0.07,0.06,0.055,0.05,0.045,0.035,0.03')
        Fy2027Margin=[decimal]0.25
        Margin=@(DA '0,0.26,0.27,0.28,0.28,0.285,0.29,0.29,0.29,0.29')
        Tax=@(DA '0.28,0.28,0.27,0.265,0.26,0.255,0.25,0.25,0.25,0.25')
        Sbc=@(DA '0.09,0.092,0.092,0.09,0.088,0.086,0.084,0.082,0.081,0.08')
        Da=@(DA '0.065,0.062,0.058,0.053,0.048,0.044,0.04,0.036,0.033,0.032')
        Capex=@(DA '0.032,0.031,0.03,0.029,0.028,0.028,0.027,0.027,0.027,0.027')
        Other=@(DA '0.012,0.012,0.012,0.01,0.009,0.008,0.007,0.006,0.005,0.005')
        WorkingCapital=@(DA '0.08,0.085,0.085,0.082,0.08,0.077,0.074,0.07,0.067,0.065')
    }
)

function Invoke-Outcome {
    param(
        [hashtable]$Outcome,
        [decimal]$Rate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal[]]$fy2027 = @(0,0,0)
    [decimal[]]$category = @(0,0,0)
    for ($c = 0; $c -lt 3; $c++) {
        $fy2027[$c] = $Fy2026CategoryRevenue[$c] * (1 + $Outcome.Fy2027Growth[$c])
        $category[$c] = ($Q4CategoryRevenue[$c] * $Q4BridgeDays / $Q4Days) + ($fy2027[$c] * $Fy2027BridgeDays / $YearDays)
    }

    [decimal]$p1Revenue = $category[0] + $category[1] + $category[2]
    [decimal]$p1OperatingIncome = ($ImpliedQ4OperatingIncome * $Q4BridgeDays / $Q4Days) + (($fy2027[0] + $fy2027[1] + $fy2027[2]) * $Outcome.Fy2027Margin * $Fy2027BridgeDays / $YearDays)
    [decimal]$p1Margin = $p1OperatingIncome / $p1Revenue

    [decimal]$openingDebt = $Debt
    [decimal]$openingWorkingCapital = $OpeningWorkingCapital
    [decimal]$openingLongLived = $OpeningLongLivedNetOperatingAssets
    [decimal]$discountFactor = 1
    [decimal]$pvCashFlows = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        [int]$i = $period - 1
        if ($period -gt 1) {
            $category[0] = $category[0] * (1 + $Outcome.CoreGrowth[$i])
            $category[1] = $category[1] * (1 + $Outcome.IpGrowth[$i])
            $category[2] = $category[2] * (1 + $Outcome.SdaGrowth[$i])
        }
        [decimal]$revenue = $category[0] + $category[1] + $category[2]

        [decimal]$margin = if ($period -eq 1) { $p1Margin } else { $Outcome.Margin[$i] }
        [decimal]$daRatio = $Outcome.Da[$i]
        [decimal]$capexRatio = $Outcome.Capex[$i]
        [decimal]$workingCapitalRatio = $Outcome.WorkingCapital[$i]
        if ($HoldPreFadeRatios -and $period -ge 4) {
            $margin = $Outcome.Margin[2]
            $daRatio = $Outcome.Da[2]
            $capexRatio = $Outcome.Capex[2]
            $workingCapitalRatio = $Outcome.WorkingCapital[2]
        }

        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$interest = $openingDebt * $DebtInterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = (MaxD $pretaxIncome 0) * $Outcome.Tax[$i]
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$sbc = $revenue * $Outcome.Sbc[$i]
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$otherReinvestment = $revenue * $Outcome.Other[$i]

        [decimal]$endingWorkingCapital = $revenue * $workingCapitalRatio
        [decimal]$workingCapitalInvestment = $endingWorkingCapital - $openingWorkingCapital
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($NoNewBorrowing) { 0 } else { $DebtShare * $netInvestment }
        [decimal]$endingDebt = $openingDebt + $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        [decimal]$endingLongLived = $openingLongLived + $capex + $otherReinvestment - $da
        [decimal]$endingInvestedCapital = $endingWorkingCapital + $endingLongLived
        [decimal]$endingOwnersEquity = $endingInvestedCapital - $endingDebt
        [decimal]$minimumCashBalance = $revenue * $MinimumCashRatio
        [decimal]$currentOperatingAssets = $revenue * $CurrentOperatingAssetRatio
        [decimal]$currentOperatingLiabilities = $minimumCashBalance + $currentOperatingAssets - $endingWorkingCapital
        [decimal]$balanceCheck = ($minimumCashBalance + $currentOperatingAssets + $endingLongLived) - ($currentOperatingLiabilities + $endingDebt + $endingOwnersEquity)

        $discountFactor = $discountFactor / (1 + $Rate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pv

        $rows += [pscustomobject]@{
            Period=$period; EndDate=([datetime]'2027-11-24').AddYears($period-1).ToString('yyyy-MM-dd')
            Core=$category[0]; IP=$category[1]; SDA=$category[2]; Revenue=$revenue
            Margin=$margin; OperatingIncome=$operatingIncome; Interest=$interest; TaxRate=$Outcome.Tax[$i]
            NetIncome=$netIncome; SBC=$sbc; DA=$da; Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PresentValue=$pv
            MinimumCash=$minimumCashBalance; CurrentOperatingAssets=$currentOperatingAssets
            CurrentOperatingLiabilities=$currentOperatingLiabilities; LongLivedNet=$endingLongLived
            InvestedCapital=$endingInvestedCapital; Debt=$endingDebt; OwnersEquity=$endingOwnersEquity; BalanceCheck=$balanceCheck
        }

        $openingDebt = $endingDebt
        $openingWorkingCapital = $endingWorkingCapital
        $openingLongLived = $endingLongLived
    }

    $p10 = $rows[-1]
    [decimal]$terminalR = if ($Outcome.RMode -eq 'rate') { $Rate } else { $Outcome.R }
    [decimal]$period11Revenue = $p10.Revenue * (1 + $Outcome.G)
    [decimal]$period11OperatingIncome = $period11Revenue * $p10.Margin
    [decimal]$period11Interest = $p10.Debt * $DebtInterestRate
    [decimal]$period11TaxRate = $Outcome.Tax[9]
    [decimal]$period11NetIncome = ($period11OperatingIncome - $period11Interest) * (1 - $period11TaxRate)
    [decimal]$period11Nopat = $period11OperatingIncome * (1 - $period11TaxRate)
    [decimal]$period11NetInvestment = ($Outcome.G / $terminalR) * $period11Nopat
    [decimal]$period11NetBorrowing = if ($NoNewBorrowing) { 0 } else { $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $Outcome.G)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquityValue = $pvCashFlows + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = MaxD $unflooredEquityValue 0
    [decimal]$perShare = $equityValue / $Shares
    [decimal]$unflooredPerShare = $unflooredEquityValue / $Shares

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$rows
        G=$Outcome.G; R=$terminalR; ReinvestmentShare=($Outcome.G / $terminalR)
        Period11Revenue=$period11Revenue; Period11OperatingIncome=$period11OperatingIncome
        Period11NetIncome=$period11NetIncome; Period11Nopat=$period11Nopat
        Period11NetInvestment=$period11NetInvestment; Period11NetBorrowing=$period11NetBorrowing
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue
        PvCashFlows=$pvCashFlows; PvTerminal=$pvTerminal; UnflooredEquityValue=$unflooredEquityValue
        EquityValue=$equityValue; PerShare=$perShare; UnflooredPerShare=$unflooredPerShare
    }
}

# Sanity check: one-year PV of 100 at 10% must be 90.909090... using decimal division.
[decimal]$knownPv = [decimal]100 / (1 + [decimal]0.10)
if ($knownPv -lt [decimal]90.90 -or $knownPv -gt [decimal]90.92) {
    throw "Discount sanity check failed: $knownPv"
}

$BaseResults = @{}
$SensitivityResults = @{}
[decimal]$weightedValue = 0
foreach ($outcome in $Outcomes) {
    $base = Invoke-Outcome -Outcome $outcome -Rate $DiscountRate
    $BaseResults[$outcome.ID] = $base
    $minus = Invoke-Outcome -Outcome $outcome -Rate ($DiscountRate - [decimal]0.01)
    $plus = Invoke-Outcome -Outcome $outcome -Rate ($DiscountRate + [decimal]0.01)
    $noBorrowing = Invoke-Outcome -Outcome $outcome -Rate $DiscountRate -NoNewBorrowing $true
    $holdRatios = Invoke-Outcome -Outcome $outcome -Rate $DiscountRate -HoldPreFadeRatios $true
    $SensitivityResults[$outcome.ID] = [pscustomobject]@{
        Minus100=$minus.PerShare; Plus100=$plus.PerShare; NoBorrowing=$noBorrowing.PerShare; HoldRatios=$holdRatios.PerShare
    }
    $weightedValue += $outcome.Probability * $base.PerShare
}

Write-Output ("SanityCheck_PV100at10={0:N12}" -f $knownPv)
Write-Output ("r={0:P4}; Treasury={1:P4}; ERP={2:P4}; Shares={3:N3}; ExcessAssets={4:N3}; L={5:P4}; TTM_ROIC={6:P4}" -f $DiscountRate,$Treasury10Y,$EquityRiskPremium,$Shares,$ExcessAssets,$DebtShare,$TtmRoic)
Write-Output ("FY2026_midpoint={0:N3}; implied_Q4_revenue={1:N3}; implied_Q4_GAAP_margin={2:P4}" -f $Fy2026Revenue,$ImpliedQ4Revenue,$ImpliedQ4OperatingMargin)
Write-Output ("Opening_working_capital={0:N3}; opening_long_lived_net_operating_assets={1:N3}; opening_invested_capital={2:N3}" -f $OpeningWorkingCapital,$OpeningLongLivedNetOperatingAssets,$InvestedCapital)

foreach ($outcome in $Outcomes) {
    $result = $BaseResults[$outcome.ID]
    Write-Output "OUTCOME $($outcome.ID): $($outcome.Name)"
    foreach ($row in $result.Rows) {
        Write-Output ("P{0} {1} Core={2:N1} IP={3:N1} SDA={4:N1} Rev={5:N1} OM={6:P1} OI={7:N1} Int={8:N1} Tax={9:P1} NI={10:N1} SBC={11:N1} DA={12:N1} Capex={13:N1} WCInv={14:N1} Other={15:N1} Borrow={16:N1} OCF={17:N1} DF={18:N6} PV={19:N1} Debt={20:N1} IC={21:N1} Equity={22:N1} Check={23:N6}" -f $row.Period,$row.EndDate,$row.Core,$row.IP,$row.SDA,$row.Revenue,$row.Margin,$row.OperatingIncome,$row.Interest,$row.TaxRate,$row.NetIncome,$row.SBC,$row.DA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PresentValue,$row.Debt,$row.InvestedCapital,$row.OwnersEquity,$row.BalanceCheck)
    }
    Write-Output ("Terminal g={0:P2} R={1:P2} ReinvestmentShare={2:P2} P11_NI={3:N1} P11_NOPAT={4:N1} P11_NetInv={5:N1} P11_Borrow={6:N1} P11_OCF={7:N1} TV={8:N1} PV10={9:N1} PVTV={10:N1} Excess={11:N1} Unfloored={12:N1} PerShare={13:N2}" -f $result.G,$result.R,$result.ReinvestmentShare,$result.Period11NetIncome,$result.Period11Nopat,$result.Period11NetInvestment,$result.Period11NetBorrowing,$result.Period11OwnerCashFlow,$result.TerminalValue,$result.PvCashFlows,$result.PvTerminal,$ExcessAssets,$result.UnflooredEquityValue,$result.PerShare)
    $s = $SensitivityResults[$outcome.ID]
    Write-Output ("Sensitivity Minus100={0:N2} Plus100={1:N2} NoBorrow={2:N2} HoldP3Ratios={3:N2}" -f $s.Minus100,$s.Plus100,$s.NoBorrowing,$s.HoldRatios)
}
Write-Output ("ProbabilityWeightedPerShare={0:N2}" -f $weightedValue)
