$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Display-Number($Value,[int]$Digits = 1) {
    return ([decimal]$Value).ToString("F$Digits",[cultureinfo]::InvariantCulture)
}

$valuations = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))
$stages = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-waterfall.csv'))
$scenarios = @{}
$tables = @()
foreach ($caseId in @('A','B','C','E')) {
    $series = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$caseId.csv"))
    $scenarios[$caseId] = $series
    $tables += "### $caseId",'', '| P | GEP | Revenue | Op. % | NI | D&A | Capex | WC investment | Other investment | Borrowing | Owner CF | Assets / op. liabilities / debt / equity |','|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|:--|'
    foreach ($row in $series) {
        $display = @($row.P,(Display-Number $row.GEP 0),(Display-Number $row.Revenue 0),(Display-Number ([decimal]$row.Margin * 100d)))
        foreach ($field in @('NetIncome','DandA','Capex','WC','Other','Borrow','OwnerCF')) { $display += Display-Number $row.$field }
        $balance = foreach ($key in @('Assets','OperatingLiabilities','Debt','Equity')) { Display-Number $row.$key 0 }
        $display += $balance -join ' / '
        $tables += '| ' + ($display -join ' | ') + ' |'
    }
    $tables += ''
}
$tables | Set-Content (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$tables

$priorWeight = $null
foreach ($group in ($stages | Group-Object Stage)) {
    $weighted = 0d
    foreach ($entry in $group.Group) { $weighted += $cases[$entry.ID].Prob * [decimal]$entry.Value }
    $reported = [decimal]::Round($weighted,2)
    $effect = if ($null -eq $priorWeight) { 0d } else { $reported - $priorWeight }
    'Stage {0}: {1:F2}, reported change {2:F2}' -f $group.Name,$reported,$effect
    $priorWeight = $reported
}

$nameOrder = @($cases.Keys)
$probabilitySum = 0d
$weighted = 0d
$jsonRows = foreach ($value in $valuations) {
    $probability = [decimal]$value.Probability
    $price = [decimal]$value.FairValue
    $probabilitySum += $probability
    $weighted += $probability * $price
    if ($probability -ge .10d -and $probability % .05d -ne 0d) { throw "Bad probability step for $($value.ID)" }
    if ($probability -lt .10d -and $probability % .01d -ne 0d) { throw "Bad probability step for $($value.ID)" }
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (ConvertTo-Json -InputObject $value.Name -Compress),(Display-Number $probability 2),(Display-Number $price 2)
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$decoded = ConvertFrom-Json $json
if ($decoded.Count -ne $nameOrder.Count -or [math]::Abs($probabilitySum - 1d) -gt .000000001d) { throw 'Invalid outcome counts or probabilities' }
for ($i=0; $i -lt $nameOrder.Count; $i++) {
    $result = $decoded[$i]
    $value = $valuations[$i]
    if ($value.ID -ne $nameOrder[$i] -or @($result.PSObject.Properties).Count -ne 3 -or $result.name -cne $value.Name -or [decimal]$result.probability -ne [decimal]$value.Probability -or [decimal]$result.fair_value -ne [decimal]$value.FairValue) { throw "JSON mismatch for $($value.ID)" }
}
if ([decimal]::Round($weighted,2) -ne $priorWeight) { throw 'Table and change log do not reconcile' }
$json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcome-preview.json') -Encoding UTF8
'Weighted value recomputed from printed rows: {0:F2}' -f $weighted

foreach ($period in @(1,2)) {
    $weightedRevenue = 0d; $weightedNI = 0d
    foreach ($caseId in @('A','B','C','E')) {
        $entry = $scenarios[$caseId][$period - 1]
        $weightedRevenue += [decimal]$entry.Revenue * $cases[$caseId].Prob
        $weightedNI += [decimal]$entry.NetIncome * $cases[$caseId].Prob
    }
    $a = $scenarios.A[$period - 1]
    'P{0} weighted modeled paths revenue {1:F3}, NI {2:F3}, EPS {3:F4}; A revenue {4:F3}, NI {5:F3}, EPS {6:F4}' -f $period,$weightedRevenue,$weightedNI,($weightedNI / $shares),[decimal]$a.Revenue,[decimal]$a.NetIncome,([decimal]$a.NetIncome / $shares)
}

foreach ($caseId in @('A','B','C','E')) {
    $series = $scenarios[$caseId]
    $start = $series[0]; $mid = $series[4]; $p10 = $series[9]; $end = $series[-1]
    $incMargin = ([decimal]$p10.Operating - [decimal]$mid.Operating) / ([decimal]$p10.Revenue - [decimal]$mid.Revenue)
    $incCapital = [decimal]$p10.Debt + [decimal]$p10.Equity - [decimal]$mid.Debt - [decimal]$mid.Equity
    $incAfterTaxReturn = ([decimal]$p10.Operating - [decimal]$mid.Operating) * .755d / $incCapital
    $ebitda = [decimal]$start.Operating - [decimal]$start.InvestmentIncome + [decimal]$start.DandA + [decimal]$start.SBC
    $lossFunding = 0d
    foreach ($row in $series) { $lossFunding += [math]::Min(0d,[decimal]$row.OwnerCF) }
    'Case {0} P5 {1:F2}, P10 {2:F2}, last growth {3:P2}, last margin {4:P2}, P5-P10 incremental operating margin {5:P2}, capital return cross-check {6:P2}, P1 adj EBITDA {7:F1}, nominal owner shortfalls {8:F1}, end NOL {9:F1}' -f $caseId,[decimal]$mid.Revenue,[decimal]$p10.Revenue,[decimal]$end.Growth,[decimal]$end.Margin,$incMargin,$incAfterTaxReturn,$ebitda,$lossFunding,[decimal]$end.NOLEnd
}
