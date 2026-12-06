Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NVIDIA Stage 05 comparison calculations.
# Monetary inputs are USD millions and shares are millions unless stated.
# The audited Stage 04 model engine is reused; its console output is suppressed.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

# Outside consensus inputs, MarketScreener/S&P Global snapshot, 2026-11-12.
$ConsensusAnnual = @{
    FY27 = [pscustomobject]@{Revenue=[decimal]411506; EBIT=[decimal]269151; InterestPaid=[decimal]-813; EBT=[decimal]286180; NetIncome=[decimal]243277}
    FY28 = [pscustomobject]@{Revenue=[decimal]691284; EBIT=[decimal]457753; InterestPaid=[decimal]-290; EBT=[decimal]447366; NetIncome=[decimal]379957}
    FY29 = [pscustomobject]@{Revenue=[decimal]906430; EBIT=[decimal]607690; InterestPaid=[decimal]-564.8; EBT=[decimal]568402; NetIncome=[decimal]489141}
}

# Direct quarterly revenue consensus where available.
[decimal]$Q4FY27Revenue = 124609
$FY28QuarterRevenue = @([decimal]142947,[decimal]162714,[decimal]183547,[decimal]207771)
$FY29KnownQuarterRevenue = @([decimal]208037,[decimal]218787)

# MarketScreener did not publish Q3/Q4 FY29 in the accessible table. Allocate
# the annual residual equally to Q3 and Q4 solely for valuation-date rebasing.
[decimal]$FY29Residual = $ConsensusAnnual.FY29.Revenue - $FY29KnownQuarterRevenue[0] - $FY29KnownQuarterRevenue[1]
[decimal]$Q3FY29Revenue = $FY29Residual / 2
[decimal]$Q4FY29Revenue = $FY29Residual / 2

function Annual-Metrics([object]$A) {
    [decimal]$netMargin = $A.NetIncome / $A.Revenue
    [decimal]$taxRate = 1 - $A.NetIncome / $A.EBT
    [decimal]$operatingAfterTax = ($A.EBIT + $A.InterestPaid) * (1-$taxRate)
    [decimal]$basis = $A.NetIncome - $operatingAfterTax
    [pscustomobject]@{NetMargin=$netMargin;TaxRate=$taxRate;Basis=$basis;BasisMargin=$basis/$A.Revenue}
}
$FY27M = Annual-Metrics $ConsensusAnnual.FY27
$FY28M = Annual-Metrics $ConsensusAnnual.FY28
$FY29M = Annual-Metrics $ConsensusAnnual.FY29

function Period-Component([decimal]$Revenue,[decimal]$Weight,[object]$Metrics) {
    [pscustomobject]@{
        Revenue=$Revenue*$Weight
        NetIncome=$Revenue*$Weight*$Metrics.NetMargin
        Basis=$Revenue*$Weight*$Metrics.BasisMargin
    }
}

$P1Components = @(
    (Period-Component $Q4FY27Revenue ([decimal]80/[decimal]98) $FY27M),
    (Period-Component $FY28QuarterRevenue[0] 1 $FY28M),
    (Period-Component $FY28QuarterRevenue[1] 1 $FY28M),
    (Period-Component $FY28QuarterRevenue[2] 1 $FY28M),
    (Period-Component $FY28QuarterRevenue[3] ([decimal]12/[decimal]91) $FY28M)
)
$P2Components = @(
    (Period-Component $FY28QuarterRevenue[3] ([decimal]79/[decimal]91) $FY28M),
    (Period-Component $FY29KnownQuarterRevenue[0] 1 $FY29M),
    (Period-Component $FY29KnownQuarterRevenue[1] 1 $FY29M),
    (Period-Component $Q3FY29Revenue 1 $FY29M),
    (Period-Component $Q4FY29Revenue ([decimal]12/[decimal]91) $FY29M)
)

function Sum-Period([object[]]$Components) {
    [decimal]$revenue=0;[decimal]$ni=0;[decimal]$basis=0
    foreach($x in $Components){$revenue+=$x.Revenue;$ni+=$x.NetIncome;$basis+=$x.Basis}
    [pscustomobject]@{Revenue=$revenue;NetIncome=$ni;Basis=$basis;EPS=$ni/$Shares}
}
$ConsensusP1=Sum-Period $P1Components
$ConsensusP2=Sum-Period $P2Components

# Corrected probability-weighted model and highest-probability O2 series.
[decimal]$ModelWeightedValue=0
[decimal]$ModelP1Revenue=0;[decimal]$ModelP1NI=0;[decimal]$ModelP2Revenue=0;[decimal]$ModelP2NI=0
$ModelResults=@{}
foreach($s in $Scenarios){
    $d=Dcf $s $true
    $ModelResults[$s.Id]=$d
    $ModelWeightedValue += $s.P*$d.Value
    $ModelP1Revenue += $s.P*$d.Rows[0].Revenue
    $ModelP1NI += $s.P*$d.Rows[0].NI
    $ModelP2Revenue += $s.P*$d.Rows[1].Revenue
    $ModelP2NI += $s.P*$d.Rows[1].NI
}
$O2=$ModelResults.O2

function Gap-Parts([object]$Consensus,[decimal]$OutcomeRevenue,[decimal]$OutcomeNI) {
    [decimal]$gap=$Consensus.NetIncome-$OutcomeNI
    [decimal]$outcomeMargin=$OutcomeNI/$OutcomeRevenue
    [decimal]$scale=($Consensus.Revenue-$OutcomeRevenue)*$outcomeMargin
    [decimal]$margin=$gap-$Consensus.Basis-$scale
    if(($Consensus.Basis+$scale+$margin) -ne $gap){throw 'Gap does not add.'}
    [pscustomobject]@{Gap=$gap;Basis=$Consensus.Basis;Scale=$scale;Margin=$margin}
}
$GapP1=Gap-Parts $ConsensusP1 $O2.Rows[0].Revenue $O2.Rows[0].NI
$GapP2=Gap-Parts $ConsensusP2 $O2.Rows[1].Revenue $O2.Rows[1].NI

# Morningstar bridge diagnostics: each changes one convention from the corrected
# probability-weighted model while retaining the model's operating drivers.
[decimal]$OriginalR=$R
$R=[decimal]0.098
[decimal]$WeightedAtMorningstarRate=0
foreach($s in $Scenarios){$WeightedAtMorningstarRate += $s.P*(Dcf $s $true).Value}
$R=$OriginalR
[decimal]$MorningstarRoundedShares=24000
[decimal]$WeightedAtMorningstarRoundedShares=$ModelWeightedValue*$Shares/$MorningstarRoundedShares
[decimal]$MorningstarFairValue=310
[decimal]$MorningstarFirmValue=7190323
[decimal]$MorningstarCash=62556
[decimal]$MorningstarDebt=8468
[decimal]$MorningstarOtherAdjustments=5000
[decimal]$MorningstarReportedEquity=7029411
[decimal]$MorningstarTiedEquity=$MorningstarFirmValue+$MorningstarCash-$MorningstarDebt+$MorningstarOtherAdjustments
[decimal]$MorningstarImpliedShares=$MorningstarReportedEquity/$MorningstarFairValue

Write-Output ("ANNUAL|FY27|margin={0}|tax={1}|basis={2}" -f $FY27M.NetMargin,$FY27M.TaxRate,$FY27M.Basis)
Write-Output ("ANNUAL|FY28|margin={0}|tax={1}|basis={2}" -f $FY28M.NetMargin,$FY28M.TaxRate,$FY28M.Basis)
Write-Output ("ANNUAL|FY29|margin={0}|tax={1}|basis={2}|q3q4Allocation={3}" -f $FY29M.NetMargin,$FY29M.TaxRate,$FY29M.Basis,$Q3FY29Revenue)
Write-Output ("CONSENSUS|P1|revenue={0}|netIncome={1}|eps={2}|basis={3}" -f $ConsensusP1.Revenue,$ConsensusP1.NetIncome,$ConsensusP1.EPS,$ConsensusP1.Basis)
Write-Output ("CONSENSUS|P2|revenue={0}|netIncome={1}|eps={2}|basis={3}" -f $ConsensusP2.Revenue,$ConsensusP2.NetIncome,$ConsensusP2.EPS,$ConsensusP2.Basis)
Write-Output ("MODEL|P1|weightedRevenue={0}|weightedNI={1}|weightedEPS={2}|O2Revenue={3}|O2NI={4}|O2EPS={5}" -f $ModelP1Revenue,$ModelP1NI,($ModelP1NI/$Shares),$O2.Rows[0].Revenue,$O2.Rows[0].NI,($O2.Rows[0].NI/$Shares))
Write-Output ("MODEL|P2|weightedRevenue={0}|weightedNI={1}|weightedEPS={2}|O2Revenue={3}|O2NI={4}|O2EPS={5}" -f $ModelP2Revenue,$ModelP2NI,($ModelP2NI/$Shares),$O2.Rows[1].Revenue,$O2.Rows[1].NI,($O2.Rows[1].NI/$Shares))
Write-Output ("GAP|P1|gap={0}|basis={1}|scale={2}|margin={3}|check={4}" -f $GapP1.Gap,$GapP1.Basis,$GapP1.Scale,$GapP1.Margin,($GapP1.Basis+$GapP1.Scale+$GapP1.Margin))
Write-Output ("GAP|P2|gap={0}|basis={1}|scale={2}|margin={3}|check={4}" -f $GapP2.Gap,$GapP2.Basis,$GapP2.Scale,$GapP2.Margin,($GapP2.Basis+$GapP2.Scale+$GapP2.Margin))
Write-Output ("BRIDGE|base={0}|rate98={1}|rateEffect={2}|shares24={3}|shareEffect={4}" -f $ModelWeightedValue,$WeightedAtMorningstarRate,($WeightedAtMorningstarRate-$ModelWeightedValue),$WeightedAtMorningstarRoundedShares,($WeightedAtMorningstarRoundedShares-$ModelWeightedValue))
Write-Output ("MORNINGSTAR_CHECK|fairValueGap={0}|tiedEquity={1}|reportedEquity={2}|tieDifference={3}|impliedShares={4}" -f ($MorningstarFairValue-$ModelWeightedValue),$MorningstarTiedEquity,$MorningstarReportedEquity,($MorningstarReportedEquity-$MorningstarTiedEquity),$MorningstarImpliedShares)
