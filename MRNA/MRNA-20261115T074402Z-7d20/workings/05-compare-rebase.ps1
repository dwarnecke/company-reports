# Moderna (MRNA) compare-stage rebasing and diagnostic calculations
# USD millions except shares, EPS and per-share values.
# Period 1: 2026-11-16 through 2027-11-15; Period 2: 2027-11-16 through 2028-11-15.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$smoke = [decimal]'1.25' + [decimal]'2.75'
if ($smoke -ne [decimal]'4.00') { throw 'Decimal arithmetic smoke test failed.' }

# Reuse the independently corrected refute-stage model and functions.
$priorOutput = @(. .\04-refute-recompute.ps1)

# Current accessible S&P Global Market Intelligence consensus, through Simply Wall St,
# updated 2026-11-15 02:18 UTC. FY values are calendar-year values.
$consensus = @{
    FY2026 = [pscustomobject]@{ Revenue=[decimal]'2411'; NetIncome=[decimal]'-2936' }
    FY2027 = [pscustomobject]@{ Revenue=[decimal]'2671'; NetIncome=[decimal]'-1689' }
    FY2028 = [pscustomobject]@{ Revenue=[decimal]'3685'; NetIncome=[decimal]'-1034' }
}

# Reported nine months ended 2026-09-30. Subtraction isolates implied Q4 consensus and
# prevents the Q1 $950m litigation charge from being spread into post-valuation days.
$reported9M2026 = [pscustomobject]@{ Revenue=[decimal]'1847'; NetIncome=[decimal]'-1963' }
$impliedQ42026 = [pscustomobject]@{
    Revenue=$consensus.FY2026.Revenue-$reported9M2026.Revenue
    NetIncome=$consensus.FY2026.NetIncome-$reported9M2026.NetIncome
}

# Remaining 46 of 92 days in Q4 2026 plus the first 319 of 365 days in 2027.
$consensusP1 = [pscustomobject]@{
    Revenue=$impliedQ42026.Revenue*([decimal]'46'/[decimal]'92') + $consensus.FY2027.Revenue*([decimal]'319'/[decimal]'365')
    NetIncome=$impliedQ42026.NetIncome*([decimal]'46'/[decimal]'92') + $consensus.FY2027.NetIncome*([decimal]'319'/[decimal]'365')
}
# Last 46 days of 2027 plus first 320 days of leap-year 2028.
$consensusP2 = [pscustomobject]@{
    Revenue=$consensus.FY2027.Revenue*([decimal]'46'/[decimal]'365') + $consensus.FY2028.Revenue*([decimal]'320'/[decimal]'366')
    NetIncome=$consensus.FY2027.NetIncome*([decimal]'46'/[decimal]'365') + $consensus.FY2028.NetIncome*([decimal]'320'/[decimal]'366')
}

$o5Rows = @(
    [pscustomobject]@{ Revenue=[decimal]'2000'; NetIncome=[decimal]'-2700' },
    [pscustomobject]@{ Revenue=[decimal]'1700'; NetIncome=[decimal]'-2550' }
)

function Get-WeightedModelPeriod([int]$Period) {
    $revenue=[decimal]'0'; $netIncome=[decimal]'0'
    foreach($o in $outcomes) {
        $row=$results.R6[$o.ID].Rows[$Period-1]
        $revenue += $o.Probability*$row.Revenue
        $netIncome += $o.Probability*$row.NetIncome
    }
    $revenue += $probO5*$o5Rows[$Period-1].Revenue
    $netIncome += $probO5*$o5Rows[$Period-1].NetIncome
    [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome }
}

$weightedP1=Get-WeightedModelPeriod 1
$weightedP2=Get-WeightedModelPeriod 2
$o2P1=$results.R6.O2.Rows[0]
$o2P2=$results.R6.O2.Rows[1]

# Gap convention: consensus minus highest-probability O2.
# The basis estimate is only the yield on the $3,976m excess-asset slice that the DCF
# deliberately excludes. Q3 interest income was $62m and total cash/investments $7,976m.
$annualizedExcessAssetInterest = [decimal]'62'*[decimal]'4'*([decimal]'3976'/[decimal]'7976')

function Get-Gap([pscustomobject]$ConsensusPeriod,[pscustomobject]$OutcomePeriod) {
    $gap=$ConsensusPeriod.NetIncome-$OutcomePeriod.NetIncome
    $netMargin=$OutcomePeriod.NetIncome/$OutcomePeriod.Revenue
    $scale=($ConsensusPeriod.Revenue-$OutcomePeriod.Revenue)*$netMargin
    $basis=$annualizedExcessAssetInterest
    $margin=$gap-$basis-$scale
    [pscustomobject]@{ Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; OutcomeNetMargin=$netMargin }
}
$gapP1=Get-Gap $consensusP1 $o2P1
$gapP2=Get-Gap $consensusP2 $o2P2

# Direct two-period PV diagnostics if consensus NI replaced model NI and all later cash
# flows and non-NI bridge lines were held unchanged. These are not adopted valuations.
$o2TwoPeriodEffect=(($gapP1.Gap/(DF $r 1))+($gapP2.Gap/(DF $r 2)))/$correctedShares
$weightedGap1=$consensusP1.NetIncome-$weightedP1.NetIncome
$weightedGap2=$consensusP2.NetIncome-$weightedP2.NetIncome
$weightedTwoPeriodEffect=(($weightedGap1/(DF $r 1))+($weightedGap2/(DF $r 2)))/$correctedShares

# Approximate Morningstar's disclosed no-moat/10-year-explicit convention by forcing
# period-11 RONIC to r immediately, rather than retaining the refute model's five-year
# post-period-10 excess-return fade. This is a convention bridge, not Morningstar's model.
function Get-ImmediateNoMoatValue([pscustomobject]$Outcome,[pscustomobject]$Evaluation) {
    if (-not $Outcome.HasExcessReturnFade -or $Evaluation.Terminal.RONIC -le $r) {
        return $Evaluation.PerShare
    }
    $y10=$Evaluation.Rows[9]
    $stableRatio=(($Evaluation.Terminal.NOPAT10*$Outcome.Growth)/$r)/$y10.Revenue
    $revenue11=$y10.Revenue*([decimal]'1'+$Outcome.Growth)
    $netInvestment11=$revenue11*$stableRatio
    $netBorrowing11=$correctedL*$netInvestment11
    $ebit11=$revenue11*($y10.EBIT/$y10.Revenue)
    $pretax11=$ebit11-$y10.ClosingDebt*$refiRate
    $tax11=if($pretax11 -gt 0){$pretax11*$y10.TaxRate}else{[decimal]'0'}
    $fcfe11=($pretax11-$tax11)-$netInvestment11+$netBorrowing11
    $tv10=$fcfe11/($r-$Outcome.Growth)
    $terminalPV=$tv10/(DF $r 10)
    $unfloored=($Evaluation.ExplicitPV+$terminalPV+$excessAssets)/$correctedShares
    if($unfloored -lt 0){ return [decimal]'0' }
    return $unfloored
}

$noMoat=@{}
$weightedNoMoat=[decimal]'0'
foreach($o in $outcomes){
    $v=Get-ImmediateNoMoatValue $o $results.R6[$o.ID]
    $noMoat[$o.ID]=$v
    $weightedNoMoat += $o.Probability*$v
}
$noMoat.O5=[decimal]'0'
$weightedNoMoat += $probO5*$noMoat.O5
$correctedWeighted=Weighted 'R6'
$noMoatEffect=$weightedNoMoat-$correctedWeighted

# Calendar-FY2028 operating-cash-cost check. Cash cost = COGS + R&D + SG&A - SBC - D&A.
# Period 2/3 inputs come from the model's schedules; 319/365 of period 2 plus 46/365 of
# period 3 maps the rolling schedules back onto calendar 2028.
$cashCostInputs=@{
    O1P2=[pscustomobject]@{Revenue=[decimal]'3700';COGS=[decimal]'1221';RD=[decimal]'2454.8';SGA=[decimal]'1002.7';SBC=[decimal]'390';DA=[decimal]'277.5'}
    O1P3=[pscustomobject]@{Revenue=[decimal]'4600';COGS=[decimal]'1426';RD=[decimal]'2409.8';SGA=[decimal]'1032.8';SBC=[decimal]'380';DA=[decimal]'322'}
    O2P2=[pscustomobject]@{Revenue=[decimal]'3400';COGS=[decimal]'1156';RD=[decimal]'2456.6';SGA=[decimal]'1003.4';SBC=[decimal]'390';DA=[decimal]'255'}
    O2P3=[pscustomobject]@{Revenue=[decimal]'3900';COGS=[decimal]'1248';RD=[decimal]'2335.6';SGA=[decimal]'1001.0';SBC=[decimal]'375';DA=[decimal]'253.5'}
    O3P2=[pscustomobject]@{Revenue=[decimal]'2850';COGS=[decimal]'1026';RD=[decimal]'2006.4';SGA=[decimal]'944.2';SBC=[decimal]'360';DA=[decimal]'228'}
    O3P3=[pscustomobject]@{Revenue=[decimal]'3000';COGS=[decimal]'1050';RD=[decimal]'1775.4';SGA=[decimal]'914.6';SBC=[decimal]'340';DA=[decimal]'210'}
}
function Get-CashCost([pscustomobject]$x){$x.COGS+$x.RD+$x.SGA-$x.SBC-$x.DA}
function Get-FY2028CashCheck([pscustomobject]$p2,[pscustomobject]$p3){
    $rev=$p2.Revenue*([decimal]'319'/[decimal]'365')+$p3.Revenue*([decimal]'46'/[decimal]'365')
    $cost=(Get-CashCost $p2)*([decimal]'319'/[decimal]'365')+(Get-CashCost $p3)*([decimal]'46'/[decimal]'365')
    [pscustomobject]@{Revenue=$rev;CashCost=$cost;CashCostSurplus=$rev-$cost}
}
$o1FY2028Cash=Get-FY2028CashCheck $cashCostInputs.O1P2 $cashCostInputs.O1P3
$o2FY2028Cash=Get-FY2028CashCheck $cashCostInputs.O2P2 $cashCostInputs.O2P3
$o3FY2028Cash=Get-FY2028CashCheck $cashCostInputs.O3P2 $cashCostInputs.O3P3

Write-Output 'CONSENSUS INPUTS AND IMPLIED Q4'
Write-Output ("Q4-2026 implied|Revenue={0:N6}|NI={1:N6}" -f $impliedQ42026.Revenue,$impliedQ42026.NetIncome)
Write-Output 'REBASED CONSENSUS AND MODEL'
foreach($entry in @(
    [pscustomobject]@{Period=1;Series='Consensus';X=$consensusP1},
    [pscustomobject]@{Period=1;Series='Probability-weighted model';X=$weightedP1},
    [pscustomobject]@{Period=1;Series='O2 Melanoma Franchise';X=$o2P1},
    [pscustomobject]@{Period=2;Series='Consensus';X=$consensusP2},
    [pscustomobject]@{Period=2;Series='Probability-weighted model';X=$weightedP2},
    [pscustomobject]@{Period=2;Series='O2 Melanoma Franchise';X=$o2P2}
)){
    Write-Output ("P{0}|{1}|Revenue={2:N6}|NI={3:N6}|EPS={4:N8}" -f $entry.Period,$entry.Series,$entry.X.Revenue,$entry.X.NetIncome,($entry.X.NetIncome/$correctedShares))
}
Write-Output 'GAPS CONSENSUS MINUS O2'
Write-Output ("P1|Gap={0:N6}|Basis={1:N6}|Scale={2:N6}|Margin={3:N6}|O2Margin={4:P8}" -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin,$gapP1.OutcomeNetMargin)
Write-Output ("P2|Gap={0:N6}|Basis={1:N6}|Scale={2:N6}|Margin={3:N6}|O2Margin={4:P8}" -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin,$gapP2.OutcomeNetMargin)
Write-Output ("Two-period direct NI effect|O2={0:N8}|Weighted={1:N8}" -f $o2TwoPeriodEffect,$weightedTwoPeriodEffect)
Write-Output 'MORNINGSTAR NO-MOAT CONVENTION DIAGNOSTIC'
foreach($id in @('O1','O2','O3','O4','O5')){Write-Output ("{0}|PerShare={1:N8}" -f $id,$noMoat[$id])}
Write-Output ("Weighted|Before={0:N8}|After={1:N8}|Effect={2:N8}" -f $correctedWeighted,$weightedNoMoat,$noMoatEffect)
Write-Output 'FY2028 CASH-BREAK-EVEN CHECK'
Write-Output ("O1|Revenue={0:N6}|CashCost={1:N6}|Surplus={2:N6}" -f $o1FY2028Cash.Revenue,$o1FY2028Cash.CashCost,$o1FY2028Cash.CashCostSurplus)
Write-Output ("O2|Revenue={0:N6}|CashCost={1:N6}|Surplus={2:N6}" -f $o2FY2028Cash.Revenue,$o2FY2028Cash.CashCost,$o2FY2028Cash.CashCostSurplus)
Write-Output ("O3|Revenue={0:N6}|CashCost={1:N6}|Surplus={2:N6}" -f $o3FY2028Cash.Revenue,$o3FY2028Cash.CashCost,$o3FY2028Cash.CashCostSurplus)
