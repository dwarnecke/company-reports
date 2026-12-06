$ErrorActionPreference = 'Stop'

# Nu Holdings compare stage: period rebasing, consensus gaps, and outside-method rate diagnostics.
# Monetary figures are US$ millions except per-share values. Rates are decimals.

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}
function F([decimal]$Value, [int]$Places = 6) {
    return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture)
}

# Required small known-value test before substantive calculations.
$Known = (D '2') + (D '3') * (D '4')
if ($Known -ne (D '14')) { throw 'Decimal arithmetic test failed' }
"KNOWN DECIMAL TEST: 2 + 3 * 4 = $Known (expected 14)"

# Current outside consensus inputs from ChartMill, retrieved 2026-11-15.
# Its displayed FY2026 revenue aggregate is stale (below nine-month actual plus
# its own Q4 estimate), so FY2026 is rebuilt from filed 9M actuals plus the
# current Q4 consensus. Q4 NI is Q4 EPS on this run's diluted share count.
$Filed9M2026Revenue = D '16301.539'
$Filed9M2026NetIncome = D '3023.091'
$Q4ConsensusRevenue = D '6211'
$Q4ConsensusEPS = D '0.25'
$RunDilutedShares = D '4884.941315'
$Consensus = @{
    FY2026 = [pscustomobject]@{
        Revenue = $Filed9M2026Revenue + $Q4ConsensusRevenue
        NetIncome = $Filed9M2026NetIncome + $Q4ConsensusEPS * $RunDilutedShares
    }
    FY2027 = [pscustomobject]@{ Revenue = D '26642'; NetIncome = D '5684' }
    FY2028 = [pscustomobject]@{ Revenue = D '32793'; NetIncome = D '7474' }
}

# Calendar-day weights for the run's November 16 to November 15 forecast periods.
$P1FY2026Weight = (D '46') / (D '365')
$P1FY2027Weight = (D '319') / (D '365')
$P2FY2027Weight = (D '46') / (D '365')
$P2FY2028Weight = (D '320') / (D '366')

# Load the independently recomputed, refute-corrected model schedules and functions.
. .\04-refute-recompute.ps1 | Out-Null

$P1ConsensusRevenue = $Consensus.FY2026.Revenue * $P1FY2026Weight + $Consensus.FY2027.Revenue * $P1FY2027Weight
$P1ConsensusNI = $Consensus.FY2026.NetIncome * $P1FY2026Weight + $Consensus.FY2027.NetIncome * $P1FY2027Weight
$P2ConsensusRevenue = $Consensus.FY2027.Revenue * $P2FY2027Weight + $Consensus.FY2028.Revenue * $P2FY2028Weight
$P2ConsensusNI = $Consensus.FY2027.NetIncome * $P2FY2027Weight + $Consensus.FY2028.NetIncome * $P2FY2028Weight
$P1ConsensusEPS = $P1ConsensusNI / $Shares
$P2ConsensusEPS = $P2ConsensusNI / $Shares

# Probability-weighted model statements. O6 assumes a six-month event in period 1
# (half of baseline revenue and a $6bn common loss) and no period-2 operation.
$O6P1Revenue = $BaselineRevenue * (D '0.5')
$O6P1NI = D '-6000'
$ModelWeighted = @()
foreach ($PeriodIndex in 0,1) {
    $Revenue = D '0'
    $NI = D '0'
    foreach ($Item in $FullyCorrected) {
        $Revenue += $Item.Rows[$PeriodIndex].Revenue * $Item.Probability
        $NI += $Item.Rows[$PeriodIndex].NI * $Item.Probability
    }
    if ($PeriodIndex -eq 0) {
        $Revenue += $O6P1Revenue * (D '0.01')
        $NI += $O6P1NI * (D '0.01')
    }
    $ModelWeighted += [pscustomobject]@{Period=$PeriodIndex+1; Revenue=$Revenue; NetIncome=$NI; EPS=$NI/$Shares}
}

$O3 = $FullyCorrected | Where-Object Id -eq 'O3'
$GapRows = @()
for ($i=0; $i -lt 2; $i++) {
    $ConsensusRevenue = if ($i -eq 0) { $P1ConsensusRevenue } else { $P2ConsensusRevenue }
    $ConsensusNI = if ($i -eq 0) { $P1ConsensusNI } else { $P2ConsensusNI }
    $ModelRevenue = $O3.Rows[$i].Revenue
    $ModelNI = $O3.Rows[$i].NI
    $ModelMargin = $ModelNI / $ModelRevenue
    $Gap = $ConsensusNI - $ModelNI
    $Scale = ($ConsensusRevenue - $ModelRevenue) * $ModelMargin
    $Residual = $Gap - $Scale
    $GapRows += [pscustomobject]@{
        Period=$i+1; Gap=$Gap; Scale=$Scale; Residual=$Residual; ModelMargin=$ModelMargin
    }
}

"`nCONSENSUS REBASING"
"P1 weights: FY2026=$(F $P1FY2026Weight 12); FY2027=$(F $P1FY2027Weight 12); sum=$(F ($P1FY2026Weight+$P1FY2027Weight) 12)"
"P2 weights: FY2027=$(F $P2FY2027Weight 12); FY2028=$(F $P2FY2028Weight 12); sum=$(F ($P2FY2027Weight+$P2FY2028Weight) 12)"
"P1 consensus: revenue=$(F $P1ConsensusRevenue 3); NI=$(F $P1ConsensusNI 3); EPS=$(F $P1ConsensusEPS 6)"
"P2 consensus: revenue=$(F $P2ConsensusRevenue 3); NI=$(F $P2ConsensusNI 3); EPS=$(F $P2ConsensusEPS 6)"

"`nMODEL COMPARATORS"
foreach ($Row in $ModelWeighted) {
    "P{0} probability-weighted: revenue={1}; NI={2}; EPS={3}" -f $Row.Period,(F $Row.Revenue 3),(F $Row.NetIncome 3),(F $Row.EPS 6)
}
for ($i=0; $i -lt 2; $i++) {
    "P{0} O3: revenue={1}; NI={2}; EPS={3}; margin={4}%" -f ($i+1),(F $O3.Rows[$i].Revenue 3),(F $O3.Rows[$i].NI 3),(F ($O3.Rows[$i].NI/$Shares) 6),(F (($O3.Rows[$i].NI/$O3.Rows[$i].Revenue)*100) 3)
}

"`nNET-INCOME GAP: consensus minus O3"
foreach ($Row in $GapRows) {
    "P{0}: gap={1}; scale={2}; residual margin/basis={3}; sum={4}" -f $Row.Period,(F $Row.Gap 3),(F $Row.Scale 3),(F $Row.Residual 3),(F ($Row.Scale+$Row.Residual) 3)
}

# Outside valuation convention diagnostics. Only the discount convention changes;
# operating paths, share count, excess assets, terminal growth, and reinvestment stay fixed.
$RunRate = $R
$BaseValues = $FullyCorrected
$BaseWeighted = Weighted-Value $BaseValues

$R = D '0.098'
$AtMeqiriRate = Build-Set $MoatCorrectedOutcomes $CorrectedL $CorrectedOpeningInvestedCapital
$AtMeqiriWeighted = Weighted-Value $AtMeqiriRate

$R = D '0.07'
$AtFinanceChartsRate = Build-Set $MoatCorrectedOutcomes $CorrectedL $CorrectedOpeningInvestedCapital
$AtFinanceChartsWeighted = Weighted-Value $AtFinanceChartsRate

$R = $RunRate

"`nOUTSIDE-METHOD RATE DIAGNOSTICS"
"base weighted at $(F ($RunRate*100) 3)% = $(F $BaseWeighted 9)"
"MEQIRI 9.8% rate only: value=$(F $AtMeqiriWeighted 9); effect=$(F ($AtMeqiriWeighted-$BaseWeighted) 9)"
"FinanceCharts 7.0% rate only: value=$(F $AtFinanceChartsWeighted 9); effect=$(F ($AtFinanceChartsWeighted-$BaseWeighted) 9)"
for ($i=0; $i -lt 5; $i++) {
    "{0}: 9.8% effect={1}; 7.0% effect={2}" -f $BaseValues[$i].Id,(F ($AtMeqiriRate[$i].PerShare-$BaseValues[$i].PerShare) 9),(F ($AtFinanceChartsRate[$i].PerShare-$BaseValues[$i].PerShare) 9)
}

# Safra's pre-Q3 preview used 4,840m forecast diluted shares. This is only a
# share-denominator diagnostic; all modeled equity values stay unchanged.
$SafraShares = D '4840'
"`nSAFRA SHARE-COUNT DIAGNOSTIC"
for ($i=0; $i -lt 5; $i++) {
    $Alternative = $BaseValues[$i].EquityValue / $SafraShares
    "{0}: effect={1}" -f $BaseValues[$i].Id,(F ($Alternative-$BaseValues[$i].PerShare) 9)
}
$SafraWeighted = $BaseWeighted * $Shares / $SafraShares
"weighted effect=$(F ($SafraWeighted-$BaseWeighted) 9)"
