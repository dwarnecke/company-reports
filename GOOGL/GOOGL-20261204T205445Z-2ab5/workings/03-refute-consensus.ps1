$ErrorActionPreference = 'Stop'

# MarketScreener, Alphabet Class A, Projected Income Statement, annual and quarterly, accessed 2026-12-04.
# Revenue, EBIT, net income in USD billions.
$annual = @{
    2027 = [decimal[]]@(636.424,218.808,186.585)
    2028 = [decimal[]]@(785.366,272.610,228.217)
}
$quarter = @{
    '2026Q4' = [decimal[]]@(142.293,46.526,39.234)
    '2027Q4' = [decimal[]]@(179.453,61.290,51.510)
    '2028Q1' = [decimal[]]@(172.711,63.441,54.289)
    '2028Q2' = [decimal[]]@(186.758,67.184,57.840)
    '2028Q3' = [decimal[]]@(197.622,70.990,60.558)
}
$shares = [decimal]12.455
$stub = [decimal]27/92
$outcomes = Import-Csv (Join-Path $PSScriptRoot '03-refute-outcome-table.csv')
$forecast = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')

function Sum($values) {
    [decimal] $sum = 0
    foreach ($value in $values) { $sum += $value }
    $sum
}

$quarter['2028Q4'] = for ($i=0; $i -lt 3; $i++) {
    $annual[2028][$i]-$quarter['2028Q1'][$i]-$quarter['2028Q2'][$i]-$quarter['2028Q3'][$i]
}
$probabilityTotal = Sum @($outcomes | ForEach-Object { [decimal]$_.P })
if ([Math]::Abs($probabilityTotal-1) -gt [decimal]0.000000001) { throw 'Probability total failed.' }
foreach ($outcome in $outcomes) {
    $p = [decimal]$outcome.P
    if (-not $outcome.Id -or -not $outcome.Name -or $outcome.Value -eq '') { throw 'Incomplete outcome.' }
    if ($p -ge [decimal]0.10 -and ($p % [decimal]0.05 -ne 0)) { throw 'Invalid probability increment.' }
    if ($p -lt [decimal]0.10 -and ($p % [decimal]0.01 -ne 0)) { throw 'Invalid tail probability increment.' }
}
$json = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Raw | ConvertFrom-Json
if ($json.Count -ne $outcomes.Count) { throw 'JSON count differs from table.' }
for ($i=0; $i -lt $json.Count; $i++) {
    if (($json[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON keys differ.' }
    if ($json[$i].name -ne $outcomes[$i].Name -or [decimal]$json[$i].probability -ne [decimal]$outcomes[$i].P -or [decimal]$json[$i].fair_value -ne [decimal]$outcomes[$i].Value) { throw 'JSON outcome differs from table.' }
}
$tableTotal = Sum @($outcomes | ForEach-Object { [decimal]$_.P*[decimal]$_.Value })
"Sum of displayed values weighted to full precision = $tableTotal"

$goingConcern = $outcomes | Where-Object Id -NE F
$goingConcernWeight = Sum @($goingConcern | ForEach-Object { [decimal]$_.P })
$probability = @{}
foreach ($outcome in $goingConcern) { $probability[$outcome.Id] = [decimal]$outcome.P }
$bridge = for ($period=1; $period -le 2; $period++) {
    $year = 2026+$period
    $vendor = for ($i=0; $i -lt 3; $i++) {
        $annual[$year][$i]+$stub*($quarter[([string]($year-1)+'Q4')][$i]-$quarter[([string]$year+'Q4')][$i])
    }
    $model = $forecast | Where-Object P -EQ $period
    $caseA = $model | Where-Object ID -EQ A
    $weightedSales = Sum @($model | ForEach-Object { $probability[$_.ID]*[decimal]$_.Revenue })
    $weightedIncome = Sum @($model | ForEach-Object { $probability[$_.ID]*[decimal]$_.NetIncome })
    $incomeGap = $vendor[2]-[decimal]$caseA.NetIncome
    $scale = ($vendor[0]-[decimal]$caseA.Revenue)*([decimal]$caseA.NetIncome/[decimal]$caseA.Revenue)
    [pscustomobject]@{
        Period=$period; VendorRevenue=$vendor[0]; VendorEBIT=$vendor[1]; VendorOperatingMargin=$vendor[1]/$vendor[0]
        VendorIncome=$vendor[2]; VendorEPS=$vendor[2]/$shares
        WeightedRevenue=$weightedSales/$goingConcernWeight; WeightedIncome=$weightedIncome/$goingConcernWeight
        WeightedEPS=$weightedIncome/$goingConcernWeight/$shares
        ModelRevenue=[decimal]$caseA.Revenue; ModelOperatingMargin=[decimal]$caseA.Margin
        ModelIncome=[decimal]$caseA.NetIncome; ModelEPS=[decimal]$caseA.NetIncome/$shares
        NetIncomeGap=$incomeGap; Scale=$scale; BasisPlusMargin=$incomeGap-$scale
    }
}
$bridge | Format-List
$bridge | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation

