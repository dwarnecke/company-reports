$ErrorActionPreference='Stop'

$refuteFile='..\03-refute.md'
$researchFile='..\01-research.md'
$forecastsFile='03-refute-outcomes-Final.csv'
$treasury=[decimal]0.0498
$equityPremium=[decimal]0.0462
# Company equity beta, Krause Fund November 27 Amazon report, p. 1.
$amazonBeta=[decimal]1.50
# Filed Amazon FY25 10-K, Note 10. USD millions.
$segmentSales=@(426305,161894,128725)
$priorSales=@(387497,142906,107556)
$segmentIncome=@(29619,4750,45606)
$segmentNames=@('North America','International','AWS')
$segmentDescriptions=@(
    'Online and physical retail, seller fees and fulfillment, ads, and Prime and digital subscriptions.',
    'Local retail, seller fees and fulfillment, advertising, and subscriptions through internationally focused stores.',
    'Metered and contracted compute, storage, databases and AI services.'
)
$fy22BuybackMillions=[decimal]6000
$fy22RepurchasedMillions=[decimal]46.2
$culture=[Globalization.CultureInfo]::GetCultureInfo('en-US')

function Round-By($value,[decimal]$unit) {
    [decimal]::Round(([decimal]$value)/$unit,0,[MidpointRounding]::AwayFromZero)*$unit
}

function Format-Price($value) {
    $d=[decimal]$value
    if([math]::Abs($d) -lt 5){
        return '\$'+(Round-By $d .01).ToString('N2',$culture)
    }
    '\$'+(Round-By $d 1).ToString('N0',$culture)
}

function Format-Rate($value){
    ([decimal]$value).ToString('P1',$culture)
}

$refute=Get-Content -LiteralPath $refuteFile -Encoding UTF8 -Raw
$json=[regex]::Match($refute,'(?s)```json\s*(\[.*?\])\s*```')
if(!$json.Success){throw 'Final outcome array not found.'}
$outcomes=$json.Groups[1].Value|ConvertFrom-Json
$sum=[decimal]0
$weight=[decimal]0
foreach($outcome in $outcomes){
    $probability=[decimal]$outcome.probability
    $weight+=$probability
    $sum+=$probability*[decimal]$outcome.fair_value
}
if($outcomes.Count -ne 11 -or $weight -ne 1){throw 'Unexpected outcome count or probability sum.'}

$forecasts=Import-Csv -LiteralPath $forecastsFile
$sensBlock=[regex]::Match($refute,'(?s)## Sensitivities\s+(.*?)\s+## Change log')
$reportTables=@(
    '## Summary figures for report',
    '',
    ('Weighted fair value '+(Format-Price $sum)),
    ('Market rate '+(Format-Rate (Round-By ($treasury+$equityPremium*$amazonBeta) .005))),
    ('FY22 average purchase price '+(Format-Price ($fy22BuybackMillions/$fy22RepurchasedMillions))),
    '',
    '| Outcome | Probability | Value | Year ten revenue |',
    '|---|---:|---:|---:|'
)
foreach($outcome in $outcomes){
    $f=$forecasts|Where-Object Name -eq $outcome.name
    $p=([decimal]$outcome.probability).ToString('P0',$culture)
    $yearTen=if([string]::IsNullOrWhiteSpace($f.P10)){'—'}else{'\$'+([decimal]$f.P10).ToString('N2',$culture)+' billion'}
    $reportTables+="| $($outcome.name) | $p | $(Format-Price $outcome.fair_value) | $yearTen |"
}
$reportTables+=@('','## FY25 segment figures','','| Segment | Description | Revenue share | Revenue growth | Operating income | Operating margin |','|---|---|---:|---:|---:|---:|')
$total=($segmentSales|Measure-Object -Sum).Sum
for($i=0;$i -lt $segmentNames.Count;$i++){
    $reportTables+="| $($segmentNames[$i]) | $($segmentDescriptions[$i]) | $(Format-Rate ($segmentSales[$i]/$total)) | $(Format-Rate ($segmentSales[$i]/$priorSales[$i]-1)) | $(($segmentIncome[$i]/1000).ToString('N2',$culture)) | $(Format-Rate ($segmentIncome[$i]/$segmentSales[$i])) |"
}
$reportTables+='| Unallocated costs | Shared operating costs allocated by usage. | — | — | 0.00 | — |'
$reportTables+=@('','## Sensitivities','','| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
foreach($outcome in $outcomes){
    $r=$forecasts|Where-Object Name -eq $outcome.name
    $m=[regex]::Match($sensBlock.Groups[1].Value,"(?m)^\| $($r.ID) \| ([\d.]+) \| ([\d.]+) \| ([\d.]+) \| ([\d.]+) \|")
    if($r.ID -eq 'J'){
        if($sensBlock.Groups[1].Value -notmatch "J's unchanged floored value is zero"){throw 'Final J sensitivities missing.'}
        $values=@(0,0,0,0)
    }
    elseif(!$m.Success){throw "Final sensitivities for $($r.Name) missing."}
    else{$values=@($m.Groups[1].Value,$m.Groups[2].Value,$m.Groups[3].Value,$m.Groups[4].Value)}
    $prices=($values|ForEach-Object {Format-Price $_}) -join ' | '
    $reportTables+="| $($outcome.name) | $prices |"
}
$sourceLines=Get-Content -LiteralPath $researchFile -Encoding UTF8
$financialTable=@($sourceLines|Select-Object -Skip 9 -First 24|Where-Object {$_ -match '^\|'})
$financialTable=$financialTable|ForEach-Object {$_.Replace('$bn','U.S. dollars in billions')}
$reportTables+=@('','## As-recorded financials','')+$financialTable
$reportTables|Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$reportTables


