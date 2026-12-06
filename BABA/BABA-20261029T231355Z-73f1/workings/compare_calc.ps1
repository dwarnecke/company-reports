$ErrorActionPreference = 'Stop'

# Reuse only the independently rebuilt Refute-stage cash-flow rows and scenario registry.
# Dot-sourcing prints the full audit, so suppress it here; all Compare outputs are emitted below.
$refuteNoise = . .\refute_calc.ps1

$ids = @('O1','O2','O3','O4','O5','O6')

function Revalue-AtRate([decimal]$rate) {
    $equity = @{}
    foreach ($id in @('O1','O2','O3','O4')) {
        $x = $audit[$id]
        $df = [decimal]1
        $pv = [decimal]0
        foreach ($row in $x.Rows) {
            $df = $df * ([decimal]1 + $rate)
            $pv = $pv + $row.OwnerCash / $df
        }
        $g = $x.Scenario.G
        $tv = $x.Rows[9].OwnerCash * ([decimal]1 + $g) / ($rate - $g)
        $eq = $pv + $tv / $df + $auditNetNonOperating
        if ($eq -lt 0) { $eq = [decimal]0 }
        $equity[$id] = $eq
    }

    # Event paths retain only the first two pre-event receipts; common recovery is zero.
    foreach ($pair in @(@('O5','O2'), @('O6','O3'))) {
        $eventId = $pair[0]
        $baseId = $pair[1]
        $df = [decimal]1
        $eq = [decimal]0
        for ($i = 0; $i -lt 2; $i++) {
            $df = $df * ([decimal]1 + $rate)
            $eq = $eq + $audit[$baseId].Rows[$i].OwnerCash / $df
        }
        if ($eq -lt 0) { $eq = [decimal]0 }
        $equity[$eventId] = $eq
    }

    $weightedEq = [decimal]0
    foreach ($id in $ids) { $weightedEq = $weightedEq + $prob[$id] * $equity[$id] }
    return [pscustomobject]@{
        Rate = $rate
        Equity = $equity
        WeightedEquity = $weightedEq
        RmbPerADS = $weightedEq / $auditShares
        UsdPerADS = $weightedEq / $auditShares / $auditFx
    }
}

function Revalue-AtTerminalGrowth([decimal]$terminalGrowth) {
    $equity = @{}
    foreach ($id in @('O1','O2','O3','O4')) {
        $x = $audit[$id]
        $df = [decimal]1
        $pv = [decimal]0
        foreach ($row in $x.Rows) {
            $df = $df * ([decimal]1 + $auditR)
            $pv = $pv + $row.OwnerCash / $df
        }
        $tv = $x.Rows[9].OwnerCash * ([decimal]1 + $terminalGrowth) / ($auditR - $terminalGrowth)
        $eq = $pv + $tv / $df + $auditNetNonOperating
        if ($eq -lt 0) { $eq = [decimal]0 }
        $equity[$id] = $eq
    }
    $equity.O5 = $auditO5.Equity
    $equity.O6 = $auditO6.Equity
    $weightedEq = [decimal]0
    foreach ($id in $ids) { $weightedEq = $weightedEq + $prob[$id] * $equity[$id] }
    return [pscustomobject]@{
        Growth = $terminalGrowth
        Equity = $equity
        WeightedEquity = $weightedEq
        RmbPerADS = $weightedEq / $auditShares
        UsdPerADS = $weightedEq / $auditShares / $auditFx
    }
}

# Refute-stage anchor from exact rebuilt values.
$baseWeightedEq = [decimal]0
foreach ($id in $ids) {
    $eq = if ($id -eq 'O5') { $auditO5.Equity } elseif ($id -eq 'O6') { $auditO6.Equity } else { $audit[$id].Equity }
    $baseWeightedEq = $baseWeightedEq + $prob[$id] * $eq
}
$baseRmb = $baseWeightedEq / $auditShares
$baseUsd = $baseRmb / $auditFx

# Current consensus is reported by Alibaba fiscal year (March).  Period 1 ending
# 2027-10-29 contains five months of FY27 and seven of FY28; Period 2 similarly
# contains five months of FY28 and seven of FY29.  Straight-line interpolation is
# a disclosed timing approximation, not an earnings-seasonality assertion.
$consensus = @{ FY27=[decimal]86518; FY28=[decimal]129827; FY29=[decimal]175959 }
$consensusRevenue = @{ FY27=[decimal]1120609; FY28=[decimal]1262088; FY29=[decimal]1442861 }
$cmbiGaap = @{ FY27=[decimal]77644; FY28=[decimal]130598; FY29=[decimal]176121 }
$consP1 = ([decimal]5*$consensus.FY27 + [decimal]7*$consensus.FY28) / [decimal]12
$consP2 = ([decimal]5*$consensus.FY28 + [decimal]7*$consensus.FY29) / [decimal]12
$consRevP1 = ([decimal]5*$consensusRevenue.FY27 + [decimal]7*$consensusRevenue.FY28) / [decimal]12
$consRevP2 = ([decimal]5*$consensusRevenue.FY28 + [decimal]7*$consensusRevenue.FY29) / [decimal]12
$cmbiP1 = ([decimal]5*$cmbiGaap.FY27 + [decimal]7*$cmbiGaap.FY28) / [decimal]12
$cmbiP2 = ([decimal]5*$cmbiGaap.FY28 + [decimal]7*$cmbiGaap.FY29) / [decimal]12

# Best available basis reconciliation: CMBI discloses operating profit, interest expense
# and tax by fiscal year.  Rebuild common income on the model's convention (no income
# from separately valued excess assets, interest expense retained, 1% minority claim).
# Consensus does not publish this bridge, so subtract the CMBI GAAP-to-model-basis gap
# from consensus as an explicitly labeled proxy—not a sourced consensus estimate.
$cmbiOperating = @{ FY27=[decimal]73280; FY28=[decimal]144428; FY29=[decimal]201814 }
$cmbiInterestExpense = @{ FY27=[decimal]10119; FY28=[decimal]11225; FY29=[decimal]12476 }
$cmbiPretax = @{ FY27=[decimal]92718; FY28=[decimal]163515; FY29=[decimal]223028 }
$cmbiTax = @{ FY27=[decimal]22252; FY28=[decimal]40879; FY29=[decimal]55757 }
$cmbiModelBasis = @{}
$consensusModelBasisProxy = @{}
foreach ($fy in @('FY27','FY28','FY29')) {
    $taxRate = $cmbiTax[$fy] / $cmbiPretax[$fy]
    $cmbiModelBasis[$fy] = ($cmbiOperating[$fy] - $cmbiInterestExpense[$fy]) * ([decimal]1 - $taxRate) * ([decimal]1 - $auditMinority)
    $consensusModelBasisProxy[$fy] = $consensus[$fy] - ($cmbiGaap[$fy] - $cmbiModelBasis[$fy])
}
$cmbiModelP1 = ([decimal]5*$cmbiModelBasis.FY27 + [decimal]7*$cmbiModelBasis.FY28) / [decimal]12
$cmbiModelP2 = ([decimal]5*$cmbiModelBasis.FY28 + [decimal]7*$cmbiModelBasis.FY29) / [decimal]12
$consModelP1 = ([decimal]5*$consensusModelBasisProxy.FY27 + [decimal]7*$consensusModelBasisProxy.FY28) / [decimal]12
$consModelP2 = ([decimal]5*$consensusModelBasisProxy.FY28 + [decimal]7*$consensusModelBasisProxy.FY29) / [decimal]12

# O5 follows O2 pre-event and O6 follows O3 pre-event for the first two periods.
$weightedP1Ni = $prob.O1*$audit.O1.Rows[0].CommonNI + $prob.O2*$audit.O2.Rows[0].CommonNI + $prob.O3*$audit.O3.Rows[0].CommonNI + $prob.O4*$audit.O4.Rows[0].CommonNI + $prob.O5*$audit.O2.Rows[0].CommonNI + $prob.O6*$audit.O3.Rows[0].CommonNI
$weightedP2Ni = $prob.O1*$audit.O1.Rows[1].CommonNI + $prob.O2*$audit.O2.Rows[1].CommonNI + $prob.O3*$audit.O3.Rows[1].CommonNI + $prob.O4*$audit.O4.Rows[1].CommonNI + $prob.O5*$audit.O2.Rows[1].CommonNI + $prob.O6*$audit.O3.Rows[1].CommonNI
$weightedP1Revenue = $prob.O1*$audit.O1.Rows[0].Revenue + $prob.O2*$audit.O2.Rows[0].Revenue + $prob.O3*$audit.O3.Rows[0].Revenue + $prob.O4*$audit.O4.Rows[0].Revenue + $prob.O5*$audit.O2.Rows[0].Revenue + $prob.O6*$audit.O3.Rows[0].Revenue
$weightedP2Revenue = $prob.O1*$audit.O1.Rows[1].Revenue + $prob.O2*$audit.O2.Rows[1].Revenue + $prob.O3*$audit.O3.Rows[1].Revenue + $prob.O4*$audit.O4.Rows[1].Revenue + $prob.O5*$audit.O2.Rows[1].Revenue + $prob.O6*$audit.O3.Rows[1].Revenue

$rate10 = Revalue-AtRate ([decimal]0.10)
$rate9 = Revalue-AtRate ([decimal]0.09)
$rate11 = Revalue-AtRate ([decimal]0.11)
$rate115 = Revalue-AtRate ([decimal]0.115)
$g25 = Revalue-AtTerminalGrowth ([decimal]0.025)
$g35 = Revalue-AtTerminalGrowth ([decimal]0.035)
$cmbiShares = [decimal]2380
$cmbiShareRmb = $baseWeightedEq / $cmbiShares
$cmbiShareUsd = $cmbiShareRmb / $auditFx
$mingyangShares = [decimal]2400
$mingyangShareUsd = $baseWeightedEq / $mingyangShares / $auditFx
# CMBI applies a 30% holding-company discount to strategic investments.  Apply that
# convention only to the model's RMB457,417m non-treasury investment candidates, not
# excess cash; event outcomes do not receive separately valued assets.
$investmentDiscountWeightedReduction = [decimal]457417 * [decimal]0.30 * ($prob.O1+$prob.O2+$prob.O3+$prob.O4)
$investmentDiscountUsd = -$investmentDiscountWeightedReduction / $auditShares / $auditFx

Write-Output ('TEST|decimal 7/4={0}' -f ([decimal]7/[decimal]4))
Write-Output ('BASE|weightedEquityRmbm={0:N6}|rmbADS={1:N6}|usdADS={2:N6}' -f $baseWeightedEq,$baseRmb,$baseUsd)
Write-Output ('PROBABILITY|sum={0:N12}' -f ($prob.O1+$prob.O2+$prob.O3+$prob.O4+$prob.O5+$prob.O6))
Write-Output ('EARNINGS|P1|modelNI={0:N6}|modelEPS={1:N6}|consNI={2:N6}|consEPS={3:N6}|gapNI={4:N6}|gapEPS={5:N6}|cmbiNI={6:N6}|cmbiEPS={7:N6}' -f $weightedP1Ni,($weightedP1Ni/$auditShares),$consP1,($consP1/$auditShares),($weightedP1Ni-$consP1),(($weightedP1Ni-$consP1)/$auditShares),$cmbiP1,($cmbiP1/$auditShares))
Write-Output ('EARNINGS|P2|modelNI={0:N6}|modelEPS={1:N6}|consNI={2:N6}|consEPS={3:N6}|gapNI={4:N6}|gapEPS={5:N6}|cmbiNI={6:N6}|cmbiEPS={7:N6}' -f $weightedP2Ni,($weightedP2Ni/$auditShares),$consP2,($consP2/$auditShares),($weightedP2Ni-$consP2),(($weightedP2Ni-$consP2)/$auditShares),$cmbiP2,($cmbiP2/$auditShares))
Write-Output ('MATCHED|P1|modelRev={0:N6}|consRev={1:N6}|modelNI={2:N6}|consProxyNI={3:N6}|modelEPS={4:N6}|consProxyEPS={5:N6}|cmbiModelNI={6:N6}' -f $weightedP1Revenue,$consRevP1,$weightedP1Ni,$consModelP1,($weightedP1Ni/$auditShares),($consModelP1/$auditShares),$cmbiModelP1)
Write-Output ('MATCHED|P2|modelRev={0:N6}|consRev={1:N6}|modelNI={2:N6}|consProxyNI={3:N6}|modelEPS={4:N6}|consProxyEPS={5:N6}|cmbiModelNI={6:N6}' -f $weightedP2Revenue,$consRevP2,$weightedP2Ni,$consModelP2,($weightedP2Ni/$auditShares),($consModelP2/$auditShares),$cmbiModelP2)
foreach ($fy in @('FY27','FY28','FY29')) { Write-Output ('NORMALIZE|{0}|cmbiGAAP={1:N6}|cmbiModelBasis={2:N6}|consGAAP={3:N6}|consProxy={4:N6}' -f $fy,$cmbiGaap[$fy],$cmbiModelBasis[$fy],$consensus[$fy],$consensusModelBasisProxy[$fy]) }
foreach ($id in @('O1','O2','O3','O4')) {
    Write-Output ('SCENARIO_EPS|{0}|P1NI={1:N6}|P1EPS={2:N6}|P2NI={3:N6}|P2EPS={4:N6}' -f $id,$audit[$id].Rows[0].CommonNI,($audit[$id].Rows[0].CommonNI/$auditShares),$audit[$id].Rows[1].CommonNI,($audit[$id].Rows[1].CommonNI/$auditShares))
}
Write-Output ('BRIDGE|rate10|usd={0:N6}|effect={1:N6}' -f $rate10.UsdPerADS,($rate10.UsdPerADS-$baseUsd))
Write-Output ('BRIDGE|rate9|usd={0:N6}|effect={1:N6}' -f $rate9.UsdPerADS,($rate9.UsdPerADS-$baseUsd))
Write-Output ('BRIDGE|rate11|usd={0:N6}|effect={1:N6}' -f $rate11.UsdPerADS,($rate11.UsdPerADS-$baseUsd))
Write-Output ('BRIDGE|rate11.5|usd={0:N6}|effect={1:N6}' -f $rate115.UsdPerADS,($rate115.UsdPerADS-$baseUsd))
Write-Output ('BRIDGE|g2.5|usd={0:N6}|effect={1:N6}' -f $g25.UsdPerADS,($g25.UsdPerADS-$baseUsd))
Write-Output ('BRIDGE|g3.5|usd={0:N6}|effect={1:N6}' -f $g35.UsdPerADS,($g35.UsdPerADS-$baseUsd))
Write-Output ('BRIDGE|shares2380|usd={0:N6}|effect={1:N6}' -f $cmbiShareUsd,($cmbiShareUsd-$baseUsd))
Write-Output ('BRIDGE|shares2400|usd={0:N6}|effect={1:N6}' -f $mingyangShareUsd,($mingyangShareUsd-$baseUsd))
Write-Output ('BRIDGE|investment30pct|usd={0:N6}|effect={1:N6}' -f ($baseUsd+$investmentDiscountUsd),$investmentDiscountUsd)
