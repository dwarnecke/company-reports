$ErrorActionPreference='Stop'
# Consensus snapshot in USD bn, MarketScreener annual and quarterly Projected Income Statements, viewed December 21, 2026.
$annualConsensus=@(
 @{Revenue=960.944;NI=117.599},
 @{Revenue=1124.179;NI=158.579}
)
$quarter4=@(
 @{Revenue=245.002;NI=26.040},
 @{Revenue=283.462;NI=34.107},
 @{Revenue=(1124.179-248.832-273.333-280.067);NI=(158.579-37.605-40.750-43.723)}
)
$shares=10.945138306
$stubFraction=10/92
$culture=[Globalization.CultureInfo]::GetCultureInfo('en-US')
$old=Import-Csv (Join-Path $PSScriptRoot '03-refute-outcomes-Prior.csv')
$st=Import-Csv (Join-Path $PSScriptRoot '03-refute-outcomes-Stub.csv')
$nt=Import-Csv (Join-Path $PSScriptRoot '03-refute-outcomes-Notes.csv')
$co=Import-Csv (Join-Path $PSScriptRoot '03-refute-outcomes-Final.csv')
$annual=Import-Csv (Join-Path $PSScriptRoot '03-refute-annual-Final.csv')
$ttm=Import-Csv (Join-Path $PSScriptRoot '03-refute-terminal-Final.csv')
$indep=Import-Csv (Join-Path $PSScriptRoot '03-refute-independent.csv')
$co=@($co|Sort-Object ID)
function Num($n,[int]$precision=2){([double]$n).ToString("N$precision",$culture)}
function Money($n){([decimal]$n).ToString('F2',$culture)}
function Rounded($n){[decimal]::Round([decimal]$n,2,[MidpointRounding]::AwayFromZero)}
function Weighted($table){
    $sum=[decimal]0
    foreach($r in $table){$sum+=[decimal]$r.Probability*(Rounded $r.Value)}
    Rounded $sum
}
$priorPrinted=Weighted $old
$stubPrinted=Weighted $st
$notesPrinted=Weighted $nt
$finalPrinted=Weighted $co
$exact=($co|ForEach-Object{[double]$_.Probability*[double]$_.Value}|Measure-Object -Sum).Sum
if((Rounded $exact) -ne $finalPrinted){throw 'Rounded and unrounded weighted values disagree.'}
$probSum=[decimal]0
foreach($row in $co){$probSum+=[decimal]$row.Probability}
if($probSum -ne 1){throw 'Probability sum fails.'}
foreach($row in $annual){
    if([math]::Abs([double]$row.IC-[double]$row.Debt-[double]$row.OpEquity) -gt 1e-7){throw "Annual balance mismatch $($row.ID):$($row.T)"}
    if([math]::Abs([double]$row.OwnerCF-[double]$row.NormalizedNI+[double]$row.NetInvestment-[double]$row.Borrowing) -gt 1e-7){throw "Cash mismatch $($row.ID):$($row.T)"}
}
foreach($row in $ttm){
    $match=$co|Where-Object ID -eq $row.ID
    if((Rounded $row.Value) -ne (Rounded $match.Value)){throw 'Terminal value mismatch'}
}
$consensus=@()
for($i=0;$i -lt 2;$i++){
    $f=$i+1
    $r=$annualConsensus[$i].Revenue+$stubFraction*($quarter4[$i].Revenue-$quarter4[$i+1].Revenue)
    $n=$annualConsensus[$i].NI+$stubFraction*($quarter4[$i].NI-$quarter4[$i+1].NI)
    $consensus+=[pscustomobject]@{P=$f;Series='Rebased consensus';Revenue=$r;NI=$n;EPS=$n/$shares}
    $weightR=0.0; $weightI=0.0
    foreach($case in $co){
        if($case.ID -eq 'J'){continue}
        $caseLine=$annual|Where-Object {$_.ID -eq $case.ID -and [int]$_.T -eq $f}
        $weightR+=[double]$case.Probability*[double]$caseLine.Revenue
        $weightI+=[double]$case.Probability*[double]$caseLine.CommonNI
    }
    $operatingWeight=1-[double]($co|Where-Object ID -eq 'J').Probability
    $weightR/=$operatingWeight
    $weightI/=$operatingWeight
    $consensus+=[pscustomobject]@{P=$f;Series='Weighted forecast, conditional on operating schedule';Revenue=$weightR;NI=$weightI;EPS=$weightI/$shares}
    $main=$annual|Where-Object {$_.ID -eq 'A' -and [int]$_.T -eq $f}
    $consensus+=[pscustomobject]@{P=$f;Series='A Cloud Migration';Revenue=[double]$main.Revenue;NI=[double]$main.CommonNI;EPS=[double]$main.CommonNI/$shares}
}
$consensus|Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$o=@(
 '## Workings'
 ''
 '| Outcome | Modeled value | Independently recomputed value |'
 '|---|---:|---:|'
)
foreach($row in $co){
    $prev=$old|Where-Object ID -eq $row.ID
    $check=$indep|Where-Object ID -eq $row.ID
    $before=if($null -eq $prev){'-'}else{Num $prev.Value}
    $o+="| $($row.ID) | $before | $(Num $check.Value) |"
}
$o+=@('','## Consensus','','| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
foreach($c in $consensus){$o+="| P$($c.P) | $($c.Series) | $(Num $c.Revenue) | $(Num $c.NI) | $(Num $c.EPS) |"}
$o+=@('','## Sensitivities','','| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
foreach($row in ($co|Where-Object ID -ne 'J')){
    $o+="| $($row.ID) | $(Num $row.Lower) | $(Num $row.Higher) | $(Num $row.NoBorrow) | $(Num $row.PeakRatios) |"
}
$o+=@('','## Change log','','| Finding | ID | Probability before → after | Value before → after |','|---|---|---:|---:|')
foreach($row in ($old|Where-Object ID -ne 'J')){
    $stRow=$st|Where-Object ID -eq $row.ID
    $noteRow=$nt|Where-Object ID -eq $row.ID
    $p=([double]$row.Probability).ToString('P0',$culture)
    $o+="| F1 | $($row.ID) | $p → $p | $(Num $row.Value) → $(Num $stRow.Value) |"
    $o+="| F2 | $($row.ID) | $p → $p | $(Num $stRow.Value) → $(Num $noteRow.Value) |"
}
$a=$nt|Where-Object ID -eq 'A'
$grid=$co|Where-Object ID -eq 'K'
$o+="| F3 | A | 40% → 35% | $(Num $a.Value) → $(Num $a.Value) |"
$o+="| F3 | K | 0% → 5% | — → $(Num $grid.Value) |"
$o+="| F10 | A–I, K | As above | Base values unchanged. Discount-rate sensitivities recomputed. |"
$o+=@('',"Weighted fair value **$('$')$(Num $finalPrinted)**",'','## Outcome table','','| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
foreach($row in $co){
    $p=([double]$row.Probability).ToString('P0',$culture)
    $o+="| $($row.ID) | $($row.Name) | $p | $(Num $row.Value) |"
}
$jsonLines=@()
foreach($row in $co){
    $caseJson=ConvertTo-Json $row.Name -Compress
    $probability=([decimal]$row.Probability).ToString('0.00',$culture)
    $value=Money (Rounded $row.Value)
    $jsonLines+='  {"name": '+$caseJson+', "probability": '+$probability+', "fair_value": '+$value+'}'
}
$json="["+[Environment]::NewLine+($jsonLines -join (','+[Environment]::NewLine))+[Environment]::NewLine+"]"
$parsed=$json|ConvertFrom-Json
$checkValue=[decimal]0
$checkProb=[decimal]0
for($i=0;$i -lt $parsed.Count;$i++){
    if($parsed[$i].name -ne $co[$i].Name -or $parsed[$i].PSObject.Properties.Count -ne 3){
        if(@($parsed[$i].PSObject.Properties).Count -ne 3 -or $parsed[$i].name -ne $co[$i].Name){throw 'JSON names or schema differ.'}
    }
    $checkValue+=[decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
    $checkProb+=[decimal]$parsed[$i].probability
}
if((Rounded $checkValue) -ne $finalPrinted -or $checkProb -ne 1){throw 'JSON weighted table mismatch.'}
$json|Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding utf8
$o+=@('','```json',$json,'```')
$o|Set-Content (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding utf8
[pscustomobject]@{Prior=$priorPrinted;Stub=$stubPrinted;Notes=$notesPrinted;Final=$finalPrinted;F1=$stubPrinted-$priorPrinted;F2=$notesPrinted-$stubPrinted;F3=$finalPrinted-$notesPrinted;UnroundedWeighted=$exact;AnnualCount=$annual.Count;Probability=$probSum;WeightedWithoutNewBorrowing=(($co|ForEach-Object {[double]$_.Probability*[double]$_.NoBorrow}|Measure-Object -Sum).Sum)}|Format-List
$o
