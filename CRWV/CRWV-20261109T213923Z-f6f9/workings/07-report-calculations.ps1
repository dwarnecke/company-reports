$ErrorActionPreference='Stop'
$null = . .\04-refute-recompute.ps1

function RF([decimal]$x,[int]$n=6){$x.ToString("N$n",[Globalization.CultureInfo]::InvariantCulture)}

$baseR=$R
$base=Run-Set 'REPORT_BASE' $CorrectIC $CorrectL 'BalanceSheetL' $true
$R=[decimal]'.0829';$minus=Run-Set 'MINUS_100BP' $CorrectIC $CorrectL 'BalanceSheetL' $true
$R=[decimal]'.1029';$plus=Run-Set 'PLUS_100BP' $CorrectIC $CorrectL 'BalanceSheetL' $true
$R=$baseR
$zero=Run-Set 'ZERO_BORROW' $CorrectIC ([decimal]'0') 'BalanceSheetL' $true

Write-Output 'SENSITIVITIES'
for($i=0;$i -lt 5;$i++){
    Write-Output "$($base.Results[$i].Id)|minus=$(RF $minus.Results[$i].Value)|plus=$(RF $plus.Results[$i].Value)|zero=$(RF $zero.Results[$i].Value)"
}

Write-Output 'KEY_YEARS'
foreach($x in $base.Results){
    foreach($p in @(1,5,10)){
        $z=$x.Rows[$p-1]
        $factor=[decimal]'1';1..$p|ForEach-Object{$factor=$factor*([decimal]'1'+$baseR)}
        $margin=if($z.Revenue-ne 0){$z.OwnerCash/$z.Revenue}else{[decimal]'0'}
        Write-Output "$($x.Id)|P$p|revenue=$(RF $z.Revenue)|margin=$(RF $margin)|owner=$(RF $z.OwnerCash)|pv=$(RF ($z.OwnerCash/$factor))"
    }
    if($x.Terminal){
        $margin=$x.Terminal.OwnerCash/$x.Terminal.Revenue
        Write-Output "$($x.Id)|T|revenue=$(RF $x.Terminal.Revenue)|margin=$(RF $margin)|owner=$(RF $x.Terminal.OwnerCash)|pv=$(RF $x.PVTV)"
    }else{Write-Output "$($x.Id)|T|na"}
}
Write-Output "WEIGHTED=$(RF $base.Weighted 12) PROB=$(RF (($Cases|ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum) 12)"
