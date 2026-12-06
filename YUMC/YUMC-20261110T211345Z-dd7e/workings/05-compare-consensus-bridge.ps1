$ErrorActionPreference = 'Stop'

# YUM China compare-stage calculations.
# Amounts are US$ millions except per-share amounts; rates are decimals.
# Valuation date: 2026-11-10.  P1/P2 end 2027-11-10/2028-11-10.
#
# Outside inputs (all available by 2026-11-10):
# QDD/aggregated consensus revenue: FY26 12,855; FY27 13,741; FY28 14,573.
# UOB Kay Hian's 2026-11-04 report, citing Bloomberg consensus net profit:
# FY26 1,022.5; FY27 1,131.8; FY28 1,228.0.
# UOB forecast net interest income: FY26 65.6; FY27 91.5; FY28 123.9.
# Morningstar 2026-02-05 report: cost of equity 9.0%, WACC 8.8%, Stage II
# EBI growth 3.6%, Stage II investment rate 15.9%, perpetuity year 20,
# projected diluted shares 346m.
$consRevenue = @([decimal]12855,[decimal]13741,[decimal]14573)
$consNetIncome = @([decimal]1022.5,[decimal]1131.8,[decimal]1228.0)
$uobNetInterestIncome = @([decimal]65.6,[decimal]91.5,[decimal]123.9)
$runShares = [decimal]337.860181
$morningstarShares = [decimal]346
$morningstarCostEquity = [decimal]0.09
$morningstarStageGrowth = [decimal]0.036
$morningstarInvestmentRate = [decimal]0.159
$runTaxRate = [decimal]0.28
$daysOldFiscal = [decimal]51
$daysNewFiscal = [decimal]314
$daysYear = [decimal]365

function F2([decimal]$value) { return ('{0:F2}' -f $value) }
function F3([decimal]$value) { return ('{0:F3}' -f $value) }
function F4([decimal]$value) { return ('{0:F4}' -f $value) }
function Rebase-Period([decimal]$oldFiscal,[decimal]$newFiscal) {
    return ($oldFiscal*$daysOldFiscal+$newFiscal*$daysNewFiscal)/$daysYear
}
function Sum-Dec([object[]]$values) {
    $sum=[decimal]0
    foreach($value in $values){$sum += [decimal]$value}
    return $sum
}

# Required decimal-arithmetic check.
$known=([decimal]125+[decimal]25-[decimal]50)/[decimal]4
if($known -ne [decimal]25){throw "Decimal arithmetic test failed: $known"}
Write-Output "Known decimal test: (125 + 25 - 50) / 4 = $known"

# Load the refute-stage independently recomputed schedules; suppress their report.
$null = . .\04-refute-recompute.ps1
$corrected = $results.R5

# Align outside fiscal-year consensus to the run's 12-month periods using the
# run's own 51/365 + 314/365 timing convention.  This is a timing diagnostic,
# not a seasonally precise quarterly consensus.
$consensusPeriods=@()
for($i=0;$i -lt 2;$i++){
    $rev=Rebase-Period $consRevenue[$i] $consRevenue[$i+1]
    $ni=Rebase-Period $consNetIncome[$i] $consNetIncome[$i+1]
    $consensusPeriods += [pscustomobject]@{Period=$i+1;Revenue=$rev;NetIncome=$ni;EPS=$ni/$runShares}
}

# Probability-weighted model series.  O5's representative immediate-rupture
# path has no operating revenue or net income, so it contributes zero.
$weightedPeriods=@()
for($i=0;$i -lt 2;$i++){
    $rev=[decimal]0;$ni=[decimal]0
    foreach($model in $corrected){
        $rev += $model.Probability*$model.Rows[$i].Revenue
        $ni += $model.Probability*$model.Rows[$i].NetIncome
    }
    $weightedPeriods += [pscustomobject]@{Period=$i+1;Revenue=$rev;NetIncome=$ni;EPS=$ni/$runShares}
}
$o2=$corrected | Where-Object {$_.Id -eq 'O2'}

Write-Output "`nCONSENSUS_AND_MODEL"
Write-Output 'Period|Series|Revenue|Net_income|EPS'
for($i=0;$i -lt 2;$i++){
    $c=$consensusPeriods[$i];$w=$weightedPeriods[$i];$d=$o2.Rows[$i]
    Write-Output ("P{0}|Consensus_rebased|{1}|{2}|{3}" -f ($i+1),(F2 $c.Revenue),(F2 $c.NetIncome),(F3 $c.EPS))
    Write-Output ("P{0}|Probability_weighted_model|{1}|{2}|{3}" -f ($i+1),(F2 $w.Revenue),(F2 $w.NetIncome),(F3 $w.EPS))
    Write-Output ("P{0}|O2_Durable_core|{1}|{2}|{3}" -f ($i+1),(F2 $d.Revenue),(F2 $d.NetIncome),(F3 ($d.NetIncome/$runShares)))
}

# Gap decomposition against O2.  UOB's own earnings are within 0.1% of its
# cited Bloomberg consensus in 2027 and 0.7% in 2028, so its disclosed net
# interest line is used only as an estimated basis bridge.  Scale is the
# consensus-minus-O2 revenue gap at O2's net margin; margin is the exact
# residual.  The parts add to the consensus-minus-O2 net-income gap.
Write-Output "`nNET_INCOME_GAPS"
Write-Output 'Period|Gap_consensus_minus_O2|Basis_after_tax_estimate|Scale|Margin_residual|Check'
for($i=0;$i -lt 2;$i++){
    $c=$consensusPeriods[$i];$d=$o2.Rows[$i]
    $uobInterest=Rebase-Period $uobNetInterestIncome[$i] $uobNetInterestIncome[$i+1]
    $basis=($uobInterest+$d.Interest)*([decimal]1-$runTaxRate)
    $scale=($c.Revenue-$d.Revenue)*($d.NetIncome/$d.Revenue)
    $gap=$c.NetIncome-$d.NetIncome
    $margin=$gap-$basis-$scale
    $check=$basis+$scale+$margin-$gap
    Write-Output ("P{0}|{1}|{2}|{3}|{4}|{5}" -f ($i+1),(F2 $gap),(F2 $basis),(F2 $scale),(F2 $margin),$check)
}

function Get-RevaluedAtRate([object]$model,[decimal]$rate){
    $discount=[decimal]1;$pv=[decimal]0
    foreach($row in $model.Rows){
        $discount *= ([decimal]1+$rate)
        $pv += $row.OwnerCash/$discount
    }
    $config=$configs | Where-Object {$_.Id -eq $model.Id}
    $g=[decimal]$config.TerminalGrowth
    $terminal=$model.TerminalOwnerCash/($rate-$g)
    return ($pv+$terminal/$discount+[decimal]$excessAssets)/$runShares
}

function Get-RevaluedAtRonic([object]$model,[decimal]$ronic){
    $config=$configs | Where-Object {$_.Id -eq $model.Id}
    $g=[decimal]$config.TerminalGrowth
    $netInvestment=$model.TerminalNopat*$g/$ronic
    # Owner cash after policy financing: NI - owners' (1-L) share of net investment.
    # Recover terminal NI from disclosed terminal owner cash and modeled investment.
    $terminalNI=$model.TerminalOwnerCash+([decimal]1-$model.L)*$model.TerminalNetInvestment
    $terminalOwnerCash=$terminalNI-([decimal]1-$model.L)*$netInvestment
    $terminal=$terminalOwnerCash/([decimal]$r-$g)
    return ($model.PVExplicit+$terminal/$model.Rows[-1].Discount+[decimal]$excessAssets)/$runShares
}

$weightedCorrected=[decimal]0
$weightedAtNine=[decimal]0
$outsideRonic=$morningstarStageGrowth/$morningstarInvestmentRate
$weightedAtOutsideRonic=[decimal]0
$weightedAtOutsideShares=[decimal]0
Write-Output "`nMORNINGSTAR_BRIDGE_DETAILS"
Write-Output 'Outcome|Corrected|At_9pct_equity_rate|Rate_effect|At_22.6415pct_RONIC|RONIC_effect|At_346m_shares|Share_effect'
foreach($model in $corrected){
    $atNine=Get-RevaluedAtRate $model $morningstarCostEquity
    $atRonic=Get-RevaluedAtRonic $model $outsideRonic
    $atShares=$model.EquityValue/$morningstarShares
    $weightedCorrected += $model.Probability*$model.PerShare
    $weightedAtNine += $model.Probability*$atNine
    $weightedAtOutsideRonic += $model.Probability*$atRonic
    $weightedAtOutsideShares += $model.Probability*$atShares
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $model.Id,(F2 $model.PerShare),(F2 $atNine),(F2 ($atNine-$model.PerShare)),(F2 $atRonic),(F2 ($atRonic-$model.PerShare)),(F2 $atShares),(F2 ($atShares-$model.PerShare)))
}
# O5 has zero value under every diagnostic convention and has 2% probability.
Write-Output ("WEIGHTED|{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f (F2 $weightedCorrected),(F2 $weightedAtNine),(F2 ($weightedAtNine-$weightedCorrected)),(F2 $weightedAtOutsideRonic),(F2 ($weightedAtOutsideRonic-$weightedCorrected)),(F2 $weightedAtOutsideShares),(F2 ($weightedAtOutsideShares-$weightedCorrected)))
Write-Output ("WEIGHTED_PRECISE|Corrected={0}|Rate_effect={1}|RONIC_effect={2}|Share_effect={3}" -f (F4 $weightedCorrected),(F4 ($weightedAtNine-$weightedCorrected)),(F4 ($weightedAtOutsideRonic-$weightedCorrected)),(F4 ($weightedAtOutsideShares-$weightedCorrected)))
Write-Output ("Morningstar_implied_stage_II_RONIC={0}%" -f (F3 ($outsideRonic*[decimal]100)))

Write-Output "`nCHECKS"
$prob=Sum-Dec @($corrected | ForEach-Object {$_.Probability})
$prob += [decimal]0.02
Write-Output "Probability_total=$prob"
if([math]::Abs([double]($prob-[decimal]1)) -gt 0.000000001){throw 'Probability check failed'}
