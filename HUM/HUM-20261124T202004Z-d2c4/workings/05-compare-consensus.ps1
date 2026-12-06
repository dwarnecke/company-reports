# Humana compare-stage calculations. USD millions except per-share data.
# Outside-consensus inputs are at the top so later stages can replace them.

[decimal]$DilutedSharesInput = 121.828
[decimal]$DaysRemaining2026 = 37
[decimal]$DaysInQ4 = 92
[decimal]$DaysFrom2027 = 328
[decimal]$DaysInYear = 365

# Company-hosted analyst-consensus feed, retrieved 2026-11-24.
[decimal]$ConsensusQ42026Revenue = 41587.53
[decimal]$ConsensusQ42026GAAPEPS = -7.01
[decimal]$ConsensusFY2027Revenue = 175182.12
[decimal]$ConsensusFY2027GAAPEPS = 18.32
[decimal]$ConsensusFY2028Revenue = 191833.36
[decimal]$ConsensusFY2028GAAPEPS = 37.92

# Piper Sandler method reported 2026-11-09: 13.0x CY2028 adjusted EPS of $40.45.
[decimal]$PiperMultiple = 13.0
[decimal]$Piper2028AdjustedEPS = 40.45

# Low-quality April 28 outside DCF used 120m shares; other conventions are not
# sufficiently specified on a like-for-like cash-flow basis.
[decimal]$OutsideDCFShareCount = 120.0

# Load the final refute model and its scenario schedules without echoing it.
. $PSScriptRoot\04-refute-recompute.ps1 | Out-Null

if ($DilutedSharesInput -ne $DilutedShares) { throw 'Share input does not match the refute model.' }

# Required small decimal and repeated-multiplication checks.
[decimal]$Known = [decimal]'0.10' + [decimal]'0.20'
[decimal]$KnownAccumulator = 1.0
for ($i = 1; $i -le 2; $i++) { $KnownAccumulator *= [decimal]'1.10' }
if ($Known -ne [decimal]'0.30' -or $KnownAccumulator -ne [decimal]'1.2100') { throw 'Decimal check failed.' }

function F1([decimal]$Value) { return $Value.ToString('#,##0.0') }
function F2([decimal]$Value) { return $Value.ToString('#,##0.00') }

# Rebase the consensus from calendar fiscal years to periods ending 2027-11-24
# and 2028-11-24. Period 1 uses the remaining 37/92 of Q4 2026 plus 328/365
# of FY2027; period 2 uses 37/365 of FY2027 plus 328/365 of FY2028.
[decimal]$ConsensusP1Revenue = ($ConsensusQ42026Revenue * $DaysRemaining2026 / $DaysInQ4) + ($ConsensusFY2027Revenue * $DaysFrom2027 / $DaysInYear)
[decimal]$ConsensusP1EPS = ($ConsensusQ42026GAAPEPS * $DaysRemaining2026 / $DaysInQ4) + ($ConsensusFY2027GAAPEPS * $DaysFrom2027 / $DaysInYear)
[decimal]$ConsensusP1NI = $ConsensusP1EPS * $DilutedShares

[decimal]$ConsensusP2Revenue = ($ConsensusFY2027Revenue * $DaysRemaining2026 / $DaysInYear) + ($ConsensusFY2028Revenue * $DaysFrom2027 / $DaysInYear)
[decimal]$ConsensusP2EPS = ($ConsensusFY2027GAAPEPS * $DaysRemaining2026 / $DaysInYear) + ($ConsensusFY2028GAAPEPS * $DaysFrom2027 / $DaysInYear)
[decimal]$ConsensusP2NI = $ConsensusP2EPS * $DilutedShares

function Get-WeightedPeriod([int]$Period) {
    [decimal]$Revenue = 0.0
    [decimal]$NetIncome = 0.0
    foreach ($Scenario in $Scenarios) {
        $Row = $Results.Final[$Scenario.ID].Rows[$Period - 1]
        $Revenue += $Scenario.Probability * $Row.Revenue
        $NetIncome += $Scenario.Probability * $Row.NetIncome
    }
    # O4 has no going-concern schedule and contributes zero at its 5% weight.
    return [pscustomobject]@{ Revenue=$Revenue; NetIncome=$NetIncome; EPS=($NetIncome / $DilutedShares) }
}

$WeightedP1 = Get-WeightedPeriod 1
$WeightedP2 = Get-WeightedPeriod 2
$O2P1 = $Results.Final.O2.Rows[0]
$O2P2 = $Results.Final.O2.Rows[1]

function Get-Gap($ConsensusRevenue, $ConsensusNI, $ModelRow) {
    [decimal]$Gap = $ConsensusNI - $ModelRow.NetIncome
    [decimal]$ModelNetMargin = $ModelRow.NetIncome / $ModelRow.Revenue
    [decimal]$Scale = ($ConsensusRevenue - $ModelRow.Revenue) * $ModelNetMargin
    [decimal]$QuantifiedBasis = 0.0
    [decimal]$ResidualMargin = $Gap - $Scale - $QuantifiedBasis
    return [pscustomobject]@{ Gap=$Gap; Basis=$QuantifiedBasis; Scale=$Scale; Margin=$ResidualMargin; ModelNetMargin=$ModelNetMargin }
}

$GapP1 = Get-Gap $ConsensusP1Revenue $ConsensusP1NI $O2P1
$GapP2 = Get-Gap $ConsensusP2Revenue $ConsensusP2NI $O2P2

[decimal]$WeightedFairValue = Get-Weighted 'Final'
[decimal]$ModelWeightedP2MultipleValue = $PiperMultiple * $WeightedP2.EPS
[decimal]$O2P2EPS = $O2P2.NetIncome / $DilutedShares
[decimal]$O2P2MultipleValue = $PiperMultiple * $O2P2EPS
[decimal]$PiperMechanicalValue = $PiperMultiple * $Piper2028AdjustedEPS
[decimal]$OutsideShareCountValue = $WeightedFairValue * $DilutedShares / $OutsideDCFShareCount

Write-Output ('CHECK decimal=' + $Known.ToString('0.00') + '; repeated=' + $KnownAccumulator.ToString('0.0000'))
Write-Output ('CONSENSUS P1 revenue=' + (F1 $ConsensusP1Revenue) + '; NI=' + (F1 $ConsensusP1NI) + '; EPS=' + (F2 $ConsensusP1EPS))
Write-Output ('CONSENSUS P2 revenue=' + (F1 $ConsensusP2Revenue) + '; NI=' + (F1 $ConsensusP2NI) + '; EPS=' + (F2 $ConsensusP2EPS))
Write-Output ('WEIGHTED P1 revenue=' + (F1 $WeightedP1.Revenue) + '; NI=' + (F1 $WeightedP1.NetIncome) + '; EPS=' + (F2 $WeightedP1.EPS))
Write-Output ('WEIGHTED P2 revenue=' + (F1 $WeightedP2.Revenue) + '; NI=' + (F1 $WeightedP2.NetIncome) + '; EPS=' + (F2 $WeightedP2.EPS))
Write-Output ('O2 P1 revenue=' + (F1 $O2P1.Revenue) + '; NI=' + (F1 $O2P1.NetIncome) + '; EPS=' + (F2 ($O2P1.NetIncome / $DilutedShares)))
Write-Output ('O2 P2 revenue=' + (F1 $O2P2.Revenue) + '; NI=' + (F1 $O2P2.NetIncome) + '; EPS=' + (F2 $O2P2EPS))
Write-Output ('GAP P1 total=' + (F1 $GapP1.Gap) + '; basis placeholder=' + (F1 $GapP1.Basis) + '; scale=' + (F1 $GapP1.Scale) + '; margin residual=' + (F1 $GapP1.Margin))
Write-Output ('GAP P2 total=' + (F1 $GapP2.Gap) + '; basis placeholder=' + (F1 $GapP2.Basis) + '; scale=' + (F1 $GapP2.Scale) + '; margin residual=' + (F1 $GapP2.Margin))
Write-Output ('BRIDGE base=' + (F2 $WeightedFairValue) + '; 13x weighted P2=' + (F2 $ModelWeightedP2MultipleValue) + '; 13x O2 P2=' + (F2 $O2P2MultipleValue) + '; 13x Piper EPS=' + (F2 $PiperMechanicalValue))
Write-Output ('BRIDGE effects weighted method=' + (F2 ($ModelWeightedP2MultipleValue - $WeightedFairValue)) + '; select O2=' + (F2 ($O2P2MultipleValue - $ModelWeightedP2MultipleValue)) + '; outside adjusted EPS=' + (F2 ($PiperMechanicalValue - $O2P2MultipleValue)))
Write-Output ('OUTSIDE DCF shares 121.828 to 120.0 value=' + (F2 $OutsideShareCountValue) + '; effect=' + (F2 ($OutsideShareCountValue - $WeightedFairValue)))
