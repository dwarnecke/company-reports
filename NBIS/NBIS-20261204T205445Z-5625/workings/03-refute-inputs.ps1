# Filing isolates and reproduced inputs. Amounts in USD billions and shares in billions.
$auditTreasury = [decimal]0.0508
$auditErp = [decimal]0.0462
$fy25Sales = [decimal]0.5298
$priorNineMonthSales = [decimal]0.3021
$currentNineMonthSales = [decimal]1.9621
$fy25Net = [decimal]0.0825
$priorNineMonthNet = [decimal]0.3513
$currentNineMonthNet = [decimal]0.3933
$septemberQuarterSales = [decimal]0.9808
$septemberQuarterNet = [decimal]-0.0375
$fy26Midpoint = [decimal]3.1
$fy27Midpoint = [decimal]12.5
$startDate = [datetime]'2026-12-04'
$classA = [decimal]0.259597352
$classB = [decimal]0.033305053
$warrants = [decimal]0.021065936
$units = [decimal]0.005493478
$options = [decimal]0.006735333
$weightedExercise = [decimal]90.18
$summaryShares = $classA + $classB + $warrants + $units + $options
$benchmarkOperatingIncome = [decimal]45.606
$benchmarkPriorIncome = [decimal]39.834
$benchmarkAssets = [decimal]252.588
$benchmarkPriorAssets = [decimal]155.953
$benchmarkSecondPriorAssets = [decimal]108.533
$receivableFace = [decimal]4.0399
$bookCash = [decimal]7.4256
$bookPricedInvestments = [decimal]1.6039
$bookPpeAndIntangibles = [decimal]19.4238
$bookEquity = [decimal]12.2992
$bookNoteDebt = [decimal]14.1628
$bookUnscheduledDebt = [decimal]0.028
$bookAvrideClaims = [decimal]0.1771

# Waterfall assumptions audited without using recovery results or cash-flow schedules.
$liquidationAssumptions = [ordered]@{
    Period = 2; Cash = [decimal]2.20; Receivables = [decimal]0.70; FixedAssets = [decimal]0.42
    Investments = [decimal]1.15; Other = [decimal]0.80; Secured = [decimal]2.75
    NoteFace = [decimal]13.425; OtherDebt = [decimal]0.65; Customer = [decimal]5.75
    TradeTax = [decimal]1.10; RejectionAdmin = [decimal]2.55
}
$researchSizes = @{
    A = [decimal[]]@(24, 49); B = [decimal[]]@(17, 25)
    C = [decimal[]]@(10, 6); E = [decimal[]]@(8, 11)
}
$sourceModelValues = @{ A = [decimal]98.86; B = [decimal]0; C = [decimal]0; E = [decimal]0; D = [decimal]0 }
