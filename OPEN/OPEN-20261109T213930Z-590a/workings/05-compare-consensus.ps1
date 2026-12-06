$ErrorActionPreference = 'Stop'

# Opendoor Technologies Inc. (OPEN) compare-stage calculations.
# Currency is USD millions except per-share amounts; shares are millions.

function AD([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function RF([decimal]$x, [int]$n = 6) { return [math]::Round($x, $n) }

$compareDecimalTest = (AD '7.5') / (AD '2.5')
if ($compareDecimalTest -ne (AD '3')) { throw 'Decimal arithmetic self-test failed.' }

# Load the refute-stage corrected schedules and values.
. .\04-refute-audit.ps1 | Out-Null

$shares = AD '961.776919'
$qddShares = AD '971'
$p = @{ O1=AD '0.16'; O2=AD '0.22'; O3=AD '0.29'; O4=AD '0.21'; O5=AD '0.12' }

# QDD Research consensus, report dated 2026-11-05.
$fy26Revenue = AD '3770'
$fy27Revenue = AD '7243'
$fy28Revenue = AD '9172'
$fy26Eps = AD '-0.62'
$fy27Eps = AD '-0.39'
$fy28Eps = AD '-0.39'
$nineMonth26Revenue = AD '2625'
$q4ImpliedRevenue = $fy26Revenue - $nineMonth26Revenue

# Date rebasing onto P1 2026-11-10..2027-11-09 and
# P2 2027-11-10..2028-11-09. Revenue uses the implied Q4 2026 estimate
# because reported 9M revenue is on the same GAAP basis. EPS has no compatible
# quarterly consensus profile, so it is day-weighted across the annual figures.
$p1ConsensusRevenue = ((AD '52')/(AD '92'))*$q4ImpliedRevenue + ((AD '313')/(AD '365'))*$fy27Revenue
$p2ConsensusRevenue = ((AD '52')/(AD '365'))*$fy27Revenue + ((AD '314')/(AD '366'))*$fy28Revenue
$p1ConsensusEps = ((AD '52')/(AD '365'))*$fy26Eps + ((AD '313')/(AD '365'))*$fy27Eps
$p2ConsensusEps = ((AD '52')/(AD '365'))*$fy27Eps + ((AD '314')/(AD '366'))*$fy28Eps
$p1ConsensusNi = $p1ConsensusEps*$shares
$p2ConsensusNi = $p2ConsensusEps*$shares

# Corrected model paths. O5 is an event path and the model supplied only P1
# operating inputs; reconstruct its P1 GAAP net loss from those stated inputs.
$o5P1Revenue = AD '4500'
$o5P1CashOperatingMargin = AD '-0.05'
$o5P1Sbc = AD '330'
$o5P1Da = $o5P1Revenue*(AD '0.007')
$o5P1ParentInterest = (AD '698')*(AD '0.0125')
$o5P1CashInterest = $auditOperatingCashInterest
$o5P1Ebit = $o5P1Revenue*$o5P1CashOperatingMargin-$o5P1Sbc-$o5P1Da
$o5P1Ni = $o5P1Ebit+$o5P1CashInterest-$o5P1ParentInterest

$weightedP1Revenue = $p.O5*$o5P1Revenue
$weightedP1Ni = $p.O5*$o5P1Ni
$knownP2Revenue = AD '0'
$knownP2Ni = AD '0'
foreach($id in @('O1','O2','O3','O4')) {
    $weightedP1Revenue += $p[$id]*$audit[$id].Corrected.Model.Rows[0].Revenue
    $weightedP1Ni += $p[$id]*$audit[$id].Corrected.Model.Rows[0].NetIncome
    $knownP2Revenue += $p[$id]*$audit[$id].Corrected.Model.Rows[1].Revenue
    $knownP2Ni += $p[$id]*$audit[$id].Corrected.Model.Rows[1].NetIncome
}
$weightedP1Eps = $weightedP1Ni/$shares
$knownP2Eps = $knownP2Ni/$shares

$o3P1 = $audit.O3.Corrected.Model.Rows[0]
$o3P2 = $audit.O3.Corrected.Model.Rows[1]

# Net-income gap is outside normalized consensus minus O3 GAAP net income.
# Basis is O3 SBC, which the company's ANI definition excludes. Scale is the
# revenue difference at O3's GAAP net margin. Margin is the exact residual and
# therefore also contains non-SBC non-GAAP adjustments that are not forecast.
function Get-GapParts($consensusRevenue,$consensusNi,$row) {
    $gap = $consensusNi-$row.NetIncome
    $basis = $row.SBC
    $netMargin = $row.NetIncome/$row.Revenue
    $scale = ($consensusRevenue-$row.Revenue)*$netMargin
    $margin = $gap-$basis-$scale
    [pscustomobject]@{Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; Check=$gap-$basis-$scale-$margin; NetMargin=$netMargin}
}
$gap1 = Get-GapParts $p1ConsensusRevenue $p1ConsensusNi $o3P1
$gap2 = Get-GapParts $p2ConsensusRevenue $p2ConsensusNi $o3P2

# Effect if the unsupported QDD 971m share count replaced the primary-supported
# 961.776919m count, holding outcome equity values fixed.
$shareEffects = @{}
foreach($id in @('O1','O2','O3','O4')) {
    $v = $audit[$id].Corrected.Value.PerShare
    $shareEffects[$id] = $v*$shares/$qddShares-$v
}
$shareEffects.O5 = AD '0'
$weightedShareEffect = AD '0'
foreach($id in @('O1','O2','O3','O4','O5')) { $weightedShareEffect += $p[$id]*$shareEffects[$id] }

$morningstarRelayedFairValue = AD '2.75'
$morningstarDifference = $morningstarRelayedFairValue-$auditWeightedCorrected
$priceToWorthDcf = AD '2.03'
$priceToWorthDifference = $priceToWorthDcf-$auditWeightedCorrected

"DECIMAL_TEST=$compareDecimalTest"
"CONSENSUS|P1_REV=$(RF $p1ConsensusRevenue)|P1_NI=$(RF $p1ConsensusNi)|P1_EPS=$(RF $p1ConsensusEps)|P2_REV=$(RF $p2ConsensusRevenue)|P2_NI=$(RF $p2ConsensusNi)|P2_EPS=$(RF $p2ConsensusEps)|Q4_26_IMPLIED_REV=$q4ImpliedRevenue"
"MODEL_WEIGHTED|P1_REV=$(RF $weightedP1Revenue)|P1_NI=$(RF $weightedP1Ni)|P1_EPS=$(RF $weightedP1Eps)|P2_KNOWN_O1_O4_REV=$(RF $knownP2Revenue)|P2_KNOWN_O1_O4_NI=$(RF $knownP2Ni)|P2_KNOWN_O1_O4_EPS=$(RF $knownP2Eps)"
"O5_P1|REV=$o5P1Revenue|CASH_OP_MARGIN=$o5P1CashOperatingMargin|SBC=$o5P1Sbc|DA=$o5P1Da|CASH_INTEREST=$(RF $o5P1CashInterest)|PARENT_INTEREST=$o5P1ParentInterest|NI=$(RF $o5P1Ni)"
"O3|P1_REV=$(RF $o3P1.Revenue)|P1_NI=$(RF $o3P1.NetIncome)|P1_EPS=$(RF ($o3P1.NetIncome/$shares))|P2_REV=$(RF $o3P2.Revenue)|P2_NI=$(RF $o3P2.NetIncome)|P2_EPS=$(RF ($o3P2.NetIncome/$shares))"
"GAP_P1|GAP=$(RF $gap1.Gap)|BASIS=$(RF $gap1.Basis)|SCALE=$(RF $gap1.Scale)|MARGIN=$(RF $gap1.Margin)|CHECK=$(RF $gap1.Check)|O3_NET_MARGIN=$(RF $gap1.NetMargin)"
"GAP_P2|GAP=$(RF $gap2.Gap)|BASIS=$(RF $gap2.Basis)|SCALE=$(RF $gap2.Scale)|MARGIN=$(RF $gap2.Margin)|CHECK=$(RF $gap2.Check)|O3_NET_MARGIN=$(RF $gap2.NetMargin)"
foreach($id in @('O1','O2','O3','O4','O5')) { "SHARE_EFFECT|$id=$(RF $shareEffects[$id])" }
"SHARE_EFFECT|WEIGHTED=$(RF $weightedShareEffect)"
"OUTSIDE_FAIR_VALUE|RELAYED_MORNINGSTAR=$morningstarRelayedFairValue|MODEL_WEIGHTED=$(RF $auditWeightedCorrected)|DIFFERENCE=$(RF $morningstarDifference)"
"OUTSIDE_FAIR_VALUE|PRICETOWORTH_DCF=$priceToWorthDcf|MODEL_WEIGHTED=$(RF $auditWeightedCorrected)|DIFFERENCE=$(RF $priceToWorthDifference)"
