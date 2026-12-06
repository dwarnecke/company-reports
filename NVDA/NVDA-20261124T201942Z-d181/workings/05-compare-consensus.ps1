# NVIDIA compare-stage consensus rebase and outside-method bridge
# All monetary inputs and outputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: latest primary company outlook.
[decimal]$actualNineMonthFy27Revenue = 293681
[decimal]$q4Fy27CompanyRevenueGuide = 130000
[decimal]$fy28CompanyGrowthGuide = 0.75
[decimal]$q4WeeksRemainingAtValuationDate = 10
[decimal]$q4WeeksTotal = 14
[decimal]$fy28WeeksInPeriod1 = 42
[decimal]$weeksPerYear = 52

# Inputs: Tenet/Intrinio/FMP Street-basis consensus as of November 23, 2026.
[decimal]$consensusQ4Fy27Revenue = 130800
[decimal]$consensusQ4Fy27Eps = 2.88
[decimal]$consensusFy28Revenue = 726000
[decimal]$consensusFy28NetIncome = 397000
[decimal]$consensusFy29Revenue = 936500
[decimal]$consensusFy29NetIncome = 506400

# Inputs: outside-method conventions used only for bridge diagnostics.
[decimal]$ton618ExplicitRate = 0.132
[decimal]$ton618TerminalGrowth = 0.040

# Required decimal-arithmetic sanity check. The imported audit constructs all
# annual discount factors by repeated decimal multiplication and never uses
# [math]::Pow.
[decimal]$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
if ([decimal]::Round($known, 6) -ne [decimal]90.909091) {
    throw 'Decimal arithmetic sanity check failed.'
}
Write-Output ("Known check: 100 / 1.10 = {0:N6}" -f $known)

# Reuse the refute stage's independently reconstructed outcome engine and
# corrected excess-asset classifications. Suppress its report, not its scope.
. .\04-refute-audit.ps1 | Out-Null

function Get-WeightedValue {
    param([Parameter(Mandatory=$true)][decimal]$DiscountRate)
    [decimal]$value = 0
    foreach ($outcome in $outcomes) {
        $result = Get-AuditValue -Outcome $outcome -DiscountRate $DiscountRate -UseBorrowing $true -HoldRatios $false
        $value += [decimal]$outcome.Probability * [decimal]$result.PerShare
    }
    # O6 is floored at zero and therefore contributes zero.
    return $value
}

# Refute-stage value before the compare correction.
[decimal]$weightedBefore = Get-WeightedValue -DiscountRate $r
[decimal]$o1ValueBefore = [decimal](Get-AuditValue -Outcome ($outcomes | Where-Object Id -eq 'O1') -DiscountRate $r -UseBorrowing $true -HoldRatios $false).PerShare

# C1: align only O1, the platform-standard path, with management's current
# FY2028 outlook. Period 1 has 10/14 of guided Q4 plus 42/52 of guided FY2028.
[decimal]$guidedFy27Revenue = $actualNineMonthFy27Revenue + $q4Fy27CompanyRevenueGuide
[decimal]$guidedFy28Revenue = $guidedFy27Revenue * ([decimal]1 + $fy28CompanyGrowthGuide)
[decimal]$correctedO1Period1Revenue =
    $q4Fy27CompanyRevenueGuide * ($q4WeeksRemainingAtValuationDate / $q4WeeksTotal) +
    $guidedFy28Revenue * ($fy28WeeksInPeriod1 / $weeksPerYear)

$o1 = $outcomes | Where-Object Id -eq 'O1'
# Preserve the model's original 515:45 Compute/Graphics mix. Q3 actual was
# 106.0:9.8, so this is also close to the latest reported segment mix.
$o1.P1Compute = $correctedO1Period1Revenue * ([decimal]515 / [decimal]560)
$o1.P1Graphics = $correctedO1Period1Revenue * ([decimal]45 / [decimal]560)

$revised = @{}
$revisedSensitivities = @{}
[decimal]$weightedAfter = 0
foreach ($outcome in $outcomes) {
    $base = Get-AuditValue -Outcome $outcome -DiscountRate $r -UseBorrowing $true -HoldRatios $false
    $revised[$outcome.Id] = $base
    $weightedAfter += [decimal]$outcome.Probability * [decimal]$base.PerShare
    if ($outcome.Id -eq 'O1') {
        $revisedSensitivities['O1'] = [pscustomobject]@{
            Minus=(Get-AuditValue -Outcome $outcome -DiscountRate ($r-[decimal]0.01) -UseBorrowing $true -HoldRatios $false).PerShare
            Plus=(Get-AuditValue -Outcome $outcome -DiscountRate ($r+[decimal]0.01) -UseBorrowing $true -HoldRatios $false).PerShare
            NoBorrow=(Get-AuditValue -Outcome $outcome -DiscountRate $r -UseBorrowing $false -HoldRatios $false).PerShare
            Held=(Get-AuditValue -Outcome $outcome -DiscountRate $r -UseBorrowing $true -HoldRatios $true).PerShare
        }
    }
}

# Consensus rebase. Period 1 uses 10/14 of the January-quarter consensus and
# 42/52 of FY2028. Period 2 uses 10/52 of FY2028 and 42/52 of FY2029. Q4 net
# income is derived from Street-basis EPS at the run's constant share count;
# later annual net-income consensus is used directly. Every displayed EPS is
# then re-derived on the run's 24.186 billion shares.
[decimal]$consensusQ4NetIncome = $consensusQ4Fy27Eps * $shares
[decimal]$consensusP1Revenue =
    $consensusQ4Fy27Revenue * ($q4WeeksRemainingAtValuationDate / $q4WeeksTotal) +
    $consensusFy28Revenue * ($fy28WeeksInPeriod1 / $weeksPerYear)
[decimal]$consensusP1NetIncome =
    $consensusQ4NetIncome * ($q4WeeksRemainingAtValuationDate / $q4WeeksTotal) +
    $consensusFy28NetIncome * ($fy28WeeksInPeriod1 / $weeksPerYear)
[decimal]$consensusP2Revenue =
    $consensusFy28Revenue * (($weeksPerYear-$fy28WeeksInPeriod1) / $weeksPerYear) +
    $consensusFy29Revenue * ($fy28WeeksInPeriod1 / $weeksPerYear)
[decimal]$consensusP2NetIncome =
    $consensusFy28NetIncome * (($weeksPerYear-$fy28WeeksInPeriod1) / $weeksPerYear) +
    $consensusFy29NetIncome * ($fy28WeeksInPeriod1 / $weeksPerYear)

[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1NetIncome = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2NetIncome = 0
foreach ($outcome in $outcomes) {
    $result = $revised[$outcome.Id]
    $weightedP1Revenue += [decimal]$outcome.Probability * [decimal]$result.Rows[0].Revenue
    $weightedP1NetIncome += [decimal]$outcome.Probability * [decimal]$result.Rows[0].NetIncome
    $weightedP2Revenue += [decimal]$outcome.Probability * [decimal]$result.Rows[1].Revenue
    $weightedP2NetIncome += [decimal]$outcome.Probability * [decimal]$result.Rows[1].NetIncome
}

# Gap decomposition against the most likely outcome O1. Scale is the revenue
# gap at O1's net margin. The residual is basis plus margin because the
# consensus provider does not disclose analyst-by-analyst adjustments or
# forecast below-operating income; no unsupported amount is assigned to basis.
$gaps = @()
foreach ($period in 1,2) {
    $modelRow = $revised['O1'].Rows[$period-1]
    [decimal]$consensusRevenue = if ($period -eq 1) { $consensusP1Revenue } else { $consensusP2Revenue }
    [decimal]$consensusNetIncome = if ($period -eq 1) { $consensusP1NetIncome } else { $consensusP2NetIncome }
    [decimal]$gap = $consensusNetIncome - [decimal]$modelRow.NetIncome
    [decimal]$scale = ($consensusRevenue - [decimal]$modelRow.Revenue) * ([decimal]$modelRow.NetIncome / [decimal]$modelRow.Revenue)
    [decimal]$basisAndMarginResidual = $gap - $scale
    $gaps += [pscustomobject]@{Period=$period;Gap=$gap;Scale=$scale;BasisAndMarginResidual=$basisAndMarginResidual}
}

# Outside-method bridge diagnostics. Each change starts from the corrected
# probability-weighted model and changes only one convention.
[decimal]$tonRateValue = Get-WeightedValue -DiscountRate $ton618ExplicitRate
[decimal]$savedG = $g
$g = $ton618TerminalGrowth
[decimal]$tonGrowthValue = Get-WeightedValue -DiscountRate $r
$g = $savedG

Write-Output 'CORRECTION'
Write-Output ("FY27 guide base={0:N3}; FY28 at +75%={1:N3}; corrected O1 P1 revenue={2:N3}; Compute={3:N3}; Graphics={4:N3}" -f $guidedFy27Revenue,$guidedFy28Revenue,$correctedO1Period1Revenue,$o1.P1Compute,$o1.P1Graphics)
Write-Output ("O1 value before={0:N6}; after={1:N6}; weighted before={2:N6}; after={3:N6}; effect={4:N6}" -f $o1ValueBefore,$revised['O1'].PerShare,$weightedBefore,$weightedAfter,($weightedAfter-$weightedBefore))

Write-Output 'CONSENSUS REBASE'
Write-Output 'Period|Series|Revenue|Net income|EPS'
Write-Output ("1|Consensus Street basis|{0:N3}|{1:N3}|{2:N4}" -f $consensusP1Revenue,$consensusP1NetIncome,($consensusP1NetIncome/$shares))
Write-Output ("1|Probability-weighted model|{0:N3}|{1:N3}|{2:N4}" -f $weightedP1Revenue,$weightedP1NetIncome,($weightedP1NetIncome/$shares))
Write-Output ("1|Most likely O1|{0:N3}|{1:N3}|{2:N4}" -f $revised['O1'].Rows[0].Revenue,$revised['O1'].Rows[0].NetIncome,([decimal]$revised['O1'].Rows[0].NetIncome/$shares))
Write-Output ("2|Consensus Street basis|{0:N3}|{1:N3}|{2:N4}" -f $consensusP2Revenue,$consensusP2NetIncome,($consensusP2NetIncome/$shares))
Write-Output ("2|Probability-weighted model|{0:N3}|{1:N3}|{2:N4}" -f $weightedP2Revenue,$weightedP2NetIncome,($weightedP2NetIncome/$shares))
Write-Output ("2|Most likely O1|{0:N3}|{1:N3}|{2:N4}" -f $revised['O1'].Rows[1].Revenue,$revised['O1'].Rows[1].NetIncome,([decimal]$revised['O1'].Rows[1].NetIncome/$shares))

Write-Output 'GAPS'
Write-Output 'Period|Net income gap|Scale|Unallocated basis+margin residual'
foreach ($gapRow in $gaps) {
    Write-Output ("{0}|{1:N3}|{2:N3}|{3:N3}" -f $gapRow.Period,$gapRow.Gap,$gapRow.Scale,$gapRow.BasisAndMarginResidual)
}

Write-Output 'BRIDGES'
Write-Output ("TON618 flat 13.2% rate|value={0:N6}|effect={1:N6}" -f $tonRateValue,($tonRateValue-$weightedAfter))
Write-Output ("TON618 4.0% terminal growth|value={0:N6}|effect={1:N6}" -f $tonGrowthValue,($tonGrowthValue-$weightedAfter))

Write-Output 'REVISED O1 SENSITIVITIES'
$o1s = $revisedSensitivities['O1']
Write-Output ("O1|r-100bp={0:N6}|r+100bp={1:N6}|no borrowing={2:N6}|ratios held={3:N6}" -f $o1s.Minus,$o1s.Plus,$o1s.NoBorrow,$o1s.Held)

Write-Output 'OUTCOMES'
foreach ($outcome in $outcomes) {
    Write-Output ("{0}|{1}|{2:N2}|{3:N6}" -f $outcome.Id,$outcome.Name,$outcome.Probability,$revised[$outcome.Id].PerShare)
}
Write-Output 'O6|Commitment restructuring|0.01|0.000000'
Write-Output ("Weighted|1.00|{0:N6}" -f $weightedAfter)
