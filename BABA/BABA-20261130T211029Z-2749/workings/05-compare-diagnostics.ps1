$ErrorActionPreference = 'Stop'

# MarketScreener Financials, Projected Income Statement, November 30, 2026.
# RMB millions. Fiscal years end in March. Quarterly order is FY27 Q3-Q4,
# FY28 Q1-Q4, then FY29 Q1-Q2. FY29 quarterly net income is unavailable.
$outsideSales = @(305227d, 270057d, 289289d, 291480d, 347256d, 317112d, 325161d, 321874d)
$outsideCommon = @(33788d, 25364d, 26634d, 22658d, 35718d, 32648d)
$outsideEbit = @(33202d, 23940d, 30228d, 32621d, 45088d, 38613d)
$outsidePretax = @(44697d, 34287d, 34923d, 36282d, 44899d, 40606d)
$outsideInterestExpenseEarly = @(2352d, 2358d)
$outsideAnnualSales = @(1114850d, 1238396d, 1418386d)
$outsideAnnualCommon = @(133333d, 130726d, 173394d)
$outsideAnnualEbit = @(101815d, 140897d, 190777d)
$outsideAnnualEbt = @(181006d, 171323d, 213677d)
$outsideAnnualInterestExpense = @(9969d, 10218d, 10669d)
$uobGaapCommon = @(129860.5d, 109848.5d, 155422.2d)
$uobAdjustedCommon = @(100552.9d, 153214.3d, 198114.6d)
$monthsAtStart = 1d / 3d
$monthsAtEnd = 2d / 3d

# Dated outside conventions. Each is used only on its diagnostic branch.
$hkPerEur = 8.5326d # ECB November 30, HKD row.
$dbsHoldingCompanyDiscount = 0.10d
$dbsTargetHkdOrdinary = 151d
$uobOrdinaryBillions = 19.164d
$uobSotpNetCashHkdBillions = 284d
$uobSotpTotalHkdBillions = 2637d
$uobTargetHkdOrdinary = 134d
$guruRate = 0.11d
$guruTerminalGrowth = 0.04d
$guruTerminalYears = 10
$morningstarIllustrativeFadeYears = 15

. (Join-Path $PSScriptRoot '04-refute-dcf.ps1') | Out-Null

function Get-RebasedQuarters([decimal[]] $series, [int] $start, [decimal] $lastQuarter) {
    $series[$start] * $monthsAtStart + $series[$start + 1] + $series[$start + 2] + $series[$start + 3] +
        $lastQuarter * $monthsAtEnd
}

function Get-WeightedForecast([int] $index, [string] $property) {
    $value = 0d
    foreach ($case in $results) {
        $detail = $case.CorrectedDetails
        $value += $detail.Probability * $detail.Years[$index].$property
    }
    $value
}

function Convert-HkdToUsd([decimal] $hkd) { $hkd * $usdPerEur / $hkPerEur }

# Period 2 FY29 Q3 sales uses FY29 annual sales less visible H1 sales, allocated
# using the FY28 Q3/Q4 split. For missing FY29 common income, use quarterly FY28
# shares of the sum of its published quarterly estimates, scaled to FY29 annual.
$revenueQ3Fy29 = ($outsideAnnualSales[2] - $outsideSales[6] - $outsideSales[7]) *
    $outsideSales[4] / ($outsideSales[4] + $outsideSales[5])
$fy28QuarterIncome = Sum-Decimal $outsideCommon[2..5]
$period2IncomeFy29 = $outsideAnnualCommon[2] *
    ($outsideCommon[2] + $outsideCommon[3] + $outsideCommon[4] * $monthsAtEnd) / $fy28QuarterIncome
$rebasedSales = @((Get-RebasedQuarters $outsideSales 0 $outsideSales[4]),
    (Get-RebasedQuarters $outsideSales 4 $revenueQ3Fy29))
$rebasedIncome = @((Get-RebasedQuarters $outsideCommon 0 $outsideCommon[4]),
    ($outsideCommon[4] * $monthsAtStart + $outsideCommon[5] + $period2IncomeFy29))
Assert-Near (Get-RebasedQuarters @(30d, 30d, 30d, 30d) 0 30d) 120d 'Twelve-month rebasing'

$comparisons = for ($index = 0; $index -lt 2; $index++) {
    $sales = Convert-ToUsdBillion $rebasedSales[$index]
    $common = Convert-ToUsdBillion $rebasedIncome[$index]
    $w1 = $results[0].CorrectedDetails.Years[$index]
    $expectedSales = Get-WeightedForecast $index 'Sales'
    $expectedCommon = Get-WeightedForecast $index 'Common'
    $gap = $common - $w1.Common
    $scale = ($sales - $w1.Sales) * $w1.Common / $w1.Sales
    $residual = $gap - $scale
    Assert-Near ($scale + $residual) $gap 'Gap arithmetic'
    [pscustomobject] @{
        Period = $index + 1; OutsideSales = $sales; OutsideIncome = $common; OutsideEPS = $common / $updatedShares
        ExpectedSales = $expectedSales; ExpectedIncome = $expectedCommon; ExpectedEPS = $expectedCommon / $updatedShares
        W1Sales = $w1.Sales; W1Income = $w1.Common; W1EPS = $w1.Common / $updatedShares
        Gap = $gap; Scale = $scale; UnsplitBasisAndMargin = $residual
    }
}

function Get-WeightedUnlevered([decimal] $rate, [decimal] $shares, [decimal] $netAssets, [int] $fadeYears) {
    $weighted = 0d
    foreach ($case in $results) {
        $id = $case.ID
        $detail = $case.CorrectedDetails
        $discount = 1d
        $pv = 0d
        foreach ($year in $detail.Years) {
            $taxRate = Interpolate-Input $year.Year $costYears $scenarios[$id].Tax
            $credit = 0d
            if ($year.Year -le 3) {
                $credit = Convert-ToUsdBillion $scenarios[$id].EarlyTaxSavingsRmb[$year.Year - 1]
            }
            $nopat = $year.EBIT - (Maximum 0d ($year.EBIT * $taxRate - $credit))
            $netInvestment = $year.Capex - $year.DA + $year.WcUse + $year.Other
            $discount *= 1d + $rate
            $pv += ($nopat - $netInvestment) / $discount
        }
        $g = $detail.Growth
        $incrementalReturn = $detail.Return
        $terminalNopat = $detail.Nopat11
        for ($step = 1; $step -le $fadeYears; $step++) {
            $incrementalReturn = $detail.Return + ($rate - $detail.Return) * $step / [decimal] $fadeYears
            $discount *= 1d + $rate
            $pv += $terminalNopat * (1d - $g / $incrementalReturn) / $discount
            $terminalNopat *= 1d + $g
        }
        $terminalCash = $terminalNopat * (1d - $g / $incrementalReturn)
        $pv += $terminalCash / (($rate - $g) * $discount)
        $weighted += $detail.Probability * (Maximum 0d (($pv + $netAssets) / $shares))
    }
    $weighted
}

function Get-WeightedEarnings([decimal] $rate, [decimal] $addOn, [decimal] $terminalOverride, [int] $limitYears) {
    $weighted = 0d
    foreach ($case in $results) {
        $detail = $case.CorrectedDetails
        $discount = 1d
        $pv = 0d
        foreach ($year in $detail.Years) {
            $discount *= 1d + $rate
            $pv += $year.Common / $discount
        }
        $g = $detail.Growth
        $income = $detail.Owner11 + (1d - $capitalShare) * $detail.Investment11
        if ($terminalOverride -ne 0d) {
            $income *= (1d + $terminalOverride) / (1d + $g)
            $g = $terminalOverride
        }
        if ($limitYears -gt 0) {
            for ($step = 1; $step -le $limitYears; $step++) {
                $discount *= 1d + $rate
                $pv += $income / $discount
                $income *= 1d + $g
            }
        } else {
            $pv += $income / (($rate - $g) * $discount)
        }
        $weighted += $detail.Probability * (Maximum 0d (($pv + $addOn) / $updatedShares))
    }
    $weighted
}

function Get-ValueAtDenominator([decimal] $shares) {
    $weighted = 0d
    foreach ($case in $results) {
        $weighted += $case.CorrectedDetails.Probability * $case.Corrected * $updatedShares / $shares
    }
    $weighted
}

$base = $weightedCorrected
Assert-Near ([decimal]::Round($base, 2)) 126.97d 'Refute bridge handoff'
$netNonOperating = $updatedCapitalAddOn - (Convert-ToUsdBillion ($borrowedCapital + $september.Noncontrolling))
$enterpriseStep = Get-WeightedUnlevered $marketRate $updatedShares $netNonOperating 0
$msFade = Get-WeightedUnlevered $marketRate $updatedShares $netNonOperating $morningstarIllustrativeFadeYears
$guruEarnings = Get-WeightedEarnings $marketRate $updatedCapitalAddOn 0d 0
$guruAssetStep = Get-WeightedEarnings $marketRate 0d 0d 0
$guruDiscountStep = Get-WeightedEarnings $guruRate 0d 0d 0
$guruGrowthStep = Get-WeightedEarnings $guruRate 0d $guruTerminalGrowth 0
$guruFiniteStep = Get-WeightedEarnings $guruRate 0d $guruTerminalGrowth $guruTerminalYears
$dbsPureDiscount = $base * (1d - $dbsHoldingCompanyDiscount)
$uobShares = $uobOrdinaryBillions / 8d
$uobDenominatorStep = Get-ValueAtDenominator $uobShares

$bridges = @(
    @('Morningstar / Trefis: unlevered FCFF + debt and NCI bridge', $base, $enterpriseStep),
    @('Morningstar: illustrative marginal return fade starting in P11', $enterpriseStep, $msFade),
    @('GuruFocus: replace owner cash with earnings', $base, $guruEarnings),
    @('GuruFocus: omit excess-asset add-on', $guruEarnings, $guruAssetStep),
    @('GuruFocus: discount at 11 percent', $guruAssetStep, $guruDiscountStep),
    @('GuruFocus: post-year-10 earnings growth of 4 percent', $guruDiscountStep, $guruGrowthStep),
    @('GuruFocus: truncate after year 20', $guruGrowthStep, $guruFiniteStep),
    @('DBS: 10 percent holding-company overlay', $base, $dbsPureDiscount),
    @('UOB: SOTP share denominator', $base, $uobDenominatorStep)
)

$comparisons | Format-List | Out-String
'Bridge | Value before | Value after | Increment per ADS'
foreach ($bridge in $bridges) {
    '{0} | {1:F6} | {2:F6} | {3:+0.000000;-0.000000;0.000000}' -f $bridge[0], $bridge[1], $bridge[2], ($bridge[2] - $bridge[1])
}
$knownP1OtherPretax = ($outsidePretax[0] - $outsideEbit[0] + $outsideInterestExpenseEarly[0]) * $monthsAtStart +
    $outsidePretax[1] - $outsideEbit[1] + $outsideInterestExpenseEarly[1]
[pscustomobject] @{
    RebasedSalesRmb = $rebasedSales -join ' / '; RebasedIncomeRmb = $rebasedIncome -join ' / '
    ImputedQ3Fy29SalesRmb = $revenueQ3Fy29; ImputedFy29IncomeInP2Rmb = $period2IncomeFy29
    KnownEarlyP1OtherPretax = Convert-ToUsdBillion $knownP1OtherPretax
    P1OutsideEbit = Convert-ToUsdBillion (Get-RebasedQuarters $outsideEbit 0 $outsideEbit[4])
    NetNonOperatingAfterDebtNci = $netNonOperating
    DbsTargetPerAdsFixedFx = Convert-HkdToUsd ($dbsTargetHkdOrdinary * 8d)
    UobTargetPerAdsFixedFx = Convert-HkdToUsd ($uobTargetHkdOrdinary * 8d)
    UobSotpNetCashUsd = Convert-HkdToUsd $uobSotpNetCashHkdBillions
    UobSotpTotalDividedBySharesHkd = $uobSotpTotalHkdBillions / $uobOrdinaryBillions
    UobSotpTotalDividedBySharesPerAds = Convert-HkdToUsd ($uobSotpTotalHkdBillions / $uobOrdinaryBillions * 8d)
} | Format-List | Out-String
for ($index = 0; $index -lt $outsideAnnualSales.Count; $index++) {
    $otherPretax = $outsideAnnualEbt[$index] - $outsideAnnualEbit[$index] + $outsideAnnualInterestExpense[$index]
    'FY{0} annual revenue {1:F3}, common {2:F3}, consensus other pretax residual {3:F3}, UOB GAAP minus adjusted {4:F3}' -f `
        ($index + 27), (Convert-ToUsdBillion $outsideAnnualSales[$index]), (Convert-ToUsdBillion $outsideAnnualCommon[$index]),
        (Convert-ToUsdBillion $otherPretax), (Convert-ToUsdBillion ($uobGaapCommon[$index] - $uobAdjustedCommon[$index]))
}
