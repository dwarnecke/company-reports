$ErrorActionPreference = 'Stop'

# Walmart review-stage independent final checks.
# USD millions except per-share values. New arithmetic is [decimal], and every
# discount factor is formed by repeated multiplication, never [math]::Pow.

# Required known decimal calculation.
[decimal]$reviewKnownLeft = 8
[decimal]$reviewKnownRight = 7
[decimal]$reviewKnownResult = $reviewKnownLeft * $reviewKnownRight
if ($reviewKnownResult -ne [decimal]56) { throw 'Decimal arithmetic check failed.' }

# Applied-finding and final-table inputs.
[decimal]$reviewTreasury = 0.0491
[decimal]$reviewErp = 0.0441
[decimal]$reviewRate = $reviewTreasury + $reviewErp
[decimal]$reviewPriorRate = 0.0933
[decimal]$reviewProbabilityTolerance = 0.000000001
[decimal]$reviewProbabilityStep = 0.05

# Exact refute-stage results to be checked, not used in valuation calculations.
$reportedExact = @{
    O1 = [decimal]47.886700
    O2 = [decimal]36.352814
    O3 = [decimal]17.810132
    O4 = [decimal]26.412614
}
$printedFinal = @{
    O1 = [decimal]47.89
    O2 = [decimal]36.35
    O3 = [decimal]17.81
    O4 = [decimal]26.41
}
$printedPrior = @{
    O1 = [decimal]47.80
    O2 = [decimal]36.30
    O3 = [decimal]17.79
    O4 = [decimal]26.37
}

# Reuse the recorded model drivers and primary-source inputs, while suppressing
# its output. The valuation function below is a separate implementation.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function Invoke-ReviewValuation {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)][decimal]$Rate,
        [bool]$NoBorrowing = $false,
        [bool]$HoldPeriodThreeRatios = $false
    )

    [decimal]$reviewUs = 0
    [decimal]$reviewIntl = 0
    [decimal]$reviewSams = 0
    [decimal]$reviewPriorNwc = $openingNwc
    [decimal]$reviewDebt = $openingDebt
    [decimal]$reviewDiscount = 1
    [decimal]$reviewExplicitPv = 0
    [decimal]$reviewLastRevenue = 0
    [decimal]$reviewLastOperatingIncome = 0

    for ($reviewPeriod = 0; $reviewPeriod -lt 10; $reviewPeriod++) {
        if ($reviewPeriod -eq 0) {
            $reviewUs = $fy27Us * (($remainingFy27Days / $yearDays) + (($nextFyDays / $yearDays) * (1 + $Outcome.UsGrowth[$reviewPeriod])))
            $reviewIntl = $fy27International * (($remainingFy27Days / $yearDays) + (($nextFyDays / $yearDays) * (1 + $Outcome.IntlGrowth[$reviewPeriod])))
            $reviewSams = $fy27Sams * (($remainingFy27Days / $yearDays) + (($nextFyDays / $yearDays) * (1 + $Outcome.SamsGrowth[$reviewPeriod])))
        } else {
            $reviewUs *= 1 + $Outcome.UsGrowth[$reviewPeriod]
            $reviewIntl *= 1 + $Outcome.IntlGrowth[$reviewPeriod]
            $reviewSams *= 1 + $Outcome.SamsGrowth[$reviewPeriod]
        }

        [int]$reviewRatioPeriod = $reviewPeriod
        if ($HoldPeriodThreeRatios -and $reviewPeriod -gt 2) { $reviewRatioPeriod = 2 }
        [decimal]$reviewRevenue = $reviewUs + $reviewIntl + $reviewSams + $corporateRevenue
        [decimal]$reviewOperatingIncome = ($reviewUs * $Outcome.UsMargin[$reviewRatioPeriod]) + ($reviewIntl * $Outcome.IntlMargin[$reviewRatioPeriod]) + ($reviewSams * $Outcome.SamsMargin[$reviewRatioPeriod]) - ($reviewRevenue * $Outcome.CorpCost[$reviewRatioPeriod])
        [decimal]$reviewInterest = $reviewDebt * $interestRate
        [decimal]$reviewNetIncome = ($reviewOperatingIncome - $reviewInterest) * (1 - $taxRate) * (1 - $nciRate)
        [decimal]$reviewDa = $reviewRevenue * $Outcome.Da[$reviewRatioPeriod]
        [decimal]$reviewCapex = $reviewRevenue * $Outcome.Capex[$reviewRatioPeriod]
        [decimal]$reviewEndingNwc = $reviewRevenue * $Outcome.Nwc[$reviewRatioPeriod]
        [decimal]$reviewWcInvestment = $reviewEndingNwc - $reviewPriorNwc
        [decimal]$reviewOtherInvestment = ($reviewRevenue * $Outcome.Other[$reviewPeriod]) + $Outcome.Reset[$reviewPeriod]
        [decimal]$reviewNetInvestment = $reviewCapex - $reviewDa + $reviewWcInvestment + $reviewOtherInvestment
        [decimal]$reviewBorrowing = 0
        if (-not $NoBorrowing) { $reviewBorrowing = $debtFraction * $reviewNetInvestment }
        [decimal]$reviewOwnerCashFlow = $reviewNetIncome - $reviewNetInvestment + $reviewBorrowing

        $reviewDebt += $reviewBorrowing
        $reviewDiscount *= 1 + $Rate
        $reviewExplicitPv += $reviewOwnerCashFlow / $reviewDiscount
        $reviewPriorNwc = $reviewEndingNwc
        $reviewLastRevenue = $reviewRevenue
        $reviewLastOperatingIncome = $reviewOperatingIncome
    }

    [decimal]$reviewNextRevenue = $reviewLastRevenue * (1 + $Outcome.G)
    [decimal]$reviewNextOperatingIncome = $reviewNextRevenue * ($reviewLastOperatingIncome / $reviewLastRevenue)
    [decimal]$reviewNextNetIncome = ($reviewNextOperatingIncome - ($reviewDebt * $interestRate)) * (1 - $taxRate) * (1 - $nciRate)
    [decimal]$reviewNextNopat = $reviewNextOperatingIncome * (1 - $taxRate)
    [decimal]$reviewReturn = $Rate
    if ($Outcome.Moat) { $reviewReturn = $Outcome.R }
    [decimal]$reviewNextInvestment = ($Outcome.G / $reviewReturn) * $reviewNextNopat
    [decimal]$reviewNextBorrowing = 0
    if (-not $NoBorrowing) { $reviewNextBorrowing = $debtFraction * $reviewNextInvestment }
    [decimal]$reviewNextOwnerCashFlow = $reviewNextNetIncome - $reviewNextInvestment + $reviewNextBorrowing
    [decimal]$reviewTerminalValue = $reviewNextOwnerCashFlow / ($Rate - $Outcome.G)
    [decimal]$reviewTerminalPv = $reviewTerminalValue / $reviewDiscount
    [decimal]$reviewEquityValue = $reviewExplicitPv + $reviewTerminalPv + $excessAssets
    [decimal]$reviewPerShare = $reviewEquityValue / $shares
    if ($reviewPerShare -lt 0) { $reviewPerShare = 0 }

    return [pscustomobject]@{
        Id = $Outcome.Id
        ExplicitPv = $reviewExplicitPv
        NextNopat = $reviewNextNopat
        NextInvestment = $reviewNextInvestment
        TerminalValue = $reviewTerminalValue
        TerminalPv = $reviewTerminalPv
        EquityValue = $reviewEquityValue
        PerShare = $reviewPerShare
    }
}

# Baseline checks touched by R2 and R3.
[decimal]$reviewDebtFraction = [decimal]64292 / [decimal]151946
[decimal]$reviewOctober2025Debt = 8401 + 3523 + 842 + 34445 + 5916
[decimal]$reviewOctober2025CapitalWithOffset = $reviewOctober2025Debt + 102206 + 306 - 10582 - 5675
[decimal]$reviewOctober2026CapitalWithOffset = 64292 + 106468 + 293 - 13432 - 5675
[decimal]$reviewAverageCapitalWithOffset = ($reviewOctober2025CapitalWithOffset + $reviewOctober2026CapitalWithOffset) / 2
[decimal]$reviewNopat = 33535 * (1 - [decimal]0.24)
[decimal]$reviewTimingRoic = $reviewNopat / $reviewAverageCapitalWithOffset
[decimal]$reviewOctober2025CapitalNoOffset = $reviewOctober2025CapitalWithOffset + 5675
[decimal]$reviewOctober2026CapitalNoOffset = $reviewOctober2026CapitalWithOffset + 5675
[decimal]$reviewNoOffsetRoic = $reviewNopat / (($reviewOctober2025CapitalNoOffset + $reviewOctober2026CapitalNoOffset) / 2)

if ($reviewRate -ne [decimal]0.0932) { throw 'R1 discount-rate check failed.' }
if ($reviewDebtFraction -ne $debtFraction) { throw 'R2 debt-fraction check failed.' }

# Recompute all outcomes affected by R1 at both the old and corrected rates.
$reviewResults = @{}
[decimal]$reviewProbabilitySum = 0
[decimal]$reviewWeightedExact = 0
[decimal]$reviewWeightedPrior = 0
[decimal]$reviewWeightedPrinted = 0
foreach ($outcome in $cases) {
    if ([string]::IsNullOrWhiteSpace($outcome.Id) -or [string]::IsNullOrWhiteSpace($outcome.Name)) { throw 'Outcome ID/name check failed.' }
    if (($outcome.Probability % $reviewProbabilityStep) -ne 0) { throw "Probability step check failed for $($outcome.Id)." }
    $reviewCurrent = Invoke-ReviewValuation -Outcome $outcome -Rate $reviewRate
    $reviewPrior = Invoke-ReviewValuation -Outcome $outcome -Rate $reviewPriorRate
    $reviewDifference = $reviewCurrent.PerShare - $reportedExact[$outcome.Id]
    if ($reviewDifference -lt 0) { $reviewDifference = -$reviewDifference }
    if ($reviewDifference -gt [decimal]0.000001) { throw "Exact value mismatch for $($outcome.Id)." }
    if ([decimal]::Round($reviewCurrent.PerShare,2) -ne $printedFinal[$outcome.Id]) { throw "Printed value mismatch for $($outcome.Id)." }
    if ([decimal]::Round($reviewPrior.PerShare,2) -ne $printedPrior[$outcome.Id]) { throw "Prior change-log value mismatch for $($outcome.Id)." }
    $reviewProbabilitySum += $outcome.Probability
    $reviewWeightedExact += $outcome.Probability * $reviewCurrent.PerShare
    $reviewWeightedPrior += $outcome.Probability * $reviewPrior.PerShare
    $reviewWeightedPrinted += $outcome.Probability * $printedFinal[$outcome.Id]
    $reviewResults[$outcome.Id] = $reviewCurrent
}

[decimal]$reviewProbabilityError = $reviewProbabilitySum - 1
if ($reviewProbabilityError -lt 0) { $reviewProbabilityError = -$reviewProbabilityError }
if ($reviewProbabilityError -gt $reviewProbabilityTolerance) { throw 'Probability total check failed.' }
if ([decimal]::Round($reviewWeightedPrinted,2) -ne [decimal]38.84) { throw 'Printed weighted-value check failed.' }

# R1 must reproduce its reported weighted effect to the cent.
[decimal]$reviewR1Effect = $reviewWeightedExact - $reviewWeightedPrior
if ([decimal]::Round($reviewR1Effect,2) -ne [decimal]0.06) { throw 'R1 effect check failed.' }

# Every R1-changed outcome must be represented in the recorded refute change log.
$reviewChangeLogIds = @('O1','O2','O3','O4')
foreach ($outcome in $cases) {
    if ($reviewChangeLogIds -notcontains $outcome.Id) { throw "Missing change-log outcome $($outcome.Id)." }
}

# Construct, parse, and strictly validate the final bare-array JSON.
$reviewJsonObjects = @()
foreach ($outcome in $cases) {
    $reviewJsonObjects += [ordered]@{
        name = [string]$outcome.Name
        probability = [decimal]$outcome.Probability
        fair_value = [decimal]$printedFinal[$outcome.Id]
    }
}
$reviewJson = $reviewJsonObjects | ConvertTo-Json -Depth 3 -Compress
$reviewParsed = $reviewJson | ConvertFrom-Json
if ($reviewParsed.Count -ne $cases.Count) { throw 'JSON outcome count failed.' }
for ($reviewIndex = 0; $reviewIndex -lt $reviewParsed.Count; $reviewIndex++) {
    $reviewPropertyNames = @($reviewParsed[$reviewIndex].PSObject.Properties.Name)
    if ($reviewPropertyNames.Count -ne 3 -or $reviewPropertyNames[0] -ne 'name' -or $reviewPropertyNames[1] -ne 'probability' -or $reviewPropertyNames[2] -ne 'fair_value') { throw 'JSON shape check failed.' }
    if ($reviewParsed[$reviewIndex].name -ne $cases[$reviewIndex].Name) { throw 'JSON name mismatch.' }
    if ([decimal]$reviewParsed[$reviewIndex].probability -ne $cases[$reviewIndex].Probability) { throw 'JSON probability mismatch.' }
    if ([decimal]$reviewParsed[$reviewIndex].fair_value -ne $printedFinal[$cases[$reviewIndex].Id]) { throw 'JSON fair-value mismatch.' }
}

'KNOWN|{0} x {1} = {2}' -f $reviewKnownLeft,$reviewKnownRight,$reviewKnownResult
'FINDING|R1|r={0:P2}|Prior weighted={1:N6}|Corrected weighted={2:N6}|Effect={3:N6}' -f $reviewRate,$reviewWeightedPrior,$reviewWeightedExact,$reviewR1Effect
'FINDING|R2|L={0:N10}|Model L={1:N10}|Difference={2:N12}' -f $reviewDebtFraction,$debtFraction,($reviewDebtFraction-$debtFraction)
'FINDING|R3|Timing ROIC={0:P4}|No-offset ROIC={1:P4}|Begin capital={2:N3}|End capital={3:N3}' -f $reviewTimingRoic,$reviewNoOffsetRoic,$reviewOctober2025CapitalWithOffset,$reviewOctober2026CapitalWithOffset
foreach ($outcome in $cases) {
    $reviewResult = $reviewResults[$outcome.Id]
    'OUTCOME|{0}|Explicit PV={1:N3}|P11 NOPAT={2:N3}|P11 investment={3:N3}|TV={4:N3}|PV TV={5:N3}|Equity={6:N3}|Value={7:N6}|Printed={8:N2}' -f $outcome.Id,$reviewResult.ExplicitPv,$reviewResult.NextNopat,$reviewResult.NextInvestment,$reviewResult.TerminalValue,$reviewResult.TerminalPv,$reviewResult.EquityValue,$reviewResult.PerShare,$printedFinal[$outcome.Id]
}
'FINAL|Probability={0:N10}|Exact weighted={1:N6}|Printed-input weighted={2:N6}|Rounded={3:N2}' -f $reviewProbabilitySum,$reviewWeightedExact,$reviewWeightedPrinted,([decimal]::Round($reviewWeightedPrinted,2))
'JSON|{0}' -f $reviewJson
