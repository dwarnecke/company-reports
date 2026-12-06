Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# INTC compare stage. All monetary values are USD millions except per-share values.
# The script reads the prior model and independent refute calculations, then states
# all new outside inputs explicitly so the date alignment can be changed and rerun.

[decimal]$OldShares = 5378
[decimal]$CorrectedShares = 5440
[decimal]$R = 0.0956
[decimal]$L = [decimal]50134 / [decimal]142040
[decimal]$Q4Days = 91
[decimal]$FutureQ4_2026Days = 41
[decimal]$RemainingQ4Days = 51
[decimal]$IntelFiscalYearDays = 364

# Management NCI outlook in the Q3 2026 prepared remarks.
[decimal]$Q4_2026_NCI = 250
[decimal]$FY2027_NCI = 1100
[decimal]$FY2028_NCI = 1100
[decimal]$Period1TargetNCI = $Q4_2026_NCI * $FutureQ4_2026Days / $Q4Days + $FY2027_NCI * (($Q4Days * 3) + $RemainingQ4Days) / $IntelFiscalYearDays
[decimal]$Period2TargetNCI = $FY2027_NCI * ($Q4Days - $RemainingQ4Days) / $IntelFiscalYearDays + $FY2028_NCI * (($Q4Days * 3) + $RemainingQ4Days) / $IntelFiscalYearDays

# MarketScreener quarterly consensus, retrieved 2026-11-15. Q4 2028 is the
# annual 2028 estimate less the first three displayed quarterly estimates.
$ConsensusQuarter = [ordered]@{
    Q4_2026 = [ordered]@{ Revenue=[decimal]15618; NetIncome=[decimal]979.5 }
    Q1_2027 = [ordered]@{ Revenue=[decimal]15367; NetIncome=[decimal]1009 }
    Q2_2027 = [ordered]@{ Revenue=[decimal]16345; NetIncome=[decimal]1517 }
    Q3_2027 = [ordered]@{ Revenue=[decimal]17931; NetIncome=[decimal]2199 }
    Q4_2027 = [ordered]@{ Revenue=[decimal]19123; NetIncome=[decimal]2569 }
    Q1_2028 = [ordered]@{ Revenue=[decimal]18878; NetIncome=[decimal]2326 }
    Q2_2028 = [ordered]@{ Revenue=[decimal]19954; NetIncome=[decimal]2777 }
    Q3_2028 = [ordered]@{ Revenue=[decimal]21332; NetIncome=[decimal]3388 }
    Q4_2028 = [ordered]@{ Revenue=([decimal]83771-18878-19954-21332); NetIncome=([decimal]12982-2326-2777-3388) }
}
$ConsensusAnnual = [ordered]@{
    FY2026 = [ordered]@{ Revenue=[decimal]61741; NetIncome=[decimal](-10594) }
    FY2027 = [ordered]@{ Revenue=[decimal]69132; NetIncome=[decimal]7350 }
    FY2028 = [ordered]@{ Revenue=[decimal]83771; NetIncome=[decimal]12982 }
}

[decimal]$DecimalTest = [decimal]0.1 + [decimal]0.2
if ($DecimalTest -ne [decimal]0.3) { throw 'Decimal arithmetic test failed.' }
if ($Period2TargetNCI -ne [decimal]1100) { throw "Period 2 NCI rebase failed: $Period2TargetNCI" }

# Capture the model's first two periods before the refute script replaces globals.
. .\03-model-dcf.ps1 | Out-Null
$ModelRows = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) { $ModelRows[$id] = @($Results[$id].Base.Rows) }
$ModelRows['O5'] = @($O5.Rows)

# Load the independently restated cases and terminal checks from the refute stage.
. .\04-refute-check.ps1 | Out-Null

$Probabilities = [ordered]@{ O1=[decimal]0.18; O2=[decimal]0.32; O3=[decimal]0.25; O4=[decimal]0.20; O5=[decimal]0.05 }
$Names = [ordered]@{ O1='External scale'; O2='Product engine'; O3='Fab-lite reset'; O4='Capital drag'; O5='Forced restructuring' }

# Reproduce the refute-stage corrected values: O2 and O3 terminal RONIC is
# capped at r. O1 and O4 already earn less than r at the margin.
$RefuteValues = [ordered]@{}
$RefuteValues.O1 = $Checks.O1.PerShare
$RefuteValues.O2 = $Checks.O2.PerShare - (1-$L) * (($Checks.O2.TerminalNOPAT*$Checks.O2.G/$R)-$Checks.O2.TerminalNetInv) / ($R-$Checks.O2.G) / $Checks.O2.Discount10 / $OldShares
$RefuteValues.O3 = $Checks.O3.PerShare - (1-$L) * (($Checks.O3.TerminalNOPAT*$Checks.O3.G/$R)-$Checks.O3.TerminalNetInv) / ($R-$Checks.O3.G) / $Checks.O3.Discount10 / $OldShares
$RefuteValues.O4 = $Checks.O4.PerShare
$RefuteValues.O5 = [decimal]0

# Replace the unsupported percentage-of-consolidated-income NCI charge in the
# first two periods with Intel's disclosed 2027/2028 outlook. This is applied to
# operating outcomes only; the forced-restructuring path has different claims.
$NciEffectsOldShares = [ordered]@{}
$NciAdjustedValuesOldShares = [ordered]@{}
$NciAdditions = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$modelNci1 = $ModelRows[$id][0].NCI
    [decimal]$modelNci2 = $ModelRows[$id][1].NCI
    [decimal]$add1 = $Period1TargetNCI - $modelNci1
    [decimal]$add2 = $Period2TargetNCI - $modelNci2
    [decimal]$df1 = 1 + $R
    [decimal]$df2 = $df1 * (1 + $R)
    [decimal]$effect = (-$add1/$df1 - $add2/$df2) / $OldShares
    $NciAdditions[$id] = [pscustomobject]@{ Add1=$add1; Add2=$add2; Model1=$modelNci1; Model2=$modelNci2 }
    $NciEffectsOldShares[$id] = $effect
    $NciAdjustedValuesOldShares[$id] = $RefuteValues[$id] + $effect
}
$NciEffectsOldShares.O5 = [decimal]0
$NciAdjustedValuesOldShares.O5 = [decimal]0

# Correct the share denominator after the NCI correction.
$FinalValues = [ordered]@{}
$ShareEffects = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4','O5')) {
    [decimal]$final = $NciAdjustedValuesOldShares[$id] * $OldShares / $CorrectedShares
    $FinalValues[$id] = $final
    $ShareEffects[$id] = $final - $NciAdjustedValuesOldShares[$id]
}

[decimal]$RefuteWeighted = 0
[decimal]$NciAdjustedWeightedOldShares = 0
[decimal]$FinalWeighted = 0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $RefuteWeighted += $Probabilities[$id] * $RefuteValues[$id]
    $NciAdjustedWeightedOldShares += $Probabilities[$id] * $NciAdjustedValuesOldShares[$id]
    $FinalWeighted += $Probabilities[$id] * $FinalValues[$id]
}

function Rebase-Period([string]$field, [int]$period) {
    if ($period -eq 1) {
        return $ConsensusQuarter.Q4_2026[$field] * $FutureQ4_2026Days / $Q4Days +
            $ConsensusQuarter.Q1_2027[$field] + $ConsensusQuarter.Q2_2027[$field] + $ConsensusQuarter.Q3_2027[$field] +
            $ConsensusQuarter.Q4_2027[$field] * $RemainingQ4Days / $Q4Days
    }
    if ($period -eq 2) {
        return $ConsensusQuarter.Q4_2027[$field] * ($Q4Days-$RemainingQ4Days) / $Q4Days +
            $ConsensusQuarter.Q1_2028[$field] + $ConsensusQuarter.Q2_2028[$field] + $ConsensusQuarter.Q3_2028[$field] +
            $ConsensusQuarter.Q4_2028[$field] * $RemainingQ4Days / $Q4Days
    }
    throw "Unsupported period $period"
}

$ConsensusPeriods = [ordered]@{}
foreach ($p in 1..2) {
    [decimal]$rev = Rebase-Period 'Revenue' $p
    [decimal]$ni = Rebase-Period 'NetIncome' $p
    $ConsensusPeriods[$p] = [pscustomobject]@{ Revenue=$rev; NetIncome=$ni; EPS=$ni/$CorrectedShares }
}

# Probability-weighted model and highest-probability O2, after the NCI correction.
$ModelPeriods = [ordered]@{}
$O2Periods = [ordered]@{}
foreach ($p in 1..2) {
    [decimal]$weightedRev = 0
    [decimal]$weightedNi = 0
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        [decimal]$rev = $ModelRows[$id][$p-1].Revenue
        [decimal]$ni = $ModelRows[$id][$p-1].NetIncomeCommon
        if ($id -ne 'O5') { $ni -= $(if ($p -eq 1) { $NciAdditions[$id].Add1 } else { $NciAdditions[$id].Add2 }) }
        $weightedRev += $Probabilities[$id] * $rev
        $weightedNi += $Probabilities[$id] * $ni
    }
    $ModelPeriods[$p] = [pscustomobject]@{ Revenue=$weightedRev; NetIncome=$weightedNi; EPS=$weightedNi/$CorrectedShares }
    [decimal]$o2Ni = $ModelRows.O2[$p-1].NetIncomeCommon - $(if ($p -eq 1) { $NciAdditions.O2.Add1 } else { $NciAdditions.O2.Add2 })
    $O2Periods[$p] = [pscustomobject]@{ Revenue=$ModelRows.O2[$p-1].Revenue; NetIncome=$o2Ni; EPS=$o2Ni/$CorrectedShares }
}

# Gap decomposition. No quantified basis adjustment is available because the
# aggregator does not disclose investment income or other below-EBIT components.
$Gaps = [ordered]@{}
foreach ($p in 1..2) {
    [decimal]$gap = $ConsensusPeriods[$p].NetIncome - $O2Periods[$p].NetIncome
    [decimal]$basis = 0
    [decimal]$o2Margin = $O2Periods[$p].NetIncome / $O2Periods[$p].Revenue
    [decimal]$scale = ($ConsensusPeriods[$p].Revenue - $O2Periods[$p].Revenue) * $o2Margin
    [decimal]$margin = $gap - $basis - $scale
    $Gaps[$p] = [pscustomobject]@{ Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; Check=$basis+$scale+$margin-$gap }
    if ([math]::Abs([double]$Gaps[$p].Check) -gt 0.000001) { throw "Gap $p does not add" }
}

# Diagnostic bridge to the detailed January 2026 Morningstar method. The current
# October 2026 $85 report does not disclose updated discount or share inputs.
[decimal]$SavedR = $R
$R = [decimal]0.09
$LowRateChecks = [ordered]@{}
foreach ($c in $Cases) { $LowRateChecks[$c.ID] = Check-OperatingCase $c }
$LowRateValues = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$v = $LowRateChecks[$id].PerShare
    if ($id -in @('O2','O3')) {
        [decimal]$fixedBaseNetInvestment = $Checks[$id].TerminalNOPAT * $Checks[$id].G / $SavedR
        [decimal]$extraAtLowRate = $fixedBaseNetInvestment - $LowRateChecks[$id].TerminalNetInv
        $v -= (1-$L) * $extraAtLowRate / ($R-$LowRateChecks[$id].G) / $LowRateChecks[$id].Discount10 / $OldShares
    }
    [decimal]$df1 = 1 + $R
    [decimal]$df2 = $df1 * (1 + $R)
    [decimal]$nciEffect = (-$NciAdditions[$id].Add1/$df1 - $NciAdditions[$id].Add2/$df2) / $OldShares
    $LowRateValues[$id] = ($v + $nciEffect) * $OldShares / $CorrectedShares
}
$LowRateValues.O5 = [decimal]0
[decimal]$LowRateWeighted = 0
foreach ($id in @('O1','O2','O3','O4','O5')) { $LowRateWeighted += $Probabilities[$id] * $LowRateValues[$id] }
$R = $SavedR

# January Morningstar used a terminal RONIC equal to its 8.5% WACC. Apply that
# terminal convention while holding every other refute-stage driver fixed.
[decimal]$MorningstarTerminalReturn = 0.085
$TerminalReturnEffects = [ordered]@{}
[decimal]$TerminalReturnWeightedEffect = 0
foreach ($id in @('O1','O2','O3','O4')) {
    $z = $Checks[$id]
    [decimal]$startInvestment = if ($id -in @('O2','O3')) { $z.TerminalNOPAT*$z.G/$SavedR } else { $z.TerminalNetInv }
    [decimal]$required = $z.TerminalNOPAT*$z.G/$MorningstarTerminalReturn
    [decimal]$effect = -(1-$L)*($required-$startInvestment)/($SavedR-$z.G)/$z.Discount10/$CorrectedShares
    $TerminalReturnEffects[$id] = $effect
    $TerminalReturnWeightedEffect += $Probabilities[$id] * $effect
}
$TerminalReturnEffects.O5 = [decimal]0

[decimal]$JanuaryMorningstarShares = 5100
[decimal]$JanuaryShareDiagnostic = $FinalWeighted*$CorrectedShares/$JanuaryMorningstarShares

# Current QSILabs method diagnostics. Its FCFF WACC cannot be inserted into an
# FCFE model, so the compatible rate comparison uses its disclosed 15.4% cost
# of equity. Its explicit forecast ends in 2035, one period before this model.
$R = [decimal]0.154
$QsiRateChecks = [ordered]@{}
foreach ($c in $Cases) { $QsiRateChecks[$c.ID] = Check-OperatingCase $c }
$QsiRateValues = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$v = $QsiRateChecks[$id].PerShare
    if ($id -in @('O2','O3')) {
        [decimal]$fixedBaseNetInvestment = $Checks[$id].TerminalNOPAT * $Checks[$id].G / $SavedR
        [decimal]$extraAtQsiRate = $fixedBaseNetInvestment - $QsiRateChecks[$id].TerminalNetInv
        $v -= (1-$L) * $extraAtQsiRate / ($R-$QsiRateChecks[$id].G) / $QsiRateChecks[$id].Discount10 / $OldShares
    }
    [decimal]$df1 = 1 + $R
    [decimal]$df2 = $df1 * (1 + $R)
    [decimal]$nciEffect = (-$NciAdditions[$id].Add1/$df1 - $NciAdditions[$id].Add2/$df2) / $OldShares
    [decimal]$candidate = ($v + $nciEffect) * $OldShares / $CorrectedShares
    $QsiRateValues[$id] = if ($candidate -gt 0) { $candidate } else { [decimal]0 }
}
$QsiRateValues.O5 = [decimal]0
[decimal]$QsiRateWeighted = 0
foreach ($id in @('O1','O2','O3','O4','O5')) { $QsiRateWeighted += $Probabilities[$id] * $QsiRateValues[$id] }
$R = $SavedR

function Get-Period9Value([System.Collections.IDictionary]$c) {
    $z = $Checks[$c.ID]
    [decimal]$df = 1
    [decimal]$pv = 0
    for ($i=0; $i -lt 9; $i++) {
        $df *= (1+$SavedR)
        $pv += $z.Rows[$i].FCFE/$df
    }
    $last = $z.Rows[8]
    [int]$ix = 8
    [decimal]$termRev = $last.Revenue*(1+$c.g)
    [decimal]$termEbit = $termRev*($c.GM[$ix]-$c.Op[$ix])
    [decimal]$termNopat = $termEbit*(1-$c.Tax[$ix])
    [decimal]$termInterest = $last.Debt*$InterestRates[$ix]
    [decimal]$termPretax = $termEbit-$termInterest
    [decimal]$termTax = if ($termPretax -gt 0) { $termPretax*$c.Tax[$ix] } else { 0 }
    [decimal]$termConNI = $termPretax-$termTax
    [decimal]$termNI = $termConNI-$(if($termConNI-gt 0){$termConNI*$NciShare}else{[decimal]0})
    [decimal]$termDA = $termRev*$c.DA[$ix]
    [decimal]$termCap = $termRev*$c.Cap[$ix]
    [decimal]$termDwc = $c.WC[$ix]*($termRev-$last.Revenue)
    [decimal]$termOther = $termRev*$c.Other[$ix]
    [decimal]$termNetInv = $termCap-$termDA+$termDwc+$termOther
    if ($c.ID -in @('O2','O3')) { $termNetInv=$termNopat*$c.g/$SavedR }
    [decimal]$termFcfe = $termNI-(1-$L)*$termNetInv
    [decimal]$equity = $pv+$termFcfe/($SavedR-$c.g)/$df+$ExcessAssets
    [decimal]$nciPv = -$NciAdditions[$c.ID].Add1/(1+$SavedR)-$NciAdditions[$c.ID].Add2/((1+$SavedR)*(1+$SavedR))
    [decimal]$candidate = ($equity+$nciPv)/$CorrectedShares
    return $(if($candidate-gt 0){$candidate}else{[decimal]0})
}

$Period9Values = [ordered]@{}
[decimal]$Period9Weighted = 0
foreach ($c in $Cases) {
    $Period9Values[$c.ID] = Get-Period9Value $c
    $Period9Weighted += $c.P*$Period9Values[$c.ID]
}
$Period9Values.O5=[decimal]0

# QSILabs uses 2.5% terminal growth for all paths. Only O4 differs from the
# model, so change its terminal growth alone and leave its schedule untouched.
$O4Case = $Cases | Where-Object { $_.ID -eq 'O4' }
[decimal]$O4SavedG = $O4Case.g
$O4Case.g = [decimal]0.025
$O4QsiGrowthCheck = Check-OperatingCase $O4Case
$O4Case.g = $O4SavedG
[decimal]$O4NciEffect = $NciEffectsOldShares.O4
[decimal]$O4QsiGrowthValue = ($O4QsiGrowthCheck.PerShare+$O4NciEffect)*$OldShares/$CorrectedShares
if ($O4QsiGrowthValue -lt 0) { $O4QsiGrowthValue=0 }
[decimal]$QsiGrowthWeightedEffect = $Probabilities.O4*($O4QsiGrowthValue-$FinalValues.O4)

[decimal]$QsiShares = 5505
[decimal]$QsiShareDiagnostic = $FinalWeighted*$CorrectedShares/$QsiShares

Write-Output "DECIMAL=$DecimalTest"
Write-Output ("NCI targets|P1={0:F6}|P2={1:F6}" -f $Period1TargetNCI,$Period2TargetNCI)
Write-Output ("VALUES|Outcome|Refute|NCI effect at 5,378 shares|After NCI|Share effect|Final at 5,440 shares")
foreach ($id in @('O1','O2','O3','O4','O5')) {
    Write-Output ("VALUES|{0}|{1:F9}|{2:F9}|{3:F9}|{4:F9}|{5:F9}" -f $id,$RefuteValues[$id],$NciEffectsOldShares[$id],$NciAdjustedValuesOldShares[$id],$ShareEffects[$id],$FinalValues[$id])
}
Write-Output ("WEIGHTED|Refute={0:F9}|AfterNCI={1:F9}|Final={2:F9}|NCI effect={3:F9}|Share effect={4:F9}" -f $RefuteWeighted,$NciAdjustedWeightedOldShares,$FinalWeighted,($NciAdjustedWeightedOldShares-$RefuteWeighted),($FinalWeighted-$NciAdjustedWeightedOldShares))
Write-Output "NCI detail|Outcome|Model P1|Target P1|Addition P1|Model P2|Target P2|Addition P2"
foreach ($id in @('O1','O2','O3','O4')) {
    $n = $NciAdditions[$id]
    Write-Output ("NCI|{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}|{5:F6}|{6:F6}" -f $id,$n.Model1,$Period1TargetNCI,$n.Add1,$n.Model2,$Period2TargetNCI,$n.Add2)
}
Write-Output "CONSENSUS|Period|Series|Revenue|Net income|EPS"
foreach ($p in 1..2) {
    foreach ($s in @('Consensus','Probability-weighted model','O2 Product engine')) {
        $z = if ($s -eq 'Consensus') { $ConsensusPeriods[$p] } elseif ($s -eq 'Probability-weighted model') { $ModelPeriods[$p] } else { $O2Periods[$p] }
        Write-Output ("CONSENSUS|{0}|{1}|{2:F6}|{3:F6}|{4:F9}" -f $p,$s,$z.Revenue,$z.NetIncome,$z.EPS)
    }
}
Write-Output ("CONSENSUS-CHECK|FY2026 annual less filed YTD|Q4 revenue={0:F6}|Q4 NI={1:F6}|quarter-table differences revenue={2:F6}|NI={3:F6}" -f ($ConsensusAnnual.FY2026.Revenue-46218),($ConsensusAnnual.FY2026.NetIncome-(-11441)),($ConsensusQuarter.Q4_2026.Revenue-($ConsensusAnnual.FY2026.Revenue-46218)),($ConsensusQuarter.Q4_2026.NetIncome-($ConsensusAnnual.FY2026.NetIncome-(-11441))))
Write-Output ("CONSENSUS-CHECK|FY2027 quarterly sum less annual|revenue={0:F6}|NI={1:F6}" -f (($ConsensusQuarter.Q1_2027.Revenue+$ConsensusQuarter.Q2_2027.Revenue+$ConsensusQuarter.Q3_2027.Revenue+$ConsensusQuarter.Q4_2027.Revenue)-$ConsensusAnnual.FY2027.Revenue),(($ConsensusQuarter.Q1_2027.NetIncome+$ConsensusQuarter.Q2_2027.NetIncome+$ConsensusQuarter.Q3_2027.NetIncome+$ConsensusQuarter.Q4_2027.NetIncome)-$ConsensusAnnual.FY2027.NetIncome))
Write-Output ("GUIDANCE-CHECK|Q4 GAAP EPS 0.10 times 5,440 shares|NI={0:F6}|consensus quarter NI difference={1:F6}" -f ([decimal]0.10*$CorrectedShares),($ConsensusQuarter.Q4_2026.NetIncome-[decimal]0.10*$CorrectedShares))
Write-Output "GAPS|Period|Gap|Basis|Scale|Margin|Check"
foreach ($p in 1..2) { $z=$Gaps[$p]; Write-Output ("GAPS|{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}|{5:F9}" -f $p,$z.Gap,$z.Basis,$z.Scale,$z.Margin,$z.Check) }
Write-Output ("BRIDGE|January Morningstar cost equity 9.0%|new weighted={0:F9}|effect={1:F9}" -f $LowRateWeighted,($LowRateWeighted-$FinalWeighted))
Write-Output ("BRIDGE|January Morningstar terminal RONIC 8.5%|effect={0:F9}" -f $TerminalReturnWeightedEffect)
foreach ($id in @('O1','O2','O3','O4','O5')) { Write-Output ("BRIDGE-RONIC|{0}|effect={1:F9}" -f $id,$TerminalReturnEffects[$id]) }
Write-Output ("BRIDGE|January Morningstar 5,100 shares|new weighted={0:F9}|effect={1:F9}" -f $JanuaryShareDiagnostic,($JanuaryShareDiagnostic-$FinalWeighted))
Write-Output ("BRIDGE|QSILabs cost equity 15.4%|new weighted={0:F9}|effect={1:F9}" -f $QsiRateWeighted,($QsiRateWeighted-$FinalWeighted))
Write-Output ("BRIDGE|QSILabs terminal after 2035 / model period 9|new weighted={0:F9}|effect={1:F9}" -f $Period9Weighted,($Period9Weighted-$FinalWeighted))
Write-Output ("BRIDGE|QSILabs common terminal growth 2.5%|new weighted={0:F9}|effect={1:F9}" -f ($FinalWeighted+$QsiGrowthWeightedEffect),$QsiGrowthWeightedEffect)
Write-Output ("BRIDGE|QSILabs 5,505 shares|new weighted={0:F9}|effect={1:F9}" -f $QsiShareDiagnostic,($QsiShareDiagnostic-$FinalWeighted))
