$ErrorActionPreference = 'Stop'

# Accenture FY2026 Form 10-K, F-4, F-5, F-11, Notes 1, 3, 14, 16.
# USD thousands and actual shares. Cash-flow components carry filing signs.
$annual = @(
    @{ Year = 2026; Sales = 74183445; EBIT = 11405960; Optimization = 307541; Depreciation = 580529; TransitionAmortization = 327680; IntangibleAmortization = 658628; Receivables = -1282203; OtherAssets = -652262; Payables = 270211; DeferredRevenue = 520558; PayrollAccrual = 1177578; OtherLiabilities = -685538; TaxesPayable = -46211; CFO = 12363346; Capex = 742748; SBC = 2100433 },
    @{ Year = 2025; Sales = 69672977; EBIT = 10225664; Optimization = 615324; Depreciation = 622493; TransitionAmortization = 337072; IntangibleAmortization = 745892; Receivables = -1021191; OtherAssets = -1067698; Payables = -110554; DeferredRevenue = 706585; PayrollAccrual = 904322; OtherLiabilities = -161561; TaxesPayable = -300251; CFO = 11474399; Capex = 600039; SBC = 2093878 },
    @{ Year = 2024; Sales = 64896464; EBIT = 9595847; Optimization = 438440; Depreciation = 547935; TransitionAmortization = 352045; IntangibleAmortization = 530062; Receivables = -601935; OtherAssets = -853202; Payables = 46512; DeferredRevenue = 28401; PayrollAccrual = -614771; OtherLiabilities = -277971; TaxesPayable = 114076; CFO = 9131027; Capex = 516509; SBC = 1941590 }
)
$balance = @(
    @{ Year = 2026; Equity = 32724354; RedeemableNCI = 532762; CurrentDebt = 113069; LongDebt = 9998689; Cash = 12831471; ShortInvestments = 6298; OtherInvestments = 940493 },
    @{ Year = 2025; Equity = 32240967; RedeemableNCI = 0; CurrentDebt = 114484; LongDebt = 5034169; Cash = 11478729; ShortInvestments = 5945; OtherInvestments = 721260 }
)
[decimal]$adjustedTaxRate = '0.249'
[decimal]$interestExpense = 303397
[decimal]$shortCredit = 2175000
[decimal]$longCredit = 5925000
[decimal]$commercialPaper = 100000
[decimal]$novIssued = 670891697
[decimal]$novTreasury = 80963642
[decimal]$weightedAwardDilution = 4090420
[decimal]$weightedPlanDilution = 347684
[decimal]$weightedExchangeables = 579052
[decimal]$fy26RepurchaseCash = 6905099000
[decimal]$fy26RepurchasedShares = 37462070
[decimal]$fy25RepurchaseCash = 3838976000
[decimal]$fy25RepurchasedShares = 11878584
[decimal]$fy24RepurchaseCash = 3780519000
[decimal]$fy24RepurchasedShares = 11753807
[decimal]$reportedSeptemberDeployment = 3000000
[decimal]$otTransactionEnterpriseValue = 4175000
[decimal]$otAnnualRecurringRevenue = 208000
$fixedNotes = @(
    @{ Principal = 1100000; Coupon = [decimal]'0.039' },
    @{ Principal = 1200000; Coupon = [decimal]'0.0405' },
    @{ Principal = 1200000; Coupon = [decimal]'0.0425' },
    @{ Principal = 1500000; Coupon = [decimal]'0.045' },
    @{ Principal = 1000000; Coupon = [decimal]'0.0475' },
    @{ Principal = 1500000; Coupon = [decimal]'0.050' },
    @{ Principal = 1100000; Coupon = [decimal]'0.053' },
    @{ Principal = 1100000; Coupon = [decimal]'0.056' }
)
[decimal]$fy24WeightedDiluted = 635940044
[decimal]$fy26WeightedDiluted = 617498483
[decimal]$fy25Headcount = 779000
[decimal]$fy26Headcount = 814000
[decimal]$fy26Payroll = 47845070

[decimal]$checkFactor = 1
1..2 | ForEach-Object { $checkFactor *= [decimal]'1.10' }
if (([decimal]121 / $checkFactor) -ne [decimal]100) { throw 'Discount-factor check failed.' }
'Decimal check passed: 121 / (1.10 x 1.10) = 100.'

foreach ($year in $annual) {
    [decimal]$core = -([decimal]$year.Receivables + $year.Payables + $year.DeferredRevenue + $year.PayrollAccrual)
    [decimal]$broad = $core - $year.OtherAssets - $year.OtherLiabilities
    [decimal]$adjusted = [decimal]$year.EBIT + $year.Optimization
    [pscustomobject]@{
        Year = $year.Year
        DA = [decimal]$year.Depreciation + $year.TransitionAmortization + $year.IntangibleAmortization
        CoreWCInvestment = $core
        BroadWCInvestment = $broad
        AllReportedOperatingBalanceInvestment = $broad - $year.TaxesPayable
        ReportedMarginPct = [math]::Round(([decimal]$year.EBIT / $year.Sales * 100), 2)
        AdjustedEBIT = $adjusted
        AdjustedMarginPct = [math]::Round(($adjusted / $year.Sales * 100), 2)
        CFOlessCapex = [decimal]$year.CFO - $year.Capex
        CFOlessCapexAndSBC = [decimal]$year.CFO - $year.Capex - $year.SBC
    } | Format-List
}

$investedCapital = foreach ($row in $balance) {
    [decimal]$row.Equity + $row.RedeemableNCI + $row.CurrentDebt + $row.LongDebt - $row.Cash - $row.ShortInvestments - $row.OtherInvestments
}
[decimal]$averageCapital = ($investedCapital[0] + $investedCapital[1]) / 2
[decimal]$nopat = ([decimal]$annual[0].EBIT + $annual[0].Optimization) * (1 - $adjustedTaxRate)
[decimal]$averageHeadcount = ($fy25Headcount + $fy26Headcount) / 2
[decimal]$fixedCouponRunRate = 0
foreach ($note in $fixedNotes) { $fixedCouponRunRate += [decimal]$note.Principal * $note.Coupon }
[pscustomobject]@{
    FY26EBITInterestCoverage = [math]::Round(([decimal]$annual[0].EBIT / $interestExpense), 2)
    FixedCouponAnnualRunRate = $fixedCouponRunRate
    FY26CarryingDebt = [decimal]$balance[0].CurrentDebt + $balance[0].LongDebt
    FY26CashLessCarryingDebt = [decimal]$balance[0].Cash - $balance[0].CurrentDebt - $balance[0].LongDebt
    FY26UndrawnCommittedAfterCP = $shortCredit + $longCredit - $commercialPaper
    ReportedBasicNovember = $novIssued - $novTreasury
    EstimatedDilutedNovember = $novIssued - $novTreasury + $weightedAwardDilution + $weightedPlanDilution + $weightedExchangeables
    FY26AvgPublicRepurchasePrice = [math]::Round(($fy26RepurchaseCash / $fy26RepurchasedShares), 2)
    FY25AvgPublicRepurchasePrice = [math]::Round(($fy25RepurchaseCash / $fy25RepurchasedShares), 2)
    FY24AvgPublicRepurchasePrice = [math]::Round(($fy24RepurchaseCash / $fy24RepurchasedShares), 2)
    FY24toFY26DilutedCountChangePct = [math]::Round((($fy26WeightedDiluted / $fy24WeightedDiluted - 1) * 100), 2)
    CashAfterSeptemberDeploymentOnly = [decimal]$balance[0].Cash - $reportedSeptemberDeployment
    AnnouncedOTEnterpriseValueToARR = [math]::Round(($otTransactionEnterpriseValue / $otAnnualRecurringRevenue), 2)
    InvestedCapitalFY26 = $investedCapital[0]
    InvestedCapitalFY25 = $investedCapital[1]
    FY26AdjustedNOPAT = [math]::Round($nopat, 0)
    FY26BookROICPct = [math]::Round(($nopat / $averageCapital * 100), 2)
    FY26RevenuePerEmployee = [math]::Round(([decimal]$annual[0].Sales / $averageHeadcount * 1000), 0)
    FY26PayrollPerEmployee = [math]::Round(($fy26Payroll / $averageHeadcount * 1000), 0)
    FY26EBITPerEmployee = [math]::Round(([decimal]$annual[0].EBIT / $averageHeadcount * 1000), 0)
} | Format-List
