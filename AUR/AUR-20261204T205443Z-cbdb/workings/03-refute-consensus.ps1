param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'
$culture = [System.Globalization.CultureInfo]::InvariantCulture
# MarketScreener projected income statement snapshot retrieved 2026-12-04.
# USD millions, in the order revenue, EBIT, earnings before tax, net income.
$items = @('Revenue','EBIT','EBT','NetIncome')
$observed = @{
    Q426 = @('3.145','-253.8','-254.8','-254.8')
    FY27 = @('146.1','-1037','-1029','-1018')
    Q427 = @('70.6','-276.2','-272.2','-272.2')
    FY28 = @('784.1','-792.4','-773.1','-790.4')
    Q128 = @('100','-232','-217','-217')
    Q228 = @('122','-215','-200','-200')
    Q328 = @('197.9','-170','-155','-155')
}
$cut = [decimal]27 / [decimal]92
[decimal]$shares = '2211.447857'
if ([decimal]10 * [decimal]'.25' -ne [decimal]'2.5') { throw 'Known calculation failed' }
$source = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv'))
$rebased = @(@{},@{})
$reconstructedQuarter = @{}
for ($i=0; $i -lt $items.Count; $i++) {
    $fy27 = [decimal]$observed.FY27[$i]
    $fy28 = [decimal]$observed.FY28[$i]
    $q426 = [decimal]$observed.Q426[$i]
    $q427 = [decimal]$observed.Q427[$i]
    $q428 = $fy28 - [decimal]$observed.Q128[$i] - [decimal]$observed.Q228[$i] - [decimal]$observed.Q328[$i]
    $item = $items[$i]
    $reconstructedQuarter[$item] = $q428
    $rebased[0][$item] = $fy27 + $cut*($q426-$q427)
    $rebased[1][$item] = $fy28 + $cut*($q427-$q428)
}
$modelB = @($source | Where-Object ID -eq 'B')[0]
$expectedRows = @()
$gapRows = @()
foreach ($p in 1,2) {
    $revenueKey = "R$p"
    $netKey = "NI$p"
    $outside = $rebased[$p-1]
    $outNet = $outside.NetIncome
    $outRev = $outside.Revenue
    $bNet = [decimal]$modelB.$netKey
    $bRev = [decimal]$modelB.$revenueKey
    $wRev = [decimal]0
    $wNet = [decimal]0
    $liveWeight = [decimal]0
    foreach ($row in $source) {
        if ($row.ID -ne 'D') {
            $pRow = [decimal]$row.Probability
            $wRev += $pRow*[decimal]$row.$revenueKey
            $wNet += $pRow*[decimal]$row.$netKey
            $liveWeight += $pRow
        }
    }
    $expectedRows += [pscustomobject]@{ Period=$p; Series='Consensus rebased'; Revenue=$outRev; NetIncome=$outNet; EPS=$outNet/$shares }
    $expectedRows += [pscustomobject]@{ Period=$p; Series='B Competitive Licensing'; Revenue=$bRev; NetIncome=$bNet; EPS=$bNet/$shares }
    $expectedRows += [pscustomobject]@{ Period=$p; Series='A-C weighted contribution'; Revenue=$wRev; NetIncome=$wNet; EPS=$wNet/$shares }
    $expectedRows += [pscustomobject]@{ Period=$p; Series='Model conditional on continuation'; Revenue=$wRev/$liveWeight; NetIncome=$wNet/$liveWeight; EPS=$wNet/$liveWeight/$shares }
    # B has zero tax, interest and other non-operating income in these two periods.
    $nonOpDifference = $outside.EBT - $outside.EBIT
    $incomeDifference = $outside.NetIncome - $outside.EBT
    $basis = $nonOpDifference + $incomeDifference
    $scale = ($outRev - $bRev) * ($bNet / $bRev)
    $gap = $outNet - $bNet
    $margin = $gap-$basis-$scale
    if ([Math]::Abs($gap-($basis+$scale+$margin)) -gt [decimal]'.000000001') { throw 'Gap does not reconcile' }
    $gapRows += [pscustomobject]@{ Period=$p; RevenueGap=$outRev-$bRev; NetIncomeGap=$gap; Basis=$basis; BasisEbtLessEbit=$nonOpDifference; BasisNetLessEbt=$incomeDifference; Scale=$scale; Margin=$margin }
}

$labels = @{ A='Integrated Platform'; B='Competitive Licensing'; C='Regional Carrier'; D='Distressed Exit' }
$jsonRows = foreach ($row in $source) {
    $fair = [Math]::Round([decimal]$row.Final,2,[MidpointRounding]::AwayFromZero)
    $prob = [decimal]$row.Probability
    if (($prob % [decimal]'.05') -ne 0) { throw 'Outcome exceeds allowed precision' }
    [pscustomobject][ordered]@{name=$labels[$row.ID]; probability=$prob; fair_value=$fair}
}
$encodedRows = foreach ($row in $jsonRows) {
    $name = ConvertTo-Json -InputObject $row.name -Compress
    $probability = $row.probability.ToString('0.00', $culture)
    $fairValue = $row.fair_value.ToString('0.00', $culture)
    '  {{ "name": {0}, "probability": {1}, "fair_value": {2} }}' -f $name, $probability, $fairValue
}
$json = "[`n" + ($encodedRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
[decimal]$totalP=0
[decimal]$weightedFair=0
if ($parsed.Count -ne 4) { throw 'Incorrect JSON cardinality' }
for ($n=0; $n -lt $parsed.Count; $n++) {
    $item = $parsed[$n]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Incorrect JSON keys' }
    if ($item.name -ne $jsonRows[$n].name -or [decimal]$item.probability -ne $jsonRows[$n].probability -or [decimal]$item.fair_value -ne $jsonRows[$n].fair_value) { throw 'JSON and outcomes differ' }
    $totalP += [decimal]$item.probability
    $weightedFair += [decimal]$item.probability * [decimal]$item.fair_value
}
if ([Math]::Abs($totalP-1) -gt [decimal]'.000000001') { throw 'Incorrect JSON probability sum' }
$expectedRows | Format-List
$gapRows | Format-List
$reconstructedQuarter
"Weighted fair value based on printed shares: $weightedFair"
$json
if ($WriteTables) {
    $expectedRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gapRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
}

