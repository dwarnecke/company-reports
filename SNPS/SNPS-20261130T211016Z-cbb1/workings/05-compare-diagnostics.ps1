$ErrorActionPreference = 'Stop'

# USD millions. MarketScreener annual and quarterly table on November 30, 2026.
$publicFiscal = @{
    2027 = @{ Revenue = [decimal]11040; Income = [decimal]1523; Q1Revenue = [decimal]2690; Q1Income = [decimal]320.1 }
    2028 = @{ Revenue = [decimal]12569; Income = [decimal]2486; Q1Revenue = [decimal]3068; Q1Income = [decimal]550.9 }
    # S&P Global via Simply Wall St, November 27 vintage, published rounded to $0.1bn.
    2029 = @{ Revenue = [decimal]14300; Income = [decimal]2700 }
}
$companyNonGaap = [ordered]@{ AcquiredAmortization = [decimal]8.09; StockCompensation = [decimal]5.08; Restructuring = [decimal]0.39; Tax = [decimal]-2.865 }
$managementShares = [decimal]191
$barclaysMultiple = [decimal]23.5
$barclaysExitPeriod = 2
$barclaysAnchorPeriod = 4
$morningstarFadeYears = 15
$undervaluableWacc = [decimal]0.0922
$undervaluableShares = [decimal]161.68
$undervaluableDebt = [decimal]11410
$undervaluableGrowth = [decimal]0.04
$claudeRate = [decimal]0.09
$claudeBaseMultiple = [decimal]25

# Reuse the Refute calculation and keep its parameters and outcomes unchanged.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null
$valuationRate = $r
$discount = [decimal]1
foreach ($period in 1..2) { $discount /= 1 + [decimal]0.10 }
if ([Math]::Abs([decimal]121 * $discount - [decimal]100) -gt [decimal]'0.00000001') { throw 'Discount test failed.' }
if (([decimal]90 + ([decimal]60 - [decimal]30) / 3) -ne [decimal]100) { throw 'Calendar splice test failed.' }

$publicFiscal[2029].Q1Revenue = $publicFiscal[2028].Q1Revenue * $publicFiscal[2029].Revenue / $publicFiscal[2028].Revenue
$publicFiscal[2029].Q1Income = $publicFiscal[2028].Q1Income * $publicFiscal[2029].Income / $publicFiscal[2028].Income
$scenarios = [ordered]@{}
foreach ($case in $cases) { $scenarios[$case.ID] = Measure-IndependentCase $case $valuationRate }

foreach ($year in 2027..2028) {
    $period = $year - 2026
    $fy = $publicFiscal[$year]
    $next = $publicFiscal[$year + 1]
    $streetSales = $fy.Revenue + ($next.Q1Revenue - $fy.Q1Revenue) / 3
    $streetIncome = $fy.Income + ($next.Q1Income - $fy.Q1Income) / 3
    $mostLikely = $scenarios.A.Rows[$period - 1]
    $modelSales = [decimal]0
    $modelIncome = [decimal]0
    # F has no forecast of continuing operations attributable to the existing common.
    foreach ($case in $cases) {
        $record = $scenarios[$case.ID].Rows[$period - 1]
        $modelSales += $case.Weight * $record.Sales
        $modelIncome += $case.Weight * $record.NI
    }
    $gap = $streetIncome - $mostLikely.NI
    $scale = ($streetSales - $mostLikely.Sales) * ($mostLikely.NI / $mostLikely.Sales)
    Write-Output ('P{0}: consensus {1:F3}, {2:F3}, {3:F4}; weighted {4:F3}, {5:F3}, {6:F4}; A {7:F3}, {8:F3}, {9:F4}' -f $period,$streetSales,$streetIncome,($streetIncome/$shares),$modelSales,$modelIncome,($modelIncome/$shares),$mostLikely.Sales,$mostLikely.NI,($mostLikely.NI/$shares))
    Write-Output ('  consensus minus A net income {0:F3}; scale {1:F3}; unidentified basis plus margin {2:F3}' -f $gap,$scale,($gap-$scale))
}
Write-Output ('FY29 Q1 diagnostic anchors: sales={0:F3}; NI={1:F3}; November added vs FY28: {2:F3}, {3:F3}' -f $publicFiscal[2029].Q1Revenue,$publicFiscal[2029].Q1Income,(($publicFiscal[2029].Q1Revenue-$publicFiscal[2028].Q1Revenue)/3),(($publicFiscal[2029].Q1Income-$publicFiscal[2028].Q1Income)/3))
foreach ($adjustment in $companyNonGaap.GetEnumerator()) {
    Write-Output ('Issuer FY27 EPS reconciliation {0}: {1:F3}/share, {2:F3} million' -f $adjustment.Key,$adjustment.Value,($managementShares*$adjustment.Value))
}

function Measure-Convention {
    param(
        [decimal]$Rate = $valuationRate,
        [decimal]$ShareCount = $shares,
        [switch]$FirmCash,
        [switch]$NoTerminalPremium,
        [int]$FadeYears = 0,
        [decimal]$FixedGrowth = -1,
        [decimal]$FixedNetDebt = -1,
        [ValidateSet('Gordon','CashMultiple','EarningsMultiple')][string]$ExitMethod = 'Gordon',
        [int]$ExitPeriod = 10,
        [switch]$ExitMultipleOnly
    )

    $weightedValue = [decimal]0
    foreach ($case in $cases) {
        $scenario = $scenarios[$case.ID]
        $factor = [decimal]1
        $flowPv = [decimal]0
        foreach ($period in 1..$ExitPeriod) {
            $row = $scenario.Rows[$period - 1]
            $flow = $row.CashFlow
            if ($FirmCash) { $flow += $row.Interest * (1 - $row.BookTaxRate) - $row.DebtFlow }
            $factor /= 1 + $Rate
            $flowPv += $flow * $factor
        }

        $last = $scenario.Rows[$ExitPeriod - 1]
        $g = $case.G
        if ($FixedGrowth -ge 0) { $g = $FixedGrowth }
        $return = $valuationRate
        if ($null -ne $case.R) { $return = $case.R }
        $perpetualReturn = $return
        if ($NoTerminalPremium) { $perpetualReturn = $Rate }

        $nopat = $last.EBIT * (1 - $last.BookTaxRate)
        for ($year = 1; $year -le $FadeYears; $year++) {
            $nopat *= 1 + $g
            $periodReturn = $return + ($perpetualReturn - $return) * $year / $FadeYears
            $flow = $nopat * (1 - $g / $periodReturn)
            $factor /= 1 + $Rate
            $flowPv += $flow * $factor
        }

        $terminalNopat = $nopat * (1 + $g)
        $reinvestment = $terminalNopat * $g / $perpetualReturn
        $terminalFlow = $terminalNopat - $reinvestment
        if (-not $FirmCash) { $terminalFlow += $l * $reinvestment - $last.Debt * $last.DebtRate * (1 - $last.BookTaxRate) }
        $continuation = $terminalFlow / ($Rate - $g)
        if ($ExitMethod -eq 'CashMultiple') { $continuation = $barclaysMultiple * $scenario.Rows[$barclaysAnchorPeriod - 1].CashFlow }
        if ($ExitMethod -eq 'EarningsMultiple') { $continuation = $claudeBaseMultiple * $scenario.Rows[3].NI }
        if ($ExitMultipleOnly) { $flowPv = [decimal]0 }
        $extra = $excess
        if ($FirmCash) { $extra -= $openDebt }
        if ($FixedNetDebt -ge 0) { $extra = -$FixedNetDebt }
        $raw = ($flowPv + $continuation * $factor + $extra) / $ShareCount
        $weightedValue += $case.Weight * [Math]::Max([decimal]0,$raw)
    }
    $weightedValue
}

function Write-BridgeStep([string]$Label,[decimal]$Before,[decimal]$After) {
    Write-Output ('{0}: level {1:F4}, increment {2:+0.0000;-0.0000;0.0000}' -f $Label,$After,($After-$Before))
}

$origin = Measure-Convention
if ([Math]::Abs($origin - [decimal]270.77077168) -gt [decimal]0.000001) { throw "Refute value did not reconcile: $origin" }
$firm = Measure-Convention -FirmCash
$firmMature = Measure-Convention -FirmCash -NoTerminalPremium
$firmFade = Measure-Convention -FirmCash -NoTerminalPremium -FadeYears $morningstarFadeYears
Write-BridgeStep 'Morningstar, firm cash and debt bridge' $origin $firm
Write-BridgeStep 'Morningstar, terminal return at discount rate' $firm $firmMature
Write-BridgeStep 'Morningstar, generic 15-year interim fade proxy' $firmMature $firmFade

$uRate = Measure-Convention -FirmCash -Rate $undervaluableWacc
$uShares = Measure-Convention -FirmCash -Rate $undervaluableWacc -ShareCount $undervaluableShares
$uDebt = Measure-Convention -FirmCash -Rate $undervaluableWacc -ShareCount $undervaluableShares -FixedNetDebt $undervaluableDebt
$uGrowth = Measure-Convention -FirmCash -Rate $undervaluableWacc -ShareCount $undervaluableShares -FixedNetDebt $undervaluableDebt -FixedGrowth $undervaluableGrowth
Write-BridgeStep 'Undervaluable, firm basis' $origin $firm
Write-BridgeStep 'Undervaluable, WACC' $firm $uRate
Write-BridgeStep 'Undervaluable, shares' $uRate $uShares
Write-BridgeStep 'Undervaluable, net debt' $uShares $uDebt
Write-BridgeStep 'Undervaluable, long-term growth' $uDebt $uGrowth

$barclaysGordon = Measure-Convention -ExitPeriod $barclaysExitPeriod
$barclaysMultipleValue = Measure-Convention -ExitMethod CashMultiple -ExitPeriod $barclaysExitPeriod
$barclaysExitOnly = Measure-Convention -ExitMethod CashMultiple -ExitPeriod $barclaysExitPeriod -ExitMultipleOnly
Write-BridgeStep 'Barclays, horizon to P2' $origin $barclaysGordon
Write-BridgeStep 'Barclays, multiple on P4 owner-flow proxy' $barclaysGordon $barclaysMultipleValue
Write-BridgeStep 'Barclays, target only (remove explicit cashflows)' $barclaysMultipleValue $barclaysExitOnly

$claudeDiscount = Measure-Convention -Rate $claudeRate
$claudeHorizon = Measure-Convention -Rate $claudeRate -ExitPeriod 4
$claudeMultiple = Measure-Convention -Rate $claudeRate -ExitPeriod 4 -ExitMethod EarningsMultiple
$claudeExitOnly = Measure-Convention -Rate $claudeRate -ExitPeriod 4 -ExitMethod EarningsMultiple -ExitMultipleOnly
Write-BridgeStep 'Claude Trader, discount rate' $origin $claudeDiscount
Write-BridgeStep 'Claude Trader, horizon to P4' $claudeDiscount $claudeHorizon
Write-BridgeStep 'Claude Trader, earnings multiple using run EPS' $claudeHorizon $claudeMultiple
Write-BridgeStep 'Claude Trader, exit multiple only' $claudeMultiple $claudeExitOnly
