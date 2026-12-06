# Autodesk (ADSK) weigh-stage calculations
# All dollar inputs are USD millions. Percentages are decimal values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal-arithmetic self-test required by the analytical policy.
$selfTest = [decimal]10 / [decimal]4
if ($selfTest -ne [decimal]2.5) { throw "Decimal arithmetic self-test failed." }

# Research-stage trailing baseline through July 31, 2026.
$ttmRevenue = [decimal]7790
$ttmOperatingOwnerCash = [decimal]1266

# Autodesk's August 27, 2026 FY2027 guidance, including MaintainX.
$fy2027RevenueLow = [decimal]8295
$fy2027RevenueHigh = [decimal]8345
$fy2027RevenueMid = ($fy2027RevenueLow + $fy2027RevenueHigh) / [decimal]2
$fy2027FcfLow = [decimal]2725
$fy2027FcfHigh = [decimal]2750
$fy2027FcfMid = ($fy2027FcfLow + $fy2027FcfHigh) / [decimal]2

# MaintainX disclosed economics.
$maintainXPurchasePriceNetCash = [decimal]3530
$maintainXSecondHalfRevenue = [decimal]60
$maintainXExpectedArrFloor = [decimal]135
$maintainXExpectedArrGrowthFloor = [decimal]0.50

# Post-September refinancing debt stack. Commercial-paper interest is excluded
# from the known-coupon interest subtotal because its rate was not disclosed.
$debt = @(
    [pscustomobject]@{ Instrument='Commercial paper'; Principal=[decimal]1000; Coupon=$null },
    [pscustomobject]@{ Instrument='3.50% notes due 2027'; Principal=[decimal]500; Coupon=[decimal]0.0350 },
    [pscustomobject]@{ Instrument='5.05% notes due 2029'; Principal=[decimal]500; Coupon=[decimal]0.0505 },
    [pscustomobject]@{ Instrument='2.85% notes due 2030'; Principal=[decimal]500; Coupon=[decimal]0.0285 },
    [pscustomobject]@{ Instrument='2.40% notes due 2031'; Principal=[decimal]1000; Coupon=[decimal]0.0240 },
    [pscustomobject]@{ Instrument='5.65% notes due 2033'; Principal=[decimal]500; Coupon=[decimal]0.0565 },
    [pscustomobject]@{ Instrument='5.30% notes due 2035'; Principal=[decimal]500; Coupon=[decimal]0.0530 }
)

function Get-GrownAmount {
    param(
        [Parameter(Mandatory=$true)][decimal]$Start,
        [Parameter(Mandatory=$true)][decimal]$Growth,
        [Parameter(Mandatory=$true)][int]$Years
    )
    $factor = [decimal]1
    1..$Years | ForEach-Object { $factor = $factor * ([decimal]1 + $Growth) }
    return $Start * $factor
}

function Get-OwnerCashMargin {
    param(
        [Parameter(Mandatory=$true)][decimal]$NetIncomeMargin,
        [Parameter(Mandatory=$true)][decimal]$DaMargin,
        [Parameter(Mandatory=$true)][decimal]$CapexMargin,
        [Parameter(Mandatory=$true)][decimal]$WorkingCapitalInvestmentMargin,
        [Parameter(Mandatory=$true)][decimal]$OtherReinvestmentMargin,
        [Parameter(Mandatory=$true)][decimal]$NetBorrowingMargin
    )
    return $NetIncomeMargin + $DaMargin - $CapexMargin - $WorkingCapitalInvestmentMargin - $OtherReinvestmentMargin + $NetBorrowingMargin
}

# These are weigh-stage judgments sized from the causal mechanisms, not generic
# bull/base/bear shifts. Growth starts after the FY2027 guidance midpoint.
# Owner cash follows: NI attributable common + D&A - capex - working-capital
# investment - other reinvestment + net borrowing. SBC is already expensed.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Platform takeoff'; Probability=[decimal]0.30
        GrowthYears1To5=[decimal]0.11; GrowthYears6To10=[decimal]0.08
        Y5_NI=[decimal]0.225; Y5_DA=[decimal]0.023; Y5_Capex=[decimal]0.011; Y5_WC=[decimal]0.010; Y5_Other=[decimal]0.006; Y5_NetBorrow=[decimal]0
        Y10_NI=[decimal]0.240; Y10_DA=[decimal]0.020; Y10_Capex=[decimal]0.010; Y10_WC=[decimal]0.012; Y10_Other=[decimal]0.005; Y10_NetBorrow=[decimal]0
    },
    [pscustomobject]@{
        ID='O2'; Name='Operations breakout'; Probability=[decimal]0.17
        GrowthYears1To5=[decimal]0.10; GrowthYears6To10=[decimal]0.07
        Y5_NI=[decimal]0.190; Y5_DA=[decimal]0.032; Y5_Capex=[decimal]0.010; Y5_WC=[decimal]0.012; Y5_Other=[decimal]0.008; Y5_NetBorrow=[decimal]0
        Y10_NI=[decimal]0.220; Y10_DA=[decimal]0.025; Y10_Capex=[decimal]0.009; Y10_WC=[decimal]0.010; Y10_Other=[decimal]0.006; Y10_NetBorrow=[decimal]0
    },
    [pscustomobject]@{
        ID='O3'; Name='Core compounding'; Probability=[decimal]0.41
        GrowthYears1To5=[decimal]0.07; GrowthYears6To10=[decimal]0.04
        Y5_NI=[decimal]0.225; Y5_DA=[decimal]0.022; Y5_Capex=[decimal]0.008; Y5_WC=[decimal]0.007; Y5_Other=[decimal]0.004; Y5_NetBorrow=[decimal]0
        Y10_NI=[decimal]0.235; Y10_DA=[decimal]0.018; Y10_Capex=[decimal]0.007; Y10_WC=[decimal]0.004; Y10_Other=[decimal]0.003; Y10_NetBorrow=[decimal]0
    },
    [pscustomobject]@{
        ID='O4'; Name='Open-stack erosion'; Probability=[decimal]0.11
        GrowthYears1To5=[decimal]0.02; GrowthYears6To10=[decimal]-0.02
        Y5_NI=[decimal]0.150; Y5_DA=[decimal]0.025; Y5_Capex=[decimal]0.010; Y5_WC=[decimal]0.002; Y5_Other=[decimal]0.008; Y5_NetBorrow=[decimal]0
        Y10_NI=[decimal]0.080; Y10_DA=[decimal]0.020; Y10_Capex=[decimal]0.012; Y10_WC=[decimal]-0.003; Y10_Other=[decimal]0.008; Y10_NetBorrow=[decimal]0
    },
    [pscustomobject]@{
        ID='O5'; Name='Funding break'; Probability=[decimal]0.01
        GrowthYears1To5=$null; GrowthYears6To10=$null
        Y5_NI=$null; Y5_DA=$null; Y5_Capex=$null; Y5_WC=$null; Y5_Other=$null; Y5_NetBorrow=$null
        Y10_NI=$null; Y10_DA=$null; Y10_Capex=$null; Y10_WC=$null; Y10_Other=$null; Y10_NetBorrow=$null
    }
)

$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

$grossDebt = ($debt | Measure-Object -Property Principal -Sum).Sum
$knownCouponInterest = [decimal]0
foreach ($item in $debt) {
    if ($null -ne $item.Coupon) { $knownCouponInterest += $item.Principal * $item.Coupon }
}

Write-Output 'SELF-TEST'
Write-Output ("10 / 4 = {0}" -f $selfTest)

Write-Output "`nANCHORS AND CHECKS (USD millions unless stated)"
[pscustomobject]@{
    TtmRevenue = $ttmRevenue
    TtmOperatingOwnerCash = $ttmOperatingOwnerCash
    TtmOperatingOwnerCashMarginPct = [math]::Round(($ttmOperatingOwnerCash / $ttmRevenue) * 100, 3)
    Fy2027RevenueGuidanceMidpoint = $fy2027RevenueMid
    Fy2027FcfGuidanceMidpoint = $fy2027FcfMid
    MaintainXPurchasePriceNetCash = $maintainXPurchasePriceNetCash
    MaintainXAnnualizedH2Revenue = $maintainXSecondHalfRevenue * [decimal]2
    MaintainXArrFloorAsPctFy2027RevenueMidpoint = [math]::Round(($maintainXExpectedArrFloor / $fy2027RevenueMid) * 100, 3)
    PriceToAnnualizedH2Revenue = [math]::Round($maintainXPurchasePriceNetCash / ($maintainXSecondHalfRevenue * [decimal]2), 3)
    MaximumPriceToArrAtDisclosedFloor = [math]::Round($maintainXPurchasePriceNetCash / $maintainXExpectedArrFloor, 3)
    DisclosedArrGrowthFloorPct = $maintainXExpectedArrGrowthFloor * [decimal]100
    PostRefinancingGrossDebt = $grossDebt
    AnnualKnownCouponInterestExcludingCommercialPaper = $knownCouponInterest
    FcfGuidanceMidpointToGrossDebtPct = [math]::Round(($fy2027FcfMid / $grossDebt) * 100, 3)
} | Format-List

Write-Output "`nPROBABILITY CHECK"
$outcomes | Select-Object ID,Name,Probability | Format-Table -AutoSize
Write-Output ("Sum = {0}" -f $probabilitySum)

Write-Output "`nSOLVENT OUTCOME ECONOMIC SIZING"
$sizing = foreach ($outcome in $outcomes | Where-Object { $null -ne $_.GrowthYears1To5 }) {
    $year5Revenue = Get-GrownAmount -Start $fy2027RevenueMid -Growth $outcome.GrowthYears1To5 -Years 5
    $year10Revenue = Get-GrownAmount -Start $year5Revenue -Growth $outcome.GrowthYears6To10 -Years 5
    $year5OwnerMargin = Get-OwnerCashMargin -NetIncomeMargin $outcome.Y5_NI -DaMargin $outcome.Y5_DA -CapexMargin $outcome.Y5_Capex -WorkingCapitalInvestmentMargin $outcome.Y5_WC -OtherReinvestmentMargin $outcome.Y5_Other -NetBorrowingMargin $outcome.Y5_NetBorrow
    $year10OwnerMargin = Get-OwnerCashMargin -NetIncomeMargin $outcome.Y10_NI -DaMargin $outcome.Y10_DA -CapexMargin $outcome.Y10_Capex -WorkingCapitalInvestmentMargin $outcome.Y10_WC -OtherReinvestmentMargin $outcome.Y10_Other -NetBorrowingMargin $outcome.Y10_NetBorrow
    [pscustomobject]@{
        ID = $outcome.ID
        Name = $outcome.Name
        Y1To5GrowthPct = $outcome.GrowthYears1To5 * [decimal]100
        Y6To10GrowthPct = $outcome.GrowthYears6To10 * [decimal]100
        Year5Revenue = [math]::Round($year5Revenue, 1)
        Year10Revenue = [math]::Round($year10Revenue, 1)
        Year5OwnerCashMarginPct = $year5OwnerMargin * [decimal]100
        Year5OwnerCash = [math]::Round($year5Revenue * $year5OwnerMargin, 1)
        Year10OwnerCashMarginPct = $year10OwnerMargin * [decimal]100
        Year10OwnerCash = [math]::Round($year10Revenue * $year10OwnerMargin, 1)
    }
}
$sizing | Format-Table -AutoSize | Out-String -Width 240 | Write-Output

Write-Output "`nOWNER-CASH BRIDGES (percent of revenue; net borrowing is zero after each path's discrete financing actions)"
$bridges = foreach ($outcome in $outcomes | Where-Object { $null -ne $_.Y5_NI }) {
    $y5Margin = Get-OwnerCashMargin $outcome.Y5_NI $outcome.Y5_DA $outcome.Y5_Capex $outcome.Y5_WC $outcome.Y5_Other $outcome.Y5_NetBorrow
    $y10Margin = Get-OwnerCashMargin $outcome.Y10_NI $outcome.Y10_DA $outcome.Y10_Capex $outcome.Y10_WC $outcome.Y10_Other $outcome.Y10_NetBorrow
    [pscustomobject]@{
        ID=$outcome.ID; Year=5; NetIncome=$outcome.Y5_NI*100; DA=$outcome.Y5_DA*100; Capex=$outcome.Y5_Capex*100; WorkingCapitalInvestment=$outcome.Y5_WC*100; OtherReinvestment=$outcome.Y5_Other*100; NetBorrowing=$outcome.Y5_NetBorrow*100; OwnerCashMargin=$y5Margin*100
    }
    [pscustomobject]@{
        ID=$outcome.ID; Year=10; NetIncome=$outcome.Y10_NI*100; DA=$outcome.Y10_DA*100; Capex=$outcome.Y10_Capex*100; WorkingCapitalInvestment=$outcome.Y10_WC*100; OtherReinvestment=$outcome.Y10_Other*100; NetBorrowing=$outcome.Y10_NetBorrow*100; OwnerCashMargin=$y10Margin*100
    }
}
$bridges | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
