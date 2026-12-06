$ErrorActionPreference = 'Stop'
# Published methodology inputs. The bridges never feed an outside forecast into the run.
$morningstarFairEUR = [decimal]265
$morningstarWideFadeDiagnostic = 15
$simplyFairEUR = [decimal]'321.81'
$simplyEquityEURm = [decimal]371400
$simplyRate = [decimal]'.068'
$simplyGrowth = [decimal]'.0226'
$simplyYear10CashEURm = [decimal]21700
$simplyTerminalEURm = [decimal]488000
# The final tax rate, cases, corrected excess assets and all forecast drivers come from Refute.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')
if (([decimal]121 / (Factor ([decimal]'.10') 2)) -ne [decimal]100) {
    throw 'Known discount test failed'
}

$forecast = [ordered]@{}
foreach ($entry in $cases.GetEnumerator()) {
    $forecast[$entry.Key] = Forecast $entry.Value $discount $excess $false $false
}
$terminalTax = $bookTax[9]
$simplyShareProxy = $simplyEquityEURm / $simplyFairEUR
$simplyGrowthFromPublishedTerminalRows = (
    $simplyTerminalEURm * $simplyRate - $simplyYear10CashEURm
) / ($simplyTerminalEURm + $simplyYear10CashEURm)

# Cash flow before financing, preserving Model's minority distribution in both conventions.
# The debt is deducted once, at opening, for the firm-cash-flow presentation.
function Bridge-Value([string]$method,[int]$step) {
    [decimal]$weightedValue = 0
    foreach ($entry in $cases.GetEnumerator()) {
        $case = $entry.Value
        $base = $forecast[$entry.Key]
        $year10 = $base.P10
        $g = [decimal]$case.G / 100
        $coupon = [decimal]$case.Coupon / 100
        $moatReturn = $discount
        if ($case.R) { $moatReturn = [decimal]$case.R / 100 }
        $rForPv = $discount
        $terminalR = $moatReturn
        $shareDenominator = $shares
        $assetsToAdd = $excess
        $firmCashFlow = $false
        $carryLastOwnerCash = $false
        $fadeLength = 0
        if ($method -eq 'Morningstar') {
            if ($step -ge 1) { $firmCashFlow = $true }
            if ($step -ge 2) {
                $rForPv = (1 - $leverage) * $discount + $leverage * $coupon * (1 - $terminalTax)
            }
            if ($step -ge 3) { $terminalR = $rForPv }
            if ($step -ge 4 -and $case.R) { $fadeLength = $morningstarWideFadeDiagnostic }
        } else {
            if ($step -ge 1) { $rForPv = $simplyRate }
            if ($step -ge 2) { $g = $simplyGrowth }
            if ($step -ge 3) { $carryLastOwnerCash = $true }
            if ($step -ge 4) { $assetsToAdd = 0 }
            if ($step -ge 5) { $shareDenominator = $simplyShareProxy }
        }

        [decimal]$pv = 0
        foreach ($row in $base.Audit) {
            $cashFlow = $row.OwnerCash
            if ($firmCashFlow) { $cashFlow += $row.Interest * (1 - $bookTax[$row.P - 1]) - $row.NetBorrow }
            $pv += $cashFlow / (Factor $rForPv $row.P)
        }
        if ($firmCashFlow) { $assetsToAdd -= $debt0 }
        $year11Nopat = $year10.Ebit * (1 + $g) * (1 - $terminalTax)
        $interestAfterTax = $year10.Debt * $coupon * (1 - $terminalTax)
        $year11Minority = ($year11Nopat - $interestAfterTax) * $minorityRate
        $year11Common = $year11Nopat - $interestAfterTax - $year11Minority
        $terminalYear = 10
        if ($fadeLength -gt 0) {
            # Public method introduces a Stage II. Hold the run's growth/margins fixed and
            # approximate the undisclosed SAP fade by linearly reducing the marginal return.
            for ($year = 1; $year -le $fadeLength; $year++) {
                [decimal]$returnThatYear = $moatReturn + ($terminalR - $moatReturn) * $year / $fadeLength
                $growthScale = [decimal]1
                if ($year -gt 1) { $growthScale = Factor $g ($year - 1) }
                $cash = ($year11Nopat - $year11Minority - $year11Nopat * $g / $returnThatYear) * $growthScale
                $pv += $cash / (Factor $rForPv ($year + 10))
            }
            $terminalYear += $fadeLength
        }
        $netInvestment = $year11Nopat * $g / $terminalR
        $terminalCash = $year11Common - $netInvestment * (1 - $leverage)
        if ($firmCashFlow) {
            $terminalCash = $year11Nopat - $year11Minority - $netInvestment
        }
        if ($carryLastOwnerCash) { $terminalCash = $year10.OwnerCash * (1 + $g) }
        if ($fadeLength -gt 0) { $terminalCash *= Factor $g $fadeLength }
        $pv += $terminalCash / ($rForPv - $g) / (Factor $rForPv $terminalYear)
        $value = ($pv + $assetsToAdd) * $fx / $shareDenominator
        if ($value -lt 0) { $value = 0 }
        $weightedValue += $value * [decimal]$case.Probability
    }
    $weightedValue
}

$start = Bridge-Value 'Morningstar' 0
$checkStart = Bridge-Value 'Simply' 0
if (($start - $checkStart) -gt [decimal]'.0000001' -or ($checkStart - $start) -gt [decimal]'.0000001') {
    throw 'Method baselines disagree'
}
'Bridge starting value USD/ADR {0:F9}' -f $start
'Morningstar fair value at study FX {0:F6}; Simply Wall St fair value at study FX {1:F6}' -f
    ($morningstarFairEUR*$fx),($simplyFairEUR*$fx)
'Simply Wall St share proxy {0:F6} million; growth inferred from rounded terminal rows {1:P6}' -f
    $simplyShareProxy,$simplyGrowthFromPublishedTerminalRows
'Model based WACC proxy per case:'
foreach ($entry in $cases.GetEnumerator()) {
    '{0} | {1:P8}' -f $entry.Key,((1 - $leverage) * $discount +
        $leverage * ([decimal]$entry.Value.Coupon / 100) * (1 - $terminalTax))
}
'Method|Step|Value USD per ADR|Signed step effect'
foreach ($method in 'Morningstar','Simply') {
    $lastValue = $start
    $steps = 4
    if ($method -eq 'Simply') { $steps = 5 }
    foreach ($step in 1..$steps) {
        $value = Bridge-Value $method $step
        '{0}|{1}|{2:F9}|{3:F9}' -f $method,$step,$value,($value - $lastValue)
        $lastValue = $value
    }
}
