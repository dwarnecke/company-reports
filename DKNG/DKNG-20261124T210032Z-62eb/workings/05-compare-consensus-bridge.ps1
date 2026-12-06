# DraftKings compare-stage consensus rebasing and outside-method bridge
# Valuation date: 2026-11-24
# Units: USD millions except EPS and per-share values; rates are decimals.
# All valuation arithmetic is [decimal]. Discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------------------
# Inputs
# -------------------------------
[string]$RefuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'

# QDD Research consensus dated 2026-11-20. Its historical actual EPS matches
# reported GAAP EPS, but QDD does not publish a complete basis definition.
$ConsensusFY = [ordered]@{
    '2026' = [ordered]@{ Revenue=[decimal]'6457'; EPS=[decimal]'-0.83' }
    '2027' = [ordered]@{ Revenue=[decimal]'7545'; EPS=[decimal]'0.42' }
    '2028' = [ordered]@{ Revenue=[decimal]'8385'; EPS=[decimal]'1.17' }
}

# Exact valuation-period calendar weights.
[decimal]$P1DaysFY2026 = '37'
[decimal]$P1DaysFY2027 = '328'
[decimal]$P1DaysTotal = '365'
[decimal]$P2DaysFY2027 = '37'
[decimal]$P2DaysFY2028 = '329'
[decimal]$P2DaysTotal = '366'

# A.L. Capital Advisory pure-DCF base conventions, dated 2026-11-10.
# The direct-EPS cash-flow basis is not substituted into this run's DCF.
[decimal]$OutsideDiscountRate = '0.1386'
[decimal]$OutsideTerminalGrowth = '0.0250'
[int]$OutsideExplicitYears = 5
[decimal]$OutsideForwardEPS = '1.43'
[decimal]$OutsideStageGrowth = '0.0900'
[decimal]$OutsidePureDCF = '16.68'
[decimal]$OutsideTargetBlend = '24.49'
[decimal]$OutsideConsensusTarget = '27.09'
[decimal]$OutsideDCFWeight = '0.25'
[decimal]$OutsideTargetWeight = '0.75'

# Fundamentalytics automated DCF conventions, generated 2026-11-01.
[decimal]$FundamentalyticsRate = '0.0850'
[decimal]$FundamentalyticsGrowth = '0.0250'
[int]$FundamentalyticsYears = 5
[decimal]$FundamentalyticsDCF = '6.70'

function Get-Abs([decimal]$Value) { if ($Value -lt 0) { return -$Value }; return $Value }
function Get-Min([decimal]$A,[decimal]$B) { if ($A -lt $B) { return $A }; return $B }
function Get-Max([decimal]$A,[decimal]$B) { if ($A -gt $B) { return $A }; return $B }

# Small known calculation check before accepting any result.
[decimal]$KnownPV = [decimal]'100' / (1 + [decimal]'0.10')
if ((Get-Abs ($KnownPV - [decimal]'90.90909090909090909090909091')) -gt [decimal]'0.000000000000000000000001') {
    throw 'Known decimal PV check failed.'
}

# Load the independently restated, corrected Refute model while suppressing its report output.
. $RefuteScript | Out-Null

function Get-DateBlend {
    param(
        [Parameter(Mandatory)][decimal]$First,
        [Parameter(Mandatory)][decimal]$Second,
        [Parameter(Mandatory)][decimal]$FirstDays,
        [Parameter(Mandatory)][decimal]$SecondDays,
        [Parameter(Mandatory)][decimal]$TotalDays
    )
    return (($First * $FirstDays) + ($Second * $SecondDays)) / $TotalDays
}

# Rebase fiscal-year EPS to the run's constant gross-diluted share count first,
# then calendar-weight net income and revenue to the two valuation periods.
$ConsensusRebased = [ordered]@{}
foreach ($year in @('2026','2027','2028')) {
    $ConsensusFY[$year].NetIncome = [decimal]$ConsensusFY[$year].EPS * $Shares
}
$ConsensusRebased.P1 = [ordered]@{
    Revenue = Get-DateBlend $ConsensusFY['2026'].Revenue $ConsensusFY['2027'].Revenue $P1DaysFY2026 $P1DaysFY2027 $P1DaysTotal
    NetIncome = Get-DateBlend $ConsensusFY['2026'].NetIncome $ConsensusFY['2027'].NetIncome $P1DaysFY2026 $P1DaysFY2027 $P1DaysTotal
}
$ConsensusRebased.P2 = [ordered]@{
    Revenue = Get-DateBlend $ConsensusFY['2027'].Revenue $ConsensusFY['2028'].Revenue $P2DaysFY2027 $P2DaysFY2028 $P2DaysTotal
    NetIncome = Get-DateBlend $ConsensusFY['2027'].NetIncome $ConsensusFY['2028'].NetIncome $P2DaysFY2027 $P2DaysFY2028 $P2DaysTotal
}
$ConsensusRebased.P1.EPS = [decimal]$ConsensusRebased.P1.NetIncome / $Shares
$ConsensusRebased.P2.EPS = [decimal]$ConsensusRebased.P2.NetIncome / $Shares

# Model P1/P2: unconditional probability weighting assigns zero operations to E.
$ModelPeriods = [ordered]@{}
foreach ($period in @(1,2)) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNI = 0
    foreach ($id in @('A','B','C','D')) {
        $weightedRevenue += [decimal]$Probabilities[$id] * [decimal]$Corrected[$id].Rows[$period-1].Revenue
        $weightedNI += [decimal]$Probabilities[$id] * [decimal]$Corrected[$id].Rows[$period-1].NI
    }
    $aRow = $Corrected.A.Rows[$period-1]
    $ModelPeriods["P$period"] = [ordered]@{
        WeightedRevenue=$weightedRevenue
        WeightedNI=$weightedNI
        WeightedEPS=($weightedNI/$Shares)
        ConditionalRevenue=($weightedRevenue/([decimal]'1'-$Probabilities.E))
        ConditionalNI=($weightedNI/([decimal]'1'-$Probabilities.E))
        ConditionalEPS=(($weightedNI/([decimal]'1'-$Probabilities.E))/$Shares)
        ARevenue=[decimal]$aRow.Revenue
        ANI=[decimal]$aRow.NI
        AEPS=([decimal]$aRow.NI/$Shares)
    }
}

# NI gap identification. Scale is measurable at A's net margin. QDD does not
# disclose investment-income, tax-normalization or other basis components, so
# basis and margin cannot be separated; their combined residual is shown.
$Gaps = [ordered]@{}
foreach ($period in @('P1','P2')) {
    [decimal]$gap = [decimal]$ConsensusRebased[$period].NetIncome - [decimal]$ModelPeriods[$period].ANI
    [decimal]$aMargin = [decimal]$ModelPeriods[$period].ANI / [decimal]$ModelPeriods[$period].ARevenue
    [decimal]$scale = ([decimal]$ConsensusRebased[$period].Revenue - [decimal]$ModelPeriods[$period].ARevenue) * $aMargin
    [decimal]$basisPlusMargin = $gap - $scale
    $Gaps[$period] = [ordered]@{Gap=$gap;AMargin=$aMargin;Scale=$scale;BasisPlusMargin=$basisPlusMargin}
}

function Get-WeightedValue {
    param([Parameter(Mandatory)][decimal]$Rate)
    [decimal]$weighted = 0
    foreach ($id in @('A','B','C','D')) {
        $result = Invoke-Recomputation $id $Rate $true $false $true $true $true
        $weighted += [decimal]$Probabilities[$id] * [decimal]$result.PerShare
    }
    return $weighted
}

function Get-WeightedValueAtGrowth {
    param(
        [Parameter(Mandatory)][decimal]$Rate,
        [Parameter(Mandatory)][decimal]$Growth
    )
    [decimal]$savedGrowth = $script:LongTermGrowth
    $script:LongTermGrowth = $Growth
    try { return Get-WeightedValue $Rate }
    finally { $script:LongTermGrowth = $savedGrowth }
}

# Convention-only horizon bridge: retain this run's outcome drivers through P5,
# then terminalize at the P5 margin and outcome R. It is not the outside EPS DCF.
function Get-HorizonValue {
    param(
        [Parameter(Mandatory)][string]$ID,
        [Parameter(Mandatory)][decimal]$Rate,
        [Parameter(Mandatory)][decimal]$Growth,
        [Parameter(Mandatory)][int]$Years
    )
    [decimal]$savedGrowth = $script:LongTermGrowth
    $script:LongTermGrowth = $Growth
    try { $full = Invoke-Recomputation $ID $Rate $true $false $true $true $true }
    finally { $script:LongTermGrowth = $savedGrowth }

    [decimal]$pvExplicit = 0
    for ($i=0; $i -lt $Years; $i++) { $pvExplicit += [decimal]$full.Rows[$i].PV }
    $last = $full.Rows[$Years-1]
    [decimal]$df = 1
    for ($i=0; $i -lt $Years; $i++) { $df = $df / (1 + $Rate) }

    [decimal]$revenueNext = [decimal]$last.Revenue * (1 + $Growth)
    [decimal]$ebitNext = $revenueNext * [decimal]$Cases[$ID].Margin[$Years-1]
    [decimal]$nopatNext = $ebitNext * (1 - $TaxRate)
    [decimal]$interestNext = [decimal]$last.Debt * $RefinancingRate
    [decimal]$ebtNext = $ebitNext - $interestNext
    [decimal]$niNext = $ebtNext - ((Get-Max 0 $ebtNext) * $TaxRate)
    [decimal]$terminalR = [decimal]$Cases[$ID].R
    if ($ID -eq 'C') { $terminalR = $Rate }
    [decimal]$netInvestmentNext = ($Growth / $terminalR) * $nopatNext
    [decimal]$netBorrowingNext = $DebtShare * $netInvestmentNext
    [decimal]$ownerCFNext = $niNext - $netInvestmentNext + $netBorrowingNext
    [decimal]$terminal = $ownerCFNext / ($Rate - $Growth)

    # Preserve the Refute convention by adding finite NOL shields separately.
    [decimal]$oldNOL = [decimal]$last.OldNOL
    [decimal]$postNOL = [decimal]$last.PostNOL
    [decimal]$futureEBT = $ebtNext
    [decimal]$futureDF = $df
    [decimal]$pvNOL = 0
    for ($year=$Years+1; $year -le 250; $year++) {
        $futureDF = $futureDF / (1 + $Rate)
        if ($futureEBT -gt 0 -and (($oldNOL + $postNOL) -gt 0)) {
            [decimal]$fullTax = $futureEBT * $TaxRate
            [decimal]$afterOld = $futureEBT
            [decimal]$oldUsed = Get-Min $oldNOL $afterOld
            $oldNOL -= $oldUsed
            $afterOld -= $oldUsed
            [decimal]$postUsed = Get-Min $postNOL ($afterOld * [decimal]'0.80')
            $postNOL -= $postUsed
            [decimal]$actualTax = ($afterOld - $postUsed) * $TaxRate
            $pvNOL += ($fullTax - $actualTax) * $futureDF
        }
        if (($oldNOL + $postNOL) -le [decimal]'0.0000001') { break }
        $futureEBT *= (1 + $Growth)
    }
    [decimal]$equity = $pvExplicit + ($terminal * $df) + $pvNOL + $ExcessAssets
    return (Get-Max 0 $equity) / $Shares
}

function Get-WeightedHorizonValue {
    param(
        [Parameter(Mandatory)][decimal]$Rate,
        [Parameter(Mandatory)][decimal]$Growth,
        [Parameter(Mandatory)][int]$Years
    )
    [decimal]$weighted = 0
    foreach ($id in @('A','B','C','D')) {
        $weighted += [decimal]$Probabilities[$id] * (Get-HorizonValue $id $Rate $Growth $Years)
    }
    return $weighted
}

# Sequential convention bridge toward the outside pure-EPS method.
[decimal]$BridgeBase = $CorrectedWeighted
[decimal]$BridgeRate = Get-WeightedValueAtGrowth $OutsideDiscountRate $LongTermGrowth
[decimal]$BridgeGrowth = Get-WeightedValueAtGrowth $OutsideDiscountRate $OutsideTerminalGrowth
[decimal]$BridgeHorizon = Get-WeightedHorizonValue $OutsideDiscountRate $OutsideTerminalGrowth $OutsideExplicitYears
[decimal]$OutsideBlendCheck = ($OutsideDCFWeight * $OutsidePureDCF) + ($OutsideTargetWeight * $OutsideConsensusTarget)
if ((Get-Abs ($OutsideBlendCheck - $OutsideTargetBlend)) -gt [decimal]'0.01') { throw 'Outside target blend did not reproduce.' }

# Reproduce the disclosed direct-EPS DCF under both possible timing treatments.
function Get-DirectEPSDCF {
    param([Parameter(Mandatory)][bool]$GrowBeforeYearOne)
    [decimal]$eps = $OutsideForwardEPS
    [decimal]$df = 1
    [decimal]$pv = 0
    for ($year=1; $year -le $OutsideExplicitYears; $year++) {
        if ($GrowBeforeYearOne -or $year -gt 1) { $eps *= (1 + $OutsideStageGrowth) }
        $df = $df / (1 + $OutsideDiscountRate)
        $pv += $eps * $df
    }
    [decimal]$epsNext = $eps * (1 + $OutsideTerminalGrowth)
    [decimal]$terminal = $epsNext / ($OutsideDiscountRate - $OutsideTerminalGrowth)
    return $pv + ($terminal * $df)
}
[decimal]$OutsideDCFYearOneIsForward = Get-DirectEPSDCF $false
[decimal]$OutsideDCFForwardIsYearZero = Get-DirectEPSDCF $true

[decimal]$FundBridgeRate = Get-WeightedValueAtGrowth $FundamentalyticsRate $LongTermGrowth
[decimal]$FundBridgeGrowth = Get-WeightedValueAtGrowth $FundamentalyticsRate $FundamentalyticsGrowth
[decimal]$FundBridgeHorizon = Get-WeightedHorizonValue $FundamentalyticsRate $FundamentalyticsGrowth $FundamentalyticsYears

[decimal]$AEBITDA1 = [decimal]$Corrected.A.Rows[0].EBIT + [decimal]$Corrected.A.Rows[0].DA
[decimal]$AEBITDA2 = [decimal]$Corrected.A.Rows[1].EBIT + [decimal]$Corrected.A.Rows[1].DA
[decimal]$AIncrementalEBITDAMargin = ($AEBITDA2-$AEBITDA1) / ([decimal]$Corrected.A.Rows[1].Revenue-[decimal]$Corrected.A.Rows[0].Revenue)

# Integrity checks.
[decimal]$probabilityCheck = 0
foreach ($id in @('A','B','C','D','E')) { $probabilityCheck += [decimal]$Probabilities[$id] }
if ($probabilityCheck -ne 1) { throw "Probability sum failed: $probabilityCheck" }

"KNOWN_CHECK={0:N12}" -f $KnownPV
foreach ($year in @('2026','2027','2028')) {
    "CONSENSUS_FY {0}: revenue={1:N3}; EPS={2:N6}; rebasedNI={3:N6}" -f $year,$ConsensusFY[$year].Revenue,$ConsensusFY[$year].EPS,$ConsensusFY[$year].NetIncome
}
foreach ($period in @('P1','P2')) {
    $c = $ConsensusRebased[$period]
    $m = $ModelPeriods[$period]
    "CONSENSUS {0}: revenue={1:N3}; NI={2:N3}; EPS={3:N6}" -f $period,$c.Revenue,$c.NetIncome,$c.EPS
    "MODEL_PW {0}: revenue={1:N3}; NI={2:N3}; EPS={3:N6}; conditionalRevenue={4:N3}; conditionalNI={5:N3}; conditionalEPS={6:N6}" -f $period,$m.WeightedRevenue,$m.WeightedNI,$m.WeightedEPS,$m.ConditionalRevenue,$m.ConditionalNI,$m.ConditionalEPS
    "MODEL_A {0}: revenue={1:N3}; NI={2:N3}; EPS={3:N6}" -f $period,$m.ARevenue,$m.ANI,$m.AEPS
    "GAP {0}: consensusMinusA={1:N3}; A_margin={2:P6}; scale={3:N3}; basisPlusMargin={4:N3}" -f $period,$Gaps[$period].Gap,$Gaps[$period].AMargin,$Gaps[$period].Scale,$Gaps[$period].BasisPlusMargin
}
"BRIDGE base={0:N6}" -f $BridgeBase
"BRIDGE rateTo13.86={0:N6}; stepEffect={1:N6}" -f $BridgeRate,($BridgeRate-$BridgeBase)
"BRIDGE gTo2.50={0:N6}; stepEffect={1:N6}" -f $BridgeGrowth,($BridgeGrowth-$BridgeRate)
"BRIDGE horizonTo5={0:N6}; stepEffect={1:N6}" -f $BridgeHorizon,($BridgeHorizon-$BridgeGrowth)
"OUTSIDE pureDCF={0:N2}; blended={1:N2}; blendCheck={2:N6}" -f $OutsidePureDCF,$OutsideTargetBlend,$OutsideBlendCheck
"OUTSIDE_EPS_DCF forwardIsYear1={0:N6}; forwardIsYear0={1:N6}" -f $OutsideDCFYearOneIsForward,$OutsideDCFForwardIsYearZero
"OUTSIDE_EPS_BASIS stepEffectFromConventionBridge={0:N6}; targetBlendEffect={1:N6}" -f ($OutsideDCFForwardIsYearZero-$BridgeHorizon),($OutsideBlendCheck-$OutsidePureDCF)
"FUNDAMENTALYTICS rateTo8.50={0:N6}; stepEffect={1:N6}" -f $FundBridgeRate,($FundBridgeRate-$BridgeBase)
"FUNDAMENTALYTICS gTo2.50={0:N6}; stepEffect={1:N6}" -f $FundBridgeGrowth,($FundBridgeGrowth-$FundBridgeRate)
"FUNDAMENTALYTICS horizonTo5={0:N6}; stepEffect={1:N6}; outsideDCF={2:N2}" -f $FundBridgeHorizon,($FundBridgeHorizon-$FundBridgeGrowth),$FundamentalyticsDCF
"FUNDAMENTALYTICS cashFlowBasisResidual={0:N6}" -f ($FundamentalyticsDCF-$FundBridgeHorizon)
"MODEL_A P1_EBITDA={0:N3}; P2_EBITDA={1:N3}; incrementalEBITDAMargin={2:P6}" -f $AEBITDA1,$AEBITDA2,$AIncrementalEBITDAMargin
