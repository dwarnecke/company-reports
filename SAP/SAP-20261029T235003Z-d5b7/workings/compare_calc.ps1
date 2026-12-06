# SAP Compare-stage calculations. All arithmetic uses System.Decimal and
# discount factors are built by repeated multiplication.
. .\refute_calc.ps1 | Out-Null

function C2([decimal]$x) { return ('{0:N2}' -f $x) }
function C4([decimal]$x) { return ('{0:N4}' -f $x) }

$shareBasic = [decimal]1150
$shareDiluted = [decimal]1157
$w26 = [decimal]63 / [decimal]365
$w27 = [decimal]302 / [decimal]365

$acquisitionAdjustmentRate = [decimal]327 / [decimal]29703

# O5 income is rebuilt from the stated revenue, margin, debt-rate and tax path.
$o5P1Pbt = [decimal]39500*[decimal]0.15 - [decimal]8550*[decimal]0.08 - [decimal]50
$o5P1Ni = $o5P1Pbt * ([decimal]1-[decimal]0.25)
$o5P2Ni = [decimal]33575*[decimal]0 - [decimal]8550*[decimal]0.09 - [decimal]50

$model = @{}
foreach ($t in 0..1) {
    $rev=[decimal]0; $ifrsNi=[decimal]0; $nonIfrsProxy=[decimal]0; $ebit=[decimal]0; $operatingAdjustment=[decimal]0
    foreach ($id in @('O1','O2','O3','O4')) {
        $p=$cases[$id].Probability
        $row=$currencyStep[$id].Rows[$t]
        $rev += $p*$row.Revenue
        $ebit += $p*$row.EBIT
        $ifrsNi += $p*$row.NI
        # SAP includes SBC in non-IFRS expense. The proxy therefore adds back
        # only acquisition-related operating charges at the reported 9M26
        # rate; 2027 FX/tax-interest adjustments cannot be forecast from SAP's
        # disclosure and remain a basis limitation.
        $operatingAdjustment += $p*$row.Revenue*$acquisitionAdjustmentRate
        $nonIfrsProxy += $p*($row.NI + $row.Revenue*$acquisitionAdjustmentRate*([decimal]1-$cases[$id].Tax))
    }
    if ($t -eq 0) {$o5Ni=$o5P1Ni; $o5Rev=[decimal]39500; $o5Ebit=[decimal]39500*[decimal]0.15}
    else {$o5Ni=$o5P2Ni; $o5Rev=[decimal]33575; $o5Ebit=[decimal]0}
    $rev += [decimal]0.005*$o5Rev
    $ebit += [decimal]0.005*$o5Ebit
    $ifrsNi += [decimal]0.005*$o5Ni
    $nonIfrsProxy += [decimal]0.005*$o5Ni
    $model[$t+1]=@{Revenue=$rev;EBIT=$ebit;Margin=$ebit/$rev;ProxyOpProfit=$ebit+$operatingAdjustment;ProxyMargin=($ebit+$operatingAdjustment)/$rev;IfrsNI=$ifrsNi;IfrsEPS=$ifrsNi/$shareDiluted;NonIfrsNI=$nonIfrsProxy;NonIfrsEPS=$nonIfrsProxy/$shareDiluted}
}

$fy26=@{Revenue=[decimal]40324;OpProfit=[decimal]11780;EPS=[decimal]7.06}
$fy27=@{Revenue=[decimal]45048;OpProfit=[decimal]13645;EPS=[decimal]8.37}
$fy28=@{Revenue=[decimal]50392;OpProfit=[decimal]15790;EPS=[decimal]9.52}
$h1Actual=@{Revenue=[decimal](29703-10270);OpProfit=[decimal](8639-3030);EPS=[decimal](5.20-1.89)}
$q3Consensus=@{Revenue=[decimal]10119;OpProfit=[decimal]2942;EPS=[decimal]1.80}
$q4Consensus=@{
    Revenue=$fy26.Revenue-$h1Actual.Revenue-$q3Consensus.Revenue
    OpProfit=$fy26.OpProfit-$h1Actual.OpProfit-$q3Consensus.OpProfit
    EPS=$fy26.EPS-$h1Actual.EPS-$q3Consensus.EPS
}
$cons=@{}
$cons[1]=@{
    Revenue=$q4Consensus.Revenue*([decimal]63/[decimal]92)+$fy27.Revenue*$w27
    OpProfit=$q4Consensus.OpProfit*([decimal]63/[decimal]92)+$fy27.OpProfit*$w27
    BasicEPS=$q4Consensus.EPS*([decimal]63/[decimal]92)+$fy27.EPS*$w27
}
$cons[2]=@{
    Revenue=$fy27.Revenue*$w26+$fy28.Revenue*$w27
    OpProfit=$fy27.OpProfit*$w26+$fy28.OpProfit*$w27
    BasicEPS=$fy27.EPS*$w26+$fy28.EPS*$w27
}
foreach ($t in 1..2) {
    $cons[$t].Margin=$cons[$t].OpProfit/$cons[$t].Revenue
    $cons[$t].NetIncomeProxy=$cons[$t].BasicEPS*$shareBasic
    $cons[$t].DilutedEPSProxy=$cons[$t].NetIncomeProxy/$shareDiluted
}

function Value-Tweak([string]$id,[decimal]$revenueFactor,[decimal]$marginAdd,[decimal]$rate) {
    $o=$cases[$id]; $base=$currencyStep[$id]
    $priorNwc=$baseNwc; $df=[decimal]1; $pv=[decimal]0
    for($t=0;$t -lt 10;$t++) {
        $rev=$base.Rows[$t].Revenue*$revenueFactor
        $margin=$o.Margin[$t]+$marginAdd
        $pbt=$rev*$margin-$debt*$o.DebtRate[$t]-[decimal]50
        if($pbt -gt 0){$tax=$pbt*$o.Tax}else{$tax=[decimal]0}
        $pat=$pbt-$tax; if($pat -gt 0){$nci=$pat*[decimal]0.01}else{$nci=[decimal]0}; $ni=$pat-$nci
        $nwc=$rev*$o.Nwc[$t]
        $cf=$ni+$rev*$o.DA[$t]-$rev*$o.Capex[$t]-($nwc-$priorNwc)-$rev*$o.Lease[$t]-$rev*$o.Other[$t]
        $df=$df*([decimal]1+$rate); $pv += $cf/$df; $priorNwc=$nwc
    }
    $rev11=$base.TerminalRevenue*$revenueFactor
    $pbt11=$rev11*($o.Margin[9]+$marginAdd)-$debt*$o.DebtRate[9]-[decimal]50
    if($pbt11 -gt 0){$tax11=$pbt11*$o.Tax}else{$tax11=[decimal]0}
    $pat11=$pbt11-$tax11; if($pat11 -gt 0){$nci11=$pat11*[decimal]0.01}else{$nci11=[decimal]0}; $ni11=$pat11-$nci11
    $nwc11=$rev11*$o.Nwc[9]
    $cf11=$ni11+$rev11*$o.DA[9]-$rev11*$o.Capex[9]-($nwc11-$priorNwc)-$rev11*$o.Lease[9]-$rev11*$o.Other[9]
    $pv += ($cf11/($rate-$o.G))/$df
    return ($pv+$liquidExcess+$equityInvestments)/$shares
}

$baseValues=@{}; $salesOnly=@{}; $marginOnlyOutside=@{}
foreach($id in @('O1','O2','O3','O4')) {
    $baseValues[$id]=$currencyStep[$id].Value
    $salesOnly[$id]=Value-Tweak $id ([decimal]1.004) ([decimal]0) $r
    $marginOnlyOutside[$id]=Value-Tweak $id ([decimal]1) ([decimal]0.005) $r
}
$baseValues.O5=$currencyStep.O5.Value
$salesOnly.O5=$baseValues.O5; $marginOnlyOutside.O5=$baseValues.O5

$weightedBase=Weighted $baseValues
$weightedSales=Weighted $salesOnly
$weightedMarginOutside=Weighted $marginOnlyOutside
$modelMultipleLow=$model[1].NonIfrsEPS*[decimal]25
$modelMultipleHigh=$model[1].NonIfrsEPS*[decimal]28

Write-Output 'Period|Model revenue|Model IFRS NI|Model diluted IFRS EPS|Model non-IFRS NI proxy|Model non-IFRS diluted EPS proxy|Consensus revenue|Consensus non-IFRS NI proxy|Consensus diluted EPS proxy'
foreach($t in 1..2) {
    Write-Output ("P{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $t,(C2 $model[$t].Revenue),(C2 $model[$t].IfrsNI),(C4 $model[$t].IfrsEPS),(C2 $model[$t].NonIfrsNI),(C4 $model[$t].NonIfrsEPS),(C2 $cons[$t].Revenue),(C2 $cons[$t].NetIncomeProxy),(C4 $cons[$t].DilutedEPSProxy))
}
Write-Output ("Model P1/P2 margins={0}/{1}; consensus={2}/{3}" -f (C4 $model[1].Margin),(C4 $model[2].Margin),(C4 $cons[1].Margin),(C4 $cons[2].Margin))
Write-Output ("Model P1/P2 non-IFRS margin proxies={0}/{1}" -f (C4 $model[1].ProxyMargin),(C4 $model[2].ProxyMargin))
Write-Output 'Outcome|P1 IFRS EPS|P1 non-IFRS EPS proxy|P2 IFRS EPS|P2 non-IFRS EPS proxy'
foreach($id in @('O1','O2','O3','O4')) {
    $p1=$currencyStep[$id].Rows[0]; $p2=$currencyStep[$id].Rows[1]
    $p1Proxy=($p1.NI+$p1.Revenue*$acquisitionAdjustmentRate*([decimal]1-$cases[$id].Tax))/$shareDiluted
    $p2Proxy=($p2.NI+$p2.Revenue*$acquisitionAdjustmentRate*([decimal]1-$cases[$id].Tax))/$shareDiluted
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $id,(C4 ($p1.NI/$shareDiluted)),(C4 $p1Proxy),(C4 ($p2.NI/$shareDiluted)),(C4 $p2Proxy))
}
Write-Output ("O5|{0}|{0}|{1}|{1}" -f (C4 ($o5P1Ni/$shareDiluted)),(C4 ($o5P2Ni/$shareDiluted)))
Write-Output ("Corrected weighted DCF={0}" -f (C4 $weightedBase))
Write-Output ("Berenberg sales +0.4% diagnostic={0}; effect={1}" -f (C4 $weightedSales),(C4 ($weightedSales-$weightedBase)))
Write-Output ("Berenberg margin +50bp diagnostic={0}; effect={1}" -f (C4 $weightedMarginOutside),(C4 ($weightedMarginOutside-$weightedBase)))
Write-Output ("Aardvark 25-28x applied to model P1 non-IFRS EPS proxy={0}-{1}; effects={2}-{3}" -f (C4 $modelMultipleLow),(C4 $modelMultipleHigh),(C4 ($modelMultipleLow-$weightedBase)),(C4 ($modelMultipleHigh-$weightedBase)))
Write-Output ("Morningstar EUR265 gap={0}" -f (C4 ([decimal]265-$weightedBase)))
Write-Output ("Refute margin-cap weighted effect={0}" -f (C4 ((Weighted @{O1=$marginOnly.O1.Value;O2=$marginOnly.O2.Value;O3=$marginOnly.O3.Value;O4=$marginOnly.O4.Value;O5=$marginOnly.O5.Value})-$weightedBase)))
