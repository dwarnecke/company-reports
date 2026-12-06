# SFM stage 05 outside-comparison calculations, 2026-11-15
# USD millions except shares and per-share amounts.
# All material arithmetic uses [decimal]; discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$Known = ([decimal]2 + [decimal]3) * [decimal]4
"DECIMAL_TEST=$Known (expected 20)"

# Load the corrected stage-04 schedules and retain its variables while suppressing its output.
$RefuteOutput = . .\04-refute-dcf.ps1
if (($RefuteOutput | Select-Object -Last 1) -ne 'ALL_CONTROLS=PASS') { throw 'Stage-04 controls did not pass' }

# Fresh outside consensus available from QDD Research on 2026-11-14.
# QDD labels EPS as normalized consensus, so the net-income amounts below are
# adjusted earnings implied by EPS and rebased to this run's fixed share count.
$Consensus = [ordered]@{
    FY26 = [pscustomobject]@{ Revenue=[decimal]9324; EPS=[decimal]4.94 }
    FY27 = [pscustomobject]@{ Revenue=[decimal]9715; EPS=[decimal]4.16 }
    FY28 = [pscustomobject]@{ Revenue=[decimal]10583; EPS=[decimal]4.57 }
}
foreach ($v in $Consensus.Values) { Add-Member -InputObject $v -NotePropertyName NetIncome -NotePropertyValue ($v.EPS * $Shares) }

# Period 1: half of the 14-week Q4 FY26 plus 45/52 of FY27.
# Period 2: 7/52 of FY27 plus 45/52 of FY28.
[decimal]$Q4FY26ConsensusRevenue = $Consensus.FY26.Revenue - [decimal]6959.703
[decimal]$Q4FY26ConsensusNI = $Consensus.FY26.NetIncome - [decimal]406.340
$ConsensusPeriods = @(
    [pscustomobject]@{
        Period=1
        Revenue=$Q4FY26ConsensusRevenue/2 + [decimal]45/[decimal]52*$Consensus.FY27.Revenue
        NetIncome=$Q4FY26ConsensusNI/2 + [decimal]45/[decimal]52*$Consensus.FY27.NetIncome
    },
    [pscustomobject]@{
        Period=2
        Revenue=[decimal]7/[decimal]52*$Consensus.FY27.Revenue + [decimal]45/[decimal]52*$Consensus.FY28.Revenue
        NetIncome=[decimal]7/[decimal]52*$Consensus.FY27.NetIncome + [decimal]45/[decimal]52*$Consensus.FY28.NetIncome
    }
)
foreach ($v in $ConsensusPeriods) { Add-Member -InputObject $v -NotePropertyName EPS -NotePropertyValue ($v.NetIncome/$Shares) }

# Probability-weighted corrected model and highest-probability outcome O2.
$ModelCompare = [System.Collections.Generic.List[object]]::new()
foreach ($period in 1..2) {
    [decimal]$WeightedRevenue=0; [decimal]$WeightedNI=0
    foreach ($x in $Results) {
        $WeightedRevenue += $x.Outcome.P * $x.Final.Rows[$period-1].Revenue
        $WeightedNI += $x.Outcome.P * $x.Final.Rows[$period-1].NetIncome
    }
    $o2 = ($Results | Where-Object { $_.Outcome.ID -eq 'O2' }).Final.Rows[$period-1]
    $c = $ConsensusPeriods[$period-1]
    [decimal]$Gap = $c.NetIncome - $o2.NetIncome
    [decimal]$O2NetMargin = $o2.NetIncome/$o2.Revenue
    [decimal]$Scale = ($c.Revenue-$o2.Revenue)*$O2NetMargin
    [decimal]$MarginResidual = $Gap-$Scale
    $ModelCompare.Add([pscustomobject]@{
        Period=$period
        WeightedRevenue=$WeightedRevenue;WeightedNI=$WeightedNI;WeightedEPS=$WeightedNI/$Shares
        O2Revenue=$o2.Revenue;O2NI=$o2.NetIncome;O2EPS=$o2.NetIncome/$Shares
        ConsensusRevenue=$c.Revenue;ConsensusNI=$c.NetIncome;ConsensusEPS=$c.EPS
        Gap=$Gap;Scale=$Scale;MarginResidual=$MarginResidual
    })
}

# Outside-method bridge: change one convention at a time from the corrected model.
function Get-ValueAtRate {
    param($Model,[decimal]$Rate)
    [decimal]$Factor=1; [decimal]$PV=0
    foreach ($row in $Model.Rows) { $Factor *= (1+$Rate); $PV += $row.OwnerCash/$Factor }
    [decimal]$TV=$Model.Terminal.OwnerCash/($Rate-$G)
    return ($PV+$TV/$Factor+$ExcessAssetsCorrectedDateConvention)/$Shares
}

function Get-FiveYearValue {
    param($Model)
    [decimal]$Factor=1; [decimal]$PV=0
    foreach ($row in ($Model.Rows | Select-Object -First 5)) { $Factor *= (1+$R); $PV += $row.OwnerCash/$Factor }
    $p5=$Model.Rows[4]
    [decimal]$TRevenue=$p5.Revenue*(1+$G)
    [decimal]$TEBIT=$TRevenue*($p5.EBIT/$p5.Revenue)
    [decimal]$TInterest=$p5.Debt*[decimal]0.0485
    [decimal]$TNI=($TEBIT-$TInterest)*(1-$TaxRate)
    [decimal]$TOwner=$TNI*(1-$G/$R)
    [decimal]$TV=$TOwner/($R-$G)
    return ($PV+$TV/$Factor+$ExcessAssetsCorrectedDateConvention)/$Shares
}

[decimal]$WeightedBase=0;[decimal]$WeightedRate85=0;[decimal]$WeightedFiveYear=0
foreach ($x in $Results) {
    [decimal]$Rate85=Get-ValueAtRate $x.Final ([decimal]0.085)
    [decimal]$FiveYear=Get-FiveYearValue $x.Final
    $WeightedBase += $x.Outcome.P*$x.Final.Value
    $WeightedRate85 += $x.Outcome.P*$Rate85
    $WeightedFiveYear += $x.Outcome.P*$FiveYear
    "BRIDGE_$($x.Outcome.ID)|base=$($x.Final.Value)|rate_8_5=$Rate85|five_year=$FiveYear"
}

"CONSENSUS_FISCAL"
foreach ($key in $Consensus.Keys) { $v=$Consensus[$key]; "$key|revenue=$($v.Revenue)|adjusted_NI_rebased=$($v.NetIncome)|EPS=$($v.EPS)" }
"CONSENSUS_PERIODS"
foreach ($x in $ModelCompare) {
    "P$($x.Period)|cons_revenue=$($x.ConsensusRevenue)|cons_NI=$($x.ConsensusNI)|cons_EPS=$($x.ConsensusEPS)|weighted_revenue=$($x.WeightedRevenue)|weighted_NI=$($x.WeightedNI)|weighted_EPS=$($x.WeightedEPS)|O2_revenue=$($x.O2Revenue)|O2_NI=$($x.O2NI)|O2_EPS=$($x.O2EPS)|gap=$($x.Gap)|scale=$($x.Scale)|margin_residual=$($x.MarginResidual)"
}
"BRIDGE_WEIGHTED|base=$WeightedBase|rate_8_5=$WeightedRate85|rate_effect=$($WeightedRate85-$WeightedBase)|five_year=$WeightedFiveYear|five_year_effect=$($WeightedFiveYear-$WeightedBase)"
"OUTSIDE_VALUE_GAPS|Fundamentalytics_96=$([decimal]96-$WeightedBase)|Faircurve_74_51=$([decimal]74.51-$WeightedBase)|AlphaStocks_66=$([decimal]66-$WeightedBase)"

if ([math]::Abs([double]($WeightedBase-[decimal]50.522244438218071276779365867)) -gt 0.000000001) { throw 'Base value changed' }
"ALL_CONTROLS=PASS"
