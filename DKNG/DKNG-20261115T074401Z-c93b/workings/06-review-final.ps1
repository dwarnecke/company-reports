# Stage 06 (Review): independently recheck every refute/compare-changed O1-O4
# schedule, final weights, change log, and exact outcomes JSON. USD millions except per share.

$priorOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

function ReviewRound2([decimal]$value) {
    return [decimal]::Round($value, 2, [MidpointRounding]::AwayFromZero)
}

# Touched baseline/timing inputs, restated independently from the recorded sources.
$reviewActual9MRevenue = RD '4418.374'
$reviewFY2026RevenueMid = RD '6450'
$reviewFY2027RevenueMid = RD '7550'
$reviewFY2026RevenueHigh = RD '6550'
$reviewFY2027RevenueHigh = RD '7750'
$reviewFY2026RevenueLow = RD '6350'
$reviewFY2027RevenueLow = RD '7350'
$reviewHalfQuarter = RD '0.5'
$reviewNextYearDays = (RD '319')/(RD '365')
$reviewQ42026Revenue = $reviewFY2026RevenueMid - $reviewActual9MRevenue
$reviewQ4Share = $reviewQ42026Revenue / $reviewFY2026RevenueMid
$reviewP1Revenue = $reviewHalfQuarter*$reviewQ42026Revenue + $reviewFY2027RevenueMid*((RD '1')-$reviewHalfQuarter*$reviewQ4Share)
$reviewP1O3 = $reviewHalfQuarter*($reviewFY2026RevenueHigh-$reviewActual9MRevenue) + $reviewFY2027RevenueHigh*$reviewNextYearDays
$reviewP1O4 = $reviewHalfQuarter*($reviewFY2026RevenueLow-$reviewActual9MRevenue) + $reviewFY2027RevenueLow*$reviewNextYearDays

$reviewCosts = [decimal[]]@(
    (RD '0.0100'),(RD '0.0094444444444444444444444444'),
    (RD '0.0088888888888888888888888889'),(RD '0.0083333333333333333333333333'),
    (RD '0.0077777777777777777777777778'),(RD '0.0072222222222222222222222222'),
    (RD '0.0066666666666666666666666667'),(RD '0.0061111111111111111111111111'),
    (RD '0.0055555555555555555555555556'),(RD '0.0050')
)

function ReviewBuildAndValue($spec, [decimal]$periodOneRevenueOverride = -1) {
    # Rebuild the operating schedule from the registered drivers.
    $built = RefBuild $spec $reviewCosts $periodOneRevenueOverride
    $p10 = $built.Rows[9]

    # Independently rebuild the terminal cash receipt rather than use RefBuild's
    # returned terminal cash or valuation object.
    $terminalRevenue = $p10.Revenue*((RD '1')+$spec.G)
    $terminalExcludedCost = $terminalRevenue*$reviewCosts[9]
    $terminalPreSbc = $terminalRevenue*$spec.PreSbcMargin[9]-$terminalExcludedCost
    $terminalSbc = $terminalRevenue*$spec.Sbc[9]
    $terminalDA = $terminalRevenue*$spec.DA[9]
    $terminalEBIT = $terminalPreSbc-$terminalSbc-$terminalDA
    $terminalInterest = $p10.EndingDebt*$spec.Interest[9]
    $terminalPBT = $terminalEBIT-$terminalInterest
    $terminalTax = if ($terminalPBT -gt 0) { $terminalPBT*$refTaxRate } else { RD '0' }
    $terminalNI = $terminalPBT-$terminalTax
    $terminalPPE = $terminalRevenue*$spec.PPE[9]
    $terminalWCI = $terminalRevenue*$spec.WC[9]
    $terminalSoftware = $terminalRevenue*$spec.Software[9]
    $terminalNetInvestment = $spec.G*$p10.EndingIC
    $terminalOther = $terminalNetInvestment-($terminalPPE-$terminalDA+$terminalWCI+$terminalSoftware)
    $terminalNetBorrow = $refL*$terminalNetInvestment
    $terminalOwnerCash = $terminalNI+$terminalDA-$terminalPPE-$terminalWCI-$terminalSoftware-$terminalOther+$terminalNetBorrow

    # Independent repeated-decimal discounting.
    $factor = RD '1'
    $pvFlows = RD '0'
    foreach ($row in $built.Rows) {
        $factor *= ((RD '1')+$refR)
        $pvFlows += $row.OwnerCash/$factor
        if ([math]::Abs([double]($row.EndingIC-$row.OpeningIC-$row.NetInvestment)) -gt 0.000001) { throw "$($spec.ID) IC roll failed in review P$($row.Period)" }
        if ([math]::Abs([double]($row.EndingDebt-$row.OpeningDebt-$row.NetBorrow)) -gt 0.000001) { throw "$($spec.ID) debt roll failed in review P$($row.Period)" }
    }
    $terminalValue = $terminalOwnerCash/($refR-$spec.G)
    $pvTerminal = $terminalValue/$factor
    $equity = $pvFlows+$pvTerminal+$refExcessAssets
    $perShare = (RFloor $equity)/$refShares

    if ([math]::Abs([double]($perShare-$built.PerShare)) -gt 0.0000000001) { throw "$($spec.ID) independent valuation mismatch" }
    if ([math]::Abs([double]($terminalOwnerCash-$built.Terminal.OwnerCash)) -gt 0.0000000001) { throw "$($spec.ID) terminal cash mismatch" }

    return [pscustomobject]@{
        ID=$spec.ID; Built=$built; TerminalRevenue=$terminalRevenue;
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue;
        PVFlows=$pvFlows; PVTerminal=$pvTerminal; Equity=$equity; PerShare=$perShare
    }
}

$reviewO1 = ReviewBuildAndValue ($scenarioInputs | Where-Object ID -eq 'O1') $reviewP1Revenue
$reviewO2 = ReviewBuildAndValue ($scenarioInputs | Where-Object ID -eq 'O2') $reviewP1Revenue
$reviewO3 = ReviewBuildAndValue ($scenarioInputs | Where-Object ID -eq 'O3') $reviewP1O3
$reviewO4 = ReviewBuildAndValue ($scenarioInputs | Where-Object ID -eq 'O4') $reviewP1O4

$compareStatedO1 = RD '35.341556'
$compareStatedO2 = RD '26.497568'
$compareStatedWeighted = RD '32.624567'
if ([math]::Abs([double]($reviewO1.PerShare-$compareStatedO1)) -gt 0.000001) { throw 'O1 compare value does not reproduce to six decimals' }
if ([math]::Abs([double]($reviewO2.PerShare-$compareStatedO2)) -gt 0.000001) { throw 'O2 compare value does not reproduce to six decimals' }
$oldO3 = $corrected[2].Result.PerShare
$oldO4 = $corrected[3].Result.PerShare
$effectO3 = $reviewO3.PerShare-$oldO3
$effectO4 = $reviewO4.PerShare-$oldO4

$finalValues = [ordered]@{
    O1=$reviewO1.PerShare
    O2=$reviewO2.PerShare
    O3=$reviewO3.PerShare
    O4=$reviewO4.PerShare
    O5=RD '0'
    O6=RD '0'
}
$probabilities = [ordered]@{O1=RD '0.33';O2=RD '0.27';O3=RD '0.22';O4=RD '0.09';O5=RD '0.08';O6=RD '0.01'}
$probabilitySum = RD '0'
$weighted = RD '0'
foreach ($id in $probabilities.Keys) {
    $probabilitySum += $probabilities[$id]
    $weighted += $probabilities[$id]*$finalValues[$id]
}
if ([math]::Abs([double]($probabilitySum-(RD '1'))) -gt 0.000000001) { throw 'Probability sum failed' }
$oldExactWeighted = (RD '0.33')*$reviewO1.PerShare + (RD '0.27')*$reviewO2.PerShare + (RD '0.22')*$oldO3 + (RD '0.09')*$oldO4
$reviewWeightedEffect = $weighted-$oldExactWeighted
if ((ReviewRound2 $weighted) -ne (RD '32.62')) { throw 'Weighted final value no longer rounds to stated cents' }

# Check the compare change log from the six-decimal reported values.
$oldO1=RD '35.347981'; $oldO2=RD '26.504129'; $oldWeighted=RD '32.628459'
$effectO1=$compareStatedO1-$oldO1; $effectO2=$compareStatedO2-$oldO2; $effectWeighted=$compareStatedWeighted-$oldWeighted
if ($effectO1 -ne (RD '-0.006425')) { throw 'O1 change-log effect failed' }
if ($effectO2 -ne (RD '-0.006561')) { throw 'O2 change-log effect failed' }
if ($effectWeighted -ne (RD '-0.003892')) { throw 'Weighted change-log effect failed' }

$jsonText = @'
[
  {"name": "Hybrid Coexistence", "probability": 0.33, "fair_value": 35.34},
  {"name": "Core Retrenchment", "probability": 0.27, "fair_value": 26.50},
  {"name": "Exchange Breakout", "probability": 0.22, "fair_value": 59.61},
  {"name": "Competitive Squeeze", "probability": 0.09, "fair_value": 7.70},
  {"name": "Regulatory Collision", "probability": 0.08, "fair_value": 0.00},
  {"name": "Capital Restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$json = $jsonText | ConvertFrom-Json
if ($json.Count -ne 6) { throw 'JSON outcome count failed' }
$expectedNames=@('Hybrid Coexistence','Core Retrenchment','Exchange Breakout','Competitive Squeeze','Regulatory Collision','Capital Restructuring')
for ($i=0;$i-lt 6;$i++) {
    $propertyNames=@($json[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON schema failed at index $i" }
    if ($json[$i].name -ne $expectedNames[$i]) { throw "JSON name failed at index $i" }
    $id='O'+($i+1)
    if ([decimal]$json[$i].probability -ne $probabilities[$id]) { throw "JSON probability failed at index $i" }
    if ([decimal]$json[$i].fair_value -ne (ReviewRound2 $finalValues[$id])) { throw "JSON fair value failed at index $i" }
}

Write-Output 'REVIEW SELF-TESTS: decimal, balance rolls, independent discounting, terminal cash, probability, weighted value, change log and JSON all passed'
Write-Output ('TOUCHED BASELINE | 9M actual revenue {0}; FY2026 midpoint {1}; implied Q4 {2}; Q4 share {3}; FY2027 midpoint {4}; corrected P1 O1/O2 {5}; corrected P1 O3 {6}; corrected P1 O4 {7}' -f (RMoney $reviewActual9MRevenue),(RMoney $reviewFY2026RevenueMid),(RMoney $reviewQ42026Revenue),(RPercent $reviewQ4Share),(RMoney $reviewFY2027RevenueMid),(RMoney $reviewP1Revenue),(RMoney $reviewP1O3),(RMoney $reviewP1O4))
foreach ($result in @($reviewO1,$reviewO2,$reviewO3,$reviewO4)) {
    Write-Output ("$($result.ID) CHANGED SCHEDULE | End date | Revenue | NI | DA | PPE capex | WCI | Software | Other reinvestment | Net borrow | Owner cash | Ending debt | Ending IC")
    foreach($row in $result.Built.Rows) {
        $endDate=(Get-Date '2026-11-15').AddYears($row.Period).ToString('yyyy-MM-dd')
        Write-Output ('P{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12}' -f $row.Period,$endDate,(RMoney $row.Revenue),(RMoney $row.NI),(RMoney $row.DA),(RMoney $row.PPE),(RMoney $row.WCI),(RMoney $row.Software),(RMoney $row.Other),(RMoney $row.NetBorrow),(RMoney $row.OwnerCash),(RMoney $row.EndingDebt),(RMoney $row.EndingIC))
    }
    Write-Output ('{0} TERMINAL | revenue {1}; owner cash {2}; undiscounted TV {3}; PV explicit {4}; PV terminal {5}; excess assets {6}; equity {7}; per share {8}' -f $result.ID,(RMoney $result.TerminalRevenue),(RMoney $result.TerminalOwnerCash),(RMoney $result.TerminalValue),(RMoney $result.PVFlows),(RMoney $result.PVTerminal),(RMoney $refExcessAssets),(RMoney $result.Equity),(RMoney $result.PerShare))
}
Write-Output ('PROBABILITY SUM | {0}' -f (RMoney $probabilitySum))
Write-Output ('WEIGHTED VALUE | exact {0:F12}; to cent {1}; pre-review exact {2:F12}; review effect {3:F12}' -f $weighted,('{0:F2}' -f (ReviewRound2 $weighted)),$oldExactWeighted,$reviewWeightedEffect)
Write-Output ('CHANGE LOG | O1 {0}; O2 {1}; weighted {2}' -f (RMoney $effectO1),(RMoney $effectO2),(RMoney $effectWeighted))
Write-Output ('REVIEW FIXES | O3 {0:F12}; O4 {1:F12}; weighted {2:F12}' -f $effectO3,$effectO4,$reviewWeightedEffect)
Write-Output 'JSON VALIDATED:'
Write-Output $jsonText
