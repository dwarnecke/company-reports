$ErrorActionPreference = 'Stop'

# Gildan Activewear Inc. compare-stage calculations, valuation date 2026-11-15.
# Monetary figures are USD millions except EPS and per-share values.
# Outside estimates are diagnostics only and never enter the DCF.

function C([string]$Value) { return [decimal]$Value }
function Cdf([decimal]$Rate, [int]$Period) {
    $factor = C '1'
    for ($i = 1; $i -le $Period; $i++) { $factor *= ((C '1') + $Rate) }
    return $factor
}
function F([decimal]$Value) { return ('{0:N6}' -f $Value) }

# Required decimal self-test.
$selfTest = (C '1.25') + (C '2.75')
if ($selfTest -ne (C '4.00')) { throw 'Decimal self-test failed' }

# Import the independently corrected schedules from the refute stage.
. .\04-refute-audit.ps1 | Out-Null

$compareShares = C '186.837581'
$compareAssets = (C '49.908') + (C '46.712')
$compareRate = C '0.0956'
$compareGrowth = C '0.0200'

# Current quarterly consensus retrieved 2026-11-15 from Business Quant.
# Fiscal calendar weights follow Gildan's 52/53-week Sunday year-end:
# P1 = 42/91 of Q4 2026 + Q1-Q3 2027 + 50/98 of Q4 2027.
# P2 = 48/98 of Q4 2027 + Q1-Q3 2028 + 45/91 of Q4 2028.
# FY2028 revenue and EPS are from the current MarketScreener annual consensus;
# Q4 2028 is the derived residual after Business Quant's Q1-Q3 estimates.
$q4Days2026 = C '91'
$q4Days2027 = C '98'
$q4Days2028 = C '91'

$revQ426 = C '1280'
$revQ127 = C '1110'
$revQ227 = C '1620'
$revQ327 = C '1570'
$revQ427 = C '1370'
$revQ128 = C '1160'
$revQ228 = C '1600'
$revQ328 = C '1420'
$revFY28 = C '5798'
$revQ428 = $revFY28 - $revQ128 - $revQ228 - $revQ328

$epsQ426 = C '0.50'
$epsQ127 = C '0.58'
$epsQ227 = C '1.44'
$epsQ327 = C '1.19'
$epsQ427 = C '0.59'
$epsQ128 = C '0.66'
$epsQ228 = C '1.52'
$epsQ328 = C '1.53'
$epsFY28 = C '5.07'
$epsQ428 = $epsFY28 - $epsQ128 - $epsQ228 - $epsQ328

$consRevP1 = ((C '42')/$q4Days2026*$revQ426) + $revQ127 + $revQ227 + $revQ327 + ((C '50')/$q4Days2027*$revQ427)
$consRevP2 = ((C '48')/$q4Days2027*$revQ427) + $revQ128 + $revQ228 + $revQ328 + ((C '45')/$q4Days2028*$revQ428)
$consEpsP1 = ((C '42')/$q4Days2026*$epsQ426) + $epsQ127 + $epsQ227 + $epsQ327 + ((C '50')/$q4Days2027*$epsQ427)
$consEpsP2 = ((C '48')/$q4Days2027*$epsQ427) + $epsQ128 + $epsQ228 + $epsQ328 + ((C '45')/$q4Days2028*$epsQ428)
$consNiP1 = $consEpsP1 * $compareShares
$consNiP2 = $consEpsP2 * $compareShares

# Corrected model comparison series. O6 has no second-period going-concern
# statement after the restructuring event, so its period-2 revenue and NI are 0.
$probabilities = [ordered]@{ O1=C '0.22'; O2=C '0.39'; O3=C '0.18'; O4=C '0.11'; O5=C '0.07'; O6=C '0.03' }
$modelWeightedRevP1 = C '0'; $modelWeightedRevP2 = C '0'
$modelWeightedNiP1 = C '0'; $modelWeightedNiP2 = C '0'
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $p = $probabilities[$id]
    $modelWeightedRevP1 += $p * $correctedAudit[$id].Rows[0].Revenue
    $modelWeightedRevP2 += $p * $correctedAudit[$id].Rows[1].Revenue
    $modelWeightedNiP1 += $p * $correctedAudit[$id].Rows[0].NetIncome
    $modelWeightedNiP2 += $p * $correctedAudit[$id].Rows[1].NetIncome
}
$modelWeightedRevP1 += $probabilities['O6'] * $auditO6Revenue
$modelWeightedNiP1 += $probabilities['O6'] * $auditO6NetIncome
$modelWeightedEpsP1 = $modelWeightedNiP1 / $compareShares
$modelWeightedEpsP2 = $modelWeightedNiP2 / $compareShares

$o2RevP1 = $correctedAudit['O2'].Rows[0].Revenue
$o2RevP2 = $correctedAudit['O2'].Rows[1].Revenue
$o2NiP1 = $correctedAudit['O2'].Rows[0].NetIncome
$o2NiP2 = $correctedAudit['O2'].Rows[1].NetIncome
$o2EpsP1 = $o2NiP1 / $compareShares
$o2EpsP2 = $o2NiP2 / $compareShares

# Gap decomposition: both the model and the chosen consensus series are on a
# normalized/adjusted basis. Consensus EPS is converted to NI on the run's
# constant share count, so the quantified share-count basis difference is zero.
# Scale uses O2's modeled net margin; margin is the exact residual.
$gapP1 = $consNiP1 - $o2NiP1
$gapP2 = $consNiP2 - $o2NiP2
$basisP1 = C '0'; $basisP2 = C '0'
$scaleP1 = ($consRevP1 - $o2RevP1) * ($o2NiP1 / $o2RevP1)
$scaleP2 = ($consRevP2 - $o2RevP2) * ($o2NiP2 / $o2RevP2)
$marginP1 = $gapP1 - $basisP1 - $scaleP1
$marginP2 = $gapP2 - $basisP2 - $scaleP2

if (($basisP1 + $scaleP1 + $marginP1) -ne $gapP1) { throw 'P1 gap does not add' }
if (($basisP2 + $scaleP2 + $marginP2) -ne $gapP2) { throw 'P2 gap does not add' }

function Corrected-ValueAtRate([decimal]$NewRate) {
    $weighted = C '0'
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $result = $correctedAudit[$id]
        $pvExplicit = C '0'
        foreach ($row in $result.Rows) { $pvExplicit += $row.OwnerCash / (Cdf $NewRate $row.Period) }
        $terminalCash = if ($id -eq 'O3') { $o3TerminalOwnerCashMoatCap } else { $result.TerminalOwnerCash }
        $pvTerminal = ($terminalCash / ($NewRate - $compareGrowth)) / (Cdf $NewRate 10)
        $perShare = ($pvExplicit + $pvTerminal + $compareAssets) / $compareShares
        if ($perShare -lt 0) { $perShare = C '0' }
        $weighted += $probabilities[$id] * $perShare
    }
    return $weighted # O6 remains floored at zero.
}

function Corrected-OutcomeAtRate([string]$Id, [decimal]$NewRate) {
    $result = $correctedAudit[$Id]
    $pvExplicit = C '0'
    foreach ($row in $result.Rows) { $pvExplicit += $row.OwnerCash / (Cdf $NewRate $row.Period) }
    $terminalCash = if ($Id -eq 'O3') { $o3TerminalOwnerCashMoatCap } else { $result.TerminalOwnerCash }
    $pvTerminal = ($terminalCash / ($NewRate - $compareGrowth)) / (Cdf $NewRate 10)
    $perShare = ($pvExplicit + $pvTerminal + $compareAssets) / $compareShares
    if ($perShare -lt 0) { $perShare = C '0' }
    return $perShare
}

function Corrected-ValueAtTerminalMultiple([decimal]$Multiple) {
    $weighted = C '0'
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $result = $correctedAudit[$id]
        $pvExplicit = C '0'
        foreach ($row in $result.Rows) { $pvExplicit += $row.OwnerCash / (Cdf $compareRate $row.Period) }
        $terminalValue = $result.Rows[-1].OwnerCash * $Multiple
        $pvTerminal = $terminalValue / (Cdf $compareRate 10)
        $perShare = ($pvExplicit + $pvTerminal + $compareAssets) / $compareShares
        if ($perShare -lt 0) { $perShare = C '0' }
        $weighted += $probabilities[$id] * $perShare
    }
    return $weighted
}

function Corrected-OutcomeAtTerminalMultiple([string]$Id, [decimal]$Multiple) {
    $result = $correctedAudit[$Id]
    $pvExplicit = C '0'
    foreach ($row in $result.Rows) { $pvExplicit += $row.OwnerCash / (Cdf $compareRate $row.Period) }
    $terminalValue = $result.Rows[-1].OwnerCash * $Multiple
    $pvTerminal = $terminalValue / (Cdf $compareRate 10)
    $perShare = ($pvExplicit + $pvTerminal + $compareAssets) / $compareShares
    if ($perShare -lt 0) { $perShare = C '0' }
    return $perShare
}

$bridgeRate850 = Corrected-ValueAtRate (C '0.0850')
$bridgeRate823 = Corrected-ValueAtRate (C '0.0823')
$bridgeExit1787 = Corrected-ValueAtTerminalMultiple (C '17.87')

Write-Output "SELFTEST|result=$(F $selfTest)"
Write-Output "CONSENSUS_INPUT|q4_2028_revenue_derived=$(F $revQ428)|q4_2028_eps_derived=$(F $epsQ428)"
Write-Output "CONSENSUS|P1|revenue=$(F $consRevP1)|netIncome=$(F $consNiP1)|eps=$(F $consEpsP1)"
Write-Output "CONSENSUS|P2|revenue=$(F $consRevP2)|netIncome=$(F $consNiP2)|eps=$(F $consEpsP2)"
Write-Output "MODEL_WEIGHTED|P1|revenue=$(F $modelWeightedRevP1)|netIncome=$(F $modelWeightedNiP1)|eps=$(F $modelWeightedEpsP1)"
Write-Output "MODEL_WEIGHTED|P2|revenue=$(F $modelWeightedRevP2)|netIncome=$(F $modelWeightedNiP2)|eps=$(F $modelWeightedEpsP2)"
Write-Output "MODEL_O2|P1|revenue=$(F $o2RevP1)|netIncome=$(F $o2NiP1)|eps=$(F $o2EpsP1)|netMargin=$(F ($o2NiP1/$o2RevP1))"
Write-Output "MODEL_O2|P2|revenue=$(F $o2RevP2)|netIncome=$(F $o2NiP2)|eps=$(F $o2EpsP2)|netMargin=$(F ($o2NiP2/$o2RevP2))"
Write-Output "GAP|P1|gap=$(F $gapP1)|basis=$(F $basisP1)|scale=$(F $scaleP1)|margin=$(F $marginP1)"
Write-Output "GAP|P2|gap=$(F $gapP2)|basis=$(F $basisP2)|scale=$(F $scaleP2)|margin=$(F $marginP2)"
Write-Output "BRIDGE|starting=$(F $fullyCorrectedWeighted)|rate850=$(F $bridgeRate850)|effect850=$(F ($bridgeRate850-$fullyCorrectedWeighted))|rate823=$(F $bridgeRate823)|effect823=$(F ($bridgeRate823-$fullyCorrectedWeighted))|exit1787=$(F $bridgeExit1787)|effect1787=$(F ($bridgeExit1787-$fullyCorrectedWeighted))"
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $starting = if ($id -eq 'O3') { $o3FullyCorrectedPerShare } else { $correctedAudit[$id].PerShare }
    $rate850Value = Corrected-OutcomeAtRate $id (C '0.0850')
    $rate823Value = Corrected-OutcomeAtRate $id (C '0.0823')
    $exitValue = Corrected-OutcomeAtTerminalMultiple $id (C '17.87')
    Write-Output "BRIDGE_OUTCOME|$id|starting=$(F $starting)|rate850Effect=$(F ($rate850Value-$starting))|rate823Effect=$(F ($rate823Value-$starting))|exit1787Effect=$(F ($exitValue-$starting))"
}
Write-Output "BRIDGE_OUTCOME|O6|starting=0.000000|rate850Effect=0.000000|rate823Effect=0.000000|exit1787Effect=0.000000"
