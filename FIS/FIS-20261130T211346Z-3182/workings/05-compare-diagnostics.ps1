$ErrorActionPreference = 'Stop'

# MarketScreener, Financials, November 30, 2026 snapshot. USD millions.
# Annual and quarterly figures are separate displayed consensus averages.
$street = @{
    RevenueFY27 = [decimal]13553; RevenueFY28 = [decimal]13905
    IncomeFY27 = [decimal]1409; IncomeFY28 = [decimal]1864
    RevenueQ426 = [decimal]3344; RevenueQ427 = [decimal]3436
    IncomeQ426 = [decimal]321.7; IncomeQ427 = [decimal]401.5
    EbitFY27 = [decimal]2411; EbitFY28 = [decimal]2789
    EbitQ426 = [decimal]609.5; EbitQ427 = [decimal]660.9
    IncomeFY26 = [decimal]3007; PublishedEpsFY27 = [decimal]2.623; PublishedEpsFY28 = [decimal]3.398
}
$explicitPeriods = 10
$firmFadeBegins = 6
$swsRate = [decimal]0.10             # Simply Wall St, November 24, Excess Returns Model
$publicBlogRate = [decimal]0.085     # Fundamentalytics, v1.6 November 11, Cash-flow method
$publicBlogGrowth = [decimal]0.025
$transitionTax2026 = [decimal]477

# Load Refute's declarations and calculation functions, leaving its report
# execution and the original DCF files alone.
$auditPath = Join-Path $PSScriptRoot '04-refute-audit.ps1'
$auditSource = Get-Content -LiteralPath $auditPath -Raw
$auditStart = $auditSource.IndexOf('$ErrorActionPreference')
$auditStop = $auditSource.IndexOf("'Dated inputs and opening balance'")
if ($auditStart -lt 0 -or $auditStop -le $auditStart) { throw 'Could not isolate the Refute calculation.' }
$compareWorkRoot = $PSScriptRoot
$auditCalculation = $auditSource.Substring($auditStart,$auditStop-$auditStart)
$auditCalculation = $auditCalculation.Replace('Join-Path $PSScriptRoot','Join-Path $compareWorkRoot')
. ([scriptblock]::Create($auditCalculation))

$compareLabels = @('A','B','C')
$refutedCases = @{}
foreach ($label in $compareLabels) {
    $refutedCases[$label] = Price-Case $label $rate $false $false $true
}
$creditorCase = Price-Distress $rate
$probabilityGoing = 1 - [decimal]$scenarios.D.Probability

function Get-ComparisonPeriods([decimal]$q4First,[decimal]$annualSecond,[decimal]$q4Second,[decimal]$annualThird) {
    ($annualSecond + ($q4First - $q4Second) / 3)
    ($q4Second / 3 + $annualThird * 11 / 12)
}

$streetSales = @(Get-ComparisonPeriods $street.RevenueQ426 $street.RevenueFY27 $street.RevenueQ427 $street.RevenueFY28)
$streetIncome = @(Get-ComparisonPeriods $street.IncomeQ426 $street.IncomeFY27 $street.IncomeQ427 $street.IncomeFY28)
$streetEBIT = @(Get-ComparisonPeriods $street.EbitQ426 $street.EbitFY27 $street.EbitQ427 $street.EbitFY28)
$refutedValue = [decimal]$scenarios.D.Probability * $creditorCase.PerShare
foreach ($label in $compareLabels) {
    $refutedValue += [decimal]$scenarios[$label].Probability * $refutedCases[$label].PerShare
}

'Consensus and gaps in USD millions; EPS on the common model denominator'
for ($j=0;$j -lt 2;$j++) {
    $a = $refutedCases.A.Rows[$j]
    $weightedSales = [decimal]0
    $weightedNI = [decimal]0
    foreach ($label in $compareLabels) {
        $row = $refutedCases[$label].Rows[$j]
        $weight = [decimal]$scenarios[$label].Probability
        $weightedSales += $weight * $row.Revenue
        $weightedNI += $weight * $row.NI
    }
    $scaleGap = ($streetSales[$j] - $a.Revenue) * $a.NI / $a.Revenue
    $totalGap = $streetIncome[$j] - $a.NI
    $unassignedGap = $totalGap - $scaleGap
    Test-Invariant 'Gap sum' ($scaleGap + $unassignedGap) $totalGap
    [pscustomobject][ordered]@{
        Period = $j+1; StreetSales = $streetSales[$j]; StreetIncome = $streetIncome[$j]; StreetEps = $streetIncome[$j]/$published.Shares
        ARevenue = $a.Revenue; ANetIncome = $a.NI; AEPS = $a.NI/$published.Shares
        GoingConcernRevenue = $weightedSales/$probabilityGoing; GoingConcernNI = $weightedNI/$probabilityGoing
        GoingConcernEPS = $weightedNI/$probabilityGoing/$published.Shares
        PartialWeightedRevenue = $weightedSales; PartialWeightedNI = $weightedNI
        NIGap = $totalGap; ScaleGap = $scaleGap; BasisPlusMargin = $unassignedGap
        StreetEBIT = $streetEBIT[$j]; AEBIT = $a.EBIT; EBITGap = $streetEBIT[$j] - $a.EBIT
    } | Format-List
}

function Get-FirmValue([decimal]$discountRate,[decimal]$commonGrowth,
    [switch]$FadeReturn,[switch]$CashFlowTerminal,[switch]$LinearCashFlowFade) {
    $pvWeighted = [decimal]$scenarios.D.Probability * $creditorCase.PerShare
    foreach ($label in $compareLabels) {
        $case = $refutedCases[$label]
        $pvFirm = [decimal]0
        $factor = [decimal]1
        $openingDebt = $bal0.Debt
        $growth = [decimal]$scenarios[$label].Growth
        if ($commonGrowth -ge 0) { $growth = $commonGrowth }
        $previousCashFlow = [decimal]0
        $anchorGrowth = [decimal]0
        for ($j=0;$j -lt $explicitPeriods;$j++) {
            $row = $case.Rows[$j]
            $factor *= 1 + $discountRate
            $afterTaxInterest = $openingDebt * $row.CostDebt * (1 - $normalizedBookTax)
            $cashToFirm = $row.OwnerCash + $afterTaxInterest - $row.Borrowing + $nciIncome
            Test-Invariant 'Unlevered cash flow identity' $cashToFirm ($row.EBIT * (1 - $normalizedBookTax) - $row.Investment)
            $annualRelief = [decimal]0
            if ($row.Period -eq 10) { $annualRelief = Get-GoodwillTaxBenefit 10 }
            $recurringCashFlow = $cashToFirm - $annualRelief
            if ($LinearCashFlowFade) {
                if ($row.Period -eq $firmFadeBegins-1) {
                    if ($previousCashFlow -le 0) { throw 'The cash-flow fade requires a positive prior-year anchor.' }
                    $anchorGrowth = $recurringCashFlow / $previousCashFlow - 1
                }
                if ($row.Period -ge $firmFadeBegins) {
                    $weightToMaturity = [decimal]($row.Period-$firmFadeBegins+1) / ($explicitPeriods-$firmFadeBegins+1)
                    $annualGrowth = $anchorGrowth + ($growth-$anchorGrowth) * $weightToMaturity
                    $recurringCashFlow = $previousCashFlow * (1+$annualGrowth)
                }
            }
            $pvFirm += ($recurringCashFlow + $annualRelief) / $factor
            $previousCashFlow = $recurringCashFlow
            $openingDebt = $row.Debt
        }
        $returnOnNewCapital = $case.TerminalR
        if ($FadeReturn) { $returnOnNewCapital = $discountRate }
        $nopat = $case.Rows[$explicitPeriods-1].EBIT * (1+$growth) * (1-$normalizedBookTax)
        $recurringTerminalCash = $nopat * (1 - $growth/$returnOnNewCapital)
        if ($CashFlowTerminal) { $recurringTerminalCash = $previousCashFlow * (1+$growth) }
        $pvFirm += $recurringTerminalCash / ($discountRate-$growth) / $factor

        # Preserve the finite federal tax benefit in the unlevered bridge.
        for ($period=$explicitPeriods+1;$period -le 15;$period++) {
            $factor *= 1 + $discountRate
            $pvFirm += (Get-GoodwillTaxBenefit $period) / $factor
        }
        $commonValue = $pvFirm + $netBridgeAssets - $bal0.Debt - $fixedFunding - $balanceFiled.NCI
        $flooredValue = [math]::Max([decimal]0,$commonValue/$published.Shares)
        $pvWeighted += [decimal]$scenarios[$label].Probability * $flooredValue
    }
    $pvWeighted
}

function Get-EquityRepresentation([decimal]$discountRate) {
    # Isolate discounting from the FIS policy link between C's r and R.
    $savedReturn = $scenarios.C.Return
    $scenarios.C.Return = $refutedCases.C.TerminalR
    try {
        $pvWeighted = [decimal]$scenarios.D.Probability * $creditorCase.PerShare
        $weightedResidual = $pvWeighted
        foreach ($label in $compareLabels) {
            $case = Price-Case $label $discountRate $false $false $true
            $book = $bal0.Equity
            $residualPV = $book
            $factor = [decimal]1
            foreach ($row in $case.Rows) {
                $factor *= 1 + $discountRate
                $residualPV += ($row.NI - $discountRate * $book) / $factor
                $book = $row.Equity
            }
            $residualPV += $case.TerminalPV - $book / $factor + $case.LateTaxPV + $netBridgeAssets
            $residualPerShare = [math]::Max([decimal]0,$residualPV/$published.Shares)
            Test-Invariant 'Cash flow and equivalent residual income' $residualPerShare $case.PerShare
            $pvWeighted += [decimal]$scenarios[$label].Probability * $case.PerShare
            $weightedResidual += [decimal]$scenarios[$label].Probability * $residualPerShare
        }
        [pscustomobject]@{ Cash = $pvWeighted; Residual = $weightedResidual }
    } finally { $scenarios.C.Return = $savedReturn }
}

[decimal]$sameRateFirm = Get-FirmValue $rate -1
[decimal]$competitiveReturnFirm = Get-FirmValue $rate -1 -FadeReturn
[decimal]$blogDiscountFirm = Get-FirmValue $publicBlogRate -1
[decimal]$commonGrowthFirm = Get-FirmValue $publicBlogRate $publicBlogGrowth
[decimal]$blogTerminalFirm = Get-FirmValue $publicBlogRate $publicBlogGrowth -CashFlowTerminal
[decimal]$blogFadeFirm = Get-FirmValue $publicBlogRate $publicBlogGrowth -CashFlowTerminal -LinearCashFlowFade
$sws = Get-EquityRepresentation $swsRate

'Diagnostics only; weighted effect for each sequential step in USD per share'
[pscustomobject][ordered]@{
    StartingValue = $refutedValue; FirmBasisValue = $sameRateFirm; FirmBasisEffect = $sameRateFirm-$refutedValue
    MorningstarCompetitiveEndpointValue = $competitiveReturnFirm; MorningstarEndpointEffect = $competitiveReturnFirm-$sameRateFirm
    BlogDiscountValue = $blogDiscountFirm; BlogDiscountEffect = $blogDiscountFirm-$sameRateFirm
    BlogCommonGrowthValue = $commonGrowthFirm; BlogCommonGrowthEffect = $commonGrowthFirm-$blogDiscountFirm
    BlogCashFlowTerminalValue = $blogTerminalFirm; BlogCashFlowTerminalEffect = $blogTerminalFirm-$commonGrowthFirm
    BlogLinearFadeValue = $blogFadeFirm; BlogLinearFadeEffect = $blogFadeFirm-$blogTerminalFirm
    SWSEquityRateValue = $sws.Cash; SWSEquityRateEffect = $sws.Cash-$refutedValue
    SWSResidualIncomeValue = $sws.Residual; SWSResidualIncomeEffect = $sws.Residual-$sws.Cash
    StreetFY26NIQuarterMismatch = $filing.CommonIncome[1] + $street.IncomeQ426 - $street.IncomeFY26
    FilingOwnerCashBeforeInterest = $ttm.OperatingCash - $ttm.TotalCapex - $ttm.SBC + $transitionTax2026
    FilingQuarterEndFundedDebt = $openingBookDebt; FilingQuarterEndNetFundedDebt = $openingBookDebt-$balanceFiled.Cash
} | Format-List
