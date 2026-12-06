$ErrorActionPreference = 'Stop'

# Financial amounts in USD millions. Outside inputs are for comparisons only.
# MarketScreener Financial Calendar, annual and quarterly Forecast rows.
# S&P Global via Simply Wall St Future Growth provides annual earnings precision.
$consensus = @{
    Sales = [decimal[]]@(9337,9719,10578)
    Income = [decimal[]]@(463.7,376.0,394.9)
    EPS = [decimal[]]@(4.92,4.17,4.60)
    Q4Sales = [decimal[]]@(2387,2352)
    Q4Income = [decimal[]]@(56.9,46.9)
    Q4EPS = [decimal[]]@(0.62,0.54)
    FirstThreeSales28 = [decimal[]]@(2660,2669,2651)
    FirstThreeIncome28 = [decimal[]]@(135,121,96.9)
    FirstThreeSales27 = [decimal[]]@(2457,2470,2465)
    FirstThreeIncome27 = [decimal[]]@(130,103,93.9)
}
$simplyWallSt = @{ Rate = [decimal]0.0776; G = [decimal]0.0391; Terminal = [decimal]12600; LastFlow = [decimal]466.8 }
$mch = @{ Rate = [decimal]0.08; Horizon = 5; Multiple = [decimal]11; Shares = [decimal]96; NetDebt = [decimal]1810 }
$alpha = @{ Rate = [decimal]0.086; Horizon = 5; Multiple = [decimal]0.7 }
$macroaxis = @{ Rate = [decimal]0.0695; Horizon = 5; G = [decimal]0.01; Shares = [decimal]98.7; NetDebt = [decimal]1690 }

$refutePath = Join-Path $PSScriptRoot '04-refute-valuation.ps1'
$null = . $refutePath
$correctedExcess = $excessBefore + $deposited - $excise
$goingConcern = @{}
$projectedWeight = [decimal]0
foreach ($caseId in $ids) {
    $goingConcern[$caseId] = Evaluate $caseId $rate $L $correctedExcess $true
    $projectedWeight += $probability[$caseId]
}

function December-Stub([int]$Year, [decimal]$Quarter, [decimal]$Extra = 0) {
    $endExclusive = (Fiscal-Close $Year).AddDays(1)
    $decemberDays = [decimal]($endExclusive - [datetime]::new($Year,12,1)).Days
    $yearDays = ($endExclusive - (Fiscal-Close ($Year - 1)).AddDays(1)).Days
    $extraDays = [decimal]($yearDays - 364)
    return ($Quarter - $Extra) * ($decemberDays - $extraDays) / [decimal]91 + $Extra
}

if ((December-Stub 2027 ([decimal]91)) -ne [decimal]33) { throw 'Known stub calculation failed.' }
$q4Sales28 = $consensus.Sales[2] - (Sum-Decimal $consensus.FirstThreeSales28)
$q4Income28 = $consensus.Income[2] - (Sum-Decimal $consensus.FirstThreeIncome28)
$extraIncome26 = $guidance.ExtraEBIT * ([decimal]1 - $tax)
$salesStub = @(
    (December-Stub 2026 $consensus.Q4Sales[0] $guidance.ExtraSales),
    (December-Stub 2027 $consensus.Q4Sales[1]),
    (December-Stub 2028 $q4Sales28)
)
$incomeStub = @(
    (December-Stub 2026 $consensus.Q4Income[0] $extraIncome26),
    (December-Stub 2027 $consensus.Q4Income[1]),
    (December-Stub 2028 $q4Income28)
)
'Forecast fiscal year | December onward sales | December onward net income'
for ($i = 0; $i -lt 3; $i++) {
    'FY{0} | {1:F6} | {2:F6}' -f (2026 + $i),$salesStub[$i],$incomeStub[$i]
}
'Published FY26-28 fiscal EPS {0} / {1} / {2}; stand-alone Q4 FY26-27 EPS {3} / {4}' -f `
    $consensus.EPS[0],$consensus.EPS[1],$consensus.EPS[2],$consensus.Q4EPS[0],$consensus.Q4EPS[1]
'Fiscal 2028 inferred Q4 sales {0:F3}, earnings {1:F3}; FY2027 annual less summed standalone quarters sales {2:F3}, earnings {3:F3}' -f `
    $q4Sales28,$q4Income28,($consensus.Sales[1] - (Sum-Decimal $consensus.FirstThreeSales27) - $consensus.Q4Sales[1]), `
    ($consensus.Income[1] - (Sum-Decimal $consensus.FirstThreeIncome27) - $consensus.Q4Income[1])

for ($i = 0; $i -lt 2; $i++) {
    $sales = $salesStub[$i] + $consensus.Sales[$i + 1] - $salesStub[$i + 1]
    $income = $incomeStub[$i] + $consensus.Income[$i + 1] - $incomeStub[$i + 1]
    $mostLikely = $goingConcern.B.Rows[$i]
    $sumSales = [decimal]0
    $sumIncome = [decimal]0
    foreach ($caseId in $ids) {
        $sumSales += $probability[$caseId] * $goingConcern[$caseId].Rows[$i].Sales
        $sumIncome += $probability[$caseId] * $goingConcern[$caseId].Rows[$i].NI
    }
    $marginB = $mostLikely.NI / $mostLikely.Sales
    $gap = $income - $mostLikely.NI
    $scale = ($sales - $mostLikely.Sales) * $marginB
    'Period {0} consensus sales {1:F6}, income {2:F6}, EPS {3:F6}' -f ($i + 1),$sales,$income,($income/$shares)
    'Period {0} B sales {1:F6}, income {2:F6}, EPS {3:F6}, margin {4:P4}' -f `
        ($i + 1),$mostLikely.Sales,$mostLikely.NI,($mostLikely.NI/$shares),$marginB
    'Period {0} weighted contributions A-C sales {1:F6}, income {2:F6}, EPS {3:F6}' -f `
        ($i + 1),$sumSales,$sumIncome,($sumIncome/$shares)
    'Period {0} conditional A-C sales {1:F6}, income {2:F6}, EPS {3:F6}' -f `
        ($i + 1),($sumSales/$projectedWeight),($sumIncome/$projectedWeight),($sumIncome/$projectedWeight/$shares)
    'Period {0} gap {1:F6}, scale {2:F6}, combined unallocated margin and basis {3:F6}' -f ($i + 1),$gap,$scale,($gap - $scale)
}

# Each provider starts from corrected valuation. A bridge step changes one setting.
# Keep the base new-capital return fixed for the discount-only steps.
$baseSettings = @{
    Rate = $rate; Horizon = 10; CashBasis = 'Equity'; Terminal = 'Reinvestment'
    G = $null; Multiple = [decimal]0; Shares = $shares; Surplus = $correctedExcess
}

function Bridge-Value([hashtable]$Settings) {
    $total = [decimal]0
    foreach ($caseId in $ids) {
        $model = $goingConcern[$caseId]
        $case = $cases[$caseId]
        $accountingYear = $Settings.Horizon
        $pv = [decimal]0
        for ($year = 1; $year -le $accountingYear; $year++) {
            $row = $model.Rows[$year - 1]
            $flow = $row.Owner
            if ($Settings.CashBasis -eq 'Firm') { $flow = $row.EBIT * ([decimal]1 - $tax) - $row.Investment }
            $pv += $flow * (Discount $Settings.Rate $year)
        }
        $growth = $case.G
        if ($null -ne $Settings.G) { $growth = $Settings.G }
        $last = $model.Rows[$accountingYear - 1]
        $assets = $Settings.Surplus
        if ($Settings.CashBasis -eq 'Firm') { $assets -= $debt0 }
        switch ($Settings.Terminal) {
            'Reinvestment' {
                $operating = $last.EBIT * ([decimal]1 - $tax) * ([decimal]1 + $growth)
                $investment = $growth / $model.Return * $operating
                $terminalFlow = $operating - $investment
                if ($Settings.CashBasis -eq 'Equity') {
                    $terminalFlow += $L * $investment - $last.Debt * $case.Coupon * ([decimal]1 - $tax)
                }
                $terminal = $terminalFlow / ($Settings.Rate - $growth)
            }
            'LastEquityFlow' { $terminal = $last.Owner * ([decimal]1 + $growth) / ($Settings.Rate - $growth) }
            'LastFirmFlowMultiple' { $terminal = $flow * $Settings.Multiple }
            'SalesMultiple' { $terminal = $last.Sales * $Settings.Multiple }
        }
        $equity = $pv + $terminal * (Discount $Settings.Rate $accountingYear) + $assets
        $total += $probability[$caseId] * [math]::Max([decimal]0,$equity / $Settings.Shares)
    }
    return $total
}

function Write-Bridge([string]$Provider, [System.Collections.IDictionary]$Steps) {
    $settings = $baseSettings.Clone()
    $previous = Bridge-Value $settings
    "${Provider} | base | $($previous.ToString('F6'))"
    foreach ($name in $Steps.Keys) {
        $step = $Steps[$name]
        foreach ($parameter in $step.Keys) { $settings[$parameter] = $step[$parameter] }
        $value = Bridge-Value $settings
        '{0} | {1} | {2:+0.000000;-0.000000;0.000000} | {3:F6}' -f $Provider,$name,($value - $previous),$value
        $previous = $value
    }
}

$baseValue = Bridge-Value $baseSettings
if ([math]::Abs($baseValue - $totals.Calendar) -gt [decimal]0.000001) { throw 'Compare start fails the Refute reconciliation.' }
$impliedTerminalGrowth = ($simplyWallSt.Rate * $simplyWallSt.Terminal - $simplyWallSt.LastFlow) / ($simplyWallSt.Terminal + $simplyWallSt.LastFlow)
'Simply Wall St growth implied by rounded published terminal and last cash flow: {0:P6}' -f $impliedTerminalGrowth
Write-Bridge 'Simply Wall St' ([ordered]@{
    'Cost of equity' = @{ Rate = $simplyWallSt.Rate }
    'Terminal growth' = @{ G = $simplyWallSt.G }
    'Grow last FCFE in terminal numerator' = @{ Terminal = 'LastEquityFlow' }
    'Filed basic shares as shares on issue proxy' = @{ Shares = $quarter.BasicLatest }
    'No separate excess assets' = @{ Surplus = [decimal]0 }
})
Write-Bridge 'MCH' ([ordered]@{
    'WACC as the discount input' = @{ Rate = $mch.Rate }
    'Unlevered cash flows and debt bridge' = @{ CashBasis = 'Firm' }
    'Five explicit periods' = @{ Horizon = $mch.Horizon }
    'Exit multiple on last explicit firm cash flow' = @{ Terminal = 'LastFirmFlowMultiple'; Multiple = $mch.Multiple }
    'Stated share count' = @{ Shares = $mch.Shares }
    'Disclosed net debt for diagnostic only' = @{ Surplus = $debt0 - $mch.NetDebt }
})
Write-Bridge 'Alpha Spread' ([ordered]@{
    'Discount input' = @{ Rate = $alpha.Rate }
    'Five explicit periods' = @{ Horizon = $alpha.Horizon }
    'Equity price-to-sales exit multiple' = @{ Terminal = 'SalesMultiple'; Multiple = $alpha.Multiple }
})
Write-Bridge 'Macroaxis' ([ordered]@{
    'WACC as the discount input' = @{ Rate = $macroaxis.Rate }
    'Firm cash flows and debt bridge as proxy for published EV arithmetic' = @{ CashBasis = 'Firm' }
    'Five explicit periods' = @{ Horizon = $macroaxis.Horizon }
    'Terminal growth' = @{ G = $macroaxis.G }
    'Stated share count' = @{ Shares = $macroaxis.Shares }
    'Disclosed net debt for diagnostic only' = @{ Surplus = $debt0 - $macroaxis.NetDebt }
})

# Apply this run's no-moat rule as a diagnostic, not Morningstar's statistical method.
$withoutMoat = [decimal]0
foreach ($caseId in $ids) {
    $originalReturn = $cases[$caseId].Return
    try {
        $cases[$caseId].Return = $null
        $diagnostic = Evaluate $caseId $rate $L $correctedExcess $true
        $withoutMoat += $probability[$caseId] * $diagnostic.Value
    } finally {
        $cases[$caseId].Return = $originalReturn
    }
}
'No-moat rule diagnostic | {0:+0.000000;-0.000000;0.000000} | {1:F6}' -f ($withoutMoat - $baseValue),$withoutMoat
