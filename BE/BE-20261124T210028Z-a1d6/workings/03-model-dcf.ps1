[CmdletBinding()]
param(
    [switch]$SummaryOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All monetary inputs and outputs are USD millions except per-share values.
# Valuation constants
[decimal]$Treasury10Y = [decimal]'0.0491'
[decimal]$EquityRiskPremium = [decimal]'0.0441'
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$LongTermGrowth = [decimal]'0.0300'
[decimal]$DilutedShares = 324.289
[decimal]$MinimumOperatingCash = 450.000
[decimal]$UnrestrictedCash = 2486.702
[decimal]$ExcessAssets = $UnrestrictedCash - $MinimumOperatingCash

# September 30, 2026 opening balance sheet
[decimal]$OpeningOperatingCurrentAssets = 2720.200
[decimal]$OpeningOperatingLiabilities = 2127.405
[decimal]$OpeningNetPPE = 539.726
[decimal]$OpeningOtherOperatingAssets = 824.955
[decimal]$OpeningDebtCarrying = 2476.449
[decimal]$OpeningFinancingObligations = 185.000
[decimal]$OpeningFinanceLeaseLiabilities = 4.619
# Failed-sale/leaseback financing obligations are asset-specific operating funding
# and remain in operating liabilities; only borrowings and finance leases are debt.
[decimal]$OpeningDebt = $OpeningDebtCarrying + $OpeningFinanceLeaseLiabilities
[decimal]$OpeningCommonEquity = 1932.877
[decimal]$OpeningNCI = 30.233
[decimal]$GrossInvestedCapital = $OpeningDebt + $OpeningCommonEquity
[decimal]$DebtShare = $OpeningDebt / $GrossInvestedCapital

# December 31, 2025 gross invested capital and TTM normalized ROIC inputs
[decimal]$PriorDebt = 2617.879 + 5.218
[decimal]$PriorCommonEquity = 768.641
[decimal]$TTMOperatingIncome = 567.405
[decimal]$TTMTariffRecovery = 37.200
[decimal]$NormalizedTaxRate = 0.2500
[decimal]$AverageGrossInvestedCapital = (($PriorDebt + $PriorCommonEquity) + $GrossInvestedCapital) / 2
[decimal]$PastROIC = (($TTMOperatingIncome - $TTMTariffRecovery) * (1 - $NormalizedTaxRate)) / $AverageGrossInvestedCapital

# FY2026 midpoint bridge: nine-month actual plus Q4 residual allocated at Q3 mix.
[decimal]$FY2026GuidanceMidpoint = 4500.000
$NineMonthRevenue = [ordered]@{
    Product = [decimal]2662.371
    Installation = [decimal]161.764
    Service = [decimal]198.459
    Electricity = [decimal]29.662
}
$Q3Revenue = [ordered]@{
    Product = [decimal]1073.610
    Installation = [decimal]84.855
    Service = [decimal]67.557
    Electricity = [decimal]9.815
}
[decimal]$NineMonthTotal = 3052.256
[decimal]$Q3Total = 1235.837
[decimal]$Q4Residual = $FY2026GuidanceMidpoint - $NineMonthTotal
[decimal]$RestOfQ4Fraction = [decimal]37 / [decimal]92
[decimal]$FY2027Fraction = [decimal]328 / [decimal]365

# Tax attributes available at the valuation date. The 2025 federal and California
# NOLs are reduced by 80% of 9M26 pretax income as a book-tax proxy. Credits are
# excluded because the 10-K says they are unrecognized tax benefits.
[decimal]$NineMonth2026PretaxIncome = 524.255
[decimal]$OpeningFederalNOL = 2300.000 - (0.80 * $NineMonth2026PretaxIncome)
[decimal]$OpeningStateNOL = 1500.000 - (0.80 * $NineMonth2026PretaxIncome)
[decimal]$FederalTaxRate = 0.2100
[decimal]$StateTaxRate = 0.0350
[decimal]$ForeignMinimumTaxRate = 0.0050
[decimal]$NCIShareOfPositiveIncome = 0.0080

# Liquidation/restructuring proxy inputs for O5.
[decimal]$TotalAssets = 6571.583
[decimal]$RestrictedCash = 21.444
[decimal]$ReceivablesAndContractAssets = 634.743 + 792.833 + 65.813
[decimal]$Inventory = 927.670
[decimal]$TotalLiabilities = 4608.473
[decimal]$OtherLiquidationAssets = $TotalAssets - $UnrestrictedCash - $RestrictedCash - $ReceivablesAndContractAssets - $Inventory - $OpeningNetPPE

function D([object]$Value) { return [decimal]$Value }
function MinD([decimal]$A, [decimal]$B) { if ($A -lt $B) { return $A }; return $B }
function MaxD([decimal]$A, [decimal]$B) { if ($A -gt $B) { return $A }; return $B }
function LinearD([decimal]$Start, [decimal]$End, [int]$Period) {
    return $Start + (($End - $Start) * ([decimal]($Period - 1) / [decimal]9))
}
function Fmt([decimal]$Value, [int]$Places = 1) { return $Value.ToString("N$Places") }
function Pct([decimal]$Value, [int]$Places = 1) { return ($Value * 100).ToString("N$Places") + '%' }

# Required arithmetic check before the valuation. No [math]::Pow is used.
[decimal]$KnownDiscount = [decimal]1 / ([decimal]1 + [decimal]0.10)
[decimal]$KnownExpected = [decimal]'0.9090909090909090909090909091'
[decimal]$KnownDifference = $KnownDiscount - $KnownExpected
if (($KnownDifference -gt [decimal]0.00000000000000000001) -or ($KnownDifference -lt [decimal]-0.00000000000000000001)) {
    throw 'Known 10% one-period discount-factor test failed.'
}

function New-Scenario {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [hashtable]$Growth,
        [decimal[]]$OperatingMargin,
        [decimal]$ProductGM1, [decimal]$ProductGM10,
        [decimal]$InstallationGM1, [decimal]$InstallationGM10,
        [decimal]$ServiceGM1, [decimal]$ServiceGM10,
        [decimal]$ElectricityGM1, [decimal]$ElectricityGM10,
        [decimal]$SBC1, [decimal]$SBC10,
        [decimal[]]$CapexRatio,
        [decimal[]]$DARatio,
        [decimal[]]$OtherReinvestmentRatio,
        [decimal[]]$OCARatio,
        [decimal[]]$OLRatio,
        [decimal]$RefinancingRate,
        [decimal]$ReturnOnNewCapital,
        [bool]$HasTerminalMoat
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Growth=$Growth
        OperatingMargin=$OperatingMargin
        ProductGM1=$ProductGM1; ProductGM10=$ProductGM10
        InstallationGM1=$InstallationGM1; InstallationGM10=$InstallationGM10
        ServiceGM1=$ServiceGM1; ServiceGM10=$ServiceGM10
        ElectricityGM1=$ElectricityGM1; ElectricityGM10=$ElectricityGM10
        SBC1=$SBC1; SBC10=$SBC10
        CapexRatio=$CapexRatio; DARatio=$DARatio
        OtherReinvestmentRatio=$OtherReinvestmentRatio
        OCARatio=$OCARatio; OLRatio=$OLRatio
        RefinancingRate=$RefinancingRate
        ReturnOnNewCapital=$ReturnOnNewCapital
        HasTerminalMoat=$HasTerminalMoat
    }
}

$Scenarios = @(
    New-Scenario -Id 'O1' -Name 'Onsite Standard' -Probability 0.25 `
        -Growth @{
            Product=@(0.40,0.30,0.25,0.20,0.16,0.13,0.10,0.08,0.06,0.045)
            Installation=@(0.25,0.22,0.20,0.17,0.14,0.11,0.09,0.07,0.05,0.040)
            Service=@(0.30,0.28,0.25,0.22,0.18,0.15,0.12,0.09,0.06,0.045)
            Electricity=@(0.00,0.00,0.01,0.01,0.02,0.02,0.025,0.03,0.03,0.030)
        } `
        -OperatingMargin @(0.16,0.17,0.18,0.19,0.20,0.20,0.195,0.19,0.185,0.18) `
        -ProductGM1 0.36 -ProductGM10 0.38 -InstallationGM1 -0.03 -InstallationGM10 0.03 `
        -ServiceGM1 0.18 -ServiceGM10 0.25 -ElectricityGM1 0.25 -ElectricityGM10 0.25 `
        -SBC1 0.050 -SBC10 0.025 `
        -CapexRatio @(0.060,0.055,0.050,0.045,0.040,0.038,0.036,0.035,0.035,0.035) `
        -DARatio @(0.014,0.016,0.018,0.020,0.022,0.024,0.026,0.028,0.030,0.032) `
        -OtherReinvestmentRatio @(0.010,0.010,0.009,0.008,0.007,0.006,0.006,0.005,0.005,0.005) `
        -OCARatio @(0.55,0.53,0.51,0.49,0.47,0.46,0.45,0.45,0.45,0.45) `
        -OLRatio @(0.38,0.37,0.36,0.35,0.34,0.33,0.32,0.31,0.30,0.30) `
        -RefinancingRate 0.055 -ReturnOnNewCapital 0.160 -HasTerminalMoat $true

    New-Scenario -Id 'O2' -Name 'Competitive Supplier' -Probability 0.45 `
        -Growth @{
            Product=@(0.20,0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.035)
            Installation=@(0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
            Service=@(0.18,0.16,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.040)
            Electricity=@(-0.05,-0.03,-0.02,0.00,0.01,0.02,0.02,0.025,0.03,0.030)
        } `
        -OperatingMargin @(0.14,0.14,0.135,0.13,0.125,0.12,0.12,0.12,0.12,0.12) `
        -ProductGM1 0.34 -ProductGM10 0.31 -InstallationGM1 -0.04 -InstallationGM10 0.00 `
        -ServiceGM1 0.17 -ServiceGM10 0.22 -ElectricityGM1 0.25 -ElectricityGM10 0.23 `
        -SBC1 0.050 -SBC10 0.030 `
        -CapexRatio @(0.045,0.040,0.035,0.032,0.030,0.030,0.030,0.030,0.030,0.030) `
        -DARatio @(0.014,0.016,0.018,0.020,0.022,0.024,0.025,0.026,0.027,0.028) `
        -OtherReinvestmentRatio @(0.0075,0.007,0.006,0.005,0.004,0.003,0.003,0.003,0.003,0.003) `
        -OCARatio @(0.55,0.52,0.50,0.48,0.47,0.46,0.45,0.45,0.45,0.45) `
        -OLRatio @(0.38,0.36,0.35,0.34,0.33,0.32,0.31,0.31,0.31,0.31) `
        -RefinancingRate 0.065 -ReturnOnNewCapital $DiscountRate -HasTerminalMoat $false

    New-Scenario -Id 'O3' -Name 'Gas Retreat' -Probability 0.15 `
        -Growth @{
            Product=@(-0.20,-0.15,-0.10,-0.05,0.00,0.02,0.03,0.03,0.03,0.030)
            Installation=@(-0.20,-0.15,-0.10,-0.05,0.00,0.02,0.03,0.03,0.03,0.030)
            Service=@(0.08,0.08,0.07,0.06,0.06,0.05,0.05,0.045,0.04,0.035)
            Electricity=@(-0.10,-0.05,0.00,0.01,0.02,0.02,0.02,0.025,0.03,0.030)
        } `
        -OperatingMargin @(0.06,0.03,0.02,0.03,0.04,0.05,0.055,0.06,0.06,0.06) `
        -ProductGM1 0.28 -ProductGM10 0.26 -InstallationGM1 -0.08 -InstallationGM10 -0.02 `
        -ServiceGM1 0.15 -ServiceGM10 0.20 -ElectricityGM1 0.22 -ElectricityGM10 0.22 `
        -SBC1 0.055 -SBC10 0.030 `
        -CapexRatio @(0.020,0.018,0.016,0.015,0.015,0.015,0.015,0.015,0.015,0.015) `
        -DARatio @(0.014,0.016,0.018,0.019,0.019,0.018,0.017,0.016,0.015,0.015) `
        -OtherReinvestmentRatio @(0.005,0.004,0.003,0.002,0.002,0.002,0.002,0.002,0.002,0.002) `
        -OCARatio @(0.50,0.48,0.46,0.44,0.42,0.41,0.40,0.40,0.40,0.40) `
        -OLRatio @(0.34,0.33,0.32,0.30,0.28,0.27,0.26,0.26,0.26,0.26) `
        -RefinancingRate 0.080 -ReturnOnNewCapital $DiscountRate -HasTerminalMoat $false

    New-Scenario -Id 'O4' -Name 'Hydrogen Pivot' -Probability 0.05 `
        -Growth @{
            Product=@(0.10,0.20,0.30,0.30,0.25,0.20,0.15,0.10,0.06,0.040)
            Installation=@(0.05,0.15,0.20,0.20,0.18,0.15,0.12,0.08,0.05,0.040)
            Service=@(0.15,0.15,0.18,0.20,0.18,0.15,0.12,0.09,0.06,0.045)
            Electricity=@(-0.10,-0.05,0.00,0.01,0.02,0.02,0.025,0.03,0.03,0.030)
        } `
        -OperatingMargin @(0.10,0.09,0.08,0.09,0.10,0.11,0.12,0.125,0.13,0.13) `
        -ProductGM1 0.30 -ProductGM10 0.34 -InstallationGM1 -0.06 -InstallationGM10 0.00 `
        -ServiceGM1 0.16 -ServiceGM10 0.22 -ElectricityGM1 0.22 -ElectricityGM10 0.22 `
        -SBC1 0.060 -SBC10 0.035 `
        -CapexRatio @(0.050,0.050,0.055,0.055,0.050,0.045,0.040,0.038,0.035,0.035) `
        -DARatio @(0.014,0.016,0.018,0.020,0.022,0.024,0.026,0.028,0.030,0.032) `
        -OtherReinvestmentRatio @(0.015,0.020,0.025,0.025,0.020,0.015,0.010,0.008,0.006,0.005) `
        -OCARatio @(0.56,0.55,0.54,0.53,0.52,0.51,0.50,0.49,0.48,0.48) `
        -OLRatio @(0.38,0.38,0.37,0.36,0.35,0.34,0.33,0.32,0.32,0.32) `
        -RefinancingRate 0.070 -ReturnOnNewCapital $DiscountRate -HasTerminalMoat $false
)

function Invoke-Valuation {
    param(
        [pscustomobject]$Scenario,
        [decimal]$Rate = $DiscountRate,
        [decimal]$BorrowingShare = $DebtShare,
        [bool]$HoldPreFadeRatios = $false,
        [bool]$CollectSchedule = $true
    )

    $SegmentRevenue = [ordered]@{}
    foreach ($Segment in @('Product','Installation','Service','Electricity')) {
        [decimal]$Q4Segment = $Q4Residual * ($Q3Revenue[$Segment] / $Q3Total)
        [decimal]$FY26Segment = $NineMonthRevenue[$Segment] + $Q4Segment
        [decimal]$FY27Segment = $FY26Segment * (1 + [decimal]$Scenario.Growth[$Segment][0])
        [decimal]$Period1Segment = ($Q4Segment * $RestOfQ4Fraction) + ($FY27Segment * $FY2027Fraction)
        $SegmentRevenue[$Segment] = $Period1Segment
    }

    [decimal]$FederalNOL = $OpeningFederalNOL
    [decimal]$StateNOL = $OpeningStateNOL
    [decimal]$Debt = $OpeningDebt
    [decimal]$CommonEquity = $OpeningCommonEquity
    [decimal]$NetPPE = $OpeningNetPPE
    [decimal]$OtherOperatingAssets = $OpeningOtherOperatingAssets
    [decimal]$PriorOCA = $OpeningOperatingCurrentAssets
    [decimal]$PriorOL = $OpeningOperatingLiabilities
    [decimal]$DiscountFactor = 1.0
    [decimal]$PVForecast = 0.0
    $Rows = @()

    for ($Period = 1; $Period -le 10; $Period++) {
        if ($Period -gt 1) {
            foreach ($Segment in @('Product','Installation','Service','Electricity')) {
                $SegmentRevenue[$Segment] = [decimal]$SegmentRevenue[$Segment] * (1 + [decimal]$Scenario.Growth[$Segment][$Period - 1])
            }
        }

        [decimal]$Revenue = 0.0
        foreach ($Segment in $SegmentRevenue.Keys) { $Revenue += [decimal]$SegmentRevenue[$Segment] }

        [decimal]$ProductGM = LinearD $Scenario.ProductGM1 $Scenario.ProductGM10 $Period
        [decimal]$InstallationGM = LinearD $Scenario.InstallationGM1 $Scenario.InstallationGM10 $Period
        [decimal]$ServiceGM = LinearD $Scenario.ServiceGM1 $Scenario.ServiceGM10 $Period
        [decimal]$ElectricityGM = LinearD $Scenario.ElectricityGM1 $Scenario.ElectricityGM10 $Period
        [decimal]$GrossProfit = ([decimal]$SegmentRevenue.Product * $ProductGM) +
            ([decimal]$SegmentRevenue.Installation * $InstallationGM) +
            ([decimal]$SegmentRevenue.Service * $ServiceGM) +
            ([decimal]$SegmentRevenue.Electricity * $ElectricityGM)

        $RatioIndex = $Period - 1
        if ($HoldPreFadeRatios -and $Period -gt 3) { $RatioIndex = 2 }
        [decimal]$OperatingMargin = [decimal]$Scenario.OperatingMargin[$RatioIndex]
        [decimal]$CapexRatio = [decimal]$Scenario.CapexRatio[$RatioIndex]
        [decimal]$DARatio = [decimal]$Scenario.DARatio[$RatioIndex]
        [decimal]$OCARatio = [decimal]$Scenario.OCARatio[$RatioIndex]
        [decimal]$OLRatio = [decimal]$Scenario.OLRatio[$RatioIndex]
        [decimal]$OtherReinvestmentRatio = [decimal]$Scenario.OtherReinvestmentRatio[$Period - 1]
        [decimal]$OperatingIncome = $Revenue * $OperatingMargin
        [decimal]$UnallocatedOperatingExpense = $GrossProfit - $OperatingIncome
        [decimal]$SBC = $Revenue * (LinearD $Scenario.SBC1 $Scenario.SBC10 $Period)

        [decimal]$DebtRate = 0.0125
        if ($Period -eq 4) { $DebtRate = 0.0150 }
        if ($Period -ge 5) { $DebtRate = [decimal]$Scenario.RefinancingRate }
        [decimal]$InterestExpense = $Debt * $DebtRate
        [decimal]$PretaxIncome = $OperatingIncome - $InterestExpense
        [decimal]$Tax = 0.0
        if ($PretaxIncome -gt 0) {
            [decimal]$FederalNOLUsed = MinD $FederalNOL $PretaxIncome
            [decimal]$StateNOLUsed = MinD $StateNOL $PretaxIncome
            $FederalNOL -= $FederalNOLUsed
            $StateNOL -= $StateNOLUsed
            $Tax = (($PretaxIncome - $FederalNOLUsed) * $FederalTaxRate) +
                (($PretaxIncome - $StateNOLUsed) * $StateTaxRate) +
                ($PretaxIncome * $ForeignMinimumTaxRate)
        }
        [decimal]$NetIncome = $PretaxIncome - $Tax
        [decimal]$NCIIncome = 0.0
        if ($NetIncome -gt 0) { $NCIIncome = $NetIncome * $NCIShareOfPositiveIncome }
        [decimal]$NetIncomeCommon = $NetIncome - $NCIIncome

        [decimal]$Capex = $Revenue * $CapexRatio
        [decimal]$DA = $Revenue * $DARatio
        [decimal]$OtherReinvestment = $Revenue * $OtherReinvestmentRatio
        [decimal]$OCA = $Revenue * $OCARatio
        [decimal]$OL = $Revenue * $OLRatio
        [decimal]$WorkingCapitalInvestment = ($OCA - $OL) - ($PriorOCA - $PriorOL)
        [decimal]$NetInvestment = $Capex - $DA + $WorkingCapitalInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = $BorrowingShare * $NetInvestment
        [decimal]$OwnerCashFlow = $NetIncomeCommon + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing

        [decimal]$EndingDebt = $Debt + $NetBorrowing
        [decimal]$EndingCommonEquity = $CommonEquity + ((1 - $BorrowingShare) * $NetInvestment)
        [decimal]$EndingNetPPE = $NetPPE + $Capex - $DA
        [decimal]$EndingOtherOperatingAssets = $OtherOperatingAssets + $OtherReinvestment
        [decimal]$Assets = $UnrestrictedCash + $OCA + $EndingNetPPE + $EndingOtherOperatingAssets
        [decimal]$LiabilitiesAndEquity = $OL + $EndingDebt + $EndingCommonEquity + $OpeningNCI
        [decimal]$BalanceCheck = $Assets - $LiabilitiesAndEquity
        if (($BalanceCheck -gt 0.000001) -or ($BalanceCheck -lt -0.000001)) { throw "$($Scenario.Id) balance sheet failed in period ${Period}: $BalanceCheck" }

        $DiscountFactor = $DiscountFactor / (1 + $Rate)
        [decimal]$PV = $OwnerCashFlow * $DiscountFactor
        $PVForecast += $PV

        if ($CollectSchedule) {
            $Rows += [pscustomobject]@{
                Period=$Period; EndDate=(Get-Date '2026-11-24').AddYears($Period).ToString('yyyy-MM-dd')
                Product=[decimal]$SegmentRevenue.Product; Installation=[decimal]$SegmentRevenue.Installation
                Service=[decimal]$SegmentRevenue.Service; Electricity=[decimal]$SegmentRevenue.Electricity
                Revenue=$Revenue; GrossProfit=$GrossProfit; UnallocatedOpex=$UnallocatedOperatingExpense
                OperatingMargin=$OperatingMargin; OperatingIncome=$OperatingIncome; SBC=$SBC
                Interest=$InterestExpense; Tax=$Tax; NetIncomeCommon=$NetIncomeCommon
                DA=$DA; Capex=$Capex; WCInvestment=$WorkingCapitalInvestment
                OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment
                NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow
                DiscountFactor=$DiscountFactor; PV=$PV
                OperatingCash=$MinimumOperatingCash; ExcessCash=$ExcessAssets
                OCA=$OCA; NetPPE=$EndingNetPPE; OtherOperatingAssets=$EndingOtherOperatingAssets
                TotalAssets=$Assets; OperatingLiabilities=$OL; Debt=$EndingDebt
                CommonEquity=$EndingCommonEquity; NCI=$OpeningNCI
                LiabilitiesAndEquity=$LiabilitiesAndEquity; BalanceCheck=$BalanceCheck
                FederalNOL=$FederalNOL; StateNOL=$StateNOL; DebtRate=$DebtRate
            }
        }

        $Debt = $EndingDebt
        $CommonEquity = $EndingCommonEquity
        $NetPPE = $EndingNetPPE
        $OtherOperatingAssets = $EndingOtherOperatingAssets
        $PriorOCA = $OCA
        $PriorOL = $OL
    }

    [decimal]$Period10Revenue = 0.0
    foreach ($Segment in $SegmentRevenue.Keys) { $Period10Revenue += [decimal]$SegmentRevenue[$Segment] }
    [decimal]$Period10Margin = if ($HoldPreFadeRatios) { [decimal]$Scenario.OperatingMargin[2] } else { [decimal]$Scenario.OperatingMargin[9] }
    [decimal]$Period11Revenue = $Period10Revenue * (1 + $LongTermGrowth)
    [decimal]$Period11EBIT = $Period11Revenue * $Period10Margin
    [decimal]$Period11Interest = $Debt * [decimal]$Scenario.RefinancingRate
    [decimal]$Period11Pretax = $Period11EBIT - $Period11Interest
    [decimal]$Period11Tax = 0.0
    if ($Period11Pretax -gt 0) { $Period11Tax = $Period11Pretax * $NormalizedTaxRate }
    [decimal]$Period11NetIncome = $Period11Pretax - $Period11Tax
    if ($Period11NetIncome -gt 0) { $Period11NetIncome *= (1 - $NCIShareOfPositiveIncome) }
    [decimal]$Period11NOPAT = $Period11EBIT * (1 - $NormalizedTaxRate)
    [decimal]$R = if ($Scenario.HasTerminalMoat) { [decimal]$Scenario.ReturnOnNewCapital } else { $Rate }
    [decimal]$Period11NetInvestment = ($LongTermGrowth / $R) * $Period11NOPAT
    [decimal]$Period11NetBorrowing = $BorrowingShare * $Period11NetInvestment
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment + $Period11NetBorrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($Rate - $LongTermGrowth)
    [decimal]$PVTerminal = $TerminalValue * $DiscountFactor
    [decimal]$UnflooredEquityValue = $PVForecast + $PVTerminal + $ExcessAssets
    [decimal]$FlooredEquityValue = MaxD $UnflooredEquityValue 0.0
    [decimal]$PerShare = $FlooredEquityValue / $DilutedShares
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$Rows; Rate=$Rate; BorrowingShare=$BorrowingShare
        PVForecast=$PVForecast; Period11Revenue=$Period11Revenue; Period11EBIT=$Period11EBIT
        Period11NOPAT=$Period11NOPAT; Period11NetIncome=$Period11NetIncome
        R=$R; ReinvestmentShare=($LongTermGrowth/$R); Period11NetInvestment=$Period11NetInvestment
        Period11NetBorrowing=$Period11NetBorrowing; Period11OwnerCashFlow=$Period11OwnerCashFlow
        TerminalValue=$TerminalValue; PVTerminal=$PVTerminal
        UnflooredEquityValue=$UnflooredEquityValue; FlooredEquityValue=$FlooredEquityValue
        UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare
    }
}

$Results = @()
$Sensitivities = @()
foreach ($Scenario in $Scenarios) {
    $Base = Invoke-Valuation -Scenario $Scenario
    $Minus100 = Invoke-Valuation -Scenario $Scenario -Rate ($DiscountRate - 0.0100) -CollectSchedule $false
    $Plus100 = Invoke-Valuation -Scenario $Scenario -Rate ($DiscountRate + 0.0100) -CollectSchedule $false
    $NoBorrowing = Invoke-Valuation -Scenario $Scenario -BorrowingShare 0.0 -CollectSchedule $false
    $HeldRatios = Invoke-Valuation -Scenario $Scenario -HoldPreFadeRatios $true -CollectSchedule $false
    $Results += $Base
    $Sensitivities += [pscustomobject]@{
        Id=$Scenario.Id; Minus100=$Minus100.PerShare; Plus100=$Plus100.PerShare
        NoBorrowing=$NoBorrowing.PerShare; HeldRatios=$HeldRatios.PerShare
    }
}

# O5 liquidation proxy. Haircuts are judgments; unrecorded take-or-pay and cancellation
# claims are not added, making this an optimistic waterfall for common shareholders.
[decimal]$LiquidationGrossProceeds = $UnrestrictedCash + $RestrictedCash +
    (0.70 * $ReceivablesAndContractAssets) + (0.40 * $Inventory) +
    (0.50 * $OpeningNetPPE) + (0.20 * $OtherLiquidationAssets)
[decimal]$LiquidationCosts = 0.10 * $LiquidationGrossProceeds
[decimal]$LiquidationUnflooredEquity = $LiquidationGrossProceeds - $LiquidationCosts - $TotalLiabilities
[decimal]$LiquidationUnflooredPerShare = $LiquidationUnflooredEquity / $DilutedShares
[decimal]$LiquidationPerShare = (MaxD $LiquidationUnflooredEquity 0.0) / $DilutedShares

Write-Output "KNOWN TEST | 1 / 1.10 = $($KnownDiscount.ToString('N10')) | PASS"
Write-Output "CONSTANTS | r=$(Pct $DiscountRate 2) = Treasury $(Pct $Treasury10Y 2) + ERP $(Pct $EquityRiskPremium 2); shares=$(Fmt $DilutedShares 3); excess assets=$(Fmt $ExcessAssets 3); L=$(Pct $DebtShare 4); g=$(Pct $LongTermGrowth 2); past ROIC=$(Pct $PastROIC 2)"
Write-Output ""

if (-not $SummaryOnly) {
    foreach ($Result in $Results) {
        Write-Output "## $($Result.Scenario.Id) $($Result.Scenario.Name)"
        Write-Output "|P|End|Product|Install|Service|Elec|Revenue|Gross profit|Unalloc. opex|Op. margin|EBIT|SBC|Interest|Cash tax|NI common|"
        Write-Output "|--:|:--|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|"
        foreach ($Row in $Result.Rows) {
            Write-Output "|$($Row.Period)|$($Row.EndDate)|$(Fmt $Row.Product)|$(Fmt $Row.Installation)|$(Fmt $Row.Service)|$(Fmt $Row.Electricity)|$(Fmt $Row.Revenue)|$(Fmt $Row.GrossProfit)|$(Fmt $Row.UnallocatedOpex)|$(Pct $Row.OperatingMargin)|$(Fmt $Row.OperatingIncome)|$(Fmt $Row.SBC)|$(Fmt $Row.Interest)|$(Fmt $Row.Tax)|$(Fmt $Row.NetIncomeCommon)|"
        }
        Write-Output ""
        Write-Output "|P|NI common|D&A|Capex|WC investment|Other reinvestment|Net investment|Net borrowing|Owner cash flow|DF|PV|"
        Write-Output "|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|"
        foreach ($Row in $Result.Rows) {
            Write-Output "|$($Row.Period)|$(Fmt $Row.NetIncomeCommon)|$(Fmt $Row.DA)|$(Fmt $Row.Capex)|$(Fmt $Row.WCInvestment)|$(Fmt $Row.OtherReinvestment)|$(Fmt $Row.NetInvestment)|$(Fmt $Row.NetBorrowing)|$(Fmt $Row.OwnerCashFlow)|$($Row.DiscountFactor.ToString('N4'))|$(Fmt $Row.PV)|"
        }
        Write-Output ""
        Write-Output "|P|Cash incl. excess|Operating current assets|Net PP&E|Other operating assets|Total assets|Operating liabilities|Debt|Common equity after distribution|NCI|L+E|Check|"
        Write-Output "|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|"
        foreach ($Row in $Result.Rows) {
            Write-Output "|$($Row.Period)|$(Fmt $UnrestrictedCash)|$(Fmt $Row.OCA)|$(Fmt $Row.NetPPE)|$(Fmt $Row.OtherOperatingAssets)|$(Fmt $Row.TotalAssets)|$(Fmt $Row.OperatingLiabilities)|$(Fmt $Row.Debt)|$(Fmt $Row.CommonEquity)|$(Fmt $Row.NCI)|$(Fmt $Row.LiabilitiesAndEquity)|$($Row.BalanceCheck.ToString('N6'))|"
        }
        Write-Output ""
        Write-Output "VALUE | PV P1-P10=$(Fmt $Result.PVForecast); P11 NOPAT=$(Fmt $Result.Period11NOPAT); R=$(Pct $Result.R 2); reinvestment share=$(Pct $Result.ReinvestmentShare 2); P11 net investment=$(Fmt $Result.Period11NetInvestment); P11 OCF=$(Fmt $Result.Period11OwnerCashFlow); terminal=$(Fmt $Result.TerminalValue); PV terminal=$(Fmt $Result.PVTerminal); excess=$(Fmt $ExcessAssets); unfloored/share=$($Result.UnflooredPerShare.ToString('N2')); floored/share=$($Result.PerShare.ToString('N2'))"
        Write-Output ""
    }
}

Write-Output "## Summary"
Write-Output "|ID|Probability|PV P1-P10|PV terminal|Unfloored equity|Unfloored/share|Value/share|"
Write-Output "|:--|--:|--:|--:|--:|--:|--:|"
foreach ($Result in $Results) {
    Write-Output "|$($Result.Scenario.Id)|$(Pct $Result.Scenario.Probability 0)|$(Fmt $Result.PVForecast)|$(Fmt $Result.PVTerminal)|$(Fmt $Result.UnflooredEquityValue)|$($Result.UnflooredPerShare.ToString('N2'))|$($Result.PerShare.ToString('N2'))|"
}
Write-Output "|O5|$(Pct ([decimal]0.10) 0)|n/a|n/a|$(Fmt $LiquidationUnflooredEquity)|$($LiquidationUnflooredPerShare.ToString('N2'))|$($LiquidationPerShare.ToString('N2'))|"
Write-Output ""
Write-Output "LIQUIDATION | gross=$(Fmt $LiquidationGrossProceeds); costs=$(Fmt $LiquidationCosts); liabilities=$(Fmt $TotalLiabilities); unfloored=$(Fmt $LiquidationUnflooredEquity); unfloored/share=$($LiquidationUnflooredPerShare.ToString('N2')); floored/share=$($LiquidationPerShare.ToString('N2'))"
Write-Output ""
Write-Output "|ID|r - 100bp|r + 100bp|No new borrowing|Ratios held at P3|"
Write-Output "|:--|--:|--:|--:|--:|"
foreach ($Sensitivity in $Sensitivities) {
    Write-Output "|$($Sensitivity.Id)|$($Sensitivity.Minus100.ToString('N2'))|$($Sensitivity.Plus100.ToString('N2'))|$($Sensitivity.NoBorrowing.ToString('N2'))|$($Sensitivity.HeldRatios.ToString('N2'))|"
}
Write-Output "|O5|$($LiquidationPerShare.ToString('N2'))|$($LiquidationPerShare.ToString('N2'))|$($LiquidationPerShare.ToString('N2'))|$($LiquidationPerShare.ToString('N2'))|"

[decimal]$ProbabilityWeightedValue = 0.0
foreach ($Result in $Results) { $ProbabilityWeightedValue += $Result.Scenario.Probability * $Result.PerShare }
$ProbabilityWeightedValue += [decimal]0.10 * $LiquidationPerShare
Write-Output ""
Write-Output "PROBABILITY-WEIGHTED VALUE PER SHARE | $($ProbabilityWeightedValue.ToString('N2'))"
