# Duolingo Stage 5 comparison calculations.
# Amounts are USD millions except per-share data. All arithmetic is decimal.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function A([string]$x) { return @($x.Split(',') | ForEach-Object { D $_ }) }
function F([decimal]$x, [int]$n = 6) { return $x.ToString("F$n", [Globalization.CultureInfo]::InvariantCulture) }

# Required arithmetic smoke test.
$smoke = (D '10') / (D '4')
if ($smoke -ne (D '2.5')) { throw 'Decimal arithmetic smoke test failed.' }

# Refute-corrected common inputs.
$shares = D '50.778260'
$excessAssets = D '1331.197'
$r = D '0.0927'
$operatingCashAfterTaxInterest = D '3.699191686'

# Outcome probabilities and model P1/P2 data. O6 has a zero representative path.
$ids = @('O1','O2','O3','O4','O5','O6')
$prob = A '0.23,0.39,0.25,0.075,0.05,0.005'
$p1Revenue = A '1417.518,1386.107,1333.754,1312.813,1281.402,0'
$p2Revenue = A '1644.321,1566.301,1440.455,1352.198,1255.774,0'
$p1NetIncomeBeforeCorrection = A '150.824,142.215,126.707,134.695,116.864,0'
$p2NetIncomeBeforeCorrection = A '212.446,190.462,153.264,82.214,76.351,0'
$p1NetIncome = @()
$p2NetIncome = @()
for ($i = 0; $i -lt 6; $i++) {
    if ($i -lt 5) {
        $p1NetIncome += $p1NetIncomeBeforeCorrection[$i] + $operatingCashAfterTaxInterest
        $p2NetIncome += $p2NetIncomeBeforeCorrection[$i] + $operatingCashAfterTaxInterest
    } else {
        $p1NetIncome += D '0'
        $p2NetIncome += D '0'
    }
}

# MarketScreener consensus, retrieved 2026-11-09. Calendar-year annual panel is used
# for 2027-2028; the quarterly panel supplies only the Q4 2026 stub.
$consensusQ42026Revenue = D '322.5'
$consensusQ42026NetIncome = D '33.67'
$consensusFY2027Revenue = D '1393'
$consensusFY2027NetIncome = D '176'
$consensusFY2028Revenue = D '1610'
$consensusFY2028NetIncome = D '233.1'
$consensusQuarterly2027Revenue = (D '329.3') + (D '340.8') + (D '357.8') + (D '368.6')
$consensusQuarterly2027NetIncome = (D '37.64') + (D '39.32') + (D '45.12') + (D '49.14')
$q4RemainingDays = D '52'
$q4Days = D '92'
$days2027ThroughNov9 = D '313'
$days2027 = D '365'
$days2027AfterNov9 = D '52'
$days2028ThroughNov9 = D '314'
$days2028 = D '366'

$consensusP1Revenue = $consensusQ42026Revenue * $q4RemainingDays / $q4Days + $consensusFY2027Revenue * $days2027ThroughNov9 / $days2027
$consensusP1NetIncome = $consensusQ42026NetIncome * $q4RemainingDays / $q4Days + $consensusFY2027NetIncome * $days2027ThroughNov9 / $days2027
$consensusP2Revenue = $consensusFY2027Revenue * $days2027AfterNov9 / $days2027 + $consensusFY2028Revenue * $days2028ThroughNov9 / $days2028
$consensusP2NetIncome = $consensusFY2027NetIncome * $days2027AfterNov9 / $days2027 + $consensusFY2028NetIncome * $days2028ThroughNov9 / $days2028

function Weighted([decimal[]]$values) {
    [decimal]$answer = 0
    for ($i = 0; $i -lt $values.Count; $i++) { $answer += $values[$i] * $prob[$i] }
    return $answer
}

$weightedP1Revenue = Weighted $p1Revenue
$weightedP2Revenue = Weighted $p2Revenue
$weightedP1NetIncome = Weighted $p1NetIncome
$weightedP2NetIncome = Weighted $p2NetIncome

# Consensus-minus-O2 net-income gaps. Basis is the unchanged TTM after-tax income
# on excess assets that consensus GAAP net income includes and the DCF removes.
$basisExcessInterest = D '32.525'
$o2P1Margin = $p1NetIncome[1] / $p1Revenue[1]
$o2P2Margin = $p2NetIncome[1] / $p2Revenue[1]
$gapP1 = $consensusP1NetIncome - $p1NetIncome[1]
$gapP2 = $consensusP2NetIncome - $p2NetIncome[1]
$scaleP1 = ($consensusP1Revenue - $p1Revenue[1]) * $o2P1Margin
$scaleP2 = ($consensusP2Revenue - $p2Revenue[1]) * $o2P2Margin
$marginP1 = $gapP1 - $basisExcessInterest - $scaleP1
$marginP2 = $gapP2 - $basisExcessInterest - $scaleP2

# DCF bridge. Arrays are the submitted model's owner cash before the operating-cash
# interest correction; terminal cash is the submitted P10 terminal owner cash.
$ownerCash = @{
    O1 = A '179.516,225.998,286.638,341.359,397.723,458.207,519.386,584.309,634.944,695.494'
    O2 = A '165.952,201.523,246.686,282.821,329.308,367.447,408.042,450.893,490.045,526.949'
    O3 = A '133.459,144.088,160.308,176.502,195.741,217.538,232.729,245.729,259.877,274.063'
    O4 = A '115.312,44.733,-16.426,-37.857,-26.776,-15.168,-5.027,5.905,22.745,31.755'
    O5 = A '82.599,12.307,-35.463,-20.204,7.403,31.149,53.777,65.466,76.348,82.520'
}
$terminalCash = @{ O1=D '714.844'; O2=D '541.567'; O3=D '288.934'; O4=D '56.028'; O5=D '80.674' }
$terminalGrowth = @{ O1=D '0.030'; O2=D '0.030'; O3=D '0.025'; O4=D '0.015'; O5=D '0.020' }

function DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    for ($i = 1; $i -le $period; $i++) { $factor *= (D '1') + $rate }
    return $factor
}

function OutcomeValue10Year([string]$id, [decimal]$rate, [decimal]$assetValue, [decimal]$shareCount) {
    [decimal]$pv = 0
    for ($t = 1; $t -le 10; $t++) { $pv += $ownerCash[$id][$t-1] / (DiscountFactor $rate $t) }
    $pv += ($terminalCash[$id] / ($rate - $terminalGrowth[$id])) / (DiscountFactor $rate 10)
    $pv += $operatingCashAfterTaxInterest / $rate
    return ($pv + $assetValue) / $shareCount
}

function OutcomeValue5YearGordon([string]$id, [decimal]$rate, [decimal]$assetValue, [decimal]$shareCount) {
    [decimal]$pv = 0
    for ($t = 1; $t -le 5; $t++) { $pv += $ownerCash[$id][$t-1] / (DiscountFactor $rate $t) }
    # P6 is treated as the first steady-state receipt; this changes horizon only.
    $pv += ($ownerCash[$id][5] / ($rate - $terminalGrowth[$id])) / (DiscountFactor $rate 5)
    $pv += $operatingCashAfterTaxInterest / $rate
    return ($pv + $assetValue) / $shareCount
}

function OutcomeValue5YearCommonGordon([string]$id, [decimal]$rate, [decimal]$growth, [decimal]$assetValue, [decimal]$shareCount) {
    [decimal]$pv = 0
    for ($t = 1; $t -le 5; $t++) { $pv += $ownerCash[$id][$t-1] / (DiscountFactor $rate $t) }
    $pv += ($ownerCash[$id][5] / ($rate - $growth)) / (DiscountFactor $rate 5)
    $pv += $operatingCashAfterTaxInterest / $rate
    return ($pv + $assetValue) / $shareCount
}

function OutcomeValue5YearMultiple([string]$id, [decimal]$rate, [decimal]$multiple, [decimal]$assetValue, [decimal]$shareCount) {
    [decimal]$pv = 0
    for ($t = 1; $t -le 5; $t++) { $pv += $ownerCash[$id][$t-1] / (DiscountFactor $rate $t) }
    $pv += ($ownerCash[$id][4] * $multiple) / (DiscountFactor $rate 5)
    $pv += $operatingCashAfterTaxInterest / $rate
    return ($pv + $assetValue) / $shareCount
}

function WeightedValues([scriptblock]$valuer) {
    [decimal]$total = 0
    $rows = @{}
    for ($i = 0; $i -lt 5; $i++) {
        $v = & $valuer $ids[$i]
        $rows[$ids[$i]] = $v
        $total += $v * $prob[$i]
    }
    $rows.O6 = D '0'
    return @{ Total=$total; Rows=$rows }
}

$outsideEffectiveShares = (D '47') * (D '1.025')
$baseBridge = WeightedValues { param($id) OutcomeValue10Year $id (D '0.0927') $excessAssets $shares }
$rateBridge = WeightedValues { param($id) OutcomeValue10Year $id (D '0.10') $excessAssets $shares }
$horizonBridge = WeightedValues { param($id) OutcomeValue5YearGordon $id (D '0.10') $excessAssets $shares }
$commonGordonBridge = WeightedValues { param($id) OutcomeValue5YearCommonGordon $id (D '0.10') (D '0.025') $excessAssets $shares }
$commonGordonAssetsBridge = WeightedValues { param($id) OutcomeValue5YearCommonGordon $id (D '0.10') (D '0.025') (D '1050') $shares }
$commonGordonShareBridge = WeightedValues { param($id) OutcomeValue5YearCommonGordon $id (D '0.10') (D '0.025') (D '1050') $outsideEffectiveShares }
$investmentLogGrowthBridge = WeightedValues { param($id) OutcomeValue5YearCommonGordon $id (D '0.10') (D '0.04') $excessAssets $shares }
$investmentLogAssetBridge = WeightedValues { param($id) OutcomeValue5YearCommonGordon $id (D '0.10') (D '0.04') (D '1275') $shares }
$investmentLogBridge = WeightedValues { param($id) OutcomeValue5YearCommonGordon $id (D '0.10') (D '0.04') (D '1275') (D '48.3') }
$multipleBridge = WeightedValues { param($id) OutcomeValue5YearMultiple $id (D '0.10') (D '26') $excessAssets $shares }
$assetBridge = WeightedValues { param($id) OutcomeValue5YearMultiple $id (D '0.10') (D '26') (D '1050') $shares }
$shareBridge = WeightedValues { param($id) OutcomeValue5YearMultiple $id (D '0.10') (D '26') (D '1050') $outsideEffectiveShares }
$shareOnly47 = WeightedValues { param($id) OutcomeValue10Year $id (D '0.0927') $excessAssets (D '47') }
$shareOnlyEffective = WeightedValues { param($id) OutcomeValue10Year $id (D '0.0927') $excessAssets $outsideEffectiveShares }

Write-Output 'CONSENSUS_REBASE'
Write-Output "FY2027 quarterly revenue sum=$(F $consensusQuarterly2027Revenue); annual=$(F $consensusFY2027Revenue); difference=$(F ($consensusQuarterly2027Revenue-$consensusFY2027Revenue))"
Write-Output "FY2027 quarterly net income sum=$(F $consensusQuarterly2027NetIncome); annual=$(F $consensusFY2027NetIncome); difference=$(F ($consensusQuarterly2027NetIncome-$consensusFY2027NetIncome))"
Write-Output "P1 revenue=$(F $consensusP1Revenue); net_income=$(F $consensusP1NetIncome); eps=$(F ($consensusP1NetIncome/$shares))"
Write-Output "P2 revenue=$(F $consensusP2Revenue); net_income=$(F $consensusP2NetIncome); eps=$(F ($consensusP2NetIncome/$shares))"
Write-Output 'MODEL_COMPARISON'
Write-Output "P1 weighted revenue=$(F $weightedP1Revenue); net_income=$(F $weightedP1NetIncome); eps=$(F ($weightedP1NetIncome/$shares))"
Write-Output "P1 O2 revenue=$(F $p1Revenue[1]); net_income=$(F $p1NetIncome[1]); eps=$(F ($p1NetIncome[1]/$shares))"
Write-Output "P2 weighted revenue=$(F $weightedP2Revenue); net_income=$(F $weightedP2NetIncome); eps=$(F ($weightedP2NetIncome/$shares))"
Write-Output "P2 O2 revenue=$(F $p2Revenue[1]); net_income=$(F $p2NetIncome[1]); eps=$(F ($p2NetIncome[1]/$shares))"
Write-Output 'GAPS_CONSENSUS_MINUS_O2'
Write-Output "P1 gap=$(F $gapP1); basis=$(F $basisExcessInterest); scale=$(F $scaleP1); margin=$(F $marginP1); check=$(F ($basisExcessInterest+$scaleP1+$marginP1))"
Write-Output "P2 gap=$(F $gapP2); basis=$(F $basisExcessInterest); scale=$(F $scaleP2); margin=$(F $marginP2); check=$(F ($basisExcessInterest+$scaleP2+$marginP2))"
Write-Output 'BRIDGE_WEIGHTED'
$previous = $null
foreach ($step in @(
    @{Name='Base 9.27%, 10-year Gordon'; Result=$baseBridge},
    @{Name='Rate 10.0%'; Result=$rateBridge},
    @{Name='Five-year explicit, Gordon at P5'; Result=$horizonBridge},
    @{Name='26x P5 owner-cash terminal'; Result=$multipleBridge},
    @{Name='Outside net cash 1050'; Result=$assetBridge},
    @{Name='Outside effective shares 48.175'; Result=$shareBridge}
)) {
    $effect = if ($null -eq $previous) { D '0' } else { $step.Result.Total - $previous }
    Write-Output "$($step.Name): value=$(F $step.Result.Total); sequential_effect=$(F $effect)"
    $previous = $step.Result.Total
}
Write-Output 'BRIDGE_OUTCOMES'
foreach ($id in $ids) {
    if ($id -eq 'O6') { Write-Output 'O6 base=0; rate=0; horizon=0; multiple=0; assets=0; shares=0'; continue }
    Write-Output "$id base=$(F $baseBridge.Rows[$id]); rate=$(F $rateBridge.Rows[$id]); horizon=$(F $horizonBridge.Rows[$id]); multiple=$(F $multipleBridge.Rows[$id]); assets=$(F $assetBridge.Rows[$id]); shares=$(F $shareBridge.Rows[$id])"
}
Write-Output 'SHARE_COUNT_ONLY'
Write-Output "47.000m weighted=$(F $shareOnly47.Total); effect=$(F ($shareOnly47.Total-$baseBridge.Total))"
Write-Output "48.175m weighted=$(F $shareOnlyEffective.Total); effect=$(F ($shareOnlyEffective.Total-$baseBridge.Total))"
foreach ($id in @('O1','O2','O3','O4','O5')) {
    Write-Output "$id effect47=$(F ($shareOnly47.Rows[$id]-$baseBridge.Rows[$id])); effect48.175=$(F ($shareOnlyEffective.Rows[$id]-$baseBridge.Rows[$id])); combinedOutsideMethod=$(F ($shareBridge.Rows[$id]-$baseBridge.Rows[$id]))"
}
Write-Output "combinedOutsideMethodWeighted=$(F ($shareBridge.Total-$baseBridge.Total))"
Write-Output 'MCH_GORDON_CROSSCHECK'
Write-Output "Common g 2.5%, assets 1331.197, shares 50.778260=$(F $commonGordonBridge.Total); effect_from_horizon=$(F ($commonGordonBridge.Total-$horizonBridge.Total))"
Write-Output "Outside assets 1050=$(F $commonGordonAssetsBridge.Total); effect=$(F ($commonGordonAssetsBridge.Total-$commonGordonBridge.Total))"
Write-Output "Outside effective shares 48.175=$(F $commonGordonShareBridge.Total); effect=$(F ($commonGordonShareBridge.Total-$commonGordonAssetsBridge.Total)); combined=$(F ($commonGordonShareBridge.Total-$baseBridge.Total))"
Write-Output 'INVESTMENT_LOG_BRIDGE'
Write-Output "Common g4%=$(F $investmentLogGrowthBridge.Total); effect_from_horizon=$(F ($investmentLogGrowthBridge.Total-$horizonBridge.Total))"
Write-Output "Assets1275=$(F $investmentLogAssetBridge.Total); effect=$(F ($investmentLogAssetBridge.Total-$investmentLogGrowthBridge.Total))"
Write-Output "Shares48.3=$(F $investmentLogBridge.Total); effect=$(F ($investmentLogBridge.Total-$investmentLogAssetBridge.Total)); combined=$(F ($investmentLogBridge.Total-$baseBridge.Total))"
foreach ($id in @('O1','O2','O3','O4','O5')) {
    Write-Output "$id combined=$(F ($investmentLogBridge.Rows[$id]-$baseBridge.Rows[$id]))"
}
