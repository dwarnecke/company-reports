# CRWV compare-stage diagnostics
# Units: USD millions except per-share values, ratios and dates.
# Re-bases outside fiscal-year consensus to the model's November-to-November
# periods and changes one outside valuation convention at a time.

$ErrorActionPreference = 'Stop'
$null = . .\04-refute-recompute.ps1

# Compare-stage probability correction: management disclosed signed prepayments
# on already-paid, post-initial-cycle infrastructure. The larger renewal ARR
# opportunity remains uncontracted, so only one point moves from O4 to O2.
$compareProb=@{}
foreach($id in $revisedProb.Keys){$compareProb[$id]=[decimal]$revisedProb[$id]}
$compareProb.O2=[decimal]0.28
$compareProb.O4=[decimal]0.13
$probabilityCheck=[decimal]0
foreach($id in $compareProb.Keys){$probabilityCheck += $compareProb[$id]}
if($probabilityCheck-ne[decimal]1){throw 'Compare probabilities do not sum to one.'}

function Rebase([decimal]$fyA,[decimal]$fyB,[int]$daysA,[int]$daysB) {
    (($fyA * [decimal]$daysA) + ($fyB * [decimal]$daysB)) / [decimal]($daysA + $daysB)
}

$p1Start = [datetime]'2026-11-11'
$p1Split = [datetime]'2027-01-01'
$p1EndExclusive = [datetime]'2027-11-11'
$p1Days2026 = ($p1Split - $p1Start).Days
$p1Days2027 = ($p1EndExclusive - $p1Split).Days

$p2Start = [datetime]'2027-11-11'
$p2Split = [datetime]'2028-01-01'
$p2EndExclusive = [datetime]'2028-11-11'
$p2Days2027 = ($p2Split - $p2Start).Days
$p2Days2028 = ($p2EndExclusive - $p2Split).Days

if(($p1Days2026+$p1Days2027)-ne365){throw 'P1 day count failed'}
if(($p2Days2027+$p2Days2028)-ne366){throw 'P2 day count failed'}

# S&P Global consensus reproduced by Simply Wall St; GAAP-like earnings series.
$sp = [ordered]@{
    FY26Revenue=[decimal]12876; FY27Revenue=[decimal]26448; FY28Revenue=[decimal]43677
    FY26NI=[decimal]-2862; FY27NI=[decimal]-2839; FY28NI=[decimal]-1117
}

# Tenet/Intrinio/FMP consensus; explicitly Street-adjusted and only displayed
# to the nearest $0.1 billion on the source page.
$street = [ordered]@{
    FY26Revenue=[decimal]12800; FY27Revenue=[decimal]26500; FY28Revenue=[decimal]42900
    FY26NI=[decimal]-1400; FY27NI=[decimal]-1100; FY28NI=[decimal]900
}

function ConsensusRows($source) {
    $p1Revenue=Rebase $source.FY26Revenue $source.FY27Revenue $p1Days2026 $p1Days2027
    $p2Revenue=Rebase $source.FY27Revenue $source.FY28Revenue $p2Days2027 $p2Days2028
    $p1NI=Rebase $source.FY26NI $source.FY27NI $p1Days2026 $p1Days2027
    $p2NI=Rebase $source.FY27NI $source.FY28NI $p2Days2027 $p2Days2028
    @(
        [pscustomobject]@{Period='P1';Revenue=$p1Revenue;NI=$p1NI;EPS=$p1NI/$shares},
        [pscustomobject]@{Period='P2';Revenue=$p2Revenue;NI=$p2NI;EPS=$p2NI/$shares}
    )
}

$spRows=ConsensusRows $sp
$streetRows=ConsensusRows $street

$modelRows=@()
foreach($p in 1,2){
    $wr=[decimal]0;$wn=[decimal]0
    foreach($x in $corrected){$wr += $compareProb[$x.ID]*$x.Rows[$p-1].Revenue;$wn += $compareProb[$x.ID]*$x.Rows[$p-1].NI}
    $modelRows += [pscustomobject]@{Period="P$p";Series='Probability-weighted model';Revenue=$wr;NI=$wn;EPS=$wn/$shares}
    $o3=$corrected|Where-Object ID -eq 'O3'
    $modelRows += [pscustomobject]@{Period="P$p";Series='O3 Capital treadmill';Revenue=$o3.Rows[$p-1].Revenue;NI=$o3.Rows[$p-1].NI;EPS=$o3.Rows[$p-1].NI/$shares}
}

# Gap bridge uses adjusted Street consensus because that source labels its basis.
$gapRows=@()
$gaapGapRows=@()
$o3Result=$corrected|Where-Object ID -eq 'O3'
$o3Def=$outcomes|Where-Object ID -eq 'O3'
foreach($p in 1,2){
    $outside=$streetRows[$p-1]
    $o3row=$o3Result.Rows[$p-1]
    $gap=$outside.NI-$o3row.NI
    $basisSBC=$o3row.Revenue*$o3Def.SBC[$p-1]
    $scale=($outside.Revenue-$o3row.Revenue)*($o3row.NI/$o3row.Revenue)
    $margin=$gap-$basisSBC-$scale
    $gapRows += [pscustomobject]@{Period="P$p";Gap=$gap;BasisSBC=$basisSBC;Scale=$scale;MarginAndOtherBasis=$margin;Check=$basisSBC+$scale+$margin-$gap}

    $gaapOutside=$spRows[$p-1]
    $gaapGap=$gaapOutside.NI-$o3row.NI
    $gaapScale=($gaapOutside.Revenue-$o3row.Revenue)*($o3row.NI/$o3row.Revenue)
    $gaapGapRows += [pscustomobject]@{Period="P$p";Gap=$gaapGap;Scale=$gaapScale;UnseparatedBasisAndMargin=$gaapGap-$gaapScale}
}

function WeightedAtRate([decimal]$testRate){
    $run=RunValuation $septStart $true $true $testRate $true
    $v=[decimal]0
    foreach($x in $run){$v += $compareProb[$x.ID]*$x.PerShare}
    $v
}

$baseWeighted=[decimal]0
$weightedEquity=[decimal]0
foreach($x in $corrected){
    $baseWeighted += $compareProb[$x.ID]*$x.PerShare
    $flooredEquity = if($x.Unfloored-gt0){$x.Unfloored}else{[decimal]0}
    $weightedEquity += $compareProb[$x.ID]*$flooredEquity
}

$rateRows=foreach($testRate in @([decimal]0.093,[decimal]0.09,[decimal]0.095,[decimal]0.10,[decimal]0.12,[decimal]0.121,[decimal]0.13)){
    $run=RunValuation $septStart $true $true $testRate $true
    $v=[decimal]0
    foreach($x in $run){$v += $compareProb[$x.ID]*$x.PerShare}
    $detail=($run|ForEach-Object{"$($_.ID)=$([math]::Round([double]($_.PerShare-(($corrected|Where-Object ID -eq $_.ID).PerShare)),4))"})-join';'
    [pscustomobject]@{Convention="r=$($testRate*100)%";Value=$v;Effect=$v-$baseWeighted;OutcomeEffects=$detail}
}

$shareRows=foreach($outsideShares in @([decimal]546,[decimal]560,[decimal]680)){
    $v=$weightedEquity/$outsideShares
    $detail=($corrected|ForEach-Object{
        $outsideValue=if($_.Unfloored-gt0){$_.Unfloored/$outsideShares}else{[decimal]0}
        "$($_.ID)=$([math]::Round([double]($outsideValue-$_.PerShare),4))"
    })-join';'
    [pscustomobject]@{Shares=$outsideShares;Value=$v;Effect=$v-$baseWeighted;OutcomeEffects=$detail}
}

function WeightedAtGrowth([decimal]$terminalGrowth){
    $saved=@{}
    foreach($o in $outcomes){$saved[$o.ID]=$o.g;if($o.DefaultPeriod-eq0){$o.g=$terminalGrowth}}
    $run=RunValuation $septStart $true $true $correctedR $true
    foreach($o in $outcomes){$o.g=$saved[$o.ID]}
    $v=[decimal]0
    foreach($x in $run){$v += $compareProb[$x.ID]*$x.PerShare}
    $detail=($run|ForEach-Object{"$($_.ID)=$([math]::Round([double]($_.PerShare-(($corrected|Where-Object ID -eq $_.ID).PerShare)),4))"})-join';'
    [pscustomobject]@{Convention="g=$($terminalGrowth*100)%";Value=$v;Effect=$v-$baseWeighted;OutcomeEffects=$detail}
}

function WeightedAtHorizon([int]$horizon){
    $total=[decimal]0;$details=@()
    foreach($o in $outcomes){
        $result=$corrected|Where-Object ID -eq $o.ID
        if($o.DefaultPeriod-gt0){$ps=$result.PerShare}
        else{
            $pv=[decimal]0
            1..$horizon|ForEach-Object{$p=$_;$pv += $result.Rows[$p-1].OCF/(Discount $correctedR $p)}
            $row=$result.Rows[$horizon-1]
            $termRevenue=$row.Revenue*(1+$o.g)
            $termEBIT=$termRevenue*$o.EBIT[$horizon-1]
            $nopat=$termEBIT*(1-$federalRate-$stateRate)
            $terminalRonic=if($o.ID-eq'O1'){$correctedR}else{$o.RONIC}
            $netInvestment=if($o.g-eq0){[decimal]0}else{$nopat*$o.g/$terminalRonic}
            $termDA=$termRevenue*$o.DA[$horizon-1]
            $termWC=$termRevenue*$o.WC[$horizon-1]
            $otherRate=$o.Other[$horizon-1]
            if($o.ID-in @('O1','O2','O3')){$otherRate=([decimal[]]@(0.08,0.06,0.04,0.02,0.01,0.005,0.005,0.005,0.005,0.005))[$horizon-1]}
            $termOther=$termRevenue*$otherRate
            $termCapex=$termDA+$netInvestment-$termWC-$termOther
            $termNB=$septStart.L*$netInvestment
            $termPretax=$termEBIT-($row.Debt*$o.Interest[$horizon-1])
            $termNOL=[decimal]$row.NOL
            $termTax=TaxExpense $termRevenue $termPretax ([ref]$termNOL)
            $termNI=$termPretax-$termTax
            $termOCF=$termNI+$termDA-$termCapex-$termWC-$termOther+$termNB
            $tv=$termOCF/($correctedR-$o.g)
            $unfloored=$pv+($tv/(Discount $correctedR $horizon))+$septStart.ExcessAssets
            $ps=if($unfloored-gt0){$unfloored/$shares}else{[decimal]0}
        }
        $total += $compareProb[$o.ID]*$ps
        $details += "$($o.ID)=$([math]::Round([double]($ps-$result.PerShare),4))"
    }
    [pscustomobject]@{Convention="explicit horizon=$horizon years";Value=$total;Effect=$total-$baseWeighted;OutcomeEffects=$details-join';'}
}

$growthRows=@([decimal]0,[decimal]0.02,[decimal]0.03,[decimal]0.04)|ForEach-Object{WeightedAtGrowth $_}
$horizonRows=@(5,7)|ForEach-Object{WeightedAtHorizon $_}

Write-Output "Day weights: P1 $p1Days2026/365 FY26 + $p1Days2027/365 FY27; P2 $p2Days2027/366 FY27 + $p2Days2028/366 FY28"
Write-Output 'Consensus rows rebased to model dates and model share count:'
foreach($x in $spRows){Write-Output ("{0}|S&P GAAP-like|Revenue={1:N3}|NI={2:N3}|EPS={3:N4}" -f $x.Period,$x.Revenue,$x.NI,$x.EPS)}
foreach($x in $streetRows){Write-Output ("{0}|Street adjusted|Revenue={1:N3}|NI={2:N3}|EPS={3:N4}" -f $x.Period,$x.Revenue,$x.NI,$x.EPS)}
foreach($x in $modelRows){Write-Output ("{0}|{1}|Revenue={2:N3}|NI={3:N3}|EPS={4:N4}" -f $x.Period,$x.Series,$x.Revenue,$x.NI,$x.EPS)}
Write-Output 'Adjusted-consensus versus O3 net-income gap bridge:'
$gapRows|Format-Table -AutoSize
Write-Output 'S&P earnings consensus versus O3 (basis and margin cannot be separated):'
$gaapGapRows|Format-Table -AutoSize
Write-Output 'Rate-only bridge from corrected weighted value:'
$rateRows|Format-Table -AutoSize
Write-Output 'Share-count-only bridge from corrected weighted equity:'
$shareRows|Format-Table -AutoSize
Write-Output 'Terminal-growth-only bridge:'
$growthRows|Format-Table -AutoSize
Write-Output 'Explicit-horizon-only bridge:'
$horizonRows|Format-Table -AutoSize

$consensusExport=@()
foreach($x in $spRows){$consensusExport += [pscustomobject]@{Period=$x.Period;Series='S&P GAAP-like consensus';Revenue=$x.Revenue;NetIncome=$x.NI;EPS=$x.EPS}}
foreach($x in $streetRows){$consensusExport += [pscustomobject]@{Period=$x.Period;Series='Street-adjusted consensus';Revenue=$x.Revenue;NetIncome=$x.NI;EPS=$x.EPS}}
$consensusExport += $modelRows|ForEach-Object{[pscustomobject]@{Period=$_.Period;Series=$_.Series;Revenue=$_.Revenue;NetIncome=$_.NI;EPS=$_.EPS}}
$consensusExport|Export-Csv -LiteralPath '.\05-compare-consensus.csv' -NoTypeInformation
$gapRows|Export-Csv -LiteralPath '.\05-compare-gaps.csv' -NoTypeInformation
$gaapGapRows|Export-Csv -LiteralPath '.\05-compare-gaap-gaps.csv' -NoTypeInformation
$rateRows|Export-Csv -LiteralPath '.\05-compare-rate-bridge.csv' -NoTypeInformation
$shareRows|Export-Csv -LiteralPath '.\05-compare-share-bridge.csv' -NoTypeInformation
$growthRows|Export-Csv -LiteralPath '.\05-compare-growth-bridge.csv' -NoTypeInformation
$horizonRows|Export-Csv -LiteralPath '.\05-compare-horizon-bridge.csv' -NoTypeInformation
