$ErrorActionPreference = 'Stop'

# Stage 05 compare diagnostics. USD millions except per-share data.
# All material arithmetic uses [decimal]. The prior corrected schedules are loaded,
# not retyped, so this file can be rerun after a change to Stage 04.
$quarterCheck = [decimal]1 / [decimal]4
if ($quarterCheck -ne [decimal]0.25) { throw 'Decimal arithmetic check failed.' }

$priorOutput = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-String

function F([decimal]$value, [int]$places = 6) {
    return $value.ToString("F$places", [Globalization.CultureInfo]::InvariantCulture)
}

function Max-Decimal([decimal]$a, [decimal]$b) {
    if ($a -gt $b) { return $a }
    return $b
}

function Sqrt-Decimal([decimal]$n) {
    if ($n -lt 0) { throw 'Cannot take a square root of a negative decimal.' }
    if ($n -eq 0) { return [decimal]0 }
    $x = $n
    for ($i = 0; $i -lt 40; $i++) {
        $next = ($x + ($n / $x)) / [decimal]2
        if ($next -eq $x) { break }
        $x = $next
    }
    return $x
}

function Blend-CalendarYears(
    [decimal]$first,
    [decimal]$second,
    [int]$firstDays,
    [int]$totalDays
) {
    $secondDays = $totalDays - $firstDays
    return (($first * [decimal]$firstDays) + ($second * [decimal]$secondDays)) / [decimal]$totalDays
}

$valuationDate = [datetime]'2026-11-09'
$p1End = [datetime]'2027-11-09'
$p2End = [datetime]'2028-11-09'
$p1Days = ($p1End - $valuationDate).Days
$p2Days = ($p2End - $p1End).Days
$p1FirstYearDays = ([datetime]'2027-01-01' - $valuationDate).Days
$p2FirstYearDays = ([datetime]'2028-01-01' - $p1End).Days

# MarketScreener consensus, retrieved 2026-11-09; USD millions.
$consensusAnnual = [ordered]@{
    '2026' = [ordered]@{ Revenue = [decimal]107859; NetIncome = [decimal]3436 }
    '2027' = [ordered]@{ Revenue = [decimal]122458; NetIncome = [decimal]5207 }
    '2028' = [ordered]@{ Revenue = [decimal]146291; NetIncome = [decimal]7953 }
}

$consensus = @(
    [pscustomobject]@{
        Period = 1
        Revenue = Blend-CalendarYears $consensusAnnual['2026'].Revenue $consensusAnnual['2027'].Revenue $p1FirstYearDays $p1Days
        NetIncome = Blend-CalendarYears $consensusAnnual['2026'].NetIncome $consensusAnnual['2027'].NetIncome $p1FirstYearDays $p1Days
    },
    [pscustomobject]@{
        Period = 2
        Revenue = Blend-CalendarYears $consensusAnnual['2027'].Revenue $consensusAnnual['2028'].Revenue $p2FirstYearDays $p2Days
        NetIncome = Blend-CalendarYears $consensusAnnual['2027'].NetIncome $consensusAnnual['2028'].NetIncome $p2FirstYearDays $p2Days
    }
)

# The distress schedule's P1-P2 revenue and common net income, stated in Stage 03.
$distressRevenue = @([decimal]80000, [decimal]50000)
$distressCommonNI = @(
    ([decimal]-8000 - ($openingDebt * [decimal]0.08))
    ([decimal]-10000 - ($openingDebt * [decimal]0.08))
)

$comparisonRows = @()
for ($periodIndex = 0; $periodIndex -lt 2; $periodIndex++) {
    $weightedRevenue = $probabilities.D * $distressRevenue[$periodIndex]
    $weightedNI = $probabilities.D * $distressCommonNI[$periodIndex]
    foreach ($id in @('X','A','E','O','C')) {
        $weightedRevenue += $probabilities[$id] * $corrected[$id].Rows[$periodIndex].Revenue
        $weightedNI += $probabilities[$id] * $corrected[$id].Rows[$periodIndex].CommonNI
    }
    $core = $corrected.C.Rows[$periodIndex]
    $comparisonRows += [pscustomobject]@{
        Period = $periodIndex + 1; Series = 'External consensus'
        Revenue = $consensus[$periodIndex].Revenue; NetIncome = $consensus[$periodIndex].NetIncome
        EPS = $consensus[$periodIndex].NetIncome / $shares
    }
    $comparisonRows += [pscustomobject]@{
        Period = $periodIndex + 1; Series = 'Probability-weighted model'
        Revenue = $weightedRevenue; NetIncome = $weightedNI; EPS = $weightedNI / $shares
    }
    $comparisonRows += [pscustomobject]@{
        Period = $periodIndex + 1; Series = 'C Core Electrification'
        Revenue = $core.Revenue; NetIncome = $core.CommonNI; EPS = $core.CommonNI / $shares
    }
}

# The consensus net-income series includes income on all liquid investments; the
# model removes income earned on excess assets and separately adds those assets.
$taxRateForBasis = [decimal]0.25
$excessCashInterestAfterTax = ($q3InterestIncome * [decimal]4) * (($liquidAssets - $operatingCash) / $liquidAssets) * ([decimal]1 - $taxRateForBasis)
$gapRows = @()
for ($periodIndex = 0; $periodIndex -lt 2; $periodIndex++) {
    $core = $corrected.C.Rows[$periodIndex]
    $netIncomeGap = $consensus[$periodIndex].NetIncome - $core.CommonNI
    $scale = ($consensus[$periodIndex].Revenue - $core.Revenue) * ($core.CommonNI / $core.Revenue)
    $margin = $netIncomeGap - $excessCashInterestAfterTax - $scale
    $gapRows += [pscustomobject]@{
        Period = $periodIndex + 1; Gap = $netIncomeGap
        Basis = $excessCashInterestAfterTax; Scale = $scale; Margin = $margin
        Check = $netIncomeGap - $excessCashInterestAfterTax - $scale - $margin
    }
}

function Outcome-ValueAtRate([string]$id, [decimal]$newRate) {
    $path = $corrected[$id]
    $discount = [decimal]1
    $explicitPV = [decimal]0
    foreach ($row in $path.Rows) {
        $discount *= ([decimal]1 + $newRate)
        $explicitPV += $row.OwnerCash / $discount
    }
    $levelOperatingCashIncome = $operatingCashInterest * ([decimal]1 - $taxRateForBasis)
    $terminalBeforeLevelCash = $path.TermOwnerCash - $levelOperatingCashIncome
    $terminalValue = ($terminalBeforeLevelCash / ($newRate - $path.G)) + ($levelOperatingCashIncome / $newRate)
    $terminalPV = $terminalValue / $discount
    return Max-Decimal ([decimal]0) (($explicitPV + $terminalPV + $excessAssets) / $shares)
}

function Outcome-ValueAtTerminalGrowth([string]$id, [decimal]$newG) {
    $path = $corrected[$id]
    $spec = PathInputs $id
    $last = $path.Rows[9]
    $termRevenue = $last.Revenue * ([decimal]1 + $newG)
    $termOperatingIncome = $termRevenue * $last.OperatingMargin
    $termNOPAT = $termOperatingIncome * ([decimal]1 - $taxRate)
    $termPreTaxBeforeCash = $termOperatingIncome - ($last.Debt * $spec.DebtRate[9])
    $termTaxBeforeCash = if ($termPreTaxBeforeCash -gt 0) { $termPreTaxBeforeCash * $taxRate } else { [decimal]0 }
    $termNIBeforeCash = $termPreTaxBeforeCash - $termTaxBeforeCash - ($termRevenue * $nciRatio)
    $termPreTax = $termPreTaxBeforeCash + $operatingCashInterest
    $termTax = if ($termPreTax -gt 0) { $termPreTax * $taxRate } else { [decimal]0 }
    $termNI = $termPreTax - $termTax - ($termRevenue * $nciRatio)
    $termDA = $last.DA * ([decimal]1 + $newG)
    $termCapex = $last.Capex * ([decimal]1 + $newG)
    $termWC = ($termRevenue - $last.Revenue) * $wcFactor
    $termOther = [decimal]0
    $termNetInvestment = $termCapex - $termDA + $termWC + $termOther
    if ($id -in @('A','E')) {
        $termNetInvestment = $termNOPAT * ($newG / $hurdle)
        $termCapex = $termNetInvestment + $termDA - $termWC - $termOther
    }
    $termNetBorrowing = $debtShare * $termNetInvestment
    $termOwnerCash = $termNI + $termDA - $termCapex - $termWC - $termOther + $termNetBorrowing
    $termOwnerCashBeforeCash = $termNIBeforeCash + $termDA - $termCapex - $termWC - $termOther + $termNetBorrowing
    $levelCashIncome = $termOwnerCash - $termOwnerCashBeforeCash
    $terminalValue = ($termOwnerCashBeforeCash / ($hurdle - $newG)) + ($levelCashIncome / $hurdle)
    $discount = [decimal]1
    for ($i = 1; $i -le 10; $i++) { $discount *= ([decimal]1 + $hurdle) }
    $terminalPV = $terminalValue / $discount
    return Max-Decimal ([decimal]0) (($path.PVExplicit + $terminalPV + $excessAssets) / $shares)
}

$outsideConsensusShares = [decimal]3594
$tonShares = [decimal]3952.7
$tonCompanyCrossCheckRate = [decimal]0.1281
$tonTerminalGrowth = [decimal]0.03
$midYearFactor = Sqrt-Decimal ([decimal]1 + $hurdle)

$bridge = [ordered]@{}
$bridge.ShareConsensus = [ordered]@{}
$bridge.ShareTON = [ordered]@{}
$bridge.MidYear = [ordered]@{}
$bridge.Rate1281 = [ordered]@{}
$bridge.TerminalG3 = [ordered]@{}
foreach ($id in @('D','X','A','E','O','C')) {
    $current = if ($id -eq 'D') { [decimal]0 } else { $corrected[$id].PerShare }
    $aggregateEquity = $current * $shares
    $bridge.ShareConsensus[$id] = if ($current -eq 0) { [decimal]0 } else { ($aggregateEquity / $outsideConsensusShares) }
    $bridge.ShareTON[$id] = if ($current -eq 0) { [decimal]0 } else { ($aggregateEquity / $tonShares) }
    if ($id -eq 'D') {
        $bridge.MidYear[$id] = [decimal]0
        $bridge.Rate1281[$id] = [decimal]0
        $bridge.TerminalG3[$id] = [decimal]0
    } else {
        $operatingPV = $corrected[$id].PVExplicit + $corrected[$id].PVTerminal
        $bridge.MidYear[$id] = Max-Decimal ([decimal]0) ((($operatingPV * $midYearFactor) + $excessAssets) / $shares)
        $bridge.Rate1281[$id] = Outcome-ValueAtRate $id $tonCompanyCrossCheckRate
        $bridge.TerminalG3[$id] = Outcome-ValueAtTerminalGrowth $id $tonTerminalGrowth
    }
}

function Weighted-FromTable($table) {
    $total = [decimal]0
    foreach ($id in @('D','X','A','E','O','C')) { $total += $probabilities[$id] * $table[$id] }
    return $total
}

$currentValues = [ordered]@{ D=[decimal]0; X=$corrected.X.PerShare; A=$corrected.A.PerShare; E=$corrected.E.PerShare; O=$corrected.O.PerShare; C=$corrected.C.PerShare }
$currentWeighted = Weighted-FromTable $currentValues
$bridgeWeighted = [ordered]@{
    ShareConsensus = Weighted-FromTable $bridge.ShareConsensus
    ShareTON = Weighted-FromTable $bridge.ShareTON
    MidYear = Weighted-FromTable $bridge.MidYear
    Rate1281 = Weighted-FromTable $bridge.Rate1281
    TerminalG3 = Weighted-FromTable $bridge.TerminalG3
}

"DECIMAL CHECK: 1 / 4 = $(F $quarterCheck 2)"
"DATE WEIGHTS: P1=$p1Days days ($p1FirstYearDays CY2026, $($p1Days-$p1FirstYearDays) CY2027); P2=$p2Days days ($p2FirstYearDays CY2027, $($p2Days-$p2FirstYearDays) CY2028)"
""
"CONSENSUS AND MODEL (USD millions except EPS)"
"Period | Series | Revenue | Net income | EPS"
foreach ($row in $comparisonRows) {
    "$( $row.Period ) | $( $row.Series ) | $(F $row.Revenue 3) | $(F $row.NetIncome 3) | $(F $row.EPS 4)"
}
""
"NET-INCOME GAPS: external consensus minus C"
"Period | Gap | Basis | Scale | Margin | Add-up residual"
foreach ($row in $gapRows) {
    "$( $row.Period ) | $(F $row.Gap 3) | $(F $row.Basis 3) | $(F $row.Scale 3) | $(F $row.Margin 3) | $(F $row.Check 10)"
}
""
"SHARE-COUNT DISCREPANCY: Tesla company-compiled consensus 3,594m versus model 3,969.757946m"
"ID | Current | At 3,594m | Effect"
foreach ($id in @('D','X','A','E','O','C')) {
    "$id | $(F $currentValues[$id] 6) | $(F $bridge.ShareConsensus[$id] 6) | $(F ($bridge.ShareConsensus[$id]-$currentValues[$id]) 6)"
}
"Weighted | $(F $currentWeighted 6) | $(F $bridgeWeighted.ShareConsensus 6) | $(F ($bridgeWeighted.ShareConsensus-$currentWeighted) 6)"
""
"OUTSIDE-METHOD DIAGNOSTICS (one convention changed at a time)"
"Convention | New weighted value | Effect"
"TON share count 3,952.7m | $(F $bridgeWeighted.ShareTON 6) | $(F ($bridgeWeighted.ShareTON-$currentWeighted) 6)"
"TON mid-year timing at model r | $(F $bridgeWeighted.MidYear 6) | $(F ($bridgeWeighted.MidYear-$currentWeighted) 6)"
"TON common-company cross-check rate 12.81% | $(F $bridgeWeighted.Rate1281 6) | $(F ($bridgeWeighted.Rate1281-$currentWeighted) 6)"
"TON 3.00% terminal growth | $(F $bridgeWeighted.TerminalG3 6) | $(F ($bridgeWeighted.TerminalG3-$currentWeighted) 6)"
""
"BRIDGE DETAIL BY OUTCOME"
"ID | Current | TON shares | Mid-year | Rate 12.81% | Terminal g 3%"
foreach ($id in @('D','X','A','E','O','C')) {
    "$id | $(F $currentValues[$id] 6) | $(F $bridge.ShareTON[$id] 6) | $(F $bridge.MidYear[$id] 6) | $(F $bridge.Rate1281[$id] 6) | $(F $bridge.TerminalG3[$id] 6)"
}
