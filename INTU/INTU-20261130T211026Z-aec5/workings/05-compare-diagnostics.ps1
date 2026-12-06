# Dollar amounts and shares are in millions except where marked per share.
# MarketScreener UK, Projected Income Statement, annual and quarterly panels.
# FY27 Q1 is the October 2026 Form 10-Q actual. Subsequent entries are estimates.
$annualSales = [decimal[]](23170, 25090, 26865)
$annualIncome = [decimal[]](5449, 6111, 6828)
$firstQuarterSales = [decimal[]](4354, 4775, 5284)
$firstQuarterIncome = [decimal[]](695, 683.1, 932)
$secondQuarterSales = [decimal[]](4945, 5416)
$secondQuarterIncome = [decimal[]](692.9, 822.4)

# FY26 Q2 Form 10-Q and FY27 Q1 fact sheet for the reference seasonal mix.
$referenceQuarterSales = [decimal]4651
$referenceTaxSales = [decimal]581
$referenceProTaxSales = [decimal]290
$novemberTaxFraction = [decimal]0.12
$novemberProTaxFraction = [decimal]0.14
$novemberOtherFraction = [decimal]1 / 3
$novemberIncomeFraction = [decimal]0.25

# Refute outcome probabilities and published rounded weighted value.
$probabilities = [ordered]@{ A = [decimal]0.50; B = [decimal]0.20; C = [decimal]0.20; D = [decimal]0.09; E = [decimal]0.01 }
$refuteWeightedRounded = [decimal]373.68
$refuteRestructuringValue = [decimal]0

# Published Slate Finch conventions and sourced October balance-sheet cash.
$slateDiscount = [decimal]0.096
$slateGrowth = [decimal]0.025
$octoberCashOnly = [decimal]4042
# October Form 10-Q cover, November 12, under Slate Finch's cover-count convention.
$octoberCoverShares = [decimal]264.015

# Intuit's October Form 10-Q and fiscal 2026 Form 10-K, Cost of Revenue.
$quarterCostOfRevenue = [decimal]1050
$priorQuarterCostOfRevenue = [decimal]883
$fiscalCostOfRevenue = [decimal]4253

# Aardvark Labs, FQ1 recap, Valuation. This is a multiple check on model EPS.
$aardvarkMultiple = [decimal]15

$audit = Get-Content -LiteralPath (Join-Path $PSScriptRoot '04-refute-audit.ps1') -Raw
$start = $audit.IndexOf('$ErrorActionPreference')
$stop = $audit.IndexOf("'REBUILT BASELINE'")
if ($start -lt 0 -or $stop -le $start) { throw 'Could not locate the refute valuation engine.' }
$compareWorkings = $PSScriptRoot
$auditCore = $audit.Substring($start, $stop - $start).Replace('$PSScriptRoot', '$compareWorkings')
. ([scriptblock]::Create($auditCore))
Reconcile (Total $probabilities.Values) 1 'Outcome mass'

function Get-ComparableValue([decimal]$Rate, [bool]$FirmCashFlow, $UniformGrowth, [bool]$MatureTerminal, [decimal]$AssetCredit) {
    $aggregate = $probabilities.E * $refuteRestructuringValue
    foreach ($id in $comparedCases.Keys) {
        $case = $comparedCases[$id].Clone()
        if ($null -ne $UniformGrowth) { $case.G = [decimal]$UniformGrowth }
        $scenario = Get-Scenario $case $Rate $revisedDealIncomeTax $true $false
        $explicitPv = $scenario.PV
        $terminalOwnerFlow = $scenario.P11Owner
        $openingNetDebtAdjustment = [decimal]0
        $periodTenDiscount = Discount-Factor $Rate 10
        if ($FirmCashFlow) {
            $explicitPv = [decimal]0
            foreach ($period in $scenario.Schedule) {
                $firmCash = $period.Owner + $period.Interest * (1 - $flatTax) - $period.Borrow
                $explicitPv += $firmCash / (Discount-Factor $Rate $period.P)
            }
            $terminalOwnerFlow = $scenario.P11Nopat - $scenario.P11Invest
            $openingNetDebtAdjustment = $openDebt
        }
        if ($MatureTerminal) {
            $matureInvestment = $case.G * $scenario.P11Nopat / $Rate
            $investmentChange = $matureInvestment - $scenario.P11Invest
            if ($FirmCashFlow) {
                $terminalOwnerFlow -= $investmentChange
            } else {
                $terminalOwnerFlow -= (1 - $targetDebtFraction) * $investmentChange
            }
        }
        $terminalPv = $terminalOwnerFlow / ($Rate - $case.G) / $periodTenDiscount
        $caseValue = ($explicitPv + $terminalPv + $scenario.SalePV + $AssetCredit - $openingNetDebtAdjustment) / $shareCount
        $aggregate += $probabilities[$id] * [math]::Max([decimal]0, [decimal]$caseValue)
    }
    return $aggregate
}

function Show-Bridge([string]$Step, [decimal]$Value, [decimal]$Previous) {
    [pscustomobject]@{ Step = $Step; WeightedValue = $Value; Effect = $Value - $Previous }
}

$comparedCases = [ordered]@{}
$modelSeries = [ordered]@{}
foreach ($id in $cases.Keys) {
    $comparedCases[$id] = Get-CaseConsistentDrivers $id $cases[$id]
    $modelSeries[$id] = Get-Scenario $comparedCases[$id] $valuationRate $revisedDealIncomeTax $true $false
}
$modelBaseline = Get-ComparableValue $valuationRate $false $null $false $freeAssets
Reconcile ([decimal][math]::Round($modelBaseline, 2)) $refuteWeightedRounded 'Post-refute weighted equity value'

$novemberSalesFraction = (($referenceQuarterSales - $referenceTaxSales - $referenceProTaxSales) * $novemberOtherFraction +
    $referenceTaxSales * $novemberTaxFraction + $referenceProTaxSales * $novemberProTaxFraction) / $referenceQuarterSales
$secondQuarterSales += $secondQuarterSales[1] * $annualSales[2] / $annualSales[1]
$secondQuarterIncome += $secondQuarterIncome[1] * $annualIncome[2] / $annualIncome[1]

"Valuation rate: $valuationRate | shares: $shareCount | baseline: $modelBaseline"
"November revenue fraction: $novemberSalesFraction | November income fraction: $novemberIncomeFraction"
"Trailing revenue: $($trailing.Revenue) | operating income: $($trailing.OperatingIncome) | net income: $($trailing.NetIncome)"
$grossMargin = 1 - $quarterCostOfRevenue / $history.Revenue[3]
$priorGrossMargin = 1 - $priorQuarterCostOfRevenue / $history.Revenue[4]
$fiscalGrossMargin = 1 - $fiscalCostOfRevenue / $history.Revenue[0]
$modeledGrossMargin = 1 - $modelSeries.A.Schedule[0].COGS / $modelSeries.A.Schedule[0].Revenue
"Gross margins, October actual, October prior year, FY26 actual and A period 1: $grossMargin | $priorGrossMargin | $fiscalGrossMargin | $modeledGrossMargin"
'Annual and quarterly consensus inputs with fiscal year ending July 31'
$phasing = for ($i = 0; $i -lt 3; $i++) {
    [pscustomobject]@{
        FY = 2027 + $i; AnnualSales = $annualSales[$i]; AnnualIncome = $annualIncome[$i]
        Q1Sales = $firstQuarterSales[$i]; Q1Income = $firstQuarterIncome[$i]
        Q2Sales = $secondQuarterSales[$i]; Q2Income = $secondQuarterIncome[$i]
        NovSales = $secondQuarterSales[$i] * $novemberSalesFraction
        NovIncome = $secondQuarterIncome[$i] * $novemberIncomeFraction
    }
}
$phasing | Format-Table -AutoSize | Out-String -Width 240

$comparison = @()
$gaps = for ($i = 0; $i -lt 2; $i++) {
    $next = $i + 1
    $from = $phasing[$i]
    $to = $phasing[$next]
    $sales = $from.AnnualSales - $from.Q1Sales - $from.NovSales + $to.Q1Sales + $to.NovSales
    $income = $from.AnnualIncome - $from.Q1Income - $from.NovIncome + $to.Q1Income + $to.NovIncome
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($id in $modelSeries.Keys) {
        $line = $modelSeries[$id].Schedule[$i]
        $weightedSales += $probabilities[$id] * $line.Revenue
        $weightedIncome += $probabilities[$id] * $line.NI
    }
    $mostLikely = $modelSeries.A.Schedule[$i]
    $comparison += [pscustomobject]@{ P = $next; Series = 'Rebased consensus'; Revenue = $sales; Income = $income; EPS = $income / $shareCount }
    $comparison += [pscustomobject]@{ P = $next; Series = 'Weighted going-concern contribution, 99% mass'; Revenue = $weightedSales; Income = $weightedIncome; EPS = $weightedIncome / $shareCount }
    $comparison += [pscustomobject]@{ P = $next; Series = 'Embedded Workflows, A'; Revenue = $mostLikely.Revenue; Income = $mostLikely.NI; EPS = $mostLikely.NI / $shareCount }
    $incomeGap = $income - $mostLikely.NI
    $scaleGap = ($sales - $mostLikely.Revenue) * $mostLikely.NI / $mostLikely.Revenue
    [pscustomobject]@{ P = $next; IncomeGap = $incomeGap; Scale = $scaleGap; BasisAndMargin = $incomeGap - $scaleGap }
}
$comparison | Format-Table -AutoSize | Out-String -Width 220
$gaps | Format-Table -AutoSize | Out-String -Width 220

$morningstarFirm = Get-ComparableValue $valuationRate $true $null $false $freeAssets
$morningstarMature = Get-ComparableValue $valuationRate $true $null $true $freeAssets
$slateRateOnly = Get-ComparableValue $slateDiscount $true $null $false $freeAssets
$slateLongTermGrowth = Get-ComparableValue $slateDiscount $true $slateGrowth $false $freeAssets
$slateMature = Get-ComparableValue $slateDiscount $true $slateGrowth $true $freeAssets
$slateCash = Get-ComparableValue $slateDiscount $true $slateGrowth $true $octoberCashOnly
$slateShares = $slateCash * $shareCount / $octoberCoverShares
Reconcile ($slateCash - $slateMature) (($octoberCashOnly - $freeAssets) * (1 - $probabilities.E) / $shareCount) 'Cash bridge'
$aardvarkComparison = $aardvarkMultiple * $comparison[1].EPS
$bridges = @(
    (Show-Bridge 'Morningstar: company cash flow' $morningstarFirm $modelBaseline),
    (Show-Bridge 'Morningstar: mature return after year 10' $morningstarMature $morningstarFirm),
    (Show-Bridge 'Slate Finch: company cash flow' $morningstarFirm $modelBaseline),
    (Show-Bridge 'Slate Finch: published discount rate' $slateRateOnly $morningstarFirm),
    (Show-Bridge 'Slate Finch: published perpetual growth rate' $slateLongTermGrowth $slateRateOnly),
    (Show-Bridge 'Slate Finch: terminal return equals discount rate' $slateMature $slateLongTermGrowth),
    (Show-Bridge 'Slate Finch: October cash-only credit' $slateCash $slateMature),
    (Show-Bridge 'Slate Finch: November 12 cover share count' $slateShares $slateCash),
    (Show-Bridge 'Aardvark: 15 times model P1 EPS contribution' $aardvarkComparison $modelBaseline)
)
$bridges | Format-Table -AutoSize | Out-String -Width 220
