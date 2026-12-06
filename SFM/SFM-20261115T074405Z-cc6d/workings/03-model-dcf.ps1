# SFM stage 03 model: outcome DCFs as of 2026-11-15
# All monetary amounts are USD millions except per-share values; shares are millions.
# Calculations use [decimal]. [math] is used only to round printed output.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Inputs: valuation constants
# -----------------------------
[decimal]$Treasury10Y = 0.0515       # U.S. Treasury, 2026-11-13
[decimal]$ImpliedERP = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$TerminalGrowth = 0.0250
[decimal]$Shares = 92.770635
[decimal]$ExcessAssets = 103.664

# September 27, 2026 balance sheet
[decimal]$TotalAssets = 4459.061
[decimal]$Cash = 228.664
[decimal]$MinimumOperatingCash = 125.000
[decimal]$Debt = 3.509 + 129.577
[decimal]$AccountsReceivable = 31.539
[decimal]$Inventory = 440.434
[decimal]$Prepaids = 35.229
[decimal]$PPE = 1246.011
[decimal]$AccountsPayable = 224.740
[decimal]$AccruedLiabilities = 272.845
[decimal]$AccruedSalaries = 65.501
[decimal]$CurrentOperatingLeases = 192.553
[decimal]$LongTermOperatingLeases = 1909.922
[decimal]$OtherLongTermLiabilities = 44.656
[decimal]$DeferredTaxLiability = 86.430

[decimal]$OperatingAssets = $TotalAssets - $ExcessAssets
[decimal]$OperatingLiabilities = $AccountsPayable + $AccruedLiabilities + $AccruedSalaries + $CurrentOperatingLeases + $LongTermOperatingLeases + $OtherLongTermLiabilities + $DeferredTaxLiability
[decimal]$OpeningInvestedCapital = $OperatingAssets - $OperatingLiabilities
[decimal]$OpeningOperatingWC = $AccountsReceivable + $Inventory + $Prepaids - $AccountsPayable - $AccruedLiabilities - $AccruedSalaries
[decimal]$OpeningOtherOperatingCapital = $OpeningInvestedCapital - $PPE - $OpeningOperatingWC
[decimal]$L = $Debt / $OpeningInvestedCapital

# Trailing baseline and period-1 build
[decimal]$TTMRevenue = 9108.394
[decimal]$FY2025Revenue = 8806.159
[decimal]$FY2026Normalized52RevenueGuide = $FY2025Revenue * 1.043
[decimal]$FY2026ExtraWeekRevenueGuide = 190.000
[decimal]$FY2026Total53RevenueGuide = $FY2026Normalized52RevenueGuide + $FY2026ExtraWeekRevenueGuide
[decimal]$YTDQ3Revenue = 6959.703
[decimal]$Q4FourteenWeekRevenueGuide = $FY2026Total53RevenueGuide - $YTDQ3Revenue
[decimal]$RemainingSevenWeekRevenueGuide = $Q4FourteenWeekRevenueGuide / 2
[decimal]$FY2026Total53EBITGuide = 605.000 + 20.000
[decimal]$YTDQ3EBIT = 542.266
[decimal]$Q4FourteenWeekEBITGuide = $FY2026Total53EBITGuide - $YTDQ3EBIT
[decimal]$RemainingSevenWeekEBITGuide = $Q4FourteenWeekEBITGuide / 2
[decimal]$Q3DA = 137.671 - 89.951
[decimal]$RemainingSevenWeekDAEstimate = $Q3DA * 7 / 13
[decimal]$YTDQ3CashCapex = 284.210
[decimal]$YTDQ3NetCapex = 275.000
[decimal]$FY2026NetCapexGuide = 310.000
[decimal]$ImpliedYTDLandlordReimbursements = $YTDQ3CashCapex - $YTDQ3NetCapex
[decimal]$FY2026CashCapexGuideEstimate = $FY2026NetCapexGuide + $ImpliedYTDLandlordReimbursements * 53 / 39
[decimal]$RemainingSevenWeekCashCapexEstimate = ($FY2026CashCapexGuideEstimate - $YTDQ3CashCapex) / 2
[decimal]$FY2026NormalizedAverageStores = (477 + 519) / 2
[decimal]$FY2026RevenuePerAverageStore = $FY2026Normalized52RevenueGuide / $FY2026NormalizedAverageStores
[decimal]$FY2027OpeningStores = 519
[decimal]$Period1FY2027Fraction = 45 / 52

# Forecast policy inputs
[decimal]$TaxRate = 0.2500
[decimal]$SBCRatio = 0.0030       # memo only; already expensed in EBIT and never added back
[decimal[]]$DebtRatePath = @(0.0760,0.0725,0.0690,0.0650,0.0610,0.0580,0.0550,0.0520,0.0500,0.0485)

$OutcomeInputs = @(
    [pscustomobject]@{
        ID='O1'; Name='Engagement Flywheel'; Probability=[decimal]0.20
        UnitGrowth=[decimal[]]@(0.10,0.10,0.10,0.09,0.09,0.08,0.07,0.06,0.04,0.025)
        Comp=[decimal[]]@(0.02,0.03,0.03,0.03,0.025,0.02,0.018,0.015,0.008,0.005)
        EBITMargin=[decimal[]]@(0.055,0.062,0.068,0.072,0.074,0.072,0.069,0.066,0.063,0.060)
        DARatio=[decimal[]]@(0.0200,0.0200,0.0195,0.0190,0.0185,0.0182,0.0180,0.0178,0.0176,0.0175)
        CapexRatio=[decimal[]]@(0.0380,0.0380,0.0370,0.0360,0.0350,0.0340,0.0330,0.0320,0.0310,0.0300)
        WCFactor=[decimal[]]@(0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10)
    },
    [pscustomobject]@{
        ID='O2'; Name='Store Resilience'; Probability=[decimal]0.40
        UnitGrowth=[decimal[]]@(0.09,0.09,0.09,0.08,0.08,0.07,0.06,0.05,0.04,0.03)
        Comp=[decimal[]]@(0.00,0.005,0.010,0.010,0.010,0.008,0.007,0.005,0.003,0.002)
        EBITMargin=[decimal[]]@(0.053,0.056,0.060,0.062,0.063,0.061,0.059,0.057,0.055,0.053)
        DARatio=[decimal[]]@(0.0200,0.0200,0.0195,0.0190,0.0185,0.0182,0.0180,0.0178,0.0176,0.0175)
        CapexRatio=[decimal[]]@(0.0360,0.0360,0.0350,0.0340,0.0330,0.0320,0.0310,0.0300,0.0295,0.0290)
        WCFactor=[decimal[]]@(0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10,0.10)
    },
    [pscustomobject]@{
        ID='O3'; Name='Margin Repair'; Probability=[decimal]0.30
        UnitGrowth=[decimal[]]@(0.06,0.06,0.06,0.05,0.05,0.04,0.035,0.03,0.025,0.02)
        Comp=[decimal[]]@(-0.01,0.00,0.01,0.015,0.015,0.012,0.010,0.008,0.005,0.003)
        EBITMargin=[decimal[]]@(0.048,0.050,0.052,0.054,0.055,0.053,0.051,0.049,0.047,0.045)
        DARatio=[decimal[]]@(0.0200,0.0200,0.0198,0.0195,0.0192,0.0190,0.0188,0.0185,0.0182,0.0180)
        CapexRatio=[decimal[]]@(0.0320,0.0320,0.0310,0.0300,0.0290,0.0285,0.0280,0.0275,0.0270,0.0270)
        WCFactor=[decimal[]]@(0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08,0.08)
    },
    [pscustomobject]@{
        ID='O4'; Name='Format Retrenchment'; Probability=[decimal]0.10
        UnitGrowth=[decimal[]]@(0.01,0.00,-0.01,-0.01,0.00,0.01,0.015,0.02,0.02,0.02)
        Comp=[decimal[]]@(-0.03,-0.02,-0.01,0.00,0.005,0.010,0.010,0.008,0.005,0.003)
        EBITMargin=[decimal[]]@(-0.010,0.010,0.020,0.028,0.035,0.038,0.040,0.041,0.042,0.042)
        DARatio=[decimal[]]@(0.0210,0.0230,0.0230,0.0220,0.0210,0.0205,0.0200,0.0197,0.0193,0.0190)
        CapexRatio=[decimal[]]@(0.0230,0.0180,0.0150,0.0170,0.0200,0.0220,0.0240,0.0255,0.0265,0.0270)
        WCFactor=[decimal[]]@(0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05)
    }
)

function Get-DiscountFactor {
    param([decimal]$Rate, [int]$Periods)
    [decimal]$Factor = 1
    for ($i=1; $i -le $Periods; $i++) { $Factor = $Factor * (1 + $Rate) }
    return $Factor
}

function Get-OutcomeValueAtRate {
    param($Model, [decimal]$Rate)
    [decimal]$PV = 0
    [decimal]$Factor = 1
    foreach ($Row in $Model.Rows) {
        $Factor = $Factor * (1 + $Rate)
        $PV = $PV + ($Row.OwnerCash / $Factor)
    }
    [decimal]$TerminalValue = $Model.Terminal.OwnerCash / ($Rate - $TerminalGrowth)
    $PV = $PV + ($TerminalValue / $Factor) + $ExcessAssets
    [decimal]$Unfloored = $PV / $Shares
    [decimal]$Floored = if ($Unfloored -lt 0) { 0 } else { $Unfloored }
    return [pscustomobject]@{ Rate=$Rate; EquityValue=$PV; UnflooredPerShare=$Unfloored; PerShare=$Floored }
}

function Build-Outcome {
    param(
        $Outcome,
        [bool]$ZeroBorrowing = $false,
        [bool]$PreFade = $false,
        [Nullable[decimal]]$TerminalCapexRatioOverride = $null
    )

    $Rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$PriorRevenue = $TTMRevenue
    [decimal]$BeginStores = $FY2027OpeningStores
    [decimal]$RevenuePerAverageStore = $FY2026RevenuePerAverageStore
    [decimal]$BeginDebt = $Debt
    [decimal]$BeginPPE = $PPE
    [decimal]$BeginOWC = $OpeningOperatingWC
    [decimal]$BeginIC = $OpeningInvestedCapital

    for ($i=0; $i -lt 10; $i++) {
        [int]$j = if ($PreFade -and $i -ge 5) { 4 } else { $i }
        [decimal]$UnitGrowth = $Outcome.UnitGrowth[$j]
        [decimal]$Comp = $Outcome.Comp[$j]
        [decimal]$TargetEBITMargin = $Outcome.EBITMargin[$j]
        [decimal]$DARatio = $Outcome.DARatio[$j]
        [decimal]$CapexRatio = $Outcome.CapexRatio[$j]
        [decimal]$WCFactor = $Outcome.WCFactor[$j]

        [decimal]$AverageStores = 0
        [decimal]$EndStores = 0
        [decimal]$Revenue = 0
        if ($i -eq 0) {
            # Only future receipts: seven weeks remaining in guided Q4 plus 45 weeks of FY2027 economics.
            $EndStores = $BeginStores * (1 + $UnitGrowth * $Period1FY2027Fraction)
            $AverageStores = ($BeginStores + $EndStores) / 2
            $RevenuePerAverageStore = $FY2026RevenuePerAverageStore * (1 + $Comp)
            $Revenue = $RemainingSevenWeekRevenueGuide + $Period1FY2027Fraction * $AverageStores * $RevenuePerAverageStore
        } else {
            $EndStores = $BeginStores * (1 + $UnitGrowth)
            $AverageStores = ($BeginStores + $EndStores) / 2
            $RevenuePerAverageStore = $RevenuePerAverageStore * (1 + $Comp)
            $Revenue = $AverageStores * $RevenuePerAverageStore
        }

        [decimal]$RevenueGrowth = $Revenue / $PriorRevenue - 1
        [decimal]$EBIT = 0
        [decimal]$DA = 0
        [decimal]$Capex = 0
        if ($i -eq 0) {
            [decimal]$FY2027PortionRevenue = $Revenue - $RemainingSevenWeekRevenueGuide
            $EBIT = $RemainingSevenWeekEBITGuide + $FY2027PortionRevenue * $TargetEBITMargin
            $DA = $RemainingSevenWeekDAEstimate + $FY2027PortionRevenue * $DARatio
            $Capex = $RemainingSevenWeekCashCapexEstimate + $FY2027PortionRevenue * $CapexRatio
        } else {
            $EBIT = $Revenue * $TargetEBITMargin
            $DA = $Revenue * $DARatio
            $Capex = $Revenue * $CapexRatio
        }
        [decimal]$EBITMargin = $EBIT / $Revenue
        [decimal]$Interest = $BeginDebt * $DebtRatePath[$i]
        [decimal]$PreTaxIncome = $EBIT - $Interest
        [decimal]$Tax = if ($PreTaxIncome -gt 0) { $PreTaxIncome * $TaxRate } else { 0 }
        [decimal]$NetIncome = $PreTaxIncome - $Tax
        [decimal]$WCInvestment = ($Revenue - $PriorRevenue) * $WCFactor
        [decimal]$OtherReinvestment = 0
        [decimal]$NetInvestment = $Capex - $DA + $WCInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = if ($ZeroBorrowing) { 0 } else { $L * $NetInvestment }
        [decimal]$OwnerCash = $NetIncome + $DA - $Capex - $WCInvestment - $OtherReinvestment + $NetBorrowing
        [decimal]$SBCMemo = $Revenue * $SBCRatio
        [decimal]$EndDebt = $BeginDebt + $NetBorrowing
        [decimal]$EndPPE = $BeginPPE + $Capex - $DA
        [decimal]$EndOWC = $BeginOWC + $WCInvestment
        [decimal]$EndIC = $EndPPE + $EndOWC + $OpeningOtherOperatingCapital
        [decimal]$EndEquityIC = $EndIC - $EndDebt
        [datetime]$EndDate = (Get-Date '2026-11-15').AddYears($i + 1)

        $Rows.Add([pscustomobject]@{
            Period=$i+1; EndDate=$EndDate; UnitGrowth=$UnitGrowth; Comp=$Comp; BeginStores=$BeginStores; EndStores=$EndStores; AverageStores=$AverageStores
            Revenue=$Revenue; RevenueGrowth=$RevenueGrowth; EBITMargin=$EBITMargin; EBIT=$EBIT; Interest=$Interest; PreTax=$PreTaxIncome; Tax=$Tax; NetIncome=$NetIncome
            SBCMemo=$SBCMemo; DA=$DA; Capex=$Capex; WCInvestment=$WCInvestment; OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
            OwnerCash=$OwnerCash; OwnerCashMargin=$OwnerCash/$Revenue; PPE=$EndPPE; OWC=$EndOWC; OtherOperatingCapital=$OpeningOtherOperatingCapital
            InvestedCapital=$EndIC; Debt=$EndDebt; EquityInvestedCapital=$EndEquityIC
        })

        $PriorRevenue = $Revenue
        $BeginStores = $EndStores
        $BeginDebt = $EndDebt
        $BeginPPE = $EndPPE
        $BeginOWC = $EndOWC
        $BeginIC = $EndIC
    }

    $Last = $Rows[9]
    [decimal]$TerminalRevenue = $Last.Revenue * (1 + $TerminalGrowth)
    [decimal]$TerminalEBITMargin = $Last.EBITMargin
    [decimal]$TerminalDARatio = $Last.DA / $Last.Revenue
    [decimal]$TerminalEBIT = $TerminalRevenue * $TerminalEBITMargin
    [decimal]$TerminalInterest = $Last.Debt * $DebtRatePath[9]
    [decimal]$TerminalPreTax = $TerminalEBIT - $TerminalInterest
    [decimal]$TerminalTax = if ($TerminalPreTax -gt 0) { $TerminalPreTax * $TaxRate } else { 0 }
    [decimal]$TerminalNetIncome = $TerminalPreTax - $TerminalTax
    [decimal]$TerminalDA = $TerminalRevenue * $TerminalDARatio
    [decimal]$TerminalWCFactor = if ($PreFade) { $Outcome.WCFactor[4] } else { $Outcome.WCFactor[9] }
    [decimal]$TerminalWCInvestment = ($TerminalRevenue - $Last.Revenue) * $TerminalWCFactor
    [decimal]$TerminalCapex = 0

    if ($null -ne $TerminalCapexRatioOverride) {
        $TerminalCapex = $TerminalRevenue * [decimal]$TerminalCapexRatioOverride
    } elseif ($PreFade) {
        $TerminalCapex = $TerminalRevenue * $Outcome.CapexRatio[4]
    } else {
        # No durable moat was established. Set owner-funded terminal reinvestment so g / reinvestment rate = r.
        [decimal]$TargetOwnerReinvestment = $TerminalNetIncome * ($TerminalGrowth / $R)
        [decimal]$TargetTotalNetInvestment = $TargetOwnerReinvestment / (1 - $L)
        $TerminalCapex = $TerminalDA + $TargetTotalNetInvestment - $TerminalWCInvestment
    }

    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWCInvestment
    [decimal]$TerminalNetBorrowing = if ($ZeroBorrowing) { 0 } else { $L * $TerminalNetInvestment }
    [decimal]$TerminalOwnerCash = $TerminalNetIncome + $TerminalDA - $TerminalCapex - $TerminalWCInvestment + $TerminalNetBorrowing
    [decimal]$TerminalOwnerReinvestment = $TerminalNetInvestment - $TerminalNetBorrowing
    [decimal]$TerminalReinvestmentRate = $TerminalOwnerReinvestment / $TerminalNetIncome
    [decimal]$TerminalImpliedReturn = $TerminalGrowth / $TerminalReinvestmentRate
    [decimal]$TerminalIC = $Last.InvestedCapital + $TerminalNetInvestment
    [decimal]$TerminalDebt = $Last.Debt + $TerminalNetBorrowing
    [decimal]$TerminalEquityIC = $TerminalIC - $TerminalDebt
    [decimal]$TerminalBSReturn = ($TerminalNetIncome - $Last.NetIncome) / ($TerminalEquityIC - $Last.EquityInvestedCapital)

    $Terminal = [pscustomobject]@{
        Revenue=$TerminalRevenue; Growth=$TerminalGrowth; EBITMargin=$TerminalEBITMargin; EBIT=$TerminalEBIT; Interest=$TerminalInterest; Tax=$TerminalTax; NetIncome=$TerminalNetIncome
        DARatio=$TerminalDARatio; DA=$TerminalDA; Capex=$TerminalCapex; CapexRatio=$TerminalCapex/$TerminalRevenue; WCInvestment=$TerminalWCInvestment
        NetInvestment=$TerminalNetInvestment; NetBorrowing=$TerminalNetBorrowing; OwnerReinvestment=$TerminalOwnerReinvestment; ReinvestmentRate=$TerminalReinvestmentRate
        OwnerCash=$TerminalOwnerCash; ImpliedReturn=$TerminalImpliedReturn; InvestedCapital=$TerminalIC; Debt=$TerminalDebt; EquityInvestedCapital=$TerminalEquityIC; BalanceSheetReturn=$TerminalBSReturn
    }

    $Model = [pscustomobject]@{ ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$Rows; Terminal=$Terminal; ZeroBorrowing=$ZeroBorrowing; PreFade=$PreFade }
    $Model | Add-Member -NotePropertyName Value -NotePropertyValue (Get-OutcomeValueAtRate -Model $Model -Rate $R)
    return $Model
}

function N2([decimal]$x) { return ('{0:N2}' -f [math]::Round($x,2)) }
function N3([decimal]$x) { return ('{0:N3}' -f [math]::Round($x,3)) }
function P1([decimal]$x) { return ('{0:N1}%' -f [math]::Round($x*100,1)) }

$Results = [System.Collections.Generic.List[object]]::new()
foreach ($Outcome in $OutcomeInputs) {
    $Base = Build-Outcome -Outcome $Outcome
    [decimal]$TerminalCapexRatio = $Base.Terminal.CapexRatio
    $NoBorrow = Build-Outcome -Outcome $Outcome -ZeroBorrowing $true -TerminalCapexRatioOverride $TerminalCapexRatio
    $PreFade = Build-Outcome -Outcome $Outcome -PreFade $true
    $LowRate = Get-OutcomeValueAtRate -Model $Base -Rate ($R - 0.0100)
    $HighRate = Get-OutcomeValueAtRate -Model $Base -Rate ($R + 0.0100)
    $Results.Add([pscustomobject]@{ Outcome=$Outcome; Base=$Base; NoBorrow=$NoBorrow; PreFade=$PreFade; LowRate=$LowRate; HighRate=$HighRate })
}

Write-Output "DECIMAL TEST: 2 + 3 * 4 = $([decimal]2 + [decimal]3 * [decimal]4)"
Write-Output "CONSTANTS"
Write-Output "Treasury10Y=$Treasury10Y; ERP=$ImpliedERP; r=$R; g=$TerminalGrowth; shares=$Shares; excess_assets=$ExcessAssets"
Write-Output "Operating assets=$OperatingAssets; operating liabilities=$OperatingLiabilities; opening IC=$OpeningInvestedCapital; debt=$Debt; L=$L"
Write-Output "Opening PPE=$PPE; opening OWC=$OpeningOperatingWC; other operating capital=$OpeningOtherOperatingCapital"
Write-Output "P1 build: remaining 7-week guided revenue=$RemainingSevenWeekRevenueGuide; EBIT=$RemainingSevenWeekEBITGuide; D&A estimate=$RemainingSevenWeekDAEstimate; cash capex estimate=$RemainingSevenWeekCashCapexEstimate; FY26 normalized revenue/average store=$FY2026RevenuePerAverageStore; FY27 fraction=$Period1FY2027Fraction"

foreach ($Result in $Results) {
    $Base = $Result.Base
    Write-Output ""
    Write-Output "$($Base.ID) $($Base.Name) -- INCOME SCHEDULE"
    Write-Output "P|End|Stores|Unit%|Comp%|Revenue|Growth%|EBIT%|EBIT|Interest|Tax|Net income"
    foreach ($Row in $Base.Rows) {
        Write-Output "$($Row.Period)|$($Row.EndDate.ToString('yyyy-MM-dd'))|$(N2 $Row.EndStores)|$(P1 $Row.UnitGrowth)|$(P1 $Row.Comp)|$(N2 $Row.Revenue)|$(P1 $Row.RevenueGrowth)|$(P1 $Row.EBITMargin)|$(N2 $Row.EBIT)|$(N2 $Row.Interest)|$(N2 $Row.Tax)|$(N2 $Row.NetIncome)"
    }
    Write-Output "$($Base.ID) $($Base.Name) -- OWNER CASH / OPERATING BALANCE SHEET"
    Write-Output "P|D&A|Capex|WC investment|Net investment|Net borrowing|Owner cash|OCF%|PPE|OWC|Invested capital|Debt"
    foreach ($Row in $Base.Rows) {
        Write-Output "$($Row.Period)|$(N2 $Row.DA)|$(N2 $Row.Capex)|$(N2 $Row.WCInvestment)|$(N2 $Row.NetInvestment)|$(N2 $Row.NetBorrowing)|$(N2 $Row.OwnerCash)|$(P1 $Row.OwnerCashMargin)|$(N2 $Row.PPE)|$(N2 $Row.OWC)|$(N2 $Row.InvestedCapital)|$(N2 $Row.Debt)"
    }
    Write-Output "Terminal: revenue=$(N2 $Base.Terminal.Revenue); growth=$(P1 $Base.Terminal.Growth); EBIT margin=$(P1 $Base.Terminal.EBITMargin); D&A=$(N2 $Base.Terminal.DA); capex=$(N2 $Base.Terminal.Capex); WC=$(N2 $Base.Terminal.WCInvestment); owner reinvestment=$(N2 $Base.Terminal.OwnerReinvestment); reinvestment rate=$(P1 $Base.Terminal.ReinvestmentRate); g/reinvestment=$(P1 $Base.Terminal.ImpliedReturn); BS return=$(P1 $Base.Terminal.BalanceSheetReturn); OCF=$(N2 $Base.Terminal.OwnerCash)"
    Write-Output "Value/share=$(N2 $Base.Value.PerShare); no-borrow=$(N2 $Result.NoBorrow.Value.PerShare); pre-fade hold=$(N2 $Result.PreFade.Value.PerShare); r-100bp=$(N2 $Result.LowRate.PerShare); r+100bp=$(N2 $Result.HighRate.PerShare)"
}

[decimal]$WeightedValue = 0
[decimal]$WeightedNoBorrow = 0
foreach ($Result in $Results) {
    $WeightedValue += $Result.Outcome.Probability * $Result.Base.Value.PerShare
    $WeightedNoBorrow += $Result.Outcome.Probability * $Result.NoBorrow.Value.PerShare
}
Write-Output ""
Write-Output "OUTCOME VALUES"
Write-Output "ID|Name|Probability|Per share|No borrowing|Pre-fade hold|r-100bp|r+100bp"
foreach ($Result in $Results) {
    Write-Output "$($Result.Outcome.ID)|$($Result.Outcome.Name)|$(P1 $Result.Outcome.Probability)|$(N2 $Result.Base.Value.PerShare)|$(N2 $Result.NoBorrow.Value.PerShare)|$(N2 $Result.PreFade.Value.PerShare)|$(N2 $Result.LowRate.PerShare)|$(N2 $Result.HighRate.PerShare)"
}
Write-Output "Weighted scenario value=$(N2 $WeightedValue); weighted no-borrow=$(N2 $WeightedNoBorrow); probability sum=$((($OutcomeInputs | ForEach-Object Probability) | Measure-Object -Sum).Sum)"
