$ErrorActionPreference='Stop'

# MarketScreener, Financials, Projected Income Statement, retrieved 2026-12-04.
# USD billions. FY2028 Q4 is inferred from the annual estimate and Q1-Q3.
$shares=275.909d
$partial=27d/92d
$annualSales=@(7.337d,8.368d)
$annualIncome=@(1.650d,1.988d)
$fourthSales=@(1.715d,1.944d,(8.368d-1.968d-2.078d-2.167d))
$fourthIncome=@(0.3483d,0.4716d,(1.988d-0.4820d-0.5151d-0.5256d))
$rate=0.0508d+0.0462d
$excess=1.3176137826086956521739130435d
$debtShare=2.650d/8.120243d
$g=0.035d
$returns=@{A=0.16d;B=0.18d;C=$rate;D=0.15d;F=0.13d}
$debtRates=@{A=0.055d;B=0.055d;C=0.062d;D=0.060d;F=0.061d}
$researchSizes=@{A=@(10.5d,15.5d);B=@(13d,22d);C=@(7.9d,10.5d);D=@(9.2d,13.4d);F=@(8.8d,12.2d)}
$order=@('A','B','C','D','F','E')

if(110d/1.1d -ne 100d -or 121d/(1.1d*1.1d) -ne 100d){throw 'Known check failed'}
$original=Import-Csv (Join-Path $PSScriptRoot '03-refute-stage-0-values.csv')
$first=Import-Csv (Join-Path $PSScriptRoot '03-refute-stage-1-values.csv')
$final=Import-Csv (Join-Path $PSScriptRoot '03-refute-stage-2-values.csv')
$rows=Import-Csv (Join-Path $PSScriptRoot '03-refute-stage-2-schedules.csv')
$sourceRowCount=70
if($rows.Count -ne $sourceRowCount){throw 'Annual row count mismatch'}

function Weighted($Values){
    $sum=0d
    foreach($line in $Values){$sum+=[decimal]$line.Display*[decimal]$line.P}
    $sum
}
function Export-Markdown($Name,[string[]]$Lines){
    $Lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot $Name) -Encoding utf8
    $Lines
}

$baselineWeight=Weighted $original
$middleWeight=Weighted $first
$finalWeight=Weighted $final
$probability=0d
$jsonLines=[System.Collections.Generic.List[string]]::new()
$outcome=[System.Collections.Generic.List[string]]::new()
$change=[System.Collections.Generic.List[string]]::new()
$sens=[System.Collections.Generic.List[string]]::new()
$detail=[System.Collections.Generic.List[string]]::new()
$annual=[System.Collections.Generic.List[string]]::new()
$outcome.Add('| ID | Name | Probability | Per-share value |')
$outcome.Add('|---|---|---:|---:|')
$change.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$change.Add('|---|---|---:|---:|')
$sens.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |')
$sens.Add('|---|---:|---:|---:|---:|')
$detail.Add('| ID | Horizon | P1 EBIT % | P2 EBIT % | P2 to P5 incremental EBIT on sales | P3 / P4 / P5 hardware sales | Last sales growth % | Last EBIT % | Last cash R&D % | Last SBC % | Last capex % | Terminal NOPAT | Terminal NI | Terminal investment | Terminal net borrowing | Terminal owner cash | Terminal value | Explicit PV | Terminal PV |')
$detail.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach($id in $order){
    $v=$final | Where-Object ID -eq $id
    $mid=$first | Where-Object ID -eq $id
    $old=$original | Where-Object ID -eq $id
    if(@($v).Count -ne 1 -or $v.P -ne $mid.P -or $v.P -ne $old.P){throw "Invalid identity $id"}
    $p=[decimal]$v.P
    if($p -lt 0.01d -or $p -gt 1d -or ($p -ge 0.10d -and $p%0.05d -ne 0d) -or $p%0.01d -ne 0d){throw "Invalid probability $id"}
    $probability+=$p
    $num=[decimal]$v.Display
    $jsonName=ConvertTo-Json -InputObject $v.Name -Compress
    $jsonLines.Add(('  {{"name": {0}, "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $jsonName,$p,$num))
    $outcome.Add(('| {0} | {1} | {2:0.00} | ${3:0.00} |' -f $id,$v.Name,$p,$num))
    if($id -eq 'E'){continue}
    $change.Add(('| F1 | {0} | {1:0.00} -> {1:0.00} | ${2:0.00} -> ${3:0.00} |' -f $id,$p,[decimal]$old.Display,[decimal]$mid.Display))
    $change.Add(('| F2 | {0} | {1:0.00} -> {1:0.00} | ${2:0.00} -> ${3:0.00} |' -f $id,$p,[decimal]$mid.Display,$num))
    $sens.Add(('| {0} | ${1:0.00} | ${2:0.00} | ${3:0.00} | ${4:0.00} |' -f $id,[decimal]$v.RateDown,[decimal]$v.RateUp,[decimal]$v.NoBorrow,[decimal]$v.NoFade))
    $schedule=@($rows | Where-Object ID -eq $id)
    $end=$schedule[-1]
    $p5Gap=[decimal]$schedule[4].Revenue/$researchSizes[$id][0]-1d
    $p10Gap=[decimal]$schedule[9].Revenue/$researchSizes[$id][1]-1d
    if([math]::Abs($p5Gap) -gt 0.25d -or [math]::Abs($p10Gap) -gt 0.25d){throw "Research size threshold exceeded by $id"}
    'ID {0}, research-size gaps P5 {1:P2} and P10 {2:P2}, terminal NOPAT reinvested {3:P2}.' -f $id,$p5Gap,$p10Gap,($g/$returns[$id])
    $comp=1d
    $sumPv=0d
    $annual.Add(('### {0}. {1}' -f $id,$v.Name))
    $annual.Add('')
    $annual.Add('| P | EBIT margin | NI | D&A | Capex | Change in WC | Other investment | Net borrowing | Owner cash | WC / Capital / Debt / Equity |')
    $annual.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($row in $schedule){
        $net=[decimal]$row.NI
        $da=[decimal]$row.DA
        $cap=[decimal]$row.Capex
        $wc=[decimal]$row.ChangeWC
        $other=[decimal]$row.Other
        $loan=[decimal]$row.NewBorrowing
        $owner=$net+$da-$cap-$wc-$other+$loan
        $capTotal=[decimal]$row.Capital
        $debt=[decimal]$row.Debt
        $equity=[decimal]$row.Equity
        $opMargin=[decimal]$row.EBIT/[decimal]$row.Revenue
        if([math]::Abs($owner-[decimal]$row.Owner) -gt 0.000000001d -or [math]::Abs($capTotal-$debt-$equity) -gt 0.000000001d){throw "Row mismatch $id $($row.P)"}
        $comp*=1d+$rate
        $sumPv+=$owner/$comp
        $annual.Add(('| {0} | {1:P2} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} / {10:F3} / {11:F3} / {12:F3} |' -f $row.P,$opMargin,$net,$da,$cap,$wc,$other,$loan,$owner,[decimal]$row.WC,$capTotal,$debt,$equity))
    }
    $annual.Add('')
    $terminalNopat=[decimal]$end.EBIT*(1d+$g)*0.74d
    $terminalNi=$terminalNopat-[decimal]$end.Debt*$debtRates[$id]*0.74d
    $terminalInvestment=$g/$returns[$id]*$terminalNopat
    $terminalLoan=$debtShare*$terminalInvestment
    $terminalCash=$terminalNi-$terminalInvestment+$terminalLoan
    $terminalValue=$terminalCash/($rate-$g)
    $pvTerm=$terminalValue/$comp
    $raw=($sumPv+$pvTerm+$excess)*1000d/$shares
    if([math]::Round($raw,2,[MidpointRounding]::AwayFromZero) -ne $num){throw "Value mismatch $id"}
    $increment=([decimal]$schedule[4].EBIT-[decimal]$schedule[1].EBIT)/([decimal]$schedule[4].Revenue-[decimal]$schedule[1].Revenue)
    $growth=[decimal]$end.Revenue/[decimal]$schedule[-2].Revenue-1d
    $startMargin=[decimal]$schedule[0].EBIT/[decimal]$schedule[0].Revenue
    $secondMargin=[decimal]$schedule[1].EBIT/[decimal]$schedule[1].Revenue
    $finishMargin=[decimal]$end.EBIT/[decimal]$end.Revenue
    $research=[decimal]$end.Research/[decimal]$end.Revenue
    $sbc=[decimal]$end.SBC/[decimal]$end.Revenue
    $capRate=[decimal]$end.Capex/[decimal]$end.Revenue
    if($id -eq 'A'){
        $opening=$schedule[0]
        $adjustedOperating=([decimal]$opening.EBIT+[decimal]$opening.SBC+[decimal]$opening.AcqAm+[decimal]$opening.Integration)/[decimal]$opening.Revenue
        'P1 A adjusted operating proxy {0:P2}. Terminal issuance growth on opening debt {1:P2}.' -f $adjustedOperating,($terminalLoan/[decimal]$end.Debt)
    }
    $detail.Add(('| {0} | {1} | {2:P2} | {3:P2} | {4:P2} | - | {5:P2} | {6:P2} | {7:P2} | {8:P2} | {9:P2} | {10:F3} | {11:F3} | {12:F3} | {13:F3} | {14:F3} | {15:F3} | {16:F3} | {17:F3} |' -f $id,$end.P,$startMargin,$secondMargin,$increment,$growth,$finishMargin,$research,$sbc,$capRate,$terminalNopat,$terminalNi,$terminalInvestment,$terminalLoan,$terminalCash,$terminalValue,$sumPv,$pvTerm))
}

if([math]::Abs($probability-1d) -gt 0.000000001d){throw 'Probability sum must equal 1'}
$jsonText="[`n"+($jsonLines -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $jsonText
$jsonWeight=0d
for($i=0;$i -lt $order.Count;$i++){
    $row=$parsed[$i]
    $value=$final | Where-Object ID -eq $order[$i]
    if(($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $row.name -cne $value.Name -or [decimal]$row.probability -ne [decimal]$value.P -or [decimal]$row.fair_value -ne [decimal]$value.Display){throw 'JSON differs from table'}
    $jsonWeight+=[decimal]$row.probability*[decimal]$row.fair_value
}
if($parsed.Count -ne $final.Count -or $jsonWeight -ne $finalWeight){throw 'JSON aggregate mismatch'}

$comparisons=[System.Collections.Generic.List[string]]::new()
$gaps=[System.Collections.Generic.List[string]]::new()
$comparisons.Add('| Period | Series | Revenue | Net income | EPS |')
$comparisons.Add('|---|---|---:|---:|---:|')
$gaps.Add('| Period | Net income gap | Basis | Scale | Margin |')
$gaps.Add('|---|---:|---|---:|---|')
for($i=0;$i -lt 2;$i++){
    $period=$i+1
    $base=$rows | Where-Object {$_.ID -eq 'A' -and [int]$_.P -eq $period}
    $marketSales=$annualSales[$i]+$partial*($fourthSales[$i]-$fourthSales[$i+1])
    $marketNi=$annualIncome[$i]+$partial*($fourthIncome[$i]-$fourthIncome[$i+1])
    $weightedSales=0d
    $weightedNi=0d
    foreach($item in $rows | Where-Object {[int]$_.P -eq $period}){
        $p=[decimal]($final | Where-Object ID -eq $item.ID).P
        $weightedSales+=$p*[decimal]$item.Revenue
        $weightedNi+=$p*[decimal]$item.NI
    }
    $gap=$marketNi-[decimal]$base.NI
    $scale=($marketSales-[decimal]$base.Revenue)*([decimal]$base.NI/[decimal]$base.Revenue)
    $residual=$gap-$scale
    $comparisons.Add(('| P{0} | MarketScreener, rebased | {1:F3} | {2:F3} | ${3:F2} |' -f $period,$marketSales,$marketNi,($marketNi*1000d/$shares)))
    $comparisons.Add(('| P{0} | Probability-weighted model | {1:F3} | {2:F3} | ${3:F2} |' -f $period,$weightedSales,$weightedNi,($weightedNi*1000d/$shares)))
    $comparisons.Add(('| P{0} | A Qualified Flow | {1:F3} | {2:F3} | ${3:F2} |' -f $period,[decimal]$base.Revenue,[decimal]$base.NI,([decimal]$base.NI*1000d/$shares)))
    $gaps.Add(('| P{0} | {1:+0.0000;-0.0000;0.0000} | Not computable | {2:+0.0000;-0.0000;0.0000} | Not computable separately. With basis, {3:+0.0000;-0.0000;0.0000} |' -f $period,$gap,$scale,$residual))
}
$totals='Weighted from printed rows {0:F6} -> {1:F6} -> {2:F6}. Effects {3:+0.0000;-0.0000;0.0000} / {4:+0.0000;-0.0000;0.0000}. Probability {5:G}. JSON verified.' -f $baselineWeight,$middleWeight,$finalWeight,($middleWeight-$baselineWeight),($finalWeight-$middleWeight),$probability
$totals
Export-Markdown '03-refute-tables.md' @($detail.ToArray()+@('')+$comparisons.ToArray()+@('')+$gaps.ToArray()+@('')+$sens.ToArray()+@('')+$outcome.ToArray()+@('')+($change.ToArray() | Select-Object -First 2)+@($change.ToArray() | Select-Object -Skip 2 | Sort-Object)+@('',$totals,'',$jsonText))
$annual | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding utf8
$jsonText | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding utf8

