$ErrorActionPreference = 'Stop'

# Inputs: valuation constants and the comparison-stage correction.
[decimal]$compareCheckLeft = 0.20
[decimal]$compareCheckRight = 0.30
[decimal]$compareCheckExpected = 0.50
[decimal]$managementQ1Low = 33000
[decimal]$managementQ1High = 37000
[decimal]$managementQ1MidAnnualized = (($managementQ1Low + $managementQ1High) / 2) * 4
[decimal]$periodOneTotal = 140000
[decimal]$periodOneSiO1 = 107000
[decimal]$periodOneSiO2 = 108500
[decimal]$periodOneSiO3 = 109500
[decimal]$consensusInterestBasis = 873 * 4 * (1 - 0.25)

if (($compareCheckLeft + $compareCheckRight) -ne $compareCheckExpected) {
    throw 'Known decimal check failed.'
}

# Reuse the independently audited forecast engine and its filed-history inputs.
. .\04-refute-audit.ps1 | Out-Null

# C1: SpaceX's official Q3 transcript guides Q1 2027 revenue to $33B-$37B.
# The midpoint annualized is $140B. Allocate the total across segments using
# each outcome's existing Space and Connectivity P1 assumptions; SI is the plug.
$spcxCases.O1.Segments.SI.Start = $periodOneSiO1
$spcxCases.O2.Segments.SI.Start = $periodOneSiO2
$spcxCases.O3.Segments.SI.Start = $periodOneSiO3
# O4 shares O2's segment object. O5 retains its demand-loss cause.

$compare = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $case = $spcxCases[$id]
    $compare[$id] = Invoke-Sensitivities $case $case.CorrectedR $correctedExcessAssets $false
}

$probabilities = [ordered]@{
    O1=[decimal]0.20; O2=[decimal]0.25; O3=[decimal]0.15
    O4=[decimal]0.25; O5=[decimal]0.10; O6=[decimal]0.05
}

function Get-WeightedPerShare([object]$set) {
    [decimal]$answer = 0
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $answer += $probabilities[$id] * $set[$id].Base.PerShare
    }
    return $answer
}

function Get-WeightedMetric([object]$set, [int]$rowIndex, [string]$metric) {
    [decimal]$answer = 0
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $answer += $probabilities[$id] * $set[$id].Base.Rows[$rowIndex].$metric
    }
    return $answer
}

[decimal]$weightedCompare = Get-WeightedPerShare $compare
[decimal]$refuteWeighted = 20.0189
[decimal]$c1Effect = $weightedCompare - $refuteWeighted

# Consensus inputs from MarketScreener's November 24, 2026 aggregation.
# Period 1 is Nov. 25, 2026-Nov. 24, 2027: 37/92 of Q4 2026,
# all Q1-Q3 2027, and 55/92 of Q4 2027. Period 2 is rolled similarly.
[decimal]$q4_26Revenue = 22732
[decimal]$q4_26NetIncome = 5029
[decimal]$q1_27Revenue = 33478
[decimal]$q2_27Revenue = 41251
[decimal]$q3_27Revenue = 50565
[decimal]$q4_27Revenue = 57869
[decimal]$q1_27NetIncome = 10918
[decimal]$q2_27NetIncome = 14126
[decimal]$q3_27NetIncome = 17976
[decimal]$q4_27NetIncome = 22828
[decimal]$q1_28Revenue = 55367
[decimal]$q2_28Revenue = 70609
[decimal]$q3_28Revenue = 84980
[decimal]$fy28Revenue = 335808
[decimal]$q4_28Revenue = $fy28Revenue - $q1_28Revenue - $q2_28Revenue - $q3_28Revenue
[decimal]$q1_28NetIncome = 22961
[decimal]$q2_28NetIncome = 31474
[decimal]$q3_28NetIncome = 43304
[decimal]$fy28NetIncome = 125272
[decimal]$q4_28NetIncome = $fy28NetIncome - $q1_28NetIncome - $q2_28NetIncome - $q3_28NetIncome

[decimal]$consensusP1Revenue = ($q4_26Revenue*37/92)+$q1_27Revenue+$q2_27Revenue+$q3_27Revenue+($q4_27Revenue*55/92)
[decimal]$consensusP1NetIncome = ($q4_26NetIncome*37/92)+$q1_27NetIncome+$q2_27NetIncome+$q3_27NetIncome+($q4_27NetIncome*55/92)
[decimal]$consensusP2Revenue = ($q4_27Revenue*37/92)+$q1_28Revenue+$q2_28Revenue+$q3_28Revenue+($q4_28Revenue*55/92)
[decimal]$consensusP2NetIncome = ($q4_27NetIncome*37/92)+$q1_28NetIncome+$q2_28NetIncome+$q3_28NetIncome+($q4_28NetIncome*55/92)

[decimal]$weightedP1Revenue = Get-WeightedMetric $compare 0 'Revenue'
[decimal]$weightedP1NetIncome = Get-WeightedMetric $compare 0 'NetIncome'
[decimal]$weightedP2Revenue = Get-WeightedMetric $compare 1 'Revenue'
[decimal]$weightedP2NetIncome = Get-WeightedMetric $compare 1 'NetIncome'
[decimal]$modalP1Revenue = $compare.O2.Base.Rows[0].Revenue
[decimal]$modalP1NetIncome = $compare.O2.Base.Rows[0].NetIncome
[decimal]$modalP2Revenue = $compare.O2.Base.Rows[1].Revenue
[decimal]$modalP2NetIncome = $compare.O2.Base.Rows[1].NetIncome

function Get-GapParts(
    [decimal]$consensusRevenue,
    [decimal]$consensusNetIncome,
    [decimal]$modelRevenue,
    [decimal]$modelNetIncome
) {
    [decimal]$gap = $consensusNetIncome - $modelNetIncome
    [decimal]$netMargin = $modelNetIncome / $modelRevenue
    [decimal]$scale = ($consensusRevenue - $modelRevenue) * $netMargin
    [decimal]$margin = $gap - $consensusInterestBasis - $scale
    return [pscustomobject]@{
        Gap=$gap; Basis=$consensusInterestBasis; Scale=$scale; Margin=$margin
    }
}

$gapP1 = Get-GapParts $consensusP1Revenue $consensusP1NetIncome $modalP1Revenue $modalP1NetIncome
$gapP2 = Get-GapParts $consensusP2Revenue $consensusP2NetIncome $modalP2Revenue $modalP2NetIncome

# Diagnostic bridge engine. It retains the corrected operating rows and changes
# only the named discount, terminal-growth, terminal-return, or share convention.
function Get-BridgeCaseValue(
    [object]$result,
    [decimal[]]$annualRates,
    [decimal]$terminalRate,
    [decimal]$terminalGrowth,
    [decimal]$terminalReturn,
    [decimal]$bridgeShares
) {
    [decimal]$denominator = 1
    [decimal]$pvExplicit = 0
    foreach ($i in 0..9) {
        $denominator *= (1 + $annualRates[$i])
        $pvExplicit += $result.Rows[$i].OwnerCashFlow / $denominator
    }
    $p10 = $result.Rows[9]
    [decimal]$p11Revenue = $p10.Revenue * (1 + $terminalGrowth)
    [decimal]$p11Oi = $p11Revenue * ($p10.OperatingIncome / $p10.Revenue)
    [decimal]$p11Nopat = $p11Oi * (1 - $taxRate)
    [decimal]$p11NetInvestment = ($terminalGrowth / $terminalReturn) * $p11Nopat
    [decimal]$p11Pretax = $p11Oi - ($p10.Debt * $interestRate)
    [decimal]$p11Tax = 0
    if ($p11Pretax -gt 0) { $p11Tax = $p11Pretax * $taxRate }
    [decimal]$p11NetIncome = $p11Pretax - $p11Tax
    [decimal]$p11Borrowing = $result.DebtShare * $p11NetInvestment
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($terminalRate - $terminalGrowth)
    [decimal]$equity = $pvExplicit + ($terminalValue / $denominator) + $correctedExcessAssets
    if ($equity -lt 0) { $equity = 0 }
    return $equity / $bridgeShares
}

function Get-WeightedBridge(
    [decimal[]]$annualRates,
    [decimal]$terminalRate,
    [decimal]$terminalGrowth,
    [hashtable]$returns,
    [decimal]$bridgeShares
) {
    [decimal]$answer = 0
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $answer += $probabilities[$id] * (Get-BridgeCaseValue $compare[$id].Base $annualRates $terminalRate $terminalGrowth $returns[$id] $bridgeShares)
    }
    return $answer
}

$baseRates = [decimal[]]@(0.0932,0.0932,0.0932,0.0932,0.0932,0.0932,0.0932,0.0932,0.0932,0.0932)
$morningstarRates = [decimal[]]@(0.0930,0.0930,0.0930,0.0930,0.0930,0.0930,0.0930,0.0930,0.0930,0.0930)
$damodaranRates = [decimal[]]@(0.0837,0.0835666667,0.0834333333,0.0833,0.0831666667,0.0830333333,0.0829,0.0827666667,0.0826333333,0.0825)
$baseReturns = @{
    O1=[decimal]0.0932; O2=[decimal]0.1038; O3=[decimal]0.1769
    O4=[decimal]0.0932; O5=[decimal]0.0932
}
$damodaranReturns = @{
    O1=[decimal]0.15; O2=[decimal]0.15; O3=[decimal]0.15
    O4=[decimal]0.15; O5=[decimal]0.15
}
[decimal]$morningstarRateBridge = Get-WeightedBridge $morningstarRates 0.0930 0.0400 $baseReturns $shares
[decimal]$damodaranDiscountBridge = Get-WeightedBridge $damodaranRates 0.0825 0.0400 $baseReturns $shares
[decimal]$damodaranGrowthBridge = Get-WeightedBridge $damodaranRates 0.0825 0.0456 $baseReturns $shares
[decimal]$damodaranReturnBridge = Get-WeightedBridge $damodaranRates 0.0825 0.0456 $damodaranReturns $shares
[decimal]$damodaranShareBridge = Get-WeightedBridge $damodaranRates 0.0825 0.0456 $damodaranReturns 13301.95

Write-Output ("Known decimal check: {0:N2} + {1:N2} = {2:N2}" -f $compareCheckLeft,$compareCheckRight,($compareCheckLeft+$compareCheckRight))
Write-Output ("Management Q1 midpoint annualized={0:N1}; selected P1 total={1:N1}" -f $managementQ1MidAnnualized,$periodOneTotal)
Write-Output ("Weighted value: refute={0:N4}; compare={1:N4}; C1 effect={2:+0.0000;-0.0000}" -f $refuteWeighted,$weightedCompare,$c1Effect)
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $x=$compare[$id]
    Write-Output ("{0}: value={1:N4}; P1 rev={2:N1}; P1 NI={3:N1}; P2 rev={4:N1}; P2 NI={5:N1}; sensitivities -100={6:N4}, +100={7:N4}, no debt={8:N4}, hold={9:N4}" -f $id,$x.Base.PerShare,$x.Base.Rows[0].Revenue,$x.Base.Rows[0].NetIncome,$x.Base.Rows[1].Revenue,$x.Base.Rows[1].NetIncome,$x.Minus100.PerShare,$x.Plus100.PerShare,$x.NoBorrowing.PerShare,$x.HoldPreFade.PerShare)
}
Write-Output ("Consensus P1: rev={0:N1}; NI={1:N1}; EPS={2:N4}" -f $consensusP1Revenue,$consensusP1NetIncome,($consensusP1NetIncome/$shares))
Write-Output ("Model PW P1: rev={0:N1}; NI={1:N1}; EPS={2:N4}; modal rev={3:N1}; modal NI={4:N1}; modal EPS={5:N4}" -f $weightedP1Revenue,$weightedP1NetIncome,($weightedP1NetIncome/$shares),$modalP1Revenue,$modalP1NetIncome,($modalP1NetIncome/$shares))
Write-Output ("P1 gap: total={0:N1}; basis={1:N1}; scale={2:N1}; margin={3:N1}; check={4:N1}" -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,($gapP1.Basis+$gapP1.Scale+$gapP1.Margin))
Write-Output ("Consensus P2: rev={0:N1}; NI={1:N1}; EPS={2:N4}" -f $consensusP2Revenue,$consensusP2NetIncome,($consensusP2NetIncome/$shares))
Write-Output ("Model PW P2: rev={0:N1}; NI={1:N1}; EPS={2:N4}; modal rev={3:N1}; modal NI={4:N1}; modal EPS={5:N4}" -f $weightedP2Revenue,$weightedP2NetIncome,($weightedP2NetIncome/$shares),$modalP2Revenue,$modalP2NetIncome,($modalP2NetIncome/$shares))
Write-Output ("P2 gap: total={0:N1}; basis={1:N1}; scale={2:N1}; margin={3:N1}; check={4:N1}" -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,($gapP2.Basis+$gapP2.Scale+$gapP2.Margin))
Write-Output ("Bridge Morningstar 9.30%: value={0:N4}; incremental={1:+0.0000;-0.0000}" -f $morningstarRateBridge,($morningstarRateBridge-$weightedCompare))
Write-Output ("Bridge Damodaran rate curve: value={0:N4}; incremental={1:+0.0000;-0.0000}" -f $damodaranDiscountBridge,($damodaranDiscountBridge-$weightedCompare))
Write-Output ("Bridge Damodaran g=4.56%: value={0:N4}; incremental={1:+0.0000;-0.0000}" -f $damodaranGrowthBridge,($damodaranGrowthBridge-$damodaranDiscountBridge))
Write-Output ("Bridge Damodaran R=15%: value={0:N4}; incremental={1:+0.0000;-0.0000}" -f $damodaranReturnBridge,($damodaranReturnBridge-$damodaranGrowthBridge))
Write-Output ("Bridge Damodaran shares=13,301.95: value={0:N4}; incremental={1:+0.0000;-0.0000}" -f $damodaranShareBridge,($damodaranShareBridge-$damodaranReturnBridge))
