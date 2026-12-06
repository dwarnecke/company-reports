$ErrorActionPreference = 'Stop'

# Reuse the independently reconstructed Refute schedules and functions.  Capturing the
# output keeps this script's result limited to the Compare-stage diagnostics.
$replay = . "$PSScriptRoot\refute_calc.ps1"

function Revalue-At-Rate([decimal]$rate) {
  $savedRate = $r
  $r = $rate
  $localBuilt = @{}
  foreach ($id in 'O1','O2','O3') {
    $localBuilt[$id] = Build-Path $paths[$id] $true $g
  }
  $localBuilt.O4 = Build-Path $paths.O4C $true $g

  $values = @{}
  foreach ($id in 'O1','O2','O3','O4') {
    $values[$id] = ($localBuilt[$id].PVFlows + $localBuilt[$id].PVTV + $verifiedExcess - $talcAfterTaxPV) / $shares
  }
  $values.O5 = [decimal]0
  $weighted = ($values.O1 * [decimal]0.25) + ($values.O2 * [decimal]0.45) +
              ($values.O3 * [decimal]0.20) + ($values.O4 * [decimal]0.09)
  $r = $savedRate
  [pscustomobject]@{Rate=$rate; O1=$values.O1; O2=$values.O2; O3=$values.O3; O4=$values.O4; O5=[decimal]0; Weighted=$weighted}
}

function Horizon-Extension-Delta([object]$path) {
  # Replace the P10 terminal value by ten annual receipts growing at the same 2.5%,
  # followed by the same perpetuity at P20.  With unchanged economics this is an
  # algebraic timing relabel and should reproduce the original P10 terminal value.
  $cash = [decimal]$path.Rows[9].OCF
  $factor = [decimal]$path.DF10
  $extendedPV = [decimal]0
  11..20 | ForEach-Object {
    $cash = $cash * ([decimal]1 + $g)
    $factor = $factor * ([decimal]1 + $r)
    $extendedPV += $cash / $factor
  }
  $extendedTV = $cash * ([decimal]1 + $g) / ($r - $g)
  $extendedPV += $extendedTV / $factor
  return $extendedPV - [decimal]$path.PVTV
}

$baseRate = Revalue-At-Rate ([decimal]0.0919)
$morningstarEquityRate = Revalue-At-Rate ([decimal]0.075)
$morningstarWaccMechanical = Revalue-At-Rate ([decimal]0.072)
$fundamentalyticsWaccMechanical = Revalue-At-Rate ([decimal]0.085)
$henryEquityRate = Revalue-At-Rate ([decimal]0.069)

$morningstarShares = [decimal]2407
$weightedEquityValue = $baseRate.Weighted * $shares
$shareOnlyValue = $weightedEquityValue / $morningstarShares

$horizonWeightedDelta = ((Horizon-Extension-Delta $built.O1) * [decimal]0.25 +
                         (Horizon-Extension-Delta $built.O2) * [decimal]0.45 +
                         (Horizon-Extension-Delta $built.O3) * [decimal]0.20 +
                         (Horizon-Extension-Delta $built.O4C) * [decimal]0.09) / $shares

# Model rolling-period net income and revenue.  O5's first two years are taken from
# the stated O5 schedule; the capital failure occurs in P3.
$o5P1NI = [decimal]21900
$o5P2NI = [decimal]21400
$o5P1Revenue = [decimal]106300
$o5P2Revenue = [decimal]111600
$modelP1NI = ($built.O1.Rows[0].NI * [decimal]0.25) + ($built.O2.Rows[0].NI * [decimal]0.45) +
             ($built.O3.Rows[0].NI * [decimal]0.20) + ($built.O4C.Rows[0].NI * [decimal]0.09) +
             ($o5P1NI * [decimal]0.01)
$modelP2NI = ($built.O1.Rows[1].NI * [decimal]0.25) + ($built.O2.Rows[1].NI * [decimal]0.45) +
             ($built.O3.Rows[1].NI * [decimal]0.20) + ($built.O4C.Rows[1].NI * [decimal]0.09) +
             ($o5P2NI * [decimal]0.01)
$modelP1Revenue = ($built.O1.Rows[0].Rev * [decimal]0.25) + ($built.O2.Rows[0].Rev * [decimal]0.45) +
                  ($built.O3.Rows[0].Rev * [decimal]0.20) + ($built.O4C.Rows[0].Rev * [decimal]0.09) +
                  ($o5P1Revenue * [decimal]0.01)
$modelP2Revenue = ($built.O1.Rows[1].Rev * [decimal]0.25) + ($built.O2.Rows[1].Rev * [decimal]0.45) +
                  ($built.O3.Rows[1].Rev * [decimal]0.20) + ($built.O4C.Rows[1].Rev * [decimal]0.09) +
                  ($o5P2Revenue * [decimal]0.01)

# Consensus is fiscal-year and adjusted.  P1 uses the actual 9M26 adjusted result to
# isolate the consensus Q4 stub, then the model's own time fractions for FY27.  P2
# uses the remaining FY27 quarter and the corresponding FY28 fractions.  This is a
# timing alignment only; it does not convert adjusted earnings to GAAP.
$fy26ConsensusNI = [decimal]27100
$fy26ConsensusEPS = [decimal]11.11
$nineMonth26AdjustedNI = [decimal]20034
$nineMonth26AdjustedEPS = [decimal]8.19
$fy27ConsensusNI = [decimal]28300
$fy27ConsensusEPS = [decimal]11.60
$fy28ConsensusNI = [decimal]33800
$fy28ConsensusEPS = [decimal]13.97
$fy26Stub = [decimal]68 / [decimal]98
$fy27P1Weight = [decimal]0.75 + (([decimal]24 / [decimal]91) * [decimal]0.25)
$fy27P2Weight = (([decimal]67 / [decimal]91) * [decimal]0.25)
$fy28P2Weight = [decimal]0.75 + (([decimal]24 / [decimal]91) * [decimal]0.25)
$consensusP1NI = (($fy26ConsensusNI - $nineMonth26AdjustedNI) * $fy26Stub) + ($fy27ConsensusNI * $fy27P1Weight)
$consensusP1EPS = (($fy26ConsensusEPS - $nineMonth26AdjustedEPS) * $fy26Stub) + ($fy27ConsensusEPS * $fy27P1Weight)
$consensusP2NI = ($fy27ConsensusNI * $fy27P2Weight) + ($fy28ConsensusNI * $fy28P2Weight)
$consensusP2EPS = ($fy27ConsensusEPS * $fy27P2Weight) + ($fy28ConsensusEPS * $fy28P2Weight)

# Revenue timing uses the filed 9M26 revenue to isolate the current Q4 stub.
$fy26ConsensusRevenue = [decimal]101200
$nineMonth26Revenue = [decimal]74771
$fy27ConsensusRevenue = [decimal]107900
$fy28ConsensusRevenue = [decimal]116700
$consensusP1Revenue = (($fy26ConsensusRevenue - $nineMonth26Revenue) * $fy26Stub) + ($fy27ConsensusRevenue * $fy27P1Weight)
$consensusP2Revenue = ($fy27ConsensusRevenue * $fy27P2Weight) + ($fy28ConsensusRevenue * $fy28P2Weight)

"CONTROL|2+3=$([decimal]2+[decimal]3)"
"BASE|Weighted=$($baseRate.Weighted)"
foreach ($v in $morningstarEquityRate,$morningstarWaccMechanical,$fundamentalyticsWaccMechanical,$henryEquityRate) {
  "RATE|r=$($v.Rate)|Weighted=$($v.Weighted)|Effect=$($v.Weighted-$baseRate.Weighted)|O1=$($v.O1)|O2=$($v.O2)|O3=$($v.O3)|O4=$($v.O4)"
}
"SHARES|Base=$shares|Outside=$morningstarShares|Value=$shareOnlyValue|Effect=$($shareOnlyValue-$baseRate.Weighted)"
"HORIZON|P10toP20SameEconomicsEffect=$horizonWeightedDelta"
"MODEL_P1|Revenue=$modelP1Revenue|NI=$modelP1NI|EPS=$($modelP1NI/$shares)"
"MODEL_P2|Revenue=$modelP2Revenue|NI=$modelP2NI|EPS=$($modelP2NI/$shares)"
"CONSENSUS_P1_ADJ|Revenue=$consensusP1Revenue|NI=$consensusP1NI|EPS=$consensusP1EPS"
"CONSENSUS_P2_ADJ|Revenue=$consensusP2Revenue|NI=$consensusP2NI|EPS=$consensusP2EPS"
