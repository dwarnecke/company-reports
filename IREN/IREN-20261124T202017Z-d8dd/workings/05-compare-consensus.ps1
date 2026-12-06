# Compare-stage consensus rebasing, gap decomposition and method diagnostics.
# USD millions except shares and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Outside annual consensus inputs (Simply Wall St/S&P-derived aggregator, retrieved 2026-11-24).
[datetime]$Fy27Start = [datetime]'2026-07-01'
[datetime]$Fy28Start = [datetime]'2027-07-01'
[datetime]$Fy29Start = [datetime]'2028-07-01'
[datetime]$Fy30Start = [datetime]'2029-07-01'
[decimal]$Fy27Revenue = 2386
[decimal]$Fy27NetIncome = -913
[decimal]$Fy28Revenue = 7149
[decimal]$Fy28NetIncome = -500
[decimal]$Fy29Revenue = 14161
[decimal]$Fy29NetIncome = 997

# Run dates, share count and corrected model values.
[datetime]$ValuationDate = [datetime]'2026-11-24'
[datetime]$Period1End = [datetime]'2027-11-24'
[datetime]$Period2End = [datetime]'2028-11-24'
[decimal]$Shares = 464.564
[decimal]$ModeledWeightedValue = 11.100887
[decimal]$OutsideOrdinaryShares = 424.357

# Corrected model P1/P2 outcomes; O5 recovery has no operating forecast and is assigned zero.
$OutcomeProbability = [ordered]@{ O1=[decimal]0.25; O2=[decimal]0.40; O3=[decimal]0.20; O4=[decimal]0.10; O5=[decimal]0.05 }
$P1Revenue = [ordered]@{ O1=[decimal]4325; O2=[decimal]3525; O3=[decimal]3225; O4=[decimal]1825; O5=[decimal]0 }
$P1NetIncome = [ordered]@{ O1=[decimal]-303.820; O2=[decimal]-459.300; O3=[decimal]-732.510; O4=[decimal]-1106.720; O5=[decimal]0 }
$P2Revenue = [ordered]@{ O1=[decimal]7000; O2=[decimal]4400; O3=[decimal]4000; O4=[decimal]1500; O5=[decimal]0 }
$P2NetIncome = [ordered]@{ O1=[decimal]-364.697; O2=[decimal]-744.563; O3=[decimal]-1103.167; O4=[decimal]-1460.031; O5=[decimal]0 }

function Get-Days([datetime]$Start, [datetime]$End) {
    return [decimal](($End - $Start).Days)
}

function Get-Weighted($Values, $Probabilities) {
    [decimal]$result = 0
    foreach ($key in $Probabilities.Keys) { $result += [decimal]$Probabilities[$key] * [decimal]$Values[$key] }
    return $result
}

# Small known calculation.
[decimal]$Known = 100 / [decimal]1.10

[decimal]$Fy27Days = Get-Days $Fy27Start $Fy28Start
[decimal]$Fy28Days = Get-Days $Fy28Start $Fy29Start
[decimal]$Fy29Days = Get-Days $Fy29Start $Fy30Start
[decimal]$P1Fy27Days = Get-Days $ValuationDate $Fy28Start
[decimal]$P1Fy28Days = Get-Days $Fy28Start $Period1End
[decimal]$P2Fy28Days = Get-Days $Period1End $Fy29Start
[decimal]$P2Fy29Days = Get-Days $Fy29Start $Period2End

[decimal]$ConsensusP1Revenue = $Fy27Revenue * $P1Fy27Days / $Fy27Days + $Fy28Revenue * $P1Fy28Days / $Fy28Days
[decimal]$ConsensusP1NetIncome = $Fy27NetIncome * $P1Fy27Days / $Fy27Days + $Fy28NetIncome * $P1Fy28Days / $Fy28Days
[decimal]$ConsensusP2Revenue = $Fy28Revenue * $P2Fy28Days / $Fy28Days + $Fy29Revenue * $P2Fy29Days / $Fy29Days
[decimal]$ConsensusP2NetIncome = $Fy28NetIncome * $P2Fy28Days / $Fy28Days + $Fy29NetIncome * $P2Fy29Days / $Fy29Days
[decimal]$ConsensusP1Eps = $ConsensusP1NetIncome / $Shares
[decimal]$ConsensusP2Eps = $ConsensusP2NetIncome / $Shares

[decimal]$WeightedP1Revenue = Get-Weighted $P1Revenue $OutcomeProbability
[decimal]$WeightedP1NetIncome = Get-Weighted $P1NetIncome $OutcomeProbability
[decimal]$WeightedP2Revenue = Get-Weighted $P2Revenue $OutcomeProbability
[decimal]$WeightedP2NetIncome = Get-Weighted $P2NetIncome $OutcomeProbability
[decimal]$WeightedP1Eps = $WeightedP1NetIncome / $Shares
[decimal]$WeightedP2Eps = $WeightedP2NetIncome / $Shares
[decimal]$O2P1Eps = $P1NetIncome.O2 / $Shares
[decimal]$O2P2Eps = $P2NetIncome.O2 / $Shares

# Gap = re-based consensus NI less most-likely O2 NI. No basis item can be separately
# quantified from the aggregator; zero means none separately identified, not that it is economically zero.
[decimal]$P1Gap = $ConsensusP1NetIncome - $P1NetIncome.O2
[decimal]$P1BasisIdentified = 0
[decimal]$P1O2Margin = $P1NetIncome.O2 / $P1Revenue.O2
[decimal]$P1Scale = ($ConsensusP1Revenue - $P1Revenue.O2) * $P1O2Margin
[decimal]$P1MarginResidual = $P1Gap - $P1BasisIdentified - $P1Scale
[decimal]$P2Gap = $ConsensusP2NetIncome - $P2NetIncome.O2
[decimal]$P2BasisIdentified = 0
[decimal]$P2O2Margin = $P2NetIncome.O2 / $P2Revenue.O2
[decimal]$P2Scale = ($ConsensusP2Revenue - $P2Revenue.O2) * $P2O2Margin
[decimal]$P2MarginResidual = $P2Gap - $P2BasisIdentified - $P2Scale

# Method diagnostics only; these are not applied to the valuation.
[object]$RefuteBridge = & {
    $suppress = . "$PSScriptRoot\04-refute-recompute.ps1"
    [object]$o1 = $Cases | Where-Object Id -eq 'O1'
    [object]$noMoatCase = [pscustomobject]@{
        Id=$o1.Id; Name=$o1.Name; Probability=$o1.Probability; HasMoat=$false; TerminalR=$CorrectedR; PreFadeYear=$o1.PreFadeYear
        Ai=$o1.Ai; Mining=$o1.Mining; Margin=$o1.Margin; Capex=$o1.Capex; Da=$o1.Da; Other=$o1.Other
        NwcRatio=$o1.NwcRatio; InterestRate=$o1.InterestRate
    }
    [object]$noMoatResult = Get-IndependentValue -Case $noMoatCase -DiscountRate $CorrectedR -ExcessAssets $CorrectedExcessAssets
    [object]$correctedO1 = $Corrected | Where-Object Id -eq 'O1'
    [pscustomobject]@{ NoMoatValue=[decimal]$noMoatResult.Value; CorrectedO1Value=[decimal]$correctedO1.Value }
}
[decimal]$O1NoMoatValue = $RefuteBridge.NoMoatValue
[decimal]$O1CorrectedValue = $RefuteBridge.CorrectedO1Value
[decimal]$OutsideShareDenominatorValue = $ModeledWeightedValue * $Shares / $OutsideOrdinaryShares
[decimal]$OutsideShareDenominatorEffect = $OutsideShareDenominatorValue - $ModeledWeightedValue
[decimal]$NoMoatWeightedValue = $ModeledWeightedValue + [decimal]0.25 * ($O1NoMoatValue - $O1CorrectedValue)
[decimal]$NoMoatWeightedEffect = $NoMoatWeightedValue - $ModeledWeightedValue

Write-Output "Known=$Known; FY days=$Fy27Days/$Fy28Days/$Fy29Days; P1 split=$P1Fy27Days/$P1Fy28Days; P2 split=$P2Fy28Days/$P2Fy29Days"
Write-Output ("Consensus P1: revenue={0:N3}; NI={1:N3}; EPS={2:N6}" -f $ConsensusP1Revenue,$ConsensusP1NetIncome,$ConsensusP1Eps)
Write-Output ("Consensus P2: revenue={0:N3}; NI={1:N3}; EPS={2:N6}" -f $ConsensusP2Revenue,$ConsensusP2NetIncome,$ConsensusP2Eps)
Write-Output ("Weighted model P1: revenue={0:N3}; NI={1:N3}; EPS={2:N6}" -f $WeightedP1Revenue,$WeightedP1NetIncome,$WeightedP1Eps)
Write-Output ("Weighted model P2: revenue={0:N3}; NI={1:N3}; EPS={2:N6}" -f $WeightedP2Revenue,$WeightedP2NetIncome,$WeightedP2Eps)
Write-Output ("O2 P1: revenue={0:N3}; NI={1:N3}; EPS={2:N6}" -f $P1Revenue.O2,$P1NetIncome.O2,$O2P1Eps)
Write-Output ("O2 P2: revenue={0:N3}; NI={1:N3}; EPS={2:N6}" -f $P2Revenue.O2,$P2NetIncome.O2,$O2P2Eps)
Write-Output ("P1 gap={0:N3}; basis identified={1:N3}; scale={2:N3}; margin/residual={3:N3}; check={4:N3}" -f $P1Gap,$P1BasisIdentified,$P1Scale,$P1MarginResidual,($P1BasisIdentified+$P1Scale+$P1MarginResidual))
Write-Output ("P2 gap={0:N3}; basis identified={1:N3}; scale={2:N3}; margin/residual={3:N3}; check={4:N3}" -f $P2Gap,$P2BasisIdentified,$P2Scale,$P2MarginResidual,($P2BasisIdentified+$P2Scale+$P2MarginResidual))
Write-Output ("Share-denominator diagnostic: value={0:N6}; effect={1:N6}" -f $OutsideShareDenominatorValue,$OutsideShareDenominatorEffect)
Write-Output ("No-moat diagnostic: value={0:N6}; effect={1:N6}" -f $NoMoatWeightedValue,$NoMoatWeightedEffect)
