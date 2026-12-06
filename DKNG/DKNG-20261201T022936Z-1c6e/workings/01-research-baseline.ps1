$ErrorActionPreference = 'Stop'

# DraftKings FY2025 Form 10-K, consolidated operations, cash flows, and Notes 11 and 13.
# DraftKings Q3 2026 Form 10-Q, consolidated operations, cash flows, and Note 10.
# Columns: FY2025, FY2024, FY2023, 9M2026, 9M2025. All amounts in USD thousands.
$inputs = [ordered]@{
    Revenue                     = 6054525, 4767699, 3665393, 4418374, 4065332
    CostOfRevenue               = 3556947, 2950561, 2292175, 2741178, 2482441
    SalesAndMarketing           = 1379880, 1264920, 1200718, 1329934, 937237
    ProductAndTechnology        = 459912, 397114, 355156, 388217, 326357
    GeneralAndAdministrative    = 673603, 764103, 606569, 514501, 486874
    EBIT                        = -15817, -608999, -789225, -555456, -167577
    NetIncome                   = 3710, -507285, -802142, -515260, -132716
    DepreciationAndAmortization = 275488, 270854, 201920, 229383, 201486
    StockCompExpense            = 339311, 381367, 398463, 233794, 236020
    GamingTaxes                 = 2110590, 1658114, 1235272, 1609036, 1440781
    AdjustedEBITDA              = 619987, 181307, -151035, -34449, 276785
    OperatingCashFlow           = 662855, 417767, -1751, 63026, 342382
    CashInterestPaid            = 27881, 0, 0, 29602, 18630
    CashPropertyPurchases       = 15352, 10176, 20902, 55431, 11396
    CashSoftware                = 131154, 95698, 80378, 113460, 93432
    CashLicenses                = 7956, 14983, 12105, 2068, 4343
    CashAcquisitionsNet         = 16381, 441487, 0, 0, 0
    EquityIssuedForAcquisitions = 28708, 376702, 0, 0, 0
    AccountsReceivableCF        = -57695, -10116, 3558, 13797, -17673
    PrepaidsCF                  = -16423, -26266, 2451, -18092, -25097
    PayablesAndAccrualsCF       = 132182, -18200, 103593, 127675, 54988
    UserLiabilitiesCF           = -44452, 110678, 165725, 42729, 42899
    # 2026 filing combines prior-period user receivables into prepaids in the interim comparative.
    # Zeros in interim columns mean no separate reported line, rather than no movement.
    SeparatelyReportedUserReceivablesCF = 60688, 248320, -141687, 0, 0
    OtherAssetAndLiabilityCF    = 23048, 30665, 1242, 18871, 21544
    ProgramRepurchases          = 571528, 48067, 0, 154218, 313953
    RSUWithholdingRepurchases   = 257759, 102897, 80049, 62432, 133480
}

# Original Q3 2025 Form 10-Q, cash-flow statement, before the presentation was regrouped.
$original9M2025Prepaid = [decimal]-31722
$original9M2025UserReceivables = [decimal]6625
# FY2025 Form 10-K Note 11 is rounded; interim amounts are from Q3 2026 cash-flow disclosures.
$capitalizedSBC2025 = [decimal]23500
$capitalizedSBC9M2025 = [decimal]17466
$capitalizedSBC9M2026 = [decimal]19173

# Known arithmetic check before calculating the baseline.
$knownPresentValue = [decimal]105 / ([decimal]1 + [decimal]0.05)
if ($knownPresentValue -ne [decimal]100) { throw 'Known arithmetic check failed.' }
if ($original9M2025Prepaid + $original9M2025UserReceivables -ne $inputs.PrepaidsCF[4]) {
    throw 'Prepaid cash-flow presentation does not reconcile.'
}

$periods = 'FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025', 'Q4FY2025', 'TTMSep2026'
$rows = for ($period = 0; $period -lt $periods.Count; $period++) {
    $row = [ordered]@{ Period = $periods[$period] }
    foreach ($name in $inputs.Keys) {
        $values = $inputs[$name]
        $row[$name] = switch ($period) {
            5 { [decimal]$values[0] - [decimal]$values[4] }
            6 { [decimal]$values[0] - [decimal]$values[4] + [decimal]$values[3] }
            default { [decimal]$values[$period] }
        }
    }

    $row.GrossProfit = $row.Revenue - $row.CostOfRevenue
    if ($row.GrossProfit - $row.SalesAndMarketing - $row.ProductAndTechnology - $row.GeneralAndAdministrative -ne $row.EBIT) {
        throw "Operating income does not reconcile for $($row.Period)."
    }
    $row.CorporateWorkingCapitalInvestment = -($row.AccountsReceivableCF + $row.PrepaidsCF + $row.PayablesAndAccrualsCF)
    $row.AllOperatingBalanceInvestment = $row.CorporateWorkingCapitalInvestment - $row.UserLiabilitiesCF - $row.SeparatelyReportedUserReceivablesCF - $row.OtherAssetAndLiabilityCF
    $row.CashCapexIncludingSoftware = $row.CashPropertyPurchases + $row.CashSoftware
    $row.CashReinvestmentBeforeMAndA = $row.CashCapexIncludingSoftware + $row.CashLicenses
    $row.CFOAfterCashReinvestment = $row.OperatingCashFlow - $row.CashReinvestmentBeforeMAndA
    $row.GrossMarginPct = [decimal]100 * $row.GrossProfit / $row.Revenue
    $row.GamingTaxesPctOfRevenue = [decimal]100 * $row.GamingTaxes / $row.Revenue
    $row.MarketingPctOfRevenue = [decimal]100 * $row.SalesAndMarketing / $row.Revenue
    $row.EBITMarginPct = [decimal]100 * $row.EBIT / $row.Revenue
    $row.EBITDAIncludingSBC = $row.EBIT + $row.DepreciationAndAmortization
    [pscustomobject]$row
}

"Known arithmetic check: $knownPresentValue"
'USD thousands except percentage rows. Negative investment denotes a cash release.'
foreach ($row in $rows) {
    $row | Format-List | Out-String -Width 160
}
$ttm = $rows[-1]
'TTM corporate WC using original, separately identified 9M2025 prepaids (USD thousands): {0}' -f ($ttm.CorporateWorkingCapitalInvestment - $original9M2025UserReceivables)
'Approximate TTM stock-based compensation capitalized to software (USD thousands): {0}' -f ($capitalizedSBC2025 - $capitalizedSBC9M2025 + $capitalizedSBC9M2026)
'TTM EBIT/cash interest: {0:N2}x' -f ($ttm.EBIT / $ttm.CashInterestPaid)
'TTM EBIT plus D&A/cash interest: {0:N2}x' -f ($ttm.EBITDAIncludingSBC / $ttm.CashInterestPaid)
'TTM issuer adjusted EBITDA/cash interest: {0:N2}x' -f ($ttm.AdjustedEBITDA / $ttm.CashInterestPaid)
