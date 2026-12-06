$ErrorActionPreference = 'Stop'

# Load the independently rebuilt, refute-stage model without printing its report.
$null = . .\refute_calc.ps1

function Corrected-Value($o) {
    $v = Refute-Value $o $true $true $false $true ([decimal]0)
    if ($o.Id -eq 6) { $v = Refute-PartialRestructuring $v }
    return $v
}

function Weighted-Value-AtRate([decimal]$newRate) {
    $oldRate = $rate
    $rate = $newRate
    $total = [decimal]0
    foreach ($o in $outcomes) {
        $v = Corrected-Value $o
        $total += $o.Probability * $v.PerShare
    }
    $rate = $oldRate
    return $total
}

function Weighted-Value-AtTerminalGrowth([decimal]$newGrowth) {
    $total = [decimal]0
    foreach ($o in $outcomes) {
        $copy = [ordered]@{}
        foreach ($key in $o.Keys) { $copy[$key] = $o[$key] }
        if ($copy.EventPeriod -eq 0) { $copy.G = $newGrowth }
        $v = Corrected-Value $copy
        $total += $copy.Probability * $v.PerShare
    }
    return $total
}

function Weighted-Value-AtAssetAdjustment([decimal]$adjustment) {
    $total = [decimal]0
    foreach ($o in $outcomes) {
        $v = Refute-Value $o $true $true $false $true $adjustment
        if ($o.Id -eq 6) {
            # The common-equity floor already binds in ID6, so the contingent payment
            # cannot reduce reported old-common value below zero.
            $v = Refute-PartialRestructuring $v
        }
        $total += $o.Probability * $v.PerShare
    }
    return $total
}

$known = [decimal]2 + [decimal]3
$probability = [decimal]0
$weightedValue = [decimal]0
$weightedNoExcess = [decimal]0
$weightedNi = @([decimal]0, [decimal]0, [decimal]0)
$weightedRevenue = @([decimal]0, [decimal]0, [decimal]0)

foreach ($o in $outcomes) {
    $probability += $o.Probability
    $v = Corrected-Value $o
    $weightedValue += $o.Probability * $v.PerShare
    for ($i = 0; $i -lt 3; $i++) {
        if ($i -lt $v.Rows.Count) {
            $weightedNi[$i] += $o.Probability * $v.Rows[$i].NI
            $weightedRevenue[$i] += $o.Probability * $v.Rows[$i].Revenue
        }
    }

    $noExcess = $v
    if ($o.Id -le 2) {
        $copy = [ordered]@{}
        foreach ($key in $o.Keys) { $copy[$key] = $o[$key] }
        $copy.Ronic = $rate
        $noExcess = Refute-Value $copy $true $true $true $true ([decimal]0)
    }
    $weightedNoExcess += $o.Probability * $noExcess.PerShare
}

# Current WallStreetZen aggregation. Earnings are USD billions; EPS is USD/share.
$consensusNi2026 = [decimal]-3.421371722
$consensusNi2027 = [decimal]-1.947432743
$consensusNi2028 = [decimal]-1.254798399
$consensusEps2026 = [decimal]-8.57
$consensusEps2027 = [decimal]-4.88
$consensusEps2028 = [decimal]-3.14

# Period 1 is 2026-10-30 through 2027-10-29; period 2 is the following year.
# Uniform daily accrual is only a calendar-alignment diagnostic.
$p1ConsensusNi = $consensusNi2026 * ([decimal]63/[decimal]365) + $consensusNi2027 * ([decimal]302/[decimal]365)
$p1ConsensusEps = $consensusEps2026 * ([decimal]63/[decimal]365) + $consensusEps2027 * ([decimal]302/[decimal]365)
$p2ConsensusNi = $consensusNi2027 * ([decimal]63/[decimal]365) + $consensusNi2028 * ([decimal]303/[decimal]366)
$p2ConsensusEps = $consensusEps2027 * ([decimal]63/[decimal]365) + $consensusEps2028 * ([decimal]303/[decimal]366)

$lossPeriodShares = [decimal]0.399235889
$modelEpsP1 = $weightedNi[0] / $lossPeriodShares
$modelEpsP2 = $weightedNi[1] / $lossPeriodShares
$modelValuationEpsP1 = $weightedNi[0] / $shares
$modelValuationEpsP2 = $weightedNi[1] / $shares
$rate95 = Weighted-Value-AtRate ([decimal]0.095)
$rate100 = Weighted-Value-AtRate ([decimal]0.10)
$rate104 = Weighted-Value-AtRate ([decimal]0.104)
$growth25 = Weighted-Value-AtTerminalGrowth ([decimal]0.025)
$haircut15 = $weightedValue * ([decimal]1-[decimal]0.15)
$arbutusMax = Weighted-Value-AtAssetAdjustment ([decimal]-1.3)

"KNOWN|2+3=$known"
"CHECK|Probability=$probability|WeightedValue=$weightedValue|NoExcess=$weightedNoExcess"
"MODEL|P1Revenue=$($weightedRevenue[0])|P1NI=$($weightedNi[0])|P1EPS=$modelEpsP1|P1ValuationEPS=$modelValuationEpsP1|P2Revenue=$($weightedRevenue[1])|P2NI=$($weightedNi[1])|P2EPS=$modelEpsP2|P2ValuationEPS=$modelValuationEpsP2|P3NI=$($weightedNi[2])|LossPeriodShares=$lossPeriodShares"
"CONSENSUS|P1NI=$p1ConsensusNi|P1EPS=$p1ConsensusEps|P2NI=$p2ConsensusNi|P2EPS=$p2ConsensusEps"
"GAP|P1NI=$($weightedNi[0]-$p1ConsensusNi)|P1EPS=$($modelEpsP1-$p1ConsensusEps)|P2NI=$($weightedNi[1]-$p2ConsensusNi)|P2EPS=$($modelEpsP2-$p2ConsensusEps)"
"BRIDGE|Rate9.5=$rate95|Rate10.0=$rate100|Rate10.4=$rate104|Growth2.5=$growth25|Haircut15=$haircut15|Horizon10=$weightedValue"
"BOUND|ArbutusMax=$arbutusMax|Effect=$($arbutusMax-$weightedValue)"
