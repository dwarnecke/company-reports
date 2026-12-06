$ErrorActionPreference='Stop'
$records=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$annual=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-driver-check.csv')
[decimal]$shareCount='185.291754'
[decimal]$probabilityTotal=0; [decimal]$weighted=0
$objects=foreach($case in $records){
    [decimal]$weight=$case.P
    [decimal]$price=[decimal]::Round([decimal]$case.Final,2)
    if($weight -ge [decimal]'.10' -and ($weight % [decimal]'.05') -ne 0){throw 'Finer than permitted probability'}
    if(($weight % [decimal]'.01') -ne 0){throw 'Finer than permitted probability'}
    if(!$case.ID -or !$case.Name){throw 'Missing outcome field'}
    $probabilityTotal+=$weight; $weighted+=$price*$weight
    '{0}{{"name": {1}, "probability": {2:0.00}, "fair_value": {3:0.00}}}' -f '  ',(ConvertTo-Json -Compress $case.Name),$weight,$price
}
if([math]::Abs($probabilityTotal-1) -gt [decimal]'0.000000001'){throw 'Bad probabilities'}
$text="[`n"+($objects -join ",`n")+"`n]"
$parsed=ConvertFrom-Json $text
if($parsed.Count -ne $records.Count){throw 'Wrong JSON array length'}
foreach($i in 0..($parsed.Count-1)){
    $j=$parsed[$i]; $row=$records[$i]
    if($j.psobject.Properties.Name.Count -ne 3 -or $j.Name -ne $row.Name -or [decimal]$j.Probability -ne [decimal]$row.P -or [decimal]$j.Fair_Value -ne [decimal]::Round([decimal]$row.Final,2)){throw 'JSON and table disagree'}
}
"Weighted from printed lines: $weighted, cents $([decimal]::Round($weighted,2))"
$text
foreach($case in $records | Where-Object ID -ne 'D'){
    $rows=@($annual | Where-Object ID -eq $case.ID)
    $first=$rows[4]; $last=$rows[9]
    $incremental=100*([decimal]$last.EBIT-[decimal]$first.EBIT)/([decimal]$last.Revenue-[decimal]$first.Revenue)
    $capitalGrowth=([decimal]$last.Assets-[decimal]$last.Liabilities)-([decimal]$first.Assets-[decimal]$first.Liabilities)
    $roic=100*([decimal]$last.EBIT-[decimal]$first.EBIT)*[decimal]'.75'/$capitalGrowth
    "$($case.ID) P5-P10 incremental margin: $([decimal]::Round($incremental,2))%; incremental operating capital: $([decimal]::Round($capitalGrowth,2)); incremental 25%-taxed EBIT per added operating capital: $([decimal]::Round($roic,2))%"
}
