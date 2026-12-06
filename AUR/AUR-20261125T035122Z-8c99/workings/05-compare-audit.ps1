# Aurora Innovation compare-stage consensus rebase and outside-method bridge.
# Currency: USD millions except per-share values. All arithmetic: System.Decimal.
# Discount factors used by the imported refute model are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------

$valuationDate = [datetime]'2026-11-24'
$shares = [decimal]2164.918445
$morningstarFairValue = [decimal]15
$morningstarRate = [decimal]0.125

# Simply Wall St consensus data as confirmed 2026-11-19 and displayed 2026-11-24.
# Fiscal years end December 31. Earnings means forecast GAAP net income.
$consensus = @{
    2026 = [pscustomobject]@{ Revenue=[decimal]9.1; NetIncome=[decimal]-976.9 }
    2027 = [pscustomobject]@{ Revenue=[decimal]150.0; NetIncome=[decimal]-1018.0 }
    2028 = [pscustomobject]@{ Revenue=[decimal]803.5; NetIncome=[decimal]-772.9 }
}

# Days in each calendar-year slice of the November 24-to-November 24 periods.
$p1Days2026 = [decimal]37
$p1Days2027 = [decimal]328
$days2026 = [decimal]365
$days2027 = [decimal]365
$p2Days2027 = [decimal]37
$p2Days2028 = [decimal]329
$days2028 = [decimal]366

# Refute-stage O4 has no going-concern operating forecast. Zero revenue and net
# income are used in the unconditional probability-weighted diagnostic only.
$o4Revenue = @([decimal]0, [decimal]0)
$o4NetIncome = @([decimal]0, [decimal]0)

# --------------------------- Imported model --------------------------------

# Reuse the independently audited refute-stage functions and inputs, while
# suppressing that script's report output. Dot-sourcing keeps its definitions.
$null = . "$PSScriptRoot\04-refute-audit.ps1"

$knownCheck = [decimal]10 + [decimal]5 - [decimal]3
if ($knownCheck -ne [decimal]12) { throw 'Decimal arithmetic check failed.' }

function Get-RebasedValue {
    param(
        [decimal]$FirstYearValue,
        [decimal]$SecondYearValue,
        [decimal]$FirstYearDays,
        [decimal]$FirstYearTotalDays,
        [decimal]$SecondYearDays,
        [decimal]$SecondYearTotalDays
    )
    return ($FirstYearValue * $FirstYearDays / $FirstYearTotalDays) +
        ($SecondYearValue * $SecondYearDays / $SecondYearTotalDays)
}

$rebasedConsensus = @(
    [pscustomobject]@{
        Period=1
        Revenue=Get-RebasedValue $consensus[2026].Revenue $consensus[2027].Revenue $p1Days2026 $days2026 $p1Days2027 $days2027
        NetIncome=Get-RebasedValue $consensus[2026].NetIncome $consensus[2027].NetIncome $p1Days2026 $days2026 $p1Days2027 $days2027
    },
    [pscustomobject]@{
        Period=2
        Revenue=Get-RebasedValue $consensus[2027].Revenue $consensus[2028].Revenue $p2Days2027 $days2027 $p2Days2028 $days2028
        NetIncome=Get-RebasedValue $consensus[2027].NetIncome $consensus[2028].NetIncome $p2Days2027 $days2027 $p2Days2028 $days2028
    }
)

$probabilityWeighted = @()
for ($i=0; $i -lt 2; $i++) {
    $weightedRevenue = [decimal]0
    $weightedNetIncome = [decimal]0
    foreach ($outcome in $outcomes) {
        $weightedRevenue += $outcome.Probability * $corrected[$outcome.Id].Schedule[$i].Revenue
        $weightedNetIncome += $outcome.Probability * $corrected[$outcome.Id].Schedule[$i].NetIncome
    }
    $weightedRevenue += $o4Probability * $o4Revenue[$i]
    $weightedNetIncome += $o4Probability * $o4NetIncome[$i]
    $probabilityWeighted += [pscustomobject]@{ Period=$i+1; Revenue=$weightedRevenue; NetIncome=$weightedNetIncome }
}

$mostLikely = @(
    [pscustomobject]@{ Period=1; Revenue=$corrected.O2.Schedule[0].Revenue; NetIncome=$corrected.O2.Schedule[0].NetIncome },
    [pscustomobject]@{ Period=2; Revenue=$corrected.O2.Schedule[1].Revenue; NetIncome=$corrected.O2.Schedule[1].NetIncome }
)

# Gap is consensus minus O2. The scale component applies O2's period net margin
# to the revenue gap. Basis is not computable from the consensus aggregator, so
# margin is reported algebraically as the residual before basis minus basis B.
$gaps = @()
for ($i=0; $i -lt 2; $i++) {
    $gap = $rebasedConsensus[$i].NetIncome - $mostLikely[$i].NetIncome
    $netMargin = $mostLikely[$i].NetIncome / $mostLikely[$i].Revenue
    $scale = ($rebasedConsensus[$i].Revenue - $mostLikely[$i].Revenue) * $netMargin
    $residualBeforeBasis = $gap - $scale
    $gaps += [pscustomobject]@{ Period=$i+1; Gap=$gap; NetMargin=$netMargin; Scale=$scale; ResidualBeforeBasis=$residualBeforeBasis }
}

# Change only Morningstar's disclosed discount-rate convention. Because both
# analyses classify Aurora as no-moat, terminal R moves with r under run policy.
$morningstarRateResults = @{}
foreach ($outcome in $outcomes) {
    $morningstarRateResults[$outcome.Id] = Invoke-AuditValuation $outcome $morningstarRate $morningstarRate $correctedExcessAssets $true $false $false $true
}
$weightedAtMorningstarRate = Get-WeightedValue $morningstarRateResults
$morningstarRateEffect = $weightedAtMorningstarRate - $weightedCorrected
$morningstarUnrecomputedResidual = $morningstarFairValue - $weightedAtMorningstarRate

# ------------------------------- Results ------------------------------------

"Decimal arithmetic check: 10 + 5 - 3 = $knownCheck"
"Consensus rebased from calendar fiscal years to valuation-date annual periods:"
for ($i=0; $i -lt 2; $i++) {
    [pscustomobject]@{
        Period=$i+1
        ConsensusRevenue=$rebasedConsensus[$i].Revenue
        ConsensusNetIncome=$rebasedConsensus[$i].NetIncome
        ConsensusEPS=$rebasedConsensus[$i].NetIncome/$shares
        WeightedRevenue=$probabilityWeighted[$i].Revenue
        WeightedNetIncome=$probabilityWeighted[$i].NetIncome
        WeightedEPS=$probabilityWeighted[$i].NetIncome/$shares
        O2Revenue=$mostLikely[$i].Revenue
        O2NetIncome=$mostLikely[$i].NetIncome
        O2EPS=$mostLikely[$i].NetIncome/$shares
    } | Format-List
}

"Net-income gap decomposition inputs (consensus minus O2):"
$gaps | Format-List

"Morningstar discount-rate convention bridge:"
[pscustomobject]@{
    StartingWeightedValue=$weightedCorrected
    MorningstarRate=$morningstarRate
    WeightedValueAtMorningstarRate=$weightedAtMorningstarRate
    PerShareEffect=$morningstarRateEffect
    OutsideFairValue=$morningstarFairValue
    ResidualNotRecomputed=$morningstarUnrecomputedResidual
    O1AtMorningstarRate=$morningstarRateResults.O1.ValuePerShare
    O2AtMorningstarRate=$morningstarRateResults.O2.ValuePerShare
    O3AtMorningstarRate=$morningstarRateResults.O3.ValuePerShare
} | Format-List
