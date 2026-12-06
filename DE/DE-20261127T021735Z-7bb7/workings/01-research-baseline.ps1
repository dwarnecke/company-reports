$ErrorActionPreference = 'Stop'

# Inputs: USD millions except shares, per-share data, and percentages.
$fy2026 = [ordered]@{
    Revenue = [decimal]47704
    SegmentOperatingProfit = [decimal]6151
    NetIncomeAttributable = [decimal]4860
    DepreciationAndAmortization = [decimal]2361
    EquipmentOperationsDA = [decimal]1365
    CapitalExpenditures = [decimal]1144
    StockCompensation = [decimal]163
    CashAcquisitions = [decimal]455
    OperatingLeaseAssetsAcquired = [decimal]2684
    ResearchAndDevelopment = [decimal]2360
    EquipmentReceivablesCashFlow = [decimal]-375
    EquipmentInventoryCashFlow = [decimal]-223
    EquipmentPayablesAccrualsCashFlow = [decimal]216
    DilutedWeightedAverageShares = [decimal]270.6
}

$fy2025 = [ordered]@{
    Revenue = [decimal]45684
    SegmentOperatingProfit = [decimal]6020
    NetIncomeAttributable = [decimal]5027
    DepreciationAndAmortization = [decimal]2229
    EquipmentOperationsDA = [decimal]1280
    CapitalExpenditures = [decimal]1360
    StockCompensation = [decimal]151
    CashAcquisitions = [decimal]101
    OperatingLeaseAssetsAcquired = [decimal]2868
    ResearchAndDevelopment = [decimal]2311
    EquipmentReceivablesCashFlow = [decimal]-91
    EquipmentInventoryCashFlow = [decimal]-138
    EquipmentPayablesAccrualsCashFlow = [decimal]-617
}

$fy2024 = [ordered]@{
    Revenue = [decimal]51716
    SegmentOperatingProfit = [decimal]9039
    NetIncomeAttributable = [decimal]7100
    DepreciationAndAmortization = [decimal]2118
    EquipmentOperationsDA = [decimal]1220
    CapitalExpenditures = [decimal]1640
    StockCompensation = [decimal]208
    CashAcquisitions = [decimal]82
    OperatingLeaseAssetsAcquired = [decimal]3162
    ResearchAndDevelopment = [decimal]2290
    EquipmentReceivablesCashFlow = [decimal]-13
    EquipmentInventoryCashFlow = [decimal]1011
    EquipmentPayablesAccrualsCashFlow = [decimal]-1429
}

$segments2026 = [ordered]@{
    ProductionAndPrecisionAgriculture = [ordered]@{ Revenue = [decimal]15682; OperatingProfit = [decimal]1778 }
    SmallAgricultureAndTurf = [ordered]@{ Revenue = [decimal]11739; OperatingProfit = [decimal]1771 }
    ConstructionAndForestry = [ordered]@{ Revenue = [decimal]13871; OperatingProfit = [decimal]1473 }
    FinancialServices = [ordered]@{ Revenue = [decimal]5502; OperatingProfit = [decimal]1129 }
}

$special2025 = [ordered]@{
    LitigationPreTaxExpense = [decimal]95
    BatteryImpairmentPreTaxExpense = [decimal]61
    BancoJDPreTaxGain = [decimal]32
    LitigationAfterTaxExpense = [decimal]75
    BatteryImpairmentAfterTaxExpense = [decimal]49
    BancoJDAfterTaxGain = [decimal]32
    FavorableTaxItems = [decimal]163
}

$special2024 = [ordered]@{
    PatentSettlementPreTaxGain = [decimal]57
    InvestmentImpairmentPreTaxExpense = [decimal]28
    SeparationSegmentExpense = [decimal]152
    BancoJDPreTaxExpense = [decimal]59
    PatentSettlementAfterTaxGain = [decimal]45
    InvestmentImpairmentAfterTaxExpense = [decimal]28
    SeparationAfterTaxExpense = [decimal]124
    BancoJDAfterTaxExpense = [decimal]59
}

$debt2026 = [ordered]@{
    EquipmentShortTermBorrowings = [decimal]475
    EquipmentShortTermSecuritization = [decimal]1
    EquipmentLongTermBorrowings = [decimal]8840
    FinancialServicesShortTermBorrowings = [decimal]14627
    FinancialServicesShortTermSecuritization = [decimal]5502
    FinancialServicesLongTermBorrowings = [decimal]31772
    EquipmentCash = [decimal]5180
    EquipmentMarketableSecurities = [decimal]153
}

$geography2025 = [ordered]@{
    UnitedStates = [decimal]23974
    Canada = [decimal]3735
    Total = [decimal]45684
}

function Get-Percent([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]::Round(($Numerator / $Denominator) * [decimal]100, 1)
}

function Get-EquipmentWorkingCapitalInvestment($Year) {
    $cashFlow = $Year.EquipmentReceivablesCashFlow + $Year.EquipmentInventoryCashFlow + $Year.EquipmentPayablesAccrualsCashFlow
    return -$cashFlow
}

# Small known calculation verifies decimal arithmetic before using the model inputs.
$known = [decimal]1.20 * [decimal]1.10
if ($known -ne [decimal]1.3200) { throw "Decimal arithmetic check failed: $known" }
Write-Output "Known decimal check: 1.20 x 1.10 = $known (expected 1.3200)"

Write-Output ""
Write-Output "Equipment-operations core working-capital investment (cash use positive, USD mm):"
Write-Output "FY2026: $(Get-EquipmentWorkingCapitalInvestment $fy2026)"
Write-Output "FY2025: $(Get-EquipmentWorkingCapitalInvestment $fy2025)"
Write-Output "FY2024: $(Get-EquipmentWorkingCapitalInvestment $fy2024)"

Write-Output ""
Write-Output "FY2026 segment operating margins:"
foreach ($entry in $segments2026.GetEnumerator()) {
    $margin = Get-Percent $entry.Value.OperatingProfit $entry.Value.Revenue
    Write-Output "$($entry.Key): $margin%"
}

$normalizedOp2025 = $fy2025.SegmentOperatingProfit + $special2025.LitigationPreTaxExpense + $special2025.BatteryImpairmentPreTaxExpense - $special2025.BancoJDPreTaxGain
$normalizedNi2025 = $fy2025.NetIncomeAttributable + $special2025.LitigationAfterTaxExpense + $special2025.BatteryImpairmentAfterTaxExpense - $special2025.BancoJDAfterTaxGain - $special2025.FavorableTaxItems
$normalizedOp2024 = $fy2024.SegmentOperatingProfit - $special2024.PatentSettlementPreTaxGain + $special2024.InvestmentImpairmentPreTaxExpense + $special2024.SeparationSegmentExpense + $special2024.BancoJDPreTaxExpense
$normalizedNi2024 = $fy2024.NetIncomeAttributable - $special2024.PatentSettlementAfterTaxGain + $special2024.InvestmentImpairmentAfterTaxExpense + $special2024.SeparationAfterTaxExpense + $special2024.BancoJDAfterTaxExpense

Write-Output ""
Write-Output "Derived normalization (USD mm; judgment, not company-adjusted measures):"
Write-Output "FY2025 segment operating profit: reported $($fy2025.SegmentOperatingProfit); normalized $normalizedOp2025"
Write-Output "FY2025 net income attributable: reported $($fy2025.NetIncomeAttributable); normalized $normalizedNi2025"
Write-Output "FY2024 segment operating profit: reported $($fy2024.SegmentOperatingProfit); normalized $normalizedOp2024"
Write-Output "FY2024 net income attributable: reported $($fy2024.NetIncomeAttributable); normalized $normalizedNi2024"

$equipmentGrossDebt = $debt2026.EquipmentShortTermBorrowings + $debt2026.EquipmentShortTermSecuritization + $debt2026.EquipmentLongTermBorrowings
$financialServicesDebt = $debt2026.FinancialServicesShortTermBorrowings + $debt2026.FinancialServicesShortTermSecuritization + $debt2026.FinancialServicesLongTermBorrowings
$consolidatedDebt = $equipmentGrossDebt + $financialServicesDebt
$equipmentNetDebt = $equipmentGrossDebt - $debt2026.EquipmentCash - $debt2026.EquipmentMarketableSecurities

Write-Output ""
Write-Output "FY2026 borrowings (USD mm):"
Write-Output "Equipment operations gross debt: $equipmentGrossDebt"
Write-Output "Financial Services debt: $financialServicesDebt"
Write-Output "Consolidated debt: $consolidatedDebt"
Write-Output "Equipment operations net debt after cash and marketable securities: $equipmentNetDebt"

$northAmericaShare = Get-Percent ($geography2025.UnitedStates + $geography2025.Canada) $geography2025.Total
Write-Output ""
Write-Output "FY2025 U.S. and Canada share of consolidated revenue: $northAmericaShare%"

$impliedEps = [decimal]::Round($fy2026.NetIncomeAttributable / $fy2026.DilutedWeightedAverageShares, 2)
Write-Output "FY2026 net income / diluted weighted-average shares: `$$impliedEps per share (reported EPS: `$17.95)"
