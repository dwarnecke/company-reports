$ErrorActionPreference = 'Stop'
$stages = @('Original','F1','F2','F3','F4','F5')
$names = [ordered]@{
    A='Advertising compounds'; B='Commerce gateway'; C='Audience bypass'
    D='Targeting separation'; E='Capacity overhang'; F='Financial restructuring'
}
$size = @{A=@(390,545); B=@(460,720); C=@(315,350); D=@(295,365); E=@(340,454)}
$inputValue = @{A=395.20; B=394.24; C=183.71; D=136.23; E=255.87; F=0.00}
$rate=[decimal]0.0970
$g=[decimal]0.0350
function Assert-Near {
    param([decimal]$First,[decimal]$Second,[decimal]$Tolerance,[string]$Label)
    if ([math]::Abs($First-$Second) -gt $Tolerance) {throw "$Label does not reconcile ($First versus $Second)."}
}
$invariant=[cultureinfo]::InvariantCulture
[System.Threading.Thread]::CurrentThread.CurrentCulture=$invariant
$stagedResult=@{}
$formattedWeight=@{}
foreach ($stage in $stages) {
    $stageRows=@(Import-Csv (Join-Path $PSScriptRoot "03-refute-value-$stage.csv"))
    if ($stageRows.Count -ne $names.Count) {throw "Unexpected case count in $stage."}
    $stagedResult[$stage]=$stageRows
    $weighted=[decimal]0
    $prob=[decimal]0
    foreach ($row in $stageRows) {
        $p=[decimal]$row.P
        if ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) {throw "Invalid probability step."}
        if ($p % [decimal]0.01 -ne 0) {throw "Invalid probability precision."}
        $prob+=$p
        $weighted+=$p*[math]::Round([decimal]$row.Value,2,[MidpointRounding]::AwayFromZero)
        if ($stage -eq 'Original') {Assert-Near ([math]::Round([decimal]$row.Value,2)) $inputValue[$row.ID] 0 "$($row.ID) original"}
    }
    Assert-Near $prob 1 ([decimal]0.000000001) 'Probability total'
    $formattedWeight[$stage]=[math]::Round($weighted,2,[MidpointRounding]::AwayFromZero)
}
$lines=[System.Collections.Generic.List[string]]::new()
$lines.Add('## Recomputed schedules')
$lines.Add('')
foreach ($row in $stagedResult.F5) {
    $id=$row.ID
    if ($id -eq 'F') {
        $recoveryDiscount=[decimal]1
        1..3 | ForEach-Object {$recoveryDiscount*=1+$rate}
        $commonClaims=[decimal]2.214472367+[decimal]0.341768886+[decimal]0.021+[decimal]0.046
        $raw=([decimal]150-[decimal]176.875)/$recoveryDiscount/$commonClaims
        Assert-Near $raw ([decimal]$row.Raw) ([decimal]0.00000001) 'F recovery'
        Assert-Near ([math]::Max([decimal]0,$raw)) ([decimal]$row.Value) 0 'F floor'
        continue
    }
    $periods=@(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv"))
    $pv=[decimal]0
    $factor=[decimal]1
    $context=''
    $lines.Add("**$id. $($names[$id])**")
    $lines.Add('')
    $lines.Add('| P | Sales | EBIT | Net inc. | D&A | Capex | WC + other | Borrowing | Owner cash | Op. assets | Debt | Op. equity |')
    $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($item in $periods) {
        $factor*=1+$rate
        $investment=[decimal]$item.Capex-[decimal]$item.DA+[decimal]$item.WCInvestment+[decimal]$item.OtherInv
        $owner=[decimal]$item.NI-$investment+[decimal]$item.NetBorrow-[decimal]$item.Claims+[decimal]$item.Escrow
        $effectiveAssets=[decimal]$item.Assets-[decimal]$item.Supplier
        Assert-Near $owner ([decimal]$item.Owner) ([decimal]0.00000001) "$id owner P$($item.Year)"
        Assert-Near $effectiveAssets ([decimal]$item.Debt+[decimal]$item.Equity) ([decimal]0.00000001) "$id balance P$($item.Year)"
        if ($item.Year -in @('5','10')) {
            $target=$size[$id][([int]$item.Year/5)-1]
            $diff=([decimal]$item.Revenue-$target)/$target
            if ([math]::Abs($diff) -gt [decimal]0.25) {throw "$id scale deviation exceeds 25%."}
            $context+=' P{0} revenue {1:F2} vs {2:F0} ({3:P2}); margin {4:P2}; capex/sales {5:P2}.' -f $item.Year,[decimal]$item.Revenue,$target,$diff,[decimal]$item.Margin,([decimal]$item.Capex/[decimal]$item.Revenue)
        }
        $pv+=$owner/$factor
        $lines.Add(('| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} |' -f $item.Year,[decimal]$item.Revenue,[decimal]$item.EBIT,[decimal]$item.NI,[decimal]$item.DA,[decimal]$item.Capex,([decimal]$item.WCInvestment+[decimal]$item.OtherInv),[decimal]$item.NetBorrow,[decimal]$item.Owner,$effectiveAssets,[decimal]$item.Debt,[decimal]$item.Equity))
    }
    $lines.Add('')
    $line11Investment = $g/[decimal]$row.R*[decimal]$row.Nopat11
    Assert-Near $line11Investment ([decimal]$row.Invest11) ([decimal]0.00000001) "$id terminal investment"
    $terminalOwner=([decimal]$row.NI11-$line11Investment+[decimal]$row.Borrow11)
    $terminalPV=$terminalOwner/($rate-$g)/$factor
    $value=($pv+$terminalPV+[decimal]$row.Assets+[decimal]$row.ForwardPV)/[decimal]$row.Shares
    Assert-Near $value ([decimal]$row.Raw) ([decimal]0.00000001) "$id value"
    $a=$periods[4]; $b=$periods[9]
    "{0} {1} incremental EBIT / revenue P5 to P10 {2:P1}. 2027 cash capex comparison input calendar not DCF." -f $id,$context,(([decimal]$b.EBIT-[decimal]$a.EBIT)/([decimal]$b.Revenue-[decimal]$a.Revenue))
}
$lines.Add('| ID | P11 NOPAT | P11 NI | R | Net investment | Borrowing | P11 owner cash | TV | PV of years 1–10 | PV of TV |')
$lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $stagedResult.F5) {
    if ($row.ID -eq 'F') {continue}
    $lines.Add(('| {0} | {1:F2} | {2:F2} | {3:P2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} |' -f $row.ID,[decimal]$row.Nopat11,[decimal]$row.NI11,[decimal]$row.R,[decimal]$row.Invest11,[decimal]$row.Borrow11,[decimal]$row.Cash11,[decimal]$row.TV,[decimal]$row.PVPeriods,[decimal]$row.PVTerminal))
}
$lines.Add('')
$lines.Add('## Change log')
$lines.Add('')
$lines.Add('| Finding | ID | Probability before → after | Value before → after |')
$lines.Add('|---|---|---:|---:|')
for ($s=1; $s -lt $stages.Count; $s++) {
    $beforeStage=$stages[$s-1]
    $afterStage=$stages[$s]
    "$afterStage effect {0:+0.00;-0.00;0.00}" -f ($formattedWeight[$afterStage]-$formattedWeight[$beforeStage])
    for ($i=0; $i -lt $stagedResult[$afterStage].Count; $i++) {
        $before=$stagedResult[$beforeStage][$i]
        $after=$stagedResult[$afterStage][$i]
        $old=[math]::Round([decimal]$before.Value,2,[MidpointRounding]::AwayFromZero)
        $new=[math]::Round([decimal]$after.Value,2,[MidpointRounding]::AwayFromZero)
        if ($old -ne $new -or [decimal]$before.P -ne [decimal]$after.P) {
            $lines.Add(('| {0} | {1} | {2:F2} → {3:F2} | {4:F2} → {5:F2} |' -f $afterStage,$after.ID,[decimal]$before.P,[decimal]$after.P,$old,$new))
        }
    }
}
$lines.Add('')
$lines.Add('## Outcome table')
$lines.Add('')
$lines.Add('| ID | Name | Probability | Per-share value |')
$lines.Add('|---|---|---:|---:|')
$jsonRows = foreach ($row in $stagedResult.F5) {
    $lines.Add(('| {0} | {1} | {2:F2} | {3:F2} |' -f $row.ID,$names[$row.ID],[decimal]$row.P,[decimal]$row.Value))
    '  {"name":"' + $names[$row.ID] + '","probability":' + ([decimal]$row.P).ToString('0.00',$invariant) + ',"fair_value":' + ([decimal]$row.Value).ToString('0.00',$invariant) + '}'
}
$json="[`n"+($jsonRows -join ",`n")+"`n]"
$parsed=ConvertFrom-Json -InputObject $json
$weightedParsed=[decimal]0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $p=$parsed[$i]
    $row=$stagedResult.F5[$i]
    if ($p.name -cne $names[$row.ID]) {throw 'JSON outcome name differs.'}
    Assert-Near ([decimal]$p.probability) ([decimal]$row.P) 0 'JSON probability'
    Assert-Near ([decimal]$p.fair_value) ([math]::Round([decimal]$row.Value,2)) 0 'JSON per-share value'
    if (($p.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') {throw 'Unexpected JSON shape.'}
    $weightedParsed += [decimal]$p.probability*[decimal]$p.fair_value
}
if ($parsed.Count -ne $names.Count) {throw 'JSON case count differs.'}
Assert-Near ([math]::Round($weightedParsed,2,[MidpointRounding]::AwayFromZero)) $formattedWeight.F5 0 'JSON weighted value'
$lines.Add('')
$lines.Add(('**Weighted fair value  USD {0:F2} per share.**' -f $formattedWeight.F5))
$lines.Add('')
$lines.Add('```json')
$lines.Add($json)
$lines.Add('```')
$lines | Set-Content (Join-Path $PSScriptRoot '03-refute-checked-tables.md') -Encoding UTF8
"Original {0:F2}, final {1:F2}; proofs passed." -f $formattedWeight.Original,$formattedWeight.F5
