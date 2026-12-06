# Amazon research-stage baseline calculations.
# Units: USD millions except shares (millions), percentages, and per-share amounts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known calculation check required by the run policy.
[decimal]$knownCheck = ([decimal]2 + [decimal]3) * [decimal]4
if ($knownCheck -ne [decimal]20) {
    throw "Decimal arithmetic check failed."
}

# Annual reported inputs from Amazon's 2025 Form 10-K.
$fy = [ordered]@{
    '2023' = [ordered]@{
        Revenue = [decimal]574785; OperatingIncome = [decimal]36852; NetIncome = [decimal]30425
        DandA = [decimal]48663; GrossCapex = [decimal]52729; AssetSaleProceedsAndIncentives = [decimal]4596
        InventoryCashFlow = [decimal]1449; ReceivablesCashFlow = [decimal]-8348; PayablesCashFlow = [decimal]5473
        AccruedCashFlow = [decimal]-2428; UnearnedRevenueCashFlow = [decimal]4578
        SBC = [decimal]24023; OtherReinvestment = [decimal]5839
    }
    '2024' = [ordered]@{
        Revenue = [decimal]637959; OperatingIncome = [decimal]68593; NetIncome = [decimal]59248
        DandA = [decimal]52795; GrossCapex = [decimal]82999; AssetSaleProceedsAndIncentives = [decimal]5341
        InventoryCashFlow = [decimal]-1884; ReceivablesCashFlow = [decimal]-3249; PayablesCashFlow = [decimal]2972
        AccruedCashFlow = [decimal]-2904; UnearnedRevenueCashFlow = [decimal]4007
        SBC = [decimal]22011; OtherReinvestment = [decimal]7082
    }
    '2025' = [ordered]@{
        Revenue = [decimal]716924; OperatingIncome = [decimal]79975; NetIncome = [decimal]77670
        DandA = [decimal]65756; GrossCapex = [decimal]131819; AssetSaleProceedsAndIncentives = [decimal]3499
        InventoryCashFlow = [decimal]-3002; ReceivablesCashFlow = [decimal]-7333; PayablesCashFlow = [decimal]11231
        AccruedCashFlow = [decimal]-5019; UnearnedRevenueCashFlow = [decimal]-214
        SBC = [decimal]19467; OtherReinvestment = [decimal]3841
    }
}

# Nine-month inputs used to derive TTM where the 10-Q did not report TTM directly.
$nineMonths2025 = [ordered]@{
    Revenue = [decimal]503538; OperatingIncome = [decimal]54998; NetIncome = [decimal]56478
    OtherIncome = [decimal]14052; PretaxIncome = [decimal]70706; TaxProvision = [decimal]14141
    EquityMethodAfterTax = [decimal]-87
}
$nineMonths2026 = [ordered]@{
    Revenue = [decimal]584069; OperatingIncome = [decimal]79389; NetIncome = [decimal]113587
    OtherIncome = [decimal]68359; PretaxIncome = [decimal]147560; TaxProvision = [decimal]33939
    EquityMethodAfterTax = [decimal]-34
}
$fy2025Normalization = [ordered]@{
    OtherIncome = [decimal]15229; PretaxIncome = [decimal]97311; TaxProvision = [decimal]19087
    EquityMethodAfterTax = [decimal]-554
    Q4OperatingOneOffs = [decimal]2400
}

# The September 2026 10-Q directly reports these TTM cash-flow amounts.
$ttmDirect = [ordered]@{
    DandA = [decimal]79353; GrossCapex = [decimal]215192; AssetSaleProceedsAndIncentives = [decimal]4535
    InventoryCashFlow = [decimal]-1611; ReceivablesCashFlow = [decimal]-21559; PayablesCashFlow = [decimal]13272
    AccruedCashFlow = [decimal]-7918; UnearnedRevenueCashFlow = [decimal]3164
    SBC = [decimal]19873; OtherReinvestment = [decimal]65156
}

# Segment inputs: annual 2024/2025 and nine months 2025/2026.
$segments = [ordered]@{
    'North America' = [ordered]@{ FY2024Revenue=[decimal]387497; FY2025Revenue=[decimal]426305; FY2025OI=[decimal]29619; NineM2025Revenue=[decimal]299222; NineM2026Revenue=[decimal]333172; NineM2025OI=[decimal]18147; NineM2026OI=[decimal]26113 }
    'International' = [ordered]@{ FY2024Revenue=[decimal]142906; FY2025Revenue=[decimal]161894; FY2025OI=[decimal]4750; NineM2025Revenue=[decimal]111170; NineM2026Revenue=[decimal]125094; NineM2025OI=[decimal]3710; NineM2026OI=[decimal]4721 }
    'AWS' = [ordered]@{ FY2024Revenue=[decimal]107556; FY2025Revenue=[decimal]128725; FY2025OI=[decimal]45606; NineM2025Revenue=[decimal]93146; NineM2026Revenue=[decimal]125803; NineM2025OI=[decimal]33141; NineM2026OI=[decimal]48555 }
}

# Product/service group inputs for TTM revenue derivation.
$groups = [ordered]@{
    'Online stores' = [ordered]@{ FY2025=[decimal]269287; NineM2025=[decimal]186299; NineM2026=[decimal]203156 }
    'Physical stores' = [ordered]@{ FY2025=[decimal]22561; NineM2025=[decimal]16706; NineM2026=[decimal]17289 }
    'Third-party seller services' = [ordered]@{ FY2025=[decimal]172162; NineM2025=[decimal]119346; NineM2026=[decimal]134850 }
    'Advertising services' = [ordered]@{ FY2025=[decimal]68635; NineM2025=[decimal]47318; NineM2026=[decimal]56689 }
    'Subscription services' = [ordered]@{ FY2025=[decimal]49619; NineM2025=[decimal]36497; NineM2026=[decimal]41163 }
    'AWS' = [ordered]@{ FY2025=[decimal]128725; NineM2025=[decimal]93146; NineM2026=[decimal]125803 }
    'Other' = [ordered]@{ FY2025=[decimal]5935; NineM2025=[decimal]4226; NineM2026=[decimal]5119 }
}

# Share-count inputs.
[decimal]$basicSharesAtOctober21_2026 = 10813.138306
[decimal]$q3DilutiveAwardsTreasuryStockMethod = 132
[decimal]$q3WeightedAverageDilutedShares = 10929
[decimal]$allOutstandingSharesAndAwardsAtSeptember30_2026 = 11000

# September 30, 2026 liquidity and debt-like inputs.
[decimal]$cashAndMarketableSecurities = 114226
[decimal]$faceValueLongTermDebtIncludingCurrent = 180887
[decimal]$financeLeasePresentValue = 14495
[decimal]$operatingLeasePresentValue = 100288
[decimal]$financingObligationsExcludingInterest = 9726

function Get-WorkingCapitalInvestment([System.Collections.IDictionary]$period) {
    # Cash-flow statement signs are cash contributions. Investment is the negative of
    # inventory + receivables + payables + accrued liabilities + unearned revenue.
    return -(
        $period.InventoryCashFlow + $period.ReceivablesCashFlow + $period.PayablesCashFlow +
        $period.AccruedCashFlow + $period.UnearnedRevenueCashFlow
    )
}

function Get-Ttm([decimal]$fullYear, [decimal]$nineMonthPrior, [decimal]$nineMonthCurrent) {
    return $fullYear - $nineMonthPrior + $nineMonthCurrent
}

$baselineRows = foreach ($year in $fy.Keys) {
    $p = $fy[$year]
    [pscustomobject]@{
        Period = $year
        Revenue = $p.Revenue
        OperatingIncome = $p.OperatingIncome
        NetIncome = $p.NetIncome
        DandA = $p.DandA
        GrossCapex = $p.GrossCapex
        NetCashCapex = $p.GrossCapex - $p.AssetSaleProceedsAndIncentives
        WorkingCapitalInvestment = Get-WorkingCapitalInvestment $p
        SBC = $p.SBC
        OtherReinvestment = $p.OtherReinvestment
    }
}

$ttm = [ordered]@{
    Revenue = Get-Ttm $fy['2025'].Revenue $nineMonths2025.Revenue $nineMonths2026.Revenue
    OperatingIncome = Get-Ttm $fy['2025'].OperatingIncome $nineMonths2025.OperatingIncome $nineMonths2026.OperatingIncome
    NetIncome = Get-Ttm $fy['2025'].NetIncome $nineMonths2025.NetIncome $nineMonths2026.NetIncome
    DandA = $ttmDirect.DandA
    GrossCapex = $ttmDirect.GrossCapex
    NetCashCapex = $ttmDirect.GrossCapex - $ttmDirect.AssetSaleProceedsAndIncentives
    WorkingCapitalInvestment = Get-WorkingCapitalInvestment $ttmDirect
    SBC = $ttmDirect.SBC
    OtherReinvestment = $ttmDirect.OtherReinvestment
}

[decimal]$ttmOtherIncome = Get-Ttm $fy2025Normalization.OtherIncome $nineMonths2025.OtherIncome $nineMonths2026.OtherIncome
[decimal]$ttmPretaxIncome = Get-Ttm $fy2025Normalization.PretaxIncome $nineMonths2025.PretaxIncome $nineMonths2026.PretaxIncome
[decimal]$ttmTaxProvision = Get-Ttm $fy2025Normalization.TaxProvision $nineMonths2025.TaxProvision $nineMonths2026.TaxProvision
[decimal]$ttmEquityMethodAfterTax = Get-Ttm $fy2025Normalization.EquityMethodAfterTax $nineMonths2025.EquityMethodAfterTax $nineMonths2026.EquityMethodAfterTax
[decimal]$ttmEffectiveTaxRate = $ttmTaxProvision / $ttmPretaxIncome
[decimal]$normalizedTtmOperatingIncome = $ttm.OperatingIncome + $fy2025Normalization.Q4OperatingOneOffs
[decimal]$normalizedTtmPretaxIncome = $ttmPretaxIncome - $ttmOtherIncome + $fy2025Normalization.Q4OperatingOneOffs
[decimal]$normalizedTtmNetIncome = ($normalizedTtmPretaxIncome * ([decimal]1 - $ttmEffectiveTaxRate)) + $ttmEquityMethodAfterTax
[decimal]$currentDilutedShareProxy = $basicSharesAtOctober21_2026 + $q3DilutiveAwardsTreasuryStockMethod
[decimal]$netFinancialDebtLike = $faceValueLongTermDebtIncludingCurrent + $financeLeasePresentValue + $financingObligationsExcludingInterest - $cashAndMarketableSecurities
[decimal]$netDebtLikeIncludingOperatingLeases = $netFinancialDebtLike + $operatingLeasePresentValue

Write-Output "Known decimal check: $knownCheck"
Write-Output ""
Write-Output "Reported baseline (USD millions):"
$baselineRows | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "TTM to September 30, 2026 (USD millions):"
[pscustomobject]$ttm | Format-List | Out-String | Write-Output

Write-Output "Normalization (USD millions except rate):"
[pscustomobject][ordered]@{
    TTMOtherIncomeRemoved = $ttmOtherIncome
    TTMReportedPretaxIncome = $ttmPretaxIncome
    TTMTaxProvision = $ttmTaxProvision
    TTMEffectiveTaxRate = [decimal]::Round($ttmEffectiveTaxRate, 6)
    Q4_2025OperatingOneOffsAddedBack = $fy2025Normalization.Q4OperatingOneOffs
    NormalizedTTMOperatingIncome = $normalizedTtmOperatingIncome
    NormalizedTTMNetIncome = [decimal]::Round($normalizedTtmNetIncome, 0)
} | Format-List | Out-String | Write-Output

Write-Output "Liquidity and debt-like position at September 30, 2026 (USD millions):"
[pscustomobject][ordered]@{
    CashAndMarketableSecurities = $cashAndMarketableSecurities
    FaceValueLongTermDebtIncludingCurrent = $faceValueLongTermDebtIncludingCurrent
    FinanceLeasePresentValue = $financeLeasePresentValue
    FinancingObligationsExcludingInterest = $financingObligationsExcludingInterest
    NetFinancialDebtLikeBeforeNonMarketableInvestments = $netFinancialDebtLike
    OperatingLeasePresentValue = $operatingLeasePresentValue
    NetDebtLikeIncludingOperatingLeases = $netDebtLikeIncludingOperatingLeases
} | Format-List | Out-String | Write-Output

Write-Output "Segments (USD millions):"
$segmentRows = foreach ($name in $segments.Keys) {
    $s = $segments[$name]
    [decimal]$ttmRevenue = Get-Ttm $s.FY2025Revenue $s.NineM2025Revenue $s.NineM2026Revenue
    [decimal]$ttmOI = Get-Ttm $s.FY2025OI $s.NineM2025OI $s.NineM2026OI
    [pscustomobject]@{
        Segment = $name
        FY2024Revenue = $s.FY2024Revenue
        FY2025Revenue = $s.FY2025Revenue
        FY2025OI = $s.FY2025OI
        FY2025MarginPct = [decimal]::Round([decimal]100 * $s.FY2025OI / $s.FY2025Revenue, 2)
        TTMRevenue = $ttmRevenue
        TTMOI = $ttmOI
        TTMMarginPct = [decimal]::Round([decimal]100 * $ttmOI / $ttmRevenue, 2)
    }
}
$segmentRows | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "TTM revenue by product/service group (USD millions):"
$groupRows = foreach ($name in $groups.Keys) {
    $g = $groups[$name]
    [pscustomobject]@{
        Group = $name
        TTMRevenue = Get-Ttm $g.FY2025 $g.NineM2025 $g.NineM2026
        NineMonthGrowthPct = [decimal]::Round([decimal]100 * ($g.NineM2026 / $g.NineM2025 - [decimal]1), 2)
    }
}
$groupRows | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "Share counts (millions):"
[pscustomobject][ordered]@{
    BasicSharesAtOctober21_2026 = $basicSharesAtOctober21_2026
    LatestQuarterTreasuryStockDilutiveEffect = $q3DilutiveAwardsTreasuryStockMethod
    CurrentDilutedShareProxy = $currentDilutedShareProxy
    Q3WeightedAverageDilutedShares = $q3WeightedAverageDilutedShares
    AllOutstandingSharesAndAwards = $allOutstandingSharesAndAwardsAtSeptember30_2026
} | Format-List | Out-String | Write-Output
