$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Published inputs for the comparison and consensus rebase, USD billions.
$publishedWeighted = [decimal]'139.45'
$shares = 14.592305
$valuationDate = [datetime]'2026-12-21'
$fy27Start = [datetime]'2026-09-26'
$fy27End = [datetime]'2027-09-25'
$fy28End = [datetime]'2028-09-30'
$fy29End = [datetime]'2029-09-29'
$fy27HolidayDays = 91
$fy28HolidayDays = 98
$fy29HolidayDays = 91
$consensusInputs = @(
    [pscustomobject]@{ Metric='Revenue'; FY27=528.663; FY28=571.336; FY29=606.777; Holiday27=156.576; Holiday28=172.559 },
    [pscustomobject]@{ Metric='NetIncome'; FY27=136.287; FY28=150.424; FY29=163.000; Holiday27=42.521; Holiday28=47.132 }
)
$historicalGrossCapital = @((56.950+9.967+10.912+85.750),(73.733+7.979+12.350+78.328),(112.093+1.997+9.906+68.208))
$historicalEBIT = @(133.050,158.063)
$historicalEffectiveTax = @(((20.719+0.486)/132.729),(27.062/159.237))
$filedCashAndSecurities = 36.305+20.417+80.213
$filedFundedDebt = 1.997+9.906+68.208
$outsideNetDebt = 43.8
$outsideShares = 14.63

function Read-WorkingCsv([string]$name) {
    Import-Csv -LiteralPath (Join-Path $PSScriptRoot $name)
}

function Round-Cents([decimal]$value) {
    [math]::Round($value,2,[MidpointRounding]::AwayFromZero)
}

function Sum-Value($rows, [string]$column, [switch]$UsePrinted) {
    $total = [decimal]0
    foreach ($row in $rows) {
        $amount = [decimal]$row.$column
        if ($UsePrinted) { $amount = Round-Cents $amount }
        $total += [decimal]$row.Probability*$amount
    }
    $total
}

$published = @(Read-WorkingCsv '02-model-values.csv')
$original = @(Read-WorkingCsv '03-refute-original-values.csv')
$settlement = @(Read-WorkingCsv '03-refute-settlement-values.csv')
$corrected = @(Read-WorkingCsv '03-refute-corrected-values.csv')
$revisedSchedules = @(Read-WorkingCsv '03-refute-corrected-schedules.csv')
$expectedWeights = @{}
foreach ($row in $published) { $expectedWeights[$row.ID] = [decimal]$row.Probability }
$expectedIDs = $published.ID -join ','
$sensitivityMap = @{ Minus='Minus100'; Plus='Plus100'; Flat='FlatDebt'; Peak='Peak' }
foreach ($stage in @($original,$settlement,$corrected)) {
    if (($stage.ID -join ',') -ne $expectedIDs) { throw 'Outcome IDs do not match the published order.' }
    foreach ($row in $stage) {
        if ([decimal]$row.Probability -ne $expectedWeights[$row.ID]) { throw "Unexpected probability change for $($row.ID)." }
    }
}

$workingRows = foreach ($row in $published) {
    $match = $original | Where-Object ID -eq $row.ID
    $diff = [decimal]$match.Value - [decimal]$row.Value
    if ([math]::Abs($diff) -gt .00000001) { throw "Independent rebuild differs in $($row.ID)." }
    if ($row.ID -ne 'F') {
        foreach ($key in $sensitivityMap.Keys) {
            if ([math]::Abs([decimal]$match.$key - [decimal]$row.($sensitivityMap[$key])) -gt .00000001) {
                throw "Independent sensitivity differs for $($row.ID), $key."
            }
        }
    }
    '| {0} | {1:F2} | {2:F2} |' -f $row.ID,[decimal]$row.Value,[decimal]$match.Value
}

$q27Elapsed = ($valuationDate-$fy27Start).TotalDays/$fy27HolidayDays
$q28Elapsed = ($valuationDate.AddYears(1)-$fy27End).TotalDays/$fy28HolidayDays
$q29Elapsed = ($valuationDate.AddYears(2)-$fy28End).TotalDays/$fy29HolidayDays
$fy28Days = ($fy28End-$fy27End).TotalDays
$fy29Days = ($fy29End-$fy28End).TotalDays
$rebased = @{}
foreach ($inputRow in $consensusInputs) {
    $dailyGrowth = ($inputRow.FY29/$fy29Days)/($inputRow.FY28/$fy28Days)
    $holiday29 = $inputRow.Holiday28*$fy29HolidayDays/$fy28HolidayDays*$dailyGrowth
    $rebased[$inputRow.Metric] = @(
        ($inputRow.FY27-$q27Elapsed*$inputRow.Holiday27+$q28Elapsed*$inputRow.Holiday28),
        ($inputRow.FY28-$q28Elapsed*$inputRow.Holiday28+$q29Elapsed*$holiday29)
    )
    '{0} FY29 holiday proxy {1:F6}' -f $inputRow.Metric,$holiday29
}

$consensusRows = foreach ($period in 1..2) {
    $data = @($revisedSchedules | Where-Object Year -eq $period)
    $base = $data | Where-Object ID -eq 'A'
    $weightedSales = 0.0
    $weightedIncome = 0.0
    foreach ($row in $data) {
        $weightedSales += [double]$row.Sales*[double]$expectedWeights[$row.ID]
        $weightedIncome += [double]$row.NetIncome*[double]$expectedWeights[$row.ID]
    }
    '| P{0} | Consensus, rebased | {1:F2} | {2:F2} | {3:F2} |' -f $period,$rebased.Revenue[$period-1],$rebased.NetIncome[$period-1],($rebased.NetIncome[$period-1]/$shares)
    '| P{0} | Weighted model | {1:F2} | {2:F2} | {3:F2} |' -f $period,$weightedSales,$weightedIncome,($weightedIncome/$shares)
    '| P{0} | A, Replacement Normalizes | {1:F2} | {2:F2} | {3:F2} |' -f $period,[double]$base.Sales,[double]$base.NetIncome,([double]$base.NetIncome/$shares)
}

$idsWithOperatingSchedules = @($corrected | Where-Object { $_.ID -ne 'F' } | Select-Object -ExpandProperty ID)
$scheduleRows = foreach ($period in 1..10) {
    $entries = foreach ($id in $idsWithOperatingSchedules) {
        $row = $revisedSchedules | Where-Object { $_.ID -eq $id -and [int]$_.Year -eq $period }
        '{0:F3}' -f [double]$row.CashFlow
    }
    '| P{0} | {1} |' -f $period,($entries -join ' | ')
}
$pvRows = foreach ($row in $corrected | Where-Object { $_.ID -ne 'F' }) {
    $lastYear = $revisedSchedules | Where-Object { $_.ID -eq $row.ID -and $_.Year -eq '10' }
    '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F2}% |' -f $row.ID,[double]$row.P5,[double]$row.P10,[double]$row.P10Debt,[double]$row.ExplicitPV,[double]$row.TerminalPV,(100*[double]$lastYear.Margin)
}
$rightsRows = foreach ($period in 1..10) {
    $row = $revisedSchedules | Where-Object { $_.ID -eq 'A' -and [int]$_.Year -eq $period }
    '{0:F3}' -f [double]$row.FiledRightsDep
}

$originalPrinted = Sum-Value $original 'Value' -UsePrinted
$postSettlementPrinted = Sum-Value $settlement 'Value' -UsePrinted
$correctedPrinted = Sum-Value $corrected 'Value' -UsePrinted
$stageRows = @(
    ('| F1 | Weighted | - | {0:F2} -> {1:F2} |' -f $publishedWeighted,(Round-Cents $originalPrinted))
)
foreach ($finding in @('F2','F11')) {
    $from = if ($finding -eq 'F2') { $original } else { $settlement }
    $to = if ($finding -eq 'F2') { $settlement } else { $corrected }
    foreach ($row in $to) {
        $before = $from | Where-Object ID -eq $row.ID
        if ([decimal]$before.Value -ne [decimal]$row.Value) {
            $stageRows += '| {0} | {1} | {2:F2} -> {2:F2} | {3:F2} -> {4:F2} |' -f $finding,$row.ID,[decimal]$row.Probability,[decimal]$before.Value,[decimal]$row.Value
        }
    }
}

$sensitivities = foreach ($row in $corrected) {
    '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $row.ID,[decimal]$row.Minus,[decimal]$row.Plus,[decimal]$row.Flat,[decimal]$row.Peak
}
$jsonRows = foreach ($row in $corrected) {
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $name,[decimal]$row.Probability,(Round-Cents ([decimal]$row.Value))
}
$json = "[`n"+($jsonRows -join ",`n")+"`n]"
$parsed = $json | ConvertFrom-Json
$probabilitySum = [decimal]0
$jsonWeighted = [decimal]0
for ($index=0; $index -lt $parsed.Count; $index++) {
    $row = $parsed[$index]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -ne $corrected[$index].Name) {
        throw 'Unexpected outcome JSON fields or ordering.'
    }
    $probabilitySum += [decimal]$row.probability
    $jsonWeighted += [decimal]$row.probability*[decimal]$row.fair_value
}
if ($probabilitySum -ne 1 -or $jsonWeighted -ne $correctedPrinted) { throw 'Published weights and values do not reconcile.' }

$tableText = @(
    '## Workings','', '| Outcome | Modeled value | Recomputed before corrections |','|---|---:|---:|'
) + $workingRows + @(
    '', '## Consensus','', '| Period | Series | Revenue | Net income | EPS |', '|---|---|---:|---:|---:|'
) + $consensusRows + @(
    '', '## Corrected owner cash flows','', '| Period | A | B | C | D | E | G |', '|---|---:|---:|---:|---:|---:|---:|'
) + $scheduleRows + @(
    '', '| ID | P5 sales | P10 sales | P10 closing debt | Explicit PV | Terminal PV | P10 operating margin |', '|---|---:|---:|---:|---:|---:|---:|'
) + $pvRows + @(
    '', ('Existing-rights amortization by period ' + ($rightsRows -join ' / ')),
    '', '## Sensitivities','', '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |', '|---|---:|---:|---:|---:|'
) + $sensitivities + @(
    '', ('**Weighted fair value ${0:F2}.**' -f (Round-Cents $jsonWeighted)),
    '', '## Change log','', '| Finding | ID | Probability before -> after | Value before -> after |', '|---|---|---|---:|'
) + $stageRows + @('', '## Outcome table','', '```json',$json,'```')
$tableText | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
$tableText
'Printed weighted stages before corrections, after settlement, final: {0:F4} / {1:F4} / {2:F4}.' -f $originalPrinted,$postSettlementPrinted,$correctedPrinted
'Raw weighted stages before corrections, after settlement, final: {0:F8} / {1:F8} / {2:F8}.' -f (Sum-Value $original 'Value'),(Sum-Value $settlement 'Value'),(Sum-Value $corrected 'Value')
'Weighted refinance-only value, using printed outcomes: {0:F2}.' -f (Round-Cents (Sum-Value $corrected 'Flat' -UsePrinted))
'JSON probability total {0:F2}.' -f $probabilitySum
for ($index=0; $index -lt $historicalEBIT.Count; $index++) {
    $baseCapital = ($historicalGrossCapital[$index]+$historicalGrossCapital[$index+1])/2
    $historicalReturn = $historicalEBIT[$index]*(1-$historicalEffectiveTax[$index])/$baseCapital
    'FY{0} after-tax EBIT on average debt plus equity, cash included: {1:P2}.' -f (2025+$index),$historicalReturn
}
'Corrected weighted terminal interest diagnostic effect: {0:F2}.' -f (Sum-Value $corrected 'InterestDiagnostic')
'Outside net-debt bridge difference per outside share: {0:F2}.' -f (($outsideNetDebt+$filedCashAndSecurities-$filedFundedDebt)/$outsideShares)
