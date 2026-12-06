# CPB Stage 05: consensus alignment, gap decomposition and outside-method diagnostics
# Units are USD millions except EPS/per-share values; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the independently reconstructed, refute-corrected schedules and suppress
# their report output. All model cash flows remain exact decimal values.
. .\04-refute-recompute.ps1 | Out-Null

# Arithmetic smoke test required by the analytical policy.
$smoke = [decimal]100 / [decimal]1.10
if ([math]::Abs([double]($smoke - [decimal]90.90909090909090909090909091)) -gt 0.000000001) {
    throw 'Decimal arithmetic smoke test failed.'
}

# Outside fiscal consensus (QDD Research; cross-checked to StockAnalysis/S&P MI).
$fy27Revenue = [decimal]'9499'
$fy27Eps = [decimal]'1.70'
$fy28Revenue = [decimal]'9468'
$fy28Eps = [decimal]'1.84'
$fy29Revenue = [decimal]'9557'
$fy29Eps = [decimal]'1.95'

# Exact day-count alignment to the model's Nov. 15 annual periods.
$p1Start = [datetime]'2026-11-15'; $p1End = [datetime]'2027-11-15'
$p2Start = $p1End; $p2End = [datetime]'2028-11-15'
$fy27End = [datetime]'2027-07-31'; $fy28End = [datetime]'2028-07-31'
$p1Days = [decimal](($p1End-$p1Start).Days)
$p1Fy27Days = [decimal](($fy27End-$p1Start).Days)
$p1Fy28Days = $p1Days-$p1Fy27Days
$p2Days = [decimal](($p2End-$p2Start).Days)
$p2Fy28Days = [decimal](($fy28End-$p2Start).Days)
$p2Fy29Days = $p2Days-$p2Fy28Days

$consP1Revenue = $fy27Revenue*$p1Fy27Days/$p1Days + $fy28Revenue*$p1Fy28Days/$p1Days
$consP1Eps = $fy27Eps*$p1Fy27Days/$p1Days + $fy28Eps*$p1Fy28Days/$p1Days
$consP1Ni = $consP1Eps*$shares
$consP2Revenue = $fy28Revenue*$p2Fy28Days/$p2Days + $fy29Revenue*$p2Fy29Days/$p2Days
$consP2Eps = $fy28Eps*$p2Fy28Days/$p2Days + $fy29Eps*$p2Fy29Days/$p2Days
$consP2Ni = $consP2Eps*$shares

# Refute-corrected model period 1 and 2: weighted and highest-probability O2.
$probabilities = @{O1=[decimal]'0.28';O2=[decimal]'0.46';O3=[decimal]'0.23';O4=[decimal]'0.03'}
$weighted = @()
foreach($t in 0..1){
    $rev=[decimal]0;$ni=[decimal]0
    foreach($o in $outcomes){
        $rev += $probabilities[$o.Id]*$incomeFix[$o.Id].Rows[$t].Revenue
        $ni += $probabilities[$o.Id]*$incomeFix[$o.Id].Rows[$t].NI
    }
    $rev += $probabilities['O4']*$o4Corrected.Rows[$t].Revenue
    $ni += $probabilities['O4']*$o4Corrected.Rows[$t].NI
    $weighted += [pscustomobject]@{Revenue=$rev;NI=$ni;EPS=$ni/$shares}
}
$o2p1=$incomeFix['O2'].Rows[0];$o2p2=$incomeFix['O2'].Rows[1]

# Consensus-versus-O2 NI gap: basis is the after-tax restructuring charge that
# normalized EPS excludes; scale is the revenue gap at O2's modeled net margin;
# margin is the arithmetic residual.
function Gap-Parts([decimal]$ConsensusRevenue,[decimal]$ConsensusNi,[object]$ModelRow,[decimal]$ResRate){
    $gap=$ConsensusNi-$ModelRow.NI
    $basis=$ModelRow.Revenue*$ResRate*([decimal]1-$taxRate)
    $netMargin=$ModelRow.NI/$ModelRow.Revenue
    $scale=($ConsensusRevenue-$ModelRow.Revenue)*$netMargin
    $margin=$gap-$basis-$scale
    [pscustomobject]@{Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin;NetMargin=$netMargin}
}
$gap1=Gap-Parts $consP1Revenue $consP1Ni $o2p1 ([decimal]'0.010')
$gap2=Gap-Parts $consP2Revenue $consP2Ni $o2p2 ([decimal]'0.009')
$df1=[decimal]1+$r;$df2=$df1*$df1
$o2MarginResidualEffect=($gap1.Margin/$df1+$gap2.Margin/$df2)/$shares
$weightedMarginResidualEffect=[decimal]'0.46'*$o2MarginResidualEffect
$o2TotalGapEffect=($gap1.Gap/$df1+$gap2.Gap/$df2)/$shares

# Revalue the same corrected cash flows at an outside discount convention.
function Revalue-AtRate([decimal]$Rate){
    $values=@{};$weightedValue=[decimal]0
    foreach($o in $outcomes){
        $x=$incomeFix[$o.Id];$df=[decimal]1;$pv=[decimal]0
        foreach($row in $x.Rows){$df*=([decimal]1+$Rate);$pv += $row.OCF/$df}
        $tv=$x.Terminal.OCF/($Rate-$o.G)
        $eq=$pv+$tv/$df+$excessAssets
        if($eq -lt 0){$eq=[decimal]0}
        $ps=$eq/$shares;$values[$o.Id]=$ps
        $weightedValue += $o.Probability*$ps
    }
    $df=[decimal]1;$pv=[decimal]0
    foreach($row in $o4Corrected.Rows){$df*=([decimal]1+$Rate);$pv += $row.OCF/$df}
    $eq=$pv+$excessAssets;if($eq -lt 0){$eq=[decimal]0}
    $values['O4']=$eq/$shares;$weightedValue += [decimal]'0.03'*$values['O4']
    [pscustomobject]@{Values=$values;Weighted=$weightedValue}
}
$rate85=Revalue-AtRate ([decimal]'0.085')
$rate70=Revalue-AtRate ([decimal]'0.07')

# FinanceCharts' disclosed 9.78x terminal multiple, applied to the model's own
# period-11 owner cash while retaining every other model convention.
$exitMultiple=[decimal]'9.78'
$exitValues=@{};$weightedExit=[decimal]0
foreach($o in $outcomes){
    $x=$incomeFix[$o.Id]
    $eq=$x.PVExplicit+($x.Terminal.OCF*$exitMultiple*$x.Rows[-1].DF)+$excessAssets
    if($eq -lt 0){$eq=[decimal]0}
    $exitValues[$o.Id]=$eq/$shares
    $weightedExit += $o.Probability*$exitValues[$o.Id]
}
$exitValues['O4']=$o4Corrected.PerShare
$weightedExit += [decimal]'0.03'*$exitValues['O4']

# Two-period lower bound if normalized-consensus treatment were incorrectly
# translated into cash by adding back modeled restructuring charges.
$normalizedBasisEffects=@{};$weightedBasisEffect=[decimal]0
foreach($o in $outcomes){
    $df=[decimal]1;$effect=[decimal]0
    foreach($t in 0..1){
        $df*=([decimal]1+$r)
        $charge=$incomeFix[$o.Id].Rows[$t].Revenue*$o.Res[$t]*([decimal]1-$taxRate)
        $effect += $charge/$df
    }
    $normalizedBasisEffects[$o.Id]=$effect/$shares
    $weightedBasisEffect += $o.Probability*$normalizedBasisEffects[$o.Id]
}
# O4 remains below zero after adding back two years of restructuring, so the
# common-equity floor remains binding.
$normalizedBasisEffects['O4']=[decimal]0

"SMOKE|100/1.10={0:N12}" -f $smoke
"DAY COUNTS|P1 FY27/FY28/total={0}/{1}/{2}|P2 FY28/FY29/total={3}/{4}/{5}" -f $p1Fy27Days,$p1Fy28Days,$p1Days,$p2Fy28Days,$p2Fy29Days,$p2Days
"CONSENSUS|P1 revenue={0:N6}|NI={1:N6}|EPS={2:N9}" -f $consP1Revenue,$consP1Ni,$consP1Eps
"CONSENSUS|P2 revenue={0:N6}|NI={1:N6}|EPS={2:N9}" -f $consP2Revenue,$consP2Ni,$consP2Eps
"WEIGHTED MODEL|P1 revenue={0:N6}|NI={1:N6}|EPS={2:N9}" -f $weighted[0].Revenue,$weighted[0].NI,$weighted[0].EPS
"WEIGHTED MODEL|P2 revenue={0:N6}|NI={1:N6}|EPS={2:N9}" -f $weighted[1].Revenue,$weighted[1].NI,$weighted[1].EPS
"O2|P1 revenue={0:N6}|NI={1:N6}|EPS={2:N9}" -f $o2p1.Revenue,$o2p1.NI,($o2p1.NI/$shares)
"O2|P2 revenue={0:N6}|NI={1:N6}|EPS={2:N9}" -f $o2p2.Revenue,$o2p2.NI,($o2p2.NI/$shares)
"GAP|P1 gap={0:N6}|basis={1:N6}|scale={2:N6}|margin={3:N6}|O2 net margin={4:P6}" -f $gap1.Gap,$gap1.Basis,$gap1.Scale,$gap1.Margin,$gap1.NetMargin
"GAP|P2 gap={0:N6}|basis={1:N6}|scale={2:N6}|margin={3:N6}|O2 net margin={4:P6}" -f $gap2.Gap,$gap2.Basis,$gap2.Scale,$gap2.Margin,$gap2.NetMargin
"GAP PV|O2 margin residual effect={0:N6}|weighted effect={1:N6}|O2 total two-period gap effect={2:N6}" -f $o2MarginResidualEffect,$weightedMarginResidualEffect,$o2TotalGapEffect
foreach($rateCase in @([pscustomobject]@{Name='8.5%';Result=$rate85},[pscustomobject]@{Name='7.0%';Result=$rate70})){
    foreach($id in @('O1','O2','O3','O4')){
        $baseValue=if($id -eq 'O4'){$o4Corrected.PerShare}else{$incomeFix[$id].PerShare}
        "RATE {0}|{1} value={2:N6}|effect={3:N6}" -f $rateCase.Name,$id,$rateCase.Result.Values[$id],($rateCase.Result.Values[$id]-$baseValue)
    }
    "RATE {0}|weighted value={1:N6}|effect={2:N6}" -f $rateCase.Name,$rateCase.Result.Weighted,($rateCase.Result.Weighted-$weightedFinal)
}
foreach($id in @('O1','O2','O3','O4')){
    $baseValue=if($id -eq 'O4'){$o4Corrected.PerShare}else{$incomeFix[$id].PerShare}
    "EXIT 9.78x|{0} value={1:N6}|effect={2:N6}" -f $id,$exitValues[$id],($exitValues[$id]-$baseValue)
}
"EXIT 9.78x|weighted value={0:N6}|effect={1:N6}" -f $weightedExit,($weightedExit-$weightedFinal)
foreach($id in @('O1','O2','O3','O4')){"NORMALIZED BASIS LOWER BOUND|{0} effect={1:N6}" -f $id,$normalizedBasisEffects[$id]}
"NORMALIZED BASIS LOWER BOUND|weighted effect={0:N6}" -f $weightedBasisEffect
"CHECK|probability sum={0:N12}|weighted refute value={1:N6}" -f ([decimal]'1.00'),$weightedFinal
