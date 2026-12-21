# Run through 03-refute-rebuild.ps1 -WriteTables. Amounts are USD billions.
$fourthQuarter2026 = @{ Revenue=142.268; Net=39.185; Ebit=46.493 }
$quarterlyConsensus = @{
    2027 = @(
        @{ Revenue=140.119; Net=41.319; Ebit=48.497 }
        @{ Revenue=152.173; Net=44.511; Ebit=51.617 }
        @{ Revenue=163.984; Net=47.631; Ebit=54.921 }
        @{ Revenue=179.540; Net=51.522; Ebit=61.412 }
    )
    2028 = @(
        @{ Revenue=172.711; Net=54.289; Ebit=63.441 }
        @{ Revenue=186.758; Net=57.840; Ebit=67.184 }
        @{ Revenue=197.622; Net=60.558; Ebit=70.990 }
    )
}
$fiscalConsensus2028 = @{ Revenue=785.756; Net=228.221; Ebit=272.878 }
$cutOffQuarter = 12/92
$originalPrinted = [ordered]@{B01=140.14;B02=244.23;B03=55.68;B04=82.25;B05=118.83;B06=140.12;B07=2.73}
$sizeResearch = [ordered]@{B01=@(800,1200);B02=@(950,1550);B03=@(610,800);B04=@(700,955);B05=@(665,910);B06=@(825,1275)}

function DisplayNumber ($value,$places=2) {
    ([math]::Round([decimal]$value,$places,[MidpointRounding]::AwayFromZero)).ToString(('F'+$places),$fixedFormat)
}

function MarkdownRow ([object[]]$cells) { '| '+($cells -join ' | ')+' |' }

function SaveText ($file,$rows) {
    $path=Join-Path $PSScriptRoot $file
    Set-Content -LiteralPath $path -Value $rows -Encoding UTF8
}

$workings=@('# Independent reproduction and corrections','','| Outcome | Modeled value | Rebuilt before findings | Corrected value |','|---|---:|---:|---:|')
foreach ($baseline in $orderedRuns[0].Cases.Values) {
    $id=$baseline.ID
    if ((DisplayNumber $baseline.FV) -ne (DisplayNumber $originalPrinted[$id])) {throw "Baseline cents disagree for $id"}
    $workings+=MarkdownRow @($id,(DisplayNumber $originalPrinted[$id]),(DisplayNumber $baseline.FV),(DisplayNumber $closing.Cases[$id].FV))
}
$workings+=@('','| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---|---|')
$effects=@('| Finding | Effect on weighted value per share |','|---|---:|')
for ($i=1; $i -lt $orderedRuns.Count; $i++) {
    $prior=$orderedRuns[$i-1]; $current=$orderedRuns[$i]
    $effect=[decimal](DisplayNumber $current.Printed)-[decimal](DisplayNumber $prior.Printed)
    $effects+=MarkdownRow @("F$i",(DisplayNumber $effect))
    foreach ($case in $current.Cases.Values) {
        $id=$case.ID; $old=$prior.Cases[$id]
        if ($case.FV -eq $old.FV -and $case.Prob -eq $old.Prob) { continue }
        $workings+=MarkdownRow @("F$i",$id,((DisplayNumber $old.Prob)+' -> '+(DisplayNumber $case.Prob)),((DisplayNumber $old.FV)+' -> '+(DisplayNumber $case.FV)))
    }
}
$workings+=@('')+$effects
$workings+=@('','| ID | Research P5 / P10 | Corrected P5 / P10 | Deviation P5 / P10 |','|---|---:|---:|---:|')
foreach ($case in $closing.Cases.Values) {
    if ($case.ID -eq 'B07') { continue }
    $target=$sizeResearch[$case.ID]
    $error5=$case.P5/$target[0]-1; $error10=$case.P10/$target[1]-1
    if ([math]::Abs($error5) -gt .25 -or [math]::Abs($error10) -gt .25) {throw "Size requires evidence review for $($case.ID)"}
    $workings+=MarkdownRow @($case.ID,($target -join ' / '),((DisplayNumber $case.P5 1)+' / '+(DisplayNumber $case.P10 1)),((DisplayNumber (100*$error5) 1)+'% / '+(DisplayNumber (100*$error10) 1)+'%'))
}
$workings+=@('','| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
$consensusMargins=@()
$q4_2028=@{}
foreach ($metric in 'Revenue','Net','Ebit') {
    $q4_2028[$metric]=$fiscalConsensus2028[$metric]-($quarterlyConsensus[2028] | ForEach-Object {$_[$metric]} | Measure-Object -Sum).Sum
}
$quarterlyConsensus[2028]+=$q4_2028
for ($period=1; $period -le 2; $period++) {
    $lastYearEnd=if ($period -eq 1) {$fourthQuarter2026} else {$quarterlyConsensus[2027][3]}
    $quarters=$quarterlyConsensus[(2026+$period)]
    $consensus=@{}
    foreach ($metric in 'Revenue','Net','Ebit') {
        $firstNineMonths=($quarters[0..2] | ForEach-Object {$_[$metric]} | Measure-Object -Sum).Sum
        $consensus[$metric]=$lastYearEnd[$metric]*$cutOffQuarter+$firstNineMonths+$quarters[3][$metric]*(1-$cutOffQuarter)
    }
    $weightedRevenue=0.0; $weightedNet=0.0; $weightedEbit=0.0; $operatingProbability=0.0
    foreach ($case in $closing.Cases.Values) {
        if ($case.ID -eq 'B07') {continue}
        $row=$case.Timeline[$period-1]
        $weightedRevenue+=[double]$case.Prob*$row.Revenue
        $weightedNet+=[double]$case.Prob*$row.Ni
        $weightedEbit+=[double]$case.Prob*$row.Operating
        $operatingProbability+=[double]$case.Prob
    }
    $main=$closing.Cases.B01.Timeline[$period-1]
    $workings+=MarkdownRow @($period,'Consensus, re-based',(DisplayNumber $consensus.Revenue),(DisplayNumber $consensus.Net),(DisplayNumber ($consensus.Net/$Shares)))
    $workings+=MarkdownRow @($period,'Weighted model, conditional on going concern',(DisplayNumber ($weightedRevenue/$operatingProbability)),(DisplayNumber ($weightedNet/$operatingProbability)),(DisplayNumber ($weightedNet/$operatingProbability/$Shares)))
    $workings+=MarkdownRow @($period,'B01 Integrated Adaptation',(DisplayNumber $main.Revenue),(DisplayNumber $main.Ni),(DisplayNumber ($main.Ni/$Shares)))
    $consensusMargins+="Period $period EBIT margins (%) consensus $(DisplayNumber (100*$consensus.Ebit/$consensus.Revenue)), weighted model $(DisplayNumber (100*$weightedEbit/$weightedRevenue)), and B01 $(DisplayNumber (100*$main.Margin))."
}
$workings+=@('')+$consensusMargins
$workings+=@('','| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
foreach ($id in $Scenarios.Keys) {
    $s=$sens[$id]
    $workings+=MarkdownRow @($id,(DisplayNumber $s.Minus),(DisplayNumber $s.Plus),(DisplayNumber $s.NoBorrow),((DisplayNumber $s.Peak)+' (P'+$s.PeakP+')'))
}
$workings+=MarkdownRow @('B07',(DisplayNumber (Get-Recovery ($DiscountRate-.01))),(DisplayNumber (Get-Recovery ($DiscountRate+.01))),'2.73','N/A')

$schedules=@('# Corrected outcomes only','', 'Period 1 ends December 19, 2027. Cash and reinvestment are common-attributable. Operating income and the balance-sheet totals are consolidated. Amounts are USD billions.')
$publication=$schedules
$rollups=@('| ID | P1 gross capex | Last P | Last growth | Last operating margin | Last net investment | Terminal NOPAT | Terminal net investment | Terminal borrowing | Terminal owner cash | PV forecast | PV terminal |','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($id in $Scenarios.Keys) {
    $case=$closing.Cases[$id]
    $first=$case.Timeline[0]; $last=$case.Timeline[-1]
    $grossCap=($first.CapexParts.Values | Measure-Object -Sum).Sum
    $lastGrowth=$last.Revenue/$case.Timeline[-2].Revenue-1
    $rollups+=MarkdownRow @($id,(DisplayNumber $grossCap 1),$last.P,((DisplayNumber ($lastGrowth*100) 1)+'%'),((DisplayNumber ($last.Margin*100) 1)+'%'),(DisplayNumber $last.Invest 1),(DisplayNumber $case.TermNopat 1),(DisplayNumber $case.TermInvest 1),(DisplayNumber $case.TermBorrow 1),(DisplayNumber $case.TermCash 1),(DisplayNumber $case.StagePv 1),(DisplayNumber $case.TermPv 1))
    $schedules+=@('',"## $id $($case.Name)",'','| P | Services sales / EBIT | Cloud sales / EBIT | Other Bets sales / EBIT | Unallocated EBIT | SBC | Reg. interest | Tax | Preferred | Capex | D&A | Delta working capital | Other reinvestment | NI to common | Net investment | Net borrowing | Owner cash | PV of owner cash | Operating assets | Operating liabilities | Debt | Book equity |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    $publication+=@('',"## $id $($case.Name)",'','| P | Sales | EBIT | Capex | D&A | Common NI | Net investment | New borrowing | Owner cash |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($t in $case.Timeline) {
        $cells=@($t.P)
        for ($segment=0; $segment -lt 3; $segment++) { $cells+=((DisplayNumber $t.Segments[$segment] 2)+' / '+(DisplayNumber $t.EbitParts[$segment] 2)) }
        $cells+=@($t.EbitParts[3],$t.Sbc,$t.Interest,$t.Tax,$t.Pref,$t.Capex,$t.Da,$t.Wc,$t.Other,$t.Ni,$t.Invest,$t.Borrow,$t.Cash,$t.Pv,$t.Assets,$t.Liabs,$t.Debt,$t.Equity) | ForEach-Object { DisplayNumber $_ 2 }
        $schedules+=MarkdownRow $cells
        $brief=@($t.P)
        $brief+=@($t.Revenue,$t.Operating,$t.Capex,$t.Da,$t.Ni,$t.Invest,$t.Borrow,$t.Cash) | ForEach-Object { DisplayNumber $_ 1 }
        $publication+=MarkdownRow $brief
    }
}
$schedules+=@('','Results at the horizon and in the terminal-year calculation','')+$rollups
$publication+=@('','Results at the horizon and in the terminal-year calculation','')+$rollups

$summary=@('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$jsonLines=@('['); $recomputed=0d; $sum=0d
foreach ($case in $closing.Cases.Values) {
    $value=DisplayNumber $case.FV
    $prob=DisplayNumber $case.Prob
    $recomputed+=[decimal]$value*[decimal]$prob
    $sum+=[decimal]$prob
    $safeName=ConvertTo-Json -InputObject $case.Name -Compress
    $summary+=MarkdownRow @($case.ID,$case.Name,$prob,$value)
    $comma=if ($case.ID -eq 'B07') {''} else {','}
    $jsonLines+='  {"name": '+$safeName+', "probability": '+$prob+', "fair_value": '+$value+'}'+$comma
}
$jsonLines+=']'
$decoded=(($jsonLines -join "`n") | ConvertFrom-Json)
if ($sum -ne 1d -or (DisplayNumber $recomputed) -ne (DisplayNumber $closing.Printed) -or $decoded.Count -ne $closing.Cases.Count) {throw 'Publication totals disagree'}
$index=0
foreach ($case in $closing.Cases.Values) {
    $exported=$decoded[$index++]
    if ($exported.name -ne $case.Name -or (DisplayNumber $exported.probability) -ne (DisplayNumber $case.Prob) -or (DisplayNumber $exported.fair_value) -ne (DisplayNumber $case.FV)) {throw 'Publication outcomes disagree'}
}
$workings+=@('',('**Weighted fair value per diluted share: $'+(DisplayNumber $recomputed)+'**'),'')+$summary
SaveText '03-refute-schedules.md' $schedules
SaveText '03-refute-publication-schedules.md' $publication
SaveText '03-refute-workings.md' $workings
SaveText '03-refute-outcomes.json' $jsonLines
$workings
"`nTerminal and guidance bridge:"
$rollups
