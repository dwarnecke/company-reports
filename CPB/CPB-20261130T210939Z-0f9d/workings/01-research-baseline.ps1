$ErrorActionPreference = 'Stop'

# USD millions except actual shares and the percentage returned by the ratios.
# FY2026 Form 10-K: Statements of Earnings and Cash Flows, Notes 8, 10 and 14.
# FY2024 Form 10-K: Statements of Earnings and Cash Flows for FY2023 and FY2022.
# FY2026 and FY2025 Q4 releases, GAAP to adjusted EBIT reconciliations.
$years = @(
    @{ Year = 2026; Sales = 9744; CostOfSales = 7002; Ebit = 852; NetIncome = 405; DA = 413; Capex = 361; Sbc = 56; Receivables = 21; Inventory = -89; OtherCurrentAssets = -3; PayablesAndAccruals = -90; Ocf = 1039; RoutesBought = 56; RoutesSold = 53; EbitAdjustments = @(202, -6, -23, 14, -1, 117, 26); AdjustedEbitFiled = 1181 },
    @{ Year = 2025; Sales = 10253; CostOfSales = 7134; Ebit = 1124; NetIncome = 602; DA = 434; Capex = 426; Sbc = 57; Receivables = 26; Inventory = -80; OtherCurrentAssets = -14; PayablesAndAccruals = -167; Ocf = 1131; RoutesBought = 144; RoutesSold = 121; EbitAdjustments = @(125, -11, 24, 5, -1, 176, 25, 20); AdjustedEbitFiled = 1487 },
    @{ Year = 2024; Sales = 9636; CostOfSales = 6665; Ebit = 1000; NetIncome = 567; DA = 411; Capex = 517; Sbc = 99; Receivables = -16; Inventory = 11; OtherCurrentAssets = 4; PayablesAndAccruals = -128; Ocf = 1185; RoutesBought = 29; RoutesSold = 34; EbitAdjustments = @(109, 22, 33, 5, 3, 129, 27, 126); AdjustedEbitFiled = 1454 },
    @{ Year = 2023; Sales = 9357; CostOfSales = 6440; Ebit = 1312; NetIncome = 858; DA = 387; Capex = 370; Sbc = 63; Receivables = -1; Inventory = -64; OtherCurrentAssets = 13; PayablesAndAccruals = -164; Ocf = 1143; RoutesBought = 13; RoutesSold = 1 },
    @{ Year = 2022; Sales = 8562; CostOfSales = 5935; Ebit = 1163; NetIncome = 757; DA = 337; Capex = 242; Sbc = 59; Receivables = 48; Inventory = -314; OtherCurrentAssets = 25; PayablesAndAccruals = 200; Ocf = 1181; RoutesBought = 1; RoutesSold = 2 }
)
$segments = @(
    @{ Year = 2026; MealsSales = 5928; MealsCost = 4163; MealsOther = 822; SnacksSales = 3816; SnacksCost = 2795; SnacksOther = 635; CorporateExpense = 410; Restructuring = 67 },
    @{ Year = 2025; MealsSales = 6179; MealsCost = 4225; MealsOther = 856; SnacksSales = 4074; SnacksCost = 2885; SnacksOther = 651; CorporateExpense = 488; Restructuring = 24 },
    @{ Year = 2024; MealsSales = 5381; MealsCost = 3610; MealsOther = 771; SnacksSales = 4255; SnacksCost = 2985; SnacksOther = 648; CorporateExpense = 584; Restructuring = 38 }
)
$debt = @(
    @{ Year = 2026; ShortTerm = 977; LongTerm = 6160; Cash = 394 },
    @{ Year = 2025; ShortTerm = 762; LongTerm = 6095; Cash = 132 }
)
[decimal]$laReginaShortTermDebt = 77
[decimal]$laReginaLongTermDebt = 28
[decimal]$laReginaCash = 92
[decimal]$fy26CurrentOperatingLeaseLiability = 106
[decimal]$fy26NoncurrentOperatingLeaseLiability = 207
[decimal]$laReginaCloseCashPaid = 146
[decimal]$laReginaCloseCashAcquired = 147
[decimal]$laReginaDeferredFairValueAtClose = 133
[decimal]$laReginaContingentFairValueAtClose = 20
[decimal]$octoberNotesPrincipal = 300
[decimal]$octoberNotesInitialCoupon = 0.085
[decimal]$octoberBasicShares = 298956460
[decimal]$fy26WeightedAverageDilutiveAwardShares = 1000000
[decimal]$sharesPerMillion = 1000000
[decimal]$revisedQuarterlyDividend = 0.25
[decimal]$priorQuarterlyDividend = 0.39

[decimal]$factor = 1.10
if (([decimal]121 / ($factor * $factor)) -ne [decimal]100) {
    throw 'Decimal calculation check failed.'
}
Write-Output 'Decimal check: 121 / (1.10 * 1.10) = 100'

foreach ($year in $years) {
    [decimal]$workingCapital = -([decimal]$year.Receivables + $year.Inventory + $year.OtherCurrentAssets + $year.PayablesAndAccruals)
    [decimal]$routeInvestment = [decimal]$year.RoutesBought - $year.RoutesSold
    [decimal]$cashAfterCapex = [decimal]$year.Ocf - $year.Capex
    [decimal]$cashAfterRoutes = $cashAfterCapex - $routeInvestment
    [decimal]$grossMargin = ([decimal]$year.Sales - $year.CostOfSales) / $year.Sales * 100
    [decimal]$ebitMargin = [decimal]$year.Ebit / $year.Sales * 100
    Write-Output ('FY{0}: WC investment {1}; route investment {2}; OCF less capex {3}; OCF less capex and net route purchases {4}; GAAP gross margin {5:F2}%; GAAP EBIT margin {6:F2}%' -f $year.Year, $workingCapital, $routeInvestment, $cashAfterCapex, $cashAfterRoutes, $grossMargin, $ebitMargin)
    if ($year.ContainsKey('EbitAdjustments')) {
        [decimal]$adjustedEbit = $year.Ebit
        foreach ($adjustment in $year.EbitAdjustments) { $adjustedEbit += [decimal]$adjustment }
        if ($adjustedEbit -ne $year.AdjustedEbitFiled) { throw "FY$($year.Year) EBIT reconciliation differs from the release." }
        [decimal]$adjustedEbitMargin = $adjustedEbit / $year.Sales * 100
        Write-Output ('FY{0}: adjusted EBIT {1}; adjusted EBIT margin {2:F2}%' -f $year.Year, $adjustedEbit, $adjustedEbitMargin)
    }
}

foreach ($segment in $segments) {
    [decimal]$mealsEbit = [decimal]$segment.MealsSales - $segment.MealsCost - $segment.MealsOther
    [decimal]$snacksEbit = [decimal]$segment.SnacksSales - $segment.SnacksCost - $segment.SnacksOther
    [decimal]$unallocatedCosts = [decimal]$segment.CorporateExpense + $segment.Restructuring
    [decimal]$consolidatedEbit = $mealsEbit + $snacksEbit - $unallocatedCosts
    $filedYear = $years | Where-Object { $_.Year -eq $segment.Year }
    if ($consolidatedEbit -ne $filedYear.Ebit) { throw "FY$($segment.Year) segment reconciliation differs from GAAP EBIT." }
    [decimal]$mealsCostPer100 = [decimal]$segment.MealsCost / $segment.MealsSales * 100
    [decimal]$mealsOtherPer100 = [decimal]$segment.MealsOther / $segment.MealsSales * 100
    [decimal]$mealsEbitPer100 = $mealsEbit / $segment.MealsSales * 100
    [decimal]$snacksCostPer100 = [decimal]$segment.SnacksCost / $segment.SnacksSales * 100
    [decimal]$snacksOtherPer100 = [decimal]$segment.SnacksOther / $segment.SnacksSales * 100
    [decimal]$snacksEbitPer100 = $snacksEbit / $segment.SnacksSales * 100
    Write-Output ('FY{0}: Meals EBIT {1}; per $100 sales, product cost {2:F2}, other segment expense {3:F2}, EBIT {4:F2}' -f $segment.Year, $mealsEbit, $mealsCostPer100, $mealsOtherPer100, $mealsEbitPer100)
    Write-Output ('FY{0}: Snacks EBIT {1}; per $100 sales, product cost {2:F2}, other segment expense {3:F2}, EBIT {4:F2}' -f $segment.Year, $snacksEbit, $snacksCostPer100, $snacksOtherPer100, $snacksEbitPer100)
    Write-Output ('FY{0}: Unallocated costs {1}; consolidated EBIT {2}' -f $segment.Year, $unallocatedCosts, $consolidatedEbit)
}

foreach ($balance in $debt) {
    [decimal]$grossDebt = [decimal]$balance.ShortTerm + $balance.LongTerm
    [decimal]$netDebt = $grossDebt - $balance.Cash
    Write-Output ('FY{0}: gross carrying debt {1}; net carrying debt {2}' -f $balance.Year, $grossDebt, $netDebt)
}
[decimal]$laReginaNetDebt = $laReginaShortTermDebt + $laReginaLongTermDebt - $laReginaCash
$fy26Debt = $debt | Where-Object { $_.Year -eq 2026 }
[decimal]$netDebtExcludingLaRegina = [decimal]$fy26Debt.ShortTerm + $fy26Debt.LongTerm - $fy26Debt.Cash - $laReginaNetDebt
[decimal]$fy26OperatingLeaseLiability = $fy26CurrentOperatingLeaseLiability + $fy26NoncurrentOperatingLeaseLiability
[decimal]$laReginaAcquisitionNetCashInflow = $laReginaCloseCashAcquired - $laReginaCloseCashPaid
[decimal]$laReginaAcquisitionFairValue = $laReginaCloseCashPaid + $laReginaDeferredFairValueAtClose + $laReginaContingentFairValueAtClose
[decimal]$notesInitialAnnualCoupon = $octoberNotesPrincipal * $octoberNotesInitialCoupon
[decimal]$shareEstimate = ($octoberBasicShares + $fy26WeightedAverageDilutiveAwardShares) / $sharesPerMillion
[decimal]$annualDividend = $revisedQuarterlyDividend * 4
[decimal]$annualDividendReduction = ($priorQuarterlyDividend - $revisedQuarterlyDividend) * 4
Write-Output ('La Regina: consolidated net carrying debt {0}; closing acquisition net cash inflow {1}; closing acquisition consideration fair value {2}' -f $laReginaNetDebt, $laReginaAcquisitionNetCashInflow, $laReginaAcquisitionFairValue)
Write-Output ('FY2026: net carrying debt excluding La Regina {0}; operating lease liability {1}' -f $netDebtExcludingLaRegina, $fy26OperatingLeaseLiability)
Write-Output ('October junior debt: initial annual coupon {0:F1}' -f $notesInitialAnnualCoupon)
Write-Output ('Estimated current diluted shares, excluding prospective transaction settlement: {0:F3} million' -f $shareEstimate)
Write-Output ('Annualized dividend per share {0:F2}; annualized reduction per share {1:F2}' -f $annualDividend, $annualDividendReduction)
