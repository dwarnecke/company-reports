# Aurora Innovation (AUR) - Stage 05 outside-comparison calculations
# All monetary figures are USD millions except per-share amounts.
# Inputs are restated here so the comparison can be rerun independently.

$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]$Value }

$sanity = ((D '7') + (D '3')) / (D '2')
if ($sanity -ne (D '5')) { throw 'Decimal arithmetic sanity check failed.' }

# Common corrected model inputs from Stage 04.
$shares = D '2134.447857'
$modelRate = D '0.0929'
$morningstarRate = D '0.125'
$terminalGrowth = D '0.02'
$probability = [ordered]@{ O1=D '0.28'; O2=D '0.37'; O3=D '0.25'; O4=D '0.10' }
$probabilitySum = D '0'
foreach ($p in $probability.Values) { $probabilitySum += $p }

# Corrected model P1 and P2 revenue and net income.  O4 has no statement
# schedule because it is valued on distress receipts.  For this diagnostic,
# its P1 net-income proxy is backed out from owner cash using the model's
# P1 reference revenue/gross margin, D&A, capex and 2% working-capital ratio.
# P2 uses the $520 distress funding flow as a zero-reinvestment loss proxy.
$model = [ordered]@{
    O1 = @(
        [pscustomobject]@{ Revenue=D '190.3125'; NetIncome=D '-980' },
        [pscustomobject]@{ Revenue=D '1000'; NetIncome=D '-720' }
    )
    O2 = @(
        [pscustomobject]@{ Revenue=D '138.8471503546511627906976743'; NetIncome=D '-952.7694300709302325581395349' },
        [pscustomobject]@{ Revenue=D '266'; NetIncome=D '-723.4' }
    )
    O3 = @(
        [pscustomobject]@{ Revenue=D '61.6960670029556650246305410'; NetIncome=D '-782.3392134005911330049261082' },
        [pscustomobject]@{ Revenue=D '55'; NetIncome=D '-430' }
    )
    O4 = @(
        [pscustomobject]@{ Revenue=D '36'; NetIncome=D '-874.42' },
        [pscustomobject]@{ Revenue=D '0'; NetIncome=D '-520' }
    )
}

# Current consensus from Simply Wall St's aggregator table, retrieved
# 2026-11-09: FY2026/FY2027/FY2028 revenue and GAAP earnings.
$consensusFY = [ordered]@{
    FY2026 = [pscustomobject]@{ Revenue=D '9'; NetIncome=D '-977' }
    FY2027 = [pscustomobject]@{ Revenue=D '150'; NetIncome=D '-1018' }
    FY2028 = [pscustomobject]@{ Revenue=D '804'; NetIncome=D '-773' }
}
$reported9M2026 = [pscustomobject]@{ Revenue=D '6'; NetIncome=D '-727' }

# Calendar rebase onto 2026-11-09: P1 is Nov. 10, 2026-Nov. 9, 2027;
# P2 is Nov. 10, 2027-Nov. 9, 2028.  The unreported portion of Q4 2026
# is spread evenly across its 92 days; FY2027 and FY2028 are spread evenly.
$remainingQ4Days = D '52'
$q4Days = D '92'
$fy2027DaysInP1 = D '313'
$fy2027Days = D '365'
$fy2027DaysInP2 = D '52'
$fy2028DaysInP2 = D '314'
$fy2028Days = D '366'

$q4ConsensusRevenue = $consensusFY.FY2026.Revenue - $reported9M2026.Revenue
$q4ConsensusNI = $consensusFY.FY2026.NetIncome - $reported9M2026.NetIncome
$consensusP1Revenue = $q4ConsensusRevenue*$remainingQ4Days/$q4Days + $consensusFY.FY2027.Revenue*$fy2027DaysInP1/$fy2027Days
$consensusP1NI = $q4ConsensusNI*$remainingQ4Days/$q4Days + $consensusFY.FY2027.NetIncome*$fy2027DaysInP1/$fy2027Days
$consensusP2Revenue = $consensusFY.FY2027.Revenue*$fy2027DaysInP2/$fy2027Days + $consensusFY.FY2028.Revenue*$fy2028DaysInP2/$fy2028Days
$consensusP2NI = $consensusFY.FY2027.NetIncome*$fy2027DaysInP2/$fy2027Days + $consensusFY.FY2028.NetIncome*$fy2028DaysInP2/$fy2028Days

$weighted = @()
for ($i=0; $i -lt 2; $i++) {
    $revenue = D '0'; $netIncome = D '0'
    foreach ($id in $probability.Keys) {
        $revenue += $probability[$id]*$model[$id][$i].Revenue
        $netIncome += $probability[$id]*$model[$id][$i].NetIncome
    }
    $weighted += [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$shares }
}

$consensus = @(
    [pscustomobject]@{ Revenue=$consensusP1Revenue; NetIncome=$consensusP1NI; EPS=$consensusP1NI/$shares },
    [pscustomobject]@{ Revenue=$consensusP2Revenue; NetIncome=$consensusP2NI; EPS=$consensusP2NI/$shares }
)

# Gap convention: consensus NI minus O2 NI.  Scale is the revenue difference
# at O2's net margin.  Basis uses the latest quarter's $10m other-income run
# rate ($40m annualized) because the model excludes excess-asset income while
# consensus GAAP earnings include it.  Margin is the exact residual.  The
# $40m basis is a diagnostic proxy, not a disclosed consensus assumption.
$basisProxy = D '40'
$gaps = @()
for ($i=0; $i -lt 2; $i++) {
    $o2 = $model.O2[$i]
    $gap = $consensus[$i].NetIncome - $o2.NetIncome
    $o2Margin = $o2.NetIncome/$o2.Revenue
    $scale = ($consensus[$i].Revenue-$o2.Revenue)*$o2Margin
    $margin = $gap-$basisProxy-$scale
    $gaps += [pscustomobject]@{
        Period=$i+1; Gap=$gap; Basis=$basisProxy; Scale=$scale; Margin=$margin
        Check=$basisProxy+$scale+$margin; O2Margin=$o2Margin
    }
}

# Morningstar diagnostic bridge.  Only the discount convention can be
# recomputed from disclosed outside information.  Keep the corrected O1 cash
# flows and terminal owner cash unchanged, change 9.29% to 12.5%, and leave
# the other outcomes at their $0 common-equity floors.
$o1OwnerCash = @(
    (D '-1127.66625'), (D '-716.19375'), (D '132.96'), (D '1007.9'),
    (D '835.6206067371549152466366663'), (D '870.9678134743098304932733327'),
    (D '769.7580973477730781715766663'), (D '601.0472734112363258498800000'),
    (D '428.1643031135046635281833330'), (D '188.5316063256429932064866663')
)
$terminalOwnerCash = D '180.9026598492925840306037835'
$factor = D '1'; $explicitPV = D '0'
foreach ($cash in $o1OwnerCash) {
    $factor *= ((D '1')+$morningstarRate)
    $explicitPV += $cash/$factor
}
$terminalValue = $terminalOwnerCash/($morningstarRate-$terminalGrowth)
$terminalPV = $terminalValue/$factor
$o1AtMorningstarRate = ($explicitPV+$terminalPV)/$shares
$weightedAtMorningstarRate = $probability.O1*$o1AtMorningstarRate
$correctedO1 = D '1.0416472070926926648453164906'
$correctedWeighted = D '0.2916612179859539461566886174'
$o1RateEffect = $o1AtMorningstarRate-$correctedO1
$weightedRateEffect = $weightedAtMorningstarRate-$correctedWeighted

Write-Output "Decimal sanity: (7+3)/2=$sanity"
Write-Output "Shares=$shares; model r=$modelRate; Morningstar rate=$morningstarRate; probability sum=$probabilitySum"
Write-Output "Consensus annual inputs"
foreach ($year in $consensusFY.Keys) { Write-Output ("{0}: revenue={1}; NI={2}" -f $year,$consensusFY[$year].Revenue,$consensusFY[$year].NetIncome) }
Write-Output "Rebased consensus and model comparisons"
for ($i=0; $i -lt 2; $i++) {
    Write-Output ("P{0} consensus: revenue={1}; NI={2}; EPS={3}" -f ($i+1),$consensus[$i].Revenue,$consensus[$i].NetIncome,$consensus[$i].EPS)
    Write-Output ("P{0} weighted: revenue={1}; NI={2}; EPS={3}" -f ($i+1),$weighted[$i].Revenue,$weighted[$i].NetIncome,$weighted[$i].EPS)
    Write-Output ("P{0} O2: revenue={1}; NI={2}; EPS={3}" -f ($i+1),$model.O2[$i].Revenue,$model.O2[$i].NetIncome,($model.O2[$i].NetIncome/$shares))
}
Write-Output "Net-income gap decomposition: consensus minus O2"
foreach ($g in $gaps) { Write-Output ("P{0}: gap={1}; basis={2}; scale={3}; margin={4}; check={5}; O2 net margin={6}" -f $g.Period,$g.Gap,$g.Basis,$g.Scale,$g.Margin,$g.Check,$g.O2Margin) }
Write-Output "Morningstar rate bridge"
Write-Output "O1 explicit PV=$explicitPV; terminal value=$terminalValue; terminal PV=$terminalPV; O1/share=$o1AtMorningstarRate; weighted/share=$weightedAtMorningstarRate"
Write-Output "Effects: O1=$o1RateEffect; weighted=$weightedRateEffect"
