$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$shares = [decimal]'0.050696914'
$firstStub = [decimal]27/92
$coverage2028 = [decimal]339/366
$calendar = [ordered]@{
    '2026Q4' = @([decimal]'11.964',[decimal]'.5046')
    '2027Q4' = @([decimal]'15.667',[decimal]'.881')
    '2027' = @([decimal]'53.752',[decimal]'2.631')
    '2028' = @([decimal]'66.385',[decimal]'3.645')
}
$consensus = foreach ($period in 1..2) {
    $figures = for ($i=0; $i -le 1; $i++) {
        if ($period -eq 1) {
            $calendar['2026Q4'][$i]*$firstStub + $calendar['2027'][$i] - $calendar['2027Q4'][$i]*$firstStub
        } else {
            $calendar['2027Q4'][$i]*$firstStub + $calendar['2028'][$i]*$coverage2028
        }
    }
    [pscustomobject]@{Period=$period; Series='Consensus'; Revenue=$figures[0]; NetIncome=$figures[1]; EPS=$figures[1]/$shares}
}
$cases = Import-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv')
$totalP = [decimal]0
$weighted = [decimal]0
$ids = @()
$names = @()
$jsonLines = foreach ($case in $cases) {
    $p = [decimal]$case.probability
    $value = [decimal]$case.fair_value
    if ($case.ID -in $ids -or $case.name -in $names -or [string]::IsNullOrWhiteSpace($case.name)) { throw 'Outcome identity check failed.' }
    $ids += $case.ID
    $names += $case.name
    if ($p -le 0 -or $p -gt 1 -or ($p % [decimal]'.01') -ne 0 -or ($p -ge [decimal]'.10' -and ($p % [decimal]'.05') -ne 0)) { throw 'Probability step check failed.' }
    if ($value -lt 0 -or ($value % [decimal]'.01') -ne 0) { throw 'Share value check failed.' }
    $totalP += $p
    $weighted += $p*$value
    $culture = [Globalization.CultureInfo]::InvariantCulture
    $jsonName = ConvertTo-Json -InputObject $case.name -Compress
    '  {"name": ' + $jsonName + ', "probability": ' + $p.ToString('F2',$culture) +
        ', "fair_value": ' + $value.ToString('F2',$culture) + '}'
}
if ([Math]::Abs($totalP-1) -gt [decimal]'.000000001') { throw 'Probabilities do not sum to 1.' }
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $cases.Count) { throw 'Invalid JSON count.' }
for ($i=0; $i -lt $cases.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -cne $cases[$i].name -or [decimal]$parsed[$i].probability -ne [decimal]$cases[$i].probability -or
        [decimal]$parsed[$i].fair_value -ne [decimal]$cases[$i].fair_value) { throw 'JSON outcome mismatch.' }
}
$json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-outcomes-check.json')
"Weighted fair value from printed outcomes: {0:F4} -> {1:F2}" -f $weighted,[decimal]::Round($weighted,2,[MidpointRounding]::AwayFromZero)
foreach ($column in 'baseline','taxfixed','assetfixed','bankfixed','fair_value') {
    $subtotal = [decimal]0
    foreach ($case in $cases) { $subtotal += [decimal]$case.$column*[decimal]$case.probability }
    "$column subtotal = {0:F2}" -f ([decimal]::Round($subtotal,2,[MidpointRounding]::AwayFromZero))
}
$comparison = foreach ($period in 1..2) {
    $external = $consensus[$period-1]
    $external
    $a = $annual | Where-Object { $_.Period -eq $period -and $_.ID -eq 'A' }
    $aRevenue=[decimal]$a.Revenue; $aIncome=[decimal]$a.NetIncome
    [pscustomobject]@{Period=$period; Series='A'; Revenue=$aRevenue; NetIncome=$aIncome; EPS=$aIncome/$shares}
    $coverage = [decimal]0
    $forecastRevenue = [decimal]0
    $forecastNI = [decimal]0
    foreach ($row in $annual | Where-Object Period -eq $period) {
        $p = [decimal]($cases | Where-Object ID -eq $row.ID).probability
        $coverage += $p
        $forecastRevenue += $p*[decimal]$row.Revenue
        $forecastNI += $p*[decimal]$row.NetIncome
    }
    [pscustomobject]@{Period=$period; Series='Weighted contribution'; Revenue=$forecastRevenue; NetIncome=$forecastNI; EPS=$forecastNI/$shares}
    [pscustomobject]@{Period=$period; Series='Conditional weighted'; Revenue=$forecastRevenue/$coverage; NetIncome=$forecastNI/$coverage; EPS=$forecastNI/$coverage/$shares}
}
$comparison | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$comparison | Format-Table -AutoSize
foreach ($period in 1..2) {
    $external = $consensus[$period-1]
    $a = $comparison | Where-Object { $_.Period -eq $period -and $_.Series -eq 'A' }
    $incomeGap = $external.NetIncome-$a.NetIncome
    $scale = ($external.Revenue-$a.Revenue)*$a.NetIncome/$a.Revenue
    'Gap P{0}: gap={1:F9}; scale={2:F9}; unassigned basis and margin={3:F9}' -f $period,$incomeGap,$scale,($incomeGap-$scale)
}
foreach ($row in $terminal) {
    $reinvestment = [decimal]'.035'/[decimal]$row.R*[decimal]$row.NOPAT
    if ([Math]::Abs($reinvestment-[decimal]$row.Investment) -gt [decimal]'.000000001') { throw 'Terminal investment failed.' }
    $shareValue = ([decimal]$row.ExplicitPV+[decimal]$row.TerminalPV+[decimal]'4.452')/$shares
    if ([decimal]::Round($shareValue,2,[MidpointRounding]::AwayFromZero) -ne [decimal]($cases | Where-Object ID -eq $row.ID).fair_value) { throw 'Equity bridge failed.' }
}
$aRevenue = [decimal]'28.893'-[decimal]'14.473'
$aEbit = [decimal]'3.201'-[decimal]'2.104'
'Historical FY23–25 incremental EBIT margin {0:P3}; eBay FY25 gross-book NOPAT return {1:P3}' -f ($aEbit/$aRevenue),([decimal]'2.277'*[decimal]'.865'/(([decimal]'11.361'+[decimal]'12.583')/2))
foreach ($case in $cases | Where-Object ID -ne E) {
    $rows = @($annual | Where-Object ID -eq $case.ID)
    $incMargin = ([decimal]$rows[9].EBIT-[decimal]$rows[4].EBIT)/([decimal]$rows[9].Revenue-[decimal]$rows[4].Revenue)
    'Case {0}: labor P1/P2/P20={1:F6}/{2:F6}/{3:F6}; P5–P10 incremental margin={4:P3}; P20 margin={5:P3}' -f $case.ID,[decimal]$rows[0].BrazilLaborCost,[decimal]$rows[1].BrazilLaborCost,[decimal]$rows[19].BrazilLaborCost,$incMargin,[decimal]$rows[19].Margin
}
$json
