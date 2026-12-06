# Sources: CAT 2025 10-K Note 16, CAT 3Q26 10-Q Note 12 and MD&A, CAT historical 10-Ks.
[decimal]$lastReportedBasicSharesMillions = 457.594174
[decimal]$octoberAdditionalAsrSharesMillions = 0.4
[decimal]$lastQuarterIncrementalDilutionMillions = 1.8
[decimal]$priorYearEndSharesMillions = 465.287332
[decimal]$year2023EndingSharesMillions = 499.4
[decimal]$nineMonthRepurchaseCostMillions = 7100
[decimal]$nineMonthRepurchasedSharesMillions = 9.1
[decimal]$priorNineMonthRepurchaseCostMillions = 4000
[decimal]$priorNineMonthRepurchasedSharesMillions = 11
[decimal]$currentTtmOperatingProfit = 14254
[decimal]$currentTtmIndustrialInterest = 502 + 398 - 375
[decimal]$currentTtmFinanceInterest = 1359 + 1091 - 1008
$annualBuybacks = @(
    @{ Period = 'FY2023'; Cost = [decimal]4700; Shares = [decimal]19.5 },
    @{ Period = 'FY2024'; Cost = [decimal]8000; Shares = [decimal]23.4 },
    @{ Period = 'FY2025'; Cost = [decimal]5200; Shares = [decimal]14.1 },
    @{ Period = '9M2025'; Cost = $priorNineMonthRepurchaseCostMillions; Shares = $priorNineMonthRepurchasedSharesMillions },
    @{ Period = '9M2026'; Cost = $nineMonthRepurchaseCostMillions; Shares = $nineMonthRepurchasedSharesMillions }
)
[decimal]$estimatedBasicShares = $lastReportedBasicSharesMillions - $octoberAdditionalAsrSharesMillions
[pscustomobject]@{
    EstimatedDilutedSharesMillions = $estimatedBasicShares + $lastQuarterIncrementalDilutionMillions
    ReportedBasicDecreaseSinceFY2023Pct = (1 - $lastReportedBasicSharesMillions / $year2023EndingSharesMillions) * 100
    ReportedBasicDecreaseSinceFY2025Pct = (1 - $lastReportedBasicSharesMillions / $priorYearEndSharesMillions) * 100
    TtmOperatingProfitToIndustrialInterest = $currentTtmOperatingProfit / $currentTtmIndustrialInterest
    TtmOperatingProfitBeforeFinanceInterestToTotalInterest = ($currentTtmOperatingProfit + $currentTtmFinanceInterest) / ($currentTtmIndustrialInterest + $currentTtmFinanceInterest)
} | Format-List
$annualBuybacks | ForEach-Object {
    [pscustomobject]@{
        Period = $_.Period
        ApproximateCostPerShare = [decimal]::Round($_.Cost / $_.Shares, 2)
    }
} | Format-Table -AutoSize 

[decimal]$industrialOperatingProfitTtm = 10884 + 11357 - 8312
[decimal]$industrialReportedInterestTtm = 502 + 398 - 375
[decimal]$powerAverageNetSegmentAssets = ([decimal]11387 + [decimal]11772) / 2
[decimal]$power2025SegmentProfit = 6418
[decimal]$power2024SegmentProfit = 5736
[decimal]$powerCapex2024And2025 = 1279 + 1774
[decimal]$powerDA2024And2025 = 578 + 661
[pscustomobject]@{
    IndustrialOperatingProfitTtm = $industrialOperatingProfitTtm
    IndustrialCoverageTtm = $industrialOperatingProfitTtm / $industrialReportedInterestTtm
    Power2025SegmentProfitOverAverageSegmentAssetsPct = 100 * $power2025SegmentProfit / $powerAverageNetSegmentAssets
    PowerProfitChangeMillions = $power2025SegmentProfit - $power2024SegmentProfit
    PowerCapexLessDATwoYearsMillions = $powerCapex2024And2025 - $powerDA2024And2025
} | Format-List
