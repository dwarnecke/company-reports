# Filing inputs in USD thousands, except where the name specifies another unit.
# Annual inputs: Reddit 2025 Form 10-K, and 2024 Form 10-K for FY 2022.
# Interim inputs: Reddit Q3 2026 Form 10-Q, 9M columns and Q3 data.
$ErrorActionPreference = 'Stop'
$periods = [ordered]@{
    'FY 2025' = [decimal[]]@(2202506, 2062480, 140026, 194216, 441984, 529721, 15948, 6706, 343180, 783145, 690875, 0, -241356, -37082, 18166, 90691, -7224, 86706, -1031, 1785554, 416952, 503863, 279298, 104028)
    'FY 2024' = [decimal[]]@(1300205, 1185456, 114749, 123595, -560568, -484276, 15643, 6248, 801646, 935152, 222068, 17137, -104280, -19485, -570, 59264, -2397, 75361, -931, 1063556, 236649, 350579, 451447, 294573)
    'FY 2023' = [decimal[]]@(804029, 788782, 15247, 111011, -140161, -90824, 13702, 9724, 47598, 438346, -75114, 0, -53318, 3878, 12470, 12737, -5758, 53138, 3801, 651378, 152651, 230175, 164658, 4320)
    '9M 2026' = [decimal[]]@(2363273, 2233291, 129982, 202362, 676214, 740093, 12728, 3453, 300594, 702053, 937926, 0, -139278, -26020, 44964, 14611, -4388, 75398, 11519, 1882595, 480678, 556760, 225884, 44991)
    '9M 2025' = [decimal[]]@(1476899, 1372757, 104142, 135498, 210156, 278118, 11797, 3542, 258002, 584260, 424068, 0, -138754, -23424, 26940, 33963, -5407, 63716, -4246, 1202270, 274629, 340011, 206974, 80495)
    'FY 2022' = [decimal[]]@(666701, 652562, 14139, 104799, -172162, -158550, 8000, 6233, 55310, 365164, -94021, 42196, -30230, -1911, 10905, 21481, -10325, 14234, 622)
}
$lineNames = @('Revenue', 'Advertising', 'Other revenue', 'Cost of revenue', 'Operating income', 'Net income', 'D&A', 'PP&E capex', 'SBC', 'Expensed R&D', 'Operating cash flow', 'Cash paid for acquisitions net', 'AR cash effect', 'Prepaids and other assets cash effect', 'AP cash effect', 'Accruals and other liabilities cash effect', 'Operating lease cash-flow adjustment', 'Other income net', 'Income tax expense (benefit)', 'US billings revenue', 'Rest of world billings revenue', 'Sales and marketing', 'General and administrative', 'Tax remitted on RSU net settlement')
$ipoCatchUpSbcUsdK = [decimal]534700
$fy2023RestructuringUsdK = [decimal]8098
$fy2025NetInterestUsdK = [decimal]86722
$nineMonths2026NetInterestUsdK = [decimal]75726
$nineMonths2025NetInterestUsdK = [decimal]63775
$fy2025SbcAndRelatedTaxesUsdK = [decimal]387141
$fy2024SbcAndRelatedTaxesUsdK = [decimal]842932
$nineMonths2026SbcAndRelatedTaxesUsdK = [decimal]322103
$nineMonths2025SbcAndRelatedTaxesUsdK = [decimal]296074
$cashUsdK = [decimal]1357583
$marketableSecuritiesUsdK = [decimal]1675849
$currentLeaseUsdK = [decimal]8364
$noncurrentLeaseUsdK = [decimal]23045
$octClassA = [decimal]146942127
$octClassB = [decimal]46151604
$septClassA = [decimal]146964730
$septClassB = [decimal]46151604
$dec2025ClassA = [decimal]139218373
$dec2025ClassB = [decimal]51673735
$septOptions = [decimal]9611808
$septOptionWeightedStrikeUsd = [decimal]41.73
$septUnissuedRsus = [decimal]3564764
$priceProxyUsd = [decimal]95.66  # ChartExchange, Nov 30, 2026 end-of-session observation.
$otherQuoteUsd = [decimal]95.36  # StockScan, same date, shown for dilution sensitivity.
$q3RevenueUsdK = [decimal]894957
$q3CostRevenueUsdK = [decimal]75787
$q3OperatingIncomeUsdK = [decimal]261586
$q3AdRevenueUsdK = [decimal]846996
$q3DailyUsersMn = [decimal]130.3
$q3WeeklyUsersMn = [decimal]515.2
$q3UsDailyUsersMn = [decimal]50.7
$q3UsArpuUsd = [decimal]13.82
$q3InternationalArpuUsd = [decimal]2.43
$ukFineGbpMn = [decimal]14.47
$usdPerGbp = [decimal]1.3071  # AIB Treasury, Nov 30, 2026 morning spot.
$awsContractUsdMn = [decimal]880
$googleContractUsdMn = [decimal]580
$cloudContractYears = [decimal]3

# Sanity-check both the trailing-period bridge and the working-capital sign.
if (([decimal]100 + [decimal]90 - [decimal]75) -ne [decimal]115 -or -(-[decimal]10 + [decimal]4) -ne [decimal]6) {
    throw 'Known trailing-period or working-capital calculation failed.'
}

$ttm = for ($index = 0; $index -lt $lineNames.Count; $index++) {
    $periods['FY 2025'][$index] + $periods['9M 2026'][$index] - $periods['9M 2025'][$index]
}
$periods['TTM Sep 2026'] = [decimal[]]$ttm
$usdThousandsPerMillion = [decimal]1000
$results = foreach ($periodName in 'TTM Sep 2026', 'FY 2025', 'FY 2024', 'FY 2023', '9M 2026', '9M 2025', 'FY 2022') {
    $period = $periods[$periodName]
    $row = [ordered]@{Period = $periodName}
    for ($index = 0; $index -lt $period.Count; $index++) {
        $row[$lineNames[$index]] = $period[$index] / $usdThousandsPerMillion
    }
    if ($period[1] + $period[2] -ne $period[0]) { throw "Revenue does not tie in $periodName." }
    $workingCapitalInvestment = -($period[12] + $period[13] + $period[14] + $period[15])
    $row['Working capital investment excluding leases'] = $workingCapitalInvestment / $usdThousandsPerMillion
    $row['Total CFO asset/liability cash effect including lease line'] = (-$workingCapitalInvestment + $period[16]) / $usdThousandsPerMillion
    $row['Gross profit'] = ($period[0] - $period[3]) / $usdThousandsPerMillion
    $row['Gross margin percent'] = [decimal]100 * ($period[0] - $period[3]) / $period[0]
    $row['Operating margin percent'] = [decimal]100 * $period[4] / $period[0]
    $row['Ad share of revenue percent'] = [decimal]100 * $period[1] / $period[0]
    $row['SBC as percent of revenue'] = [decimal]100 * $period[8] / $period[0]
    if ($period.Count -eq $lineNames.Count) {
        $row['US customer billing share percent'] = [decimal]100 * $period[19] / $period[0]
    }
    $row['Company-defined FCF'] = ($period[10] - $period[7]) / $usdThousandsPerMillion
    $row['FCF less reported SBC, illustrative'] = ($period[10] - $period[7] - $period[8]) / $usdThousandsPerMillion
    [pscustomobject]$row
}

'Financial baseline and bridge (USD millions, except percentages):'
$results | Format-List

$octBasicShares = $octClassA + $octClassB
$optionIncrement = $septOptions * (1 - $septOptionWeightedStrikeUsd / $priceProxyUsd)
$otherOptionIncrement = $septOptions * (1 - $septOptionWeightedStrikeUsd / $otherQuoteUsd)
[pscustomobject][ordered]@{
    'FY 2024 operating income excluding documented IPO catch-up SBC, USD mn' = ($periods['FY 2024'][4] + $ipoCatchUpSbcUsdK) / $usdThousandsPerMillion
    'FY 2024 SBC excluding documented IPO catch-up, USD mn' = ($periods['FY 2024'][8] - $ipoCatchUpSbcUsdK) / $usdThousandsPerMillion
    'FY 2024 SBC-related taxes, USD mn' = ($fy2024SbcAndRelatedTaxesUsdK - $periods['FY 2024'][8]) / $usdThousandsPerMillion
    'FY 2023 operating income excluding restructuring, USD mn' = ($periods['FY 2023'][4] + $fy2023RestructuringUsdK) / $usdThousandsPerMillion
    'TTM net interest income, USD mn' = ($fy2025NetInterestUsdK + $nineMonths2026NetInterestUsdK - $nineMonths2025NetInterestUsdK) / $usdThousandsPerMillion
    'TTM SBC and related taxes, USD mn' = ($fy2025SbcAndRelatedTaxesUsdK + $nineMonths2026SbcAndRelatedTaxesUsdK - $nineMonths2025SbcAndRelatedTaxesUsdK) / $usdThousandsPerMillion
    'TTM effective book tax rate percent' = [decimal]100 * $ttm[18] / ($ttm[4] + $ttm[17])
    'Sept 2026 cash and marketable securities, USD mn' = ($cashUsdK + $marketableSecuritiesUsdK) / $usdThousandsPerMillion
    'Sept 2026 lease carrying liability, USD mn' = ($currentLeaseUsdK + $noncurrentLeaseUsdK) / $usdThousandsPerMillion
    'Dec 2025 basic shares' = $dec2025ClassA + $dec2025ClassB
    'Sept 2026 basic shares' = $septClassA + $septClassB
    'Oct 28 basic shares' = $octBasicShares
    'Option incremental shares at weighted strike proxy' = $optionIncrement
    'Current diluted equity count estimate' = $octBasicShares + $optionIncrement + $septUnissuedRsus
    'Current diluted equity count sensitivity at alternative quote' = $octBasicShares + $otherOptionIncrement + $septUnissuedRsus
    'Sept gross count with all options and RSUs, before exercise proceeds' = $septClassA + $septClassB + $septOptions + $septUnissuedRsus
    'Gross count with all options and RSUs, before exercise proceeds' = $octBasicShares + $septOptions + $septUnissuedRsus
    'Q3 2026 gross profit per global DAUq, USD' = ($q3RevenueUsdK - $q3CostRevenueUsdK) / $usdThousandsPerMillion / $q3DailyUsersMn
    'Q3 2026 cost of revenue per global DAUq, USD' = $q3CostRevenueUsdK / $usdThousandsPerMillion / $q3DailyUsersMn
    'Q3 2026 operating income per global DAUq, USD' = $q3OperatingIncomeUsdK / $usdThousandsPerMillion / $q3DailyUsersMn
    'Q3 2026 ad revenue per global DAUq, USD' = $q3AdRevenueUsdK / $usdThousandsPerMillion / $q3DailyUsersMn
    'Q3 2026 global DAUq/WAUq percent' = [decimal]100 * $q3DailyUsersMn / $q3WeeklyUsersMn
    'Q3 2026 US share of global daily audience percent' = [decimal]100 * $q3UsDailyUsersMn / $q3DailyUsersMn
    'Q3 2026 US to international quarterly ARPU multiple' = $q3UsArpuUsd / $q3InternationalArpuUsd
    'UK ICO fine translated at valuation-date spot, USD mn' = $ukFineGbpMn * $usdPerGbp
    'Combined gross cloud commitments, USD mn' = $awsContractUsdMn + $googleContractUsdMn
    'Combined commitments divided by contract length, USD mn per year' = ($awsContractUsdMn + $googleContractUsdMn) / $cloudContractYears
} | Format-List
