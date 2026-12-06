$ErrorActionPreference = 'Stop'

# Outside figures in USD millions, unless per share or a decimal rate.
# MarketScreener, Projections and Estimates, snapshot retrieved Nov 30, 2026.
$panel = @'
Metric,FY26,FY27,FY28,Q426,Q427
Revenue,1222,1396,1617,322.5,369.2
EBIT,133.9,165.7,211.8,30.42,49.66
EBT,180.2,218.6,284.9,42.46,61.44
NetIncome,137.3,175.7,233.3,33.77,48.87
'@ | ConvertFrom-Csv
[decimal]$decemberFraction = [decimal]1 / 3
[decimal]$classAOutstanding = 40.779003
[decimal]$classBOutstanding = 6.399257
[decimal]$sales2024 = 748.024
[decimal]$salesNineMonths2024 = 538.474
[decimal]$swsRate = 0.0745
[decimal]$swsGrowthProxy = 0.0391 # Help Center convention and reported terminal arithmetic.
[decimal]$swsPublishedValue = 293.96
[decimal]$mchRate = 0.10
[int]$mchHorizon = 5
[decimal]$mchExitMultiple = 26
[decimal]$mchPublishedValue = 312

[decimal]$testFactor = 1
for ($year = 1; $year -le 2; $year++) { $testFactor *= [decimal]1.10 }
if (([decimal]121 / $testFactor) -ne 100) { throw 'Two-period discount check failed.' }

$priorReport = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')
$approvedCases = @{}
[decimal]$approvedValue = 0
foreach ($id in $caseInputs.Keys) {
    $approvedCases[$id] = Measure-Scenario $id $baseRate $false 4
    $approvedValue += $approvedCases[$id].Value * $caseInputs[$id].Weight
}
Assert-Near $approvedValue ([decimal]102.33979526) 'Refute stage weighted value'

'CARRIED VALUATION'
foreach ($id in $caseInputs.Keys) {
    '{0}: weight {1:F2}, value {2:F6}' -f $id, $caseInputs[$id].Weight, $approvedCases[$id].Value
}
'Weighted value {0:F8}; discount rate {1:P2}; A-D excess assets {2:F6}m' -f $approvedValue, $baseRate, $approvedCases.A.Excess

'HISTORICAL ALIGNMENT'
[decimal]$basicShares = $classAOutstanding + $classBOutstanding
'Basic A+B {0:F6}m, modeled fully diluted {1:F6}m' -f $basicShares, $shares
'TTM CFO {0:F3}, PP&E {1:F3}, capitalized software and intangibles {2:F3}, CFO less PP&E {3:F3}, issuer FCF {4:F3}, issuer FCF less SBC {5:F3}, filed EBIT margin {6:P4}' -f
    $ttm.OperatingCash, $ttm.PPE, $ttm.SoftwareIntangibles, ($ttm.OperatingCash - $ttm.PPE), $ttmFcf, ($ttmFcf - $ttm.SBC), ($ttm.EBIT / $ttm.Revenue)
[decimal]$salesTtm2025 = $sales2024 + [decimal]($inputs | Where-Object Line -eq 'Revenue').Sep25YTD - $salesNineMonths2024
'TTM 2025 revenue {0:F3}; September 2026 TTM growth {1:P4}' -f $salesTtm2025, ($ttm.Revenue / $salesTtm2025 - 1)

'CONSENSUS AND GAPS'
$rebased = @{}
foreach ($row in $panel) {
    [decimal]$fourthQuarter2028 = [decimal]$row.FY28 * [decimal]$row.Q427 / [decimal]$row.FY27
    [decimal]$first = [decimal]$row.FY27 + ([decimal]$row.Q426 - [decimal]$row.Q427) * $decemberFraction
    [decimal]$second = [decimal]$row.FY28 + ([decimal]$row.Q427 - $fourthQuarter2028) * $decemberFraction
    $rebased[$row.Metric] = [decimal[]]@($first, $second)
    '{0,-10} Q4 2028 proxy {1:F6}, P1 {2:F6}, P2 {3:F6}' -f $row.Metric, $fourthQuarter2028, $first, $second
}

for ($index = 0; $index -lt 2; $index++) {
    [decimal]$weightedSales = 0
    [decimal]$weightedBookNI = 0
    [decimal]$weightedOwnerNI = 0
    [decimal]$weightedCapex = 0
    [decimal]$weightedOwnerCf = 0
    foreach ($id in @('A', 'B', 'C', 'D')) {
        $caseRow = $approvedCases[$id].Schedule[$index]
        $weightedSales += $caseRow.Sales * $caseInputs[$id].Weight
        $weightedBookNI += $caseRow.BookNI * $caseInputs[$id].Weight
        $weightedOwnerNI += $caseRow.OwnerNI * $caseInputs[$id].Weight
        $weightedCapex += $caseRow.Capex * $caseInputs[$id].Weight
        $weightedOwnerCf += $caseRow.OwnerCF * $caseInputs[$id].Weight
    }
    $likely = $approvedCases.A.Schedule[$index]
    $revenue = $rebased.Revenue[$index]
    $net = $rebased.NetIncome[$index]
    $gap = $net - $likely.BookNI
    $scale = ($revenue - $likely.Sales) * ($likely.BookNI / $likely.Sales)
    $nonOperatingProxy = ($rebased.EBT[$index] - $rebased.EBIT[$index]) * ($net / $rebased.EBT[$index])
    $marginAfterProxy = $gap - $scale - $nonOperatingProxy
    Assert-Near ($nonOperatingProxy + $scale + $marginAfterProxy) $gap 'Diagnostic gap parts'
    'P{0} consensus Revenue / NI / EPS {1:F6} / {2:F6} / {3:F6}' -f ($index + 1), $revenue, $net, ($net / $shares)
    'Weighted Revenue / BookNI / EPS / OwnerNI {0:F6} / {1:F6} / {2:F6} / {3:F6}' -f $weightedSales, $weightedBookNI, ($weightedBookNI / $shares), $weightedOwnerNI
    'A Revenue / BookNI / EPS / OwnerNI / EBIT {0:F6} / {1:F6} / {2:F6} / {3:F6} / {4:F6}' -f $likely.Sales, $likely.BookNI, ($likely.BookNI / $shares), $likely.OwnerNI, $likely.EBIT
    'Weighted capex / OwnerCF {0:F6} / {1:F6}; A capex / OwnerCF {2:F6} / {3:F6}; panel / A EBIT margin {4:P4} / {5:P4}' -f
        $weightedCapex, $weightedOwnerCf, $likely.Capex, $likely.OwnerCF, ($rebased.EBIT[$index] / $revenue), ($likely.EBIT / $likely.Sales)
    'NI gap {0:F6}, scale {1:F6}, combined basis and margin {2:F6}; proxy decomposition basis {3:F6}, margin {4:F6}; A book margin {5:P4}' -f
        $gap, $scale, ($gap - $scale), $nonOperatingProxy, $marginAfterProxy, ($likely.BookNI / $likely.Sales)
}

# Change conventions on the corrected drivers. No analyst projection or target enters a cash flow.
function Measure-Bridge([decimal]$Rate, [int]$Horizon, [string]$TerminalMethod,
    [decimal]$OverrideG, [bool]$IncludeExcess, [decimal]$ShareBase,
    [bool]$AddSbc, [bool]$ExcludeMna) {
    [decimal]$equityValue = 0
    foreach ($id in @('A', 'B', 'C', 'D')) {
        $scenario = Measure-Scenario $id $Rate $false 4
        $last = $scenario.Schedule[$Horizon - 1]
        $growth = $caseInputs[$id].Growth
        if ($OverrideG -gt 0) { $growth = $OverrideG }
        $return = $caseInputs[$id].Roc
        if ($null -eq $return) { $return = $Rate }
        [decimal]$discount = 1
        [decimal]$terminalDiscount = 1
        [decimal]$cashFlowPv = 0
        [decimal]$separateShieldPv = $scenario.TaxRunoffPV
        foreach ($row in $scenario.Schedule) {
            $discount *= 1 + $Rate
            if ($row.Year -le $Horizon) {
                $cashFlow = $row.OwnerCF
                if ($AddSbc) { $cashFlow += $row.SBC }
                if ($ExcludeMna) { $cashFlow += $row.OtherInv }
                $cashFlowPv += $cashFlow / $discount
                $terminalDiscount = $discount
            } else {
                $separateShieldPv += ($row.OwnerNI - $row.BookNI) / $discount
            }
        }
        $recurringFinalFlow = $last.OwnerCF - ($last.OwnerNI - $last.BookNI)
        if ($AddSbc) { $recurringFinalFlow += $last.SBC }
        if ($ExcludeMna) { $recurringFinalFlow += $last.OtherInv }
        switch ($TerminalMethod) {
            'Return' {
                $nopat = $last.EBIT * (1 + $growth) * (1 - $terminalTax)
                $terminalValue = $nopat * (1 - $growth / $return) / ($Rate - $growth)
            }
            'Gordon' { $terminalValue = $recurringFinalFlow * (1 + $growth) / ($Rate - $growth) }
            'ExitMultiple' { $terminalValue = $recurringFinalFlow * $mchExitMultiple }
            default { throw "Unknown terminal method $TerminalMethod." }
        }
        $caseEquity = $cashFlowPv + $terminalValue / $terminalDiscount + $separateShieldPv
        if ($IncludeExcess) { $caseEquity += $scenario.Excess }
        $equityValue += (Max-Decimal 0 $caseEquity) * $caseInputs[$id].Weight
    }
    return $equityValue / $ShareBase
}

function Show-Bridge([string]$Label, [decimal[]]$Steps, [decimal]$Published) {
    [decimal]$previous = $approvedValue
    'Bridge {0}, start {1:F6}' -f $Label, $previous
    for ($step = 0; $step -lt $Steps.Count; $step++) {
        $current = $Steps[$step]
        'Step {0}: {1:+0.000000;-0.000000;0.000000} to {2:F6}' -f ($step + 1), ($current - $previous), $current
        $previous = $current
    }
    'Outside figure {0:F2}; numerical remainder {1:F6}' -f $Published, ($Published - $previous)
}

$replayed = Measure-Bridge $baseRate 10 'Return' 0 $true $shares $false $false
Assert-Near $replayed $approvedValue 'Bridge starting value'

$sws = @(
    (Measure-Bridge $swsRate 10 'Return' 0 $true $shares $false $false)
    (Measure-Bridge $swsRate 10 'Return' $swsGrowthProxy $true $shares $false $false)
    (Measure-Bridge $swsRate 10 'Gordon' $swsGrowthProxy $true $shares $false $false)
    (Measure-Bridge $swsRate 10 'Gordon' $swsGrowthProxy $false $shares $false $false)
    (Measure-Bridge $swsRate 10 'Gordon' $swsGrowthProxy $false $basicShares $false $false)
)
Show-Bridge 'Simply Wall St' $sws $swsPublishedValue
'SWS implied terminal using rounded published P10 FCF {0:F3}m' -f
    ([decimal]698.3 * (1 + $swsGrowthProxy) / ($swsRate - $swsGrowthProxy))
$swsWithAddback = Measure-Bridge $swsRate 10 'Gordon' $swsGrowthProxy $false $basicShares $true $false
'SWS conditional SBC addback effect {0:+0.000000;-0.000000} to {1:F6}; numerical remainder {2:F6}' -f
    ($swsWithAddback - $sws[-1]), $swsWithAddback, ($swsPublishedValue - $swsWithAddback)

$mch = @(
    (Measure-Bridge $mchRate 10 'Return' 0 $true $shares $false $false)
    (Measure-Bridge $mchRate $mchHorizon 'Return' 0 $true $shares $false $false)
    (Measure-Bridge $mchRate $mchHorizon 'ExitMultiple' 0 $true $shares $false $false)
    (Measure-Bridge $mchRate $mchHorizon 'ExitMultiple' 0 $true $shares $true $false)
    (Measure-Bridge $mchRate $mchHorizon 'ExitMultiple' 0 $true $shares $true $true)
)
Show-Bridge 'MCH Analysis' $mch $mchPublishedValue
