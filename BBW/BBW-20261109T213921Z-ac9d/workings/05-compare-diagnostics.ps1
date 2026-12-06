# BBW compare-stage diagnostics
# Monetary amounts are USD millions except per-share figures.
# Outside forecasts and all calculation inputs are stated first.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function Sum-D([object[]]$Values) {
    [decimal]$sum = D '0'
    foreach ($value in $Values) { $sum += [decimal]$value }
    return $sum
}

# Known-value decimal test.
$decimalTest = (D '0.1') + (D '0.2')
if ($decimalTest -ne (D '0.3')) { throw 'Decimal arithmetic test failed.' }

# Import the refute-stage corrected schedules and constants.
. .\04-refute-recompute.ps1 | Out-Null

# Common conventions.
$taxRate = D '0.24'
$daysCurrentQ4Future = D '82'
$daysCurrentQ4 = D '91'
$daysNextQ4InP1 = D '10'
$exitMultiple = D '7'
$argusShares = D '12.1'
$kennondaleShares = D '13.8'

# QDD Research consensus, report dated November 4, 2026.
# Its 2027/2028 labels mean fiscal years ending January 2027/January 2028.
$qddFY26Revenue = D '509'
$qddFY26EPS = D '3.67'
$qddFY27Revenue = D '531'
$qddFY27EPS = D '3.76'
$qddFY26NIRebased = $qddFY26EPS * $shares
$qddFY27NIRebased = $qddFY27EPS * $shares

# Filed H1 fiscal 2026 actuals.
$actualH1FY26Revenue = D '240.561'
$actualH1FY26NI = D '27.059'
$actualH1FY26InterestIncome = D '0.686'

# Argus September 25, 2026 quarterly estimates, used only to allocate annual
# consensus to the run's November-to-November P1. They are not called consensus.
$argusFY26Q3Revenue = D '119.6'
$argusFY26Q4Revenue = D '151.8'
$argusFY26Q3Pretax = D '8.7'
$argusFY26Q4Pretax = D '17.3'
$argusFY26Interest = D '1.1'
$argusFY27RevenueQuarters = @((D '129.7'),(D '119.5'),(D '123.3'),(D '156.5'))
$argusFY27PretaxQuarters = @((D '13.6'),(D '13.1'),(D '13.8'),(D '21.0'))
$argusFY27Interest = D '0.8'

# Rebase QDD annual consensus. Current-year Q4 is the annual residual after
# actual H1 and Argus Q3 allocation; next-year quarters use Argus proportions.
$qddFY26Q4RevenueResidual = $qddFY26Revenue - $actualH1FY26Revenue - $argusFY26Q3Revenue
$argusFY26Q3NI = $argusFY26Q3Pretax * ((D '1') - $taxRate)
$qddFY26Q4NIResidual = $qddFY26NIRebased - $actualH1FY26NI - $argusFY26Q3NI
$argusFY27RevenueTotal = Sum-D $argusFY27RevenueQuarters
$argusFY27PretaxTotal = Sum-D $argusFY27PretaxQuarters
$nextFYRevenueFractionP1 = ($argusFY27RevenueQuarters[0] + $argusFY27RevenueQuarters[1] + $argusFY27RevenueQuarters[2] + ($argusFY27RevenueQuarters[3] * $daysNextQ4InP1 / $daysCurrentQ4)) / $argusFY27RevenueTotal
$nextFYNIFractionP1 = ($argusFY27PretaxQuarters[0] + $argusFY27PretaxQuarters[1] + $argusFY27PretaxQuarters[2] + ($argusFY27PretaxQuarters[3] * $daysNextQ4InP1 / $daysCurrentQ4)) / $argusFY27PretaxTotal
$consensusP1Revenue = ($qddFY26Q4RevenueResidual * $daysCurrentQ4Future / $daysCurrentQ4) + ($qddFY27Revenue * $nextFYRevenueFractionP1)
$consensusP1NI = ($qddFY26Q4NIResidual * $daysCurrentQ4Future / $daysCurrentQ4) + ($qddFY27NIRebased * $nextFYNIFractionP1)
$consensusP1EPS = $consensusP1NI / $shares

# Direct Argus P1 rebase, for a separately identified sell-side comparison.
$argusP1Revenue = ($argusFY26Q4Revenue * $daysCurrentQ4Future / $daysCurrentQ4) + $argusFY27RevenueQuarters[0] + $argusFY27RevenueQuarters[1] + $argusFY27RevenueQuarters[2] + ($argusFY27RevenueQuarters[3] * $daysNextQ4InP1 / $daysCurrentQ4)
$argusP1NI = (($argusFY26Q4Pretax * ((D '1') - $taxRate)) * $daysCurrentQ4Future / $daysCurrentQ4) + (($argusFY27PretaxQuarters[0] + $argusFY27PretaxQuarters[1] + $argusFY27PretaxQuarters[2]) * ((D '1') - $taxRate)) + (($argusFY27PretaxQuarters[3] * ((D '1') - $taxRate)) * $daysNextQ4InP1 / $daysCurrentQ4)
$argusP1EPS = $argusP1NI / $shares

# Model P1/P2 probability-weighted and highest-probability O2 values.
$modelWeighted = @{}
foreach ($periodIndex in 0,1) {
    [decimal]$weightedRevenue = D '0'
    [decimal]$weightedNI = D '0'
    foreach ($scenario in $fullyCorrected) {
        $weightedRevenue += $scenario.Probability * $scenario.Rows[$periodIndex].Revenue
        $weightedNI += $scenario.Probability * $scenario.Rows[$periodIndex].NetIncome
    }
    $modelWeighted[$periodIndex + 1] = [pscustomobject]@{
        Revenue=$weightedRevenue; NetIncome=$weightedNI; EPS=$weightedNI/$shares
    }
}
$o2 = $fullyCorrected | Where-Object ID -eq 'O2'
$o2P1 = $o2.Rows[0]
$o2P2 = $o2.Rows[1]

# P1 gap: consensus proxy minus O2. Share count is already rebased, so its basis
# component is zero. Interest income is the only quantifiable basis difference.
# Current-year H2 interest is the Argus annual estimate less filed H1 actual and
# is split evenly between Q3/Q4; fiscal 2027 interest is allocated evenly by day.
$currentFYQ4Interest = ($argusFY26Interest - $actualH1FY26InterestIncome) / (D '2')
$p1InterestPretax = ($currentFYQ4Interest * $daysCurrentQ4Future / $daysCurrentQ4) + ($argusFY27Interest * ((D '3') + ($daysNextQ4InP1 / $daysCurrentQ4)) / (D '4'))
$p1InterestAfterTax = $p1InterestPretax * ((D '1') - $taxRate)
$p1Gap = $consensusP1NI - $o2P1.NetIncome
$p1Scale = ($consensusP1Revenue - $o2P1.Revenue) * ($o2P1.NetIncome / $o2P1.Revenue)
$p1MarginRemainder = $p1Gap - $p1InterestAfterTax - $p1Scale

# Outside share-count conventions, holding each corrected outcome's equity value.
$argusShareBridge = @()
$kennondaleShareBridge = @()
foreach ($scenario in $fullyCorrected) {
    [decimal]$equity = if ($scenario.UnflooredEquity -lt 0) { D '0' } else { $scenario.UnflooredEquity }
    $argusShareBridge += [pscustomobject]@{ ID=$scenario.ID; Effect=($equity/$argusShares)-$scenario.PerShare; Probability=$scenario.Probability }
    $kennondaleShareBridge += [pscustomobject]@{ ID=$scenario.ID; Effect=($equity/$kennondaleShares)-$scenario.PerShare; Probability=$scenario.Probability }
}
$argusWeightedShareEffect = Sum-D @($argusShareBridge | ForEach-Object { $_.Effect * $_.Probability })
$kennondaleWeightedShareEffect = Sum-D @($kennondaleShareBridge | ForEach-Object { $_.Effect * $_.Probability })

# Kennondale diagnostic bridge. First change only the terminal convention to a
# 7x EBITDA exit at P10. Then change only the explicit horizon to P2 while retaining
# that 7x exit. Net debt and excess cash are zero under the run's conventions.
function Get-ExitMultipleValue([int]$ExitPeriod, [decimal]$ShareCount) {
    [decimal]$weighted = D '0'
    $scenarioValues = @()
    foreach ($scenario in $fullyCorrected) {
        [decimal]$pvFlows = D '0'
        for ($i=0; $i -lt $ExitPeriod; $i++) { $pvFlows += $scenario.Rows[$i].PV }
        [decimal]$df = D '1'
        for ($i=1; $i -le $ExitPeriod; $i++) { $df *= ((D '1') + $newRate) }
        [decimal]$exitValue = D '0'
        if ($scenario.ID -ne 'O5') {
            $row = $scenario.Rows[$ExitPeriod-1]
            $pretax = $row.NetIncome / ((D '1') - $taxRate)
            $ebitda = $pretax + $row.DA
            $exitValue = $exitMultiple * $ebitda
        }
        $equity = $pvFlows + ($exitValue / $df)
        if ($equity -lt 0) { $equity = D '0' }
        $perShare = $equity / $ShareCount
        $weighted += $scenario.Probability * $perShare
        $scenarioValues += [pscustomobject]@{ID=$scenario.ID; PerShare=$perShare; ExitValue=$exitValue; Equity=$equity}
    }
    return [pscustomobject]@{Weighted=$weighted; Scenarios=$scenarioValues}
}

$kennondaleP10 = Get-ExitMultipleValue 10 $shares
$kennondaleP2 = Get-ExitMultipleValue 2 $shares
$kennondaleP2OldShares = Get-ExitMultipleValue 2 $kennondaleShares

"DECIMAL TEST: 0.1 + 0.2 = $decimalTest"
"Corrected weighted value=$fullyCorrectedWeighted; shares=$shares; r=$newRate"
"QDD fiscal consensus: FY26 revenue=$qddFY26Revenue EPS=$qddFY26EPS rebased NI=$qddFY26NIRebased; FY27 revenue=$qddFY27Revenue EPS=$qddFY27EPS rebased NI=$qddFY27NIRebased"
"QDD rebase inputs: FY26 Q4 revenue residual=$qddFY26Q4RevenueResidual; FY26 Q4 NI residual=$qddFY26Q4NIResidual; FY27 revenue P1 fraction=$nextFYRevenueFractionP1; FY27 NI P1 fraction=$nextFYNIFractionP1"
"Consensus P1 proxy: revenue=$consensusP1Revenue; NI=$consensusP1NI; EPS=$consensusP1EPS"
"Argus P1 direct: revenue=$argusP1Revenue; NI=$argusP1NI; EPS=$argusP1EPS"
foreach ($p in 1,2) { "Weighted model P${p}: revenue=$($modelWeighted[$p].Revenue); NI=$($modelWeighted[$p].NetIncome); EPS=$($modelWeighted[$p].EPS)" }
"O2 P1: revenue=$($o2P1.Revenue); NI=$($o2P1.NetIncome); EPS=$($o2P1.NetIncome/$shares)"
"O2 P2: revenue=$($o2P2.Revenue); NI=$($o2P2.NetIncome); EPS=$($o2P2.NetIncome/$shares)"
"P1 O2 gap: total=$p1Gap; basis interest after tax=$p1InterestAfterTax; scale=$p1Scale; margin remainder=$p1MarginRemainder; check=$($p1InterestAfterTax+$p1Scale+$p1MarginRemainder)"
"Argus share-count weighted effect=$argusWeightedShareEffect"
foreach ($row in $argusShareBridge) { "Argus shares $($row.ID) effect=$($row.Effect)" }
"Kennondale old-share-only central weighted effect=$kennondaleWeightedShareEffect"
foreach ($row in $kennondaleShareBridge) { "Kennondale shares $($row.ID) effect=$($row.Effect)" }
"Kennondale bridge: central=$fullyCorrectedWeighted; 7x at P10=$($kennondaleP10.Weighted), step effect=$($kennondaleP10.Weighted-$fullyCorrectedWeighted); 7x at P2=$($kennondaleP2.Weighted), horizon step effect=$($kennondaleP2.Weighted-$kennondaleP10.Weighted); then 13.8 shares=$($kennondaleP2OldShares.Weighted), share step effect=$($kennondaleP2OldShares.Weighted-$kennondaleP2.Weighted)"
for ($i=0; $i -lt $fullyCorrected.Count; $i++) {
    "Kennondale $($fullyCorrected[$i].ID): central=$($fullyCorrected[$i].PerShare); 7x-P10=$($kennondaleP10.Scenarios[$i].PerShare); convention effect=$($kennondaleP10.Scenarios[$i].PerShare-$fullyCorrected[$i].PerShare); 7x-P2=$($kennondaleP2.Scenarios[$i].PerShare); horizon effect=$($kennondaleP2.Scenarios[$i].PerShare-$kennondaleP10.Scenarios[$i].PerShare); 7x-P2-old-shares=$($kennondaleP2OldShares.Scenarios[$i].PerShare); share effect=$($kennondaleP2OldShares.Scenarios[$i].PerShare-$kennondaleP2.Scenarios[$i].PerShare)"
}
