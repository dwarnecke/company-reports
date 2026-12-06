# Berkshire Hathaway compare-stage consensus alignment and valuation diagnostics
# Valuation date: 2026-11-14. Units: USD millions except EPS, ratios and per-share values.

$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

# Load the corrected refute-stage schedules and calculation functions without
# reproducing that script's formatted report output.
$null = . "$PSScriptRoot\04-refute-audit.ps1"

# Data-aggregator consensus: QDD Research, report retrieved 2026-11-14.
# Revenue is USD millions; EPS is normalized Class B dollars.
$consensus = [ordered]@{
    '2026' = [pscustomobject]@{Revenue=[decimal]381080; EPS=[decimal]21.86}
    '2027' = [pscustomobject]@{Revenue=[decimal]378150; EPS=[decimal]22.29}
    '2028' = [pscustomobject]@{Revenue=[decimal]382497; EPS=[decimal]23.04}
}

# Exact calendar-day alignment to the model's 12-month periods.
$p1Days2026 = [decimal]((Get-Date '2027-01-01') - (Get-Date '2026-11-15')).Days
$p1Days2027 = [decimal]((Get-Date '2027-11-15') - (Get-Date '2027-01-01')).Days
$p2Days2027 = [decimal]((Get-Date '2028-01-01') - (Get-Date '2027-11-15')).Days
$p2Days2028 = [decimal]((Get-Date '2028-11-15') - (Get-Date '2028-01-01')).Days
if (($p1Days2026 + $p1Days2027) -ne [decimal]365) { throw 'Period 1 day count failed.' }
if (($p2Days2027 + $p2Days2028) -ne [decimal]366) { throw 'Period 2 day count failed.' }

function Get-Prorated([decimal]$First,[decimal]$FirstDays,[decimal]$Second,[decimal]$SecondDays) {
    return ($First * $FirstDays + $Second * $SecondDays) / ($FirstDays + $SecondDays)
}

$consensusAligned = @(
    [pscustomobject]@{
        Period=1; EndDate='2027-11-14'
        Revenue=(Get-Prorated $consensus['2026'].Revenue $p1Days2026 $consensus['2027'].Revenue $p1Days2027)
        EPS=(Get-Prorated $consensus['2026'].EPS $p1Days2026 $consensus['2027'].EPS $p1Days2027)
    },
    [pscustomobject]@{
        Period=2; EndDate='2028-11-14'
        Revenue=(Get-Prorated $consensus['2027'].Revenue $p2Days2027 $consensus['2028'].Revenue $p2Days2028)
        EPS=(Get-Prorated $consensus['2027'].EPS $p2Days2027 $consensus['2028'].EPS $p2Days2028)
    }
)
foreach ($row in $consensusAligned) { $row | Add-Member NoteProperty NetIncome ($row.EPS * $shares / [decimal]1000000) }

$modelAligned = @()
foreach ($p in 1..2) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNetIncome = 0
    foreach ($item in $case4) {
        $weightedRevenue += $item.Outcome.Probability * $item.Schedule.Rows[$p-1].Revenue
        $weightedNetIncome += $item.Outcome.Probability * $item.Schedule.Rows[$p-1].NetIncome
    }
    $w2 = $case4 | Where-Object {$_.Outcome.ID -eq 'W2'}
    $modelAligned += [pscustomobject]@{
        Period=$p; EndDate=$w2.Schedule.Rows[$p-1].EndDate
        WeightedRevenue=$weightedRevenue; WeightedNetIncome=$weightedNetIncome
        WeightedEPS=$weightedNetIncome*[decimal]1000000/$shares
        W2Revenue=$w2.Schedule.Rows[$p-1].Revenue; W2NetIncome=$w2.Schedule.Rows[$p-1].NetIncome
        W2EPS=$w2.Schedule.Rows[$p-1].NetIncome*[decimal]1000000/$shares
    }
}

# Basis items that the normalized outside EPS includes but the model excludes
# because the underlying portfolio and equity-method assets are added separately.
# Each is the Q3 2026 after-tax filing amount annualized four times.
$basisInsuranceInvestment = [decimal]2734 * [decimal]4
$basisCorporateInvestment = [decimal]930 * [decimal]4
$basisEquityMethod = [decimal]789 * [decimal]4
$basisTotal = $basisInsuranceInvestment + $basisCorporateInvestment + $basisEquityMethod

$gaps = @()
foreach ($p in 1..2) {
    $c = $consensusAligned[$p-1]
    $m = $modelAligned[$p-1]
    $gap = $c.NetIncome - $m.W2NetIncome
    $w2NetMargin = $m.W2NetIncome / $m.W2Revenue
    $scale = ($c.Revenue - $m.W2Revenue) * $w2NetMargin
    $margin = $gap - $basisTotal - $scale
    $gaps += [pscustomobject]@{Period=$p;EndDate=$c.EndDate;Gap=$gap;Basis=$basisTotal;Scale=$scale;Margin=$margin;Check=($basisTotal+$scale+$margin-$gap);W2NetMargin=$w2NetMargin}
}

# Valuation bridge 1: Morningstar's stated 9.0% cost of equity.
$morningstarRate = [decimal]0.09
$rateBridge = @()
foreach ($item in $case4) {
    $atOutsideRate = Get-AuditValue $item.Schedule $morningstarRate
    $rateBridge += [pscustomobject]@{ID=$item.Outcome.ID;Base=$item.Value.PerShare;Outside=$atOutsideRate.PerShare;Effect=($atOutsideRate.PerShare-$item.Value.PerShare);Probability=$item.Outcome.Probability}
}

# Valuation bridge 2: PSG's 3.0% base terminal growth applied to every
# outcome, with all explicit-period drivers and the 9.56% policy rate held.
$psgGrowth = [decimal]0.03
$growthBridge = @()
foreach ($item in $case4) {
    $clone = $item.Outcome.PSObject.Copy()
    $clone.TerminalG = $psgGrowth
    $schedule = New-AuditSchedule $clone $correctedExcessAssets $correctedFinancingDebt $true $true $false $true $false
    $value = Get-AuditValue $schedule $r
    $growthBridge += [pscustomobject]@{ID=$item.Outcome.ID;Base=$item.Value.PerShare;Outside=$value.PerShare;Effect=($value.PerShare-$item.Value.PerShare);Probability=$item.Outcome.Probability}
}

# Valuation bridge 3: mechanical Morningstar narrow-moat proxy. At the
# continuing-value boundary, force marginal after-tax return on new operating
# capital to equal r; preserve each outcome's terminal growth, net income and L.
function Get-TerminalReturnFadeValue($Item) {
    $schedule = $Item.Schedule
    $terminalNetInvestment = $schedule.Terminal.Growth * $schedule.Terminal.NOPAT / $r
    $terminalOwnerCash = $schedule.Terminal.NetIncome - ([decimal]1 - $schedule.DebtShare) * $terminalNetInvestment
    [decimal]$factor = 1
    [decimal]$pvExplicit = 0
    foreach ($row in $schedule.Rows) { $factor *= ([decimal]1 + $r); $pvExplicit += $row.OwnerCash / $factor }
    $pvTerminal = ($terminalOwnerCash / ($r - $schedule.Terminal.Growth)) / $factor
    $perShare = ($pvExplicit + $pvTerminal + $schedule.ExcessAssets) * [decimal]1000000 / $shares
    return [pscustomobject]@{PerShare=$perShare;TerminalOwnerCash=$terminalOwnerCash;TerminalNetInvestment=$terminalNetInvestment}
}

$returnFadeBridge = @()
foreach ($item in $case4) {
    $value = Get-TerminalReturnFadeValue $item
    $returnFadeBridge += [pscustomobject]@{ID=$item.Outcome.ID;Base=$item.Value.PerShare;Outside=$value.PerShare;Effect=($value.PerShare-$item.Value.PerShare);Probability=$item.Outcome.Probability}
}

# Factual share-count discrepancy diagnostic: MarketScreener's forecast
# 1.428m Class A equivalents versus the filing's 1,416,346.396 actual.
$filingAEquivalent = [decimal]480476 + [decimal]1403805594 / [decimal]1500
$outsideAEquivalent = [decimal]1428000
$weightedBase = Get-Weighted $case4 'Value'
$outsideShareEffect = $weightedBase * ($filingAEquivalent / $outsideAEquivalent - [decimal]1)

function Get-WeightedEffect($rows) {
    [decimal]$sum = 0
    foreach ($row in $rows) { $sum += $row.Probability * $row.Effect }
    return $sum
}

"Known decimal test: 2 + 3 = $known"
"Calendar weights: P1=$p1Days2026/365 2026 + $p1Days2027/365 2027; P2=$p2Days2027/366 2027 + $p2Days2028/366 2028"
"Consensus annual inputs"
$consensus.GetEnumerator() | ForEach-Object {[pscustomobject]@{Year=$_.Key;Revenue=$_.Value.Revenue;EPS=$_.Value.EPS}} | Format-Table -AutoSize
"Consensus aligned"
$consensusAligned | Format-Table Period,EndDate,Revenue,NetIncome,EPS -AutoSize
"Model aligned"
$modelAligned | Format-Table -AutoSize
"Gap decomposition; basis=$basisTotal = insurance investment $basisInsuranceInvestment + corporate investment $basisCorporateInvestment + equity method $basisEquityMethod"
$gaps | Format-Table -AutoSize
"Morningstar 9.0% cost-of-equity bridge; weighted effect=$(Get-WeightedEffect $rateBridge)"
$rateBridge | Format-Table -AutoSize
"PSG 3.0% terminal-growth bridge; weighted effect=$(Get-WeightedEffect $growthBridge)"
$growthBridge | Format-Table -AutoSize
"Morningstar narrow-moat terminal-return fade proxy; weighted effect=$(Get-WeightedEffect $returnFadeBridge)"
$returnFadeBridge | Format-Table -AutoSize
"Share diagnostic: filing A equivalents=$filingAEquivalent; outside A equivalents=$outsideAEquivalent; weighted effect=$outsideShareEffect"
