# CLX compare-stage consensus rebase and outside-method diagnostics.
# Units: USD millions except per-share figures and ratios.
# Outside consensus inputs: QDD Research/S&P-derived aggregator, accessed 2026-11-09.

. .\04-refute-recompute.ps1 > $null

Write-Output ("Known decimal test: 9 / 3 = {0}" -f ([decimal]9 / [decimal]3))

$shares = [decimal]'121.555396'
$correctRate = [decimal]'0.0929'
$consensusFiscal = [ordered]@{
    FY2027 = [pscustomobject]@{ Revenue=[decimal]7638; AdjustedEPS=[decimal]'5.74'; Days=[decimal]365 }
    FY2028 = [pscustomobject]@{ Revenue=[decimal]7816; AdjustedEPS=[decimal]'6.19'; Days=[decimal]366 }
    FY2029 = [pscustomobject]@{ Revenue=[decimal]8034; AdjustedEPS=[decimal]'6.65'; Days=[decimal]365 }
}

# Exact calendar overlap with the model's start-exclusive/end-inclusive periods.
$overlap = [ordered]@{
    P1FY2027=[decimal]233
    P1FY2028=[decimal]132
    P2FY2028=[decimal]234
    P2FY2029=[decimal]132
}

$consensus = [ordered]@{}
$consensus.P1Revenue = $consensusFiscal.FY2027.Revenue*$overlap.P1FY2027/$consensusFiscal.FY2027.Days + $consensusFiscal.FY2028.Revenue*$overlap.P1FY2028/$consensusFiscal.FY2028.Days
$consensus.P1EPS = $consensusFiscal.FY2027.AdjustedEPS*$overlap.P1FY2027/$consensusFiscal.FY2027.Days + $consensusFiscal.FY2028.AdjustedEPS*$overlap.P1FY2028/$consensusFiscal.FY2028.Days
$consensus.P1NI = $consensus.P1EPS*$shares
$consensus.P2Revenue = $consensusFiscal.FY2028.Revenue*$overlap.P2FY2028/$consensusFiscal.FY2028.Days + $consensusFiscal.FY2029.Revenue*$overlap.P2FY2029/$consensusFiscal.FY2029.Days
$consensus.P2EPS = $consensusFiscal.FY2028.AdjustedEPS*$overlap.P2FY2028/$consensusFiscal.FY2028.Days + $consensusFiscal.FY2029.AdjustedEPS*$overlap.P2FY2029/$consensusFiscal.FY2029.Days
$consensus.P2NI = $consensus.P2EPS*$shares

Write-Output "Consensus fiscal inputs"
foreach ($key in $consensusFiscal.Keys) {
    $x=$consensusFiscal[$key]
    Write-Output ("{0}|Revenue {1}|Adjusted EPS {2}|Days {3}" -f $key,$x.Revenue,$x.AdjustedEPS,$x.Days)
}
Write-Output "Rebased consensus and model comparison"
foreach ($t in 1..2) {
    $weightedRevenue=[decimal]0
    $weightedNi=[decimal]0
    foreach ($id in $outcomes.Keys) {
        $row=$results[$id].Base.Rows[$t-1]
        $weightedRevenue += $probabilities[$id]*$row.Revenue
        $weightedNi += $probabilities[$id]*$row.NetIncome
    }
    $res=$results.RES.Base.Rows[$t-1]
    $consRevenue=if ($t -eq 1) { $consensus.P1Revenue } else { $consensus.P2Revenue }
    $consNi=if ($t -eq 1) { $consensus.P1NI } else { $consensus.P2NI }
    $consEps=if ($t -eq 1) { $consensus.P1EPS } else { $consensus.P2EPS }
    Write-Output ("P{0}|Consensus rev {1:N6}|NI {2:N6}|EPS {3:N6}" -f $t,$consRevenue,$consNi,$consEps)
    Write-Output ("P{0}|Weighted rev {1:N6}|NI {2:N6}|EPS {3:N6}" -f $t,$weightedRevenue,$weightedNi,($weightedNi/$shares))
    Write-Output ("P{0}|RES rev {1:N6}|NI {2:N6}|EPS {3:N6}" -f $t,$res.Revenue,$res.NetIncome,($res.NetIncome/$shares))

    $gap=$consNi-$res.NetIncome
    # Identified adjusted-vs-GAAP basis: FY2027 guidance excludes $0.29/share of acquisition/integration costs.
    # It is prorated using the same straight-line convention as consensus. No FY2028 adjustment is disclosed.
    $basis=if ($t -eq 1) { ([decimal]'0.29' * $overlap.P1FY2027/$consensusFiscal.FY2027.Days)*$shares } else { [decimal]0 }
    $resMargin=$res.NetIncome/$res.Revenue
    $scale=($consRevenue-$res.Revenue)*$resMargin
    $margin=$gap-$basis-$scale
    Write-Output ("P{0}|Gap {1:N6}|identified basis {2:N6}|scale {3:N6}|margin/residual {4:N6}|check {5:N6}" -f $t,$gap,$basis,$scale,$margin,($basis+$scale+$margin))
}

function Get-WeightedAtRate {
    param([decimal]$Rate)
    $weighted=[decimal]0
    foreach ($id in $outcomes.Keys) {
        $v=Get-IndependentValue -Outcome $outcomes[$id] -Rate $Rate
        $weighted += $probabilities[$id]*$v.Value
    }
    return $weighted
}

function Get-FiniteMoatValue {
    param(
        [System.Collections.IDictionary]$Outcome,
        [decimal]$Rate,
        [int]$FadeYear=20
    )
    $base=Get-IndependentValue -Outcome $Outcome -Rate $Rate
    if ($Outcome.DefaultPeriod -gt 0) { return $base.Value }
    $last=$base.Rows[-1]
    $revenue=[decimal]$last.Revenue
    $debt=[decimal]$last.Debt
    $nwc=[decimal]$last.WC
    $discountFactor=[decimal]$last.DF
    $pv=[decimal]$base.PV
    $g=[decimal]$Outcome.TerminalGrowth

    for ($year=11; $year -le $FadeYear; $year++) {
        $revenue *= ([decimal]1+$g)
        $ebit=$revenue*$Outcome.TerminalEbitMargin
        $da=$revenue*$Outcome.TerminalDaPct
        $capex=$revenue*$Outcome.TerminalCapexPct
        $interest=$debt*$Outcome.TerminalInterestRate
        $ebt=$ebit-$interest
        $tax=[decimal]0
        $nci=[decimal]0
        if ($ebt -gt 0) {
            $tax=$ebt*$Outcome.TerminalTaxRate
            $nci=$revenue*[decimal]'0.0015'
        }
        $ni=$ebt-$tax-$nci
        $targetNwc=$revenue*$Outcome.TerminalNwcPct
        $wcInvestment=$targetNwc-$nwc
        $other=$revenue*$Outcome.TerminalOtherPct
        $netInvestment=$capex-$da+$wcInvestment+$other
        $borrowing=$L*$netInvestment
        $ownerCash=$ni-([decimal]1-$L)*$netInvestment
        $discountFactor *= ([decimal]1+$Rate)
        $pv += $ownerCash/$discountFactor
        $debt += $borrowing
        $nwc=$targetNwc
    }

    # At P21, returns on new capital converge to the discount rate, consistent with the
    # outside method's end-of-moat condition; terminal growth is otherwise unchanged.
    $revenue *= ([decimal]1+$g)
    $ebit=$revenue*$Outcome.TerminalEbitMargin
    $nopat=$ebit*([decimal]1-$Outcome.TerminalTaxRate)
    $interest=$debt*$Outcome.TerminalInterestRate
    $ebt=$ebit-$interest
    $tax=[decimal]0
    $nci=[decimal]0
    if ($ebt -gt 0) {
        $tax=$ebt*$Outcome.TerminalTaxRate
        $nci=$revenue*[decimal]'0.0015'
    }
    $ni=$ebt-$tax-$nci
    $terminalNetInvestment=if ($g -gt 0) { $nopat*$g/$Rate } else { [decimal]0 }
    $terminalOwnerCash=$ni-([decimal]1-$L)*$terminalNetInvestment
    $terminalValue=$terminalOwnerCash/($Rate-$g)
    $equity=$pv+$terminalValue/$discountFactor+[decimal]34
    if ($equity -lt 0) { $equity=[decimal]0 }
    return $equity/$shares
}

$baseWeighted=Get-WeightedAtRate -Rate $correctRate
Write-Output ("Corrected base weighted value|{0:N6}" -f $baseWeighted)
foreach ($outsideRate in @([decimal]'0.07',[decimal]'0.075',[decimal]'0.085')) {
    $v=Get-WeightedAtRate -Rate $outsideRate
    Write-Output ("Rate bridge|{0:P2}|value {1:N6}|effect {2:N6}" -f $outsideRate,$v,($v-$baseWeighted))
}

$savedGrowth=[ordered]@{}
foreach ($id in $outcomes.Keys) {
    $savedGrowth[$id]=$outcomes[$id].TerminalGrowth
    $outcomes[$id].TerminalGrowth=[decimal]'0.025'
}
$uniformGrowthWeighted=Get-WeightedAtRate -Rate $correctRate
foreach ($id in $outcomes.Keys) { $outcomes[$id].TerminalGrowth=$savedGrowth[$id] }
Write-Output ("Uniform 2.5% terminal growth|value {0:N6}|effect {1:N6}" -f $uniformGrowthWeighted,($uniformGrowthWeighted-$baseWeighted))

$finiteMoatWeighted=[decimal]0
foreach ($id in $outcomes.Keys) {
    $v=Get-FiniteMoatValue -Outcome $outcomes[$id] -Rate $correctRate -FadeYear 20
    $finiteMoatWeighted += $probabilities[$id]*$v
}
Write-Output ("20-year moat then RONC=r|value {0:N6}|effect {1:N6}" -f $finiteMoatWeighted,($finiteMoatWeighted-$baseWeighted))
