# UnitedHealth Group refute-stage independent audit
# All monetary amounts are USD millions; rates are decimals; shares are millions.
# This script reuses only the model's disclosed driver objects, then rebuilds the
# statements, owner-cash bridge, balance sheet, discounting and terminal tail.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# PowerShell's built-in `RefDec` alias otherwise shadows the decimal helper below.
function RefDec([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function RDF([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    for ($j = 1; $j -le $period; $j++) { $factor *= ([decimal]1 + $rate) }
    return [decimal]1 / $factor
}
function RLerp([decimal]$a, [decimal]$b, [decimal]$w) { return $a + (($b - $a) * $w) }

# Required decimal test.
[decimal]$known = (RefDec '100') * ((RefDec '1') + (RefDec '0.10'))
if ($known -ne (RefDec '110')) { throw 'Decimal arithmetic test failed.' }

# Load the model's disclosed scenario-driver objects and reported constants without
# using its output schedules in the independent computation below.
. .\03-model-dcf.ps1 | Out-Null

function Recompute-Scenario($scenario, [bool]$holdFade = $false) {
    $auditRows = [System.Collections.Generic.List[object]]::new()
    $priorSegmentRevenue = @{}
    foreach ($segment in $segmentNames) { $priorSegmentRevenue[$segment] = [decimal]$baseSegmentRevenue[$segment] }

    # Operating statements from the disclosed segment growth and margin paths.
    for ($period = 1; $period -le 10; $period++) {
        $segmentRevenueNow = @{}
        $segmentMarginNow = @{}
        foreach ($segment in $segmentNames) {
            [decimal]$growth = RefDec $scenario.Growth[$segment][$period - 1]
            [decimal]$targetMargin = RefDec $scenario.Margin[$segment][$period - 1]
            if ($holdFade -and $period -gt 5) {
                $growth = RefDec $scenario.Growth[$segment][4]
                $targetMargin = RefDec $scenario.Margin[$segment][4]
            }
            if ($period -eq 1) {
                [decimal]$stubRevenuePart = [decimal]$baseSegmentRevenue[$segment] * (RefDec '46') / (RefDec '365')
                [decimal]$nextYearRevenue = [decimal]$baseSegmentRevenue[$segment] * ((RefDec '1') + $growth)
                [decimal]$nextYearRevenuePart = $nextYearRevenue * (RefDec '319') / (RefDec '365')
                $segmentRevenueNow[$segment] = $stubRevenuePart + $nextYearRevenuePart
                [decimal]$stubOperating = $stubRevenuePart * [decimal]$q4GuidanceSegmentMargin[$segment]
                [decimal]$nextOperating = $nextYearRevenuePart * $targetMargin
                $segmentMarginNow[$segment] = ($stubOperating + $nextOperating) / [decimal]$segmentRevenueNow[$segment]
            } else {
                $segmentRevenueNow[$segment] = [decimal]$priorSegmentRevenue[$segment] * ((RefDec '1') + $growth)
                $segmentMarginNow[$segment] = $targetMargin
            }
            $priorSegmentRevenue[$segment] = [decimal]$segmentRevenueNow[$segment]
        }

        [decimal]$grossSegmentRevenue = 0
        [decimal]$operatingIncome = 0
        foreach ($segment in $segmentNames) {
            $grossSegmentRevenue += [decimal]$segmentRevenueNow[$segment]
            $operatingIncome += [decimal]$segmentRevenueNow[$segment] * [decimal]$segmentMarginNow[$segment]
        }
        [decimal]$consolidatedRevenue = $grossSegmentRevenue * [decimal]$segmentRevenueCalibration
        $operatingIncome -= [decimal]$excessAssetIncome
        [decimal]$nopat = $operatingIncome * ((RefDec '1') - [decimal]$normalizedTaxRate)
        $auditRows.Add([pscustomobject]@{
            Period=$period; Revenue=$consolidatedRevenue; EBIT=$operatingIncome; NOPAT=$nopat
        })
    }

    # Rebuild reinvestment, funding and the operating balance sheet.
    $year10Operating = $auditRows[9]
    [decimal]$terminalRevenue = $year10Operating.Revenue * ((RefDec '1') + [decimal]$scenario.G)
    [decimal]$terminalNetInvestment = ([decimal]$scenario.G / [decimal]$scenario.TerminalRonic) * [decimal]$year10Operating.NOPAT
    [decimal]$terminalCapexRatio = if ($holdFade) { RLerp ([decimal]$scenario.CapexStart) ([decimal]$scenario.CapexEnd) (RefDec '0.444444444444444444') } else { [decimal]$scenario.CapexEnd }
    [decimal]$terminalOther = $terminalNetInvestment - ($terminalRevenue * ($terminalCapexRatio - [decimal]$scenario.DaEnd + [decimal]$scenario.WcEnd))
    [decimal]$terminalOtherRatio = $terminalOther / $terminalRevenue

    [decimal]$auditDebt = [decimal]$openingDebt
    [decimal]$auditIC = [decimal]$openingInvestedCapital
    [decimal]$auditNwc = [decimal]$openingOperatingNwc
    [decimal]$auditLongCapital = [decimal]$openingLongTermOperatingCapital
    [decimal]$pvExplicit = 0
    foreach ($row in $auditRows) {
        [int]$index = [int]$row.Period - 1
        [decimal]$weight = [decimal]$index / (RefDec '9')
        [decimal]$capexRatio = RLerp ([decimal]$scenario.CapexStart) ([decimal]$scenario.CapexEnd) $weight
        if ($holdFade -and $row.Period -gt 5) { $capexRatio = RLerp ([decimal]$scenario.CapexStart) ([decimal]$scenario.CapexEnd) (RefDec '0.444444444444444444') }
        [decimal]$daRatio = RLerp ([decimal]$scenario.DaStart) ([decimal]$scenario.DaEnd) $weight
        [decimal]$wcRatio = RLerp ([decimal]$scenario.WcStart) ([decimal]$scenario.WcEnd) $weight
        [decimal]$otherRatio = RLerp ([decimal]$scenario.OtherStart) $terminalOtherRatio $weight
        if ($scenario.Id -eq 'O4' -and $row.Period -eq 3) { $otherRatio += RefDec '0.020' }
        if ($scenario.Id -eq 'O4' -and $row.Period -eq 4) { $otherRatio += RefDec '0.010' }
        if ($scenario.Id -eq 'O5' -and $row.Period -le 3) { $otherRatio += RefDec '0.006' }

        [decimal]$interestRate = RefDec $scenario.Interest[$index]
        [decimal]$interest = $auditDebt * $interestRate
        [decimal]$nci = [decimal]$row.Revenue * [decimal]$nciRevenueRatio
        [decimal]$commonIncome = (([decimal]$row.EBIT - $interest) * ((RefDec '1') - [decimal]$normalizedTaxRate)) - $nci
        [decimal]$da = [decimal]$row.Revenue * $daRatio
        [decimal]$capex = [decimal]$row.Revenue * $capexRatio
        [decimal]$wcInvestment = [decimal]$row.Revenue * $wcRatio
        [decimal]$otherInvestment = [decimal]$row.Revenue * $otherRatio
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$netBorrowing = [decimal]$L * $netInvestment
        [decimal]$ownerCash = $commonIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing

        $auditDebt += $netBorrowing
        $auditIC += $netInvestment
        $auditNwc += $wcInvestment
        $auditLongCapital += ($capex - $da + $otherInvestment)
        [decimal]$balanceError = ($auditNwc + $auditLongCapital) - $auditIC
        if ([math]::Abs([double]$balanceError) -gt 0.01) { throw "Audit balance sheet failed for $($scenario.Id) period $($row.Period)." }
        $pvExplicit += $ownerCash * (RDF ([decimal]$r) ([int]$row.Period))

        Add-Member -InputObject $row -NotePropertyName Interest -NotePropertyValue $interest
        Add-Member -InputObject $row -NotePropertyName CommonIncome -NotePropertyValue $commonIncome
        Add-Member -InputObject $row -NotePropertyName DA -NotePropertyValue $da
        Add-Member -InputObject $row -NotePropertyName Capex -NotePropertyValue $capex
        Add-Member -InputObject $row -NotePropertyName WCInvestment -NotePropertyValue $wcInvestment
        Add-Member -InputObject $row -NotePropertyName OtherInvestment -NotePropertyValue $otherInvestment
        Add-Member -InputObject $row -NotePropertyName NetInvestment -NotePropertyValue $netInvestment
        Add-Member -InputObject $row -NotePropertyName NetBorrowing -NotePropertyValue $netBorrowing
        Add-Member -InputObject $row -NotePropertyName OwnerCash -NotePropertyValue $ownerCash
        Add-Member -InputObject $row -NotePropertyName Debt -NotePropertyValue $auditDebt
        Add-Member -InputObject $row -NotePropertyName IC -NotePropertyValue $auditIC
        Add-Member -InputObject $row -NotePropertyName BalanceError -NotePropertyValue $balanceError
    }

    # The model's Gordon receipt, independently recomputed.
    [decimal]$terminalEbit = ([decimal]$year10Operating.EBIT + [decimal]$excessAssetIncome) * ((RefDec '1') + [decimal]$scenario.G) - [decimal]$excessAssetIncome
    [decimal]$terminalNopat = $terminalEbit * ((RefDec '1') - [decimal]$normalizedTaxRate)
    [decimal]$terminalInterest = $auditDebt * (RefDec $scenario.Interest[9])
    [decimal]$terminalNci = $terminalRevenue * [decimal]$nciRevenueRatio
    [decimal]$terminalCommonIncome = (($terminalEbit - $terminalInterest) * ((RefDec '1') - [decimal]$normalizedTaxRate)) - $terminalNci
    [decimal]$terminalOwnerCash = $terminalCommonIncome - $terminalNetInvestment + ([decimal]$L * $terminalNetInvestment)
    [decimal]$gordonAtYear10 = $terminalOwnerCash / ([decimal]$r - [decimal]$scenario.G)
    [decimal]$gordonPerShare = ($pvExplicit + ($gordonAtYear10 * (RDF ([decimal]$r) 10)) + [decimal]$excessAssets) / [decimal]$shares

    # Exact tail under the model's own continuing assumptions. A Gordon value is
    # invalid until FCFE is itself in a stable g-growth state. Roll the stated
    # revenue, NOPAT, reinvestment and L funding policy forward, then capitalize
    # only after convergence (500 years makes the remaining PV immaterial).
    [decimal]$tailRevenue = [decimal]$year10Operating.Revenue
    [decimal]$tailEbit = [decimal]$year10Operating.EBIT
    [decimal]$tailNopat = [decimal]$year10Operating.NOPAT
    [decimal]$tailDebt = $auditDebt
    [decimal]$tailDiscount = 1
    [decimal]$exactTailAtYear10 = 0
    [decimal]$lastTailOwnerCash = 0
    [decimal]$lastTailGrowth = 0
    for ($tailYear = 11; $tailYear -le 500; $tailYear++) {
        [decimal]$priorOwnerCash = $lastTailOwnerCash
        [decimal]$nextRevenue = $tailRevenue * ((RefDec '1') + [decimal]$scenario.G)
        [decimal]$nextEbit = ($tailEbit + [decimal]$excessAssetIncome) * ((RefDec '1') + [decimal]$scenario.G) - [decimal]$excessAssetIncome
        [decimal]$nextNopat = $nextEbit * ((RefDec '1') - [decimal]$normalizedTaxRate)
        [decimal]$nextInvestment = ([decimal]$scenario.G / [decimal]$scenario.TerminalRonic) * $tailNopat
        [decimal]$nextBorrowing = [decimal]$L * $nextInvestment
        [decimal]$nextInterest = $tailDebt * (RefDec $scenario.Interest[9])
        [decimal]$nextCommonIncome = (($nextEbit - $nextInterest) * ((RefDec '1') - [decimal]$normalizedTaxRate)) - ($nextRevenue * [decimal]$nciRevenueRatio)
        [decimal]$nextOwnerCash = $nextCommonIncome - $nextInvestment + $nextBorrowing
        $tailDiscount *= ((RefDec '1') + [decimal]$r)
        $exactTailAtYear10 += $nextOwnerCash / $tailDiscount
        if ($tailYear -gt 11 -and $priorOwnerCash -ne 0) { $lastTailGrowth = ($nextOwnerCash / $priorOwnerCash) - (RefDec '1') }
        $lastTailOwnerCash = $nextOwnerCash
        $tailRevenue = $nextRevenue
        $tailEbit = $nextEbit
        $tailNopat = $nextNopat
        $tailDebt += $nextBorrowing
    }
    # At year 500 the deviation of FCFE growth from g is below the printed audit
    # tolerance; add the remote residual using the converged growth rate g.
    [decimal]$nextRemoteRevenue = $tailRevenue * ((RefDec '1') + [decimal]$scenario.G)
    [decimal]$nextRemoteEbit = ($tailEbit + [decimal]$excessAssetIncome) * ((RefDec '1') + [decimal]$scenario.G) - [decimal]$excessAssetIncome
    [decimal]$nextRemoteInvestment = ([decimal]$scenario.G / [decimal]$scenario.TerminalRonic) * $tailNopat
    [decimal]$nextRemoteBorrowing = [decimal]$L * $nextRemoteInvestment
    [decimal]$nextRemoteCommonIncome = (($nextRemoteEbit - ($tailDebt * (RefDec $scenario.Interest[9]))) * ((RefDec '1') - [decimal]$normalizedTaxRate)) - ($nextRemoteRevenue * [decimal]$nciRevenueRatio)
    [decimal]$nextRemoteOwnerCash = $nextRemoteCommonIncome - $nextRemoteInvestment + $nextRemoteBorrowing
    $exactTailAtYear10 += ($nextRemoteOwnerCash / ([decimal]$r - [decimal]$scenario.G)) / $tailDiscount
    [decimal]$exactPerShare = ($pvExplicit + ($exactTailAtYear10 * (RDF ([decimal]$r) 10)) + [decimal]$excessAssets) / [decimal]$shares

    return [pscustomobject]@{
        Id=$scenario.Id; Rows=$auditRows; PVCash=$pvExplicit; GordonAtYear10=$gordonAtYear10;
        GordonPerShare=$gordonPerShare; ExactTailAtYear10=$exactTailAtYear10; ExactPerShare=$exactPerShare;
        TailEffectPerShare=($exactPerShare - $gordonPerShare); Year10Debt=$auditDebt; Year10IC=$auditIC;
        Year10NOPAT=[decimal]$year10Operating.NOPAT; Year10AverageROIC=([decimal]$year10Operating.NOPAT / $auditIC);
        Year11Investment=$terminalNetInvestment; Year11ICGrowth=($terminalNetInvestment / $auditIC);
        Year11OwnerCash=$terminalOwnerCash; TailGrowthAt500=$lastTailGrowth;
        TerminalRONIC=[decimal]$scenario.TerminalRonic; TerminalOtherRatio=$terminalOtherRatio
    }
}

# TTM and bridge re-derivation from FY2025 + 9M2026 - 9M2025.
[decimal]$ttmRevenue = (RefDec '447567') + (RefDec '336447') - (RefDec '334352')
[decimal]$ttmCommonIncome = (RefDec '12056') + (RefDec '15874') - (RefDec '12046')
[decimal]$ttmDa = (RefDec '4361') + (RefDec '3142') - (RefDec '3244')
[decimal]$ttmCapex = (RefDec '3622') + (RefDec '2421') - (RefDec '2674')
[decimal]$ttmWcInvestment = (RefDec '-2282') + (RefDec '-4327') - (RefDec '-2777')
[decimal]$ttmNetBorrowing = (RefDec '726') + (RefDec '-3075') - (RefDec '2438')
[decimal]$ttmAcquisitions = (RefDec '4509') + (RefDec '1538') - (RefDec '4436')
[decimal]$ttmLoans = (RefDec '2815') + (RefDec '2232') - (RefDec '2288')
[decimal]$ttmCyberRecovery = (RefDec '1680') + (RefDec '282') - (RefDec '1543')
[decimal]$ttmOtherReinvestment = $ttmAcquisitions + $ttmLoans - $ttmCyberRecovery
[decimal]$ttmOwnerCash = $ttmCommonIncome + $ttmDa - $ttmCapex - $ttmWcInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
[decimal]$ttmNormalizationPretax = (RefDec '799') + (RefDec '2600') - (RefDec '648') - (RefDec '850')
[decimal]$ttmNormalizedCommonIncome = $ttmCommonIncome + ($ttmNormalizationPretax * ((RefDec '1') - [decimal]$normalizedTaxRate))
[decimal]$ttmNormalizedOwnerCash = $ttmOwnerCash + ($ttmNormalizationPretax * ((RefDec '1') - [decimal]$normalizedTaxRate))

# Independently rebuild O6's stated two-period shortfall and common-equity floor.
[decimal]$o6IndependentUnflooredEquity = ((RefDec '-5000') * (RDF ([decimal]$r) 1)) + ((RefDec '-10000') * (RDF ([decimal]$r) 2)) + [decimal]$excessAssets
[decimal]$o6IndependentUnflooredPerShare = $o6IndependentUnflooredEquity / [decimal]$shares
[decimal]$o6IndependentFlooredPerShare = if ($o6IndependentUnflooredPerShare -lt 0) { 0 } else { $o6IndependentUnflooredPerShare }

$auditResults = [System.Collections.Generic.List[object]]::new()
foreach ($scenario in $scenarios) { $auditResults.Add((Recompute-Scenario $scenario)) }
$holdAuditResults = [System.Collections.Generic.List[object]]::new()
foreach ($scenario in $scenarios) { $holdAuditResults.Add((Recompute-Scenario $scenario $true)) }

# Applied moat correction: only OI and ORx have evidenced segment moats capable of
# carrying an above-hurdle terminal return. Weight their period-10 EBIT share at
# 12% and all other segment EBIT at r.
$o1Original = $scenarios | Where-Object Id -eq 'O1'
$o1AuditOriginal = $auditResults | Where-Object Id -eq 'O1'
$o1ModelOriginal = $results | Where-Object { $_.Scenario.Id -eq 'O1' }
[decimal]$o1MoatedEbit = ([decimal]$o1ModelOriginal.Rows[9].SegmentRevenue.OI * [decimal]$o1ModelOriginal.Rows[9].SegmentMargin.OI) + ([decimal]$o1ModelOriginal.Rows[9].SegmentRevenue.ORx * [decimal]$o1ModelOriginal.Rows[9].SegmentMargin.ORx)
[decimal]$o1GrossSegmentEbit = 0
foreach ($segment in $segmentNames) { $o1GrossSegmentEbit += [decimal]$o1ModelOriginal.Rows[9].SegmentRevenue[$segment] * [decimal]$o1ModelOriginal.Rows[9].SegmentMargin[$segment] }
[decimal]$moatedEbitShare = $o1MoatedEbit / $o1GrossSegmentEbit
[decimal]$correctedO1Ronic = ($moatedEbitShare * (RefDec '0.12')) + (((RefDec '1') - $moatedEbitShare) * [decimal]$r)
$o1CorrectedScenario = $o1Original.PSObject.Copy()
$o1CorrectedScenario.TerminalRonic = $correctedO1Ronic
$o1AuditCorrected = Recompute-Scenario $o1CorrectedScenario

[decimal]$weightedModeled = 0
[decimal]$weightedAfterTail = 0
[decimal]$weightedCorrected = 0
foreach ($scenario in $scenarios) {
    $modeled = $results | Where-Object { $_.Scenario.Id -eq $scenario.Id }
    $audited = $auditResults | Where-Object Id -eq $scenario.Id
    $weightedModeled += [decimal]$scenario.Probability * [decimal]$modeled.PerShare
    $weightedAfterTail += [decimal]$scenario.Probability * [decimal]$audited.ExactPerShare
    if ($scenario.Id -eq 'O1') {
        $weightedCorrected += [decimal]$scenario.Probability * [decimal]$o1AuditCorrected.ExactPerShare
    } else {
        $weightedCorrected += [decimal]$scenario.Probability * [decimal]$audited.ExactPerShare
    }
}
# O6 is already floored to zero and has a 0.5% probability, so it changes none of
# the three weighted amounts above.

Write-Output ("Known decimal test: 100 * 1.10 = {0}" -f $known)
Write-Output ("Rate: {0} + {1} = {2}" -f $treasury10y,$impliedErp,$r)
[decimal]$probabilityTotal = ($scenarios | ForEach-Object { [decimal]$_.Probability } | Measure-Object -Sum).Sum + (RefDec '0.005')
Write-Output ("Probability total including O6: {0}" -f $probabilityTotal)
Write-Output ("TTM revenue/common NI/D&A/capex/WC investment: {0}; {1}; {2}; {3}; {4}" -f $ttmRevenue,$ttmCommonIncome,$ttmDa,$ttmCapex,$ttmWcInvestment)
Write-Output ("TTM owner-cash inputs: other reinvestment {0}; net borrowing {1}; owner cash {2}" -f $ttmOtherReinvestment,$ttmNetBorrowing,$ttmOwnerCash)
Write-Output ("TTM normalization: pretax {0}; normalized common NI {1}; normalized owner cash {2}" -f $ttmNormalizationPretax,$ttmNormalizedCommonIncome,$ttmNormalizedOwnerCash)
Write-Output ("O6 independent unfloored per share {0:N6}; floored per share {1:N6}" -f $o6IndependentUnflooredPerShare,$o6IndependentFlooredPerShare)
Write-Output ''
Write-Output 'Outcome audit:'
foreach ($scenario in $scenarios) {
    $modeled = $results | Where-Object { $_.Scenario.Id -eq $scenario.Id }
    $audited = $auditResults | Where-Object Id -eq $scenario.Id
    [decimal]$maxBalanceError = 0
    foreach ($auditRow in $audited.Rows) {
        [decimal]$absoluteError = [decimal][math]::Abs([double]$auditRow.BalanceError)
        if ($absoluteError -gt $maxBalanceError) { $maxBalanceError = $absoluteError }
    }
    Write-Output ("{0}: modeled {1:N6}; independent Gordon {2:N6}; exact-tail {3:N6}; tail effect {4:N6}; P10 average ROIC {5:P6}; P11 IC growth {6:P6}; target RONIC {7:P6}; max BS error {8}; tail growth y500 {9:P8}" -f $scenario.Id,$modeled.PerShare,$audited.GordonPerShare,$audited.ExactPerShare,$audited.TailEffectPerShare,$audited.Year10AverageROIC,$audited.Year11ICGrowth,$audited.TerminalRONIC,$maxBalanceError,$audited.TailGrowthAt500)
}
Write-Output ''
Write-Output 'Period-5 fade-hold sensitivity audit:'
foreach ($scenario in $scenarios) {
    $modeled = $results | Where-Object { $_.Scenario.Id -eq $scenario.Id }
    $held = $holdAuditResults | Where-Object Id -eq $scenario.Id
    Write-Output ("{0}: modeled hold {1:N6}; independent hold {2:N6}" -f $scenario.Id,$modeled.PreFadePerShare,$held.GordonPerShare)
}
Write-Output ''
Write-Output 'Period-1 audit against Q3 annualized run rate:'
foreach ($scenario in $scenarios) {
    $audited = $auditResults | Where-Object Id -eq $scenario.Id
    $p1 = $audited.Rows[0]
    [decimal]$p1NetMargin = [decimal]$p1.CommonIncome / [decimal]$p1.Revenue
    [decimal]$revenueDifference = ([decimal]$p1.Revenue / [decimal]$q3AnnualRevenue) - (RefDec '1')
    [decimal]$marginDifference = ($p1NetMargin / (RefDec '0.03753')) - (RefDec '1')
    [decimal]$capexRatio = [decimal]$p1.Capex / [decimal]$p1.Revenue
    [decimal]$daRatio = [decimal]$p1.DA / [decimal]$p1.Revenue
    Write-Output ("{0}: revenue {1:N3} ({2:P3} vs run rate); common margin {3:P3} ({4:P3}); capex {5:P3}; D&A {6:P3}; tax {7:P3}" -f $scenario.Id,$p1.Revenue,$revenueDifference,$p1NetMargin,$marginDifference,$capexRatio,$daRatio,$normalizedTaxRate)
}
Write-Output ''
Write-Output ("O1 moated EBIT share (OI + ORx): {0:P6}" -f $moatedEbitShare)
Write-Output ("O1 corrected terminal RONIC: {0:P6}" -f $correctedO1Ronic)
Write-Output ("O1 after exact-tail only: {0:N6}; after moat correction: {1:N6}; moat effect {2:N6}" -f $o1AuditOriginal.ExactPerShare,$o1AuditCorrected.ExactPerShare,($o1AuditCorrected.ExactPerShare-$o1AuditOriginal.ExactPerShare))
Write-Output ("Weighted modeled: {0:N6}; after terminal-tail correction: {1:N6}; fully corrected: {2:N6}" -f $weightedModeled,$weightedAfterTail,$weightedCorrected)
Write-Output ("Weighted tail effect: {0:N6}; weighted moat effect: {1:N6}; total effect {2:N6}" -f ($weightedAfterTail-$weightedModeled),($weightedCorrected-$weightedAfterTail),($weightedCorrected-$weightedModeled))

