# UNH compare-stage consensus rebase and outside-method bridge.
# Valuation date: 2026-11-24. USD millions except per-share values.
# Uses [decimal] and reuses the independently checked refute-stage schedules.

$ErrorActionPreference = 'Stop'

# -----------------
# Outside inputs
# -----------------
# MarketScreener analyst consensus as displayed 2026-11-24.
[decimal]$ConsensusQ4Revenue = 112395
[decimal]$ConsensusQ4NetIncome = 1757
[decimal]$ConsensusFY2027Revenue = 463147
[decimal]$ConsensusFY2027NetIncome = 20174
[decimal]$ConsensusFY2028Revenue = 489511
[decimal]$ConsensusFY2028NetIncome = 22991

# Run conventions.
[decimal]$RunShares = 902
[decimal]$RemainingQ4Days = 37
[decimal]$Q4Days = 92
[decimal]$FY2027DaysInP1 = 328
[decimal]$FY2027Days = 365
[decimal]$FY2027DaysInP2 = 37
[decimal]$FY2028DaysInP2 = 329
[decimal]$FY2028Days = 366

# Trefis disclosed conventions.
[decimal]$TrefisDiscountRate = 0.0825
[decimal]$TrefisTerminalGrowth = 0.0200
[decimal]$TrefisStyleCashAdjustment = 25845 # Q3 cash and equivalents; Trefis states cash is added after EV.

# Load the refute-stage functions and corrected outcome schedules. Suppress its report.
. .\04-refute-recompute.ps1 | Out-Null

function Assert-Close([string]$Label,[decimal]$Actual,[decimal]$Expected,[decimal]$Tolerance = [decimal]0.000001) {
    [decimal]$difference = $Actual - $Expected
    if (($difference -gt $Tolerance) -or ($difference -lt -$Tolerance)) {
        throw "$Label failed: $Actual versus $Expected"
    }
}

# Known repeated-multiplication check required by the run policy.
[decimal]$known = 1
$known *= 1.10
$known *= 1.10
Assert-Close 'Known repeated multiplication' $known 1.21

# -----------------
# Consensus rebase
# -----------------
[decimal]$ConsensusP1Revenue = ($ConsensusQ4Revenue * $RemainingQ4Days / $Q4Days) +
    ($ConsensusFY2027Revenue * $FY2027DaysInP1 / $FY2027Days)
[decimal]$ConsensusP1NetIncome = ($ConsensusQ4NetIncome * $RemainingQ4Days / $Q4Days) +
    ($ConsensusFY2027NetIncome * $FY2027DaysInP1 / $FY2027Days)
[decimal]$ConsensusP2Revenue = ($ConsensusFY2027Revenue * $FY2027DaysInP2 / $FY2027Days) +
    ($ConsensusFY2028Revenue * $FY2028DaysInP2 / $FY2028Days)
[decimal]$ConsensusP2NetIncome = ($ConsensusFY2027NetIncome * $FY2027DaysInP2 / $FY2027Days) +
    ($ConsensusFY2028NetIncome * $FY2028DaysInP2 / $FY2028Days)

$Comparison = @()
for ($period = 0; $period -lt 2; $period++) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNetIncome = 0
    foreach ($item in $Review) {
        $weightedRevenue += $item.Probability * $item.Corrected.Rows[$period].Revenue
        $weightedNetIncome += $item.Probability * $item.Corrected.Rows[$period].NetIncome
    }
    $mostLikely = $Review | Where-Object { $_.Id -eq 1 }
    $Comparison += [pscustomobject]@{
        Period = $period + 1
        WeightedRevenue = $weightedRevenue
        WeightedNetIncome = $weightedNetIncome
        WeightedEps = $weightedNetIncome / $RunShares
        Id1Revenue = [decimal]$mostLikely.Corrected.Rows[$period].Revenue
        Id1NetIncome = [decimal]$mostLikely.Corrected.Rows[$period].NetIncome
        Id1Eps = [decimal]$mostLikely.Corrected.Rows[$period].NetIncome / $RunShares
        ConsensusRevenue = if ($period -eq 0) { $ConsensusP1Revenue } else { $ConsensusP2Revenue }
        ConsensusNetIncome = if ($period -eq 0) { $ConsensusP1NetIncome } else { $ConsensusP2NetIncome }
        ConsensusEps = if ($period -eq 0) { $ConsensusP1NetIncome / $RunShares } else { $ConsensusP2NetIncome / $RunShares }
    }
}

# Gap is consensus less the most-likely outcome. Both series use common net income,
# and EPS is recomputed at 902 shares, so no supported basis adjustment remains.
$Gaps = foreach ($row in $Comparison) {
    [decimal]$gap = $row.ConsensusNetIncome - $row.Id1NetIncome
    [decimal]$id1Margin = $row.Id1NetIncome / $row.Id1Revenue
    [decimal]$scale = ($row.ConsensusRevenue - $row.Id1Revenue) * $id1Margin
    [decimal]$basis = 0
    [decimal]$margin = $gap - $basis - $scale
    Assert-Close "Gap adds, period $($row.Period)" ($basis + $scale + $margin) $gap
    [pscustomobject]@{ Period=$row.Period; Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin }
}

# -----------------
# Trefis convention bridge
# -----------------
[decimal]$OriginalGrowth = $G
[decimal]$BaseWeighted = 0
[decimal]$RateOnlyWeighted = 0
[decimal]$RateAndGrowthWeighted = 0
[decimal]$FcffWeighted = 0
foreach ($case in $Scenarios) {
    $base = Value-Outcome $case $R 'Corrected'
    $rateOnly = Value-Outcome $case $TrefisDiscountRate 'Corrected'
    $G = $TrefisTerminalGrowth
    $rateAndGrowth = Value-Outcome $case $TrefisDiscountRate 'Corrected'
    $G = $OriginalGrowth
    $BaseWeighted += $case.Probability * $base.PerShare
    $RateOnlyWeighted += $case.Probability * $rateOnly.PerShare
    $RateAndGrowthWeighted += $case.Probability * $rateAndGrowth.PerShare

    # Change the cash-flow convention from levered owner cash flow to FCFF while
    # retaining the run's operating forecasts, debt classification and $0 excess assets.
    [decimal]$openingDebtForYear = $OpeningDebt
    [decimal]$discountDenominator = 1
    [decimal]$pvFcff = 0
    foreach ($periodRow in $rateAndGrowth.Rows) {
        [decimal]$netBorrowing = $periodRow.Debt - $openingDebtForYear
        [decimal]$afterTaxInterest = ($openingDebtForYear * $case.DebtCost) * (1 - $TaxRate)
        [decimal]$fcff = $periodRow.OwnerCashFlow - $netBorrowing + $afterTaxInterest
        $discountDenominator *= (1 + $TrefisDiscountRate)
        $pvFcff += $fcff / $discountDenominator
        $openingDebtForYear = $periodRow.Debt
    }
    [decimal]$terminalBorrowing = $L * $rateAndGrowth.P11NetInvestment
    [decimal]$terminalAfterTaxInterest = ($openingDebtForYear * $case.DebtCost) * (1 - $TaxRate)
    [decimal]$p11Fcff = $rateAndGrowth.P11OwnerCashFlow - $terminalBorrowing + $terminalAfterTaxInterest
    [decimal]$fcffTerminalValue = $p11Fcff / ($TrefisDiscountRate - $TrefisTerminalGrowth)
    [decimal]$fcffEnterpriseValue = $pvFcff + ($fcffTerminalValue / $discountDenominator)
    [decimal]$fcffEquityValue = $fcffEnterpriseValue - $OpeningDebt + $ExcessAssets
    [decimal]$fcffPerShare = if ($fcffEquityValue -lt 0) { 0 } else { $fcffEquityValue / $RunShares }
    $FcffWeighted += $case.Probability * $fcffPerShare
}
[decimal]$FcffWithCashWeighted = $FcffWeighted + ($TrefisStyleCashAdjustment / $RunShares)

Write-Output ('Consensus P1: revenue={0:N2}; net income={1:N2}; EPS@902={2:N2}' -f $ConsensusP1Revenue,$ConsensusP1NetIncome,($ConsensusP1NetIncome/$RunShares))
Write-Output ('Consensus P2: revenue={0:N2}; net income={1:N2}; EPS@902={2:N2}' -f $ConsensusP2Revenue,$ConsensusP2NetIncome,($ConsensusP2NetIncome/$RunShares))
foreach ($row in $Comparison) {
    Write-Output ('P{0} weighted: revenue={1:N2}; net income={2:N2}; EPS={3:N2}; ID1: revenue={4:N2}; net income={5:N2}; EPS={6:N2}' -f $row.Period,$row.WeightedRevenue,$row.WeightedNetIncome,$row.WeightedEps,$row.Id1Revenue,$row.Id1NetIncome,$row.Id1Eps)
}
foreach ($gapRow in $Gaps) {
    Write-Output ('P{0} consensus-minus-ID1 gap={1:N2}; basis={2:N2}; scale={3:N2}; margin={4:N2}' -f $gapRow.Period,$gapRow.Gap,$gapRow.Basis,$gapRow.Scale,$gapRow.Margin)
}
Write-Output ('Trefis bridge: base={0:N2}; rate-only={1:N2} (effect {2:N2}); then g=2%={3:N2} (effect {4:N2}); then FCFF/debt bridge={5:N2} (effect {6:N2}); then add cash={7:N2} (effect {8:N2})' -f $BaseWeighted,$RateOnlyWeighted,($RateOnlyWeighted-$BaseWeighted),$RateAndGrowthWeighted,($RateAndGrowthWeighted-$RateOnlyWeighted),$FcffWeighted,($FcffWeighted-$RateAndGrowthWeighted),$FcffWithCashWeighted,($FcffWithCashWeighted-$FcffWeighted))
