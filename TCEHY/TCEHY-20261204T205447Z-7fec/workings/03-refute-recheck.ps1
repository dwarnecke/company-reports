param(
    # MarketScreener, Tencent income statement, December fiscal years 2026-28.
    [decimal[]]$RevenueRmbBn = @('817.949','889.311','971.975'),
    [decimal[]]$NetIncomeRmbBn = @('226.109','222.176','242.347'),
    [decimal[]]$Quarter4RevenueRmbBn = @('209.081','232.698'),
    [decimal[]]$Quarter4NetRmbBn
)

$ErrorActionPreference = 'Stop'
$original = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$oldSchedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$audit = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$data = Import-PowerShellDataFile -LiteralPath (Join-Path $PSScriptRoot '02-model-inputs.psd1')
$shares = [decimal]$data.Shares
$fx = [decimal]$data.Fx
$invariant = [System.Globalization.CultureInfo]::InvariantCulture
$maxDifference = [decimal]0
$floor = [decimal]0
$probability = [decimal]0
$publishedWeighted = [decimal]0
$rawWeighted = [decimal]0

function Read-Decimal($Value) { return [decimal]::Parse([string]$Value, $invariant) }
function Print-Cents([decimal]$Value) { return $Value.ToString('F2',$invariant) }

$valueLines = @(for ($i=0; $i -lt $audit.Count; $i++) {
    $row = $audit[$i]
    $previous = $original[$i]
    if ($row.ID -ne $previous.ID -or $row.Name -cne $previous.Name) { throw 'Outcome ID or name mismatch' }
    $p = Read-Decimal $row.Probability
    if ($p -ne (Read-Decimal $previous.Probability)) { throw 'Probability changed' }
    if ($p -ge [decimal]'.10' -and ($p % [decimal]'.05') -ne 0) { throw 'Probability step is invalid' }
    if (($p % [decimal]'.01') -ne 0) { throw 'Probability is too precise' }
    $probability += $p
    $before = Read-Decimal $previous.Value
    $after = Read-Decimal $row.Final
    if ([math]::Abs($before-(Read-Decimal $row.Recomputed)) -gt [decimal]'.00000001') { throw "Original valuation did not reproduce for $($row.ID)" }
    if ($after -lt $floor) { throw 'Negative common-equity value' }
    $rawWeighted += $p*$after
    $publishedWeighted += $p*[decimal]::Round($after,2)
    [pscustomobject]@{
        ID=$row.ID; Name=$row.Name; Probability=$p; Before=(Print-Cents $before); AfterOpening=(Print-Cents (Read-Decimal $row.AfterOpening)); AfterCapex=(Print-Cents (Read-Decimal $row.AfterCapex)); After=(Print-Cents $after)
        PVBridge=$(if($row.PVBridge){Print-Cents (Read-Decimal $row.PVBridge)}else{'0.00'})
        Minus100=(Print-Cents (Read-Decimal $row.Minus100)); Plus100=(Print-Cents (Read-Decimal $row.Plus100))
        NoBorrow=(Print-Cents (Read-Decimal $row.NoBorrow)); Freeze=(Print-Cents (Read-Decimal $row.Freeze))
    }
})

if ([math]::Abs($probability-1) -gt [decimal]'.000000001') { throw 'Final probabilities do not sum to one' }
if ([decimal]::Round($publishedWeighted,2) -ne [decimal]::Round($rawWeighted,2)) { throw 'The printed values do not reproduce the weighted value' }

$fields = 'Revenue','EBIT','Margin','DA','WCInvestment','Other'
if ($oldSchedule.Count -ne $schedule.Count) { throw 'Forecast row count changed' }
for ($i=0; $i -lt $schedule.Count; $i++) {
    $year = $schedule[$i]
    $oldYear = $oldSchedule[$i]
    if ($year.ID -ne $oldYear.ID -or $year.Period -ne $oldYear.Period) { throw 'Forecast row key changed' }
    foreach ($field in $fields) {
        $difference = [math]::Abs((Read-Decimal $year.$field)-(Read-Decimal $oldYear.$field))
        $maxDifference = [math]::Max($maxDifference,$difference)
    }
    if ($year.Period -ne '1') {
        $maxDifference = [math]::Max($maxDifference,[math]::Abs((Read-Decimal $year.Capex)-(Read-Decimal $oldYear.Capex)))
        $maxDifference = [math]::Max($maxDifference,[math]::Abs((Read-Decimal $year.Borrow)-(Read-Decimal $oldYear.Borrow)))
    }
    $delta = (Read-Decimal $year.FixedAndOther)+(Read-Decimal $year.NetWC)-(Read-Decimal $year.EndDebt)-(Read-Decimal $year.OpEquity)
    if ([math]::Abs($delta) -gt [decimal]'.00000001') { throw 'A closing balance sheet failed' }
}
if ($maxDifference -gt [decimal]'.00000001') { throw "An input outside the corrections changed: $maxDifference" }

$jsonItems = @(foreach ($v in $valueLines) {
    $name = ConvertTo-Json -InputObject $v.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,$v.Probability.ToString('F2',$invariant),$v.After
})
$json = "[`n"+($jsonItems -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $valueLines.Count) { throw 'JSON array length is wrong' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $x = $parsed[$i]
    $expected = $valueLines[$i]
    if (($x.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $x.name -cne $expected.Name -or [decimal]$x.probability -ne $expected.Probability -or [decimal]$x.fair_value -ne (Read-Decimal $expected.After)) { throw 'JSON row does not match the outcome table' }
}
$json | Set-Content -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')
$valueLines | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-published.csv')
$steps = @(@{Finding='F1'; Before='Before'; After='AfterOpening'},@{Finding='F2'; Before='AfterOpening'; After='AfterCapex'},@{Finding='F3'; Before='AfterCapex'; After='After'})
$changeLog = @(foreach ($step in $steps) {
    foreach ($v in $valueLines) {
        $before = $v.($step.Before)
        $after = $v.($step.After)
        if ($before -eq $after) { continue }
        [pscustomobject]@{Finding=$step.Finding; ID=$v.ID; ProbabilityBefore=$v.Probability; ProbabilityAfter=$v.Probability; ValueBefore=$before; ValueAfter=$after}
    }
})
foreach ($v in $valueLines) {
    $edits = @($changeLog | Where-Object ID -eq $v.ID)
    if ($v.Before -ne $v.After -and ($edits.Count -eq 0 -or $edits[0].ValueBefore -ne $v.Before -or $edits[-1].ValueAfter -ne $v.After)) { throw 'Change log does not reconcile to the output' }
}
$changeLog | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv')
$valueLines | Format-Table -AutoSize
'Weighted from printed values: {0}; published: {1}; max schedule difference: {2}' -f $publishedWeighted,(Print-Cents $rawWeighted),$maxDifference

$historyFY25 = @{Revenue=[decimal]'751.766'; NetCommon=[decimal]'224.842'; EBIT=[decimal]'241.562'}
$history9M26 = @{Revenue=[decimal]'608.579'; NetCommon=[decimal]'177.727'; EBIT=[decimal]'193.798'}
$history9M25 = @{Revenue=[decimal]'557.395'; NetCommon=[decimal]'166.582'; EBIT=[decimal]'181.224'}
'TTM baseline in USD bn: revenue {0:F4}, EBIT {1:F4}, net common {2:F4}' -f (($historyFY25.Revenue+$history9M26.Revenue-$history9M25.Revenue)/$fx),(($historyFY25.EBIT+$history9M26.EBIT-$history9M25.EBIT)/$fx),(($historyFY25.NetCommon+$history9M26.NetCommon-$history9M25.NetCommon)/$fx)
'Filed 9M26 pre-tax nonoperating lines, USD bn: investment gains {0:F3}, interest income {1:F3}, associates {2:F3}' -f ([decimal]'23.169'/$fx),([decimal]'12.219'/$fx),([decimal]'-1.891'/$fx)

$summaries = @(for ($period=1; $period -le 2; $period++) {
    $group = @($schedule | Where-Object Period -eq $period)
    $a = $group | Where-Object ID -eq 'A'
    $rev = [decimal]0
    $ni = [decimal]0
    foreach ($year in $group) {
        $rev += (Read-Decimal $year.Revenue)*[decimal]$data.Distributions[$year.ID]
        $ni += (Read-Decimal $year.NetCommon)*[decimal]$data.Distributions[$year.ID]
    }
    [pscustomobject]@{Period=$period; ARev=(Read-Decimal $a.Revenue); ANet=(Read-Decimal $a.NetCommon); AEPS=(Read-Decimal $a.NetCommon)/$shares; WeightedRev=$rev; WeightedNet=$ni; WeightedEPS=$ni/$shares}
})
$summaries | Format-Table -AutoSize

if ($RevenueRmbBn.Count -eq 3 -and $NetIncomeRmbBn.Count -eq 3) {
    $qWeight = [decimal]27/92
    $qRevenue = $Quarter4RevenueRmbBn
    $qNet = $Quarter4NetRmbBn
    if ($qRevenue.Count -eq 2) { $qRevenue = @($qRevenue[0],$qRevenue[1],($qRevenue[1]/$RevenueRmbBn[1]*$RevenueRmbBn[2])) }
    if ($qRevenue.Count -ne 3) { throw 'Need two or three Q4 sales forecasts' }
    if ($qNet.Count -ne 3) {
        $q426 = $NetIncomeRmbBn[0]-$history9M26.NetCommon
        $qShare = $q426/$NetIncomeRmbBn[0]
        $qNet = @($q426,($NetIncomeRmbBn[1]*$qShare),($NetIncomeRmbBn[2]*$qShare))
    }
    $consensus = @(for ($i=0; $i -lt 2; $i++) {
        $revenue = ($RevenueRmbBn[$i+1] + $qWeight*($qRevenue[$i]-$qRevenue[$i+1]))/$fx
        $income = ($NetIncomeRmbBn[$i+1] + $qWeight*($qNet[$i]-$qNet[$i+1]))/$fx
        $model = $summaries[$i]
        $gap = $income-$model.ANet
        $scale = ($revenue-$model.ARev)*$model.ANet/$model.ARev
        [pscustomobject]@{Period=$i+1; Revenue=$revenue; NetIncome=$income; EPS=$income/$shares; Gap=$gap; Scale=$scale; Unallocated=$gap-$scale}
    })
    $consensus | Export-Csv -NoTypeInformation -Encoding utf8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
    $consensus | Format-Table -AutoSize
}
$json


