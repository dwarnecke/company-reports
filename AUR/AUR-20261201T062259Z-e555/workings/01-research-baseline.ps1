$ErrorActionPreference = 'Stop'

# Filing dollar amounts in USD millions, as rounded by Aurora.
# Column order: FY2025, FY2024, FY2023, 9M2026, 9M2025.
$filing = [ordered]@{
    Revenue                  = [decimal[]]@(3, 0, 0, 6, 2)
    CostOfRevenue            = [decimal[]]@(17, 0, 0, 21, 11)
    ResearchAndDevelopment   = [decimal[]]@(745, 676, 716, 609, 551)
    SellingGeneralAdmin      = [decimal[]]@(142, 110, 119, 143, 103)
    OperatingIncome          = [decimal[]]@(-901, -786, -835, -767, -663)
    DerivativeGainLoss       = [decimal[]]@(29, -24, -20, -4, 12)
    OtherIncome              = [decimal[]]@(56, 62, 59, 44, 41)
    NetIncome                = [decimal[]]@(-816, -748, -796, -727, -610)
    DepreciationAmortization = [decimal[]]@(30, 21, 21, 18, 17)
    StockBasedCompensation   = [decimal[]]@(188, 144, 160, 160, 140)
    CashCapex                = [decimal[]]@(31, 34, 15, 92, 23)
    OperatingAssetCashEffect = [decimal[]]@(-9, -22, 1, -2, -6)
    OperatingLiabCashEffect  = [decimal[]]@(67, -3, 22, 2, 46)
    LeaseLiabCashEffect      = [decimal[]]@(-29, -26, -25, -19, -21)
    OperatingCashFlow        = [decimal[]]@(-581, -611, -598, -554, -435)
    EquityAwardTaxPayments   = [decimal[]]@(79, 2, 7, 67, 66)
}

# Q3 2026 10-Q cover and Notes 5–10, October 28 prospectus cover,
# and FY2025 10-K Statements of Stockholders' Equity and Cash Flows.
$classAOctober21 = [decimal]1730329427
$classBOctober21 = [decimal]290118430
$yearEnd2023SharesM = [decimal]1529
$septemberRSUsM = [decimal]109
$septemberOptionsM = [decimal]77
$optionAverageStrike = [decimal]2.26
$october27ReferencePrice = [decimal]5.12
$septemberContingentEarnoutsM = [decimal]5
$septemberCash = [decimal]141
$septemberInvestments = [decimal]893
$december2025Cash = [decimal]221
$december2025ShortInvestments = [decimal]1055
$december2025LongInvestments = [decimal]183
$fy2022OperatingLoss = [decimal]-1852
$fy2022GoodwillImpairment = [decimal]1114

# September 2026 Investor Day, slides 22 and 41; ATA 2026 Trends, findings.
$taasDollarsPerMile = [decimal]2
$taasMilesPerTruckYear = [decimal]200000
$daasDollarsPerMile = [decimal]0.85
$daasMilesPerTruckYear = [decimal]250000
$conventionalCarrierCost = [decimal]2.50
$auroraCarrierCost = [decimal]2.00
$truckTonnage2025Bn = [decimal]11.46
$truckTonnage2024Bn = [decimal]11.27
$truckRevenue2025Bn = [decimal]936.4
$truckRevenue2024Bn = [decimal]906

# Check signed arithmetic and the TTM bridge before running the baseline.
function Get-TrailingValue([decimal]$fullYear, [decimal]$newYtd, [decimal]$oldYtd) {
    $fullYear + $newYtd - $oldYtd
}
if ((Get-TrailingValue 15 8 5) -ne 18 -or (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30)) {
    throw 'Baseline arithmetic check failed.'
}

$periods = 'FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025'
$results = foreach ($line in $filing.Keys) {
    $value = $filing[$line]
    [pscustomobject]@{
        Line     = $line
        TTM      = Get-TrailingValue $value[0] $value[3] $value[4]
        FY2025   = $value[0]
        FY2024   = $value[1]
        FY2023   = $value[2]
        '9M2026' = $value[3]
        '9M2025' = $value[4]
    }
}
$results | Format-Table -AutoSize

$periodResults = for ($i = 0; $i -lt $periods.Count; $i++) {
    [pscustomobject]@{
        Period                     = $periods[$i]
        GrossProfit                = $filing.Revenue[$i] - $filing.CostOfRevenue[$i]
        WorkingCapitalInvestment   = -($filing.OperatingAssetCashEffect[$i] + $filing.OperatingLiabCashEffect[$i])
        CFOAfterCashCapex           = $filing.OperatingCashFlow[$i] - $filing.CashCapex[$i]
        NetIncomeExDerivative      = $filing.NetIncome[$i] - $filing.DerivativeGainLoss[$i]
    }
}
$derivedTtm = [ordered]@{ Period = 'TTM' }
foreach ($line in $periodResults[0].PSObject.Properties.Name | Where-Object { $_ -ne 'Period' }) {
    $derivedTtm[$line] = Get-TrailingValue $periodResults[0].$line $periodResults[3].$line $periodResults[4].$line
}
@([pscustomobject]$derivedTtm) + $periodResults | Format-Table -AutoSize

$basicSharesM = ($classAOctober21 + $classBOctober21) / [decimal]1000000
$optionSharesNetM = $septemberOptionsM * (1 - $optionAverageStrike / $october27ReferencePrice)
if ($optionSharesNetM -lt 0) { $optionSharesNetM = [decimal]0 }
$septemberLiquidity = $septemberCash + $septemberInvestments
$decemberLiquidity = $december2025Cash + $december2025ShortInvestments + $december2025LongInvestments
$threeYearCfoCapex = $periodResults[0].CFOAfterCashCapex + $periodResults[1].CFOAfterCashCapex + $periodResults[2].CFOAfterCashCapex

[pscustomobject][ordered]@{
    BasicOctober21SharesM                = $basicSharesM
    OptionTreasuryMethodOctoberProxyM    = $optionSharesNetM
    DilutedOctoberReferenceProxyM       = $basicSharesM + $septemberRSUsM + $optionSharesNetM
    GrossEquityAwardShareReferenceM     = $basicSharesM + $septemberRSUsM + $septemberOptionsM
    ContingentEarnoutsToTrackM          = $septemberContingentEarnoutsM
    BasicShareGrowthSinceFY2023Pct      = ($basicSharesM / $yearEnd2023SharesM - 1) * 100
    September2026LiquidityM             = $septemberLiquidity
    December2025LiquidityM              = $decemberLiquidity
    LiquidityChangeM                    = $septemberLiquidity - $decemberLiquidity
    FY2023ThroughFY2025CFOAfterCapexM    = $threeYearCfoCapex
    FY2022OperatingLossExImpairmentM     = $fy2022OperatingLoss + $fy2022GoodwillImpairment
    TaaSRevenuePerTruckYear             = $taasDollarsPerMile * $taasMilesPerTruckYear
    DaaSRevenuePerTruckYearAtQuotedRate = $daasDollarsPerMile * $daasMilesPerTruckYear
    InvestorDayCarrierCostSavingsPct   = (1 - $auroraCarrierCost / $conventionalCarrierCost) * 100
    TruckingTonnageGrowth2025Pct        = ($truckTonnage2025Bn / $truckTonnage2024Bn - 1) * 100
    TruckingNominalRevenueGrowth2025Pct = ($truckRevenue2025Bn / $truckRevenue2024Bn - 1) * 100
} | Format-List
