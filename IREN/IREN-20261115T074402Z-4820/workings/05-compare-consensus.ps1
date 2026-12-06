# IREN compare-stage consensus rebasing, gap diagnostics and outside-method bridges
# Valuation date: 2026-11-15. Units: USD millions except per-share data and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal arithmetic test.
$test = ([decimal]1.25 + [decimal]2.75) / [decimal]2
if ($test -ne [decimal]2) { throw 'Decimal arithmetic test failed' }

function D([string]$x) { [decimal]$x }
function R2([decimal]$x) { [math]::Round($x,2) }
function R4([decimal]$x) { [math]::Round($x,4) }
function R6([decimal]$x) { [math]::Round($x,6) }

# Load the Refute-stage corrected schedules and functions. Suppress that script's
# report output; all calculations below use its corrected debt/share convention.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# S&P Global/MarketScreener consensus as displayed on 2026-11-15.
# Quarterly inputs are GAAP revenue and net income. Period 1 is exactly one half
# of fiscal Q2 2027, all of Q3/Q4 2027 and Q1 2028, and one half of Q2 2028.
# Period 2 begins with the other half of Q2 2028, includes Q3/Q4 2028 and Q1
# 2029, and ends with half of Q2 2029. Q2 2029 is not published; it is imputed
# as one third of the FY2029 consensus less the published Q1 FY2029 estimate.
$consensus = @{
    Q2FY27 = @{ Revenue=D '291.2'; NetIncome=D '-309.2' }
    Q3FY27 = @{ Revenue=D '732.9'; NetIncome=D '-150.8' }
    Q4FY27 = @{ Revenue=D '1075'; NetIncome=D '-104.3' }
    Q1FY28 = @{ Revenue=D '1315'; NetIncome=D '-146.3' }
    Q2FY28 = @{ Revenue=D '1507'; NetIncome=D '-118.5' }
    Q3FY28 = @{ Revenue=D '1823'; NetIncome=D '-32.82' }
    Q4FY28 = @{ Revenue=D '2064'; NetIncome=D '9.321' }
    Q1FY29 = @{ Revenue=D '2312'; NetIncome=D '-439.8' }
    FY29   = @{ Revenue=D '14161'; NetIncome=D '997.3' }
}
$annualConsensus = @{
    FY27 = @{ Revenue=D '2386'; NetIncome=D '-912.7' }
    FY28 = @{ Revenue=D '7149'; NetIncome=D '-499.9' }
    FY29 = @{ Revenue=D '14161'; NetIncome=D '997.3' }
}
$imputedQ2FY29 = @{
    Revenue=($consensus.FY29.Revenue-$consensus.Q1FY29.Revenue)/(D '3')
    NetIncome=($consensus.FY29.NetIncome-$consensus.Q1FY29.NetIncome)/(D '3')
}

function Add-WeightedQuarter {
    param([hashtable]$Accumulator,[hashtable]$Quarter,[decimal]$Weight)
    $Accumulator.Revenue += $Quarter.Revenue*$Weight
    $Accumulator.NetIncome += $Quarter.NetIncome*$Weight
}

$consensusP1=@{Revenue=D '0';NetIncome=D '0'}
Add-WeightedQuarter $consensusP1 $consensus.Q2FY27 (D '0.5')
Add-WeightedQuarter $consensusP1 $consensus.Q3FY27 (D '1')
Add-WeightedQuarter $consensusP1 $consensus.Q4FY27 (D '1')
Add-WeightedQuarter $consensusP1 $consensus.Q1FY28 (D '1')
Add-WeightedQuarter $consensusP1 $consensus.Q2FY28 (D '0.5')

$consensusP2=@{Revenue=D '0';NetIncome=D '0'}
Add-WeightedQuarter $consensusP2 $consensus.Q2FY28 (D '0.5')
Add-WeightedQuarter $consensusP2 $consensus.Q3FY28 (D '1')
Add-WeightedQuarter $consensusP2 $consensus.Q4FY28 (D '1')
Add-WeightedQuarter $consensusP2 $consensus.Q1FY29 (D '1')
Add-WeightedQuarter $consensusP2 $imputedQ2FY29 (D '0.5')

# Straight-line annual-allocation sensitivity. Quarterly rebasing above is the
# primary presentation because it preserves the published revenue ramp.
$annualP1=@{
    Revenue=$annualConsensus.FY27.Revenue*(D '227')/(D '365') + $annualConsensus.FY28.Revenue*(D '138')/(D '366')
    NetIncome=$annualConsensus.FY27.NetIncome*(D '227')/(D '365') + $annualConsensus.FY28.NetIncome*(D '138')/(D '366')
}
$annualP2=@{
    Revenue=$annualConsensus.FY28.Revenue*(D '228')/(D '366') + $annualConsensus.FY29.Revenue*(D '138')/(D '365')
    NetIncome=$annualConsensus.FY28.NetIncome*(D '228')/(D '366') + $annualConsensus.FY29.NetIncome*(D '138')/(D '365')
}

# Probability-weighted schedule. O5 is a restructuring/recovery outcome with no
# going-concern revenue or income schedule, so its period revenue and NI are zero.
$weightedP1=@{Revenue=D '0';NetIncome=D '0'}
$weightedP2=@{Revenue=D '0';NetIncome=D '0'}
foreach($o in $outcomes) {
    $weightedP1.Revenue += $o.P*$corrected[$o.Id].Rows[0].Revenue
    $weightedP1.NetIncome += $o.P*$corrected[$o.Id].Rows[0].NI
    $weightedP2.Revenue += $o.P*$corrected[$o.Id].Rows[1].Revenue
    $weightedP2.NetIncome += $o.P*$corrected[$o.Id].Rows[1].NI
}
$o2p1=@{Revenue=$corrected.O2.Rows[0].Revenue;NetIncome=$corrected.O2.Rows[0].NI}
$o2p2=@{Revenue=$corrected.O2.Rows[1].Revenue;NetIncome=$corrected.O2.Rows[1].NI}

# Gap definition: consensus minus O2. Scale holds O2's net margin constant.
# Basis is deliberately not assigned a number: the aggregator does not disclose
# forecast investment income, fair-value items or other one-offs, while this DCF
# removes income on excess assets. Margin therefore remains the algebraic residual
# after the unknown basis rather than an invented number.
$gapP1=$consensusP1.NetIncome-$o2p1.NetIncome
$gapP2=$consensusP2.NetIncome-$o2p2.NetIncome
$scaleP1=($consensusP1.Revenue-$o2p1.Revenue)*($o2p1.NetIncome/$o2p1.Revenue)
$scaleP2=($consensusP2.Revenue-$o2p2.Revenue)*($o2p2.NetIncome/$o2p2.Revenue)
$zeroBasisMarginP1=$gapP1-$scaleP1
$zeroBasisMarginP2=$gapP2-$scaleP2

# Recompute Refute-stage values at an outside method's discount rate.
function Weighted-AtRate([decimal]$rate) {
    $w=[decimal]0
    $detail=@{}
    foreach($o in $outcomes) {
        $x=Calc-O $o 'DebtConvert' $true $true $false $rate
        $detail[$o.Id]=$x
        $w += $o.P*$x.Reported
    }
    [pscustomobject]@{Rate=$rate;Weighted=$w;Detail=$detail}
}
$at11=Weighted-AtRate (D '0.11')
$at12=Weighted-AtRate (D '0.12')

# Per-share diagnostic under alternative share conventions. Values retain the
# model's equity cash flows; only the denominator/capped-call solve changes.
function Values-AtBaseShares([decimal]$baseShares) {
    $vals=@{};$w=[decimal]0
    foreach($o in $outcomes) {
        $unfloored=if($o.Id -eq 'O1') {
            Solve-CappedCallPerShare $corrected[$o.Id].Equity $baseShares
        } else {
            $corrected[$o.Id].Equity/$baseShares
        }
        $reported=if($unfloored -gt 0){$unfloored}else{D '0'}
        $vals[$o.Id]=$reported
        $w += $o.P*$reported
    }
    [pscustomobject]@{Shares=$baseShares;Weighted=$w;Values=$vals}
}
$ordinaryOnly=Values-AtBaseShares $ordinaryShares
$communityShares=$ordinaryShares
1..3 | ForEach-Object { $communityShares *= (D '1.12') }
$communityDilution=Values-AtBaseShares $communityShares

# Mechanical conditional comparator for the post-quarter ATM: add all $630m of
# gross proceeds as excess cash and assume no intervening use. This is not an
# applied correction because the filing does not report Oct. 1-Nov. 15 capex,
# debt draws, prepayments or the use of proceeds.
$atmGross=D '630';$atmWeighted=[decimal]0;$atmValues=@{}
foreach($o in $outcomes) {
    $equity=$corrected[$o.Id].Equity+$atmGross
    $unfloored=if($o.Id -eq 'O1') {
        Solve-CappedCallPerShare $equity $nonConvertibleShares
    } else {
        $equity/$nonConvertibleShares
    }
    $reported=if($unfloored -gt 0){$unfloored}else{D '0'}
    $atmValues[$o.Id]=$reported
    $atmWeighted += $o.P*$reported
}

"Decimal test=$test"
"Shares used=$nonConvertibleShares Refute weighted value=$(R6 $weightedCorrected)"
"Consensus imputed Q2FY29 Revenue=$(R6 $imputedQ2FY29.Revenue) NetIncome=$(R6 $imputedQ2FY29.NetIncome)"
"Period 1 consensus Revenue=$(R6 $consensusP1.Revenue) NetIncome=$(R6 $consensusP1.NetIncome) EPS=$(R6 ($consensusP1.NetIncome/$nonConvertibleShares))"
"Period 1 weighted Revenue=$(R6 $weightedP1.Revenue) NetIncome=$(R6 $weightedP1.NetIncome) EPS=$(R6 ($weightedP1.NetIncome/$nonConvertibleShares))"
"Period 1 O2 Revenue=$(R6 $o2p1.Revenue) NetIncome=$(R6 $o2p1.NetIncome) EPS=$(R6 ($o2p1.NetIncome/$nonConvertibleShares))"
"Period 1 gap=$(R6 $gapP1) scale=$(R6 $scaleP1) zeroBasisMargin=$(R6 $zeroBasisMarginP1)"
"Period 2 consensus Revenue=$(R6 $consensusP2.Revenue) NetIncome=$(R6 $consensusP2.NetIncome) EPS=$(R6 ($consensusP2.NetIncome/$nonConvertibleShares))"
"Period 2 weighted Revenue=$(R6 $weightedP2.Revenue) NetIncome=$(R6 $weightedP2.NetIncome) EPS=$(R6 ($weightedP2.NetIncome/$nonConvertibleShares))"
"Period 2 O2 Revenue=$(R6 $o2p2.Revenue) NetIncome=$(R6 $o2p2.NetIncome) EPS=$(R6 ($o2p2.NetIncome/$nonConvertibleShares))"
"Period 2 gap=$(R6 $gapP2) scale=$(R6 $scaleP2) zeroBasisMargin=$(R6 $zeroBasisMarginP2)"
"Annual-allocation sensitivity P1 Revenue=$(R6 $annualP1.Revenue) NetIncome=$(R6 $annualP1.NetIncome) P2 Revenue=$(R6 $annualP2.Revenue) NetIncome=$(R6 $annualP2.NetIncome)"
"Rate bridge 11% weighted=$(R6 $at11.Weighted) effect=$(R6 ($at11.Weighted-$weightedCorrected)) O1=$(R6 $at11.Detail.O1.Reported) O2=$(R6 $at11.Detail.O2.Reported)"
"Rate bridge 12% weighted=$(R6 $at12.Weighted) effect=$(R6 ($at12.Weighted-$weightedCorrected)) O1=$(R6 $at12.Detail.O1.Reported) O2=$(R6 $at12.Detail.O2.Reported)"
"Ordinary-only shares=$($ordinaryOnly.Shares) weighted=$(R6 $ordinaryOnly.Weighted) effect=$(R6 ($ordinaryOnly.Weighted-$weightedCorrected)) O1=$(R6 $ordinaryOnly.Values.O1) O2=$(R6 $ordinaryOnly.Values.O2)"
"Community 12% annual share-growth shares=$(R6 $communityShares) weighted=$(R6 $communityDilution.Weighted) effect=$(R6 ($communityDilution.Weighted-$weightedCorrected)) O1=$(R6 $communityDilution.Values.O1) O2=$(R6 $communityDilution.Values.O2)"
"ATM all-cash condition weighted=$(R6 $atmWeighted) effect=$(R6 ($atmWeighted-$weightedCorrected)) O1=$(R6 $atmValues.O1) O2=$(R6 $atmValues.O2) O3=$(R6 $atmValues.O3) O4=$(R6 $atmValues.O4)"
"Outside direct diagnostic GuruFocus 0.20 effect=$(R6 ((D '0.20')-$weightedCorrected)) Community 41 effect=$(R6 ((D '41')-$weightedCorrected)) BlackGoat 71.48 effect=$(R6 ((D '71.48')-$weightedCorrected))"
