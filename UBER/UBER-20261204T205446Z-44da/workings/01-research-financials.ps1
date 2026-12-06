$ErrorActionPreference = 'Stop'

# USD millions. Annual inputs come from the FY2025 10-K, operations and cash flows.
# Interim inputs come from the September 2026 10-Q, operations and cash flows.
$inputs = [ordered]@{
    Revenue                  = [decimal[]]@(37281, 43978, 52017, 37651, 42160)
    OperatingIncome          = [decimal[]]@(1110, 2799, 5565, 3791, 5260)
    ParentNetIncome          = [decimal[]]@(1887, 9856, 10053, 9757, 3169)
    ConsolidatedNetIncome    = [decimal[]]@(2156, 9845, 10093, 9776, 3267)
    OperatingDA              = [decimal[]]@(823, 711, 719, 534, 584)
    CashFlowDA               = [decimal[]]@(823, 737, 747, 554, 604)
    SBC                      = [decimal[]]@(1935, 1796, 1826, 1375, 1614)
    Capex                    = [decimal[]]@(223, 242, 336, 261, 239)
    Acquisitions             = [decimal[]]@(0, 0, 815, 804, 1555)
    PrivateEquityPurchases   = [decimal[]]@(52, 289, 676, 286, 805)
    ReceivableCashChange     = [decimal[]]@(-758, -142, -466, -357, -598)
    OtherAssetCashChange     = [decimal[]]@(-1462, -694, -1028, -874, -1004)
    LeaseAssetCashChange     = [decimal[]]@(191, 196, 177, 135, 165)
    PayableCashChange        = [decimal[]]@(64, 86, 126, 232, 390)
    InsuranceCashChange      = [decimal[]]@(2230, 2819, 2660, 2079, 1253)
    OtherLiabilityCashChange = [decimal[]]@(80, 330, 967, 521, 786)
    LeaseLiabilityCashChange = [decimal[]]@(-180, -221, -209, -161, -151)
    OperatingCashFlow        = [decimal[]]@(3585, 7137, 10099, 7216, 7852)
    InterestExpense          = [decimal[]]@(633, 523, 440, 325, 387)
    CashBuybacks             = [decimal[]]@(0, 1252, 6523, 4611, 4279)
}
$shareCount = [decimal]2041.898070
$unvestedRSUs = [decimal]65.539
$options = [decimal]5.549
$revolver = [decimal]7700
$revolverLetters = [decimal]351
$unrestrictedCashAndShortTerm = [decimal]10068

if (([decimal]110 / [decimal]1.10) -ne [decimal]100) { throw 'Decimal check failed.' }

$lines = for ($index = 0; $index -lt 5; $index++) {
    $line = [ordered]@{}
    foreach ($item in $inputs.GetEnumerator()) { $line[$item.Key] = $item.Value[$index] }
    $line.WorkingCapitalInvestmentExInsurance = -(
        $line.ReceivableCashChange + $line.OtherAssetCashChange + $line.LeaseAssetCashChange +
        $line.PayableCashChange + $line.OtherLiabilityCashChange + $line.LeaseLiabilityCashChange
    )
    $line.WorkingCapitalInvestment = $line.WorkingCapitalInvestmentExInsurance - $line.InsuranceCashChange
    $line.CompanyFreeCashFlow = $line.OperatingCashFlow - $line.Capex
    $line
}
$results = foreach ($item in $lines[2].Keys) {
    [pscustomobject]@{
        Line = $item
        TTM = $lines[2][$item] + $lines[4][$item] - $lines[3][$item]
        FY2025 = $lines[2][$item]
        FY2024 = $lines[1][$item]
        FY2023 = $lines[0][$item]
    }
}
$results | Format-Table -AutoSize
$ttmEBIT = ($results | Where-Object Line -eq OperatingIncome).TTM
$ttmInterest = ($results | Where-Object Line -eq InterestExpense).TTM
[pscustomobject]@{
    TTM_EBIT_Interest_Coverage = [decimal]::Round($ttmEBIT / $ttmInterest, 2)
    Year2025_EBIT_Interest_Coverage = [decimal]::Round($inputs.OperatingIncome[2] / $inputs.InterestExpense[2], 2)
    RevolverUnused = $revolver - $revolverLetters
    UnrestrictedCashAndUnusedRevolver = $unrestrictedCashAndShortTerm + $revolver - $revolverLetters
    GrossAwardSensitivitySharesMillions = $shareCount + $unvestedRSUs + $options
} | Format-List
