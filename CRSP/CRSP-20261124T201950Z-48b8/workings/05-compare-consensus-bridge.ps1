$ErrorActionPreference = 'Stop'

# Comparison-stage inputs. USD millions except rates, shares (millions), and per-share values.
$refuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'

# MarketScreener consensus. The Q4 2026 estimate is used for the valuation-date stub;
# the FY2027 and FY2028 estimates are used for the rest of periods 1 and 2.
$cmpQ42026 = @{ Revenue=[decimal]12.69; EBIT=[decimal]-134.4; EBT=[decimal]-115.7; NetIncome=[decimal]-111.4 }
$cmpFY2027 = @{ Revenue=[decimal]134.1; EBIT=[decimal]-414.6; EBT=[decimal]-376.8; NetIncome=[decimal]-354.5 }
$cmpFY2028 = @{ Revenue=[decimal]605.0; EBIT=[decimal]-243.8; EBT=[decimal]-95.74; NetIncome=[decimal]-148.8 }
[decimal]$cmpQ4Days = 92
[decimal]$cmp2026StubDays = 37
[decimal]$cmpFY2027Days = 365
[decimal]$cmpP1FY2027Days = 328
[decimal]$cmpP2FY2027Days = 37
[decimal]$cmpFY2028Days = 366
[decimal]$cmpP2FY2028Days = 329

# Simply Wall St's disclosed 2-stage FCFE valuation inputs (rounded as published).
[decimal]$cmpSwsRate = 0.0782
[decimal]$cmpSwsFirstStagePV = 2300.0
[decimal]$cmpSwsTerminalPV = 14700.0
[decimal]$cmpSwsEquityValue = 17000.0
[decimal]$cmpSwsPerShare = 175.06

# ValueInvesting.io's disclosed inputs. Its page labels the DCF output invalid.
[decimal]$cmpViWacc = 0.0658
[decimal]$cmpViShares = 96.45

function Blend-Stub(
    [decimal]$StubValue, [decimal]$StubDays, [decimal]$StubTotalDays,
    [decimal]$MainValue, [decimal]$MainDays, [decimal]$MainTotalDays
) {
    return ($StubValue * $StubDays / $StubTotalDays) + ($MainValue * $MainDays / $MainTotalDays)
}

function Weighted-PerShare([object[]]$Set) {
    [decimal]$value = 0
    for ($i=0; $i -lt $scenarios.Count; $i++) {
        $value += $scenarios[$i].Probability * $Set[$i].PerShare
    }
    return $value
}

function Weighted-Component([object[]]$Set, [string]$Field) {
    [decimal]$value = 0
    for ($i=0; $i -lt $scenarios.Count; $i++) {
        $value += $scenarios[$i].Probability * $Set[$i].$Field
    }
    return $value
}

function Weighted-Period([object[]]$Set, [int]$PeriodIndex, [string]$Field) {
    [decimal]$value = 0
    for ($i=0; $i -lt $scenarios.Count; $i++) {
        $value += $scenarios[$i].Probability * $Set[$i].Rows[$PeriodIndex].$Field
    }
    return $value
}

function Consensus-Period([int]$Period) {
    if ($Period -eq 1) {
        $stub=$cmpQ42026; [decimal]$stubDays=$cmp2026StubDays; [decimal]$stubTotal=$cmpQ4Days
        $main=$cmpFY2027; [decimal]$mainDays=$cmpP1FY2027Days; [decimal]$mainTotal=$cmpFY2027Days
    } elseif ($Period -eq 2) {
        $stub=$cmpFY2027; [decimal]$stubDays=$cmpP2FY2027Days; [decimal]$stubTotal=$cmpFY2027Days
        $main=$cmpFY2028; [decimal]$mainDays=$cmpP2FY2028Days; [decimal]$mainTotal=$cmpFY2028Days
    } else {
        throw 'Consensus period must be 1 or 2.'
    }
    return [pscustomobject]@{
        Revenue=Blend-Stub $stub.Revenue $stubDays $stubTotal $main.Revenue $mainDays $mainTotal
        EBIT=Blend-Stub $stub.EBIT $stubDays $stubTotal $main.EBIT $mainDays $mainTotal
        EBT=Blend-Stub $stub.EBT $stubDays $stubTotal $main.EBT $mainDays $mainTotal
        NetIncome=Blend-Stub $stub.NetIncome $stubDays $stubTotal $main.NetIncome $mainDays $mainTotal
    }
}

function Gap-Parts([object]$Consensus, [object]$ModelRow) {
    [decimal]$netIncomeGap = $Consensus.NetIncome - $ModelRow.NetIncome

    # Basis is the outside-minus-model difference in net non-operating income and tax effect.
    [decimal]$consensusNonOperating = $Consensus.EBT - $Consensus.EBIT
    [decimal]$modelNonOperating = -$ModelRow.Interest
    [decimal]$consensusTaxEffect = $Consensus.NetIncome - $Consensus.EBT
    [decimal]$modelTaxEffect = -$ModelRow.CashTax
    [decimal]$basis = ($consensusNonOperating - $modelNonOperating) +
        ($consensusTaxEffect - $modelTaxEffect)

    # CRSP records its CASGEVY share in collaboration expense, not reported revenue.
    # Add the model's CASGEVY economic-revenue gross-up to outside reported revenue solely
    # to put the revenue difference on the model's analytical economic-revenue basis.
    [decimal]$casgevyGrossUp = $ModelRow.Revenue - $ModelRow.ControlledRevenue
    [decimal]$alignedConsensusRevenue = $Consensus.Revenue + $casgevyGrossUp
    [decimal]$revenueDifference = $alignedConsensusRevenue - $ModelRow.Revenue
    [decimal]$modelNetMargin = $ModelRow.NetIncome / $ModelRow.Revenue
    [decimal]$scale = $revenueDifference * $modelNetMargin
    [decimal]$margin = $netIncomeGap - $basis - $scale

    return [pscustomobject]@{
        Gap=$netIncomeGap; Basis=$basis; Scale=$scale; Margin=$margin
        ConsensusNonOperating=$consensusNonOperating; ModelNonOperating=$modelNonOperating
        ConsensusTaxEffect=$consensusTaxEffect; ModelTaxEffect=$modelTaxEffect
        CasgevyGrossUp=$casgevyGrossUp; AlignedConsensusRevenue=$alignedConsensusRevenue
        RevenueDifference=$revenueDifference; ModelNetMargin=$modelNetMargin
        Check=$netIncomeGap-$basis-$scale-$margin
    }
}

[decimal]$decimalCheck = [decimal]0.1 + [decimal]0.2
if ($decimalCheck -ne [decimal]0.3) { throw 'Decimal arithmetic check failed.' }

# Reuse the independently checked refute-stage engine and corrected inputs.
$null = . $refuteScript

$cmpBase = RunSet 'TrancheCorrected' $true $r $true $false
$cmpSwsRateSet = RunSet 'TrancheCorrected' $true $cmpSwsRate $true $false
$cmpViRateSet = RunSet 'TrancheCorrected' $true $cmpViWacc $true $false

[decimal]$cmpBaseWeighted = Weighted-PerShare $cmpBase
[decimal]$cmpSwsRateWeighted = Weighted-PerShare $cmpSwsRateSet
[decimal]$cmpViRateWeighted = Weighted-PerShare $cmpViRateSet
[decimal]$cmpGoingProbability = 0
foreach ($s in $scenarios) { $cmpGoingProbability += $s.Probability }

$cmpConsensus1 = Consensus-Period 1
$cmpConsensus2 = Consensus-Period 2
$cmpCH = $cmpBase | Where-Object Id -eq 'CH'
$cmpGap1 = Gap-Parts $cmpConsensus1 $cmpCH.Rows[0]
$cmpGap2 = Gap-Parts $cmpConsensus2 $cmpCH.Rows[1]

[decimal]$cmpExpectedExplicitAtSwsRate = Weighted-Component $cmpSwsRateSet 'PVOwnerCashFlow'
[decimal]$cmpExpectedTerminalAtSwsRate = Weighted-Component $cmpSwsRateSet 'PVTerminal'
[decimal]$cmpExpectedExcessAssets = $cmpGoingProbability * $excessAssets
[decimal]$cmpSwsStep2 = ($cmpSwsFirstStagePV + $cmpExpectedTerminalAtSwsRate + $cmpExpectedExcessAssets) / $shares
[decimal]$cmpSwsStep3 = ($cmpSwsFirstStagePV + $cmpSwsTerminalPV + $cmpExpectedExcessAssets) / $shares
[decimal]$cmpSwsStep4 = $cmpSwsEquityValue / $shares
[decimal]$cmpSwsImpliedShares = $cmpSwsEquityValue / $cmpSwsPerShare
[decimal]$cmpSwsStep5 = $cmpSwsEquityValue / $cmpSwsImpliedShares
[decimal]$cmpViShareStep = $cmpViRateWeighted * $shares / $cmpViShares

Write-Output "Decimal check=$decimalCheck; model r=$r; shares=$shares; base weighted value=$cmpBaseWeighted"
Write-Output "Date weights: P1=$cmp2026StubDays/$cmpQ4Days Q4-2026 + $cmpP1FY2027Days/$cmpFY2027Days FY2027; P2=$cmpP2FY2027Days/$cmpFY2027Days FY2027 + $cmpP2FY2028Days/$cmpFY2028Days FY2028"
Write-Output ''
Write-Output 'CONSENSUS AND MODEL PERIOD COMPARISON'
for ($period=1; $period -le 2; $period++) {
    $idx=$period-1
    $consensus=if ($period -eq 1) { $cmpConsensus1 } else { $cmpConsensus2 }
    [decimal]$weightedRevenue=Weighted-Period $cmpBase $idx 'Revenue'
    [decimal]$weightedReportedRevenue=Weighted-Period $cmpBase $idx 'ControlledRevenue'
    [decimal]$weightedNI=Weighted-Period $cmpBase $idx 'NetIncome'
    $chRow=$cmpCH.Rows[$idx]
    Write-Output "P$period outside: revenue=$($consensus.Revenue); NI=$($consensus.NetIncome); EPS=$($consensus.NetIncome/$shares)"
    Write-Output "P$period weighted model (TF contributes zero): economic revenue=$weightedRevenue; reported-revenue proxy=$weightedReportedRevenue; NI=$weightedNI; EPS=$($weightedNI/$shares)"
    Write-Output "P$period CH: economic revenue=$($chRow.Revenue); reported-revenue proxy=$($chRow.ControlledRevenue); NI=$($chRow.NetIncome); EPS=$($chRow.NetIncome/$shares)"
}
Write-Output ''
Write-Output 'GAP DECOMPOSITION: outside consensus NI minus CH NI'
Write-Output "P1 gap=$($cmpGap1.Gap); basis=$($cmpGap1.Basis); scale=$($cmpGap1.Scale); margin=$($cmpGap1.Margin); check=$($cmpGap1.Check)"
Write-Output "P1 detail: consensus/model non-op=$($cmpGap1.ConsensusNonOperating)/$($cmpGap1.ModelNonOperating); consensus/model tax effect=$($cmpGap1.ConsensusTaxEffect)/$($cmpGap1.ModelTaxEffect); CASGEVY gross-up=$($cmpGap1.CasgevyGrossUp); aligned consensus revenue=$($cmpGap1.AlignedConsensusRevenue); revenue delta=$($cmpGap1.RevenueDifference); CH net margin=$($cmpGap1.ModelNetMargin)"
Write-Output "P2 gap=$($cmpGap2.Gap); basis=$($cmpGap2.Basis); scale=$($cmpGap2.Scale); margin=$($cmpGap2.Margin); check=$($cmpGap2.Check)"
Write-Output "P2 detail: consensus/model non-op=$($cmpGap2.ConsensusNonOperating)/$($cmpGap2.ModelNonOperating); consensus/model tax effect=$($cmpGap2.ConsensusTaxEffect)/$($cmpGap2.ModelTaxEffect); CASGEVY gross-up=$($cmpGap2.CasgevyGrossUp); aligned consensus revenue=$($cmpGap2.AlignedConsensusRevenue); revenue delta=$($cmpGap2.RevenueDifference); CH net margin=$($cmpGap2.ModelNetMargin)"
Write-Output ''
Write-Output 'SIMPLY WALL ST SEQUENTIAL BRIDGE'
Write-Output "Start: $cmpBaseWeighted"
Write-Output "Rate 9.32% -> 7.82%: value=$cmpSwsRateWeighted; effect=$($cmpSwsRateWeighted-$cmpBaseWeighted)"
Write-Output "Outside first-stage PV $cmpSwsFirstStagePV replaces probability-weighted model explicit PV ${cmpExpectedExplicitAtSwsRate}: value=$cmpSwsStep2; effect=$($cmpSwsStep2-$cmpSwsRateWeighted)"
Write-Output "Outside terminal PV $cmpSwsTerminalPV replaces probability-weighted model terminal PV ${cmpExpectedTerminalAtSwsRate}: value=$cmpSwsStep3; effect=$($cmpSwsStep3-$cmpSwsStep2)"
Write-Output "Remove separately added expected excess assets ${cmpExpectedExcessAssets}: value=$cmpSwsStep4; effect=$($cmpSwsStep4-$cmpSwsStep3)"
Write-Output "Shares $shares -> implied ${cmpSwsImpliedShares}: value=$cmpSwsStep5; effect=$($cmpSwsStep5-$cmpSwsStep4)"
Write-Output "Total bridge effect=$($cmpSwsStep5-$cmpBaseWeighted); effect sum check=$(($cmpSwsRateWeighted-$cmpBaseWeighted)+($cmpSwsStep2-$cmpSwsRateWeighted)+($cmpSwsStep3-$cmpSwsStep2)+($cmpSwsStep4-$cmpSwsStep3)+($cmpSwsStep5-$cmpSwsStep4))"
Write-Output ''
Write-Output 'VALUEINVESTING.IO PARTIAL BRIDGE'
Write-Output "WACC used as a diagnostic discount rate 9.32% -> 6.58%: value=$cmpViRateWeighted; effect=$($cmpViRateWeighted-$cmpBaseWeighted)"
Write-Output "Shares $shares -> $cmpViShares after rate change: value=$cmpViShareStep; effect=$($cmpViShareStep-$cmpViRateWeighted)"
Write-Output 'Its 5-year growth-exit cash flows, terminal multiple/growth, FCFF-to-equity adjustment, and invalid negative-value mechanics are not disclosed/recomputable.'
