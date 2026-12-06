# USD billions, billions of shares, and dollars per share. External inputs affect diagnostics only.
# MarketScreener LLY Financial Calendar, annual and quarter columns, retrieved 2026-11-30.
$streetSales = @(91.693d, 106.825d, 119.228d)
$streetEarnings = @(30.944d, 43.329d, 50.011d)
$streetSalesQ4 = @(24.725d, 28.330d)
$streetSalesQ127ToQ327 = @(23.549d, 25.599d, 26.554d)
$streetEarningsQ426 = 9.782d
$streetEarningsQ127ToQ327 = @(9.409d, 10.404d, 10.831d)
$decemberDays = 31d
$quarterDays = 92d
$nonDecemberDays27 = 334d
$nonDecemberDays28 = 335d
$calendarDays27 = 365d
$calendarDays28 = 366d

# Morningstar Equity Analyst Report, pp. 14 and 18, April 2025 vintage.
$morningRate = 0.073d
$morningExplicit = 19
$morningFadeStarts = 11
$morningEBIGrowth = 0.05d
$morningInvestRate = 0.28d
$morningTax = 0.19d
$morningShares = 0.898d

# Trefis valuation, public header and Terminal Value discussion, 2026-11-16.
$trefisRate = 0.067d
$trefisGrowth = 0.03d
$trefisExplicit = 6
$trefisHeadlineReturn = 0.268d
$trefisSteadySpread = 0.06d
$trefisFirstTerminalConversion = 0.90d
$trefisFirstTerminalGrowth = 0.0054d

# GuruFocus, LLY DCF Analysis, 2026-11-30; stages use this run's normalized first year.
$guruRate = 0.11d
$guruGrowth = 0.04d
$guruGrowthStage = 0.24d
$guruTerminalYears = 10
$guruPublishedSeed = 37.58d
$guruPublishedEarningsValue = 1174.25d
$refutePublished = 671.269941877d

. (Join-Path $PSScriptRoot '04-refute-audit.ps1') | Out-Null
$testFactor = 1d
for ($year = 1; $year -le 2; $year++) { $testFactor *= 1.10d }
Check-Close (121d / $testFactor) 100d 'Known two-period discount calculation'

$correctedCases = [ordered]@{}
foreach ($id in $cases.Keys) { $correctedCases[$id] = Revalue $id 3 $baseRate $false $false }
$distressValue = (Check-Distress $baseRate).EquityValue
$distressProbability = 1d - (Total-Decimals $cases.Values.Probability)
Check-Close $distressProbability 0.01d 'Restructuring probability'
$startValue = $distressValue * $distressProbability
foreach ($id in $correctedCases.Keys) {
    $startValue += $cases[$id].Probability * $correctedCases[$id].EquityValue
}
Check-Close $startValue $refutePublished 'Corrected weighted value'
Write-Output ("Checks passed. Starting weighted value: {0:F9}. G: {1:F2} at {2:P0}." -f $startValue,$distressValue,$distressProbability)

# Preserve calendar-year consensus totals and replace the December portion of Q4.
$q4Earnings27 = $streetEarnings[1] - (Total-Decimals $streetEarningsQ127ToQ327)
$q4Earnings28 = $streetEarnings[2] * $q4Earnings27 / $streetEarnings[1]
$q4Sales28 = $streetSales[2] * $streetSalesQ4[1] / $streetSales[1]
$decemberFraction = $decemberDays / $quarterDays
$streetRebasedSales = @(
    ($streetSales[1] + $decemberFraction * ($streetSalesQ4[0] - $streetSalesQ4[1])),
    ($streetSales[2] + $decemberFraction * ($streetSalesQ4[1] - $q4Sales28))
)
$streetRebasedEarnings = @(
    ($streetEarnings[1] + $decemberFraction * ($streetEarningsQ426 - $q4Earnings27)),
    ($streetEarnings[2] + $decemberFraction * ($q4Earnings27 - $q4Earnings28))
)
$dailySales = @(
    ($streetSalesQ4[0] * $decemberFraction + $streetSales[1] * $nonDecemberDays27 / $calendarDays27),
    ($streetSales[1] * $decemberDays / $calendarDays27 + $streetSales[2] * $nonDecemberDays28 / $calendarDays28)
)
$dailyEarnings = @(
    ($streetEarningsQ426 * $decemberFraction + $streetEarnings[1] * $nonDecemberDays27 / $calendarDays27),
    ($streetEarnings[1] * $decemberDays / $calendarDays27 + $streetEarnings[2] * $nonDecemberDays28 / $calendarDays28)
)
Write-Output ("Q4 2027 implied NI {0:F6}; Q4 2028 implied sales {1:F6} and NI {2:F6}." -f $q4Earnings27,$q4Sales28,$q4Earnings28)
$salesQuarterSum = (Total-Decimals $streetSalesQ127ToQ327) + $streetSalesQ4[1]
Write-Output ("2027 consensus sum of quarterly sales {0:F3}; annual less quarterly sum {1:F3}." -f $salesQuarterSum,($streetSales[1] - $salesQuarterSum))
Write-Output "Period | Series | Sales | Earnings | EPS"
for ($index = 0; $index -lt 2; $index++) {
    $weightedSales = 0d
    $weightedEarnings = 0d
    foreach ($id in $correctedCases.Keys) {
        $weightedSales += $cases[$id].Probability * $correctedCases[$id].Rows[$index].Revenue
        $weightedEarnings += $cases[$id].Probability * $correctedCases[$id].Rows[$index].Profit
    }
    $main = $correctedCases.A.Rows[$index]
    $period = $index + 1
    $coverage = 1d - $distressProbability
    $series = [ordered]@{
        'Quarter-rebased consensus' = @($streetRebasedSales[$index], $streetRebasedEarnings[$index])
        'Uniform-day check' = @($dailySales[$index], $dailyEarnings[$index])
        'Weighted modeled contribution' = @($weightedSales, $weightedEarnings)
        'Weighted conditional on going concern' = @(($weightedSales / $coverage), ($weightedEarnings / $coverage))
        'A' = @($main.Revenue, $main.Profit)
    }
    foreach ($name in $series.Keys) {
        $revenue, $earnings = $series[$name]
        Write-Output ("{0} | {1} | {2:F6} | {3:F6} | {4:F6}" -f $period,$name,$revenue,$earnings,($earnings / $economicShares))
    }
    $gap = $streetRebasedEarnings[$index] - $main.Profit
    $scale = ($streetRebasedSales[$index] - $main.Revenue) * ($main.Profit / $main.Revenue)
    $residual = $gap - $scale
    Write-Output ("Gap P{0}: {1:F6}, scale {2:F6}, combined unidentified basis and margin {3:F6}, A margin {4:P4}" -f $period,$gap,$scale,$residual,($main.Profit / $main.Revenue))
    Write-Output ("A P{0}: EBIT margin {1:P4}, cash outside PP&E/WC {2:F6}, embedded SBC estimate {3:F6}." -f $period,$main.EBMargin,$main.OtherInvestment,($sbcAsPercentSales * $main.Revenue))
}

# An enterprise diagnostic uses unlevered normalized EBIT after modeled tax and the same net investment.
function Get-FirmBridge([hashtable]$Options) {
    $weighted = $distressValue * $distressProbability
    foreach ($id in $correctedCases.Keys) {
        $projection = $correctedCases[$id]
        $case = $cases[$id]
        $baseGrowth = Percent $case.G
        $growth = $baseGrowth
        $capitalReturn = $projection.TerminalReturn
        $shareCount = $economicShares
        if ($Options.ContainsKey('Growth')) { $growth = $Options.Growth }
        if ($Options.ContainsKey('CapitalReturn')) { $capitalReturn = $Options.CapitalReturn }
        if ($Options.ContainsKey('Shares')) { $shareCount = $Options.Shares }
        $discount = 1d
        $presentValue = 0d
        $ebi = 0d
        for ($period = 1; $period -le $Options.Years; $period++) {
            if ($period -le 10) {
                $row = $projection.Rows[$period - 1]
                $operatingProfit = $row.EBIT * (1d - (Percent $case.Tax[$period - 1]))
                $investmentRate = ($row.Capex - $row.DA + $row.WC + $row.OtherInvestment) / $operatingProfit
                $nextEBI = $operatingProfit
            } else {
                $investmentRate = $baseGrowth / $projection.TerminalReturn
                $nextEBI = $ebi * (1d + $baseGrowth)
            }
            if ($period -ge $morningFadeStarts) {
                if ($Options.ContainsKey('FadeGrowth')) { $nextEBI = $ebi * (1d + $Options.FadeGrowth) }
                if ($Options.ContainsKey('FadeInvestment')) { $investmentRate = $Options.FadeInvestment }
            }
            $ebi = $nextEBI
            $discount *= 1d + $Options.Rate
            $presentValue += $ebi * (1d - $investmentRate) / $discount
        }
        $growthIntoTerminal = $growth
        if ($Options.ContainsKey('TerminalGrowthIn')) { $growthIntoTerminal = $Options.TerminalGrowthIn }
        $terminalEBI = $ebi * (1d + $growthIntoTerminal)
        if ($Options.ContainsKey('Tax')) {
            $terminalEBI *= (1d - $Options.Tax) / (1d - (Percent $case.Tax[-1]))
        }
        $conversion = 1d - $growth / $capitalReturn
        if ($Options.ContainsKey('TerminalConversion')) { $conversion = $Options.TerminalConversion }
        $terminalCash = $terminalEBI * $conversion
        $presentValue += $terminalCash / ($Options.Rate - $growth) / $discount
        $perShare = ($presentValue - $interestDebt + $projection.ClosingExcess) / $shareCount
        $weighted += $case.Probability * [math]::Max(0d, $perShare)
    }
    return $weighted
}

# For the GuruFocus diagnostic, use either modeled earnings or a CFO less PP&E capex proxy.
# This proxy reverses modeled SBC, omits separately forecast acquisitions and earnouts,
# and retains cash-tax and working-capital timing. It is not a filed cash flow forecast.
function Get-EquityBridge([hashtable]$Options) {
    $weighted = $distressValue * $distressProbability
    foreach ($id in $correctedCases.Keys) {
        $projection = $correctedCases[$id]
        $case = $cases[$id]
        $growth = Percent $case.G
        if ($Options.ContainsKey('Growth')) { $growth = $Options.Growth }
        $discount = 1d
        $presentValue = 0d
        $cash = 0d
        foreach ($row in $projection.Rows) {
            switch ($Options.Proxy) {
                'Earnings' { $nextCash = $row.Profit }
                'Free cash flow' { $nextCash = $row.Profit + $row.DA - $row.WC - $row.Capex + $sbcAsPercentSales * $row.Revenue }
                default { $nextCash = $row.Cash }
            }
            if ($discount -gt 1d -and $Options.ContainsKey('EarlyGrowth')) { $nextCash = $cash * (1d + $Options.EarlyGrowth) }
            $cash = $nextCash
            $discount *= 1d + $Options.Rate
            $presentValue += $cash / $discount
        }
        $nextCash = $cash * (1d + $growth)
        if ($Options.Proxy -eq 'Owner cash') { $nextCash = $projection.TerminalOwnerCash }
        if ($Options.ContainsKey('TerminalYears')) {
            for ($period = 1; $period -le $Options.TerminalYears; $period++) {
                $discount *= 1d + $Options.Rate
                $presentValue += $nextCash / $discount
                $nextCash *= 1d + $growth
            }
        } else {
            $presentValue += $nextCash / ($Options.Rate - $growth) / $discount
        }
        if (-not $Options.ExcludeExcess) { $presentValue += $projection.ClosingExcess }
        $weighted += $case.Probability * [math]::Max(0d, ($presentValue / $economicShares))
    }
    return $weighted
}

function Show-Bridge([string]$Label, [decimal]$Before, [decimal]$After) {
    Write-Output ("{0} | {1:F6} | {2:F6}" -f $Label,($After - $Before),$After)
}

Write-Output 'Convention | Per-share effect | Cumulative level'
$firm = @{ Years=10; Rate=$baseRate }
$firmValue = Get-FirmBridge $firm
Show-Bridge 'Both enterprise methods: cash basis' $startValue $firmValue
$genericMorning = $firm.Clone()
$genericMorning.CapitalReturn = $baseRate
Show-Bridge 'Morningstar general method: terminal R equals discount rate held at 9.55%' $firmValue (Get-FirmBridge $genericMorning)

$morning = $firm.Clone()
$previous = $firmValue
$morningSteps = [ordered]@{
    Rate=@('Morningstar: WACC', $morningRate)
    Years=@('Morningstar: first perpetuity year 20, mechanical extension', $morningExplicit)
    FadeGrowth=@('Morningstar: 5% Stage II EBI growth', $morningEBIGrowth)
    FadeInvestment=@('Morningstar: 28% Stage II investment', $morningInvestRate)
    CapitalReturn=@('Morningstar: terminal return equals WACC', $morningRate)
    Tax=@('Morningstar: terminal tax 19%', $morningTax)
    Shares=@('Morningstar: 898m shares', $morningShares)
}
foreach ($key in $morningSteps.Keys) {
    $label, $inputValue = $morningSteps[$key]
    $morning[$key] = $inputValue
    $level = Get-FirmBridge $morning
    if ($key -eq 'Years') { Check-Close $level $previous 'Mechanical continuation at the same cash flow ratios' }
    Show-Bridge $label $previous $level
    $previous = $level
}

$trefis = $firm.Clone()
$previous = $firmValue
$trefisSteps = [ordered]@{
    Rate=@('Trefis: WACC', $trefisRate)
    Years=@('Trefis: terminal starts in 2033', $trefisExplicit)
    Growth=@('Trefis: terminal growth 3.00%', $trefisGrowth)
    CapitalReturn=@('Trefis: headline return on new capital', $trefisHeadlineReturn)
}
foreach ($key in $trefisSteps.Keys) {
    $label, $inputValue = $trefisSteps[$key]
    $trefis[$key] = $inputValue
    $level = Get-FirmBridge $trefis
    Show-Bridge $label $previous $level
    if ($key -ne 'CapitalReturn') { $previous = $level }
}
$trefis.CapitalReturn = $trefisRate + $trefisSteadySpread
Show-Bridge 'Trefis alternative: steady-state return on new capital' $previous (Get-FirmBridge $trefis)
$trefis.Remove('CapitalReturn')
$trefis.TerminalConversion = $trefisFirstTerminalConversion
$level = Get-FirmBridge $trefis
Show-Bridge 'Trefis alternative: first terminal cash conversion' $previous $level
$trefis.TerminalGrowthIn = $trefisFirstTerminalGrowth
Show-Bridge 'Trefis alternative: growth into first terminal year' $level (Get-FirmBridge $trefis)

$equity = @{ Rate=$baseRate; Proxy='Owner cash' }
Check-Close (Get-EquityBridge $equity) $startValue 'Owner cash bridge at unchanged inputs'
$equity.Rate = $guruRate
$guruStart = Get-EquityBridge $equity
Show-Bridge 'Both GuruFocus methods: 11% discount rate' $startValue $guruStart
foreach ($proxy in @('Earnings', 'Free cash flow')) {
    $guru = $equity.Clone()
    $previous = $guruStart
    $guruSteps = [ordered]@{
        Proxy=@('project cash proxy', $proxy)
        Growth=@('4% terminal growth', $guruGrowth)
        TerminalYears=@('finite second stage of ten periods', $guruTerminalYears)
        ExcludeExcess=@('cash-flow-only formula', $true)
    }
    if ($proxy -eq 'Earnings') { $guruSteps.EarlyGrowth = @('24% annual earnings growth after modeled year one', $guruGrowthStage) }
    foreach ($key in $guruSteps.Keys) {
        $label, $inputValue = $guruSteps[$key]
        $guru[$key] = $inputValue
        $level = Get-EquityBridge $guru
        Show-Bridge ("GuruFocus $proxy - $label") $previous $level
        $previous = $level
    }
}

$guruPrintedCash = $guruPublishedSeed
$guruPrintedFactor = 1d
$guruPrintedStage1 = 0d
$guruPrintedStage2 = 0d
for ($period = 1; $period -le 20; $period++) {
    $guruPrintedFactor *= 1d + $guruRate
    if ($period -le 10) {
        $guruPrintedCash *= 1d + $guruGrowthStage
        $guruPrintedStage1 += $guruPrintedCash / $guruPrintedFactor
    } else {
        $guruPrintedCash *= 1d + $guruGrowth
        $guruPrintedStage2 += $guruPrintedCash / $guruPrintedFactor
    }
}
$guruPrintedValue = $guruPrintedStage1 + $guruPrintedStage2
Write-Output ("GuruFocus as printed: stage I {0:F6}, stage II {1:F6}, total {2:F6}, less stated {3:F6}." -f `
    $guruPrintedStage1,$guruPrintedStage2,$guruPrintedValue,($guruPrintedValue - $guruPublishedEarningsValue))
$trefisSpendBasis = $trailing.PPCapex + $trailing.IPRDCash
Write-Output ("Filed TTM CFO {0:F3}, PP&E {1:F3}, PP&E plus software {2:F3}, CFO less PP&E {3:F3}." -f `
    $trailing.OperatingCash,$trailing.PPCapex,$trailing.TotalCapex,($trailing.OperatingCash - $trailing.PPCapex))
Write-Output ("Filed TTM acquired IPR&D cash {0:F3}, plus PP&E {1:F3}, CFO less both {2:F3}, capex cash share on that basis {3:P2}." -f `
    $trailing.IPRDCash,$trefisSpendBasis,($trailing.OperatingCash - $trefisSpendBasis),($trefisSpendBasis / $trailing.OperatingCash))
