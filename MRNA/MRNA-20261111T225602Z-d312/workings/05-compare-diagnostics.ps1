# Outside-comparison diagnostics for MRNA as of 2026-11-11.
# Units: USD millions except EPS and per-share valuation figures.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function F2C([decimal]$x) { '{0:N2}' -f [double]$x }

# Load the independently corrected Refute schedules without repeating its report.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

if (([decimal]1.25 * [decimal]2.00) -ne [decimal]2.50) { throw 'Decimal control failed.' }

# Corrected model period 1 and period 2: probability-weighted and O1.
$model = @{}
$weightedP1Revenue=[decimal]0;$weightedP1NI=[decimal]0
$weightedP2Revenue=[decimal]0;$weightedP2NI=[decimal]0
foreach($o in $Cases){
    $v=Invoke-Valuation $o CorrectMoat $false
    $model[$o.ID]=$v
    $weightedP1Revenue += $o.P*$v.Rows[0].Rev
    $weightedP1NI += $o.P*$v.Rows[0].NI
    $weightedP2Revenue += $o.P*$v.Rows[1].Rev
    $weightedP2NI += $o.P*$v.Rows[1].NI
}
$o1=$model['O1']

# Latest accessible annual consensus inputs.
# FY2026/FY2027: S&P Global aggregate reproduced by StockAnalysis, updated 2026-11-09.
# FY2028: older aggregate available through Kaplio, dated 2026-11-02; this is a coverage gap.
$c26Revenue=[decimal]2410
$c26EPS=[decimal]-7.38
$c27Revenue=[decimal]2670
$c27EPS=[decimal]-4.19
$c28Revenue=[decimal]3380
$c28EPS=[decimal]-2.85
$actual9m26Revenue=[decimal]1847
$actual9m26NI=[decimal]-1963

# Period 1: 50/92 of implied Q4 2026 plus 315/365 of FY2027.
# The NI line is only a proxy because the source labels EPS non-GAAP while filed YTD NI is GAAP.
$q4ConsensusRevenue=$c26Revenue-$actual9m26Revenue
$fy26ConsensusNI=$c26EPS*$shares
$q4ConsensusNI=$fy26ConsensusNI-$actual9m26NI
$c27NI=$c27EPS*$shares
$c28NI=$c28EPS*$shares
$consP1Revenue=$q4ConsensusRevenue*([decimal]50/[decimal]92)+$c27Revenue*([decimal]315/[decimal]365)
$consP1NI=$q4ConsensusNI*([decimal]50/[decimal]92)+$c27NI*([decimal]315/[decimal]365)

# Period 2: 50/365 of FY2027 plus 316/366 of leap-year FY2028.
$consP2Revenue=$c27Revenue*([decimal]50/[decimal]365)+$c28Revenue*([decimal]316/[decimal]366)
$consP2NI=$c27NI*([decimal]50/[decimal]365)+$c28NI*([decimal]316/[decimal]366)

# Net-income gap is consensus less O1. Basis identifies only interest income excluded
# from the DCF; other non-GAAP adjustments are unavailable and remain in the residual.
$interestBasis=[decimal]62*[decimal]4
$gap1=$consP1NI-$o1.Rows[0].NI
$scale1=($consP1Revenue-$o1.Rows[0].Rev)*$o1.Rows[0].NI/$o1.Rows[0].Rev
$marginResidual1=$gap1-$interestBasis-$scale1
$gap2=$consP2NI-$o1.Rows[1].NI
$scale2=($consP2Revenue-$o1.Rows[1].Rev)*$o1.Rows[1].NI/$o1.Rows[1].Rev
$marginResidual2=$gap2-$interestBasis-$scale2

# Corrected central scenario value and two Farstar convention diagnostics.
$baseRate=$r
$baseWeighted=[decimal]0
foreach($o in $Cases){$baseWeighted += $o.P*(Invoke-Valuation $o CorrectMoat $false).PerShare}
$r=[decimal]0.11
$at11Weighted=[decimal]0
foreach($o in $Cases){$at11Weighted += $o.P*(Invoke-Valuation $o CorrectMoat $false).PerShare}
$r=$baseRate
$farstarShares=[decimal]399.24
$atFarstarShares=$baseWeighted*$shares/$farstarShares

Write-Output 'CONSENSUS|Period|Series|Revenue|NetIncome|EPS'
Write-Output ("CONSENSUS|P1|ConsensusProxy|{0}|{1}|{2}" -f (F2C $consP1Revenue),(F2C $consP1NI),(F2C ($consP1NI/$shares)))
Write-Output ("CONSENSUS|P1|WeightedModel|{0}|{1}|{2}" -f (F2C $weightedP1Revenue),(F2C $weightedP1NI),(F2C ($weightedP1NI/$shares)))
Write-Output ("CONSENSUS|P1|O1|{0}|{1}|{2}" -f (F2C $o1.Rows[0].Rev),(F2C $o1.Rows[0].NI),(F2C ($o1.Rows[0].NI/$shares)))
Write-Output ("CONSENSUS|P2|ConsensusProxy|{0}|{1}|{2}" -f (F2C $consP2Revenue),(F2C $consP2NI),(F2C ($consP2NI/$shares)))
Write-Output ("CONSENSUS|P2|WeightedModel|{0}|{1}|{2}" -f (F2C $weightedP2Revenue),(F2C $weightedP2NI),(F2C ($weightedP2NI/$shares)))
Write-Output ("CONSENSUS|P2|O1|{0}|{1}|{2}" -f (F2C $o1.Rows[1].Rev),(F2C $o1.Rows[1].NI),(F2C ($o1.Rows[1].NI/$shares)))
Write-Output 'GAP|Period|ConsensusLessO1|BasisInterest|Scale|MarginResidual|Check'
Write-Output ("GAP|P1|{0}|{1}|{2}|{3}|{4}" -f (F2C $gap1),(F2C $interestBasis),(F2C $scale1),(F2C $marginResidual1),(F2C ($interestBasis+$scale1+$marginResidual1)))
Write-Output ("GAP|P2|{0}|{1}|{2}|{3}|{4}" -f (F2C $gap2),(F2C $interestBasis),(F2C $scale2),(F2C $marginResidual2),(F2C ($interestBasis+$scale2+$marginResidual2)))
Write-Output ("BRIDGE|Base={0}|Rate11={1}|RateEffect={2}|Shares399.24={3}|ShareEffect={4}" -f (F2C $baseWeighted),(F2C $at11Weighted),(F2C ($at11Weighted-$baseWeighted)),(F2C $atFarstarShares),(F2C ($atFarstarShares-$baseWeighted)))

