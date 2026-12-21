# Forecast diagnostics only. No numbers from this script are passed to the DCF.
# USD millions, MarketScreener annual analyst tables, December 15 2026 snapshot.
$ErrorActionPreference = 'Stop'
$consensus = @{
  2026=@{ Sales=[decimal]37.94; EBIT=[decimal]-507.7; EBT=[decimal]-434.1; NI=[decimal]-435.4 }
  2027=@{ Sales=[decimal]134.1; EBIT=[decimal]-420.1; EBT=[decimal]-381.8; NI=[decimal]-357.4 }
  2028=@{ Sales=[decimal]572.6; EBIT=[decimal]-243.8; EBT=[decimal]-120.7; NI=[decimal]-148.8 }
}
$nineMonths2026=@{ Sales=[decimal]24.308; EBIT=[decimal]-377.562; EBT=[decimal]-323.649; NI=[decimal]-325.522 }
$diluted=[decimal]105.629390
$going=[decimal]0.97
$vertexSalesActual24=[decimal]10.0
$vertexSalesActual25=[decimal]115.8
$vertexNineMonths26=[decimal]218.5
$q4Projection=[decimal]123
$fy27Projection=[decimal]520
$vertexShare=[decimal]0.4
$weights2026=[decimal]15/92
$weights2027a=[decimal]350/365
$weights2027b=[decimal]15/365
$weights2028a=[decimal]351/366
$weights2028b=[decimal]15/366
$weights2029a=[decimal]350/365
$data=Import-Csv (Join-Path $PSScriptRoot '03-refute-final-schedule.csv')
$values=Import-Csv (Join-Path $PSScriptRoot '03-refute-final-values.csv')
$comparison=[System.Collections.Generic.List[object]]::new()
$gaps=[System.Collections.Generic.List[object]]::new()
foreach ($period in 1..2) {
    $outside = @{}
    foreach ($item in @('Sales','EBIT','EBT','NI')) {
        if ($period -eq 1) {
            $outside[$item]=($consensus[2026][$item]-$nineMonths2026[$item])*$weights2026+$consensus[2027][$item]*$weights2027a
        } else {
            $outside[$item]=$consensus[2027][$item]*$weights2027b+$consensus[2028][$item]*$weights2028a
        }
    }
    $rows=@($data | Where-Object P -eq $period)
    $likely=$rows | Where-Object ID -eq 'A'
    $weightedRev=[decimal]0
    $weightedNi=[decimal]0
    $weightedG=[decimal]0
    foreach ($outcome in $values) {
        if ($outcome.ID -eq 'G') { continue }
        $line=$rows | Where-Object ID -eq $outcome.ID
        $weightedRev += [decimal]$outcome.Prob*[decimal]$line.Revenue
        $weightedNi += [decimal]$outcome.Prob*[decimal]$line.NormalizedNI
        $weightedG += [decimal]$outcome.Prob*[decimal]$line.Grant
    }
    $comparison.Add([pscustomobject]@{
        Period=$period; Series='Consensus reported'; Revenue=$outside.Sales
        NI=$outside.NI; EPS=$outside.NI/$diluted; GaapProxy=$outside.Sales
    })
    $comparison.Add([pscustomobject]@{
        Period=$period; Series='Model probability-weighted, conditional on operations'; Revenue=$weightedRev/$going
        NI=$weightedNi/$going; EPS=$weightedNi/$going/$diluted; GaapProxy=$weightedG/$going
    })
    $comparison.Add([pscustomobject]@{
        Period=$period; Series='Model A'; Revenue=[decimal]$likely.Revenue
        NI=[decimal]$likely.NormalizedNI; EPS=[decimal]$likely.NormalizedNI/$diluted; GaapProxy=[decimal]$likely.Grant
    })
    $delta=$outside.NI-[decimal]$likely.NormalizedNI
    $nonOperating=$outside.EBT-$outside.EBIT
    $basis=$nonOperating+[decimal]$likely.Interest
    $operatingRemainder=$delta-$basis
    $gaps.Add([pscustomobject]@{
        Period=$period; Gap=$delta; NonOperatingOutside=$nonOperating; ModelNonOperating=-[decimal]$likely.Interest
        ImpliedBasis=$basis; UnallocatedOperatingRemainder=$operatingRemainder
        OutcomeNetMargin=[decimal]$likely.NormalizedNI/[decimal]$likely.Revenue
        ModelHemeProRata=[decimal]$likely.Heme; EconomicScale='NC without consensus affiliate sales'
    })
}
$comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
$comparison | ForEach-Object {
    '{0}|{1}|{2:F4}|{3:F4}|{4:F4}|{5:F4}' -f $_.Period,$_.Series,$_.Revenue,$_.NI,$_.EPS,$_.GaapProxy
}
$gaps | ForEach-Object {
    '{0}|{1:F4}|{2:F4}|{3:F4}|{4:F4}|{5:F4}|{6:P3}|{7:F4}' -f $_.Period,$_.Gap,$_.NonOperatingOutside,$_.ModelNonOperating,$_.ImpliedBasis,$_.UnallocatedOperatingRemainder,$_.OutcomeNetMargin,$_.ModelHemeProRata
}
$y2 = $data | Where-Object { $_.ID -eq 'A' -and $_.P -eq 2 }
$y3 = $data | Where-Object { $_.ID -eq 'A' -and $_.P -eq 3 }
$fy26 = $vertexNineMonths26+$q4Projection
$fy28 = (([decimal]$y2.Heme/$vertexShare)-$weights2027b*$fy27Projection)/$weights2028a
$fy29 = (([decimal]$y3.Heme/$vertexShare)-$weights2028b*$fy28)/$weights2029a
$grossCumulative=$vertexSalesActual24+$vertexSalesActual25+$fy26+$fy27Projection+$fy28+$fy29
"Case A 2024-29 global sales calendar approximation (gross): $grossCumulative; FY26 $fy26; FY28 $fy28; FY29 $fy29"
# Render and parse the exact three fields the runner accepts, rounding values before weighting.
$culture=[System.Globalization.CultureInfo]::InvariantCulture
$objects=foreach ($outcome in $values) {
    $n=[decimal]::Round([decimal]$outcome.Price,2,[MidpointRounding]::AwayFromZero)
    $p=[decimal]$outcome.Prob
    '  {"name": '+($outcome.Name | ConvertTo-Json -Compress)+', "probability": '+$p.ToString($culture)+', "fair_value": '+$n.ToString('0.00',$culture)+'}'
}
$json="["+ [Environment]::NewLine+($objects -join (','+[Environment]::NewLine))+[Environment]::NewLine+"]"
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne 8) { throw 'Expected eight outcomes.' }
[decimal]$probabilitySum=0
[decimal]$printedValue=0
foreach ($row in $parsed) {
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Unexpected JSON fields.' }
    $p=[decimal]$row.probability
    if ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) { throw "Invalid probability $p" }
    if ($p % [decimal]0.01 -ne 0) { throw "Invalid probability precision $p" }
    $probabilitySum+=$p
    $printedValue+=$p*[decimal]$row.fair_value
}
if ([math]::Abs($probabilitySum-1) -gt [decimal]0.000000001) { throw 'Probabilities fail validation.' }
"JSON weighted exact $printedValue, cents $([decimal]::Round($printedValue,2,[MidpointRounding]::AwayFromZero))"
$json
