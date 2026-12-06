# CDNS compare-stage consensus rebasing, gap decomposition and outside-method bridge
# Units: USD millions except per-share amounts. All arithmetic uses [decimal].

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ----- Outside inputs, entered before calculations -----
# MarketScreener analyst forecasts retrieved 2026-11-24.
[decimal]$ConsensusFy2026Revenue = 6410.000
[decimal]$ConsensusFy2026NetIncome = 1336.000
[decimal]$ConsensusFy2027Revenue = 7334.000
[decimal]$ConsensusFy2027NetIncome = 1650.000
[decimal]$ConsensusFy2028Revenue = 8365.000
[decimal]$ConsensusFy2028NetIncome = 1975.000

# Cadence Q3 2026 Form 10-Q, nine months ended 2026-09-30.
[decimal]$ActualNineMonthRevenue = 4691.982
[decimal]$ActualNineMonthNetIncome = 992.483
[decimal]$ActualNineMonthInterestIncome = 37.417

# Date rebasing: valuation date is 2026-11-24.
[decimal]$RemainingQ4Days = 37
[decimal]$Q4CalendarDays = 92
[decimal]$Fy2027DaysInPeriod1 = 328
[decimal]$DaysIn2027 = 365
[decimal]$Fy2027DaysInPeriod2 = 37
[decimal]$Fy2028DaysInPeriod2 = 329
[decimal]$DaysIn2028 = 366

# A recurring-income basis estimate used only to decompose the consensus gap.
[decimal]$BasisTaxRate = 0.27

# February 2026 independent memo conventions: 8.5% WACC, five-year 13%
# revenue CAGR, 40% operating margin by year five and 3% terminal growth.
[decimal]$MemoRate = 0.085
[decimal]$MemoExplicitYears = 5
[decimal]$MemoRevenueGrowth = 0.13
[decimal]$MemoTerminalMargin = 0.40
[decimal]$MemoTerminalGrowth = 0.03

# Reuse the independently re-entered refute-stage model and its decimal functions.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Weighted-Value {
    param([hashtable]$Results)
    [decimal]$total = 0
    foreach ($case in $Cases) {
        $total += $case.Probability * $Results[$case.ID].PerShare
    }
    return $total
}

function Copy-Case {
    param([System.Collections.IDictionary]$Case)
    $copy = [ordered]@{}
    foreach ($key in $Case.Keys) {
        if ($Case[$key] -is [Array]) {
            $copy[$key] = $Case[$key].Clone()
        } else {
            $copy[$key] = $Case[$key]
        }
    }
    return $copy
}

function Measure-CaseFiveYear {
    param(
        [System.Collections.IDictionary]$Case,
        [decimal]$Rate
    )
    $full = Measure-Case -Case $Case -Rate $Rate
    [decimal]$pvExplicit = 0
    for ($i = 0; $i -lt [int]$MemoExplicitYears; $i++) {
        $pvExplicit += $full.Rows[$i].PresentValue
    }
    $p5 = $full.Rows[[int]$MemoExplicitYears - 1]
    [decimal]$terminalR = if ($Case.RAtRate) { $Rate } else { $Case.R }
    [decimal]$p6Revenue = $p5.Revenue * (1 + $Case.G)
    [decimal]$p6OperatingIncome = $p6Revenue * $p5.Margin
    [decimal]$p6Nopat = $p6OperatingIncome * (1 - $Case.Tax[[int]$MemoExplicitYears - 1])
    [decimal]$p6NetIncome = ($p6OperatingIncome - ($p5.Debt * $DebtCoupon)) * (1 - $Case.Tax[[int]$MemoExplicitYears - 1])
    [decimal]$p6NetInvestment = ($Case.G / $terminalR) * $p6Nopat
    [decimal]$p6Borrowing = $DebtShare * $p6NetInvestment
    [decimal]$p6OwnerCashFlow = $p6NetIncome - $p6NetInvestment + $p6Borrowing
    [decimal]$terminalValue = $p6OwnerCashFlow / ($Rate - $Case.G)
    [decimal]$equityValue = $pvExplicit + ($terminalValue * $p5.DiscountFactor) + $ExcessAssets
    if ($equityValue -lt 0) { $equityValue = 0 }
    return $equityValue / $DilutedShares
}

function Weighted-TenYear {
    param(
        [System.Collections.IEnumerable]$BridgeCases,
        [decimal]$Rate
    )
    [decimal]$total = 0
    foreach ($case in $BridgeCases) {
        $result = Measure-Case -Case $case -Rate $Rate
        $total += $case.Probability * $result.PerShare
    }
    return $total
}

function Weighted-FiveYear {
    param(
        [System.Collections.IEnumerable]$BridgeCases,
        [decimal]$Rate
    )
    [decimal]$total = 0
    foreach ($case in $BridgeCases) {
        $total += $case.Probability * (Measure-CaseFiveYear -Case $case -Rate $Rate)
    }
    return $total
}

# Small known decimal check required by policy.
[decimal]$KnownPvCompare = [decimal]100 / (1 + [decimal]0.10)
if ($KnownPvCompare -lt [decimal]90.90 -or $KnownPvCompare -gt [decimal]90.92) {
    throw 'Compare-stage decimal discount check failed.'
}

# Rebase fiscal consensus to the run's period-end dates.
[decimal]$ConsensusImpliedQ4Revenue = $ConsensusFy2026Revenue - $ActualNineMonthRevenue
[decimal]$ConsensusImpliedQ4NetIncome = $ConsensusFy2026NetIncome - $ActualNineMonthNetIncome
[decimal]$ConsensusP1Revenue = ($ConsensusImpliedQ4Revenue * $RemainingQ4Days / $Q4CalendarDays) + ($ConsensusFy2027Revenue * $Fy2027DaysInPeriod1 / $DaysIn2027)
[decimal]$ConsensusP1NetIncome = ($ConsensusImpliedQ4NetIncome * $RemainingQ4Days / $Q4CalendarDays) + ($ConsensusFy2027NetIncome * $Fy2027DaysInPeriod1 / $DaysIn2027)
[decimal]$ConsensusP2Revenue = ($ConsensusFy2027Revenue * $Fy2027DaysInPeriod2 / $DaysIn2027) + ($ConsensusFy2028Revenue * $Fy2028DaysInPeriod2 / $DaysIn2028)
[decimal]$ConsensusP2NetIncome = ($ConsensusFy2027NetIncome * $Fy2027DaysInPeriod2 / $DaysIn2027) + ($ConsensusFy2028NetIncome * $Fy2028DaysInPeriod2 / $DaysIn2028)

# Rebase consensus EPS to the model's constant diluted share count.
[decimal]$ConsensusP1Eps = $ConsensusP1NetIncome / $DilutedShares
[decimal]$ConsensusP2Eps = $ConsensusP2NetIncome / $DilutedShares

# Probability-weighted model periods.
[decimal]$WeightedP1Revenue = 0
[decimal]$WeightedP1NetIncome = 0
[decimal]$WeightedP2Revenue = 0
[decimal]$WeightedP2NetIncome = 0
foreach ($case in $Cases) {
    $WeightedP1Revenue += $case.Probability * $BaseResults[$case.ID].Rows[0].Revenue
    $WeightedP1NetIncome += $case.Probability * $BaseResults[$case.ID].Rows[0].NetIncome
    $WeightedP2Revenue += $case.Probability * $BaseResults[$case.ID].Rows[1].Revenue
    $WeightedP2NetIncome += $case.Probability * $BaseResults[$case.ID].Rows[1].NetIncome
}

# Annualize nine-month interest income and tax it. This is a diagnostic estimate,
# not a forecast input; volatile investment gains are deliberately excluded.
[decimal]$RecurringBasis = ($ActualNineMonthInterestIncome * 4 / 3) * (1 - $BasisTaxRate)

$GapRows = @()
foreach ($period in 1,2) {
    [decimal]$consensusRevenue = if ($period -eq 1) { $ConsensusP1Revenue } else { $ConsensusP2Revenue }
    [decimal]$consensusNetIncome = if ($period -eq 1) { $ConsensusP1NetIncome } else { $ConsensusP2NetIncome }
    foreach ($id in '1','2') {
        $row = $BaseResults[$id].Rows[$period - 1]
        [decimal]$gap = $consensusNetIncome - $row.NetIncome
        [decimal]$scale = ($consensusRevenue - $row.Revenue) * ($row.NetIncome / $row.Revenue)
        [decimal]$margin = $gap - $RecurringBasis - $scale
        $GapRows += [pscustomobject]@{
            Period=$period; ID=$id; Gap=$gap; Basis=$RecurringBasis; Scale=$scale; Margin=$margin
        }
    }
}

# Convention-by-convention bridge toward the method-disclosed February memo.
[decimal]$BridgeStart = Weighted-TenYear -BridgeCases $Cases -Rate $BaseRate
[decimal]$BridgeRate = Weighted-TenYear -BridgeCases $Cases -Rate $MemoRate
[decimal]$BridgeFiveYears = Weighted-FiveYear -BridgeCases $Cases -Rate $MemoRate

$GrowthCases = @()
foreach ($case in $Cases) {
    $copy = Copy-Case -Case $case
    $copy.G = $MemoTerminalGrowth
    $GrowthCases += $copy
}
[decimal]$BridgeTerminalGrowth = Weighted-FiveYear -BridgeCases $GrowthCases -Rate $MemoRate

$RevenueCases = @()
foreach ($case in $GrowthCases) {
    $copy = Copy-Case -Case $case
    for ($i = 1; $i -le 4; $i++) {
        $copy.CoreGrowth[$i] = $MemoRevenueGrowth
        $copy.IpGrowth[$i] = $MemoRevenueGrowth
        $copy.SdaGrowth[$i] = $MemoRevenueGrowth
    }
    $RevenueCases += $copy
}
[decimal]$BridgeRevenue = Weighted-FiveYear -BridgeCases $RevenueCases -Rate $MemoRate

$MarginCases = @()
foreach ($case in $RevenueCases) {
    $copy = Copy-Case -Case $case
    $base = Measure-Case -Case $copy -Rate $MemoRate
    [decimal]$p1Margin = $base.Rows[0].Margin
    for ($i = 1; $i -le 4; $i++) {
        $copy.Margin[$i] = $p1Margin + (($MemoTerminalMargin - $p1Margin) * $i / 4)
    }
    $MarginCases += $copy
}
[decimal]$BridgeMargin = Weighted-FiveYear -BridgeCases $MarginCases -Rate $MemoRate

Write-Output ('known_pv={0:N12}' -f $KnownPvCompare)
Write-Output ('consensus_p1 revenue={0:N6}; net_income={1:N6}; eps={2:N6}' -f $ConsensusP1Revenue,$ConsensusP1NetIncome,$ConsensusP1Eps)
Write-Output ('consensus_p2 revenue={0:N6}; net_income={1:N6}; eps={2:N6}' -f $ConsensusP2Revenue,$ConsensusP2NetIncome,$ConsensusP2Eps)
Write-Output ('weighted_model_p1 revenue={0:N6}; net_income={1:N6}; eps={2:N6}' -f $WeightedP1Revenue,$WeightedP1NetIncome,($WeightedP1NetIncome/$DilutedShares))
Write-Output ('weighted_model_p2 revenue={0:N6}; net_income={1:N6}; eps={2:N6}' -f $WeightedP2Revenue,$WeightedP2NetIncome,($WeightedP2NetIncome/$DilutedShares))
foreach ($id in '1','2') {
    foreach ($period in 1,2) {
        $row = $BaseResults[$id].Rows[$period - 1]
        Write-Output ('modal id={0}; p={1}; revenue={2:N6}; net_income={3:N6}; eps={4:N6}' -f $id,$period,$row.Revenue,$row.NetIncome,($row.NetIncome/$DilutedShares))
    }
}
Write-Output ('recurring_basis={0:N6}' -f $RecurringBasis)
foreach ($gapRow in $GapRows) {
    Write-Output ('gap p={0}; id={1}; total={2:N6}; basis={3:N6}; scale={4:N6}; margin={5:N6}; check={6:N12}' -f $gapRow.Period,$gapRow.ID,$gapRow.Gap,$gapRow.Basis,$gapRow.Scale,$gapRow.Margin,($gapRow.Basis+$gapRow.Scale+$gapRow.Margin-$gapRow.Gap))
}
Write-Output ('bridge start={0:N6}' -f $BridgeStart)
Write-Output ('bridge rate={0:N6}; effect={1:N6}' -f $BridgeRate,($BridgeRate-$BridgeStart))
Write-Output ('bridge five_year={0:N6}; effect={1:N6}' -f $BridgeFiveYears,($BridgeFiveYears-$BridgeRate))
Write-Output ('bridge terminal_growth={0:N6}; effect={1:N6}' -f $BridgeTerminalGrowth,($BridgeTerminalGrowth-$BridgeFiveYears))
Write-Output ('bridge revenue={0:N6}; effect={1:N6}' -f $BridgeRevenue,($BridgeRevenue-$BridgeTerminalGrowth))
Write-Output ('bridge margin={0:N6}; effect={1:N6}' -f $BridgeMargin,($BridgeMargin-$BridgeRevenue))
