$ErrorActionPreference = 'Stop'

# XOM compare-stage calculations. USD millions except per-share data.
# The corrected Refute-stage model is imported so every comparison uses the
# corrected schedules and probabilities rather than the superseded Model values.
. .\04-refute-recompute.ps1 | Out-Null

$originalR = $r
$outsideRate = [decimal]0.085
$outsideTerminalG = [decimal]0.025

# Simply Wall St / S&P Global Market Intelligence consensus, page last updated
# 2026-11-15 01:59 UTC and forecast table observed 2026-11-15.
$consensus = [ordered]@{
    FY2026 = [ordered]@{ Revenue=[decimal]433478; NetIncome=[decimal]53310 }
    FY2027 = [ordered]@{ Revenue=[decimal]434970; NetIncome=[decimal]52865 }
    FY2028 = [ordered]@{ Revenue=[decimal]410550; NetIncome=[decimal]45619 }
}
$stubDays = [decimal]46

function Rebase-Period([int]$firstYear,[int]$secondYear,[decimal]$firstYearDays,[decimal]$secondYearDays,[decimal]$secondYearIncludedDays) {
    $firstKey="FY$firstYear"
    $secondKey="FY$secondYear"
    $rev = $stubDays/$firstYearDays*$consensus[$firstKey].Revenue + $secondYearIncludedDays/$secondYearDays*$consensus[$secondKey].Revenue
    $ni = $stubDays/$firstYearDays*$consensus[$firstKey].NetIncome + $secondYearIncludedDays/$secondYearDays*$consensus[$secondKey].NetIncome
    [pscustomobject]@{ Revenue=$rev; NetIncome=$ni; EPS=$ni/$shares }
}

$consensusP1 = Rebase-Period 2026 2027 365 365 319
$consensusP2 = Rebase-Period 2027 2028 365 366 320

function Model-Period([int]$rowIndex) {
    $revenue=[decimal]0
    $ni=[decimal]0
    for($i=0;$i -lt $fullyCorrected.Count;$i++) {
        $id=$fullyCorrected[$i].Id
        $p=$probabilities[$id]
        $revenue += $p*$fullyCorrected[$i].Rows[$rowIndex].Revenue
        $ni += $p*$fullyCorrected[$i].Rows[$rowIndex].NI
    }
    [pscustomobject]@{ Revenue=$revenue; NetIncome=$ni; EPS=$ni/$shares }
}

$weightedP1 = Model-Period 0
$weightedP2 = Model-Period 1
$o1P1 = $fullyCorrected[0].Rows[0]
$o1P2 = $fullyCorrected[0].Rows[1]

function Gap-Parts($consensusPeriod,$o1Period) {
    $gap = $consensusPeriod.NetIncome-$o1Period.NI
    $margin = $o1Period.NI/$o1Period.Revenue
    $scale = ($consensusPeriod.Revenue-$o1Period.Revenue)*$margin
    $jointBasisMarginResidual = $gap-$scale
    [pscustomobject]@{ Gap=$gap; Scale=$scale; JointBasisMarginResidual=$jointBasisMarginResidual; O1Margin=$margin }
}

$gapP1 = Gap-Parts $consensusP1 $o1P1
$gapP2 = Gap-Parts $consensusP2 $o1P2

# The FY2026 consensus can be checked against filed nine-month results. This is
# not a forecast adjustment; it only exposes the Q4 amount embedded in consensus.
$filed9mRevenue = [decimal]314319
$filed9mNi = [decimal]34121
$impliedQ4Revenue = $consensus.FY2026.Revenue-$filed9mRevenue
$impliedQ4Ni = $consensus.FY2026.NetIncome-$filed9mNi

function Weighted-Value($models) {
    $v=[decimal]0
    foreach($m in $models) { $v += $probabilities[$m.Id]*$m.PerShare }
    $v
}

$baseWeighted = Weighted-Value $fullyCorrected

# Diagnostic 1: retain every corrected operating driver but use the outside
# DCF's 8.5% discount rate. This is not applied to the policy model.
$r = $outsideRate
$outsideRateCases=@()
foreach($d in $defs) { $outsideRateCases += Run-Dcf $d $true ($d.Id -eq 'O2') }
$outsideRateWeighted = Weighted-Value $outsideRateCases
$r = $originalR

# Diagnostic 2: retain the corrected ten-year paths and r, but change terminal
# growth alone to the outside DCF's 2.5%. Period 10 is unchanged.
function Revalue-TerminalGrowth($m,$d,[decimal]$newG) {
    $last=$m.Rows[-1]
    $terminalGross=[decimal]0
    $terminalSegmentPretax=[decimal]0
    foreach($s in $segmentNames) {
        $rv=$last.("Seg$s")*([decimal]1+$newG)
        $terminalGross += $rv
        $terminalSegmentPretax += $rv*$last.("M$s")
    }
    $corpP10=$corporateRevenue0
    for($p=2;$p -le 10;$p++) { $corpP10 *= ([decimal]1+$d.G) }
    $terminalRevenue=$terminalGross*([decimal]1-$eliminationRate)+$corpP10*([decimal]1+$newG)
    $terminalCorpCost=$terminalRevenue*$last.CorpRatio
    $terminalInterest=$last.Debt*$interestRates[-1]
    $terminalPretax=$terminalSegmentPretax-$terminalCorpCost-$terminalInterest
    $terminalTax=(Pos $terminalPretax)*$last.TaxRate
    $terminalAfterTax=$terminalPretax-$terminalTax
    $terminalNci=(Pos $terminalAfterTax)*[decimal]0.038
    $terminalNi=$terminalAfterTax-$terminalNci
    $terminalDa=$terminalRevenue*$last.DARatio
    $terminalNwc=$terminalRevenue*$last.WCRatio
    $terminalWc=$terminalNwc-$last.NWC
    $terminalOther=$terminalRevenue*$last.OtherRatio
    if($d.Id -eq 'O2') {
        $terminalCapex=$terminalRevenue*$d.Capex7
    } else {
        $terminalCapex=$terminalDa+$newG*$last.IC-$terminalWc-$terminalOther
    }
    $terminalNetInv=$terminalCapex-$terminalDa+$terminalWc+$terminalOther
    $terminalBorrow=$debtShare*$terminalNetInv
    $terminalOwner=$terminalNi+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalBorrow
    $pvTerminal=($terminalOwner/($originalR-$newG))/$last.DF
    $equity=$m.PVForecast+$pvTerminal+$excess
    if($equity -lt 0) { $equity=[decimal]0 }
    $equity/$shares
}

$outsideGValues=[ordered]@{}
$outsideGWeighted=[decimal]0
for($i=0;$i -lt $fullyCorrected.Count;$i++) {
    $m=$fullyCorrected[$i]
    $v=Revalue-TerminalGrowth $m $defs[$i] $outsideTerminalG
    $outsideGValues[$m.Id]=$v
    $outsideGWeighted += $probabilities[$m.Id]*$v
}

# Decimal arithmetic control required by the analytical policy.
$known=[decimal]100/([decimal]1+[decimal]0.10)
if((AbsD ($known-[decimal]'90.90909090909090909090909091')) -gt [decimal]'0.000000000001') { throw 'Decimal control failed' }

Write-Output 'CONTROL'
Write-Output ('100/1.10={0:N12}; probability sum={1:N12}' -f $known,(($probabilities.Values | Measure-Object -Sum).Sum))
Write-Output 'CONSENSUS REBASE'
Write-Output ('P1 consensus revenue {0:N3}; NI {1:N3}; EPS {2:N6}' -f $consensusP1.Revenue,$consensusP1.NetIncome,$consensusP1.EPS)
Write-Output ('P2 consensus revenue {0:N3}; NI {1:N3}; EPS {2:N6}' -f $consensusP2.Revenue,$consensusP2.NetIncome,$consensusP2.EPS)
Write-Output ('FY2026 consensus less filed 9M: implied Q4 revenue {0:N3}; NI {1:N3}' -f $impliedQ4Revenue,$impliedQ4Ni)
Write-Output 'MODEL COMPARISON'
Write-Output ('P1 weighted revenue {0:N3}; NI {1:N3}; EPS {2:N6}; O1 revenue {3:N3}; NI {4:N3}; EPS {5:N6}' -f $weightedP1.Revenue,$weightedP1.NetIncome,$weightedP1.EPS,$o1P1.Revenue,$o1P1.NI,($o1P1.NI/$shares))
Write-Output ('P2 weighted revenue {0:N3}; NI {1:N3}; EPS {2:N6}; O1 revenue {3:N3}; NI {4:N3}; EPS {5:N6}' -f $weightedP2.Revenue,$weightedP2.NetIncome,$weightedP2.EPS,$o1P2.Revenue,$o1P2.NI,($o1P2.NI/$shares))
Write-Output 'GAPS VERSUS O1'
Write-Output ('P1 NI gap {0:N3}; scale {1:N3}; joint basis/margin residual {2:N3}; O1 margin {3:N6}%' -f $gapP1.Gap,$gapP1.Scale,$gapP1.JointBasisMarginResidual,($gapP1.O1Margin*100))
Write-Output ('P2 NI gap {0:N3}; scale {1:N3}; joint basis/margin residual {2:N3}; O1 margin {3:N6}%' -f $gapP2.Gap,$gapP2.Scale,$gapP2.JointBasisMarginResidual,($gapP2.O1Margin*100))
Write-Output 'OUTSIDE-METHOD DIAGNOSTICS'
Write-Output ('Corrected weighted base {0:N12}; outside rate 8.5% {1:N12}; effect {2:+0.000000000000;-0.000000000000;0.000000000000}' -f $baseWeighted,$outsideRateWeighted,($outsideRateWeighted-$baseWeighted))
for($i=0;$i -lt $fullyCorrected.Count;$i++) {
    $id=$fullyCorrected[$i].Id
    Write-Output ('Rate {0}: {1:N12}; effect {2:+0.000000000000;-0.000000000000;0.000000000000}' -f $id,$outsideRateCases[$i].PerShare,($outsideRateCases[$i].PerShare-$fullyCorrected[$i].PerShare))
}
Write-Output ('Outside terminal g 2.5% weighted {0:N12}; effect {1:+0.000000000000;-0.000000000000;0.000000000000}' -f $outsideGWeighted,($outsideGWeighted-$baseWeighted))
for($i=0;$i -lt $fullyCorrected.Count;$i++) {
    $id=$fullyCorrected[$i].Id
    Write-Output ('Terminal g {0}: {1:N12}; effect {2:+0.000000000000;-0.000000000000;0.000000000000}' -f $id,$outsideGValues[$id],($outsideGValues[$id]-$fullyCorrected[$i].PerShare))
}
