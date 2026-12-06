$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$culture = [Globalization.CultureInfo]::InvariantCulture
$shares = [decimal]'137.816'
$fy27Sales = [decimal]'5815'
$fy28Sales = [decimal]'6249'
$fy27Net = [decimal]'1110'
$fy28Net = [decimal]'1883'
$q426Sales = [decimal]'1354'
$q426Net = [decimal]'89.1'
$q427Sales = [decimal]'1518'
$octDecDays = [decimal]92
$remainingDays = [decimal]27
$stubQ = $remainingDays / $octDecDays
$stubY = $remainingDays / 365
$days28 = [decimal]339 / 366
$probability = [ordered]@{ A=[decimal]'.60'; B=[decimal]'.20'; C=[decimal]'.10'; D=[decimal]'.07'; E=[decimal]'.03' }
$names = @{ A='Brownfield Growth'; B='Contracted Expansion'; C='Sodium Substitution'; D='Chile Curtailment'; E='Financial Restructuring' }
$market = @(
    @{ Rev = $fy27Sales + $stubQ*($q426Sales-$q427Sales); NI = $q426Net*$stubQ + $fy27Net*(1-$stubY) }
    @{ Rev = $q427Sales*$stubQ + $fy28Sales*$days28; NI = $fy27Net*$stubY + $fy28Net*$days28 }
)
function FormatN([decimal]$Amount, [string]$Style='N2') {
    return $Amount.ToString($Style,$culture)
}
function ToCents([decimal]$Amount) {
    return [decimal]::Round($Amount, 2, [MidpointRounding]::AwayFromZero)
}
if (([decimal]'.1' + [decimal]'.2') -ne [decimal]'.3') { throw 'Decimal test failed' }
$path = $PSScriptRoot
$table = Import-Csv (Join-Path $path '03-refute-values.csv')
$before = $table | Where-Object Stage -eq 0
$mid = $table | Where-Object Stage -eq 1
$after = $table | Where-Object Stage -eq 2
$forecast = @{}
foreach ($id in $probability.Keys) {
    if ($id -ne 'E') { $forecast[$id] = @(Import-Csv (Join-Path $path ("03-refute-{0}-annual.csv" -f $id))) }
}
$operatingP = [decimal]1-$probability['E']
$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('Period | Series | Revenue | Net income | EPS')
foreach ($p in 0..1) {
    $net = [decimal]0
    $sales = [decimal]0
    foreach ($id in $forecast.Keys) {
        $net += $probability[$id]*[decimal]$forecast[$id][$p].NI
        $sales += $probability[$id]*[decimal]$forecast[$id][$p].Revenue
    }
    $aSales = [decimal]$forecast['A'][$p].Revenue
    $aNI = [decimal]$forecast['A'][$p].NI
    $cSales = $market[$p].Rev
    $cNI = $market[$p].NI
    $lines.Add(('{0} | A | {1:N2} | {2:N2} | {3:N2}' -f ($p+1),$aSales,$aNI,($aNI/$shares)))
    $lines.Add(('{0} | A-D conditional weighted | {1:N2} | {2:N2} | {3:N2}' -f ($p+1),($sales/$operatingP),($net/$operatingP),($net/$operatingP/$shares)))
    $lines.Add(('{0} | A-D weighted contribution | {1:N2} | {2:N2} | {3:N2}' -f ($p+1),$sales,$net,($net/$shares)))
    $lines.Add(('{0} | consensus | {1:N2} | {2:N2} | {3:N2}' -f ($p+1),$cSales,$cNI,($cNI/$shares)))
    $scale = ($cSales-$aSales)*$aNI/$aSales
    $gap = $cNI-$aNI
    $lines.Add(('{0} | Gap {1:N4} | Scale {2:N4} | Basis + margin {3:N4}' -f ($p+1),$gap,$scale,($gap-$scale)))
}
$lines.Add('Annual changes to continuing-case schedules')
$lines.Add('P | ID | WC investment | closing WC | interest | tax | NI | borrowing | ownerCF | PV | closing debt | closing operating equity')
foreach ($p in 0..9) {
    foreach ($id in @('A','B','C','D')) {
        $row = $forecast[$id][$p]
        $fields = @('WCInvest','WC','Interest','CashTax','NI','Borrowing','OwnerCash','PV','Debt','Equity') | ForEach-Object { FormatN ([decimal]$row.$_) 'N3' }
        $lines.Add(("{0} | {1} | {2}" -f ($p+1),$id,($fields -join ' | ')))
        if ([math]::Abs([decimal]$row.Check) -gt [decimal]'.000000001') { throw "Forecast does not balance" }
    }
}
$lines.Add('ID | P5 real | P10 real | last EBIT margin | terminal NOPAT | terminal invest | terminal net | cash | undiscounted TV | explicit PV | terminal PV | Excess | L')
foreach ($id in @('A','B','C','D')) {
    $term = $after | Where-Object ID -eq $id
    $last = $forecast[$id][9]
    $amounts = @([decimal]$forecast[$id][4].RealSales, [decimal]$last.RealSales, ([decimal]$last.EBIT/[decimal]$last.Revenue*100), [decimal]$term.TerminalNOPAT, [decimal]$term.TerminalInvestment, [decimal]$term.TerminalNI, [decimal]$term.TerminalOwner, [decimal]$term.TerminalValue, [decimal]$term.ExplicitPV, [decimal]$term.TerminalPV, [decimal]$term.Excess) | ForEach-Object { FormatN $_ 'N2' }
    $lines.Add(("{0} | {1} | {2:N8}" -f $id,($amounts -join ' | '),([decimal]$term.L*100)))
}
$sumP = [decimal]0
$fair = [decimal]0
$fairBefore = [decimal]0
$fairMid = [decimal]0
$jsonLines = foreach ($id in $probability.Keys) {
    $p = $probability[$id]
    $value = ToCents ([decimal](($after | Where-Object ID -eq $id).Value))
    $oldValue = ToCents ([decimal](($before | Where-Object ID -eq $id).Value))
    if ($p -ne [decimal](($after | Where-Object ID -eq $id).Probability)) { throw "Probability mismatch" }
    if ($p -ge [decimal]'.1' -and ($p % [decimal]'.05') -ne 0) { throw 'Probability step invalid' }
    if (($p % [decimal]'.01') -ne 0) { throw 'Probability step invalid' }
    $sumP += $p
    $fair += $p*$value
    $fairBefore += $p*$oldValue
    $midValue = ToCents ([decimal](($mid | Where-Object ID -eq $id).Value))
    $fairMid += $p*$midValue
    $lines.Add(("{0} | {1} | {2:N2} -> {3:N2} -> {4:N2}" -f $id,$names[$id],$oldValue,$midValue,$value))
    '  {"name": "'+$names[$id]+'", "probability": '+(FormatN $p 'F2')+', "fair_value": '+(FormatN $value 'F2')+'}'
}
if ([math]::Abs($sumP-1) -gt [decimal]'.000000001') { throw 'Probability sum invalid' }
$lines.Add(("First correction {0:F5}, second correction {1:F5}" -f ($fairMid-$fairBefore),($fair-$fairMid)))
$lines.Add(("Verified weighted {0:F5} before {1:F5}, effect {2:F5}, rounded {3:F2}" -f $fair,$fairBefore,($fair-$fairBefore),(ToCents $fair)))
$json = "[`r`n" + ($jsonLines -join ",`r`n") + "`r`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $after.Count) { throw 'JSON row count' }
$idx = 0
foreach ($id in $probability.Keys) {
    $row = $parsed[$idx++]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON keys' }
    if ($row.name -ne $names[$id] -or [decimal]$row.probability -ne $probability[$id] -or
        [decimal]$row.fair_value -ne (ToCents ([decimal](($after | Where-Object ID -eq $id).Value)))) { throw 'JSON content' }
}
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $path '03-refute-tables.txt')
$json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $path '03-refute-checked-outcomes.json')
$lines
$json

