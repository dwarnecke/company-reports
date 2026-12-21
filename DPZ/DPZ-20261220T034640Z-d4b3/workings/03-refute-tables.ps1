$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture
$shares=32.975279
$rate=.096
$fStressEBIT=750
$fDiagnosticRevenue=4800
$fTax=.222
$fExistingInterest=940*.04118+379*.04328+826.625*.02662+648*.03668+500*.0493+972.5*.03151+500*.05217+139.829*.062+6.5
$fStepInterest=(940+379)*.05
$annualStreetSales=@(5187,5272,5426)
$annualStreetNI=@(636.8,667.2,694.4)
$q4StreetSales=@(1667,1639,(5426-1225-1279-1277))
$q4StreetNI=@(208.9,206.9,(694.4-153.7-158.9-169.7))
$annualStreetEBIT=@(1028,1046,1081)
$q4StreetEBIT=@(328.7,322.6,(1081-244.2-251.1-264.9))
$beforeLastQ4Days=@(15,14)
$afterLastQ4Days=@(14,12)
$q4Days=@(119,112,112)
$oldModel=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$all=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuild-values.csv')
$detail=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuild-yearly.csv')
$final=@($all | Where-Object Stage -eq '5')

function Round-Cents([decimal]$x){ [decimal]::Round($x,2,[MidpointRounding]::AwayFromZero) }
function Money($x,$format='F1'){ ([double]$x).ToString($format) }
function Combine($x){ ($x | ForEach-Object {Money $_}) -join ' / ' }
function Row($x){ '| '+($x -join ' | ')+' |' }
function Get-PrintedWeighted($rows){
    [decimal]$value=0
    [decimal]$probability=0
    foreach($line in $rows){ $probability+=[decimal]$line.Probability; $value+=[decimal]$line.Probability*(Round-Cents $line.Value) }
    if($probability -ne 1){throw "Invalid probability total $probability"}
    Round-Cents $value
}
function Get-Rebased($annual,$q4,[int]$i){ $annual[$i+1]+$q4[$i]*$beforeLastQ4Days[$i]/$q4Days[$i]-$q4[$i+1]*$afterLastQ4Days[$i]/$q4Days[$i+1] }

$schedules=@()
$terminal=@('| ID | P11 revenue | EBIT | Interest | NOPAT | Net income | Net investment | Owner CF | PV explicit | PV terminal | Value/share |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$sizes=@('| ID | P5 revenue | Gap to Research | P10 revenue | Gap to Research | P10 revenue growth | P10 margin |', '|---|---:|---:|---:|---:|---:|---:|')
$sensitivities=@('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |','|---|---:|---:|---:|---:|')
$workings=@('| Outcome | Modeled value | Your recomputed value |','|---|---:|---:|')
$change=@('| Finding | ID | Probability before -> after | Value before -> after |','|---|---|---:|---:|')
$outcomes=@('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$jsonLines=@('[')
foreach($case in $final){
    $id=$case.ID
    $rows=@($detail | Where-Object { $_.Stage -eq '5' -and $_.ID -eq $id })
    $peakNote=if($case.Peak){' (P'+$case.Peak+')'}else{''}
    $sensitivities += Row @($id,(Money $case.Minus100 F2),(Money $case.Plus100 F2),(Money $case.NoBorrow F2),((Money $case.PeakValue F2)+$peakNote))
    $legacy=@($oldModel | Where-Object ID -eq $id)[0]
    $workings += Row @($id,('$'+(Money $legacy.Value F2)),('$'+(Money $case.Value F2)))
    $outcomes += Row @($id,$case.Name,(Money $case.Probability F2),('$'+(Money $case.Value F2)))
    $jsonLines += '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}{3}' -f $case.Name,(Money $case.Probability F2),(Money $case.Value F2),$(if($id -ne 'F'){','})
    if($id -eq 'F'){ continue }
    $terminal += Row @($id,(Money $case.P11Revenue),(Money $case.P11EBIT),(Money $case.P11Interest),(Money $case.P11NOPAT),(Money $case.P11NI),(Money $case.P11Investment),(Money $case.P11FCFE),(Money $case.PV),(Money $case.TerminalPV),(Money $case.Value F2))
    $sizes += Row @($id,(Money $case.P5Revenue),(Money $case.P5Gap P1),(Money $case.P10Revenue),(Money $case.P10Gap P1),(Money (([double]$rows[9].Revenue/[double]$rows[8].Revenue)-1) P2),(Money $rows[9].Margin P2))
    if([Math]::Abs([double]$case.P5Gap) -gt .25 -or [Math]::Abs([double]$case.P10Gap) -gt .25){throw "Research size gap $id"}
    $schedules += "#### $id - $($case.Name)",'',
        '| P | Sales by segment | Revenue | Cash costs by segment | SBC / D&A | EBIT | Interest / tax / NI | Capex / change in WC / other | Net inv. | Net debt raised | Owner CF | PV | Closing assets / debt / equity |',
        '|---:|---|---:|---|---|---:|---|---|---:|---:|---:|---:|---|'
    foreach($x in $rows){
        $schedules += Row @($x.P,(Combine @($x.Owned,$x.Fees,$x.Ad,$x.Supply,$x.International)),(Money $x.Revenue),
            (Combine @($x.USCost,$x.SupplyCost,$x.InternationalCost,$x.Corporate)),(Combine @($x.SBC,$x.DA)),(Money $x.EBIT),
            (Combine @($x.Interest,$x.Tax,$x.NI)),(Combine @($x.Capex,$x.DeltaWC,$x.OtherInvestment)),(Money $x.NetInvestment),
            (Money $x.NetDebt),(Money $x.FCFE),(Money $x.PV),(Combine @($x.Assets,$x.Debt,$x.Equity)))
    }
    $schedules += ''
}
$jsonLines+=']'
$outcomeJson=$jsonLines -join [Environment]::NewLine
$decoded=ConvertFrom-Json -InputObject $outcomeJson
if($decoded.Count -ne $final.Count){throw 'JSON outcome count mismatch'}
[decimal]$jtotal=0
[decimal]$jweight=0
for($i=0;$i -lt $decoded.Count;$i++){
    if($decoded[$i].name -ne $final[$i].Name -or [decimal]$decoded[$i].fair_value -ne (Round-Cents $final[$i].Value) -or [decimal]$decoded[$i].probability -ne [decimal]$final[$i].Probability){throw 'JSON outcome mismatch'}
    $jtotal += [decimal]$decoded[$i].probability
    $jweight += [decimal]$decoded[$i].probability*[decimal]$decoded[$i].fair_value
}
$weighted=Get-PrintedWeighted $final
if($jtotal -ne 1 -or (Round-Cents $jweight) -ne $weighted){throw 'JSON and printed weighted fair values differ'}
$stages=@('| Finding | Weighted before | Weighted after | Change |','|---|---:|---:|---:|')
for($k=1;$k -le 5;$k++){
    $prior=@($all | Where-Object Stage -eq ($k-1))
    $after=@($all | Where-Object Stage -eq $k)
    $beforeWeighted=Get-PrintedWeighted $prior
    $afterWeighted=Get-PrintedWeighted $after
    $effect=$afterWeighted-$beforeWeighted
    $stages+=Row @("F$k",(Money $beforeWeighted F2),(Money $afterWeighted F2),$effect.ToString('+#0.00;-#0.00;0.00'))
    for($j=0;$j -lt $prior.Count;$j++){
        $old=$prior[$j];$new=$after[$j]
        if([double]$old.Value -ne [double]$new.Value -or [decimal]$old.Probability -ne [decimal]$new.Probability){
            $pChange=(Money $old.Probability F2)+' -> '+(Money $new.Probability F2)
            $vChange='$'+(Money $old.Value F2)+' -> $'+(Money $new.Value F2)
            if((Round-Cents $old.Value) -eq (Round-Cents $new.Value)){ $vChange += ' (sub-cent)' }
            $change+=Row @("F$k",$new.ID,$pChange,$vChange)
        }
    }
}

$consensus=@('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
$bridge=@()
for($i=0;$i -le 1;$i++){
    $p=$i+1
    $a=@($detail | Where-Object {$_.Stage -eq '5' -and $_.P -eq $p -and $_.ID -eq 'A'})[0]
    $fInterest=$fExistingInterest+$fStepInterest*$(if($i -eq 0){5/12}else{1})
    $fNI=($fStressEBIT-$fInterest)*(1-$fTax)
    $weightedSales=0.02*$fDiagnosticRevenue
    $weightedNI=0.02*$fNI
    foreach($case in ($final | Where-Object ID -ne 'F')){
        $y=@($detail | Where-Object {$_.Stage -eq '5' -and $_.P -eq $p -and $_.ID -eq $case.ID})[0]
        $weightedSales+=[double]$case.Probability*[double]$y.Revenue
        $weightedNI+=[double]$case.Probability*[double]$y.NI
    }
    $sales=Get-Rebased $annualStreetSales $q4StreetSales $i
    $ni=Get-Rebased $annualStreetNI $q4StreetNI $i
    $ebit=Get-Rebased $annualStreetEBIT $q4StreetEBIT $i
    $consensus+=Row @("P$p",'Rebased consensus',(Money $sales),(Money $ni),(Money ($ni/$shares) F2))
    $consensus+=Row @("P$p",'Probability-weighted model',(Money $weightedSales),(Money $weightedNI),(Money ($weightedNI/$shares) F2))
    $consensus+=Row @("P$p",'A, Franchise Compounding',(Money $a.Revenue),(Money $a.NI),(Money ([double]$a.NI/$shares) F2))
    $bridge+=[pscustomobject]@{Period=$p;A_EBIT=[double]$a.EBIT;A_Interest=[double]$a.Interest;StreetEBIT=$ebit;F_NI=$fNI;RevGap=$weightedSales/$sales-1;NIGap=$weightedNI/$ni-1}
}

$a=@($final | Where-Object ID -eq 'A')[0]
$terminalFinancingCheck=([double]$a.P11Interest*(1-.222)*(1/($rate-.026)-1/$rate))/[Math]::Pow(1+$rate,10)/$shares
$terminalReturnCheck=([double]$a.P11NOPAT*.026*(1/.185-1/$rate))/($rate-.026)/[Math]::Pow(1+$rate,10)/$shares
$q4BaseRevenue=1668.214403
$fy26BaseRevenue=5198.833403
$normalizedFY26Revenue=$fy26BaseRevenue-$q4BaseRevenue/17
$normalizedFY26EBIT=1035.661-343.153/17
'Q3 52-week equivalents: revenue {0:F1}, EBIT {1:F1}. FY26 52-week comparable base: revenue {2:F1}, EBIT {3:F1}, year-on-year EBIT growth {4:P2}.' -f (1185.598*52/12),(241.773*52/12),$normalizedFY26Revenue,$normalizedFY26EBIT,($normalizedFY26EBIT/(953.974-4.028)-1)
$schedules | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-schedules.md')
$sizes | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-size.md')
$terminal | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-terminal.md')
$consensus | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-consensus.md')
$sensitivities | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-sensitivities.md')
$outcomes | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-outcomes.md')
$workings | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-workings.md')
$change | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-change-log.md')
$stages | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-effects.md')
$outcomeJson | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '03-refute-outcomes.json')
'Printed probabilities {0:F2}. Weighted from printed cents before rounding {1:F5}. Verified value {2:F2}.' -f $jtotal,$jweight,$weighted
'A constant-interest terminal convention illustration: {0:F2}/share in isolation.' -f $terminalFinancingCheck
'A terminal-only effect of R falling to r: {0:F2}/share in isolation.' -f $terminalReturnCheck
$bridge | Format-Table -AutoSize
$sizes
$terminal
$consensus
$sensitivities
$stages
$change
$workings
$outcomes
$outcomeJson
