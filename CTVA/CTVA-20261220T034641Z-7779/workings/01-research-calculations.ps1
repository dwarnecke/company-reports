$ErrorActionPreference = 'Stop'

# USD millions except scenario and market sales (USD billions), shares (millions), and ratios.
# October 1 and November 12, 2026 Corteva 8-K exhibits: New Corteva statements of operations, equity and cash flows.
# Column order is FY25, FY24, FY23, nine months 2026, nine months 2025.
$financialInputs = [ordered]@{
    Revenue = @(7840, 7553, 8070, 5536, 5519)
    COGS = @(4739, 4744, 5105, 3225, 3376)
    ResearchExpense = @(479, 486, 496, 346, 328)
    SGA = @(1390, 1287, 1299, 1014, 987)
    IntangibleAmortization = @(155, 160, 145, 117, 116)
    Restructuring = @(143, 218, 238, 130, 128)
    SeparationExpense = @(0, 0, 0, 1, 0)
    NetIncome = @(570, -25, -185, 102, 319)
    ContinuingNetIncome = @(669, -81, 9, 197, 406)
    AttributableNetIncome = @(560, -35, -195, 95, 312)
    DepreciationAndAmortization = @(422, 424, 405, 314, 311)
    Capex = @(245, 259, 292, 146, 155)
    ReceivablesCashChange = @(-307, -461, 499, 26, -512)
    InventoryCashChange = @(-43, 455, 269, -203, -252)
    PayablesCashChange = @(97, 42, -353, 277, 564)
    DeferredRevenueCashChange = @(34, -71, 78, -279, -244)
    OtherAssetsLiabilitiesCashChange = @(-368, -133, -316, -711, -160)
    StockCompensation = @(35, 29, 23, 34, 23)
    BusinessAcquisitionsNet = @(0, 0, 1456, 43, 0)
    AffiliateInvestmentAndLoans = @(9, 0, 32, 6, 0)
    ContinuingOperatingCash = @(510, 344, 916, -1240, 97)
    PensionOpebContributions = @(110, 124, 120, 1548, 90)
    InterestExpense = @(175, 232, 231, 131, 130)
    ManagementPretaxSignificantItems = @(8, 251, 486, 250, 16)
}
$proFormaSales = @(7592, 5357, 5419)
$proFormaOperatingCosts = @(
    (4696 + 480 + 1375 + 155 + 143),
    (3205 + 346 + 1011 + 117 + 130 + 1),
    (3366 + 328 + 982 + 116 + 128)
)
$proFormaInterest = @(156, 85, 116)
$proFormaContinuingNet = @(533, 112, 347)
$proFormaCash = 1798
$proFormaDebt = 60 + 944
$proFormaEquity = 12120
$revolver = 2000
$basicShares = 667.323
$ytdDilutiveShares = 1.2
$excludedPotentialShares = 2.6
$buybackAmounts = @(750, 1000, 1071, 500)
$buybackShares = @(14.124, 17.909, 16.133, 6.285)
$issuedAtEnd2022 = 713.419
$discretionaryPensionCash = 1460
$insuranceReceivedPostSpin = 39
$mouCombinedCap = 2000
$mouFirstLayer = 300
$mouCortevaLaterShare = 0.29
$networkCashTotalLow = 375
$networkCashTotalHigh = 418
$networkCashPaid = 246
$separationCashTotalLow = 40
$separationCashTotalHigh = 50
$separationCashPaid = 17
$bookCapital2025 = 11435 + 782 + 1686 - 3685 - 8
$bookCapital2024 = 9795 + 735 + 1953 - 2513 - 56
$normalizedTaxForHistoricalReturn = 0.25
$outstandingNotesBeforeExchange = @(500, 500, 600)
$notesExchanged = @(435, 476, 528)
$continuitySales = @(6445, 6256, 6461, 7253, 8476, 7754, 7363, 7503)
$continuityEbitda = @(1074, 1066, 1004, 1202, 1684, 1374, 1272, 1350)
$dowAgSales = @(7290, 6381, 6174)
$dowAgNormalizedEbitda = @(962, 859, 976)
$dowAgDepreciation = @(208, 195, 186)
$legacySegmentDepreciation = @(375, 372, 379, 377, 384, 397, 422, 423)
$syngentaPriorCropProtection = @(11286, 9925, 9470)
$syngentaPriorSales = @(15134, 13411, 12790)
$syngentaPriorEbit = @(2105, 1841, 1647)
$syngentaRecentSales = @(33.4, 28.8)
$syngentaRecentEbitda = @(5.6, 3.9)
$previousMarketSize = 88.0
$marketNow = 90.0
$marketYear10 = 112.0
$scenarios = @(
    [pscustomobject]@{ Id = 'A'; Probability = 0.45; Year5 = 8.6; Year10 = 10.1 }
    [pscustomobject]@{ Id = 'B'; Probability = 0.20; Year5 = 9.6; Year10 = 12.1 }
    [pscustomobject]@{ Id = 'C'; Probability = 0.10; Year5 = 7.7; Year10 = 8.8 }
    [pscustomobject]@{ Id = 'D'; Probability = 0.15; Year5 = 8.3; Year10 = 9.7 }
    [pscustomobject]@{ Id = 'E'; Probability = 0.05; Year5 = $null; Year10 = $null }
    [pscustomobject]@{ Id = 'F'; Probability = 0.05; Year5 = 8.4; Year10 = 9.9 }
)

function Get-PercentGrowth {
    param([double]$Start, [double]$End, [int]$Years = 1)
    100 * ([Math]::Pow($End / $Start, 1.0 / $Years) - 1)
}

$financialInputs['OperatingIncome'] = @(for ($column = 0; $column -lt 5; $column++) {
    $financialInputs.Revenue[$column] - $financialInputs.COGS[$column] -
        $financialInputs.ResearchExpense[$column] - $financialInputs.SGA[$column] -
        $financialInputs.IntangibleAmortization[$column] - $financialInputs.Restructuring[$column] -
        $financialInputs.SeparationExpense[$column]
})
$financialInputs['WorkingCapitalInvestment'] = @(for ($column = 0; $column -lt 5; $column++) {
    -($financialInputs.ReceivablesCashChange[$column] + $financialInputs.InventoryCashChange[$column] +
        $financialInputs.PayablesCashChange[$column] + $financialInputs.DeferredRevenueCashChange[$column])
})

$ttm = @{}
$financialRows = foreach ($row in $financialInputs.GetEnumerator()) {
    $values = $row.Value
    $ttm[$row.Key] = $values[0] + $values[3] - $values[4]
    [pscustomobject]@{ Line = $row.Key; TTM = $ttm[$row.Key]; FY25 = $values[0]; FY24 = $values[1]; FY23 = $values[2] }
}
$financialRows | Format-Table -AutoSize | Out-String | Write-Output

$proFormaTtmSales = $proFormaSales[0] + $proFormaSales[1] - $proFormaSales[2]
$proFormaEbit = @(for ($column = 0; $column -lt 3; $column++) {
    $proFormaSales[$column] - $proFormaOperatingCosts[$column]
})
$proFormaTtmEbit = $proFormaEbit[0] + $proFormaEbit[1] - $proFormaEbit[2]
$proFormaTtmInterest = $proFormaInterest[0] + $proFormaInterest[1] - $proFormaInterest[2]
$remainderByMaturity = @(for ($note = 0; $note -lt 3; $note++) {
    $outstandingNotesBeforeExchange[$note] - $notesExchanged[$note]
})
$marketGrowth = Get-PercentGrowth $marketNow $marketYear10 10
$marketShareNow = 100 * ($proFormaTtmSales / 1000) / $marketNow
$probabilityTotal = ($scenarios | Measure-Object -Property Probability -Sum).Sum
if ([Math]::Round($probabilityTotal, 8) -ne 1) { throw 'Scenario probabilities must total 1.' }

[ordered]@{
    ProFormaTtmSales = $proFormaTtmSales
    ProFormaTtmEbit = $proFormaTtmEbit
    ProFormaTtmInterest = $proFormaTtmInterest
    ProFormaTtmContinuingNet = $proFormaContinuingNet[0] + $proFormaContinuingNet[1] - $proFormaContinuingNet[2]
    ProFormaTtmOperatingMargin = 100 * $proFormaTtmEbit / $proFormaTtmSales
    ProFormaTtmInterestCoverage = $proFormaTtmEbit / $proFormaTtmInterest
    CarveOutTtmInterestCoverage = $ttm.OperatingIncome / $ttm.InterestExpense
    CarveOutFY24InterestCoverage = $financialInputs.OperatingIncome[1] / $financialInputs.InterestExpense[1]
    ProFormaCashLessDebt = $proFormaCash - $proFormaDebt
    ProFormaDebtCapitalPercent = 100 * $proFormaDebt / ($proFormaDebt + $proFormaEquity)
    OpeningCashPlusRevolver = $proFormaCash + $revolver
    NotesRemaining2030_2032_2033 = $remainderByMaturity -join ', '
    EstimatedDilutedShares = $basicShares + $ytdDilutiveShares
    GrossSensitivityShares = $basicShares + $ytdDilutiveShares + $excludedPotentialShares
    BookCapitalFY25 = $bookCapital2025
    BookCapitalFY24 = $bookCapital2024
    HistoricalFY25BookCapitalReturnPercent = 100 * $financialInputs.OperatingIncome[0] *
        (1 - $normalizedTaxForHistoricalReturn) / (($bookCapital2025 + $bookCapital2024) / 2)
    CarveOutTtmContinuingOperatingCashBeforeDiscretionaryPension = $ttm.ContinuingOperatingCash + $discretionaryPensionCash
    CarveOutTtmContinuingCashLessCapexBeforeDiscretionaryPension = $ttm.ContinuingOperatingCash +
        $discretionaryPensionCash - $ttm.Capex
    LatestSharesVsYearEnd2022Percent = Get-PercentGrowth $issuedAtEnd2022 $basicShares
    AggregateBuybackCashToQ326 = ($buybackAmounts | Measure-Object -Sum).Sum
    AggregateBuybackSharesToQ326 = ($buybackShares | Measure-Object -Sum).Sum
    InsuranceCashAfterOpening = $insuranceReceivedPostSpin
    MaximumAllocatedMouQualifiedSpend = $mouFirstLayer / 2 + ($mouCombinedCap - $mouFirstLayer) * $mouCortevaLaterShare
    ManufacturingNetworkCashRemaining = '{0}-{1}' -f ($networkCashTotalLow - $networkCashPaid), ($networkCashTotalHigh - $networkCashPaid)
    StandaloneOrganizationCashRemaining = '{0}-{1}' -f ($separationCashTotalLow - $separationCashPaid), ($separationCashTotalHigh - $separationCashPaid)
    MarketCagr = $marketGrowth
    MarketSizePriorAnchor = $previousMarketSize
    MarketShareNow = $marketShareNow
    CarveOutSalesFY23ToFY25Cagr = Get-PercentGrowth 8070 7840 2
    LegacySegmentSales2019ToFY25Cagr = Get-PercentGrowth 6256 7503 6
    LegacySegmentSales2022ToFY24Change = Get-PercentGrowth 8476 7363
    IndustryPriorSyngentaCropProtectionSalesChange = Get-PercentGrowth $syngentaPriorCropProtection[0] $syngentaPriorCropProtection[2]
    IndustryPriorSyngentaGroupEbitMargins = @(for ($year = 0; $year -lt 3; $year++) {
        [Math]::Round(100 * $syngentaPriorEbit[$year] / $syngentaPriorSales[$year], 2)
    }) -join ', '
    IndustryRecentSyngentaGroupEbitdaMargins = @(for ($year = 0; $year -lt 2; $year++) {
        [Math]::Round(100 * $syngentaRecentEbitda[$year] / $syngentaRecentSales[$year], 2)
    }) -join ', '
    DowAgNormalizedEbitdaMargins = @(for ($year = 0; $year -lt 3; $year++) {
        [Math]::Round(100 * $dowAgNormalizedEbitda[$year] / $dowAgSales[$year], 2)
    }) -join ', '
    ProbabilityTotal = $probabilityTotal
} | Format-Table -AutoSize | Out-String | Write-Output

$historyMargins = @(for ($year = 0; $year -lt $continuitySales.Count; $year++) {
    100 * $continuityEbitda[$year] / $continuitySales[$year]
})
"Legacy segment operating EBITDA margins 2018-2025: " + (($historyMargins | ForEach-Object { '{0:N2}' -f $_ }) -join ', ')
"Average for 2018-2020: {0:N2}%" -f (($historyMargins[0..2] | Measure-Object -Average).Average)
"Average for 2022-2025: {0:N2}%" -f (($historyMargins[4..7] | Measure-Object -Average).Average)
$carveOutOperatingMargins = @(for ($column = 0; $column -lt 3; $column++) {
    100 * $financialInputs.OperatingIncome[$column] / $financialInputs.Revenue[$column]
})
"FY25/FY24/FY23 carve-out EBIT margins and average: " +
    (($carveOutOperatingMargins + @((($carveOutOperatingMargins | Measure-Object -Average).Average)) |
        ForEach-Object { '{0:N2}' -f $_ }) -join ', ')
$legacySegmentOperatingMargins = @(for ($year = 0; $year -lt $legacySegmentDepreciation.Count; $year++) {
    100 * ($continuityEbitda[$year] - $legacySegmentDepreciation[$year]) / $continuitySales[$year]
})
"2018-2025 segment EBITDA less D&A margin: " + (($legacySegmentOperatingMargins | ForEach-Object { '{0:N2}' -f $_ }) -join ', ')
"2018-2020 segment average EBITDA less D&A margin: {0:N2}%" -f (($legacySegmentOperatingMargins[0..2] | Measure-Object -Average).Average)
"2022-2025 segment average EBITDA less D&A margin: {0:N2}%" -f (($legacySegmentOperatingMargins[4..7] | Measure-Object -Average).Average)
$dowOperatingMargins = @(for ($year = 0; $year -lt $dowAgSales.Count; $year++) {
    100 * ($dowAgNormalizedEbitda[$year] - $dowAgDepreciation[$year]) / $dowAgSales[$year]
})
"2014-2016 Dow Agriculture EBITDA before significant items less D&A margins and average: " +
    (($dowOperatingMargins + @((($dowOperatingMargins | Measure-Object -Average).Average)) |
        ForEach-Object { '{0:N2}' -f $_ }) -join ', ')

$scenarios | Where-Object { $null -ne $_.Year5 } | ForEach-Object {
    [pscustomobject]@{
        Id = $_.Id
        Probability = $_.Probability
        Year5 = $_.Year5
        Year10 = $_.Year10
        CAGR0To5 = '{0:N2}%' -f (Get-PercentGrowth ($proFormaTtmSales / 1000) $_.Year5 5)
        CAGR5To10 = '{0:N2}%' -f (Get-PercentGrowth $_.Year5 $_.Year10 5)
        CAGR0To10 = '{0:N2}%' -f (Get-PercentGrowth ($proFormaTtmSales / 1000) $_.Year10 10)
        Share10 = '{0:N2}%' -f (100 * $_.Year10 / $marketYear10)
    }
} | Format-Table -AutoSize | Out-String | Write-Output
