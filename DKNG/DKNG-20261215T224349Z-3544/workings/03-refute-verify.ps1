$ErrorActionPreference='Stop'
$culture=[Globalization.CultureInfo]::InvariantCulture
$original=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-original-detail.json') -Raw | ConvertFrom-Json
$corrected=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-detail.json') -Raw | ConvertFrom-Json
$published=@{A=[decimal]32.20; B=[decimal]67.41; C=[decimal]16.85; D=[decimal]8.07; E=[decimal]0}
$priorValue=[decimal]0
$correctedOriginal=[decimal]0
$printedValue=[decimal]0
$pTotal=[decimal]0
$allowed=@('fair_value','name','probability')
$list=[System.Collections.Generic.List[string]]::new()
$oldReport=Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-final-schedules.txt')
$colMap=@{
  INCOME=@('Sports','Pred','Casino','Other','Revenue','GameTax','Direct','Marketing','Tech','GA','SBC','DA','EBIT','Margin','Interest','IncomeTax','NI')
  CASH=@('NI','DA','Capex','TradeInvestment','OtherInvestment','NetBorrow','Owner','PV')
  BALANCE=@('OperatingCash','TradeAssets','UserAssets','FixedAndOther','OpAssets','TradeClaims','UserClaims','AncillaryClaims','OpClaims','Debt','Equity')
}
$tests=0
$maxDiff=[decimal]0
$group=''
$id=''
foreach($line in $oldReport){
    if($line -match '^(INCOME|CASH|BALANCE) ([ABCD]) '){$group=$Matches[1];$id=$Matches[2];continue}
    if($group -eq '' -or $line -notmatch '^\d+ \|'){continue}
    $values=$line.Split('|')
    $number=[int]$values[0].Trim()
    $row=($original | Where-Object {$_.ID -eq $id}).Rows[$number-1]
    for($cell=0;$cell -lt $colMap[$group].Length;$cell++){
        $property=$colMap[$group][$cell]
        if($null -eq $row.$property){throw "Missing independent $property for $id $number."}
        $observed=[decimal]::Parse($values[$cell+1].Trim(),$culture)
        $computed=[decimal]$row.$property
        if($property -eq 'Margin'){$computed*=100}
        $difference=[math]::Abs($computed-$observed)
        if($difference -gt [decimal]0.00050001){throw "Mismatch $id $number $property amount $difference"}
        if($difference -gt $maxDiff){$maxDiff=$difference}
        $tests++
    }
}
if($tests -ne 1440){throw "Expected 1440 historical schedule checks, saw $tests."}
foreach($item in $corrected){
    $id=$item.ID
    $old=$original | Where-Object {$_.ID -eq $id}
    $probability=[decimal]$item.P
    $eligible=if($probability -lt [decimal]0.10){[decimal]100}else{[decimal]20}
    if($probability*$eligible -ne [decimal]::Truncate($probability*$eligible)){throw "Invalid probability step $id"}
    if([string]::IsNullOrWhiteSpace($id) -or [string]::IsNullOrWhiteSpace($item.Name)){throw 'Empty ID or name'}
    $oldRawRounded=[decimal]::Round([decimal]$old.Value,2,[MidpointRounding]::AwayFromZero)
    $newValue=[decimal]::Round([decimal]$item.Value,2,[MidpointRounding]::AwayFromZero)
    $priorValue+=$probability*$published[$id]
    $correctedOriginal+=$probability*$oldRawRounded
    $printedValue+=$probability*$newValue
    $pTotal+=$probability
    $quoted=ConvertTo-Json -InputObject ([string]$item.Name) -Compress
    $jsonLine='{"name": '+$quoted+', "probability": '+$probability.ToString('0.00',$culture)+', "fair_value": '+$newValue.ToString('0.00',$culture)+'}'
    $list.Add($jsonLine)
}
if([math]::Abs($pTotal-1) -gt [decimal]0.000000001){throw 'Probabilities did not sum to 1'}
$json="["+[Environment]::NewLine+("  "+($list -join (','+[Environment]::NewLine+'  ')))+[Environment]::NewLine+"]"
$parsed=ConvertFrom-Json -InputObject $json
if($parsed.Length -ne 5){throw 'Expected five JSON outcomes'}
[decimal]$fromJson=0
for($i=0;$i -lt $parsed.Length;$i++){
    $item=$parsed[$i]
    $properties=@($item.PSObject.Properties.Name | Sort-Object)
    if(($properties -join ',') -ne ($allowed -join ',')){throw 'Invalid JSON fields'}
    if($item.name -cne $corrected[$i].Name -or [decimal]$item.probability -ne [decimal]$corrected[$i].P -or [decimal]$item.fair_value -ne [decimal]::Round([decimal]$corrected[$i].Value,2,[MidpointRounding]::AwayFromZero)){throw 'JSON outcome does not match corrected computations'}
    $fromJson += [decimal]$item.probability*[decimal]$item.fair_value
}
if($fromJson -ne $printedValue){throw 'JSON and outcome table disagree'}
'Core schedule cells independently reproduced within display rounding: {0}; largest absolute rounding difference {1:F9}' -f $tests,$maxDiff
'Weighted from previous printed values {0:F6}; recomputed pre-stress {1:F6}; final {2:F6} rounds to {3:F2}' -f $priorValue,$correctedOriginal,$printedValue,[decimal]::Round($printedValue,2,[MidpointRounding]::AwayFromZero)
$cases=@($corrected)
foreach($key in @('Minus','Plus','NoBorrow','PreFade')){
    [decimal]$total=0
    foreach($case in $cases){$total += [decimal]$case.P*[decimal]$case.$key}
    "$key weighted = "+$total.ToString('F4',$culture)
}
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$json

