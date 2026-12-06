Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NBIS Stage 5 comparison arithmetic. USD millions except per-share amounts.
# The annual outside estimates are QDD Research's November 10, 2026 table.
# EPS is normalized/adjusted, not GAAP. It is converted to an income-equivalent
# using this run's constant diluted share count solely for the requested
# consensus diagnostic.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

$consensusAnnual = @(
    [pscustomobject]@{ Year=2026; Revenue=[decimal]3372; EPS=[decimal]-2.12 },
    [pscustomobject]@{ Year=2027; Revenue=[decimal]11976; EPS=[decimal]-3.41 },
    [pscustomobject]@{ Year=2028; Revenue=[decimal]22586; EPS=[decimal]-3.60 }
)

function Get-RebasedConsensus(
    [int]$period,
    [decimal]$firstDays,
    [decimal]$secondDays,
    [decimal]$totalDays,
    $firstYear,
    $secondYear
) {
    $revenue = ($firstDays*$firstYear.Revenue + $secondDays*$secondYear.Revenue) / $totalDays
    $eps = ($firstDays*$firstYear.EPS + $secondDays*$secondYear.EPS) / $totalDays
    return [pscustomobject]@{
        Period=$period; Revenue=$revenue; EPS=$eps; IncomeEquivalent=$eps*$shares
        FirstWeight=$firstDays/$totalDays; SecondWeight=$secondDays/$totalDays
    }
}

$fy26 = $consensusAnnual | Where-Object Year -eq 2026
$fy27 = $consensusAnnual | Where-Object Year -eq 2027
$fy28 = $consensusAnnual | Where-Object Year -eq 2028
$consensusP1 = Get-RebasedConsensus 1 ([decimal]50) ([decimal]315) ([decimal]365) $fy26 $fy27
$consensusP2 = Get-RebasedConsensus 2 ([decimal]50) ([decimal]316) ([decimal]366) $fy27 $fy28

function Get-CorrectedOutcome([string]$id) {
    if ($id -eq 'O3') { return $o3Corrected }
    return $debtCorrectedAudits | Where-Object ID -eq $id
}

$o5Rows = @(
    [pscustomobject]@{ Period=1; Revenue=[decimal]6000; NetIncome=$o5P1NI },
    [pscustomobject]@{ Period=2; Revenue=[decimal]3500; NetIncome=$o5P2NI }
)

function Get-ModelPeriod([int]$period) {
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($driver in $outcomes) {
        $audit = Get-CorrectedOutcome $driver.ID
        $row = $audit.Rows[$period-1]
        $weightedRevenue += $driver.Probability*$row.Revenue
        $weightedIncome += $driver.Probability*$row.NetIncome
    }
    $o5row = $o5Rows[$period-1]
    $weightedRevenue += [decimal]0.08*$o5row.Revenue
    $weightedIncome += [decimal]0.08*$o5row.NetIncome
    return [pscustomobject]@{
        Period=$period; Revenue=$weightedRevenue; NetIncome=$weightedIncome
        EPS=$weightedIncome/$shares
    }
}

$weightedP1 = Get-ModelPeriod 1
$weightedP2 = Get-ModelPeriod 2
$o2Audit = Get-CorrectedOutcome 'O2'
$o2P1 = $o2Audit.Rows[0]
$o2P2 = $o2Audit.Rows[1]

function Get-Gap($consensus, $modelRow) {
    $gap = $consensus.IncomeEquivalent - $modelRow.NetIncome
    $modelMargin = $modelRow.NetIncome / $modelRow.Revenue
    $scale = ($consensus.Revenue - $modelRow.Revenue) * $modelMargin
    $combinedBasisAndMargin = $gap - $scale
    return [pscustomobject]@{
        Period=$consensus.Period; Gap=$gap; Scale=$scale
        CombinedBasisAndMargin=$combinedBasisAndMargin; ModelNetMargin=$modelMargin
    }
}

$gapP1 = Get-Gap $consensusP1 $o2P1
$gapP2 = Get-Gap $consensusP2 $o2P2

function Get-WeightedCorrectedValue {
    $total = [decimal]0
    foreach ($driver in $outcomes) {
        $total += $driver.Probability * (Get-CorrectedOutcome $driver.ID).PerShare
    }
    return $total # O5 is zero after the common-equity floor.
}

$baseWeighted = Get-WeightedCorrectedValue

# Diagnostic 1: outside practitioner's approximately 9.6% terminal WACC used
# as a flat hurdle for all periods. This is deliberately not the practitioner's
# unreported full annual term structure.
$originalRate = $r
$r = [decimal]0.096
$rateValues = @{}
foreach ($driver in $outcomes) {
    $lenderShare = if ($driver.ID -eq 'O3') { $L } else { $driver.LenderShare }
    $rateValues[$driver.ID] = (Audit-Outcome $driver $lenderShare $correctedOpeningDebt $correctedOpeningInvestedCapital).PerShare
}
$rateWeighted = [decimal]0
foreach ($driver in $outcomes) { $rateWeighted += $driver.Probability*$rateValues[$driver.ID] }
$r = $originalRate

# Diagnostic 2: the practitioner's 3.0% terminal growth applied to every
# surviving model outcome, with all other model inputs held unchanged.
$growthValues = @{}
foreach ($driver in $outcomes) {
    $copy = $driver.PSObject.Copy()
    $copy.G = [decimal]0.03
    $lenderShare = if ($copy.ID -eq 'O3') { $L } else { $copy.LenderShare }
    $growthValues[$copy.ID] = (Audit-Outcome $copy $lenderShare $correctedOpeningDebt $correctedOpeningInvestedCapital).PerShare
}
$growthWeighted = [decimal]0
foreach ($driver in $outcomes) { $growthWeighted += $driver.Probability*$growthValues[$driver.ID] }

# Diagnostic 3: the practitioner's approximately 333m diluted shares, with
# total equity values held fixed. O5 remains floored at zero.
$outsideShares = [decimal]333
$shareWeighted = $baseWeighted*$shares/$outsideShares
$staleShares = [decimal]272
$staleShareWeighted = $baseWeighted*$shares/$staleShares

Write-Output ('KNOWN_TEST={0}' -f $known)
foreach ($annual in $consensusAnnual) {
    Write-Output ('CONSENSUS_ANNUAL {0}: revenue={1:N3}; adjustedEPS={2:N4}; incomeEquivalentOnModelShares={3:N3}' -f $annual.Year,$annual.Revenue,$annual.EPS,($annual.EPS*$shares))
}
foreach ($c in @($consensusP1,$consensusP2)) {
    Write-Output ('CONSENSUS_P{0}: firstWeight={1:P9}; secondWeight={2:P9}; revenue={3:N6}; incomeEquivalent={4:N6}; EPS={5:N6}' -f $c.Period,$c.FirstWeight,$c.SecondWeight,$c.Revenue,$c.IncomeEquivalent,$c.EPS)
}
foreach ($m in @($weightedP1,$weightedP2)) {
    Write-Output ('MODEL_WEIGHTED_P{0}: revenue={1:N6}; netIncome={2:N6}; EPS={3:N6}' -f $m.Period,$m.Revenue,$m.NetIncome,$m.EPS)
}
foreach ($p in 1..2) {
    $row = $o2Audit.Rows[$p-1]
    Write-Output ('MODEL_O2_P{0}: revenue={1:N6}; netIncome={2:N6}; EPS={3:N6}; netMargin={4:P9}' -f $p,$row.Revenue,$row.NetIncome,($row.NetIncome/$shares),($row.NetIncome/$row.Revenue))
}
foreach ($g in @($gapP1,$gapP2)) {
    Write-Output ('GAP_P{0}: total={1:N6}; scale={2:N6}; combinedBasisMargin={3:N6}; check={4:N12}' -f $g.Period,$g.Gap,$g.Scale,$g.CombinedBasisAndMargin,($g.Gap-$g.Scale-$g.CombinedBasisAndMargin))
}
Write-Output ('BASE_WEIGHTED={0:N6}' -f $baseWeighted)
Write-Output ('BRIDGE_FLAT_RATE_9_6: value={0:N6}; effect={1:N6}' -f $rateWeighted,($rateWeighted-$baseWeighted))
Write-Output ('BRIDGE_G_3_ALL: value={0:N6}; effect={1:N6}' -f $growthWeighted,($growthWeighted-$baseWeighted))
Write-Output ('BRIDGE_SHARES_333: value={0:N6}; effect={1:N6}' -f $shareWeighted,($shareWeighted-$baseWeighted))
Write-Output ('STALE_SHARES_272: value={0:N6}; effect={1:N6}' -f $staleShareWeighted,($staleShareWeighted-$baseWeighted))
foreach ($driver in $outcomes) {
    $base = (Get-CorrectedOutcome $driver.ID).PerShare
    Write-Output ('BRIDGE_DETAIL {0}: base={1:N6}; rate9.6={2:N6}; g3={3:N6}; shares333={4:N6}; shares272={5:N6}' -f $driver.ID,$base,$rateValues[$driver.ID],$growthValues[$driver.ID],($base*$shares/$outsideShares),($base*$shares/$staleShares))
}
