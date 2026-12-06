# HUM Stage 05 Compare: date-aligned consensus, gap decomposition, and outside-method diagnostics.
# USD millions except per-share amounts and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known decimal arithmetic check required by policy.
$KnownCompare = ([decimal]1 + [decimal]2) * [decimal]3
if ($KnownCompare -ne [decimal]9) { throw 'Decimal arithmetic check failed.' }

# Reuse the independently reconstructed Refute engine and its corrected inputs.
# Assignment suppresses its report output while leaving its functions and inputs available.
$null = . "$PSScriptRoot\04-refute-audit.ps1"
$RefuteSet = $Sets[4]

# Period 2 is 2027-11-16 through 2028-11-15: 46/365 of FY2027 plus
# 320/366 of leap-year FY2028. The Refute engine used 46/365 + 319/365.
# Scaling only FY2028 inputs by this factor makes the existing engine produce
# the correct P2 blend; later periods then roll from that corrected base.
$FY28Scale = ([decimal]320 * [decimal]365) / ([decimal]366 * [decimal]319)
$CompareResults = @()
foreach ($O in $Outcomes) {
    $C = $O.PSObject.Copy()
    $C.FY28Ins = $O.FY28Ins * $FY28Scale
    $C.FY28CW = $O.FY28CW * $FY28Scale
    $CompareResults += Build-AuditOutcome -O $C -CorrectP1 $true `
        -EquityLossRatio $CorrectEquityLossRatio -NCIRatio $CorrectNCIRatio `
        -CorrectTerminalTiming $true
}
$CompareWeighted = [decimal]0
foreach ($R in $CompareResults) { $CompareWeighted += $R.Outcome.Probability * $R.PerShare }

function Weighted-Row([object[]]$Results, [int]$Index) {
    $Revenue=[decimal]0; $NI=[decimal]0
    foreach ($R in $Results) {
        $Revenue += $R.Outcome.Probability * $R.Rows[$Index].Revenue
        $NI += $R.Outcome.Probability * $R.Rows[$Index].NI
    }
    [pscustomobject]@{ Revenue=$Revenue; NI=$NI; EPS=$NI/$Shares }
}

$WeightedP1 = Weighted-Row $CompareResults 0
$WeightedP2 = Weighted-Row $CompareResults 1
$O2 = $CompareResults | Where-Object { $_.Outcome.ID -eq 'O2' }
$O2P1 = $O2.Rows[0]
$O2P2 = $O2.Rows[1]

# Humana-hosted FactSet means observed before the valuation date.
# Revenue is reported directly. Comparable net income is derived from the GAAP
# EPS mean using the model's fixed 121m shares; the page's separately labelled
# "Net Income" series is broker-adjusted, as its 2025 actual maps to adjusted EPS.
$Consensus = [ordered]@{
    Q4_2026_Revenue = [decimal]41434.33
    FY2027_Revenue  = [decimal]171897.33
    FY2028_Revenue  = [decimal]186622.64
    Q4_2026_GAAPEPS = [decimal]-7.42
    FY2027_GAAPEPS  = [decimal]16.51
    FY2028_GAAPEPS  = [decimal]33.59
    Q4_2026_AdjEPS  = [decimal]-7.58
    FY2027_AdjEPS   = [decimal]17.98
    FY2028_AdjEPS   = [decimal]33.92
}
$P1Q4Fraction = [decimal]46/[decimal]92
$P1FY27Fraction = [decimal]319/[decimal]365
$P2FY27Fraction = [decimal]46/[decimal]365
$P2FY28Fraction = [decimal]320/[decimal]366

$ConsensusP1Revenue = $Consensus.Q4_2026_Revenue*$P1Q4Fraction + $Consensus.FY2027_Revenue*$P1FY27Fraction
$ConsensusP2Revenue = $Consensus.FY2027_Revenue*$P2FY27Fraction + $Consensus.FY2028_Revenue*$P2FY28Fraction
$ConsensusP1GAAPEPS = $Consensus.Q4_2026_GAAPEPS*$P1Q4Fraction + $Consensus.FY2027_GAAPEPS*$P1FY27Fraction
$ConsensusP2GAAPEPS = $Consensus.FY2027_GAAPEPS*$P2FY27Fraction + $Consensus.FY2028_GAAPEPS*$P2FY28Fraction
$ConsensusP1AdjEPS = $Consensus.Q4_2026_AdjEPS*$P1Q4Fraction + $Consensus.FY2027_AdjEPS*$P1FY27Fraction
$ConsensusP2AdjEPS = $Consensus.FY2027_AdjEPS*$P2FY27Fraction + $Consensus.FY2028_AdjEPS*$P2FY28Fraction
$ConsensusP1NI = $ConsensusP1GAAPEPS*$Shares
$ConsensusP2NI = $ConsensusP2GAAPEPS*$Shares

function Gap-Parts(
    [decimal]$ConsensusRevenue,
    [decimal]$ConsensusGAAPEPS,
    [decimal]$ConsensusAdjustedEPS,
    [object]$ModelRow
) {
    $ConsensusNI = $ConsensusGAAPEPS*$Shares
    $Gap = $ConsensusNI-$ModelRow.NI
    # Aggregate forecast-basis difference: GAAP less broker-adjusted EPS.
    $Basis = ($ConsensusGAAPEPS-$ConsensusAdjustedEPS)*$Shares
    $Scale = ($ConsensusRevenue-$ModelRow.Revenue)*($ModelRow.NI/$ModelRow.Revenue)
    $Margin = $Gap-$Basis-$Scale
    [pscustomobject]@{ Gap=$Gap; Basis=$Basis; Scale=$Scale; Margin=$Margin; Check=$Basis+$Scale+$Margin-$Gap }
}
$GapP1 = Gap-Parts $ConsensusP1Revenue $ConsensusP1GAAPEPS $ConsensusP1AdjEPS $O2P1
$GapP2 = Gap-Parts $ConsensusP2Revenue $ConsensusP2GAAPEPS $ConsensusP2AdjEPS $O2P2

# Revalue fixed corrected cash flows at an outside 8.5% discount convention.
# This changes only discount factors and the Gordon denominator; it does not
# rebuild operating paths or their terminal reinvestment.
function Value-AtRate([object]$Result, [decimal]$Rate) {
    $Factors = Discount-Factors $Rate $Result.Rows.Count
    $PV=[decimal]0
    for ($i=0; $i -lt $Result.Rows.Count; $i++) { $PV += $Result.Rows[$i].OwnerCash*$Factors[$i] }
    if (-not $Result.Outcome.Event) {
        $Last=$Result.Rows[-1]
        $PV += (($Last.OwnerCash*([decimal]1+$TerminalGrowth))/($Rate-$TerminalGrowth))*$Factors[-1]
    }
    $Unfloored=$PV+$ExcessAssets
    if ($Unfloored -gt 0) { $Unfloored/$Shares } else { [decimal]0 }
}
$AltRate=[decimal]0.085
$AltRateWeighted=[decimal]0
foreach($R in $CompareResults){$AltRateWeighted += $R.Outcome.Probability*(Value-AtRate $R $AltRate)}

# Revalue at MCH's 2.5% Gordon cross-check, consistently changing terminal
# reinvestment and terminal borrowing while keeping r and all operating drivers.
function Value-AtTerminalGrowth([object]$Result, [decimal]$Growth) {
    $Factors=Discount-Factors $Hurdle $Result.Rows.Count
    $PV=[decimal]0
    $LastOwnerCash=[decimal]0
    for($i=0;$i -lt $Result.Rows.Count;$i++){
        $X=$Result.Rows[$i]
        $OCF=$X.OwnerCash
        if((-not $Result.Outcome.Event) -and $i -eq ($Result.Rows.Count-1)){
            $TargetNetInvestment=$X.NOPAT*$Growth/$Hurdle
            $TargetNetBorrowing=$Result.Outcome.LShare*$TargetNetInvestment
            $OCF=$X.NI-$TargetNetInvestment+$TargetNetBorrowing
            $LastOwnerCash=$OCF
        }
        $PV += $OCF*$Factors[$i]
    }
    if(-not $Result.Outcome.Event){$PV += (($LastOwnerCash*([decimal]1+$Growth))/($Hurdle-$Growth))*$Factors[-1]}
    $Unfloored=$PV+$ExcessAssets
    if($Unfloored -gt 0){$Unfloored/$Shares}else{[decimal]0}
}
$AltGrowth=[decimal]0.025
$AltGrowthWeighted=[decimal]0
foreach($R in $CompareResults){$AltGrowthWeighted += $R.Outcome.Probability*(Value-AtTerminalGrowth $R $AltGrowth)}

# Other outside-method diagnostics.
$MCHClaimedNetCash=[decimal]9624
$MCHAssetConventionEffect=($MCHClaimedNetCash-$ExcessAssets)/$Shares
$OneYearDilutionEffect=($CompareWeighted/([decimal]1+[decimal]0.015))-$CompareWeighted
$FiveYearDilutionFactor=[decimal]1
1..5 | ForEach-Object { $FiveYearDilutionFactor *= ([decimal]1+[decimal]0.015) }
$FiveYearDilutionEffect=($CompareWeighted/$FiveYearDilutionFactor)-$CompareWeighted

'KNOWN DECIMAL TEST: {0}' -f $KnownCompare
'FY2028 BLEND SCALE: {0:N12}' -f $FY28Scale
''
'TIMING CORRECTION'
'Outcome RefuteValue CompareValue Effect P2RevenueBefore P2RevenueAfter'
for($i=0;$i -lt $CompareResults.Count;$i++){
    $Before=$RefuteSet.Results[$i];$After=$CompareResults[$i]
    '{0} {1:N8} {2:N8} {3:+0.00000000;-0.00000000;0.00000000} {4:N3} {5:N3}' -f $After.Outcome.ID,$Before.PerShare,$After.PerShare,($After.PerShare-$Before.PerShare),$Before.Rows[1].Revenue,$After.Rows[1].Revenue
}
'WEIGHTED {0:N8} {1:N8} {2:+0.00000000;-0.00000000;0.00000000}' -f $RefuteSet.Weighted,$CompareWeighted,($CompareWeighted-$RefuteSet.Weighted)
''
'CONSENSUS REBASE'
'Period Revenue GAAPEPS NetIncome AdjustedEPS'
'P1 {0:N3} {1:N8} {2:N3} {3:N8}' -f $ConsensusP1Revenue,$ConsensusP1GAAPEPS,$ConsensusP1NI,$ConsensusP1AdjEPS
'P2 {0:N3} {1:N8} {2:N3} {3:N8}' -f $ConsensusP2Revenue,$ConsensusP2GAAPEPS,$ConsensusP2NI,$ConsensusP2AdjEPS
''
'MODEL COMPARISON'
'Period Series Revenue NetIncome EPS'
'P1 WEIGHTED {0:N3} {1:N3} {2:N8}' -f $WeightedP1.Revenue,$WeightedP1.NI,$WeightedP1.EPS
'P1 O2 {0:N3} {1:N3} {2:N8}' -f $O2P1.Revenue,$O2P1.NI,($O2P1.NI/$Shares)
'P2 WEIGHTED {0:N3} {1:N3} {2:N8}' -f $WeightedP2.Revenue,$WeightedP2.NI,$WeightedP2.EPS
'P2 O2 {0:N3} {1:N3} {2:N8}' -f $O2P2.Revenue,$O2P2.NI,($O2P2.NI/$Shares)
''
'GAP SPLIT: CONSENSUS GAAP MINUS O2 NORMALIZED COMMON NI'
'Period Gap Basis Scale Margin Check'
'P1 {0:N6} {1:N6} {2:N6} {3:N6} {4:N12}' -f $GapP1.Gap,$GapP1.Basis,$GapP1.Scale,$GapP1.Margin,$GapP1.Check
'P2 {0:N6} {1:N6} {2:N6} {3:N6} {4:N12}' -f $GapP2.Gap,$GapP2.Basis,$GapP2.Scale,$GapP2.Margin,$GapP2.Check
''
'OUTSIDE METHOD DIAGNOSTICS'
'BaseWeighted={0:N8}' -f $CompareWeighted
'Rate8.5Weighted={0:N8}; Effect={1:+0.00000000;-0.00000000;0.00000000}' -f $AltRateWeighted,($AltRateWeighted-$CompareWeighted)
'TerminalGrowth2.5Weighted={0:N8}; Effect={1:+0.00000000;-0.00000000;0.00000000}' -f $AltGrowthWeighted,($AltGrowthWeighted-$CompareWeighted)
'MCHNetCashConventionEffect={0:+0.00000000;-0.00000000;0.00000000}' -f $MCHAssetConventionEffect
'OneYear1.5pctDilutionEffect={0:+0.00000000;-0.00000000;0.00000000}' -f $OneYearDilutionEffect
'FiveYear1.5pctDilutionEffect={0:+0.00000000;-0.00000000;0.00000000}' -f $FiveYearDilutionEffect
