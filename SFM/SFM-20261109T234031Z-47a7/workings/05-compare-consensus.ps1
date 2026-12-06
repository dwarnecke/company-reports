# SFM compare-stage calculations
# All monetary amounts are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known decimal calculation.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

# Reuse the independently rebuilt, refute-corrected schedules and constants.
# Capture its report output while retaining its variables and functions here.
$refuteReport = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

# FactSet consensus relayed by finanzen.net, retrieved 2026-11-09.
$consensus = @{
    2026 = [pscustomobject]@{Revenue=[decimal]9344.87; NetIncome=[decimal]465.23; ReportedEps=[decimal]4.92}
    2027 = [pscustomobject]@{Revenue=[decimal]9773.66; NetIncome=[decimal]375.59; ReportedEps=[decimal]4.14}
    2028 = [pscustomobject]@{Revenue=[decimal]10619.41; NetIncome=[decimal]396.60; ReportedEps=[decimal]4.68}
}

# Fiscal 2026 actual 39-week results. The fiscal 2026 fourth quarter has 98 days;
# 55 remain after the valuation date. The model's date convention then assigns
# 310/365 of FY2027 to P1, and 55/365 of FY2027 plus 310/365 of FY2028 to P2.
$actual2026YtdRevenue = [decimal]6959.703
$actual2026YtdNetIncome = [decimal]406.340
$q4DaysAfterValuation = [decimal]55
$q4Days = [decimal]98
$nextYearDays = [decimal]310
$yearDays = [decimal]365

$consensusQ4Revenue = $consensus[2026].Revenue - $actual2026YtdRevenue
$consensusQ4NetIncome = $consensus[2026].NetIncome - $actual2026YtdNetIncome
$consensusP1Revenue = $consensusQ4Revenue * $q4DaysAfterValuation / $q4Days + $consensus[2027].Revenue * $nextYearDays / $yearDays
$consensusP1NetIncome = $consensusQ4NetIncome * $q4DaysAfterValuation / $q4Days + $consensus[2027].NetIncome * $nextYearDays / $yearDays
$consensusP2Revenue = $consensus[2027].Revenue * ($yearDays-$nextYearDays) / $yearDays + $consensus[2028].Revenue * $nextYearDays / $yearDays
$consensusP2NetIncome = $consensus[2027].NetIncome * ($yearDays-$nextYearDays) / $yearDays + $consensus[2028].NetIncome * $nextYearDays / $yearDays

$consensusPeriods = @(
    [pscustomobject]@{Period=1; Revenue=$consensusP1Revenue; NetIncome=$consensusP1NetIncome; Eps=$consensusP1NetIncome/$shares},
    [pscustomobject]@{Period=2; Revenue=$consensusP2Revenue; NetIncome=$consensusP2NetIncome; Eps=$consensusP2NetIncome/$shares}
)

$modelPeriods = @()
foreach ($p in 1..2) {
    $weightedRevenue=[decimal]0; $weightedNetIncome=[decimal]0
    foreach ($res in $results) {
        $row=$res.CorrectRows[$p-1]
        $weightedRevenue += $res.Def.Probability*$row.Revenue
        $weightedNetIncome += $res.Def.Probability*$row.NetIncome
    }
    $o2=($results | Where-Object {$_.Def.ID -eq 'O2'}).CorrectRows[$p-1]
    $modelPeriods += [pscustomobject]@{
        Period=$p
        WeightedRevenue=$weightedRevenue; WeightedNetIncome=$weightedNetIncome; WeightedEps=$weightedNetIncome/$shares
        O2Revenue=$o2.Revenue; O2NetIncome=$o2.NetIncome; O2Eps=$o2.NetIncome/$shares
    }
}

# Gap convention: FactSet consensus minus O2 (the highest-probability outcome).
# Basis includes only the model's removal of income earned by excess cash. Q3
# interest income was $0.291m, annualized to $1.164m. Scale holds O2 net margin
# constant; margin is the exact residual.
$annualizedInterestIncome = [decimal]0.291 * [decimal]4
$gaps = @()
foreach ($p in 1..2) {
    $c=$consensusPeriods[$p-1]; $m=$modelPeriods[$p-1]
    $gap=$c.NetIncome-$m.O2NetIncome
    $basis=$annualizedInterestIncome
    $o2NetMargin=$m.O2NetIncome/$m.O2Revenue
    $scale=($c.Revenue-$m.O2Revenue)*$o2NetMargin
    $margin=$gap-$basis-$scale
    $gaps += [pscustomobject]@{Period=$p; Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; O2NetMargin=$o2NetMargin}
}

# Diagnostic cash effect of replacing only O2 P1/P2 NI with consensus, leaving
# every other cash-flow item and the terminal value unchanged.
$o2NiTwoPeriodEffect=[decimal]0
$discountFactor=[decimal]1
foreach ($p in 1..2) {
    $discountFactor *= ([decimal]1+$r)
    $o2NiTwoPeriodEffect += ($consensusPeriods[$p-1].NetIncome-$modelPeriods[$p-1].O2NetIncome)/$discountFactor
}
$o2NiTwoPeriodPerShare=$o2NiTwoPeriodEffect/$shares
$weightedO2NiTwoPeriodPerShare=[decimal]0.50*$o2NiTwoPeriodPerShare

function Value-AtConvention($res, [decimal]$rate, [int]$horizon) {
    $def=$res.Def; $rows=$res.CorrectRows
    $pv=[decimal]0; $df=[decimal]1
    for ($p=1; $p -le $horizon; $p++) {
        $df *= ([decimal]1+$rate)
        $pv += $rows[$p-1].Ocf/$df
    }
    if ($def.DefaultPeriod -gt 0) {
        return [decimal]0
    }
    $idx=$horizon-1; $last=$rows[$idx]
    $revNext=$last.Revenue*([decimal]1+$def.G)
    $ebitNext=$revNext*$def.Ebit[$idx]
    $daNext=$revNext*$def.DandA[$idx]
    $capexNext=$revNext*$def.Capex[$idx]
    $wcNext=($revNext-$last.Revenue)*$def.Wc[$idx]
    $netInvestmentNext=$capexNext-$daNext+$wcNext
    $netBorrowNext=$correctL*$netInvestmentNext
    $interestNext=$last.Debt*(Debt-Rate ($horizon+1))
    $pretaxNext=$ebitNext-$interestNext
    $taxNext=if ($pretaxNext -gt 0) {$pretaxNext*[decimal]0.255} else {[decimal]0}
    $netIncomeNext=$pretaxNext-$taxNext
    $ownerCashNext=$netIncomeNext+$daNext-$capexNext-$wcNext+$netBorrowNext
    $terminal=$ownerCashNext/($rate-$def.G)
    $equity=$pv+$terminal/$df+$estimatedExcessAtValuation
    if ($equity -lt 0) {$equity=[decimal]0}
    return $equity/$shares
}

$baseValues=@{}; $mchRateValues=@{}; $mchHorizonValues=@{}
$baseWeighted=[decimal]0; $mchRateWeighted=[decimal]0; $mchHorizonWeighted=[decimal]0
foreach ($res in $results) {
    $id=$res.Def.ID
    $baseValues[$id]=$res.FinalPerShare
    $mchRateValues[$id]=Value-AtConvention $res ([decimal]0.080) 10
    $mchHorizonValues[$id]=Value-AtConvention $res $r 5
    $baseWeighted += $res.Def.Probability*$baseValues[$id]
    $mchRateWeighted += $res.Def.Probability*$mchRateValues[$id]
    $mchHorizonWeighted += $res.Def.Probability*$mchHorizonValues[$id]
}

Write-Output "Decimal test: 2 + 3 = $known"
Write-Output "Consensus fiscal inputs and implied shares"
$consensus.GetEnumerator() | Sort-Object Name | ForEach-Object {
    [pscustomobject]@{Year=$_.Name; Revenue=$_.Value.Revenue; NetIncome=$_.Value.NetIncome; ReportedEps=$_.Value.ReportedEps; ImpliedShares=$_.Value.NetIncome/$_.Value.ReportedEps; RebasedEps=$_.Value.NetIncome/$shares}
} | Format-Table -AutoSize
"Implied FY2026 Q4 revenue {0:N6}; net income {1:N6}" -f $consensusQ4Revenue,$consensusQ4NetIncome
Write-Output "Date-rebased consensus and model"
$comparisonRows=@(foreach ($p in 1..2) {
    $c=$consensusPeriods[$p-1]; $m=$modelPeriods[$p-1]
    [pscustomobject]@{Period=$p; Series='Consensus'; Revenue=$c.Revenue; NetIncome=$c.NetIncome; Eps=$c.Eps}
    [pscustomobject]@{Period=$p; Series='Probability-weighted model'; Revenue=$m.WeightedRevenue; NetIncome=$m.WeightedNetIncome; Eps=$m.WeightedEps}
    [pscustomobject]@{Period=$p; Series='O2 Price Repair'; Revenue=$m.O2Revenue; NetIncome=$m.O2NetIncome; Eps=$m.O2Eps}
})
$comparisonRows | Format-Table -AutoSize
Write-Output "Consensus minus O2 net-income gap"
$gaps | Format-Table -AutoSize
"O2 two-period NI-only diagnostic effect {0:N9} per share; probability-weighted at 50% {1:N9}" -f $o2NiTwoPeriodPerShare,$weightedO2NiTwoPeriodPerShare
Write-Output "MCH convention bridge diagnostics"
$bridgeRows=@(foreach ($res in $results) {
    $id=$res.Def.ID
    [pscustomobject]@{ID=$id; Base=$baseValues[$id]; At8Pct=$mchRateValues[$id]; RateEffect=$mchRateValues[$id]-$baseValues[$id]; At5Years=$mchHorizonValues[$id]; HorizonEffect=$mchHorizonValues[$id]-$baseValues[$id]}
})
$bridgeRows | Format-Table -AutoSize
"Weighted base {0:N9}; 8.0% rate {1:N9}; rate effect {2:N9}; five-year horizon {3:N9}; horizon effect {4:N9}" -f $baseWeighted,$mchRateWeighted,($mchRateWeighted-$baseWeighted),$mchHorizonWeighted,($mchHorizonWeighted-$baseWeighted)
