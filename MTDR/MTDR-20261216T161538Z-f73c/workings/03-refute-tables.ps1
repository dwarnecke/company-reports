$ErrorActionPreference='Stop'
$values=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$compare=Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$openingDebt=[decimal]4967.908+([decimal]24.000-[decimal]0.684)+[decimal]2.288
$capitalEquity=[decimal]6415.262
$leverage=$openingDebt/($openingDebt+$capitalEquity)
$r=[decimal]0.0946
$g=[decimal]0.02
$shares=[decimal]123.827774
$lastDiscount=[decimal]1
for($i=0;$i -lt 10;$i++){$lastDiscount*=1+$r}
$size=@{A=@(4680,4940);B=@(5673,7417);C=@(3756,2897);D=@(3661,3014)}
$lines=New-Object System.Collections.Generic.List[string]
$lines.Add('# Rechecked schedules')
$lines.Add('')
$lines.Add('| ID / P | Sales | EBIT | Cash tax | Cash NI | Common net investment | Common borrowing | Owner flow | PV | Net operating capital | Debt / equity |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$details=New-Object System.Collections.Generic.List[string]
$details.Add('| ID | P5 gap | P10 gap | P8/P10 EBIT margin | P8/P10 capex | P10 growth |')
$details.Add('|---|---:|---:|---:|---:|---:|')
foreach($v in $values){
    $id=$v.Id
    if($id -eq 'E'){continue}
    $rows=@(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
    if($rows.Count -ne 10){throw "$id missing forecast year"}
    $df=[decimal]1; $actualPv=[decimal]0; $actualIncentive=[decimal]0
    foreach($a in $rows){
        $df*=1+$r
        $flow=[decimal]$a.NiCommon-[decimal]$a.CommonNetInv+[decimal]$a.CommonBorrow
        $deb=[decimal]$a.ParentDebt+[decimal]$a.JvDebt
        $eq=[decimal]$a.CommonEquity+[decimal]$a.NciEquity
        $assets=[decimal]$a.Cash+[decimal]$a.Tangible+[decimal]$a.Intang+[decimal]$a.Wc+[decimal]$a.OtherOperating-[decimal]$a.Aro
        $pv=$flow/$df
        $actualPv+=$pv
        $actualIncentive+=[decimal]$a.ProntoIncentive/$df
        if([math]::Abs([decimal]($assets-$deb-$eq)) -gt [decimal]0.000001 -or
            [math]::Abs([decimal]($pv-[decimal]$a.Pv)) -gt [decimal]0.000001){throw "$id period $($a.P) exported reconciliation"}
        if($a.P -eq '1' -and $id -ne 'A'){continue}
        $label=if($a.P -eq '1'){'A-D / 1'}else{"$id / "+$a.P}
        $lines.Add(('| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} / {11:F1} |' -f
            $label,[decimal]$a.Revenue,[decimal]$a.Ebit,[decimal]$a.CashTax,[decimal]$a.NiCommon,[decimal]$a.CommonNetInv,
            [decimal]$a.CommonBorrow,$flow,$pv,$assets,$deb,$eq))
    }
    $end=$rows[9]
    $last=[decimal]$end.Revenue
    $first=[decimal]$rows[7].Revenue
    $details.Add(('| {0} | {1:P2} | {2:P2} | {3:P2} / {4:P2} | {5:P2} / {6:P2} | {7:P2} |' -f
        $id,([decimal]$rows[4].Revenue/$size[$id][0]-1),($last/$size[$id][1]-1),[decimal]$rows[7].Margin,[decimal]$end.Margin,
        ([decimal]$rows[7].Capex/$first),([decimal]$end.Capex/$last),($last/[decimal]$rows[8].Revenue-1)))
    $investment=$g/$r*[decimal]$v.TNopat
    $terminalCash=[decimal]$v.TNi-$investment+$leverage*$investment
    $pvTV=$terminalCash/($r-$g)/$lastDiscount
    if([math]::Abs([decimal]($investment-[decimal]$v.TInvestment)) -gt [decimal]0.000001 -or
       [math]::Abs([decimal]($actualPv-[decimal]$v.PV)) -gt [decimal]0.000001 -or
       [math]::Abs([decimal]($actualIncentive-[decimal]$v.IncentivePv)) -gt [decimal]0.000001 -or
       [math]::Abs([decimal](($actualPv+$pvTV+$actualIncentive)/$shares-[decimal]$v.Raw)) -gt [decimal]0.000001){
       throw "$id exported valuation reconciliation"
    }
}
$lines.Add('')
foreach($line in $details){$lines.Add($line)}
$lines.Add('')
$lines.Add('| ID | Terminal NOPAT | Terminal net investment | Terminal NI | Terminal borrowing | Terminal FCFE | Terminal value | PV forecast / terminal |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
foreach($v in $values | Where-Object Id -ne 'E'){
    $lines.Add(('| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} / {8:F1} |' -f
        $v.Id,[decimal]$v.TNopat,[decimal]$v.TInvestment,[decimal]$v.TNi,[decimal]$v.TBorrow,[decimal]$v.TFlow,[decimal]$v.TV,[decimal]$v.PV,[decimal]$v.TVPV))
}
$lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding utf8
$lines




