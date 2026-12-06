$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Broadcom baseline, USD millions except shares. Inputs are transcribed from:
# FY2025 Form 10-K, statements of operations/cash flows and Note 13; and
# Q3 FY2026 Form 10-Q, statements of operations/cash flows and Note 9.
# TTM = FY2025 + nine months FY2026 - nine months FY2025.

# Small known calculation check required before relying on the model arithmetic.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic check failed.' }

$fy2025 = [ordered]@{
    Revenue = [decimal]63887
    OperatingIncome = [decimal]25484
    NetIncome = [decimal]23126
    Amortization = [decimal]8201
    Depreciation = [decimal]574
    Capex = [decimal]623
    StockCompensation = [decimal]7568
    ResearchAndDevelopment = [decimal]10977
    CashAcquisitions = [decimal]0
    CashFromOperations = [decimal]27537
    CurrentWorkingCapitalCashEffect = [decimal](-2717 - 510 - 118 + 300 - 1837)
    LongTermOperatingBalanceCashEffect = [decimal](-3618)
    AcquisitionIntangibleAmortization = [decimal]8062
    RestructuringAndOther = [decimal]667
    AcquisitionRelatedCosts = [decimal]216
}

$nineMonths2026 = [ordered]@{
    Revenue = [decimal]71089
    OperatingIncome = [decimal]35306
    NetIncome = [decimal]29747
    Amortization = [decimal]6047
    Depreciation = [decimal]484
    Capex = [decimal]1013
    StockCompensation = [decimal]6287
    ResearchAndDevelopment = [decimal]8855
    CashAcquisitions = [decimal]0
    CashFromOperations = [decimal]32950
    CurrentWorkingCapitalCashEffect = [decimal](-6544 - 2253 + 2313 - 619 - 2893)
    LongTermOperatingBalanceCashEffect = [decimal]1036
    AcquisitionIntangibleAmortization = [decimal]5942
    RestructuringAndOther = [decimal]312
    AcquisitionRelatedCosts = [decimal]2
}

$nineMonths2025 = [ordered]@{
    Revenue = [decimal]45872
    OperatingIncome = [decimal]17976
    NetIncome = [decimal]14608
    Amortization = [decimal]6116
    Depreciation = [decimal]426
    Capex = [decimal]386
    StockCompensation = [decimal]5373
    ResearchAndDevelopment = [decimal]7996
    CashAcquisitions = [decimal]0
    CashFromOperations = [decimal]19834
    CurrentWorkingCapitalCashEffect = [decimal](-2066 - 420 - 236 - 110 - 1028)
    LongTermOperatingBalanceCashEffect = [decimal](-2295)
    AcquisitionIntangibleAmortization = [decimal]6010
    RestructuringAndOther = [decimal]513
    AcquisitionRelatedCosts = [decimal]204
}

$historical = [ordered]@{
    FY2024 = [ordered]@{
        Revenue = [decimal]51574
        OperatingIncome = [decimal]13463
        NetIncome = [decimal]5895
        Amortization = [decimal]9417
        Depreciation = [decimal]593
        Capex = [decimal]548
        StockCompensation = [decimal]5741
        ResearchAndDevelopment = [decimal]9310
        CashAcquisitions = [decimal]25978
        CurrentWorkingCapitalCashEffect = [decimal](2327 + 150 + 121 + 78 - 5323)
    }
    FY2023 = [ordered]@{
        Revenue = [decimal]35819
        OperatingIncome = [decimal]16207
        NetIncome = [decimal]14082
        Amortization = [decimal]3333
        Depreciation = [decimal]502
        Capex = [decimal]452
        StockCompensation = [decimal]2171
        ResearchAndDevelopment = [decimal]5253
        CashAcquisitions = [decimal]53
        CurrentWorkingCapitalCashEffect = [decimal](-187 + 27 + 209 - 279 - 628)
    }
}

$ttm = [ordered]@{}
foreach ($key in $fy2025.Keys) {
    $ttm[$key] = [decimal]$fy2025[$key] + [decimal]$nineMonths2026[$key] - [decimal]$nineMonths2025[$key]
}

$segment = [ordered]@{
    SemiconductorRevenue = [decimal]36858 + [decimal]48363 - [decimal]25786
    SoftwareRevenue = [decimal]27029 + [decimal]22726 - [decimal]20086
    SemiconductorOperatingIncome = [decimal]21232 + [decimal]29554 - [decimal]14729
    SoftwareOperatingIncome = [decimal]20765 + [decimal]18295 - [decimal]15347
    UnallocatedExpense = [decimal](-16513) + [decimal](-12543) - [decimal](-12100)
}

$latestSnapshot = [ordered]@{
    Cash = [decimal]23975
    DebtPrincipal = [decimal]61079
    DebtCarryingValue = [decimal]59419
    ActualSharesAugust28 = [decimal]4773.629865
    LatestQuarterDilutedWeightedAverageShares = [decimal]4887
}

$result = [ordered]@{
    KnownDecimalCheck = $known
    TTM = [ordered]@{
        Revenue = $ttm.Revenue
        OperatingIncome = $ttm.OperatingIncome
        NetIncome = $ttm.NetIncome
        DandA = $ttm.Amortization + $ttm.Depreciation
        Capex = $ttm.Capex
        WorkingCapitalInvestment = -$ttm.CurrentWorkingCapitalCashEffect
        TotalOperatingBalanceSheetInvestment = -($ttm.CurrentWorkingCapitalCashEffect + $ttm.LongTermOperatingBalanceCashEffect)
        StockCompensation = $ttm.StockCompensation
        ResearchAndDevelopment = $ttm.ResearchAndDevelopment
        CashAcquisitions = $ttm.CashAcquisitions
        CashFromOperations = $ttm.CashFromOperations
        FreeCashFlowBeforeAcquisitions = $ttm.CashFromOperations - $ttm.Capex
        AcquisitionIntangibleAmortization = $ttm.AcquisitionIntangibleAmortization
        RestructuringAndOther = $ttm.RestructuringAndOther
        AcquisitionRelatedCosts = $ttm.AcquisitionRelatedCosts
        OperatingMarginPercent = [decimal]100 * $ttm.OperatingIncome / $ttm.Revenue
    }
    FY2025 = [ordered]@{
        Revenue = $fy2025.Revenue
        OperatingIncome = $fy2025.OperatingIncome
        NetIncome = $fy2025.NetIncome
        DandA = $fy2025.Amortization + $fy2025.Depreciation
        Capex = $fy2025.Capex
        WorkingCapitalInvestment = -$fy2025.CurrentWorkingCapitalCashEffect
        StockCompensation = $fy2025.StockCompensation
        ResearchAndDevelopment = $fy2025.ResearchAndDevelopment
        CashAcquisitions = $fy2025.CashAcquisitions
    }
    FY2024 = [ordered]@{
        Revenue = $historical.FY2024.Revenue
        OperatingIncome = $historical.FY2024.OperatingIncome
        NetIncome = $historical.FY2024.NetIncome
        DandA = $historical.FY2024.Amortization + $historical.FY2024.Depreciation
        Capex = $historical.FY2024.Capex
        WorkingCapitalInvestment = -$historical.FY2024.CurrentWorkingCapitalCashEffect
        StockCompensation = $historical.FY2024.StockCompensation
        ResearchAndDevelopment = $historical.FY2024.ResearchAndDevelopment
        CashAcquisitions = $historical.FY2024.CashAcquisitions
    }
    FY2023 = [ordered]@{
        Revenue = $historical.FY2023.Revenue
        OperatingIncome = $historical.FY2023.OperatingIncome
        NetIncome = $historical.FY2023.NetIncome
        DandA = $historical.FY2023.Amortization + $historical.FY2023.Depreciation
        Capex = $historical.FY2023.Capex
        WorkingCapitalInvestment = -$historical.FY2023.CurrentWorkingCapitalCashEffect
        StockCompensation = $historical.FY2023.StockCompensation
        ResearchAndDevelopment = $historical.FY2023.ResearchAndDevelopment
        CashAcquisitions = $historical.FY2023.CashAcquisitions
    }
    TTMSegments = [ordered]@{
        SemiconductorRevenue = $segment.SemiconductorRevenue
        SoftwareRevenue = $segment.SoftwareRevenue
        SemiconductorOperatingIncome = $segment.SemiconductorOperatingIncome
        SoftwareOperatingIncome = $segment.SoftwareOperatingIncome
        UnallocatedExpense = $segment.UnallocatedExpense
        SemiconductorOperatingMarginPercent = [decimal]100 * $segment.SemiconductorOperatingIncome / $segment.SemiconductorRevenue
        SoftwareOperatingMarginPercent = [decimal]100 * $segment.SoftwareOperatingIncome / $segment.SoftwareRevenue
    }
    LatestSnapshot = [ordered]@{
        Cash = $latestSnapshot.Cash
        DebtPrincipal = $latestSnapshot.DebtPrincipal
        DebtCarryingValue = $latestSnapshot.DebtCarryingValue
        NetDebtUsingCarryingValue = $latestSnapshot.DebtCarryingValue - $latestSnapshot.Cash
        ActualSharesAugust28 = $latestSnapshot.ActualSharesAugust28
        LatestQuarterDilutedWeightedAverageShares = $latestSnapshot.LatestQuarterDilutedWeightedAverageShares
    }
}

$result | ConvertTo-Json -Depth 5
