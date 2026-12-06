$ErrorActionPreference = 'Stop'

# Alphabet baseline inputs, USD millions except share counts.
# Sources: Alphabet 2025 Form 10-K and Q3 2026 Form 10-Q.
$fy2023 = [ordered]@{
    Revenue = [decimal]307394; OperatingIncome = [decimal]84293; NetIncome = [decimal]73795
    Depreciation = [decimal]11946; Capex = [decimal]32251; OperatingCashFlow = [decimal]101746
    StockBasedCompensationExpense = [decimal]22100; ResearchAndDevelopment = [decimal]45427
    AcquisitionsAndIntangibles = [decimal]495; WorkingCapitalInvestment = [decimal]4368
}
$fy2024 = [ordered]@{
    Revenue = [decimal]350018; OperatingIncome = [decimal]112390; NetIncome = [decimal]100118
    Depreciation = [decimal]15311; Capex = [decimal]52535; OperatingCashFlow = [decimal]125299
    StockBasedCompensationExpense = [decimal]22800; ResearchAndDevelopment = [decimal]49326
    AcquisitionsAndIntangibles = [decimal]2931; WorkingCapitalInvestment = [decimal]5988
}
$fy2025 = [ordered]@{
    Revenue = [decimal]402836; OperatingIncome = [decimal]129039; NetIncome = [decimal]132170
    Depreciation = [decimal]21136; Capex = [decimal]91447; OperatingCashFlow = [decimal]164713
    StockBasedCompensationExpense = [decimal]27100; ResearchAndDevelopment = [decimal]61087
    AcquisitionsAndIntangibles = [decimal]1592; WorkingCapitalInvestment = [decimal](-3844)
    EquitySecurityGain = [decimal]24080
}
$nineMonths2025 = [ordered]@{
    Revenue = [decimal]289007; OperatingIncome = [decimal]93105; NetIncome = [decimal]97715
    Depreciation = [decimal]15096; Capex = [decimal]63596; OperatingCashFlow = [decimal]112311
    StockBasedCompensationExpense = [decimal]17900; ResearchAndDevelopment = [decimal]42515
    AcquisitionsAndIntangibles = [decimal]1425; WorkingCapitalInvestment = [decimal]797
    EquitySecurityGain = [decimal]21778
}
$nineMonths2026 = [ordered]@{
    Revenue = [decimal]357269; OperatingIncome = [decimal]121042; NetIncome = [decimal]201239
    Depreciation = [decimal]21955; IntangibleAmortization = [decimal]920
    Capex = [decimal]131953; OperatingCashFlow = [decimal]127149
    StockBasedCompensationExpense = [decimal]23900; ResearchAndDevelopment = [decimal]55891
    AcquisitionsAndIntangibles = [decimal]34103; WorkingCapitalInvestment = [decimal]35132
    EquitySecurityGain = [decimal]127282
}

# Point-in-time and latest-period share inputs, millions.
$classAOutstanding = [decimal]5888
$classBOutstanding = [decimal]827
$classCOutstanding = [decimal]5579
$q3DilutedWeightedAverageShares = [decimal]12368

# Segment and normalization inputs, USD millions unless stated otherwise.
$fy2025GoogleServicesRevenue = [decimal]342721
$fy2025GoogleServicesOperatingIncome = [decimal]139404
$fy2025GoogleCloudRevenue = [decimal]58705
$fy2025GoogleCloudOperatingIncome = [decimal]13910
$ttmOperatingLegalCharges = [decimal]2500 # PriceRunner principal plus EU DMA fines
$preferredSharesEachSeries = [decimal]9.625 # 385m depositary shares / 20, split evenly
$seriesAMinConversionRate = [decimal]2.2520
$seriesAMaxConversionRate = [decimal]2.8160
$seriesBMinConversionRate = [decimal]2.2740
$seriesBMaxConversionRate = [decimal]2.8420

# Small known arithmetic check before the filing bridges.
$known = [decimal]100 + [decimal]30 - [decimal]20
if ($known -ne [decimal]110) { throw 'Decimal arithmetic check failed.' }

function Get-TtmValue([string]$name) {
    return [decimal]$fy2025[$name] + [decimal]$nineMonths2026[$name] - [decimal]$nineMonths2025[$name]
}

$metrics = @(
    'Revenue', 'OperatingIncome', 'NetIncome', 'Depreciation', 'Capex', 'OperatingCashFlow',
    'StockBasedCompensationExpense', 'ResearchAndDevelopment', 'AcquisitionsAndIntangibles',
    'WorkingCapitalInvestment', 'EquitySecurityGain'
)

$results = foreach ($metric in $metrics) {
    [pscustomobject]@{
        Metric = $metric
        TTM = Get-TtmValue $metric
        FY2025 = [decimal]$fy2025[$metric]
        FY2024 = if ($fy2024.Contains($metric)) { [decimal]$fy2024[$metric] } else { $null }
        FY2023 = if ($fy2023.Contains($metric)) { [decimal]$fy2023[$metric] } else { $null }
    }
}

$ttmFreeCashFlowBeforeAcquisitions = (Get-TtmValue 'OperatingCashFlow') - (Get-TtmValue 'Capex')
$ttmFreeCashFlowAfterAcquisitions = $ttmFreeCashFlowBeforeAcquisitions - (Get-TtmValue 'AcquisitionsAndIntangibles')
$ttmMinimumDandA = (Get-TtmValue 'Depreciation') + [decimal]$nineMonths2026.IntangibleAmortization
$actualCommonOutstanding = $classAOutstanding + $classBOutstanding + $classCOutstanding
$fy2025GoogleServicesMargin = $fy2025GoogleServicesOperatingIncome / $fy2025GoogleServicesRevenue * [decimal]100
$fy2025GoogleCloudMargin = $fy2025GoogleCloudOperatingIncome / $fy2025GoogleCloudRevenue * [decimal]100
$ttmLegalAdjustedOperatingIncome = (Get-TtmValue 'OperatingIncome') + $ttmOperatingLegalCharges
$preferredMinimumCommonShares = ($preferredSharesEachSeries * $seriesAMinConversionRate) + ($preferredSharesEachSeries * $seriesBMinConversionRate)
$preferredMaximumCommonShares = ($preferredSharesEachSeries * $seriesAMaxConversionRate) + ($preferredSharesEachSeries * $seriesBMaxConversionRate)

Write-Output 'Decimal arithmetic check: PASS (100 + 30 - 20 = 110)'
$results | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("TTM free cash flow before acquisitions (CFO - capex): {0:N0}" -f $ttmFreeCashFlowBeforeAcquisitions)
Write-Output ("TTM free cash flow after acquisitions/intangibles: {0:N0}" -f $ttmFreeCashFlowAfterAcquisitions)
Write-Output ("TTM minimum D&A: {0:N0} plus undisclosed Q4 2025 intangible amortization" -f $ttmMinimumDandA)
Write-Output ("TTM operating income after mechanical legal-charge addback: {0:N0}" -f $ttmLegalAdjustedOperatingIncome)
Write-Output ("FY2025 Google Services operating margin: {0:N1}%" -f $fy2025GoogleServicesMargin)
Write-Output ("FY2025 Google Cloud operating margin: {0:N1}%" -f $fy2025GoogleCloudMargin)
Write-Output ("Actual common shares outstanding at 2026-10-21: {0:N0}" -f $actualCommonOutstanding)
Write-Output ("Q3 2026 diluted weighted-average shares: {0:N0}" -f $q3DilutedWeightedAverageShares)
Write-Output ("Mandatory preferred gross common-share conversion range: {0:N3} to {1:N3}" -f $preferredMinimumCommonShares, $preferredMaximumCommonShares)
