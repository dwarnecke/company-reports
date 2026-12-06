$ErrorActionPreference = 'Stop'

# USD millions except per-mile, per-share, and exact share count inputs.
# Flow columns are FY 2025, FY 2024, FY 2023, 9M 2026, 9M 2025.
# Sources: Aurora FY 2025 Form 10-K Item 8 and Q3 2026 Form 10-Q Part I Item 1.
$flows = [ordered]@{
    Revenue = [decimal[]]@(3, 0, 0, 6, 2)
    CostOfRevenue = [decimal[]]@(17, 0, 0, 21, 11)
    RAndD = [decimal[]]@(745, 676, 716, 609, 551)
    SGAndA = [decimal[]]@(142, 110, 119, 143, 103)
    OperatingIncome = [decimal[]]@(-901, -786, -835, -767, -663)
    NetIncome = [decimal[]]@(-816, -748, -796, -727, -610)
    DerivativeGainLoss = [decimal[]]@(29, -24, -20, -4, 12)
    OtherIncomeNet = [decimal[]]@(56, 62, 59, 44, 41)
    DAndA = [decimal[]]@(30, 21, 21, 18, 17)
    LeaseROUDecline = [decimal[]]@(28, 28, 27, 20, 21)
    Capex = [decimal[]]@(31, 34, 15, 92, 23)
    SBC = [decimal[]]@(188, 144, 160, 160, 140)
    OtherOperatingAssetCashEffect = [decimal[]]@(-9, -22, 1, -2, -6)
    OtherOperatingLiabilityCashEffect = [decimal[]]@(67, -3, 22, 2, 46)
    OperatingLeaseLiabilityCashEffect = [decimal[]]@(-29, -26, -25, -19, -21)
    OperatingCashFlow = [decimal[]]@(-581, -611, -598, -554, -435)
    EquityAwardTaxCashOutflow = [decimal[]]@(79, 2, 7, 67, 66)
}
# Q3 10-Q cover, notes 5–7 and 10, and balance sheet.
$classA = [decimal]1730329427
$classB = [decimal]290118430
$rsusM = [decimal]109
$optionsM = [decimal]77
$optionStrike = [decimal]2.26
$earnoutM = [decimal]5
$cash = [decimal]141
$shortInvestments = [decimal]893
$longInvestments = [decimal]0
$currentLease = [decimal]10
$longLease = [decimal]70
$shareBaseDec2023M = [decimal]1529
$shareBaseDec2025M = [decimal]1943
# Optional illustrative option dilution price, using the Nov 30 close from ChartExchange.
$referencePrice = [decimal]4.16
# Aurora Sep 23 investor-day TaaS/DaaS slide and ATA American Trucking Trends release.
$taasMiles = [decimal]200000
$taasPrice = [decimal]2
$daasMiles = [decimal]250000
$daasPrice = [decimal]0.85
$industryRevenue2025B = [decimal]936.4
$industryRevenue2024B = [decimal]906
$tons2025B = [decimal]11.46
$tons2024B = [decimal]11.27

$arithmeticCheck = [decimal]100 + [decimal]35 - [decimal]20
if ($arithmeticCheck -ne [decimal]115) { throw 'Decimal trailing-period check failed.' }

$flows.WorkingCapitalInvestment = [decimal[]]@(
    for ($i = 0; $i -lt 5; $i++) {
        -($flows.OtherOperatingAssetCashEffect[$i] + $flows.OtherOperatingLiabilityCashEffect[$i])
    }
)
$flows.GrossProfit = [decimal[]]@(for ($i = 0; $i -lt 5; $i++) {
    $flows.Revenue[$i] - $flows.CostOfRevenue[$i]
})
$flows.CashFlowAfterCapex = [decimal[]]@(for ($i = 0; $i -lt 5; $i++) {
    $flows.OperatingCashFlow[$i] - $flows.Capex[$i]
})
$flows.NetIncomeExDerivative = [decimal[]]@(for ($i = 0; $i -lt 5; $i++) {
    $flows.NetIncome[$i] - $flows.DerivativeGainLoss[$i]
})
$flows.GetEnumerator() | ForEach-Object {
    $values = $_.Value
    [pscustomobject]@{
        Line = $_.Key
        TTM = $values[0] + $values[3] - $values[4]
        FY2025 = $values[0]
        FY2024 = $values[1]
        FY2023 = $values[2]
        NineMonths2026 = $values[3]
        NineMonths2025 = $values[4]
    }
} | Format-Table -AutoSize

$basicM = ($classA + $classB) / [decimal]1000000
$optionIncrementM = if ($referencePrice -gt $optionStrike) {
    $optionsM * ([decimal]1 - $optionStrike / $referencePrice)
} else { [decimal]0 }
$result = [ordered]@{
    BasicSharesM = $basicM
    IllustrativeDilutedSharesM = $basicM + $rsusM + $optionIncrementM
    GrossSharesMBeforeEarnout = $basicM + $rsusM + $optionsM
    GrossSharesMWithEarnoutIfIncremental = $basicM + $rsusM + $optionsM + $earnoutM
    AggregateOptionStrikeProceedsM = $optionsM * $optionStrike
    LiquidityM = $cash + $shortInvestments + $longInvestments
    OperatingLeaseLiabilitiesM = $currentLease + $longLease
    BasicShareGrowthSinceFY2023Pct = [decimal]100 * ($basicM / $shareBaseDec2023M - [decimal]1)
    BasicShareGrowthSinceFY2025Pct = [decimal]100 * ($basicM / $shareBaseDec2025M - [decimal]1)
    TaasIllustrativeAnnualRevenuePerTruck = $taasMiles * $taasPrice
    DaasIllustrativeAnnualRevenuePerTruck = $daasMiles * $daasPrice
    IndustryRevenueGrowthPct = [decimal]100 * ($industryRevenue2025B / $industryRevenue2024B - [decimal]1)
    IndustryTonnageGrowthPct = [decimal]100 * ($tons2025B / $tons2024B - [decimal]1)
}
[pscustomobject]$result | Format-List
