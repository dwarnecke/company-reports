# Aurora Innovation research-stage baseline calculations.
# Currency: USD millions except per-share data and share counts where noted.
# Sources: FY2025 Form 10-K; Q3 2026 Form 10-Q; market close named below.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------

# Income statement and cash-flow inputs, USD millions.
$fy2025 = [ordered]@{
    Revenue = [decimal]3
    CostOfRevenue = [decimal]17
    ResearchAndDevelopment = [decimal]745
    SellingGeneralAdministrative = [decimal]142
    OperatingIncome = [decimal]-901
    NetIncome = [decimal]-816
    DepreciationAmortization = [decimal]30
    CapitalExpenditures = [decimal]31
    StockBasedCompensation = [decimal]188
    WorkingCapitalAssetCashEffect = [decimal]-9
    WorkingCapitalLiabilityCashEffect = [decimal]67
    CashFromOperations = [decimal]-581
    DerivativeFairValueIncome = [decimal]29
    OtherReinvestment = [decimal]0
}

$fy2024 = [ordered]@{
    Revenue = [decimal]0
    CostOfRevenue = [decimal]0
    ResearchAndDevelopment = [decimal]676
    SellingGeneralAdministrative = [decimal]110
    OperatingIncome = [decimal]-786
    NetIncome = [decimal]-748
    DepreciationAmortization = [decimal]21
    CapitalExpenditures = [decimal]34
    StockBasedCompensation = [decimal]144
    WorkingCapitalAssetCashEffect = [decimal]-22
    WorkingCapitalLiabilityCashEffect = [decimal]-3
    CashFromOperations = [decimal]-611
    DerivativeFairValueIncome = [decimal]-24
    OtherReinvestment = [decimal]0
}

$fy2023 = [ordered]@{
    Revenue = [decimal]0
    CostOfRevenue = [decimal]0
    ResearchAndDevelopment = [decimal]716
    SellingGeneralAdministrative = [decimal]119
    OperatingIncome = [decimal]-835
    NetIncome = [decimal]-796
    DepreciationAmortization = [decimal]21
    CapitalExpenditures = [decimal]15
    StockBasedCompensation = [decimal]160
    WorkingCapitalAssetCashEffect = [decimal]1
    WorkingCapitalLiabilityCashEffect = [decimal]22
    CashFromOperations = [decimal]-598
    DerivativeFairValueIncome = [decimal]-20
    OtherReinvestment = [decimal]0
}

$nineMonths2026 = [ordered]@{
    Revenue = [decimal]6
    CostOfRevenue = [decimal]21
    ResearchAndDevelopment = [decimal]609
    SellingGeneralAdministrative = [decimal]143
    OperatingIncome = [decimal]-767
    NetIncome = [decimal]-727
    DepreciationAmortization = [decimal]18
    CapitalExpenditures = [decimal]92
    StockBasedCompensation = [decimal]160
    WorkingCapitalAssetCashEffect = [decimal]-2
    WorkingCapitalLiabilityCashEffect = [decimal]2
    CashFromOperations = [decimal]-554
    DerivativeFairValueIncome = [decimal]-4
    OtherReinvestment = [decimal]0
}

$nineMonths2025 = [ordered]@{
    Revenue = [decimal]2
    CostOfRevenue = [decimal]11
    ResearchAndDevelopment = [decimal]551
    SellingGeneralAdministrative = [decimal]103
    OperatingIncome = [decimal]-663
    NetIncome = [decimal]-610
    DepreciationAmortization = [decimal]17
    CapitalExpenditures = [decimal]23
    StockBasedCompensation = [decimal]140
    WorkingCapitalAssetCashEffect = [decimal]-6
    WorkingCapitalLiabilityCashEffect = [decimal]46
    CashFromOperations = [decimal]-435
    DerivativeFairValueIncome = [decimal]12
    OtherReinvestment = [decimal]0
}

# Share inputs. Basic shares are the latest filing count as of 2026-10-21.
# Equity awards are the latest disclosed balances as of 2026-09-30.
$classAShares = [decimal]1730329427
$classBShares = [decimal]290118430
$unvestedRSUs = [decimal]109000000
$optionsOutstanding = [decimal]77000000
$optionWeightedAverageExercisePrice = [decimal]2.26
$earnoutShares = [decimal]5000000
$valuationDateClose = [decimal]3.74  # 2026-11-24 close; Nasdaq historical-quotes table.

# Management's 2026 Analyst & Investor Day operating assumptions.
$taasPricePerMile = [decimal]2.00
$taasAnnualMilesPerTruck = [decimal]200000
$daasPricePerMile = [decimal]0.85
$daasAnnualMilesPerTruck = [decimal]250000
$conventionalTcoPerMile = [decimal]2.50
$auroraTcoPerMile = [decimal]2.00
$illustrativeConventionalRevenue = [decimal]340000
$illustrativeConventionalMargin = [decimal]30000
$illustrativeAuroraRevenue = [decimal]680000
$illustrativeAuroraMargin = [decimal]190000

# ------------------------------ Calculations --------------------------------

# Known arithmetic check before the research calculations.
$knownCheck = [decimal]10 + [decimal]5 - [decimal]3
if ($knownCheck -ne [decimal]12) {
    throw "Decimal arithmetic check failed."
}

function Get-TTMValue {
    param(
        [Parameter(Mandatory)] [decimal]$FiscalYear,
        [Parameter(Mandatory)] [decimal]$CurrentNineMonths,
        [Parameter(Mandatory)] [decimal]$PriorNineMonths
    )
    return $FiscalYear + $CurrentNineMonths - $PriorNineMonths
}

function Get-WorkingCapitalInvestment {
    param(
        [Parameter(Mandatory)] [decimal]$AssetCashEffect,
        [Parameter(Mandatory)] [decimal]$LiabilityCashEffect
    )
    # Positive investment is a use of cash; a negative result is a cash source.
    return -($AssetCashEffect + $LiabilityCashEffect)
}

$ttm = [ordered]@{}
foreach ($line in $fy2025.Keys) {
    $ttm[$line] = Get-TTMValue $fy2025[$line] $nineMonths2026[$line] $nineMonths2025[$line]
}

$periods = [ordered]@{
    'TTM through 2026-09-30' = $ttm
    'FY2025' = $fy2025
    'FY2024' = $fy2024
    'FY2023' = $fy2023
}

$basicShares = $classAShares + $classBShares
$incrementalOptions = if ($valuationDateClose -gt $optionWeightedAverageExercisePrice) {
    $optionsOutstanding * ([decimal]1 - ($optionWeightedAverageExercisePrice / $valuationDateClose))
} else {
    [decimal]0
}
$estimatedDilutedShares = $basicShares + $unvestedRSUs + $incrementalOptions + $earnoutShares
$taasAnnualRevenuePerTruck = $taasPricePerMile * $taasAnnualMilesPerTruck
$daasAnnualRevenuePerTruck = $daasPricePerMile * $daasAnnualMilesPerTruck
$tcoSavingsPercent = ($conventionalTcoPerMile - $auroraTcoPerMile) / $conventionalTcoPerMile
$illustrativeConventionalMarginPercent = $illustrativeConventionalMargin / $illustrativeConventionalRevenue
$illustrativeAuroraMarginPercent = $illustrativeAuroraMargin / $illustrativeAuroraRevenue

# ------------------------------- Results ------------------------------------

"Decimal arithmetic check: 10 + 5 - 3 = $knownCheck"
""
"Baseline (USD millions; capex and working-capital investment shown as positive uses):"
foreach ($entry in $periods.GetEnumerator()) {
    $p = $entry.Value
    $workingCapitalInvestment = Get-WorkingCapitalInvestment `
        $p.WorkingCapitalAssetCashEffect $p.WorkingCapitalLiabilityCashEffect
    $freeCashFlow = $p.CashFromOperations - $p.CapitalExpenditures
    $normalizedNetIncomeExDerivative = $p.NetIncome - $p.DerivativeFairValueIncome
    $grossProfit = $p.Revenue - $p.CostOfRevenue
    $grossMargin = if ($p.Revenue -ne [decimal]0) { $grossProfit / $p.Revenue } else { $null }

    [pscustomobject]@{
        Period = $entry.Key
        Revenue = $p.Revenue
        CostOfRevenue = $p.CostOfRevenue
        GrossProfit = $grossProfit
        GrossMarginPercent = if ($null -eq $grossMargin) { 'n/m' } else { [decimal]::Round($grossMargin * [decimal]100, 1) }
        ResearchAndDevelopment = $p.ResearchAndDevelopment
        SellingGeneralAdministrative = $p.SellingGeneralAdministrative
        OperatingIncome = $p.OperatingIncome
        NetIncome = $p.NetIncome
        DA = $p.DepreciationAmortization
        Capex = $p.CapitalExpenditures
        WorkingCapitalInvestment = $workingCapitalInvestment
        SBC = $p.StockBasedCompensation
        OtherReinvestment = $p.OtherReinvestment
        CashFromOperations = $p.CashFromOperations
        FreeCashFlow = $freeCashFlow
        DerivativeFVIncome = $p.DerivativeFairValueIncome
        NetIncomeExDerivativeFV = $normalizedNetIncomeExDerivative
    } | Format-List
}

"Share count estimate (shares):"
[pscustomobject]@{
    LatestBasicClassAandB = [decimal]::Round($basicShares, 0)
    UnvestedRSUs = [decimal]::Round($unvestedRSUs, 0)
    IncrementalOptionsTreasuryMethod = [decimal]::Round($incrementalOptions, 0)
    EarnoutShares = [decimal]::Round($earnoutShares, 0)
    EstimatedFullyDiluted = [decimal]::Round($estimatedDilutedShares, 0)
    PriceUsed = $valuationDateClose
} | Format-List

"Caveat: the estimated fully diluted count mixes the 2026-10-21 basic count with 2026-09-30 award balances, so vesting between those dates may create modest double-counting."
""
"Management unit-economics assumptions (not actual results):"
[pscustomobject]@{
    TaaSAnnualRevenuePerTruck = [decimal]::Round($taasAnnualRevenuePerTruck, 0)
    DaaSMinimumAnnualRevenuePerTruck = [decimal]::Round($daasAnnualRevenuePerTruck, 0)
    CustomerTcoSavingsPercent = [decimal]::Round($tcoSavingsPercent * [decimal]100, 1)
    IllustrativeConventionalCustomerMarginPercent = [decimal]::Round($illustrativeConventionalMarginPercent * [decimal]100, 1)
    IllustrativeAuroraCustomerMarginPercent = [decimal]::Round($illustrativeAuroraMarginPercent * [decimal]100, 1)
} | Format-List
