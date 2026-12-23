$ErrorActionPreference='Stop'
[Threading.Thread]::CurrentThread.CurrentCulture=[cultureinfo]'en-US'
# December 18 S&P Global via Simply Wall St, Earnings and Revenue Growth Forecasts.
$annualRevenue=@(1178.,1274.,1391.)
$annualEarnings=@(215.,249.1,282.2)
$shares=[decimal]58.586893
$tail=10./92.
$salesSeasonality=(1177.-886.196)/1177.
$earningsSeasonality=($annualEarnings[0]-160.991)/$annualEarnings[0]
$normalizerRate=.096
$normalizerCash=23.046
$outsideTerminal=16200.
$outsideCashFlows=@(425.4,474.2,512.6,547.6,580.3,611.3,641.3,670.9,700.4,730.2)
$recordedCfo=390.364
$recordedCapex=10.757
$recordedSbc=120.680
$priorEBIT=@(209.881,261.596,279.800)
$unusualAdj=@(0.,7.002,(-6.882+2.937))
$capitalProxy=@(373.664,446.967,500.981)
$commonTax=.25
$marketNow=23000.
$marketP10=45300.
$startingSales=1177.

$all=Import-Csv (Join-Path $PSScriptRoot '03-refute-rebuild.csv')
$original=Import-Csv (Join-Path $PSScriptRoot '02-model-summary.csv')
$final=@($all | Where-Object Mode -eq Expanded)
$ids=@('A','B','C','D','E','F','G')
function Bill($s){'{0:N1}' -f [double]$s}
function Dollars($x){'{0:F2}' -f [decimal]$x}
function Ratio($x){'{0:P1}' -f [double]$x}
function RoundedPrice($x){[math]::Round([decimal]$x,2,[MidpointRounding]::AwayFromZero)}
function WriteRows($name,$rows){$rows | Set-Content -LiteralPath (Join-Path $PSScriptRoot "03-refute-$name.md") -Encoding UTF8}
function Weight($entries) {
    $value=[decimal]0
    $total=[decimal]0
    foreach($x in $entries){$total+=[decimal]$x.Prob; $value+=[decimal]$x.Prob*(RoundedPrice $x.Price)}
    if($total -ne 1){throw 'Probabilities must add to 1.'}
    $value
}
$work=@('| Outcome | Modeled value | Your recomputed value |','|---|---:|---:|')
$sens=@('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$size=@('| ID | P5 sales vs research | P10 sales vs research | Largest absolute difference | Final growth | Final EBIT margin |','|---|---:|---:|---:|---:|---:|')
$terminal=@('| ID | PV annual CF | PV terminal | Terminal NI/NOPAT | Terminal investment | Terminal owner CF | R | NOPAT reinvested |','|---|---:|---:|---:|---:|---:|---:|---:|')
$out=@('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$log=@('| Finding | ID | Probability before → after | Value before → after |','|---|---|---:|---:|')
$json=@('[')
foreach($id in $ids){
    $previous=$original | Where-Object ID -eq $id
    $attempt=$all | Where-Object {$_.Mode -eq 'Independent' -and $_.ID -eq $id}
    $aligned=$all | Where-Object {$_.Mode -eq 'AlignedSales' -and $_.ID -eq $id}
    $withStub=$all | Where-Object {$_.Mode -eq 'Corrected' -and $_.ID -eq $id}
    $f=$final | Where-Object ID -eq $id
    if($id -eq 'G'){
        $work+='| G | — | USD{0} (new) |' -f (Dollars $f.Price)
    } else {
        if((RoundedPrice $attempt.Price) -ne (RoundedPrice $previous.PerShare)){throw "Independent baseline differs in $id."}
        $work+='| {0} | USD{1} | USD{2} |' -f $id,(Dollars $previous.PerShare),(Dollars $attempt.Price)
    }
    $peak='—'
    if($id -ne 'F'){$peak='USD{0} (P{1})' -f (Dollars $f.Peak),$f.PeakYear}
    $sens+='| {0} | USD{1} | USD{2} | USD{3} | {4} |' -f $id,(Dollars $f.Low),(Dollars $f.High),(Dollars $f.NoBorrow),$peak
    $out+='| {0} | {1} | {2} | USD{3} |' -f $id,$f.Name,(Dollars $f.Prob),(Dollars $f.Price)
    $comma=','
    if($id -eq 'G'){$comma=''}
    $json+='  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}{3}' -f $f.Name,(Dollars $f.Prob),(Dollars $f.Price),$comma
    if($id -eq 'F'){continue}
    $size+='| {0} | {1} / {2} | {3} / {4} | {5} | {6} | {7} |' -f $id,(Bill $f.P5),(Bill ([double]$f.P5/(1+[double]$f.P5Gap))),(Bill $f.P10),(Bill ([double]$f.P10/(1+[double]$f.P10Gap))),(Ratio ([math]::Max([math]::Abs([double]$f.P5Gap),[math]::Abs([double]$f.P10Gap)))),(Ratio $f.LastGrowth),(Ratio $f.LastMargin)
    $terminal+='| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $id,(Bill $f.PVForecast),(Bill $f.PVTerminal),(Bill $f.TerminalNI),(Bill $f.TerminalInvestment),(Bill $f.TerminalOCF),(Ratio $f.Return),(Ratio (.0325/[double]$f.Return))
    if($id -eq 'G'){
        $log+='| F12 | G | 0.00 → {0:F2} | — → USD{1} |' -f [decimal]$f.Prob,(Dollars $f.Price)
    } else {
        $prob='{0:F2} → {0:F2}' -f [decimal]$attempt.Prob
        $log+='| F1 | {0} | {1} | USD{2} → USD{3} |' -f $id,$prob,(Dollars $attempt.Price),(Dollars $aligned.Price)
        $log+='| F2 | {0} | {1} | USD{2:F5} → USD{3:F5} |' -f $id,$prob,[decimal]$aligned.Price,[decimal]$withStub.Price
        if($id -in @('A','D','E')){$log+='| F10 | {0} | {1} | USD{2} → USD{3} |' -f $id,$prob,(Dollars $withStub.Price),(Dollars $f.Price)}
        if($id -eq 'A'){$log+='| F12 | A | {0:F2} → {1:F2} | USD{2} → USD{2} |' -f [decimal]$attempt.Prob,[decimal]$f.Prob,(Dollars $f.Price)}
    }
    if($id -eq 'E'){continue}
    $schedule=@('| P | Sales | Cloud | Services | EBIT | NI | Capex − D&A | WC | Other | Owner CF | Net op. assets |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($row in (Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-financials.csv"))){
        $schedule+='| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} |' -f $row.P,(Bill $row.Revenue),(Bill $row.Cloud),(Bill $row.Services),(Bill $row.EBIT),(Bill $row.NI),(Bill ([double]$row.Capex-[double]$row.DA)),(Bill $row.WC),(Bill $row.Other),(Bill $row.Owner),(Bill $row.NetOperatingAssets)
    }
    WriteRows "$id-schedule" $schedule
}
$json+=']'
$sumPrinted=Weight $final
$sumJson=[decimal]0
$probJson=[decimal]0
$parsed=($json -join [Environment]::NewLine) | ConvertFrom-Json
foreach($x in $parsed){
    $sumJson+=[decimal]$x.probability*[decimal]$x.fair_value
    $probJson+=[decimal]$x.probability
}
if($probJson -ne 1 -or $sumJson -ne $sumPrinted){throw 'Published Markdown and JSON do not share a weighted result.'}
foreach($mode in @('Independent','AlignedSales','Corrected','Final','Expanded')){
    $list=$all | Where-Object Mode -eq $mode
    Write-Output ('{0}: {1:F4} from printed values' -f $mode,(Weight $list))
}
WriteRows 'workings' ($work.Replace('USD',[string][char]36))
WriteRows 'sensitivities' ($sens.Replace('USD',[string][char]36))
WriteRows 'size' $size
WriteRows 'terminal' $terminal
WriteRows 'outcomes' ($out.Replace('USD',[string][char]36))
WriteRows 'change-log' ($log.Replace('USD',[string][char]36))
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
Write-Output ('Published weighted value = USD{0:F2}' -f (RoundedPrice $sumPrinted))

$diagnostics=@('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
$modelA=$final | Where-Object ID -eq A
for($k=1;$k -le 2;$k++){
    $sales=$annualRevenue[$k]+$tail*$salesSeasonality*($annualRevenue[$k-1]-$annualRevenue[$k])
    $profit=$annualEarnings[$k]+$tail*$earningsSeasonality*($annualEarnings[$k-1]-$annualEarnings[$k])
    $weightSales=0.
    $weightProfit=0.
    $included=0.
    foreach($row in ($final | Where-Object ID -ne F)){
        $weightSales+=[double]$row.Prob*[double]$row."P$k"
        $weightProfit+=[double]$row.Prob*[double]$row."NI$k"
        $included+=[double]$row.Prob
    }
    $weightSales/=$included
    $weightProfit/=$included
    $diagnostics+="| P$k | Consensus, GAAP basis | {0} | {1} | {2} |" -f (Bill $sales),(Bill $profit),(Dollars ($profit/$shares))
    $diagnostics+="| P$k | Weighted going concerns | {0} | {1} | {2} |" -f (Bill $weightSales),(Bill $weightProfit),(Dollars ($weightProfit/$shares))
    $diagnostics+="| P$k | A, Cloud Conversion | {0} | {1} | {2} |" -f (Bill $modelA."P$k"),(Bill $modelA."NI$k"),(Dollars ([double]$modelA."NI$k"/$shares))
}
WriteRows 'consensus' $diagnostics
$agent=$final | Where-Object ID -eq G
$agentRows=Import-Csv (Join-Path $PSScriptRoot '03-refute-G-financials.csv')
$litigationRows=Import-Csv (Join-Path $PSScriptRoot '03-refute-E-financials.csv')
$legalSchedule=@('| P | Cash loss | E net income | E owner cash flow |','|---:|---:|---:|---:|')
foreach($row in ($litigationRows | Where-Object {[double]$_.Legal -ne 0.})){
    $legalSchedule+='| {0} | {1} | {2} | {3} |' -f $row.P,(Bill $row.Legal),(Bill $row.NI),(Bill $row.Owner)
}
WriteRows 'E-schedule' $legalSchedule
Write-Output ('G market share today/P10: {0:P2} / {1:P2}; growth through P5 then P10: {2:P2} / {3:P2}' -f ($startingSales/$marketNow),([double]$agent.P10/$marketP10),([math]::Pow([double]$agent.P5/$startingSales,.2)-1),([math]::Pow([double]$agent.P10/[double]$agent.P5,.2)-1))
foreach($p in @(5,10,20)){
    $agentLine=$agentRows | Where-Object P -eq $p
    Write-Output ('G fiscal-period incremental AI subscription sales P{0}: {1:F2}' -f $p,[double]$agentLine.Agent)
}
$outsidePv=0.
for($year=1;$year -le $outsideCashFlows.Count;$year++){
    $outsidePv+=$outsideCashFlows[$year-1]/[math]::Pow(1+$normalizerRate,$year)
}
$outsidePvTerminal=$outsideTerminal/[math]::Pow(1+$normalizerRate,$outsideCashFlows.Count)
Write-Output ('Outside FCFE at common rate and shares with published dollar terminal fixed: {0:F2}' -f (($outsidePv+$outsidePvTerminal+$normalizerCash)/$shares))
Write-Output ('TTM CFO less capex, gross {0:F3}, after SBC {1:F3}' -f ($recordedCfo-$recordedCapex),($recordedCfo-$recordedCapex-$recordedSbc))
for($k=1;$k -le 2;$k++) {
    $incremental=(($priorEBIT[$k]+$unusualAdj[$k])-($priorEBIT[$k-1]+$unusualAdj[$k-1]))*(1-$commonTax)/($capitalProxy[$k]-$capitalProxy[$k-1])
    Write-Output ('FY{0} approximate incremental capital return: {1:P2}' -f (2023+$k),$incremental)
}
