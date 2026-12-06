$ErrorActionPreference = 'Stop'

# Molina filings: FY 2025 Form 10-K, pp. 56, 59, 72, 75-76, 85;
# FY 2024 and FY 2022 Forms 10-K, consolidated income and cash flow statements;
# September 2026 Form 10-Q, pp. 3, 6, 9-10, 14-15, 28-29;
# June 2026 Form 10-Q, p. 28; FY 2023, FY 2025, and Q3 2026 earnings reconciliations.
# Income and cash flow entries are USD millions. Outlays are positive.
$periods = [ordered]@{
    FY2025 = @(45426, 43052, 39488, 781, 192, 117, 472, 195, 101, 47, 245, -535, 420, 0, 98, 91, 55, 1, 35)
    FY2024 = @(40650, 38627, 34428, 1707, 118, 410, 1179, 186, 100, 116, 344, 644, 452, 0, 675, 82, 66, 16, 36)
    FY2023 = @(34072, 32529, 28669, 1573, 109, 373, 1091, 171, 84, 115, 3, 1662, 394, 0, 427, 85, 7, 68, 38)
    FY2022 = @(31974, 30883, 27175, 1173, 110, 271, 792, 176, 91, 103, 134, 773, 143, 208, 284, 77, 49, 0, 78)
    FY2021 = @(27771, 26855, 23704, 1020, 120, 216, 659, 131, 77, 72, 129, 2119, 52, 0, 239, 49, $null, $null, $null)
    NineMonths2026 = @(32752, 30873, 28429, 334, 161, 61, 112, 117, 94, 85, 0, 629, 301, 93, 352, 29, 33, 21, 45)
    NineMonths2025 = @(34051, 32337, 29352, 943, 140, 171, 632, 151, 102, 27, 245, -237, 322, 0, 124, 73, 46, 1, 28)
}
$metricNames = @(
    'Revenue', 'PremiumRevenue', 'MedicalCosts', 'OperatingIncome', 'Interest', 'TaxExpense', 'NetIncome',
    'DepreciationAndAmortization', 'CapexIncludingSoftware', 'ShareBasedCompensation', 'NetCashAcquisitions',
    'OperatingCashFlow', 'InvestmentIncome', 'Impairment', 'FavorableClaimsDevelopment',
    'AcquiredIntangibleAmortization', 'AcquisitionExpenses', 'OtherAdjustments', 'TaxOnCompanyAdjustments'
)

# Cash flow signs as filed. First six rows are the working-capital definition.
$workingCapitalNames = @('Receivables', 'PrepaidAndOther', 'ClaimsPayable', 'DueGovernment', 'AccruedAndOther', 'DeferredRevenue', 'Taxes')
$workingCapitalCashFlows = [ordered]@{
    FY2025 = @(-145, 52, -132, -591, -221, -51, -201)
    FY2024 = @(-78, -57, -40, -453, 115, -367, -18)
    FY2023 = @(-778, -69, 580, 196, 328, 59, -2)
    FY2022 = @(-95, -124, 153, -428, 55, -11, 2)
    FY2021 = @(-415, -19, 471, 1046, 138, -5, 7)
    NineMonths2026 = @(174, 11, 101, -185, 88, 16, 92)
    NineMonths2025 = @(-118, -25, -157, -467, -195, -44, -76)
}

# Quarter endpoints in millions of members. Quarter money figures in USD millions.
$segmentInputs = @(
    @{ Name = 'Medicaid'; June26 = 4.418d; Sept26 = 4.372d; Premium26 = 8199; Margin26 = 577; June25 = 4.774d; Sept25 = 4.639d; Premium25 = 8015; Margin25 = 639 }
    @{ Name = 'Medicare'; June26 = 0.224d; Sept26 = 0.222d; Premium26 = 1616; Margin26 = 113; June25 = 0.267d; Sept25 = 0.266d; Premium25 = 1610; Margin25 = 103 }
    @{ Name = 'Marketplace'; June26 = 0.283d; Sept26 = 0.267d; Premium26 = 642; Margin26 = 48; June25 = 0.690d; Sept25 = 0.713d; Premium25 = 1197; Margin25 = 53 }
)
$fy2025SegmentRevenue = [decimal[]]@(32240, 6235, 4487, 177)
$fy2025SegmentExpense = [decimal[]]@(29588, 5760, 4064, 154)
$fy2025UnallocatedRevenue = [decimal]2287
$fy2025UnallocatedExpense = [decimal]5079
$nineMonthMedicaidPremium26 = [decimal]24175
$nineMonthMedicaidPremium25 = [decimal]24174
# California, New York, Texas, and Washington. FY 2025 10-K, pp. 7-8.
$fourLargestMedicaidStates = [decimal[]]@(4170, 3221, 5735, 4194)
$latestBasicShares = 52.2d
$quarterTreasuryStockDilution = 0.3d
$debtPrincipal = [decimal[]]@(800, 650, 850, 750, 750)
$debtIssuanceCosts = [decimal]29

function Get-TrailingAmount([decimal]$Annual, [decimal]$CurrentNineMonths, [decimal]$PriorNineMonths) {
    return $Annual + $CurrentNineMonths - $PriorNineMonths
}

if ((Get-TrailingAmount 120 100 90) -ne 130d -or (1d / 8d) -ne 0.125d) {
    throw 'Known calculation check failed.'
}
'Known calculation check passed.'

$metrics = [ordered]@{}
for ($i = 0; $i -lt $metricNames.Count; $i++) {
    $line = [ordered]@{ Metric = $metricNames[$i] }
    $line['TTM'] = Get-TrailingAmount $periods.FY2025[$i] $periods.NineMonths2026[$i] $periods.NineMonths2025[$i]
    foreach ($period in $periods.Keys) { $line[$period] = $periods[$period][$i] }
    $metrics[$metricNames[$i]] = $line
}
$metrics.Values | ForEach-Object { [pscustomobject]$_ } | Format-Table -AutoSize

'Operating working-capital components, with cash-flow signs:'
$workingCapitalComponents = for ($i = 0; $i -lt $workingCapitalNames.Count; $i++) {
    $line = [ordered]@{ Component = $workingCapitalNames[$i] }
    $line['TTM'] = Get-TrailingAmount $workingCapitalCashFlows.FY2025[$i] $workingCapitalCashFlows.NineMonths2026[$i] $workingCapitalCashFlows.NineMonths2025[$i]
    foreach ($period in $periods.Keys) { $line[$period] = $workingCapitalCashFlows[$period][$i] }
    [pscustomobject]$line
}
$workingCapitalComponents | Format-Table -AutoSize
$wcTable = foreach ($period in @('TTM') + @($periods.Keys)) {
    $values = $workingCapitalCashFlows[$period]
    if ($period -eq 'TTM') {
        $values = for ($i = 0; $i -lt $workingCapitalNames.Count; $i++) {
            Get-TrailingAmount $workingCapitalCashFlows.FY2025[$i] $workingCapitalCashFlows.NineMonths2026[$i] $workingCapitalCashFlows.NineMonths2025[$i]
        }
    }
    $workingCapitalInvestment = 0d
    for ($i = 0; $i -lt 6; $i++) { $workingCapitalInvestment -= [decimal]$values[$i] }
    [pscustomobject]@{
        Period = $period
        OperatingWorkingCapitalInvestment = $workingCapitalInvestment
        CashTaxesTimingContribution = $values[6]
        MedicalCareRatioPct = [decimal]100 * [decimal]$metrics.MedicalCosts[$period] / [decimal]$metrics.PremiumRevenue[$period]
    }
}
$wcTable | Format-Table -AutoSize

$unitEconomics = foreach ($segment in $segmentInputs) {
    foreach ($year in '25', '26') {
        $memberMonths = ([decimal]$segment["June$year"] + [decimal]$segment["Sept$year"]) * 3d / 2d
        $premium = [decimal]$segment["Premium$year"]
        $margin = [decimal]$segment["Margin$year"]
        [pscustomobject]@{
            Segment = $segment.Name
            Quarter = "Q3 20$year"
            MemberMonthsMillions = $memberMonths
            PremiumPerMemberMonth = [decimal]::Round($premium / $memberMonths, 0)
            MedicalCostPerMemberMonth = [decimal]::Round(($premium - $margin) / $memberMonths, 0)
            MedicalMarginPerMemberMonth = [decimal]::Round($margin / $memberMonths, 0)
        }
    }
}
$unitEconomics | Format-Table -AutoSize

$totalSegmentContribution = 0d
for ($i = 0; $i -lt $fy2025SegmentRevenue.Count; $i++) {
    $totalSegmentContribution += $fy2025SegmentRevenue[$i] - $fy2025SegmentExpense[$i]
}
$unallocatedContribution = $fy2025UnallocatedRevenue - $fy2025UnallocatedExpense
$netCompanyTTMAdjustments = [decimal]$metrics.AcquiredIntangibleAmortization.TTM + [decimal]$metrics.AcquisitionExpenses.TTM + [decimal]$metrics.Impairment.TTM + [decimal]$metrics.OtherAdjustments.TTM - [decimal]$metrics.TaxOnCompanyAdjustments.TTM
$medicaidTTMPremium = Get-TrailingAmount $fy2025SegmentRevenue[0] $nineMonthMedicaidPremium26 $nineMonthMedicaidPremium25
$principal = 0d
foreach ($amount in $debtPrincipal) { $principal += $amount }
$concentratedMedicaidPremium = 0d
foreach ($amount in $fourLargestMedicaidStates) { $concentratedMedicaidPremium += $amount }

if (($totalSegmentContribution + $unallocatedContribution) -ne [decimal]$metrics.OperatingIncome.FY2025 -or
    ([decimal]$metrics.OperatingIncome.TTM - [decimal]$metrics.Interest.TTM - [decimal]$metrics.TaxExpense.TTM) -ne [decimal]$metrics.NetIncome.TTM) {
    throw 'Income statement reconciliation failed.'
}

[pscustomobject]@{
    FY2025SegmentContribution = $totalSegmentContribution
    FY2025UnallocatedRevenue = $fy2025UnallocatedRevenue
    FY2025UnallocatedExpense = $fy2025UnallocatedExpense
    FY2025UnallocatedNetContribution = $unallocatedContribution
    FY2025MedicaidPremiumSharePct = 100d * $fy2025SegmentRevenue[0] / [decimal]$metrics.PremiumRevenue.FY2025
    FY2025FourStateMedicaidPremium = $concentratedMedicaidPremium
    FY2025FourStateShareOfMedicaidPremiumPct = 100d * $concentratedMedicaidPremium / $fy2025SegmentRevenue[0]
    FY2025Q4OperatingIncome = [decimal]$metrics.OperatingIncome.FY2025 - [decimal]$metrics.OperatingIncome.NineMonths2025
    FY2025Q4NetIncome = [decimal]$metrics.NetIncome.FY2025 - [decimal]$metrics.NetIncome.NineMonths2025
    FY2025Q4MedicalCareRatioPct = 100d * ([decimal]$metrics.MedicalCosts.FY2025 - [decimal]$metrics.MedicalCosts.NineMonths2025) / ([decimal]$metrics.PremiumRevenue.FY2025 - [decimal]$metrics.PremiumRevenue.NineMonths2025)
    TTMOperatingIncomeBeforeImpairmentOnly = [decimal]$metrics.OperatingIncome.TTM + [decimal]$metrics.Impairment.TTM
    TTMCompanyStyleAdjustedNetIncome = [decimal]$metrics.NetIncome.TTM + $netCompanyTTMAdjustments
    TTMMedicaidPremium = $medicaidTTMPremium
    TTMMedicaidPretaxImpactOfOneMedicalCareRatioPoint = $medicaidTTMPremium / 100d
    EstimatedPointInTimeDilutedSharesMillions = $latestBasicShares + $quarterTreasuryStockDilution
    SeniorNotesFaceValue = $principal
    SeniorNotesCarryingValue = $principal - $debtIssuanceCosts
} | Format-List
