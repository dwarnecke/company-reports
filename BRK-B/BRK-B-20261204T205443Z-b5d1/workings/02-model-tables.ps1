$ErrorActionPreference='Stop'
$annual=Import-Csv -LiteralPath "$PSScriptRoot\02-model-annual.csv"
$segments=Import-Csv -LiteralPath "$PSScriptRoot\02-model-segments.csv"
$value=Import-Csv -LiteralPath "$PSScriptRoot\02-model-valuation.csv"
$size=Import-Csv -LiteralPath "$PSScriptRoot\02-model-size.csv"
$sense=Import-Csv -LiteralPath "$PSScriptRoot\02-model-sensitivities.csv" -ErrorAction SilentlyContinue
function F($x,[string]$format='0.00'){([decimal]$x).ToString($format,[cultureinfo]::InvariantCulture)}
function Past-Capital($book,$debt,$cash,$bills,$netPay,$bond,$stocks,$gain,$equityMethod,$required){
    $gross=[decimal]$cash+$bills-$netPay+$bond+$stocks+$equityMethod-$required-20-90
    $tax=([decimal]$stocks-90)*$gain/$stocks*[decimal]'.21'+[decimal]'1.5'
    [decimal]$book+$debt-14-($gross-$tax)
}
$ic24=Past-Capital 651.655 124.762 47.729 286.472 12.769 15.364 271.588 196.082 31.134 227.728
$ic25=Past-Capital 719.703 129.081 51.877 321.434 .167 17.816 297.778 212.389 19.978 230.117
$exIncome=[decimal]'15.310'+[decimal]'3.566'/[decimal]'.79'-([decimal]'230.117'*[decimal]'.043'+[decimal]90*[decimal]'.022')
$normalizedEBIT=[decimal]'58.040'-$exIncome+([decimal]'.642'+[decimal]'1.555')/[decimal]'.79'-[decimal]'.70'
$historyNOPAT=$normalizedEBIT*[decimal]'.767'+[decimal]'2.07'
"Historical capital: $(F $ic24), $(F $ic25); estimated excess earnings $(F $exIncome); EBIT $(F $normalizedEBIT); NOPAT $(F $historyNOPAT); return $(F ($historyNOPAT/(($ic24+$ic25)/2)) '0.00%')."
foreach($id in @('A','B','C','D','E')){
    $idRows=@($annual|Where-Object ID -eq $id)
    "### $id"
    '| P | Revenue | EBIT (%) | SBC | Interest | Tax | NI | D&A | Capex | WC | Other | Borrow | Owner | IC / debt / equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($p in $idRows){
        $fields=@($p.P,(F $p.Revenue '0.0'),"$(F $p.EBIT '0.0') ($(F $p.Margin '0.0%'))",(F $p.SBC '0.0'),(F $p.Interest '0.0'),(F $p.Tax '0.0'),(F $p.NI '0.0'),(F $p.DA '0.0'),(F $p.Capex '0.0'),(F $p.WC '0.0'),(F $p.Other '0.0'),(F $p.Borrow '0.0'),(F $p.Owner '0.0'),"$(F $p.IC '0.0') / $(F $p.Debt '0.0') / $(F $p.Equity '0.0')")
        '| '+($fields -join ' | ')+' |'
    }
    $z=$size|Where-Object ID -eq $id
    "SIZE $(F $z.Gap5 '0.0%') $(F $z.Gap10 '0.0%'), growth $(F $z.LastGrowth '0.0%'), margin $(F $z.LastMargin '0.0%')"
    $x=$value|Where-Object ID -eq $id
    "TERMINAL $(F $x.TerminalEBIT), $(F $x.TerminalNOPAT), $(F $x.TerminalNI), $(F $x.TerminalInvestment), $(F $x.TerminalBorrow), $(F $x.TerminalOwner), $(F $x.TerminalValue), $(F $x.PVFlows), $(F $x.PVTerminal), $(F $x.Raw)"
}
'### Common segment revenue'
$join=@{InsuranceInvest=@('RequiredInvestments');Manufacturing=@('Aerospace','Chemicals','Industrial','Housing','Building','Consumer','Lending')}
foreach($key in @('GEICO','Primary','Reinsurance','InsuranceInvest','Rail','Power','Manufacturing','Service','McLane','Pilot','Corporate')){
    $name=$key
    if($join.ContainsKey($key)){$name=$join[$key]}
    $values=@(foreach($p in 1..10){
        [decimal]$sum=0
        foreach($x in $segments){if($x.ID -eq 'A' -and $x.P -eq $p -and $x.Segment -in $name){$sum+=[decimal]$x.Revenue}}
        F $sum '0.0'
    })
    "| $key | "+($values -join ' | ')+' |'
}
'### A margin at years 1, 3, 5, 10'
foreach($key in @('GEICO','Primary','Reinsurance','Rail','Power','Aerospace','Chemicals','Industrial','Housing','Building','Consumer','Lending','Service','McLane','Pilot')){
    $subset=$segments|Where-Object {$_.ID -eq 'A' -and $_.Segment -eq $key -and $_.P -in @('1','3','5','10')}
    "| $key | "+(($subset|ForEach-Object{F $_.Margin '0.0%'}) -join ' | ')+' |'
}
'### Scenario changes'
foreach($key in @('B:Acquired','C:GEICO','D:Power','E:Power')){
    $pair=$key.Split(':')
    $entries=$segments|Where-Object {$_.ID -eq $pair[0] -and $_.Segment -eq $pair[1]}
    "| $key | "+(($entries|ForEach-Object{"$(F $_.Revenue '0.0') / $(F $_.Margin '0.0%')"}) -join ' | ')+' |'
}
'### A balance-sheet composition'
foreach($p in $annual|Where-Object {$_.ID -eq 'A' -and $_.P -in @('1','5','10')}){
   "P$($p.P) PP&E/intangibles $(F $p.PPandE)/$(F $p.Intangibles); NWC/loans/matched $(F $p.NWC)/$(F $p.Loans)/$(F $p.Matched); required/float $(F $p.RequiredAssets)/$(F $p.Float); other $(F $p.OtherOperating); IC $(F $p.IC)"
}
'### Sensitivities'
foreach($s in $sense){'| '+(($s.ID,(F $s.Minus),(F $s.Plus),(F $s.NoBorrow),(F $s.PreFade)) -join ' | ')+' |'}
$max=[decimal]0
foreach($p in $annual){$gap=[math]::Abs([decimal]$p.BalanceError);if($gap -gt $max){$max=$gap}}
"Annual balance tests: $($annual.Count); largest imbalance $max USD bn."


