$ErrorActionPreference = 'Stop'
# MarketScreener, 2026-12-16. Historical annual and quarterly attribution bases differ.
$source = @{
    Rev26Q4=[decimal]1096; Rev27Q4=[decimal]1337; Rev27=[decimal]4770; Rev28=[decimal]5493
    Rev281=[decimal]1240; Rev282=[decimal]1303; Rev283=[decimal]1316
    Net26Q4=[decimal]'34.43'; Net27Q4=[decimal]'85.47'; Net27=[decimal]'190.5'; Net28=[decimal]'363.3'
    Net281=[decimal]'65.54'; Net282=[decimal]'82.32'; Net283=[decimal]'62.77'
}
$shares = [decimal]'384.045881'
$stub = [decimal]15/92
$values = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))
$schedules = @{}
foreach ($id in 'A','B','C','D') { $schedules[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")) }
$q4Sales28 = $source.Rev28-$source.Rev281-$source.Rev282-$source.Rev283
$q4Net28 = $source.Net28-$source.Net281-$source.Net282-$source.Net283
$streetSales = @(
    $source.Rev27+$stub*($source.Rev26Q4-$source.Rev27Q4)
    $source.Rev28+$stub*($source.Rev27Q4-$q4Sales28)
)
$streetNet = @(
    $source.Net27+$stub*($source.Net26Q4-$source.Net27Q4)
    $source.Net28+$stub*($source.Net27Q4-$q4Net28)
)
$diagnostics = for ($index=0; $index -lt 2; $index++) {
    $mode = $schedules.A[$index]
    $weightedSales = [decimal]0
    $weightedNet = [decimal]0
    foreach ($path in $values) {
        if ($path.ID -eq 'E') { continue }
        $weightedSales += [decimal]$path.Probability*[decimal]$schedules[$path.ID][$index].Revenue
        $weightedNet += [decimal]$path.Probability*[decimal]$schedules[$path.ID][$index].CommonIncome
    }
    $modeSales = [decimal]$mode.Revenue
    $modeNet = [decimal]$mode.CommonIncome
    $basis = [decimal]$mode.NCI
    $totalGap = $streetNet[$index]-$modeNet
    $scale = ($streetSales[$index]-$modeSales)*$modeNet/$modeSales
    $residual = $totalGap-$scale
    if ([math]::Abs($totalGap-$scale-$residual) -gt [decimal]'.000001') { throw 'Gap bridge does not add' }
    [pscustomobject]@{
        Period=$index+1; ModeSales=$modeSales; ModeNet=$modeNet; ModeEPS=$modeNet/$shares
        WeightedSales=$weightedSales; WeightedNet=$weightedNet; WeightedEPS=$weightedNet/$shares
        StreetSales=$streetSales[$index]; StreetRawNet=$streetNet[$index]
        StreetEPSProxy=$streetNet[$index]/$shares; IfConsolidatedNet=$streetNet[$index]-$basis; IfConsolidatedEPS=($streetNet[$index]-$basis)/$shares
        Gap=$totalGap; ModeNCIOnly=$basis; Scale=$scale; ResidualIncludingUnidentifiedBasis=$residual
    }
}
$diagnostics | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$diagnostics | Format-List
"2028 Q4 implied revenue $q4Sales28 and net $q4Net28"
[decimal]$probabilities = 0
[decimal]$weightedPrinted = 0
$jsonItems = foreach ($path in $values) {
    $prob = [decimal]$path.Probability
    $probabilities += $prob
    if (($prob -ge [decimal]'.10' -and $prob % [decimal]'.05' -ne 0) -or $prob % [decimal]'.01' -ne 0) {
        throw "Probability step error $($path.ID)"
    }
    $fair = ([decimal]$path.Printed).ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)
    $weightedPrinted += $prob*[decimal]$fair
    $nameJson = ConvertTo-Json $path.Name -Compress
    $rate = $prob.ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)
    '  {"name": '+$nameJson+', "probability": '+$rate+', "fair_value": '+$fair+'}'
}
$lineBreak = [Environment]::NewLine
$json = '['+$lineBreak+($jsonItems -join (','+$lineBreak))+$lineBreak+']'
$verified = ConvertFrom-Json -InputObject $json
if ($verified.Count -ne $values.Count -or [math]::Abs($probabilities-1) -gt [decimal]'.000000001') {
    throw 'Final output count or probability total failed'
}
for ($j=0; $j -lt $verified.Count; $j++) {
    $row = $verified[$j]
    $expected = $values[$j]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $row.name -cne $expected.Name -or [decimal]$row.probability -ne [decimal]$expected.Probability -or
        [decimal]$row.fair_value -ne [decimal]$expected.Printed) { throw "JSON mismatch row $j" }
}
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding utf8
"Weighted from printed values $weightedPrinted | rounded $([decimal]::Round($weightedPrinted,2,[MidpointRounding]::AwayFromZero))"
$json



