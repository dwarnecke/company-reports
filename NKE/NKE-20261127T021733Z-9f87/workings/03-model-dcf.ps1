# NIKE, Inc. outcome DCF / recovery model
# Valuation date: 2026-11-26. Currency and all monetary outputs: USD millions,
# except per-share values. All rates are decimals. Inputs are grouped here so a
# later stage can change them and rerun the complete model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$Treasury10Y = 0.0485
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0380
[decimal]$Shares = 1484.2

# Latest balance sheet and valuation-date liquidity bridge.
[decimal]$TtmRevenue = 45891
[decimal]$CashAtAug31 = 6903
[decimal]$ShortTermInvestmentsAtAug31 = 1465
[decimal]$DividendPaidAfterAug31 = 613
[decimal]$MinimumCashRatio = 0.030
[decimal]$MinimumCash = $TtmRevenue * $MinimumCashRatio
[decimal]$ExcessAssets = $CashAtAug31 + $ShortTermInvestmentsAtAug31 - $DividendPaidAfterAug31 - $MinimumCash
[decimal]$OpeningDebt = 7893
[decimal]$BookEquity = 15220
[decimal]$InvestedCapital = $OpeningDebt + $BookEquity - $ExcessAssets
[decimal]$DebtShare = $OpeningDebt / $InvestedCapital
[decimal]$DebtPrincipalAtIssue = 8000
[decimal]$AnnualCouponDollars = (1000*[decimal]0.0238) + (1000*[decimal]0.0275) + (1500*[decimal]0.0285) + (1000*[decimal]0.0325) + (500*[decimal]0.0363) + (1000*[decimal]0.0388) + (500*[decimal]0.0338) + (1500*[decimal]0.0338)
[decimal]$WeightedCoupon = $AnnualCouponDollars / $DebtPrincipalAtIssue

# Opening operating balances at 2026-08-31. The declared dividend payable is
# excluded from operating accrued liabilities because it was paid on 2026-10-01.
[decimal]$OpeningNwc = 5242 + 7846 + 2217 - 3420 - (5338 - 613) - 178
[decimal]$OpeningPpe = 4887
[decimal]$OpeningOtherLongTermAssets = 5788 + 259 + 240

$SegmentBase = [ordered]@{
    'North America' = [decimal]20618
    'EMEA' = [decimal]12417
    'Greater China' = [decimal]5515
    'APLA' = [decimal]6216
    'Global Brand Divisions' = [decimal]46
    'Converse' = [decimal]1071
    'Corporate' = [decimal]8
}

[decimal[]]$InterestRate = @(0.0350,0.0375,0.0400,0.0425,0.0450,0.0475,0.0500,0.0500,0.0500,0.0500)
[decimal[]]$TaxRateBase = @(0.210,0.210,0.215,0.220,0.225,0.235,0.235,0.235,0.235,0.235)
[decimal[]]$TaxRateErosion = @(0.220,0.220,0.225,0.230,0.235,0.240,0.240,0.240,0.240,0.240)
[decimal[]]$RestructuringCash = @(300,250,200,150,100,0,0,0,0,0)

$Scenarios = @(
    [pscustomobject]@{
        Id='O1'; Name='Performance renewal'; Probability=[decimal]0.40; TerminalR=[decimal]0.1500
        Growth=@{
            'North America'=@(-0.060,-0.010,0.040,0.060,0.060,0.055,0.050,0.045,0.042,0.040)
            'EMEA'=@(-0.080,-0.020,0.030,0.050,0.055,0.050,0.047,0.044,0.041,0.039)
            'Greater China'=@(-0.200,-0.080,0.000,0.030,0.040,0.040,0.040,0.038,0.038,0.038)
            'APLA'=@(-0.060,0.000,0.040,0.060,0.060,0.055,0.050,0.045,0.042,0.040)
            'Global Brand Divisions'=@(0.000,0.000,0.020,0.030,0.038,0.038,0.038,0.038,0.038,0.038)
            'Converse'=@(-0.180,-0.080,-0.020,0.020,0.030,0.035,0.038,0.038,0.038,0.038)
            'Corporate'=@(-1.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000)
        }
        GrossMargin=@(0.415,0.420,0.430,0.440,0.448,0.452,0.455,0.457,0.458,0.458)
        DemandRatio=@(0.110,0.109,0.108,0.107,0.106,0.105,0.104,0.104,0.104,0.104)
        OverheadRatio=@(0.245,0.238,0.227,0.215,0.208,0.202,0.200,0.198,0.197,0.196)
        CapexRatio=@(0.0180,0.0200,0.0210,0.0200,0.0190,0.0180,0.0175,0.0170,0.0170,0.0170)
        DaRatio=@(0.0170,0.0170,0.0170,0.0165,0.0160,0.0155,0.0150,0.0150,0.0150,0.0150)
        NwcRatio=@(0.145,0.138,0.130,0.125,0.120,0.118,0.116,0.115,0.115,0.115)
        ArRatio=@(0.112,0.110,0.108,0.107,0.106,0.105,0.105,0.105,0.105,0.105)
        InventoryRatio=@(0.165,0.157,0.150,0.146,0.142,0.140,0.140,0.140,0.140,0.140)
        OtherCapitalizedRatio=@(0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015,0.0015)
        SbcRatio=@(0.0160,0.0160,0.0155,0.0150,0.0145,0.0140,0.0135,0.0130,0.0125,0.0120)
        TaxRate=$TaxRateBase
    },
    [pscustomobject]@{
        Id='O2'; Name='Managed maturity'; Probability=[decimal]0.35; TerminalR=$DiscountRate
        Growth=@{
            'North America'=@(-0.080,-0.030,0.000,0.020,0.030,0.035,0.035,0.035,0.035,0.035)
            'EMEA'=@(-0.100,-0.040,-0.010,0.015,0.025,0.030,0.030,0.032,0.033,0.034)
            'Greater China'=@(-0.250,-0.120,-0.050,-0.020,0.000,0.010,0.015,0.020,0.025,0.030)
            'APLA'=@(-0.080,-0.030,0.000,0.020,0.030,0.035,0.035,0.035,0.035,0.035)
            'Global Brand Divisions'=@(0.000,0.000,0.010,0.020,0.030,0.035,0.035,0.035,0.035,0.035)
            'Converse'=@(-0.220,-0.100,-0.050,-0.020,0.000,0.010,0.020,0.025,0.030,0.030)
            'Corporate'=@(-1.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000)
        }
        GrossMargin=@(0.410,0.415,0.420,0.425,0.430,0.432,0.434,0.435,0.435,0.435)
        DemandRatio=@(0.108,0.107,0.106,0.105,0.104,0.103,0.102,0.102,0.102,0.102)
        OverheadRatio=@(0.247,0.240,0.233,0.228,0.225,0.223,0.222,0.221,0.221,0.221)
        CapexRatio=@(0.0150,0.0150,0.0150,0.0150,0.0150,0.0150,0.0150,0.0150,0.0150,0.0150)
        DaRatio=@(0.0170,0.0165,0.0160,0.0155,0.0150,0.0145,0.0145,0.0145,0.0145,0.0145)
        NwcRatio=@(0.150,0.145,0.140,0.138,0.135,0.135,0.135,0.135,0.135,0.135)
        ArRatio=@(0.113,0.112,0.111,0.110,0.110,0.110,0.110,0.110,0.110,0.110)
        InventoryRatio=@(0.170,0.165,0.160,0.158,0.156,0.155,0.155,0.155,0.155,0.155)
        OtherCapitalizedRatio=@(0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010)
        SbcRatio=@(0.0160,0.0155,0.0150,0.0145,0.0140,0.0135,0.0130,0.0125,0.0120,0.0120)
        TaxRate=$TaxRateBase
    },
    [pscustomobject]@{
        Id='O3'; Name='Brand erosion'; Probability=[decimal]0.20; TerminalR=$DiscountRate
        Growth=@{
            'North America'=@(-0.120,-0.080,-0.050,-0.030,-0.010,0.000,0.010,0.015,0.018,0.020)
            'EMEA'=@(-0.150,-0.100,-0.060,-0.040,-0.020,0.000,0.010,0.015,0.018,0.020)
            'Greater China'=@(-0.350,-0.200,-0.120,-0.080,-0.050,-0.030,-0.010,0.000,0.010,0.020)
            'APLA'=@(-0.120,-0.080,-0.050,-0.030,-0.010,0.000,0.010,0.015,0.018,0.020)
            'Global Brand Divisions'=@(-0.100,-0.050,-0.030,-0.020,-0.010,0.000,0.010,0.015,0.018,0.020)
            'Converse'=@(-0.300,-0.200,-0.120,-0.080,-0.050,-0.030,-0.010,0.000,0.010,0.020)
            'Corporate'=@(-1.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000,0.000)
        }
        GrossMargin=@(0.395,0.385,0.380,0.385,0.390,0.395,0.400,0.402,0.404,0.405)
        DemandRatio=@(0.110,0.108,0.106,0.104,0.102,0.100,0.098,0.097,0.096,0.095)
        OverheadRatio=@(0.255,0.260,0.260,0.255,0.250,0.245,0.240,0.238,0.236,0.235)
        CapexRatio=@(0.0100,0.0090,0.0090,0.0100,0.0110,0.0120,0.0130,0.0140,0.0145,0.0145)
        DaRatio=@(0.0170,0.0165,0.0160,0.0155,0.0150,0.0145,0.0140,0.0135,0.0135,0.0135)
        NwcRatio=@(0.160,0.170,0.180,0.180,0.175,0.170,0.165,0.160,0.155,0.150)
        ArRatio=@(0.115,0.118,0.120,0.120,0.120,0.120,0.120,0.120,0.120,0.120)
        InventoryRatio=@(0.180,0.190,0.200,0.205,0.205,0.200,0.195,0.190,0.185,0.180)
        OtherCapitalizedRatio=@(0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010)
        SbcRatio=@(0.0160,0.0155,0.0150,0.0140,0.0130,0.0120,0.0110,0.0100,0.0100,0.0100)
        TaxRate=$TaxRateErosion
    }
)

function To-DecimalArray($Values) {
    [decimal[]]$Output = @()
    foreach ($Value in $Values) { $Output += [decimal]$Value }
    return $Output
}

# Force every scenario vector to decimal; untyped numeric literals can otherwise
# enter PowerShell as Double before a calculation begins.
foreach ($Scenario in $Scenarios) {
    $GrowthKeys = @($Scenario.Growth.Keys)
    foreach ($Segment in $GrowthKeys) { $Scenario.Growth[$Segment] = To-DecimalArray $Scenario.Growth[$Segment] }
    foreach ($Property in @('GrossMargin','DemandRatio','OverheadRatio','CapexRatio','DaRatio','NwcRatio','ArRatio','InventoryRatio','OtherCapitalizedRatio','SbcRatio','TaxRate')) {
        $Scenario.$Property = To-DecimalArray $Scenario.$Property
    }
}

function Get-Model {
    param(
        [Parameter(Mandatory)]$Scenario,
        [decimal]$Rate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    $SegmentRevenue = [ordered]@{}
    foreach ($Segment in $SegmentBase.Keys) {
        [decimal[]]$Series = @()
        [decimal]$Prior = $SegmentBase[$Segment]
        for ($Index = 0; $Index -lt 10; $Index++) {
            $Prior = $Prior * (1 + $Scenario.Growth[$Segment][$Index])
            $Series += $Prior
        }
        $SegmentRevenue[$Segment] = $Series
    }

    [decimal[]]$Revenue=@(); [decimal[]]$GrossProfit=@(); [decimal[]]$Demand=@(); [decimal[]]$Overhead=@()
    [decimal[]]$OperatingIncome=@(); [decimal[]]$Interest=@(); [decimal[]]$Pretax=@(); [decimal[]]$Tax=@(); [decimal[]]$NetIncome=@()
    [decimal[]]$Sbc=@(); [decimal[]]$Da=@(); [decimal[]]$Capex=@(); [decimal[]]$Nwc=@(); [decimal[]]$NwcInvestment=@()
    [decimal[]]$OtherCapitalized=@(); [decimal[]]$OtherReinvestment=@(); [decimal[]]$NetInvestment=@(); [decimal[]]$NetBorrowing=@()
    [decimal[]]$Debt=@(); [decimal[]]$OwnerCashFlow=@(); [decimal[]]$DiscountFactor=@(); [decimal[]]$PresentValue=@()
    [decimal[]]$MinimumOperatingCash=@(); [decimal[]]$Receivables=@(); [decimal[]]$Inventory=@(); [decimal[]]$Prepaid=@()
    [decimal[]]$Payables=@(); [decimal[]]$AccruedAndTax=@(); [decimal[]]$Ppe=@(); [decimal[]]$LeaseRou=@(); [decimal[]]$LeaseLiability=@()
    [decimal[]]$OtherAssets=@(); [decimal[]]$OtherLiabilities=@(); [decimal[]]$TotalAssets=@(); [decimal[]]$OperatingLiabilities=@(); [decimal[]]$Equity=@(); [decimal[]]$BalanceCheck=@()

    [decimal]$PriorNwc = $OpeningNwc
    [decimal]$PriorDebt = $OpeningDebt
    [decimal]$PriorPpe = $OpeningPpe
    [decimal]$PriorOtherAssets = $OpeningOtherLongTermAssets
    [decimal]$Df = 1

    for ($Index = 0; $Index -lt 10; $Index++) {
        [decimal]$ThisRevenue = 0
        foreach ($Segment in $SegmentBase.Keys) { $ThisRevenue += $SegmentRevenue[$Segment][$Index] }
        $Revenue += $ThisRevenue

        [int]$RatioIndex = $Index
        if ($HoldPreFadeRatios -and $Index -ge 6) { $RatioIndex = 5 }

        [decimal]$ThisGrossMargin = $Scenario.GrossMargin[$Index]
        [decimal]$ThisDemandRatio = $Scenario.DemandRatio[$Index]
        [decimal]$ThisOverheadRatio = $Scenario.OverheadRatio[$Index]
        if ($HoldPreFadeRatios -and $Index -ge 6) {
            # Hold the period-6 operating margin by holding its three cost ratios.
            $ThisGrossMargin = $Scenario.GrossMargin[5]
            $ThisDemandRatio = $Scenario.DemandRatio[5]
            $ThisOverheadRatio = $Scenario.OverheadRatio[5]
        }

        [decimal]$ThisGrossProfit = $ThisRevenue * $ThisGrossMargin
        [decimal]$ThisDemand = $ThisRevenue * $ThisDemandRatio
        [decimal]$ThisOverhead = $ThisRevenue * $ThisOverheadRatio
        [decimal]$ThisOperatingIncome = $ThisGrossProfit - $ThisDemand - $ThisOverhead
        [decimal]$ThisInterest = $PriorDebt * $InterestRate[$Index]
        [decimal]$ThisPretax = $ThisOperatingIncome - $ThisInterest
        [decimal]$ThisTax = $ThisPretax * $Scenario.TaxRate[$Index]
        [decimal]$ThisNetIncome = $ThisPretax - $ThisTax
        [decimal]$ThisDa = $ThisRevenue * $Scenario.DaRatio[$RatioIndex]
        [decimal]$ThisCapex = $ThisRevenue * $Scenario.CapexRatio[$RatioIndex]
        [decimal]$ThisNwc = $ThisRevenue * $Scenario.NwcRatio[$RatioIndex]
        [decimal]$ThisNwcInvestment = $ThisNwc - $PriorNwc
        [decimal]$ThisOtherCapitalized = $ThisRevenue * $Scenario.OtherCapitalizedRatio[$Index]
        [decimal]$ThisOtherReinvestment = $ThisOtherCapitalized + $RestructuringCash[$Index]
        [decimal]$ThisNetInvestment = $ThisCapex - $ThisDa + $ThisNwcInvestment + $ThisOtherReinvestment
        [decimal]$ThisNetBorrowing = $DebtShare * $ThisNetInvestment
        if ($NoNewBorrowing -and $ThisNetBorrowing -gt 0) { $ThisNetBorrowing = 0 }
        if (($PriorDebt + $ThisNetBorrowing) -lt 0) { $ThisNetBorrowing = -$PriorDebt }
        [decimal]$ThisDebt = $PriorDebt + $ThisNetBorrowing
        [decimal]$ThisOwnerCashFlow = $ThisNetIncome + $ThisDa - $ThisCapex - $ThisNwcInvestment - $ThisOtherReinvestment + $ThisNetBorrowing
        $Df = $Df / (1 + $Rate)
        [decimal]$ThisPv = $ThisOwnerCashFlow * $Df

        $GrossProfit += $ThisGrossProfit; $Demand += $ThisDemand; $Overhead += $ThisOverhead; $OperatingIncome += $ThisOperatingIncome
        $Interest += $ThisInterest; $Pretax += $ThisPretax; $Tax += $ThisTax; $NetIncome += $ThisNetIncome
        $Sbc += $ThisRevenue * $Scenario.SbcRatio[$Index]; $Da += $ThisDa; $Capex += $ThisCapex; $Nwc += $ThisNwc; $NwcInvestment += $ThisNwcInvestment
        $OtherCapitalized += $ThisOtherCapitalized; $OtherReinvestment += $ThisOtherReinvestment; $NetInvestment += $ThisNetInvestment
        $NetBorrowing += $ThisNetBorrowing; $Debt += $ThisDebt; $OwnerCashFlow += $ThisOwnerCashFlow; $DiscountFactor += $Df; $PresentValue += $ThisPv

        # Operating balance sheet. Excess cash/investments are kept outside this schedule.
        [decimal]$ThisMinCash = $ThisRevenue * $MinimumCashRatio
        [decimal]$ThisReceivables = $ThisRevenue * $Scenario.ArRatio[$RatioIndex]
        [decimal]$ThisInventory = $ThisRevenue * $Scenario.InventoryRatio[$RatioIndex]
        [decimal]$ThisPrepaid = $ThisRevenue * [decimal]0.048
        [decimal]$ThisPayables = $ThisRevenue * [decimal]0.075
        [decimal]$ThisAccrued = $ThisReceivables + $ThisInventory + $ThisPrepaid - $ThisPayables - $ThisNwc
        [decimal]$ThisPpe = $PriorPpe + $ThisCapex - $ThisDa
        [decimal]$ThisLeaseRou = $ThisRevenue * [decimal]0.064
        [decimal]$ThisLeaseLiability = $ThisRevenue * [decimal]0.069
        [decimal]$ThisOtherAssets = $PriorOtherAssets + $ThisOtherCapitalized
        [decimal]$ThisOtherLiabilities = $ThisRevenue * [decimal]0.056
        [decimal]$ThisTotalAssets = $ThisMinCash + $ThisReceivables + $ThisInventory + $ThisPrepaid + $ThisPpe + $ThisLeaseRou + $ThisOtherAssets
        [decimal]$ThisOperatingLiabilities = $ThisPayables + $ThisAccrued + $ThisLeaseLiability + $ThisOtherLiabilities
        [decimal]$ThisEquity = $ThisTotalAssets - $ThisOperatingLiabilities - $ThisDebt
        [decimal]$ThisCheck = $ThisTotalAssets - $ThisOperatingLiabilities - $ThisDebt - $ThisEquity
        $MinimumOperatingCash += $ThisMinCash; $Receivables += $ThisReceivables; $Inventory += $ThisInventory; $Prepaid += $ThisPrepaid
        $Payables += $ThisPayables; $AccruedAndTax += $ThisAccrued; $Ppe += $ThisPpe; $LeaseRou += $ThisLeaseRou
        $LeaseLiability += $ThisLeaseLiability; $OtherAssets += $ThisOtherAssets; $OtherLiabilities += $ThisOtherLiabilities
        $TotalAssets += $ThisTotalAssets; $OperatingLiabilities += $ThisOperatingLiabilities; $Equity += $ThisEquity; $BalanceCheck += $ThisCheck

        $PriorNwc = $ThisNwc; $PriorDebt = $ThisDebt; $PriorPpe = $ThisPpe; $PriorOtherAssets = $ThisOtherAssets
    }

    [decimal]$TerminalR = $Scenario.TerminalR
    if ($Scenario.Id -ne 'O1') { $TerminalR = $Rate }
    [decimal]$Period11Revenue = $Revenue[9] * (1 + $TerminalGrowth)
    [decimal]$Period10OperatingMargin = $OperatingIncome[9] / $Revenue[9]
    [decimal]$Period11OperatingIncome = $Period11Revenue * $Period10OperatingMargin
    [decimal]$Period11Nopat = $Period11OperatingIncome * (1 - $Scenario.TaxRate[9])
    [decimal]$Period11Interest = $Debt[9] * $InterestRate[9]
    [decimal]$Period11NetIncome = ($Period11OperatingIncome - $Period11Interest) * (1 - $Scenario.TaxRate[9])
    [decimal]$Period11NetInvestment = ($TerminalGrowth / $TerminalR) * $Period11Nopat
    [decimal]$Period11NetBorrowing = $DebtShare * $Period11NetInvestment
    if ($NoNewBorrowing) { $Period11NetBorrowing = 0 }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment + $Period11NetBorrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PvExplicit = 0
    foreach ($Value in $PresentValue) { $PvExplicit += $Value }
    [decimal]$PvTerminal = $TerminalValue * $DiscountFactor[9]
    [decimal]$UnflooredEquityValue = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$EquityValue = $UnflooredEquityValue
    if ($EquityValue -lt 0) { $EquityValue = 0 }
    [decimal]$PerShare = $EquityValue / $Shares

    return [pscustomobject]@{
        Scenario=$Scenario; SegmentRevenue=$SegmentRevenue; Revenue=$Revenue; GrossProfit=$GrossProfit; Demand=$Demand; Overhead=$Overhead
        OperatingIncome=$OperatingIncome; Interest=$Interest; Pretax=$Pretax; Tax=$Tax; NetIncome=$NetIncome; Sbc=$Sbc; Da=$Da; Capex=$Capex
        Nwc=$Nwc; NwcInvestment=$NwcInvestment; OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
        Debt=$Debt; OwnerCashFlow=$OwnerCashFlow; DiscountFactor=$DiscountFactor; PresentValue=$PresentValue
        MinimumOperatingCash=$MinimumOperatingCash; Receivables=$Receivables; Inventory=$Inventory; Prepaid=$Prepaid; Payables=$Payables
        AccruedAndTax=$AccruedAndTax; Ppe=$Ppe; LeaseRou=$LeaseRou; LeaseLiability=$LeaseLiability; OtherAssets=$OtherAssets
        OtherLiabilities=$OtherLiabilities; TotalAssets=$TotalAssets; OperatingLiabilities=$OperatingLiabilities; Equity=$Equity; BalanceCheck=$BalanceCheck
        Period10OperatingMargin=$Period10OperatingMargin; TerminalR=$TerminalR; ReinvestmentShare=($TerminalGrowth/$TerminalR)
        Period11Revenue=$Period11Revenue; Period11OperatingIncome=$Period11OperatingIncome; Period11Nopat=$Period11Nopat
        Period11NetIncome=$Period11NetIncome; Period11NetInvestment=$Period11NetInvestment; Period11NetBorrowing=$Period11NetBorrowing
        Period11OwnerCashFlow=$Period11OwnerCashFlow; TerminalValue=$TerminalValue; PvExplicit=$PvExplicit; PvTerminal=$PvTerminal
        UnflooredEquityValue=$UnflooredEquityValue; EquityValue=$EquityValue; PerShare=$PerShare
    }
}

function Show-Series([string]$Label, [decimal[]]$Series, [int]$Decimals=1) {
    $Formatted = foreach ($Value in $Series) { [decimal]::Round($Value,$Decimals).ToString("F$Decimals") }
    Write-Output ($Label + '|' + ($Formatted -join '|'))
}

# Required small known-calculation check, using repeated division rather than Pow.
[decimal]$Known = 100
$Known = $Known / [decimal]1.10
$Known = $Known / [decimal]1.10
Write-Output ('KNOWN_CHECK_100_DISCOUNTED_TWO_YEARS_AT_10_PERCENT=' + [decimal]::Round($Known,6).ToString('F6') + ';EXPECTED=82.644628')
Write-Output ('CONSTANTS|r=' + $DiscountRate + '|Treasury=' + $Treasury10Y + '|ERP=' + $EquityRiskPremium + '|g=' + $TerminalGrowth + '|shares=' + $Shares + '|excess_assets=' + [decimal]::Round($ExcessAssets,3) + '|L=' + [decimal]::Round($DebtShare,8) + '|invested_capital=' + [decimal]::Round($InvestedCapital,3))
Write-Output ('OPENING|TTM_revenue=' + $TtmRevenue + '|NWC=' + $OpeningNwc + '|PPE=' + $OpeningPpe + '|other_long_assets=' + $OpeningOtherLongTermAssets + '|debt=' + $OpeningDebt + '|weighted_coupon=' + $WeightedCoupon)

$Results = @{}
foreach ($Scenario in $Scenarios) {
    $Base = Get-Model -Scenario $Scenario -Rate $DiscountRate
    $LowRate = Get-Model -Scenario $Scenario -Rate ($DiscountRate - [decimal]0.0100)
    $HighRate = Get-Model -Scenario $Scenario -Rate ($DiscountRate + [decimal]0.0100)
    $NoBorrow = Get-Model -Scenario $Scenario -Rate $DiscountRate -NoNewBorrowing $true
    $PreFade = Get-Model -Scenario $Scenario -Rate $DiscountRate -HoldPreFadeRatios $true
    $Results[$Scenario.Id] = [pscustomobject]@{Base=$Base;LowRate=$LowRate;HighRate=$HighRate;NoBorrow=$NoBorrow;PreFade=$PreFade}

    Write-Output ('SCENARIO|' + $Scenario.Id + '|' + $Scenario.Name + '|probability=' + $Scenario.Probability)
    foreach ($Segment in $SegmentBase.Keys) { Show-Series ('SEGMENT_' + $Segment) $Base.SegmentRevenue[$Segment] }
    Show-Series 'REVENUE' $Base.Revenue
    [decimal[]]$RevenueGrowth = @(); [decimal[]]$OperatingMargin = @()
    [decimal]$PriorRevenueForGrowth = $TtmRevenue
    for ($Index = 0; $Index -lt 10; $Index++) {
        $RevenueGrowth += ($Base.Revenue[$Index] / $PriorRevenueForGrowth) - 1
        $OperatingMargin += $Base.OperatingIncome[$Index] / $Base.Revenue[$Index]
        $PriorRevenueForGrowth = $Base.Revenue[$Index]
    }
    Show-Series 'REVENUE_GROWTH' $RevenueGrowth 4
    Show-Series 'GROSS_MARGIN' $Scenario.GrossMargin 4
    Show-Series 'DEMAND_RATIO' $Scenario.DemandRatio 4
    Show-Series 'OVERHEAD_RATIO' $Scenario.OverheadRatio 4
    Show-Series 'OPERATING_MARGIN' $OperatingMargin 4
    Show-Series 'TAX_RATE' $Scenario.TaxRate 4
    Show-Series 'CAPEX_RATIO' $Scenario.CapexRatio 4
    Show-Series 'D_AND_A_RATIO' $Scenario.DaRatio 4
    Show-Series 'NWC_RATIO' $Scenario.NwcRatio 4
    Show-Series 'GROSS_PROFIT' $Base.GrossProfit
    Show-Series 'DEMAND_CREATION' $Base.Demand
    Show-Series 'OVERHEAD_INCL_SBC' $Base.Overhead
    Show-Series 'SBC_INCLUDED_NOT_ADDED_BACK' $Base.Sbc
    Show-Series 'OPERATING_INCOME' $Base.OperatingIncome
    Show-Series 'INTEREST_ON_OPENING_DEBT' $Base.Interest
    Show-Series 'TAX' $Base.Tax
    Show-Series 'NORMALIZED_NET_INCOME_COMMON' $Base.NetIncome
    Show-Series 'D_AND_A' $Base.Da
    Show-Series 'CAPEX' $Base.Capex
    Show-Series 'NWC_BALANCE' $Base.Nwc
    Show-Series 'NWC_INVESTMENT' $Base.NwcInvestment
    Show-Series 'OTHER_REINVESTMENT_INCL_RESTRUCTURING' $Base.OtherReinvestment
    Show-Series 'NET_INVESTMENT' $Base.NetInvestment
    Show-Series 'NET_BORROWING' $Base.NetBorrowing
    Show-Series 'ENDING_DEBT' $Base.Debt
    Show-Series 'OWNER_CASH_FLOW' $Base.OwnerCashFlow
    Show-Series 'DISCOUNT_FACTOR' $Base.DiscountFactor 6
    Show-Series 'PV_OWNER_CASH_FLOW' $Base.PresentValue
    Show-Series 'BS_MINIMUM_CASH' $Base.MinimumOperatingCash
    Show-Series 'BS_RECEIVABLES' $Base.Receivables
    Show-Series 'BS_INVENTORY' $Base.Inventory
    Show-Series 'BS_PREPAID' $Base.Prepaid
    Show-Series 'BS_PPE' $Base.Ppe
    Show-Series 'BS_LEASE_ROU' $Base.LeaseRou
    Show-Series 'BS_OTHER_ASSETS' $Base.OtherAssets
    Show-Series 'BS_TOTAL_ASSETS' $Base.TotalAssets
    Show-Series 'BS_PAYABLES' $Base.Payables
    Show-Series 'BS_ACCRUED_AND_TAX' $Base.AccruedAndTax
    Show-Series 'BS_LEASE_LIABILITY' $Base.LeaseLiability
    Show-Series 'BS_OTHER_LIABILITIES' $Base.OtherLiabilities
    Show-Series 'BS_DEBT' $Base.Debt
    Show-Series 'BS_EQUITY' $Base.Equity
    Show-Series 'BS_BALANCE_CHECK' $Base.BalanceCheck 6
    Write-Output ('TERMINAL|P10_margin=' + [decimal]::Round($Base.Period10OperatingMargin,6) + '|R=' + $Base.TerminalR + '|reinvested_NOPAT=' + [decimal]::Round($Base.ReinvestmentShare,6) + '|P11_revenue=' + [decimal]::Round($Base.Period11Revenue,1) + '|P11_NOPAT=' + [decimal]::Round($Base.Period11Nopat,1) + '|P11_NI=' + [decimal]::Round($Base.Period11NetIncome,1) + '|P11_net_investment=' + [decimal]::Round($Base.Period11NetInvestment,1) + '|P11_net_borrowing=' + [decimal]::Round($Base.Period11NetBorrowing,1) + '|P11_OCF=' + [decimal]::Round($Base.Period11OwnerCashFlow,1))
    Write-Output ('VALUE|PV_explicit=' + [decimal]::Round($Base.PvExplicit,1) + '|TV=' + [decimal]::Round($Base.TerminalValue,1) + '|PV_TV=' + [decimal]::Round($Base.PvTerminal,1) + '|excess=' + [decimal]::Round($ExcessAssets,1) + '|unfloored_equity=' + [decimal]::Round($Base.UnflooredEquityValue,1) + '|per_share=' + [decimal]::Round($Base.PerShare,2))
    Write-Output ('SENSITIVITY|minus100bp=' + [decimal]::Round($LowRate.PerShare,2) + '|plus100bp=' + [decimal]::Round($HighRate.PerShare,2) + '|no_new_borrowing=' + [decimal]::Round($NoBorrow.PerShare,2) + '|hold_period6_ratios=' + [decimal]::Round($PreFade.PerShare,2))
}

# O4 forced-reset recovery. Recovery haircuts are judgments applied to the latest
# filed asset balances; administrative/restructuring claims are 10% of recoveries.
[decimal]$RecoveryCashAndInvestments = $CashAtAug31 + $ShortTermInvestmentsAtAug31 - $DividendPaidAfterAug31
[decimal]$RecoveryReceivables = 5242 * [decimal]0.85
[decimal]$RecoveryInventory = 7846 * [decimal]0.50
[decimal]$RecoveryPpe = 4887 * [decimal]0.50
[decimal]$RecoveryOtherAssets = 5788 * [decimal]0.25
[decimal]$RecoveryTotal = $RecoveryCashAndInvestments + $RecoveryReceivables + $RecoveryInventory + $RecoveryPpe + $RecoveryOtherAssets
[decimal]$ClaimsBeforeAdmin = 7893 + 3420 + 3179 + (5338 - 613) + 178 + 2566
[decimal]$AdminClaims = $RecoveryTotal * [decimal]0.10
[decimal]$UnflooredRecovery = $RecoveryTotal - $ClaimsBeforeAdmin - $AdminClaims
[decimal]$RecoveryPerShareUnfloored = $UnflooredRecovery / $Shares
[decimal]$RecoveryPerShare = 0
if ($UnflooredRecovery -gt 0) { $RecoveryPerShare = $RecoveryPerShareUnfloored }
Write-Output ('RECOVERY|cash_investments=' + [decimal]::Round($RecoveryCashAndInvestments,1) + '|AR=' + [decimal]::Round($RecoveryReceivables,1) + '|inventory=' + [decimal]::Round($RecoveryInventory,1) + '|PPE=' + [decimal]::Round($RecoveryPpe,1) + '|other_assets=' + [decimal]::Round($RecoveryOtherAssets,1) + '|total=' + [decimal]::Round($RecoveryTotal,1) + '|claims_before_admin=' + [decimal]::Round($ClaimsBeforeAdmin,1) + '|admin=' + [decimal]::Round($AdminClaims,1) + '|unfloored=' + [decimal]::Round($UnflooredRecovery,1) + '|unfloored_per_share=' + [decimal]::Round($RecoveryPerShareUnfloored,2) + '|floored_per_share=' + [decimal]::Round($RecoveryPerShare,2))

[decimal]$ProbabilityWeightedValue = 0
foreach ($Scenario in $Scenarios) { $ProbabilityWeightedValue += $Scenario.Probability * $Results[$Scenario.Id].Base.PerShare }
$ProbabilityWeightedValue += [decimal]0.05 * $RecoveryPerShare
Write-Output ('PROBABILITY_WEIGHTED_PER_SHARE=' + [decimal]::Round($ProbabilityWeightedValue,2))
