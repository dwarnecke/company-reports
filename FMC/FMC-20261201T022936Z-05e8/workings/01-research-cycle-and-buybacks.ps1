# USD millions except share counts and per-share prices.
# Columns: FY2022, FY2021. Source: FMC FY2023 Form 10-K, Item 8 pp. 49, 52-53.
$historicalInputs = [ordered]@{
    Revenue                        = [decimal[]] @(5802.3, 5045.2)
    OperatingIncome                = [decimal[]] @(1144.3, 1034.5)
    NetIncome                      = [decimal[]] @(741.5, 737.1)
    NetIncomeAttributable          = [decimal[]] @(736.5, 739.6)
    DepreciationAmortization       = [decimal[]] @(169.4, 170.9)
    CapexOutflow                   = [decimal[]] @(142.3, 100.1)
    ShareBasedCompensation         = [decimal[]] @(24.2, 17.8)
    NetAcquisitionsOutflow         = [decimal[]] @(198.2, 5.2)
    SeparateErpInvestmentOutflow   = [decimal[]] @(0, 12.7)
    ExpensedResearchDevelopment    = [decimal[]] @(314.2, 304.7)
    ContinuingOperatingCashFlow    = [decimal[]] @(660.0, 898.6)
    DiscontinuedOperatingCashFlow  = [decimal[]] @(-77.6, -78.5)
}
$workingCapitalCashEffects = [ordered]@{
    TradeReceivables = [decimal[]] @(-443.9, -241.1)
    VendorFinancing  = [decimal[]] @(-64.2, 65.6)
    CustomerAdvances = [decimal[]] @(52.1, 283.6)
    CustomerRebates  = [decimal[]] @(69.6, 108.7)
    Inventories      = [decimal[]] @(-182.3, -320.7)
    AccountsPayable  = [decimal[]] @(165.3, 144.4)
}

# FMC FY2023 Form 10-K, Item 5 and Item 8 equity and cash flow notes.
# The FY2022 count is confirmed in the FY2022 Form 10-K, Item 5.
$issuedShares = [decimal] 185983792
$treasuryShares = [decimal[]] @(60284313, 60872988, 61223032, 61142890, 61049736, 30425393)
$shareDates = @('2021-12-31','2022-12-31','2023-12-31','2024-12-31','2025-12-31','2026-09-30')
$buybackSpend = [decimal[]] @(400, 100, 75)
$buybackShares = [decimal[]] @(3954698, 875480, 651052)

function Get-BuybackPrice {
    param([decimal] $CashPaidInMillions, [decimal] $SharesRepurchased)
    $CashPaidInMillions * [decimal] 1000000 / $SharesRepurchased
}
if ((Get-BuybackPrice 1.25 50000) -ne [decimal] 25) {
    throw 'The known repurchase-price calculation failed.'
}

$historicalInputs['WorkingCapitalInvestment'] = [decimal[]] @(0, 0)
for ($period = 0; $period -lt 2; $period++) {
    foreach ($effects in $workingCapitalCashEffects.Values) {
        $historicalInputs.WorkingCapitalInvestment[$period] -= $effects[$period]
    }
}
$historicalInputs.GetEnumerator() | ForEach-Object {
    [pscustomobject] @{ Line = $_.Key; FY2022 = $_.Value[0]; FY2021 = $_.Value[1] }
} | Format-Table -AutoSize
$shareRows = for ($period = 0; $period -lt $shareDates.Count; $period++) {
    [pscustomobject] @{ Date = $shareDates[$period]; ActualShares = $issuedShares - $treasuryShares[$period] }
}
$shareRows | Format-Table -AutoSize
$buybackRows = for ($period = 0; $period -lt $buybackSpend.Count; $period++) {
    [pscustomobject] @{ Year = 2021 + $period; BuybackSpend = $buybackSpend[$period];
        BuybackShares = $buybackShares[$period];
        AveragePrice = Get-BuybackPrice $buybackSpend[$period] $buybackShares[$period] }
}
$buybackRows | Format-Table -AutoSize
