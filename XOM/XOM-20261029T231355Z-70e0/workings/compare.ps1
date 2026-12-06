$ErrorActionPreference = 'Stop'

function F6([decimal]$x) { return ('{0:N6}' -f $x) }
function F2([decimal]$x) { return ('{0:N2}' -f $x) }

$shares = [decimal]4.111911960
$probabilities = @([decimal]0.18,[decimal]0.49,[decimal]0.24,[decimal]0.08,[decimal]0.01)

# Corrected model net income by outcome, taken from the independently rebuilt
# schedules in refute.ps1/model.ps1. P1 and P2 are twelve-month periods ending
# 2027-10-29 and 2028-10-29.
$p1NI = @([decimal]32.52,[decimal]31.75,[decimal]29.57,[decimal]26.82,[decimal]19.90)
$p2NI = @([decimal]33.03,[decimal]32.37,[decimal]29.35,[decimal]27.06,[decimal]-47.23)
$weightedP1NI = [decimal]0
$weightedP2NI = [decimal]0
for ($i=0; $i -lt 5; $i++) {
    $weightedP1NI += $probabilities[$i]*$p1NI[$i]
    $weightedP2NI += $probabilities[$i]*$p2NI[$i]
}

'CONTROL|1+1='+([decimal]1+[decimal]1)
'MODEL|P1NI='+(F6 $weightedP1NI)+'|P1EPS='+(F6 ($weightedP1NI/$shares))+'|P2NI='+(F6 $weightedP2NI)+'|P2EPS='+(F6 ($weightedP2NI/$shares))
'O2|P1NI='+(F2 $p1NI[1])+'|P1EPS='+(F6 ($p1NI[1]/$shares))+'|P2NI='+(F2 $p2NI[1])+'|P2EPS='+(F6 ($p2NI[1]/$shares))

# Current external adjusted diluted EPS ranges. Net income is not a clean GAAP
# consensus; the amounts below put EPS on this run's fixed share count.
$fy27Low = [decimal]11.43
$fy27High = [decimal]13.16
$fy28Low = [decimal]10.12
$fy28High = [decimal]10.57
'CONSENSUS_PROXY|FY27EPS='+(F2 $fy27Low)+'-'+(F2 $fy27High)+'|ImpliedNI='+(F2 ($fy27Low*$shares))+'-'+(F2 ($fy27High*$shares))
'CONSENSUS_PROXY|FY28EPS='+(F2 $fy28Low)+'-'+(F2 $fy28High)+'|ImpliedNI='+(F2 ($fy28Low*$shares))+'-'+(F2 ($fy28High*$shares))
$factor1 = [decimal]1+[decimal]0.0925
$factor2 = $factor1*$factor1
$consensusPVLow = ($fy27Low-$weightedP1NI/$shares)/$factor1 + ($fy28Low-$weightedP2NI/$shares)/$factor2
$consensusPVHigh = ($fy27High-$weightedP1NI/$shares)/$factor1 + ($fy28High-$weightedP2NI/$shares)/$factor2
'CONSENSUS_DIAGNOSTIC|P1P2NISubstitutionPV='+(F2 $consensusPVLow)+'-'+(F2 $consensusPVHigh)

# One-convention-at-a-time diagnostic bridges. Per-outcome values were
# recomputed by the full model at each stated rate; the values are combined here.
$base = @([decimal]97.481461,[decimal]86.862007,[decimal]68.220978,[decimal]37.718767,[decimal]0)
$rate74 = @([decimal]124.00,[decimal]108.85,[decimal]82.76,[decimal]45.04,[decimal]0)
$rate90 = @([decimal]100.41,[decimal]89.30,[decimal]69.85,[decimal]38.54,[decimal]0)
$rate606 = @([decimal]153.60,[decimal]133.23,[decimal]98.54,[decimal]53.03,[decimal]0)
$prefade = @([decimal]101.41,[decimal]93.73,[decimal]80.25,[decimal]36.14,[decimal]0)

function Weighted([decimal[]]$values) {
    $answer=[decimal]0
    for ($i=0; $i -lt 5; $i++) { $answer += $probabilities[$i]*$values[$i] }
    return $answer
}

$baseWeighted = Weighted $base
foreach($item in @(
    @{Name='Rate7.40'; Values=$rate74},
    @{Name='Rate9.00'; Values=$rate90},
    @{Name='Rate6.06'; Values=$rate606},
    @{Name='P5RatiosHeld'; Values=$prefade}
)) {
    $value = Weighted $item.Values
    'BRIDGE|'+$item.Name+'|Value='+(F2 $value)+'|Delta='+(F2 ($value-$baseWeighted))
}

# Current-share diagnostic from an aggregator; it is not adopted because a
# valuation-date primary share count was unavailable before the Q3 filing.
$outsideShares = [decimal]4.144947
$weightedEquity = $baseWeighted*$shares
$outsideShareValue = $weightedEquity/$outsideShares
'SHARES|Run='+(F6 $shares)+'|Outside='+(F6 $outsideShares)+'|Value='+(F2 $outsideShareValue)+'|Delta='+(F2 ($outsideShareValue-$baseWeighted))

# September tender: principal retired, cash consideration, discount and an
# upper-bound value of after-tax coupon savings if treated as perpetual.
$p1 = [decimal]0.570360
$p2 = [decimal]0.615599
$cash = $p1*[decimal]0.88849+$p2*[decimal]0.88566
$principal = $p1+$p2
$coupon = $p1*[decimal]0.019+$p2*[decimal]0.0215
$couponPV = $coupon*([decimal]1-[decimal]0.28)/[decimal]0.0925/$shares
'TENDER|Principal='+(F6 $principal)+'|Cash='+(F6 $cash)+'|Discount='+(F6 ($principal-$cash))+'|CouponPVPerShareBound='+(F6 $couponPV)

# Upper bound only: all $3.7bn remaining structural savings are incremental,
# after tax, begin at P4, and persist forever. This intentionally ignores
# savings already embedded in segment margins and therefore is not applied.
$savingsBound = [decimal]3.7*([decimal]1-[decimal]0.28)/[decimal]0.0925/$shares
$discount = [decimal]1
1..4 | ForEach-Object { $discount = $discount*([decimal]1+[decimal]0.0925) }
'SAVINGS_BOUND|PerShareP4='+(F6 ($savingsBound/$discount))
