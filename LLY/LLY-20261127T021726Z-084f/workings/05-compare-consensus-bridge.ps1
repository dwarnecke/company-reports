Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Eli Lilly compare-stage consensus rebasing and outside-method bridge.
# USD millions except EPS and per-share values. All inputs are at the top.
[decimal]$knownLeft = 2
[decimal]$knownRight = 3
[decimal]$knownResult = $knownLeft + $knownRight
if ($knownResult -ne [decimal]5) { throw 'Decimal smoke test failed.' }

# Kaplio consensus dated November 24, 2026. EPS is adjusted/non-GAAP.
[decimal]$consensus2026Revenue = 91300
[decimal]$consensus2027Revenue = 107000
[decimal]$consensus2028Revenue = 119000
[decimal]$consensus2026Eps = 35.46
[decimal]$consensus2027Eps = 50.68
[decimal]$consensus2028Eps = 57.93

# Lilly reported nine-month 2026 actuals and the run's fixed diluted shares.
[decimal]$nineMonth2026Revenue = 67170
[decimal]$nineMonth2026AdjustedEps = 24.41
[decimal]$fixedShares = 894
[decimal]$remainingQ4Days = 35
[decimal]$q4Days = 92
[decimal]$days2027InPeriodOne = 330
[decimal]$daysIn2027 = 365
[decimal]$days2027InPeriodTwo = 35
[decimal]$days2028InPeriodTwo = 331
[decimal]$daysIn2028 = 366

# Observable adjusted-to-model basis item: nine-month amortization excluded by
# Lilly's non-GAAP measure, annualized and tax-affected at the run's 21% tax rate.
[decimal]$nineMonthExcludedAmortization = 381
[decimal]$modelTaxRate = 0.21
[decimal]$annualizedExcludedAmortization = $nineMonthExcludedAmortization / [decimal]9 * [decimal]12
[decimal]$q4ExcludedAmortization = $annualizedExcludedAmortization - $nineMonthExcludedAmortization

# Outside DCF conventions disclosed by Trefis on November 16, 2026.
[decimal]$trefisDiscountRate = 0.0670
[decimal]$trefisTerminalGrowth = 0.0300
[decimal]$trefisReturnOnNewCapital = 0.2680

# Load the independently corrected schedules and valuation engine from Stage 4.
# Its output is suppressed; all compare-stage outputs below are generated here.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

function Rebase-AnnualSeries {
    param(
        [decimal]$ActualNineMonth,
        [decimal]$Calendar2026,
        [decimal]$Calendar2027,
        [decimal]$Calendar2028
    )
    [decimal]$remainingQ4 = $Calendar2026 - $ActualNineMonth
    [decimal]$periodOne = $remainingQ4 * ($remainingQ4Days / $q4Days) + $Calendar2027 * ($days2027InPeriodOne / $daysIn2027)
    [decimal]$periodTwo = $Calendar2027 * ($days2027InPeriodTwo / $daysIn2027) + $Calendar2028 * ($days2028InPeriodTwo / $daysIn2028)
    return [pscustomobject]@{ PeriodOne=$periodOne; PeriodTwo=$periodTwo }
}

function Get-ConventionValue {
    param(
        $Outcome,
        $Result,
        [decimal]$Rate,
        [decimal]$TerminalGrowth,
        [decimal]$TerminalReturn
    )
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    foreach ($row in $Result.Rows) {
        $discountFactor *= ([decimal]1 + $Rate)
        $pvExplicit += $row.OwnerCashFlow / $discountFactor
    }
    $last = $Result.Rows[-1]
    [decimal]$revenue11 = $last.Revenue * ([decimal]1 + $TerminalGrowth)
    [decimal]$operatingIncome11 = $revenue11 * $last.Margin
    [decimal]$nopat11 = $operatingIncome11 * ([decimal]1 - $modelTaxRate)
    [decimal]$interest11 = $last.EndingDebt * $Outcome.Interest
    [decimal]$pretax11 = $operatingIncome11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $modelTaxRate } else { 0 }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$netInvestment11 = ($TerminalGrowth / $TerminalReturn) * $nopat11
    [decimal]$netBorrowing11 = $debtShare * $netInvestment11
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $discountFactor
    [decimal]$unfloored = $pvExplicit + $pvTerminal + $excessAssetsAdded
    [decimal]$floored = if ($unfloored -gt 0) { $unfloored } else { 0 }
    return $floored / $fixedShares
}

$consensusRevenue = Rebase-AnnualSeries $nineMonth2026Revenue $consensus2026Revenue $consensus2027Revenue $consensus2028Revenue
[decimal]$consensus2026AdjustedIncome = $consensus2026Eps * $fixedShares
[decimal]$consensus2027AdjustedIncome = $consensus2027Eps * $fixedShares
[decimal]$consensus2028AdjustedIncome = $consensus2028Eps * $fixedShares
[decimal]$nineMonth2026AdjustedIncome = $nineMonth2026AdjustedEps * $fixedShares
$consensusIncome = Rebase-AnnualSeries $nineMonth2026AdjustedIncome $consensus2026AdjustedIncome $consensus2027AdjustedIncome $consensus2028AdjustedIncome

[decimal]$consensusP1Eps = $consensusIncome.PeriodOne / $fixedShares
[decimal]$consensusP2Eps = $consensusIncome.PeriodTwo / $fixedShares

[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1Income = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2Income = 0
foreach ($o in $outcomes) {
    $c = $corrected[$o.Id]
    $weightedP1Revenue += $o.Probability * $c.Rows[0].Revenue
    $weightedP1Income += $o.Probability * $c.Rows[0].NetIncome
    $weightedP2Revenue += $o.Probability * $c.Rows[1].Revenue
    $weightedP2Income += $o.Probability * $c.Rows[1].NetIncome
}

$w1 = $corrected['W1']
[decimal]$basisP1Pretax = $q4ExcludedAmortization * ($remainingQ4Days / $q4Days) + $annualizedExcludedAmortization * ($days2027InPeriodOne / $daysIn2027)
[decimal]$basisP2Pretax = $annualizedExcludedAmortization * ($days2027InPeriodTwo / $daysIn2027) + $annualizedExcludedAmortization * ($days2028InPeriodTwo / $daysIn2028)
[decimal]$basisP1 = $basisP1Pretax * ([decimal]1 - $modelTaxRate)
[decimal]$basisP2 = $basisP2Pretax * ([decimal]1 - $modelTaxRate)
[decimal]$gapP1 = $consensusIncome.PeriodOne - $w1.Rows[0].NetIncome
[decimal]$gapP2 = $consensusIncome.PeriodTwo - $w1.Rows[1].NetIncome
[decimal]$w1P1NetMargin = $w1.Rows[0].NetIncome / $w1.Rows[0].Revenue
[decimal]$w1P2NetMargin = $w1.Rows[1].NetIncome / $w1.Rows[1].Revenue
[decimal]$scaleP1 = ($consensusRevenue.PeriodOne - $w1.Rows[0].Revenue) * $w1P1NetMargin
[decimal]$scaleP2 = ($consensusRevenue.PeriodTwo - $w1.Rows[1].Revenue) * $w1P2NetMargin
[decimal]$marginP1 = $gapP1 - $basisP1 - $scaleP1
[decimal]$marginP2 = $gapP2 - $basisP2 - $scaleP2

[decimal]$weightedTrefisRate = 0
[decimal]$weightedTrefisGrowth = 0
[decimal]$weightedTrefisReturn = 0
foreach ($o in $outcomes) {
    $c = $corrected[$o.Id]
    [decimal]$returnAtTrefisRate = if ($o.Id -eq 'W1') { $o.R } else { $trefisDiscountRate }
    [decimal]$returnAtModelRate = if ($o.Id -eq 'W1') { $o.R } else { $baseRate }
    $weightedTrefisRate += $o.Probability * (Get-ConventionValue $o $c $trefisDiscountRate $o.G $returnAtTrefisRate)
    $weightedTrefisGrowth += $o.Probability * (Get-ConventionValue $o $c $baseRate $trefisTerminalGrowth $returnAtModelRate)
    $weightedTrefisReturn += $o.Probability * (Get-ConventionValue $o $c $baseRate $o.G $trefisReturnOnNewCapital)
}

Write-Output "DECIMAL CHECK: 2 + 3 = $knownResult"
Write-Output ("CONSENSUS|P1 revenue={0:N6}|P1 adjusted income={1:N6}|P1 EPS={2:N6}|P2 revenue={3:N6}|P2 adjusted income={4:N6}|P2 EPS={5:N6}" -f $consensusRevenue.PeriodOne,$consensusIncome.PeriodOne,$consensusP1Eps,$consensusRevenue.PeriodTwo,$consensusIncome.PeriodTwo,$consensusP2Eps)
Write-Output ("PROBABILITY WEIGHTED|P1 revenue={0:N6}|P1 net income={1:N6}|P1 EPS={2:N6}|P2 revenue={3:N6}|P2 net income={4:N6}|P2 EPS={5:N6}" -f $weightedP1Revenue,$weightedP1Income,($weightedP1Income/$fixedShares),$weightedP2Revenue,$weightedP2Income,($weightedP2Income/$fixedShares))
Write-Output ("MOST LIKELY W1|P1 revenue={0:N6}|P1 net income={1:N6}|P1 EPS={2:N6}|P2 revenue={3:N6}|P2 net income={4:N6}|P2 EPS={5:N6}" -f $w1.Rows[0].Revenue,$w1.Rows[0].NetIncome,($w1.Rows[0].NetIncome/$fixedShares),$w1.Rows[1].Revenue,$w1.Rows[1].NetIncome,($w1.Rows[1].NetIncome/$fixedShares))
Write-Output ("GAP P1|total={0:N6}|basis={1:N6}|scale={2:N6}|margin/residual={3:N6}|check={4}" -f $gapP1,$basisP1,$scaleP1,$marginP1,($gapP1-$basisP1-$scaleP1-$marginP1))
Write-Output ("GAP P2|total={0:N6}|basis={1:N6}|scale={2:N6}|margin/residual={3:N6}|check={4}" -f $gapP2,$basisP2,$scaleP2,$marginP2,($gapP2-$basisP2-$scaleP2-$marginP2))
Write-Output ("BRIDGE BASE|weighted={0:N8}|W1-only={1:N8}|effect={2:N8}" -f $weightedCorrected,$w1.PerShare,($w1.PerShare-$weightedCorrected))
Write-Output ("BRIDGE TREFIS RATE|value={0:N8}|effect={1:N8}" -f $weightedTrefisRate,($weightedTrefisRate-$weightedCorrected))
Write-Output ("BRIDGE TREFIS TERMINAL GROWTH|value={0:N8}|effect={1:N8}" -f $weightedTrefisGrowth,($weightedTrefisGrowth-$weightedCorrected))
Write-Output ("BRIDGE TREFIS RETURN ON NEW CAPITAL|value={0:N8}|effect={1:N8}" -f $weightedTrefisReturn,($weightedTrefisReturn-$weightedCorrected))
