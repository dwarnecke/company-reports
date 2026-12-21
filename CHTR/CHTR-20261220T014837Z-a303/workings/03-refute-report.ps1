param([switch]$Save)
$ErrorActionPreference='Stop'
$calculation = Join-Path $PSScriptRoot '03-refute-dcf.ps1'

# Redo the three corrections sequentially and retain the value of each change.
. $calculation -Original -SaveSchedules | Out-Null
$starting=@($summary.ToArray())
. $calculation -TerminalFixOnly -SaveSchedules | Out-Null
$terminal=@($summary.ToArray())
. $calculation -NoTaxCorrection -SaveSchedules | Out-Null
$capital=@($summary.ToArray())
. $calculation -NoAssetCorrection -SaveSchedules | Out-Null
$tax=@($summary.ToArray())
. $calculation -SaveSchedules | Out-Null
$final=@($summary.ToArray())

# Published values identify the run and ensure the comparison recreates it.
$published=[decimal[]]@(358.99,652.84,0.00,184.51,263.77,0.00)
function Round-Money($Number) { return [math]::Round([decimal]$Number,2,[MidpointRounding]::AwayFromZero) }
function Get-Weighted($Run,[switch]$FromPrinted) {
    $total=[decimal]0.0
    foreach($row in $Run){
        $share=if($FromPrinted){Round-Money $row.Value}else{[decimal]$row.Value}
        $total+=[decimal]$row.P*$share
    }
    return $total
}
for($i=0;$i -lt $published.Count;$i++){
    if((Round-Money $starting[$i].Value) -ne $published[$i]){throw "Published starting case does not reconcile at position $i."}
}
$probability=[decimal]0
foreach($row in $final){$probability+=[decimal]$row.P}
if($probability -ne [decimal]1){throw 'Invalid outcome probabilities.'}
$displayWeighted=Round-Money (Get-Weighted $final -FromPrinted)
if($displayWeighted -ne (Round-Money (Get-Weighted $final))){throw 'Unrounded and displayed tables differ to the cent.'}

# MarketScreener December 15 close snapshot, annual and quarterly estimates.
$calendarSales=@{2027=64.567;2028=63.845}
$calendarParentIncome=@{2027=5.721;2028=6.279}
$quarterSales=@{2026=16.491;2027=16.215;2028=63.845-16.099-16.069-16.047}
$quarterParentIncome=@{2026=1.305;2027=1.534;2028=6.279-1.743-1.712-1.622}
$ParentDiluted=0.114454220+0.001262770
$CommonInterest=$ParentDiluted/$Shares

$output=[Collections.Generic.List[string]]::new()
$output.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$output.Add('|---|---|---:|---:|')
$steps=@(
    @{ID='F1'; Before=$starting; After=$terminal}
    @{ID='F2'; Before=$terminal; After=$capital}
    @{ID='F3'; Before=$capital; After=$tax}
    @{ID='F4'; Before=$tax; After=$final}
)
$effectLines=[Collections.Generic.List[string]]::new()
foreach($step in $steps){
    $effect=(Get-Weighted $step.After)-(Get-Weighted $step.Before)
    $effectLines.Add(('| {0} | {1:F5} |' -f $step.ID,$effect))
    for($i=0;$i -lt $final.Count;$i++){
        $old=$step.Before[$i]
        $new=$step.After[$i]
        if((Round-Money $old.Value) -ne (Round-Money $new.Value) -or $old.P -ne $new.P) {
            $output.Add(('| {0} | {1} | {2:F2} -> {3:F2} | {4:F2} -> {5:F2} |' -f
                $step.ID,$old.ID,$old.P,$new.P,$old.Value,$new.Value))
        }
    }
}
$output.Add('')
$output.Add('| Finding | Effect per share on weighted value |')
$output.Add('|---|---:|')
foreach($effectLine in $effectLines){$output.Add($effectLine)}
$output.Add('')
$output.Add('| Period | Series | Revenue | Net income | EPS |')
$output.Add('|---|---|---:|---:|---:|')
for($i=0;$i -lt 2;$i++){
    $fy=2027+$i
    $revenue=$calendarSales[$fy]+$StubShare*($quarterSales[$fy-1]-$quarterSales[$fy])
    $parent=$calendarParentIncome[$fy]+$StubShare*($quarterParentIncome[$fy-1]-$quarterParentIncome[$fy])
    $income=$parent/$CommonInterest
    $output.Add(('| P{0} | Consensus all common | {1:F2} | {2:F2} | {3:F2} |' -f ($i+1),$revenue,$income,($income/$Shares)))
    $weightedRevenue=0.0
    $weightedIncome=0.0
    foreach($case in $final){
        # F has no pre-event P&L. C is the downside operating proxy for this diagnostic.
        $operatingId=if($case.ID -eq 'F'){'C'}else{$case.ID}
        $period=$valuation[$operatingId].Rows[$i]
        $weightedRevenue+=$case.P*$period.Sales
        $weightedIncome+=$case.P*$period.NI
    }
    $a=$valuation.A.Rows[$i]
    $output.Add(('| P{0} | Weighted model | {1:F2} | {2:F2} | {3:F2} |' -f ($i+1),$weightedRevenue,$weightedIncome,($weightedIncome/$Shares)))
    $output.Add(('| P{0} | A Managed Erosion | {1:F2} | {2:F2} | {3:F2} |' -f ($i+1),$a.Sales,$a.NI,($a.NI/$Shares)))
}
$output.Add('')
$output.Add('| ID | P | Revenue | EBIT | Interest | Book / cash tax | Common NI | Capex / D&A | WC / other | Net investment | Net borrowing | Owner CF | PV | End debt |')
$output.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach($id in $valuation.Keys){
    $v=$valuation[$id]
    foreach($p in $v.Rows){
        $output.Add(('| {0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F2} / {6:F2} | {7:F2} | {8:F2} / {9:F2} | {10:F2} / {11:F2} | {12:F2} | {13:F2} | {14:F2} | {15:F2} | {16:F2} |' -f
            $id,$p.P,$p.Sales,$p.EBIT,$p.Interest,$p.BookTax,$p.CashTax,$p.NI,$p.Capex,$p.DA,$p.WC,$p.OtherRe,
            $p.Invest,$p.Borrow,$p.Flow,$p.PV,$p.Debt))
    }
    $output.Add(('| {0} | 11 | {1:F2} | {2:F2} | {3:F2} | {4:F2} / {4:F2} | {5:F2} | {6:F2} / {7:F2} | {8:F2} / {9:F2} | {10:F2} | {11:F2} | {12:F2} | in TV | {13:F2} |' -f
        $id,$v.TS,$v.TE,$v.TI,$v.TT,$v.TN,$v.TCap,$v.TD,$v.Twc,$v.Tother,$v.TR,$v.TB,$v.TF,($v.Rows[-1].Debt+$v.TB)))
}
$output.Add('')
$output.Add('| ID | PV years 1-10 | PV strategic growth terminal | PV fixed preferred coupon adjustment | PV debt correction | PV optional conversion | Raw/share |')
$output.Add('|---|---:|---:|---:|---:|---:|---:|')
foreach($id in $valuation.Keys){
    $v=$valuation[$id]
    $output.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} |' -f
        $id,$v.PVFlow,$v.PVTerm,$v.PVPrefFix,$v.PVDebtFix,$v.OptionDelta,$v.Raw))
}
$output.Add('')
$output.Add('| ID | Name | Probability | Value | Minus 100 bp | Plus 100 bp | No new borrowing | Peak margin |')
$output.Add('|---|---|---:|---:|---:|---:|---:|---:|')
foreach($row in $final){
    $output.Add(('| {0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} |' -f
        $row.ID,$row.Name,$row.P,$row.Value,$row.Before,$row.After,$row.NoBorrow,$row.Peak))
}
$output.Add(('Weighted fair value {0:F2}' -f $displayWeighted))

$jsonLines = foreach($row in $final) {
    $culture=[Globalization.CultureInfo]::InvariantCulture
    $probabilityText=([decimal]$row.P).ToString('F2',$culture)
    $valueText=(Round-Money $row.Value).ToString('F2',$culture)
    '  {"name": "'+$row.Name+'", "probability": '+$probabilityText+', "fair_value": '+$valueText+'}'
}
$json="[`n"+($jsonLines -join ",`n")+"`n]"
$jsonWeighted=0.0
foreach($row in ($json | ConvertFrom-Json)) { $jsonWeighted+=[decimal]$row.probability*[decimal]$row.fair_value }
if((Round-Money $jsonWeighted) -ne $displayWeighted){throw 'Outcome JSON fails weighted validation.'}
if($Save){
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-report-tables.md') -Encoding UTF8 -Value $output
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8 -Value $json
}
$output
$json
