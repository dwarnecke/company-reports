$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement, retrieved 2026-12-04. USD million.
$quarters = @{
    '2026Q4' = @{ Revenue=1025d; Income=372.6d; EBIT=361.1d; EBT=385.1d }
    '2027Q1' = @{ Revenue=869.3d; Income=259.8d; EBIT=249.9d; EBT=279.9d }
    '2027Q2' = @{ Revenue=1009d; Income=314.8d; EBIT=314.4d; EBT=341.8d }
    '2027Q3' = @{ Revenue=1117d; Income=366.5d; EBIT=366d; EBT=399d }
    '2027Q4' = @{ Revenue=1303d; Income=488.1d; EBIT=499.7d; EBT=532.8d }
    '2028Q1' = @{ Revenue=1217d; Income=399.3d; EBT=409.5d }
    '2028Q2' = @{ Revenue=1253d; Income=427.4d; EBT=545.7d }
    '2028Q3' = @{ Revenue=1374d; Income=513.3d; EBT=526.5d }
}
$annual2028 = @{ Revenue=5375d; Income=1783d; EBIT=1888d; EBT=2066d }
$shares = 206.3d
$tail = 27d / 92d
$head = 65d / 92d
$reportedHeadline = 117.31d
$names = @{
    A='Direct Habit'; B='Local Networks'; C='Community Erosion'; D='Paid Syndication'; E='Financial Failure'
}
$quarter4 = @{}
foreach ($key in 'Revenue','Income','EBT') {
    $quarter4[$key] = $annual2028[$key] - $quarters.'2028Q1'[$key] - $quarters.'2028Q2'[$key] - $quarters.'2028Q3'[$key]
}
$quarters['2028Q4'] = $quarter4

function Rebase([int]$year, [string]$measure) {
    $prior = $quarters["$($year-1)Q4"]
    $q1 = $quarters["$($year)Q1"]
    $q2 = $quarters["$($year)Q2"]
    $q3 = $quarters["$($year)Q3"]
    $q4 = $quarters["$($year)Q4"]
    if ($prior.ContainsKey($measure) -and $q1.ContainsKey($measure) -and $q2.ContainsKey($measure) -and
        $q3.ContainsKey($measure) -and $q4.ContainsKey($measure)) {
        $prior[$measure]*$tail + $q1[$measure] + $q2[$measure] + $q3[$measure] + $q4[$measure]*$head
    }
}

function SumWeighted([string]$stage, [array]$stages, [hashtable]$prob) {
    $total = 0d
    foreach ($row in $stages) {
        $total += $prob[$row.ID] * [math]::Round([decimal]$row.$stage, 2)
    }
    $total
}

$modelValues = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$stages = Import-Csv (Join-Path $PSScriptRoot '03-refute-staged.csv')
$schedule = Import-Csv (Join-Path $PSScriptRoot '03-refute-recomputed.csv')
$prob = @{}
foreach ($row in $modelValues) { $prob[$row.ID] = [decimal]$row.Probability }

$series = [System.Collections.Generic.List[object]]::new()
$gaps = [System.Collections.Generic.List[object]]::new()
foreach ($p in 1,2) {
    $year = 2026 + $p
    $rev = Rebase $year 'Revenue'
    $ni = Rebase $year 'Income'
    $ebt = Rebase $year 'EBT'
    $ebit = Rebase $year 'EBIT'
    $rows = @($schedule | Where-Object { [int]$_.Period -eq $p })
    $a = $rows | Where-Object ID -eq 'A'
    $expectedRevenue = 0d
    $expectedIncome = 0d
    foreach ($row in $rows) {
        $expectedRevenue += [decimal]$row.Revenue * $prob[$row.ID]
        $expectedIncome += [decimal]$row.Income * $prob[$row.ID]
    }
    $series.Add([pscustomobject]@{ Period=$p; Series='Consensus'; Revenue=$rev; Income=$ni; EPS=$ni/$shares })
    $series.Add([pscustomobject]@{ Period=$p; Series='Weighted'; Revenue=$expectedRevenue; Income=$expectedIncome; EPS=$expectedIncome/$shares })
    $series.Add([pscustomobject]@{ Period=$p; Series='Direct Habit'; Revenue=[decimal]$a.Revenue; Income=[decimal]$a.Income; EPS=[decimal]$a.Income/$shares })

    $netGap = $ni - [decimal]$a.Income
    $scale = ($rev - [decimal]$a.Revenue) * [decimal]$a.Income / [decimal]$a.Revenue
    $basis = $margin = $grossNonOp = $basisTaxRate = $null
    if ($null -ne $ebit) {
        $grossNonOp = $ebt - $ebit + [decimal]$a.FacilityFee
        $basisTaxRate = ($ebt-$ni) / $ebt
        $basis = $grossNonOp * (1d-$basisTaxRate)
        $margin = $netGap - $scale - $basis
        if ([math]::Abs($netGap - $scale - $basis - $margin) -gt .000000001d) { throw 'Gap does not sum' }
    }
    $gaps.Add([pscustomobject]@{Period=$p; NetIncomeGap=$netGap; Basis=$basis; Scale=$scale; Margin=$margin
        BasisPlusMargin=$netGap-$scale; GrossNonOperatingDifference=$grossNonOp; OutsideTaxRate=$basisTaxRate
        ConsensusEBIT=$ebit; ConsensusEBT=$ebt })
}
$series | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
$series | Format-Table
$gaps | Format-List

$original = SumWeighted 'Original' $stages $prob
$onlyCash = SumWeighted 'CashOnly' $stages $prob
$fees = SumWeighted 'Fees' $stages $prob
$final = SumWeighted 'Final' $stages $prob
$fineEffect = 0d
foreach ($row in $stages) { $fineEffect += $prob[$row.ID]*([decimal]$row.Final-[decimal]$row.Fees) }
"F1=$($original-$reportedHeadline); F2=$($onlyCash-$original); F3=$($fees-$onlyCash); F4 raw=$fineEffect; original=$original; cash stage=$onlyCash; weighted=$final"
$invariantCulture = [System.Globalization.CultureInfo]::InvariantCulture
$jsonRows = @(
    foreach ($row in $modelValues) {
        $p = ([decimal]$row.Probability).ToString('0.00', $invariantCulture)
        $v = ([decimal]$row.Value).ToString('0.00', $invariantCulture)
        '  {"name": "'+$names[$row.ID]+'", "probability": '+$p+', "fair_value": '+$v+'}'
    }
)
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $modelValues.Count) { throw 'Wrong outcome count in JSON' }
$weightedJson = 0d
$jsonProbability = 0d
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $row = $modelValues[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Wrong JSON keys' }
    if ($item.name -ne $names[$row.ID] -or [decimal]$item.probability -ne [decimal]$row.Probability -or
        [decimal]$item.fair_value -ne [math]::Round([decimal]$row.Value,2)) { throw 'Outcome JSON mismatch' }
    $parsedProbability = [decimal]$item.probability
    $probStep = .05d
    if ($parsedProbability -lt .10d) { $probStep = .01d }
    if (($parsedProbability % $probStep) -ne 0d) { throw 'Probability step mismatch' }
    $jsonProbability += $parsedProbability
    $weightedJson += $parsedProbability * [decimal]$item.fair_value
}
if ([math]::Abs($jsonProbability - 1d) -gt .000000001d -or $weightedJson -ne $final) { throw 'Weighted table recheck failed' }
$json

