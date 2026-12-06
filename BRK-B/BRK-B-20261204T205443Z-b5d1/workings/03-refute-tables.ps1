$ErrorActionPreference='Stop'
. "$PSScriptRoot\02-model-inputs.ps1"
$fyRevenue=[decimal[]](419.517,422.998,434.180) # Dec 2026, Dec 2027, Dec 2028, MarketScreener
$fyNetIncome=[decimal[]](60.242,46.748,45.231)
$caseNames=[ordered]@{A='Selective Compounding';B='Acquisition Program';C='Auto Franchise Erosion';D='Utility Cash Impairment';E='Utility Restructuring';F='Parent Financial Failure'}
$forecast=Import-Csv -LiteralPath "$PSScriptRoot\03-refute-annual.csv"
$values=Import-Csv -LiteralPath "$PSScriptRoot\03-refute-values.csv"
$stages=Import-Csv -LiteralPath "$PSScriptRoot\03-refute-stages.csv"
$formatted=[cultureinfo]::InvariantCulture
function Render($decimal,[string]$pattern='0.00'){([decimal]$decimal).ToString($pattern,$formatted)}
function W($rows,$round){
    [decimal]$total=0
    foreach($row in $rows){
        [decimal]$value=$row.Value
        if($round){$value=[decimal]::Round($value,2)}
        $total+=$Prob[$row.ID]*$value
    }
    $total
}
$alive=[decimal]0
foreach($key in $caseNames.Keys|Where-Object {$_ -ne 'F'}){$alive+=$Prob[$key]}
for($p=1;$p -le 2;$p++){
    if($p -eq 1){$a=[decimal]27/365;$b=[decimal]338/365}
    else{$a=[decimal]27/365;$b=[decimal]339/366}
    $q=$p-1
    $streetRevenue=$fyRevenue[$q]*$a+$fyRevenue[$p]*$b
    $streetIncome=$fyNetIncome[$q]*$a+$fyNetIncome[$p]*$b
    $comps=$forecast|Where-Object P -eq $p
    $base=$comps|Where-Object ID -eq A
    [decimal]$modelSales=0;[decimal]$modelNI=0
    foreach($c in $comps){$modelSales+=$Prob[$c.ID]*[decimal]$c.Revenue/$alive;$modelNI+=$Prob[$c.ID]*[decimal]$c.NI/$alive}
    $baseSales=[decimal]$base.Revenue
    $baseNI=[decimal]$base.NI
    $scale=($streetRevenue-$baseSales)*($baseNI/$baseSales)
    "Consensus P$p, $(Render $streetRevenue), $(Render $streetIncome), $(Render ($streetIncome/$Shares))"
    "A P$p, $(Render $baseSales), $(Render $baseNI), $(Render ($baseNI/$Shares))"
    "Weighted excl F P$p, $(Render $modelSales), $(Render $modelNI), $(Render ($modelNI/$Shares))"
    "Gap P$p, $(Render ($streetIncome-$baseNI)), scale $(Render $scale), unallocated $(Render ($streetIncome-$baseNI-$scale))"
}
$old=$stages|Where-Object Stage -eq 0
for($i=1;$i -lt 5;$i++){
    $new=$stages|Where-Object Stage -eq $i
    "F$i weight change $(Render ((W $new $false)-(W $old $false)))"
    foreach($key in $caseNames.Keys){
        $before=$old|Where-Object ID -eq $key
        $after=$new|Where-Object ID -eq $key
        if([decimal]$before.Value -ne [decimal]$after.Value){"| F$i | $key | $(Render $Prob[$key]) -> $(Render $Prob[$key]) | $(Render $before.Value) -> $(Render $after.Value) |"}
    }
    $old=$new
}
"Rounded-table exact weight $(W $values $true), to cent $(Render (W $values $true))"
"AJ Bell $1.24tn rebased $(Render ([decimal]1240/$Shares)) USD / B share"
$coins=@(foreach($key in $caseNames.Keys){
    $v=$values|Where-Object ID -eq $key
    $n=$caseNames[$key]|ConvertTo-Json -Compress
    '  {"name": '+$n+', "probability": '+(Render $Prob[$key])+', "fair_value": '+(Render $v.Value)+'}'
})
# Join lines with portable PowerShell newlines.
$json="["+([Environment]::NewLine)+($coins -join (','+[Environment]::NewLine))+([Environment]::NewLine)+"]"
$check=ConvertFrom-Json -InputObject $json
if($check.Count -ne $caseNames.Count){throw 'Incorrect JSON shape'}
for($i=0;$i -lt $check.Count;$i++){
    $v=$values[$i]
    $row=$check[$i]
    if(($row.psobject.Properties.Name -join ',') -ne 'name,probability,fair_value'){throw 'Unexpected JSON fields'}
    if($row.name -ne $caseNames[$v.ID] -or [decimal]$row.probability -ne $Prob[$v.ID] -or [decimal]$row.fair_value -ne [decimal]::Round([decimal]$v.Value,2)){throw 'JSON does not match printed table'}
}
if((Render (W $values $true)) -ne (Render (W $values $false))){throw 'Unrounded-weight and rounded-table-weight differ at displayed precision'}
$json|Set-Content -LiteralPath "$PSScriptRoot\03-refute-final-outcomes.json" -Encoding UTF8
"Validation passed."
$json
foreach($case in @('A','B','C','D','E')){
    "Schedule $case"
    $s=$forecast|Where-Object ID -eq $case
    foreach($row in $s){
        $fields=@($row.P,(Render $row.Revenue '0.0'),(Render $row.EBIT '0.0'),"$(Render $row.Interest '0.0') / $(Render $row.Tax '0.0')",(Render $row.NI '0.0'),"$(Render $row.DA '0.0') / $(Render $row.Capex '0.0') / $(Render $row.WC '0.0') / $(Render $row.Other '0.0') / $(Render $row.Borrow '0.0')",(Render $row.Owner '0.0'),"$(Render $row.IC '0.0') / $(Render $row.Debt '0.0') / $(Render $row.Equity '0.0')")
        '| '+($fields -join ' | ')+' |'
    }
    $p10=$s[-1];$p5=$s[4]
    "Scale: P1 $(Render $s[0].Revenue), P5 $(Render $p5.Revenue) $(Render ([decimal]$p5.Revenue/$Size5[$case]-1) '0.00%'), P10 $(Render $p10.Revenue) $(Render ([decimal]$p10.Revenue/$Size10[$case]-1) '0.00%'), Margin $(Render ([decimal]$p10.EBIT/[decimal]$p10.Revenue) '0.00%')"
    $v=$values|Where-Object ID -eq $case
    "Terminal: r $(Render $v.R '0.00%'), NOPAT $(Render $v.TermNOPAT), net income $(Render $v.TermNI), NI cap $(Render $v.TermInvestment), borrowing $(Render $v.TermBorrow), cash $(Render $v.TermCash), PV $(Render $v.PV), PVTerminal $(Render $v.PVTerminal)"
}


