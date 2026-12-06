[CmdletBinding()]
param()

# Moderna stage-5 outside-view comparison.
# Monetary values are USD millions; shares are millions; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: current outside consensus as of 2026-11-22 (Kaplio aggregation).
[decimal]$consensusRevenue2026 = 2300
[decimal]$consensusRevenue2027 = 2700
[decimal]$consensusRevenue2028 = 3700
[decimal]$consensusAdjustedEps2026 = -7.46
[decimal]$consensusAdjustedEps2027 = -4.33
[decimal]$consensusAdjustedEps2028 = -2.53
[decimal]$period1DaysIn2026 = 37
[decimal]$period1DaysIn2027 = 328
[decimal]$days2027 = 365
[decimal]$period2DaysIn2027 = 37
[decimal]$period2DaysIn2028 = 329
[decimal]$days2028 = 366

# The restructuring case has no operating schedule. For the two-period diagnostic
# only, use O4 as its near-term proxy because O5 restructures in period 5.
[decimal]$o5Probability = 0.05

# Required known decimal check.
[decimal]$known = ([decimal]100 * [decimal]37 / [decimal]365) +
    ([decimal]100 * [decimal]328 / [decimal]365)
if ([decimal]::Round($known, 8) -ne [decimal]100.00000000) {
    throw 'Known re-basing check failed.'
}

# Reuse the independently restated stage-4 case schedules and valuation function.
$null = . .\04-refute-recompute.ps1

function Rebase-CalendarYears {
    param(
        [decimal]$FirstValue,
        [decimal]$SecondValue,
        [decimal]$FirstDays,
        [decimal]$SecondDays,
        [decimal]$TotalDays
    )
    return ($FirstValue * $FirstDays / $TotalDays) +
        ($SecondValue * $SecondDays / $TotalDays)
}

[decimal]$consensusP1Revenue = Rebase-CalendarYears `
    -FirstValue $consensusRevenue2026 -SecondValue $consensusRevenue2027 `
    -FirstDays $period1DaysIn2026 -SecondDays $period1DaysIn2027 -TotalDays $days2027
[decimal]$consensusP2Revenue = Rebase-CalendarYears `
    -FirstValue $consensusRevenue2027 -SecondValue $consensusRevenue2028 `
    -FirstDays $period2DaysIn2027 -SecondDays $period2DaysIn2028 -TotalDays $days2028
[decimal]$consensusP1Eps = Rebase-CalendarYears `
    -FirstValue $consensusAdjustedEps2026 -SecondValue $consensusAdjustedEps2027 `
    -FirstDays $period1DaysIn2026 -SecondDays $period1DaysIn2027 -TotalDays $days2027
[decimal]$consensusP2Eps = Rebase-CalendarYears `
    -FirstValue $consensusAdjustedEps2027 -SecondValue $consensusAdjustedEps2028 `
    -FirstDays $period2DaysIn2027 -SecondDays $period2DaysIn2028 -TotalDays $days2028
[decimal]$consensusP1NetIncome = $consensusP1Eps * $correctShares
[decimal]$consensusP2NetIncome = $consensusP2Eps * $correctShares

[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1NetIncome = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2NetIncome = 0
foreach ($case in $cases) {
    [decimal]$probability = $case.Probability
    $weightedP1Revenue += $probability * $corrected[$case.Id].Base.Rows[0].Revenue
    $weightedP1NetIncome += $probability * $corrected[$case.Id].Base.Rows[0].NetIncome
    $weightedP2Revenue += $probability * $corrected[$case.Id].Base.Rows[1].Revenue
    $weightedP2NetIncome += $probability * $corrected[$case.Id].Base.Rows[1].NetIncome
}
$weightedP1Revenue += $o5Probability * $corrected['O4'].Base.Rows[0].Revenue
$weightedP1NetIncome += $o5Probability * $corrected['O4'].Base.Rows[0].NetIncome
$weightedP2Revenue += $o5Probability * $corrected['O4'].Base.Rows[1].Revenue
$weightedP2NetIncome += $o5Probability * $corrected['O4'].Base.Rows[1].NetIncome

$o1P1 = $corrected['O1'].Base.Rows[0]
$o1P2 = $corrected['O1'].Base.Rows[1]
[decimal]$o1P1Margin = $o1P1.NetIncome / $o1P1.Revenue
[decimal]$o1P2Margin = $o1P2.NetIncome / $o1P2.Revenue

# Gap is modeled O1 net income less consensus adjusted-EPS-implied net income.
# The adjusted-to-GAAP basis is not disclosed, so the residual cannot be cleanly
# separated between margin and basis. It remains an arithmetic residual.
[decimal]$gapP1 = $o1P1.NetIncome - $consensusP1NetIncome
[decimal]$gapP2 = $o1P2.NetIncome - $consensusP2NetIncome
[decimal]$scaleP1 = ($o1P1.Revenue - $consensusP1Revenue) * $o1P1Margin
[decimal]$scaleP2 = ($o1P2.Revenue - $consensusP2Revenue) * $o1P2Margin
[decimal]$marginAndBasisResidualP1 = $gapP1 - $scaleP1
[decimal]$marginAndBasisResidualP2 = $gapP2 - $scaleP2

# Morningstar no-moat bridge: set period-11 R to r in O1 and O3 only.
[decimal]$weightedBase = $o5Probability * [decimal]0
[decimal]$weightedNoMoat = $o5Probability * [decimal]0
foreach ($case in $cases) {
    [decimal]$baseValue = $corrected[$case.Id].Base.PerShare
    $weightedBase += $case.Probability * $baseValue

    $bridgeCase = $case.PSObject.Copy()
    $bridgeCase.ReturnSpread = [decimal]0
    [decimal]$bridgeValue = (Measure-Case -Case $bridgeCase `
        -DebtShare $correctDebtShare -ShareCount $correctShares).PerShare
    $weightedNoMoat += $case.Probability * $bridgeValue
}
[decimal]$noMoatEffect = $weightedNoMoat - $weightedBase

Write-Output ('known_check={0:N8}' -f $known)
Write-Output ('shares={0:N6}; weighted_value={1:N6}; no_moat_value={2:N6}; no_moat_effect={3:N6}' -f `
    $correctShares,$weightedBase,$weightedNoMoat,$noMoatEffect)
Write-Output ('P1 consensus revenue={0:N6}; NI={1:N6}; EPS={2:N6}' -f `
    $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps)
Write-Output ('P1 weighted revenue={0:N6}; NI={1:N6}; EPS={2:N6}' -f `
    $weightedP1Revenue,$weightedP1NetIncome,($weightedP1NetIncome/$correctShares))
Write-Output ('P1 O1 revenue={0:N6}; NI={1:N6}; EPS={2:N6}' -f `
    $o1P1.Revenue,$o1P1.NetIncome,($o1P1.NetIncome/$correctShares))
Write-Output ('P1 gap={0:N6}; scale={1:N6}; residual={2:N6}' -f `
    $gapP1,$scaleP1,$marginAndBasisResidualP1)
Write-Output ('P2 consensus revenue={0:N6}; NI={1:N6}; EPS={2:N6}' -f `
    $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps)
Write-Output ('P2 weighted revenue={0:N6}; NI={1:N6}; EPS={2:N6}' -f `
    $weightedP2Revenue,$weightedP2NetIncome,($weightedP2NetIncome/$correctShares))
Write-Output ('P2 O1 revenue={0:N6}; NI={1:N6}; EPS={2:N6}' -f `
    $o1P2.Revenue,$o1P2.NetIncome,($o1P2.NetIncome/$correctShares))
Write-Output ('P2 gap={0:N6}; scale={1:N6}; residual={2:N6}' -f `
    $gapP2,$scaleP2,$marginAndBasisResidualP2)

if ([decimal]::Round($weightedBase, 6) -ne [decimal]44.894979) {
    throw 'Stage-4 weighted value did not reconcile.'
}
if ([decimal]::Round($gapP1, 6) -ne [decimal]::Round($scaleP1 + $marginAndBasisResidualP1, 6)) {
    throw 'Period-1 gap did not add.'
}
if ([decimal]::Round($gapP2, 6) -ne [decimal]::Round($scaleP2 + $marginAndBasisResidualP2, 6)) {
    throw 'Period-2 gap did not add.'
}
