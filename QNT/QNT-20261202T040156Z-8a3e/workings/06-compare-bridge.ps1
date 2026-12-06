$ErrorActionPreference = 'Stop'

# Method diagnostics only. No outside forecast, target or bridge parameter is
# written to the operating cases or passed to the Refute valuation function.
$refute = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '05-refute-dcf.ps1')
$definitionsStart = $refute.IndexOf('$riskFree =')
$definitionsEnd = $refute.IndexOf('$sets = [ordered]')
if ($definitionsStart -lt 0 -or $definitionsEnd -le $definitionsStart) { throw 'Refute definitions not found.' }
$driverSource = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$definitions = $refute.Substring($definitionsStart, $definitionsEnd - $definitionsStart).Replace(
    'Join-Path $PSScriptRoot ''03-model-dcf.ps1''', '$driverSource')
. ([scriptblock]::Create($definitions))

$miraeRates = [decimal[]]@(.171, .171, .161, .151, .141, .139, .137, .135, .133)
$miraeCash = [decimal]763 + [decimal]1575
$miraeShares = [decimal]265.3
$miraeYearLimit = 9
$miraeGrowth = [decimal]0.03
$swsRates = [decimal[]]@(.0922)
$swsYearLimit = 10
$issuedShares = [decimal]265.816057
$alcRates = [decimal[]]@(.1044)
$alcYearLimit = 5
$alcGrowth = [decimal]0.03
$alcFirstStageGrowth = [decimal]0.14

$scenarios = [ordered]@{}
foreach ($id in 'R', 'C', 'U', 'P') {
    $scenarios[$id] = Run-IndependentCase $id $baseRate $debtFraction -CorrectReserve -CorrectMoat -CorrectTax
}

function Measure-Method {
    param([hashtable]$Convention)

    $weighted = [decimal]0
    foreach ($id in $scenarios.Keys) {
        $scenario = $scenarios[$id]
        $g = $scenario.Growth
        if ($Convention.ContainsKey('Growth')) { $g = $Convention.Growth }
        $count = [math]::Min([int]$Convention.MaxYears, $scenario.Opps.Count)
        $last = $scenario.Opps[$count - 1]
        $pv = [decimal]0
        $discount = [decimal]1
        $yearFlow = [decimal]0
        $taxLoss = [decimal[]]@(0, $ukDisclosedLosses)
        $earnings = $scenario.Opps[0].NI

        for ($i = 0; $i -lt $count; $i++) {
            $activeRate = $Convention.Rates[[math]::Min($i, $Convention.Rates.Count - 1)]
            $row = $scenario.Opps[$i]
            $interest = $row.Interest
            if ($Convention.Basis -eq 'Firm') { $interest = [decimal]0 }
            $tax = Settle-Tax $row.EBIT $interest $taxLoss $ukDeductionsAllowance
            switch ($Convention.Basis) {
                Owner { $yearFlow = $row.FCFE }
                Firm { $yearFlow = $row.EBIT - $tax.CashTax - $row.NetInvestment }
                Earnings {
                    if ($Convention.ContainsKey('StageGrowth')) {
                        $yearFlow = $earnings
                        $earnings *= 1 + $Convention.StageGrowth
                    } else { $yearFlow = $row.NI }
                }
            }
            $discount *= 1 + $activeRate
            $pv += $yearFlow / $discount
        }

        $terminalRate = $Convention.Rates[-1]
        $terminalEBIT = $last.EBIT * (1 + $g)
        $terminalNopat = $terminalEBIT * (1 - $effectiveStatutory)
        $terminalInvestment = $terminalNopat * $g / $scenario.Return
        $terminalBorrowing = [decimal]0
        $openingTerminalDebt = [decimal]0
        $timing = [decimal]0
        if ($Convention.Basis -eq 'Owner') {
            $openingTerminalDebt = $last.Debt
            $terminalBorrowing = $debtFraction * $terminalInvestment
            $steadyDebt = $terminalBorrowing / $g
            $timing = ($openingTerminalDebt - $steadyDebt) * $debtCoupon * (1 - $taxRate[0]) *
                (1 / ($terminalRate - $g) - 1 / $terminalRate)
        }
        $cash = $terminalNopat - $openingTerminalDebt * $debtCoupon * (1 - $taxRate[0]) -
            $terminalInvestment + $terminalBorrowing
        $reliefPV = [decimal]0

        if ($Convention.GrowLastCash -or $Convention.Basis -eq 'Earnings') {
            $cash = $yearFlow * (1 + $g)
            $timing = [decimal]0
        } else {
            $forwardDiscount = $discount
            $debt = $openingTerminalDebt
            $borrowing = $terminalBorrowing
            $ebit = $terminalEBIT
            for ($j = 0; $j -lt 250 -and ($taxLoss[0] + $taxLoss[1] -gt 0); $j++) {
                $forwardDiscount *= 1 + $terminalRate
                $tax = Settle-Tax $ebit ($debt * $debtCoupon) $taxLoss $ukDeductionsAllowance
                $reliefPV += $tax.Relief / $forwardDiscount
                $debt += $borrowing
                $borrowing *= 1 + $g
                $ebit *= 1 + $g
            }
            if ($taxLoss[0] + $taxLoss[1] -gt 0) { throw 'Terminal losses did not run off.' }
        }
        $claim = [decimal]0
        if ($Convention.Basis -eq 'Firm') { $claim = $Convention.OpeningDebt }
        $equity = $pv + ($cash / ($terminalRate - $g) + $timing) / $discount +
            $reliefPV + $Convention.Excess - $claim
        $weighted += $weights[$id] * [math]::Max([decimal]0, $equity / $Convention.Shares)
    }
    # The stand-alone F liquidation stake has zero distributions in all of these diagnostics.
    return $weighted
}

$baseline = @{ Basis = 'Owner'; MaxYears = 20; Rates = [decimal[]]@($baseRate)
    GrowLastCash = $false; OpeningDebt = $licenseDebtSep; Excess = $excessAssets; Shares = $dilutedShares }
$start = Measure-Method $baseline
if ([math]::Abs($start - [decimal]3.5162881499367021804891339993) -gt [decimal]0.00000001) {
    throw "Bridge control differs from Refute ($start)."
}
Write-Output ('Refute starting value {0:F6}' -f $start)

$methods = [ordered]@{
    Mirae = @(
        @{ Key = 'Basis'; Value = 'Firm' },
        @{ Key = 'Rates'; Value = $miraeRates },
        @{ Key = 'MaxYears'; Value = $miraeYearLimit },
        @{ Key = 'Growth'; Value = $miraeGrowth },
        @{ Key = 'GrowLastCash'; Value = $true },
        @{ Key = 'Excess'; Value = $miraeCash },
        @{ Key = 'OpeningDebt'; Value = [decimal]0 },
        @{ Key = 'Shares'; Value = $miraeShares }
    )
    SimplyWallSt = @(
        @{ Key = 'Rates'; Value = $swsRates },
        @{ Key = 'MaxYears'; Value = $swsYearLimit },
        @{ Key = 'GrowLastCash'; Value = $true },
        @{ Key = 'Excess'; Value = [decimal]0 },
        @{ Key = 'Shares'; Value = $issuedShares }
    )
    ALCapital = @(
        @{ Key = 'Rates'; Value = $alcRates },
        @{ Key = 'Basis'; Value = 'Earnings' },
        @{ Key = 'MaxYears'; Value = $alcYearLimit },
        @{ Key = 'Growth'; Value = $alcGrowth },
        @{ Key = 'StageGrowth'; Value = $alcFirstStageGrowth },
        @{ Key = 'Excess'; Value = [decimal]0 }
    )
}
foreach ($method in $methods.Keys) {
    $convention = $baseline.Clone()
    $previous = $start
    foreach ($change in $methods[$method]) {
        $convention[$change.Key] = $change.Value
        $next = Measure-Method $convention
        Write-Output ('{0} | {1} | {2:F6} | {3:+0.000000;-0.000000;0.000000}' -f $method,
            $change.Key, $next, ($next - $previous))
        $previous = $next
    }
}

# Cross-check the outside presentation using its own published figure labels.
# These calculations remain outside all valuation paths above.
$miraeOperating35 = [decimal]3646.1
$miraeTax35 = [decimal]911.5
$miraeDA35 = [decimal]30
$miraeCapex35 = [decimal]263.4
$miraeWC35 = [decimal]-541.4
$miraeRevenue34 = [decimal]6528.6
$miraeRevenue35 = [decimal]8590.2
Write-Output "Mirae 2035 reported-line FCFF $($miraeOperating35 - $miraeTax35 + $miraeDA35 - $miraeCapex35 - $miraeWC35)."
Write-Output "Mirae WC release per added revenue $(-$miraeWC35 / ($miraeRevenue35 - $miraeRevenue34))."
Write-Output "Mirae 293 days after 2025-12-31 $(([datetime]'2025-12-31').AddDays(293).ToString('yyyy-MM-dd'))."
Write-Output "Simply Wall St approximate shares implied by its rounded USDm equity value $([decimal]45200 / [decimal]170.15)."
