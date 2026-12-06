$ErrorActionPreference = 'Stop'

# DUOL Compare-stage diagnostics. Monetary values are USD millions.
# Loads the independently rebuilt Refute schedules, then changes one convention
# at a time. All arithmetic is decimal; discount factors use repeated products.
. .\refute_calc.ps1 | Out-Null

function CNum([decimal]$value) { '{0:N6}' -f $value }

function ScenarioAtCurrentHorizon([decimal]$rate) {
    $savedRate=$r
    $r=$rate
    $total=[decimal]0
    foreach($id in @('O1','O2','O3','O4')) {
        $z=AuditOutcome $id $x.$id
        $total += $z.Prob*$z.Correct
    }
    # O5 is floored at zero under every tested positive discount rate.
    $r=$savedRate
    $total
}

function ValueAtHorizon([string]$id,$d,[decimal]$rate,[int]$horizon,[decimal]$shareCount) {
    $pv=[decimal]0
    $prior=$p0Correct
    $last=$null
    for($i=0;$i -lt $horizon;$i++) {
        $paid=$d.mau[$i]*$d.pen[$i]
        $revenue=$paid*$d.arpp[$i]+($d.mau[$i]-$paid)*$d.ad[$i]+$d.tests[$i]*$d.price[$i]+$d.mau[$i]*$d.iap[$i]+$d.mau[$i]*$d.other[$i]
        $opMargin=$d.gm[$i]-$d.rd[$i]-$d.sm[$i]-$d.ga[$i]
        $nopat=$revenue*$opMargin*([decimal]1-$tax)
        $dna=$revenue*$d.dna[$i]
        $capex=$revenue*$d.capex[$i]
        $wc=($revenue-$prior)*$d.wc[$i]
        $ownerCash=$nopat+$dna-$capex-$wc
        $pv += $ownerCash/(Factor $rate ($i+1))
        $last=[pscustomobject]@{Revenue=$revenue;OpMargin=$opMargin;DnaRatio=$d.dna[$i];CapexRatio=$d.capex[$i];WcFactor=$d.wc[$i]}
        $prior=$revenue
    }
    $nextRevenue=$last.Revenue*([decimal]1+$d.g)
    $nextNopat=$nextRevenue*$last.OpMargin*([decimal]1-$tax)
    $nextDna=$nextRevenue*$last.DnaRatio
    $nextCapex=$nextRevenue*$last.CapexRatio
    $nextWc=($nextRevenue-$last.Revenue)*$last.WcFactor
    $nextOwnerCash=$nextNopat+$nextDna-$nextCapex-$nextWc
    $terminal=$nextOwnerCash/($rate-$d.g)
    ($pv+$terminal/(Factor $rate $horizon)+$excess)/$shareCount
}

function ScenarioAtHorizon([decimal]$rate,[int]$horizon,[decimal]$shareCount) {
    $total=[decimal]0
    foreach($id in @('O1','O2','O3','O4')) {
        $total += $x.$id.prob*(ValueAtHorizon $id $x.$id $rate $horizon $shareCount)
    }
    $total
}

function ScenarioWithTerminalGrowth([decimal]$terminalGrowth) {
    $saved=@{}
    foreach($id in @('O1','O2','O3','O4')) {$saved[$id]=$x.$id.g; $x.$id.g=$terminalGrowth}
    $total=ScenarioAtCurrentHorizon (D '.0919')
    foreach($id in @('O1','O2','O3','O4')) {$x.$id.g=$saved[$id]}
    $total
}

function TwoPeriodOperatingRows($d) {
    $out=@()
    foreach($i in 0..1) {
        $paid=$d.mau[$i]*$d.pen[$i]
        $revenue=$paid*$d.arpp[$i]+($d.mau[$i]-$paid)*$d.ad[$i]+$d.tests[$i]*$d.price[$i]+$d.mau[$i]*$d.iap[$i]+$d.mau[$i]*$d.other[$i]
        $opMargin=$d.gm[$i]-$d.rd[$i]-$d.sm[$i]-$d.ga[$i]
        $netIncome=$revenue*$opMargin*([decimal]1-$tax)
        $out += [pscustomobject]@{P=$i+1;Revenue=$revenue;NetIncome=$netIncome}
    }
    $out
}

$central=ScenarioAtCurrentHorizon (D '.0919')
$rate85=ScenarioAtCurrentHorizon (D '.085')
$rate729=ScenarioAtCurrentHorizon (D '.0729')
$horizon9=ScenarioAtHorizon (D '.0919') 9 (D '50.7')
$shares50=ScenarioAtHorizon (D '.0919') 10 (D '50')
$uniformG25=ScenarioWithTerminalGrowth (D '.025')

Write-Output ('BRIDGE|CENTRAL='+(CNum $central))
Write-Output ('BRIDGE|RATE_8.50='+(CNum $rate85)+'|DELTA='+(CNum ($rate85-$central)))
Write-Output ('BRIDGE|RATE_7.29='+(CNum $rate729)+'|DELTA='+(CNum ($rate729-$central)))
Write-Output ('BRIDGE|HORIZON_9='+(CNum $horizon9)+'|DELTA='+(CNum ($horizon9-$central)))
Write-Output ('BRIDGE|SHARES_50='+(CNum $shares50)+'|DELTA='+(CNum ($shares50-$central)))
Write-Output ('BRIDGE|UNIFORM_G_2.5='+(CNum $uniformG25)+'|DELTA='+(CNum ($uniformG25-$central)))

# Model P1/P2 probability-weighted normalized net income and revenue.
$modelRev1=[decimal]0; $modelRev2=[decimal]0
$modelNi1=[decimal]0; $modelNi2=[decimal]0
foreach($id in @('O1','O2','O3','O4')) {
    $rows=TwoPeriodOperatingRows $x.$id
    $modelRev1 += $x.$id.prob*$rows[0].Revenue
    $modelRev2 += $x.$id.prob*$rows[1].Revenue
    $modelNi1 += $x.$id.prob*$rows[0].NetIncome
    $modelNi2 += $x.$id.prob*$rows[1].NetIncome
}
$modelRev1 += (D '.01')*(D '934.310'); $modelRev2 += (D '.01')*(D '400')
$modelNi1 += (D '.01')*(D '-95'); $modelNi2 += (D '.01')*(D '-215')

# For matching to GAAP consensus only, add a constant proxy for after-tax
# interest that the owner-cash model excludes. This proxy is not used in value.
$afterTaxInterest=(D '47.031')*([decimal]1-$tax)
$modelReportedNi1=$modelNi1+$afterTaxInterest
$modelReportedNi2=$modelNi2+$afterTaxInterest
$modelReportedEps1=$modelReportedNi1/$shares
$modelReportedEps2=$modelReportedNi2/$shares

# Consensus is aligned from calendar quarters to Oct. 28-Oct. 27 periods using
# the same straight-line day allocation used elsewhere in the run.
$consEps1=(D '.61')*(D '65')/(D '92')+(D '.74')+(D '.78')+(D '.82')+(D '.92')*(D '27')/(D '92')
$consRev1=(D '314.26')*(D '65')/(D '92')+(D '324.92')+(D '336.98')+(D '348.10')+(D '360.65')*(D '27')/(D '92')

# FY2028 Street EPS is 4.18. Street revenue is derived from Evercore's $1.79bn,
# stated as 17% above consensus. The H2 portions are residuals after Q1/Q2.
$fy28Eps=D '4.18'; $h2Eps28=$fy28Eps-(D '.98')-(D '1.03')
$consEps2=(D '.92')*(D '65')/(D '92')+(D '.98')+(D '1.03')+$h2Eps28*(D '119')/(D '184')
$fy28Revenue=(D '1790')/(D '1.17')
$h2Revenue28=$fy28Revenue-(D '390.45')-(D '417.34')
$consRev2=(D '360.65')*(D '65')/(D '92')+(D '390.45')+(D '417.34')+$h2Revenue28*(D '119')/(D '184')
$consNi1=$consEps1*$shares; $consNi2=$consEps2*$shares

$mechanicalTwoYear=(($consNi1-$modelReportedNi1)/(Factor (D '.0919') 1)+($consNi2-$modelReportedNi2)/(Factor (D '.0919') 2))/$shares

$p2DauO1=$x.O1.mau[1]*$x.O1.daumau[1]
$p2DauO2=$x.O2.mau[1]*$x.O2.daumau[1]
$p2DauO3=$x.O3.mau[1]*$x.O3.daumau[1]
$p2DauO4=$x.O4.mau[1]*$x.O4.daumau[1]
$p2DauWeighted=(D '.15')*$p2DauO1+(D '.46')*$p2DauO2+(D '.27')*$p2DauO3+(D '.11')*$p2DauO4+(D '.01')*(D '15')

Write-Output ('CONSENSUS|P1|MODEL_REV='+(CNum $modelRev1)+'|CONS_REV='+(CNum $consRev1)+'|MODEL_NI_NORM='+(CNum $modelNi1)+'|MODEL_NI_GAAP_PROXY='+(CNum $modelReportedNi1)+'|MODEL_EPS_GAAP_PROXY='+(CNum $modelReportedEps1)+'|CONS_NI='+(CNum $consNi1)+'|CONS_EPS='+(CNum $consEps1))
Write-Output ('CONSENSUS|P2|MODEL_REV='+(CNum $modelRev2)+'|CONS_REV='+(CNum $consRev2)+'|MODEL_NI_NORM='+(CNum $modelNi2)+'|MODEL_NI_GAAP_PROXY='+(CNum $modelReportedNi2)+'|MODEL_EPS_GAAP_PROXY='+(CNum $modelReportedEps2)+'|CONS_NI='+(CNum $consNi2)+'|CONS_EPS='+(CNum $consEps2))
Write-Output ('CONSENSUS|TWO_YEAR_DOLLAR_FOR_DOLLAR_CASH_DIAGNOSTIC_PS='+(CNum $mechanicalTwoYear))
Write-Output ('P2_DAU|O1='+(CNum $p2DauO1)+'|O2='+(CNum $p2DauO2)+'|O3='+(CNum $p2DauO3)+'|O4='+(CNum $p2DauO4)+'|WEIGHTED='+(CNum $p2DauWeighted))
