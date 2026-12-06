$ErrorActionPreference = 'Stop'

# Reuse the independently rebuilt paths from Refute.  Assignment to $null
# suppresses its report while retaining its decimal inputs and functions.
$null = . .\refute_calc.ps1

function Fmt([decimal]$x) { return $x.ToString('0.0000000000') }

# Current post-Q3 S&P Global consensus as displayed by Simply Wall St.
# Calendar-year amounts are $ millions.  FY2026 actual 9M figures are filed.
$consFY26Revenue = [decimal]9
$consFY26Net = [decimal]-975
$actual9M26Revenue = [decimal]6
$actual9M26Net = [decimal]-727
$consQ426Revenue = $consFY26Revenue - $actual9M26Revenue
$consQ426Net = $consFY26Net - $actual9M26Net
$consFY27Revenue = [decimal]175
$consFY27Net = [decimal]-983
$consFY28Revenue = [decimal]775
$consFY28Net = [decimal]-763

# Align calendar-year consensus to the model's Oct. 29-to-Oct. 29 periods.
# Consistent with Refute's valuation-date convention, 29 of 92 Q4 days have
# elapsed and 63 remain.  Annual figures are spread evenly within each year.
$q426Remain = [decimal]63 / [decimal]92
$fy27InP1 = [decimal]302 / [decimal]365
$fy27InP2 = [decimal]63 / [decimal]365
$fy28InP2 = [decimal]303 / [decimal]366
$consP1Revenue = $consQ426Revenue*$q426Remain + $consFY27Revenue*$fy27InP1
$consP1Net = $consQ426Net*$q426Remain + $consFY27Net*$fy27InP1
$consP2Revenue = $consFY27Revenue*$fy27InP2 + $consFY28Revenue*$fy28InP2
$consP2Net = $consFY27Net*$fy27InP2 + $consFY28Net*$fy28InP2
$consP1EPS = $consP1Net / $shares
$consP2EPS = $consP2Net / $shares

$probs = @([decimal]0.44,[decimal]0.23,[decimal]0.23,[decimal]0.10)
$paths = @($o1,$o2,$o3,$o4)
$modelP1Revenue = [decimal]0
$modelP1Net = [decimal]0
$modelP2Revenue = [decimal]0
$modelP2Net = [decimal]0
for($i=0;$i -lt 4;$i++) {
    $modelP1Revenue += $probs[$i]*[decimal]$paths[$i].Revenue[0]
    $modelP1Net += $probs[$i]*[decimal]$paths[$i].Net[0]
    $modelP2Revenue += $probs[$i]*[decimal]$paths[$i].Revenue[1]
    $modelP2Net += $probs[$i]*[decimal]$paths[$i].Net[1]
}
$modelP1EPS = $modelP1Net/$shares
$modelP2EPS = $modelP2Net/$shares

# Mechanical diagnostic only: replace the probability-weighted model's P1
# and P2 net income with the aligned consensus earnings figures, treating
# each dollar as owner cash and holding every later flow fixed.
$consensusNetOnlyEquityEffect = ($consP1Net-$modelP1Net)/([decimal]1+$r)
$consensusNetOnlyEquityEffect += ($consP2Net-$modelP2Net)/(([decimal]1+$r)*([decimal]1+$r))
$consensusNetOnlyPerShareEffect = $consensusNetOnlyEquityEffect/$shares

# Simply Wall St's disclosed generic convention uses current shares
# outstanding.  Diagnose that convention alone: remove the option proceeds
# associated with the refuted model's gross-option count and divide O1 equity
# by current economic A+B shares.  Other outcome floors remain zero.
$economicShares = [decimal]2020.447857
$swsShareConventionO1 = $o1Raw.Unfloored/$economicShares
$swsShareConventionWeighted = [decimal]0.44*$swsShareConventionO1
$swsShareEffect = $swsShareConventionWeighted-$weighted

"CHECK known=$(Fmt ([decimal]1/[decimal]4))"
"CONSENSUS Q4_26_REVENUE=$(Fmt $consQ426Revenue) Q4_26_NET=$(Fmt $consQ426Net)"
"CONSENSUS P1_REVENUE=$(Fmt $consP1Revenue) P1_NET=$(Fmt $consP1Net) P1_EPS=$(Fmt $consP1EPS)"
"CONSENSUS P2_REVENUE=$(Fmt $consP2Revenue) P2_NET=$(Fmt $consP2Net) P2_EPS=$(Fmt $consP2EPS)"
"MODEL_WEIGHTED P1_REVENUE=$(Fmt $modelP1Revenue) P1_NET=$(Fmt $modelP1Net) P1_EPS=$(Fmt $modelP1EPS)"
"MODEL_WEIGHTED P2_REVENUE=$(Fmt $modelP2Revenue) P2_NET=$(Fmt $modelP2Net) P2_EPS=$(Fmt $modelP2EPS)"
for($i=0;$i -lt 4;$i++) {
    "MODEL O$($i+1) P1_REVENUE=$(Fmt ([decimal]$paths[$i].Revenue[0])) P1_NET=$(Fmt ([decimal]$paths[$i].Net[0])) P1_EPS=$(Fmt ([decimal]$paths[$i].Net[0]/$shares)) P2_REVENUE=$(Fmt ([decimal]$paths[$i].Revenue[1])) P2_NET=$(Fmt ([decimal]$paths[$i].Net[1])) P2_EPS=$(Fmt ([decimal]$paths[$i].Net[1]/$shares))"
}
"DIFFERENCE MODEL_MINUS_CONS P1_NET=$(Fmt ($modelP1Net-$consP1Net)) P1_EPS=$(Fmt ($modelP1EPS-$consP1EPS)) P2_NET=$(Fmt ($modelP2Net-$consP2Net)) P2_EPS=$(Fmt ($modelP2EPS-$consP2EPS))"
"CONSENSUS_NET_ONLY_EFFECT EQUITY=$(Fmt $consensusNetOnlyEquityEffect) PER_SHARE=$(Fmt $consensusNetOnlyPerShareEffect)"
"BRIDGE BASE_WEIGHTED=$(Fmt $weighted) OUTSTANDING_SHARE_WEIGHTED=$(Fmt $swsShareConventionWeighted) EFFECT=$(Fmt $swsShareEffect) O1=$(Fmt $swsShareConventionO1)"
"PROBABILITY_TOTAL=$(Fmt ([decimal]0.44+[decimal]0.23+[decimal]0.23+[decimal]0.10))"
