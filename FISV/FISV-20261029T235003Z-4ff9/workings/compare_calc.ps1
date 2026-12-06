$ErrorActionPreference = 'Stop'

# Load model/refute inputs and functions without displaying their reports.
$null = . .\refute_calc.ps1

function C([string]$s) { return [decimal]$s }
function CF2([decimal]$x) { return ('{0:N2}' -f $x) }
function CF3([decimal]$x) { return ('{0:N3}' -f $x) }
$CorrectedR=C '0.0925'

function Enterprise-Rebase {
    param(
        $Outcome,
        [decimal]$Rate,
        [decimal]$TerminalGrowth,
        [bool]$UseOutsideGrowth
    )
    $savedG=$Outcome.G
    if ($UseOutsideGrowth) {$Outcome.G=$TerminalGrowth}
    $schedule = Refute-Outcome $Outcome $Rate $true $true $false
    $Outcome.G=$savedG
    $factor=C '1'; $pvFlows=C '0'
    foreach ($row in $schedule.Rows) {
        $factor = $factor * ((C '1') + $Rate)
        if ($row.Revenue -eq 0) {
            $fcff=C '0'
        } else {
            $fcff=$row.OCF + $row.Interest*((C '1')-$row.TaxRate)
        }
        $pvFlows += $fcff/$factor
    }
    if ($Outcome.Event -gt 0) {
        $equity=$pvFlows-$Debt
    } else {
        $g=$schedule.TerminalG
        $terminalCommon=$schedule.Terminal*($Rate-$schedule.TerminalG)
        $terminalFCFF=$terminalCommon + (C '1492')*((C '1')-$Outcome.Tax[9])
        $terminal=$terminalFCFF/($Rate-$g)
        $equity=$pvFlows+($terminal/$factor)-$Debt
    }
    if ($equity -lt 0) {$equity=C '0'}
    return $equity/$Shares
}

Write-Output ('KNOWN_TEST|2+3=' + ((C '2') + (C '3')))

# The final refute-stage paths use the terminal RONIC cap only for O1. Preserve
# that cash-flow assumption while changing only the discount rate in the bridge.
$base = @{}
$weightedRefute = C '0'
$weightedBase = C '0'
$weightedRate = C '0'
$weightedG = C '0'
$weightedP1Revenue = C '0'
$weightedP2Revenue = C '0'
$weightedP1NI = C '0'
$weightedP2NI = C '0'
$weightedEnterpriseBaseRate=C '0'
$weightedEnterpriseOutsideRate=C '0'
$weightedEnterpriseOutsideGrowth=C '0'
$weightedFinanced=C '0'
$weightedTax=C '0'
$weightedJoint=C '0'
$weightedPrefade=C '0'

foreach ($o in $Outcomes) {
    $old = Refute-Outcome $o $R $true $true $false (C '0') $false $false $true
    $b = Refute-Outcome $o $CorrectedR $true $true $false (C '0') $false $false $true
    $base[$o.Id] = $b
    $oldPS = $old.Value / $Shares
    $basePS = $b.Value / $Shares
    $weightedRefute += $o.Probability * $oldPS
    $weightedBase += $o.Probability * $basePS
    $weightedP1Revenue += $o.Probability * $b.Rows[0].Revenue
    $weightedP2Revenue += $o.Probability * $b.Rows[1].Revenue
    $weightedP1NI += $o.Probability * $b.Rows[0].NI
    $weightedP2NI += $o.Probability * $b.Rows[1].NI

    $originalG = $o.G
    if ($o.Id -eq 'O1') { $o.G = $b.TerminalG }
    $rateCase = Refute-Outcome $o (C '0.085') $true $true $false
    $o.G = $originalG
    $ratePS = $rateCase.Value / $Shares
    $weightedRate += $o.Probability * $ratePS

    # Fundamentalytics specifies 2.5% terminal growth. Translate that convention
    # only for O1-O3, where modeled terminal reinvestment is positive. O4 has zero
    # P10 reinvestment and cannot fund 2.5% growth; O5 has no terminal value.
    if (($o.Id -eq 'O1') -or ($o.Id -eq 'O2') -or ($o.Id -eq 'O3')) {
        $originalG = $o.G
        $o.G = C '0.025'
        $gCase = Refute-Outcome $o $CorrectedR $true $true $false
        $o.G = $originalG
        $gPS = $gCase.Value / $Shares
    } else {
        $gPS = $basePS
    }
    $weightedG += $o.Probability * $gPS

    $originalG=$o.G
    if ($o.Id -eq 'O1') {$o.G=$b.TerminalG}
    $enterpriseBaseRate=Enterprise-Rebase $o $CorrectedR (C '0') $false
    $enterpriseOutsideRate=Enterprise-Rebase $o (C '0.085') (C '0') $false
    if (($o.Id -eq 'O1') -or ($o.Id -eq 'O2') -or ($o.Id -eq 'O3')) {
        $enterpriseOutsideGrowth=Enterprise-Rebase $o (C '0.085') (C '0.025') $true
    } else {
        $enterpriseOutsideGrowth=$enterpriseOutsideRate
    }
    $o.G=$originalG
    $weightedEnterpriseBaseRate += $o.Probability*$enterpriseBaseRate
    $weightedEnterpriseOutsideRate += $o.Probability*$enterpriseOutsideRate
    $weightedEnterpriseOutsideGrowth += $o.Probability*$enterpriseOutsideGrowth
    $financedCase=Refute-Outcome $o $CorrectedR $true $true $false (C '0.00853') $false $false $true
    $financedPS=$financedCase.Value/$Shares
    $weightedFinanced += $o.Probability*$financedPS
    $taxCase=Refute-Outcome $o $CorrectedR $true $true $false (C '0') $true $false $true
    $jointCase=Refute-Outcome $o $CorrectedR $true $true $false (C '0.00853') $true $false $true
    $prefadeCase=Refute-Outcome $o $CorrectedR $true $true $false (C '0') $false $true $true
    $taxPS=$taxCase.Value/$Shares; $jointPS=$jointCase.Value/$Shares; $prefadePS=$prefadeCase.Value/$Shares
    $weightedTax += $o.Probability*$taxPS
    $weightedJoint += $o.Probability*$jointPS
    $weightedPrefade += $o.Probability*$prefadePS

    Write-Output ('OUTCOME|' + $o.Id +
        '|refute=' + (CF2 $oldPS) +
        '|base=' + (CF2 $basePS) +
        '|rateCorrectionDelta=' + (CF2 ($basePS-$oldPS)) +
        '|rate8.5=' + (CF2 $ratePS) +
        '|rateDelta=' + (CF2 ($ratePS-$basePS)) +
        '|g2.5eligible=' + $(if (($o.Id -eq 'O1') -or ($o.Id -eq 'O2') -or ($o.Id -eq 'O3')) {'1'} else {'0'}) +
        '|g2.5=' + (CF2 $gPS) +
        '|gDelta=' + (CF2 ($gPS-$basePS)) +
        '|enterprise9.25=' + (CF2 $enterpriseBaseRate) +
        '|enterprise8.5=' + (CF2 $enterpriseOutsideRate) +
        '|enterprise8.5g2.5=' + (CF2 $enterpriseOutsideGrowth) +
        '|financed=' + (CF2 $financedPS) + '|financedDelta=' + (CF2 ($financedPS-$basePS)) +
        '|P1Revenue=' + (CF2 $b.Rows[0].Revenue) +
        '|P1NI=' + (CF2 $b.Rows[0].NI) +
        '|P2Revenue=' + (CF2 $b.Rows[1].Revenue) +
        '|P2NI=' + (CF2 $b.Rows[1].NI))
}

$modelP1EPS = $weightedP1NI / $Shares
$modelP2EPS = $weightedP2NI / $Shares

# Rebase calendar-year consensus to the run's twelve-month periods. P1 contains
# 64/365 of FY2026 and 301/365 of FY2027. P2 spans a leap year: 64/366 of FY2027
# and 302/366 of FY2028. Consensus "earnings" is treated as common GAAP net
# income; EPS is derived on the run's constant diluted share count.
$p1Days2026 = (New-TimeSpan -Start ([datetime]'2026-10-29') -End ([datetime]'2027-01-01')).Days
$p1Days2027 = (New-TimeSpan -Start ([datetime]'2027-01-01') -End ([datetime]'2027-10-29')).Days
$p2Days2027 = (New-TimeSpan -Start ([datetime]'2027-10-29') -End ([datetime]'2028-01-01')).Days
$p2Days2028 = (New-TimeSpan -Start ([datetime]'2028-01-01') -End ([datetime]'2028-10-29')).Days

$consRev26=C '19537'; $consRev27=C '20225'; $consRev28=C '20892'
$consNI26=C '2501'; $consNI27=C '2791'; $consNI28=C '3097'
$consP1Rev=($consRev26*(C "$p1Days2026") + $consRev27*(C "$p1Days2027")) / (C '365')
$consP1NI=($consNI26*(C "$p1Days2026") + $consNI27*(C "$p1Days2027")) / (C '365')
$consP2Rev=($consRev27*(C "$p2Days2027") + $consRev28*(C "$p2Days2028")) / (C '366')
$consP2NI=($consNI27*(C "$p2Days2027") + $consNI28*(C "$p2Days2028")) / (C '366')
$consP1EPS=$consP1NI/$Shares
$consP2EPS=$consP2NI/$Shares

Write-Output ('WEIGHTED|base=' + (CF2 $weightedBase) +
    '|refute=' + (CF2 $weightedRefute) + '|rateCorrectionDelta=' + (CF2 ($weightedBase-$weightedRefute)) +
    '|rate8.5=' + (CF2 $weightedRate) + '|rateDelta=' + (CF2 ($weightedRate-$weightedBase)) +
    '|g2.5partial=' + (CF2 $weightedG) + '|gDelta=' + (CF2 ($weightedG-$weightedBase)))
Write-Output ('ENTERPRISE_BRIDGE|base=' + (CF2 $weightedBase) +
    '|fcffDebt9.25=' + (CF2 $weightedEnterpriseBaseRate) + '|basisDelta=' + (CF2 ($weightedEnterpriseBaseRate-$weightedBase)) +
    '|fcffDebt8.5=' + (CF2 $weightedEnterpriseOutsideRate) + '|rateStepDelta=' + (CF2 ($weightedEnterpriseOutsideRate-$weightedEnterpriseBaseRate)) +
    '|fcffDebt8.5g2.5partial=' + (CF2 $weightedEnterpriseOutsideGrowth) + '|growthStepDelta=' + (CF2 ($weightedEnterpriseOutsideGrowth-$weightedEnterpriseOutsideRate)))
Write-Output ('DAYS|P1FY26=' + $p1Days2026 + '|P1FY27=' + $p1Days2027 + '|P2FY27=' + $p2Days2027 + '|P2FY28=' + $p2Days2028)
Write-Output ('P1|modelRevenue=' + (CF2 $weightedP1Revenue) + '|consRevenue=' + (CF2 $consP1Rev) + '|revenueDelta=' + (CF2 ($weightedP1Revenue-$consP1Rev)) + '|revenueDeltaPct=' + (CF3 (($weightedP1Revenue/$consP1Rev)-1)) + '|modelNI=' + (CF2 $weightedP1NI) + '|consNI=' + (CF2 $consP1NI) + '|NIDelta=' + (CF2 ($weightedP1NI-$consP1NI)) + '|modelEPS=' + (CF2 $modelP1EPS) + '|consEPS=' + (CF2 $consP1EPS))
Write-Output ('P2|modelRevenue=' + (CF2 $weightedP2Revenue) + '|consRevenue=' + (CF2 $consP2Rev) + '|revenueDelta=' + (CF2 ($weightedP2Revenue-$consP2Rev)) + '|revenueDeltaPct=' + (CF3 (($weightedP2Revenue/$consP2Rev)-1)) + '|modelNI=' + (CF2 $weightedP2NI) + '|consNI=' + (CF2 $consP2NI) + '|NIDelta=' + (CF2 ($weightedP2NI-$consP2NI)) + '|modelEPS=' + (CF2 $modelP2EPS) + '|consEPS=' + (CF2 $consP2EPS))
Write-Output ('PROBABILITY|' + (($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum))
Write-Output ('REFUTE_LIMITATION|financed=' + (CF2 $weightedFinanced) + '|financedDelta=' + (CF2 ($weightedFinanced-$weightedBase)) + '|tax=' + (CF2 $weightedTax) + '|taxDelta=' + (CF2 ($weightedTax-$weightedBase)) + '|joint=' + (CF2 $weightedJoint) + '|jointDelta=' + (CF2 ($weightedJoint-$weightedBase)) + '|prefade=' + (CF2 $weightedPrefade) + '|prefadeDelta=' + (CF2 ($weightedPrefade-$weightedBase)))

# Diagnostics for rejected outside claims.
$o1=$Outcomes | Where-Object {$_.Id -eq 'O1'}
$o1Capped=Refute-Outcome $o1 $CorrectedR $true $true $false (C '0') $false $false $true
$o1Uncapped=Refute-Outcome $o1 $CorrectedR $true $true $false
$moatRestore=($o1Uncapped.Value-$o1Capped.Value)/$Shares

# JANA's requested $1.25bn target is $750m above the filed $500m plan. This is
# only a mechanical no-growth diagnostic: 20% tax, full amount to profit, no
# implementation cost or revenue damage, first full receipt at P3 or P4.
$incrementalAfterTax=(C '750')*((C '1')-(C '0.20'))
$factor2=((C '1')+$CorrectedR)*((C '1')+$CorrectedR)
$factor3=$factor2*((C '1')+$CorrectedR)
$janaP3=($incrementalAfterTax/$CorrectedR)/$factor2/$Shares
$janaP4=($incrementalAfterTax/$CorrectedR)/$factor3/$Shares
$o4=$Outcomes | Where-Object {$_.Id -eq 'O4'}
$o4Solvent=Refute-Outcome $o4 $CorrectedR $true $true $true
$zero=C '0'
Write-Output ('OUTSIDE_DIAGNOSTICS|O1MoatRestore=' + (CF2 $moatRestore) + '|weightedMoatRestore=' + (CF2 ($moatRestore*(C '0.14'))) + '|JanaP3=' + (CF2 $janaP3) + '|JanaP4=' + (CF2 $janaP4) + '|O4SolventFloor=' + (CF2 ($o4Solvent.Value/$Shares)) + '|O4SolventDelta=' + (CF2 (($o4Solvent.Value-$base['O4'].Value)/$Shares)) + '|O4DistressDelta=' + (CF2 ($zero-($base['O4'].Value/$Shares))))
