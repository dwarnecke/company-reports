$ErrorActionPreference = 'Stop'

# USD millions and million shares. MarketScreener, Projected Income Statement, Nov 30 2026 snapshot.
# Ordered Q4 2026, FY2027, FY2028. Net income is the series that ties historical filing net income.
$street = @{ Revenue=8916d,35921d,37529d; NetIncome=1149d,4621d,4642d }
$decemberQuarterShare = .36d
$decemberFiscalShare = .095d
$annualRemainder = 1d - $decemberFiscalShare
$weights = [ordered]@{ A=.30d; B=.35d; C=.10d; D=.20d; E=.04d; F=.01d }
$openingCashYield = .03d
$tax = .205d
$corporateCashAndShortInvestments = 7160d + 3120d
$carryingDebtExcludingLeases = 2533d + 10939d
$fundamentalyticsShares = 858d
$fundamentalyticsCostOfCapital = .085d
$fundamentalyticsGrowth = .025d
$alCostOfEquity = .1217d
$alTerminalGrowth = .02d
$alHorizon = 5
$moschovakisMultiple = 13d
$aardvarkMultiple = 10.25d
$aardvarkShares = 800d
$aardvarkQuarterRevenue = 9630d
$quarterRevenuePriorYear = 8676d
$nineMonthRevenue = 25619d
$quarterlyDeclaredDividend = .14d
$historical = @{ FY25CFO=6416d; FY25Capex=852d; NineMonthCFO26=4709d; NineMonthCFO25=4032d; NineMonthCapex26=600d; NineMonthCapex25=658d }

function Sum([decimal[]]$Values) {
    $result = 0d
    foreach ($value in $Values) { $result += $value }
    $result
}

function Confirm([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt .00000001d) { throw "$Label failed ($Actual / $Expected)." }
}

Confirm (121d / (1.1d * 1.1d)) 100d 'Two-period decimal discount check'
Confirm (Sum @($weights.Values)) 1d 'Probability check'
$refute = & (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | ConvertFrom-Json
$rate = [decimal]$refute.Rate
$shares = [decimal]$refute.Shares
$excess = [decimal]$refute.Surplus
$openingDebt = [decimal]$refute.StartDebt
$debtShare = [decimal]$refute.DebtShare
$base = [decimal]$refute.CorrectedWeighted
$scenarios = $refute.Corrected
$plainFcfFY25 = $historical.FY25CFO - $historical.FY25Capex
$plainFcfTtm = $plainFcfFY25 + ($historical.NineMonthCFO26 - $historical.NineMonthCFO25) - ($historical.NineMonthCapex26 - $historical.NineMonthCapex25)
$netFinancialAssetsOutside = $corporateCashAndShortInvestments - $carryingDebtExcludingLeases
$dividendDollars = 4d * $quarterlyDeclaredDividend * $shares

function Get-Comparison([int]$YearIndex) {
    $weight = $decemberFiscalShare
    if ($YearIndex -eq 0) { $weight = $decemberQuarterShare }
    $values = [ordered]@{}
    foreach ($metric in 'Revenue','NetIncome') {
        $modelMetric = $metric
        if ($metric -eq 'NetIncome') { $modelMetric = 'NI' }
        $consensus = $weight * $street[$metric][$YearIndex] + $annualRemainder * $street[$metric][$YearIndex + 1]
        $known = Sum @(foreach ($id in 'A','B','C','D','E') {
            $row = $scenarios.$id.Rows[$YearIndex]
            $weights[$id] * [decimal]$row.$modelMetric
        })
        # F specifies a year-three recovery only. For the full-weight diagnostic use D before F's failure.
        $weighted = $known + $weights.F * [decimal]$scenarios.D.Rows[$YearIndex].$modelMetric
        $values[$metric] = @{ Consensus=$consensus; KnownWeighted=$known; Weighted=$weighted; Merchant=[decimal]$scenarios.B.Rows[$YearIndex].$modelMetric }
    }
    $sales = $values.Revenue
    $income = $values.NetIncome
    $margin = $income.Merchant / $sales.Merchant
    $scale = ($sales.Consensus - $sales.Merchant) * $margin
    $gap = $income.Consensus - $income.Merchant
    [pscustomobject]@{
        Period=$YearIndex + 1; Revenue=$sales; NetIncome=$income
        EPS=@{ Consensus=$income.Consensus/$shares; Weighted=$income.Weighted/$shares; Merchant=$income.Merchant/$shares }
        MerchantNetMargin=$margin; NetIncomeGap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale
    }
}

function Get-BridgeValue($Settings) {
    # Bridge conventions apply to standalone A-D. Sale and distress retain their event valuations.
    $weighted = $weights.E * [decimal]$scenarios.E.Value + $weights.F * [decimal]$scenarios.F.Value
    foreach ($id in 'A','B','C','D') {
        $case = $scenarios.$id
        $basis = $Settings.Basis
        if ($basis -eq 'ForwardEarnings') {
            $raw = $Settings.Multiple * [decimal]$case.Rows[0].NI / $Settings.Shares
            $weighted += $weights[$id] * [math]::Max(0d,$raw)
            continue
        }
        if ($basis -eq 'YearOneExit') {
            $distribution = [decimal]$case.Rows[0].Owner
            if ($Settings.DividendOnly) { $distribution = $dividendDollars }
            $raw = ($distribution + $Settings.Multiple * [decimal]$case.Rows[0].NI) / (1d + $Settings.Rate) / $Settings.Shares
            $weighted += $weights[$id] * [math]::Max(0d,$raw)
            continue
        }
        $discount = 1d
        $pv = 0d
        $priorDebt = $openingDebt
        for ($i=0; $i -lt $Settings.Horizon; $i++) {
            $row = $case.Rows[$i]
            $owner = [decimal]$row.Owner
            if ($basis -eq 'Firm') {
                $taxRate = $tax
                if ($i -eq 0) { $taxRate = (11d * $tax + .195d) / 12d }
                $owner += $priorDebt * [decimal]$row.DebtRate * (1d - $taxRate) - [decimal]$row.Borrowing
            }
            if ($basis -eq 'Earnings') { $owner = [decimal]$row.NI }
            $discount /= 1d + $Settings.Rate
            $pv += $discount * $owner
            $priorDebt = [decimal]$row.Debt
        }
        $g = [decimal]$case.G
        if ($Settings.TerminalGrowth -ge 0d) { $g = $Settings.TerminalGrowth }
        $newCapitalReturn = [decimal]$case.R
        if ($Settings.ReturnToCost) { $newCapitalReturn = $Settings.Rate }
        $nopat = [decimal]$row.EBIT * (1d + $g) * (1d - $tax)
        $afterTaxFinancingInterest = $priorDebt * [decimal]$row.DebtRate * (1d - $tax)
        $income = $nopat + [decimal]$row.Cash * $openingCashYield * (1d - $tax) - $afterTaxFinancingInterest
        $investment = $nopat * $g / $newCapitalReturn
        $terminalCF = $income - $investment + $debtShare * $investment
        $financialAssets = $excess
        if ($basis -eq 'Firm') {
            $terminalCF = $income + $afterTaxFinancingInterest - $investment
            $financialAssets -= $openingDebt
            if ($Settings.UseOutsideNetAssets) { $financialAssets = $netFinancialAssetsOutside }
        }
        if ($basis -eq 'Earnings') { $terminalCF = $income }
        if ($Settings.RemoveExcess) { $financialAssets = 0d }
        $pv += $discount * $terminalCF / ($Settings.Rate - $g)
        $weighted += $weights[$id] * [math]::Max(0d,($pv + $financialAssets) / $Settings.Shares)
    }
    $weighted
}

function Get-Bridge([string]$Name, [System.Collections.IDictionary[]]$Steps) {
    $settings = @{
        Rate=$rate; Horizon=10; TerminalGrowth=-1d; Basis='Owner'; ReturnToCost=$false
        RemoveExcess=$false; Multiple=0d; DividendOnly=$false; Shares=$shares; UseOutsideNetAssets=$false
    }
    $previous = Get-BridgeValue $settings
    Confirm $previous $base "$Name opening value"
    foreach ($step in $Steps) {
        foreach ($key in $step.Keys) {
            if ($key -ne 'Label') { $settings[$key] = $step[$key] }
        }
        $current = Get-BridgeValue $settings
        [pscustomobject]@{ Method=$Name; Step=$step.Label; Effect=$current-$previous; Result=$current }
        $previous = $current
    }
}

$bridges = @(
    Get-Bridge 'Morningstar' @(
        @{ Label='Enterprise cash flow and opening debt deduction, at common rate'; Basis='Firm' }
        @{ Label='Fresh capital earns the proxy cost of capital from period 11'; ReturnToCost=$true }
        @{ Label='Illustrative five-year lower end of the explicit forecast range'; Horizon=5 }
    )
    Get-Bridge 'A.L. Capital Advisory' @(
        @{ Label='Use the published base discount rate'; Rate=$alCostOfEquity }
        @{ Label='Cut explicit forecast to five years'; Horizon=$alHorizon }
        @{ Label='Use 2 percent terminal growth'; TerminalGrowth=$alTerminalGrowth }
        @{ Label='Use model net earnings instead of owner distributions'; Basis='Earnings' }
        @{ Label='Remove separate excess asset add-on'; RemoveExcess=$true }
    )
    Get-Bridge 'Moschovakis Capital' @(
        @{ Label='Capitalize run period-1 normalized earnings at 13 times'; Basis='ForwardEarnings'; Multiple=$moschovakisMultiple }
    )
    Get-Bridge 'Aardvark Labs' @(
        @{ Label='One-year exit at 10.25 times run period-1 earnings'; Basis='YearOneExit'; Multiple=$aardvarkMultiple }
        @{ Label='Explicit payout limited to annualized declared dividend'; DividendOnly=$true }
        @{ Label='Use 800 million shares for the standalone component'; Shares=$aardvarkShares }
    )
    Get-Bridge 'Fundamentalytics' @(
        @{ Label='Enterprise cash flow and opening debt deduction, at common rate'; Basis='Firm' }
        @{ Label='Use 8.5 percent discount rate'; Rate=$fundamentalyticsCostOfCapital }
        @{ Label='Use 2.5 percent terminal growth'; TerminalGrowth=$fundamentalyticsGrowth }
        @{ Label='Use cash plus short investments less book debt'; UseOutsideNetAssets=$true }
        @{ Label='Use the published 858 million diluted shares'; Shares=$fundamentalyticsShares }
    )
    Get-Bridge 'Fair Price Index DCF leg' @(
        @{ Label='Enterprise cash flow and opening debt deduction with common rate and ten-year horizon'; Basis='Firm' }
    )
)
[pscustomobject]@{
    Base=$base; Shares=$shares; KnownScenarioProbability=1d-$weights.F; Consensus=@(Get-Comparison 0; Get-Comparison 1)
    FiledCashAndShortInvestments=$corporateCashAndShortInvestments; FiledCarryingDebt=$carryingDebtExcludingLeases
    Fiscal25PlainFCF=$plainFcfFY25; TTMPlainFCF=$plainFcfTtm
    ModelQ4NominalGrowth=[decimal]$refute.Q4Revenue/$quarterRevenuePriorYear-1d
    AardvarkQ4NominalGrowth=$aardvarkQuarterRevenue/$quarterRevenuePriorYear-1d
    AardvarkImpliedFY26Revenue=$aardvarkQuarterRevenue+$nineMonthRevenue
    Bridges=$bridges
} | ConvertTo-Json -Depth 6
