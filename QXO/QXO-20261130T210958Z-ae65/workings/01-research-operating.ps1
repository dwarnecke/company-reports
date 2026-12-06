$ErrorActionPreference = 'Stop'

# USD millions. QXO FY2025 Form 10-K, FY2024 Form 10-K and Q3 2026 Form 10-Q.
# Cash-flow changes are signed as filed. Outlays below are positive.
$fy2025 = @{
    Sales = 6842.2; GrossProfit = 1572.7; OperatingIncome = -245.2
    NetIncome = -279.4; CommonNetIncome = -388.3
    Depreciation = 108.4; Amortization = 314.7; SBC = 144.5
    Capex = 78.2; Acquisitions = 10556.5; CFO = 261.4
    WorkingCapitalChanges = @(159.8, 287.8, -186.8, 19.9, -326.4)
    OtherOperatingChanges = @(-11.0, -67.7)
    Restructuring = 59.6; Transaction = 83.7; Transformation = 44.9
    InventoryStepUp = 131.7; DebtExtinguishment = 49.7; AdjustedEBITDA = 647.8
}
$fy2024 = @{
    Sales = 56.9; GrossProfit = 23.1; OperatingIncome = -71.0
    NetIncome = 28.0; CommonNetIncome = -23.0
    Depreciation = 0.2; Amortization = 0.9; SBC = 34.4
    Capex = 0.1; Acquisitions = 0; CFO = 84.8
    WorkingCapitalChanges = @(0.2, -12.2, 34.4); OtherOperatingChanges = @(-0.3)
    Restructuring = 2.8; Transaction = 12.8; Transformation = 0
    InventoryStepUp = 0; DebtExtinguishment = 0; AdjustedEBITDA = -19.9
}
$fy2023 = @{
    Sales = 54.517; GrossProfit = 21.614; OperatingIncome = -1.311
    NetIncome = -1.070; CommonNetIncome = -1.070
    Depreciation = 0.329; Amortization = 0.672; SBC = 0.041
    Capex = 0.121; Acquisitions = 0.279; CFO = 0.584
    WorkingCapitalChanges = @(0.103, -0.179, 1.291, 0.222, -0.618)
    OtherOperatingChanges = @(0.016, -0.126)
    Restructuring = 0; Transaction = 2.986; Transformation = 0
    InventoryStepUp = 0; DebtExtinguishment = 0; AdjustedEBITDA = 2.717
}
$nine2026 = @{
    Sales = 9871; GrossProfit = 2592; OperatingIncome = -292
    NetIncome = -405; CommonNetIncome = -555
    Depreciation = 188; Amortization = 545; SBC = 147
    Capex = 111; Acquisitions = 10933; CFO = -145
    WorkingCapitalChanges = @(-503, -317, -151, -29, 473)
    OtherOperatingChanges = @(17, -91)
    Restructuring = 33; Transaction = 111; Transformation = 64
    InventoryStepUp = 17; DebtExtinguishment = 0; AdjustedEBITDA = 830
}
$nine2025 = @{
    Sales = 4648; GrossProfit = 1043; OperatingIncome = -176
    NetIncome = -189; CommonNetIncome = -267
    Depreciation = 67; Amortization = 198; SBC = 116
    Capex = 50; Acquisitions = 10557; CFO = 75
    WorkingCapitalChanges = @(-229, 162, -257, 13, 177)
    OtherOperatingChanges = @(-78, -57)
    Restructuring = 43; Transaction = 80; Transformation = 35
    InventoryStepUp = 131; DebtExtinguishment = 46; AdjustedEBITDA = 497
}

# Beacon FY2024 Form 10-K. Columns run from 2024 to 2022.
$beacon = @(
    @{ Year = 2024; Sales = 9763.2; GrossProfit = 2504.8; OperatingIncome = 665.4; NetIncome = 361.7
       DA = 201.8; SBC = 31.0; Capex = 126.6; Acquisitions = 420.5; CFO = 419.4
       WorkingCapitalChanges = @(15.4, -114.5, -56.0, -43.2) },
    @{ Year = 2023; Sales = 9119.8; GrossProfit = 2342.7; OperatingIncome = 712.2; NetIncome = 435.0
       DA = 176.2; SBC = 28.0; Capex = 122.9; Acquisitions = 119.0; CFO = 787.8
       WorkingCapitalChanges = @(-104.7, 129.1, -27.5, 141.6) },
    @{ Year = 2022; Sales = 8429.7; GrossProfit = 2235.5; OperatingIncome = 703.4; NetIncome = 458.4
       DA = 159.2; SBC = 27.6; Capex = 90.1; Acquisitions = 309.2; CFO = 401.1
       WorkingCapitalChanges = @(-111.4, -117.7, -36.3, -15.2) }
)

# Q3 2026 Form 10-Q, Note 3 and MD&A. FY2025 pro forma data from the May 18 8-K, Exhibit 99.5.
$q3Sales = [decimal]4895
$q3PriorSales = [decimal]2728
$q3ProductSales = [decimal]3929
$q3ProductCost = [decimal]2864
$q3ServiceSales = [decimal]966
$q3ServiceCost = [decimal]651
$q3TopBuild = [decimal]1644
$q3Kodiak = [decimal]589
$q3PriorProForma = [decimal]4740
$nineProForma = [decimal]13433
$ninePriorProForma = [decimal]10358
$fy2025ProForma = [decimal]17283.7
$fy2025BeaconBeforeAcquisition = [decimal]2694.6
$fy2025Software = [decimal]58.5
$fy2025ProFormaOperatingLoss = [decimal]-212.2
$fy2025ProFormaAmortization = [decimal]1217.6
$beaconYearEndBranches = [decimal]586
$beaconApproximateCustomers = [decimal]110000
$topBuild2025Sales = [decimal]5409.086
$topBuild2025OperatingIncome = [decimal]791.933
$kodiak2025Sales = [decimal]2337.815037
$kodiak2025OperatingIncome = [decimal]123.766790

# Independent check of decimal arithmetic before the reported calculations.
$factor = [decimal]1
for ($year = 1; $year -le 2; $year++) { $factor *= [decimal]1.10 }
if ([decimal]121 / $factor -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }

function Sum-Decimals {
    param([decimal[]]$Values)
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}

foreach ($period in @($fy2025, $fy2024, $fy2023, $nine2026, $nine2025)) {
    $period.DA = [decimal]$period.Depreciation + [decimal]$period.Amortization
    $period.WorkingCapitalInvestment = -(Sum-Decimals $period.WorkingCapitalChanges)
    $period.AllOperatingBalanceInvestment = $period.WorkingCapitalInvestment - (Sum-Decimals $period.OtherOperatingChanges)
    $period.CFOAfterCapex = [decimal]$period.CFO - [decimal]$period.Capex
    $period.OperatingIncomeAfterFourAdjustments = [decimal]$period.OperatingIncome +
        (Sum-Decimals @($period.Restructuring, $period.Transaction, $period.Transformation, $period.InventoryStepUp))
}

$lines = @(
    'Sales', 'GrossProfit', 'OperatingIncome', 'NetIncome', 'CommonNetIncome', 'Depreciation',
    'Amortization', 'DA', 'SBC', 'Capex', 'WorkingCapitalInvestment', 'AllOperatingBalanceInvestment',
    'Acquisitions', 'CFO', 'CFOAfterCapex', 'Restructuring', 'Transaction', 'Transformation',
    'InventoryStepUp', 'DebtExtinguishment', 'AdjustedEBITDA', 'OperatingIncomeAfterFourAdjustments'
)
$lines | ForEach-Object {
    $line = $_
    [pscustomobject]@{
        Line = $line
        TTM = [decimal]$fy2025[$line] + [decimal]$nine2026[$line] - [decimal]$nine2025[$line]
        FY2025 = [decimal]$fy2025[$line]
        FY2024 = [decimal]$fy2024[$line]
        FY2023 = [decimal]$fy2023[$line]
        '9M2026' = [decimal]$nine2026[$line]
        '9M2025' = [decimal]$nine2025[$line]
    }
} | Format-Table -AutoSize

$beacon | ForEach-Object {
    $yearData = $_
    [pscustomobject]@{
        Year = $yearData.Year; Sales = $yearData.Sales; OperatingIncome = $yearData.OperatingIncome
        NetIncome = $yearData.NetIncome; DA = $yearData.DA; SBC = $yearData.SBC; Capex = $yearData.Capex
        WorkingCapitalInvestment = -(Sum-Decimals $yearData.WorkingCapitalChanges)
        Acquisitions = $yearData.Acquisitions; CFO = $yearData.CFO
    }
} | Format-Table -AutoSize

$q3Legacy = $q3Sales - $q3TopBuild - $q3Kodiak
$priorNineFullPerimeter = $ninePriorProForma + $fy2025BeaconBeforeAcquisition
$beacon2024 = $beacon[0]
$beacon2025Revenue = [decimal]$fy2025.Sales - $fy2025Software + $fy2025BeaconBeforeAcquisition
[pscustomobject]@{
    Q3LegacySales = $q3Legacy
    Q3LegacySalesGrowthPct = 100 * ($q3Legacy / $q3PriorSales - 1)
    Q3ProductGrossMarginPct = 100 * ($q3ProductSales - $q3ProductCost) / $q3ProductSales
    Q3ServiceGrossMarginPct = 100 * ($q3ServiceSales - $q3ServiceCost) / $q3ServiceSales
    Q3ProFormaSalesGrowthPct = 100 * ($q3Sales / $q3PriorProForma - 1)
    NineMonthsProFormaSalesGrowthPct = 100 * ($nineProForma / $ninePriorProForma - 1)
    NineMonthsFullPerimeterPriorSales = $priorNineFullPerimeter
    NineMonthsFullPerimeterSalesGrowthPct = 100 * ($nineProForma / $priorNineFullPerimeter - 1)
    FullPerimeterTrailingSalesBridge = $fy2025ProForma + $nineProForma - $priorNineFullPerimeter
    FY2025ProFormaOperatingIncomeBeforeStatedAmortization = $fy2025ProFormaOperatingLoss + $fy2025ProFormaAmortization
    FY2025ProFormaOperatingMarginBeforeStatedAmortizationPct = 100 * ($fy2025ProFormaOperatingLoss + $fy2025ProFormaAmortization) / $fy2025ProForma
    Beacon2025RevenueBridge = $beacon2025Revenue
    Beacon2025RevenueGrowthPct = 100 * ($beacon2025Revenue / [decimal]$beacon2024.Sales - 1)
    Beacon2024RevenuePerEndingBranchUSDMillions = [decimal]$beacon2024.Sales / $beaconYearEndBranches
    Beacon2024GrossProfitPerEndingBranchUSDMillions = [decimal]$beacon2024.GrossProfit / $beaconYearEndBranches
    Beacon2024OperatingIncomePerEndingBranchUSDMillions = [decimal]$beacon2024.OperatingIncome / $beaconYearEndBranches
    Beacon2024RevenuePerApproximateCustomerUSD = [decimal]1000000 * [decimal]$beacon2024.Sales / $beaconApproximateCustomers
    Beacon2024GrossProfitPerApproximateCustomerUSD = [decimal]1000000 * [decimal]$beacon2024.GrossProfit / $beaconApproximateCustomers
    Beacon2024CostOfProductsPerApproximateCustomerUSD = [decimal]1000000 * ([decimal]$beacon2024.Sales - [decimal]$beacon2024.GrossProfit) / $beaconApproximateCustomers
    TopBuild2025OperatingMarginPct = 100 * $topBuild2025OperatingIncome / $topBuild2025Sales
    Kodiak2025OperatingMarginPct = 100 * $kodiak2025OperatingIncome / $kodiak2025Sales
} | Format-List
