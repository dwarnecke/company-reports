$ErrorActionPreference = 'Stop'
$folder = $PSScriptRoot
$formatCulture = [Globalization.CultureInfo]::InvariantCulture
[decimal]$asOfShareBillions = 0.12183725
[decimal]$decemberQuarterWeight = 27 / [decimal]92

# MarketScreener Income Statement annual and quarterly grids, retrieved Dec 4, 2026.
# USD billions. Standalone 2027 annual net income is retained as an audit observation.
$q4FY26 = @{Revenue=[decimal]41.395; Income=[decimal](-0.9209)}
$calendar27RevenueQuarters = [decimal[]]@(43.227,43.891,44.093,44.418)
$calendar27IncomeQuarters = [decimal[]]@(1.686,1.227,0.1775,-0.7448)
[decimal]$calendar27PublishedIncome = 1.022
[decimal]$calendar27PublishedRevenue = 174.592
$calendar28 = @{Revenue=[decimal]190.593; Income=[decimal]4.657}
$calendar28FirstThreeRevenue = [decimal[]]@(46.330,47.247,47.338)
$calendar28FirstThreeIncome = [decimal[]]@(2.292,1.810,0.8476)
$checkLaterYearsPrior = @{A=@(175,240);B=@(145,180);C=@(200,295);D=@(120,130)}

function Sum-Decimal([decimal[]]$values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += $value }
    return $sum
}
function Format-Figure([decimal]$value, [int]$places=2) { return $value.ToString("F$places",$formatCulture) }

$forecast = Import-Csv -LiteralPath (Join-Path $folder '03-refute-schedules.csv')
$outcomes = Import-Csv -LiteralPath (Join-Path $folder '03-refute-values.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $folder '03-refute-terminal.csv')
$bridge = Import-Csv -LiteralPath (Join-Path $folder '03-refute-bridge.csv')
$forecast27 = @{Revenue=(Sum-Decimal $calendar27RevenueQuarters); Income=(Sum-Decimal $calendar27IncomeQuarters)}
$q4FY27 = @{Revenue=$calendar27RevenueQuarters[3]; Income=$calendar27IncomeQuarters[3]}
$q4FY28 = @{Revenue=($calendar28.Revenue-(Sum-Decimal $calendar28FirstThreeRevenue)); Income=($calendar28.Income-(Sum-Decimal $calendar28FirstThreeIncome))}
$consensus = @{}
$consensus[1] = @{Revenue=($forecast27.Revenue+($q4FY26.Revenue-$q4FY27.Revenue)*$decemberQuarterWeight);
    Income=($forecast27.Income+($q4FY26.Income-$q4FY27.Income)*$decemberQuarterWeight)}
$consensus[2] = @{Revenue=($calendar28.Revenue+($q4FY27.Revenue-$q4FY28.Revenue)*$decemberQuarterWeight);
    Income=($calendar28.Income+($q4FY27.Income-$q4FY28.Income)*$decemberQuarterWeight)}

foreach ($p in 1..2) {
    [decimal]$revenueWeighted = 0
    [decimal]$incomeWeighted = 0
    [decimal]$covered = 0
    $rows = @($forecast | Where-Object { [int]$_.P -eq $p })
    foreach ($result in $rows) {
        $alpha = [decimal]($outcomes | Where-Object ID -eq $result.ID).Probability
        $covered += $alpha
        $revenueWeighted += $alpha*[decimal]$result.Revenue
        $incomeWeighted += $alpha*[decimal]$result.NetIncome
    }
    $likely = $rows | Where-Object ID -eq 'A'
    [decimal]$revenueLikely = $likely.Revenue
    [decimal]$incomeLikely = $likely.NetIncome
    [decimal]$incomeGap = $consensus[$p].Income-$incomeLikely
    [decimal]$scaleGap = ($consensus[$p].Revenue-$revenueLikely)*$incomeLikely/$revenueLikely
    [decimal]$basisPlusMargin = $incomeGap-$scaleGap
    'P{0} consensus: {1}/{2}/{3}; 98%-weighted: {4}/{5}/{6}; conditional weighted: {7}/{8}/{9}; case A: {10}/{11}/{12}' -f $p,
        (Format-Figure $consensus[$p].Revenue 3),(Format-Figure $consensus[$p].Income 3),(Format-Figure ($consensus[$p].Income/$asOfShareBillions)),
        (Format-Figure $revenueWeighted 3),(Format-Figure $incomeWeighted 3),(Format-Figure ($incomeWeighted/$asOfShareBillions)),
        (Format-Figure ($revenueWeighted/$covered) 3),(Format-Figure ($incomeWeighted/$covered) 3),(Format-Figure ($incomeWeighted/$covered/$asOfShareBillions)),
        (Format-Figure $revenueLikely 3),(Format-Figure $incomeLikely 3),(Format-Figure ($incomeLikely/$asOfShareBillions))
    'P{0} gaps (consensus minus model A): {1} net; {2} scale; {3} unallocated basis plus margin.' -f $p,(Format-Figure $incomeGap 3),(Format-Figure $scaleGap 3),(Format-Figure $basisPlusMargin 3)
}
'Quarterly FY27 net and sales {0}/{1}; published FY27 annual net and sales {2}/{3}; implied FY28 Q4 net and sales {4}/{5}' -f
    $forecast27.Income,$forecast27.Revenue,$calendar27PublishedIncome,$calendar27PublishedRevenue,$q4FY28.Income,$q4FY28.Revenue

foreach ($name in @('A','B','C','D')) {
    $schedule = @($forecast | Where-Object ID -eq $name)
    $five = $schedule[4]
    $ten = $schedule[9]
    $eleven = $terminal | Where-Object ID -eq $name
    [decimal]$salesAdded = [decimal]$ten.Revenue-[decimal]$five.Revenue
    [decimal]$profitAdded = [decimal]$ten.EBIT-[decimal]$five.EBIT
    [decimal]$capitalAdded = [decimal]$ten.Book-[decimal]$five.Book
    if ([Math]::Abs([decimal]$eleven.TerminalInvestment - [decimal]0.035 / [decimal]$eleven.R * [decimal]$eleven.NOPAT) -gt [decimal]0.00000001) { throw 'Terminal reinvestment error.' }
    '{0} P5/P10 anchor deviations {1}/{2}%; incremental EBIT/sales {3}%; incremental IC/sales {4}%; year-11 investment {5}' -f $name,
        (Format-Figure (([decimal]$five.Revenue/$checkLaterYearsPrior[$name][0]-1)*100)),
        (Format-Figure (([decimal]$ten.Revenue/$checkLaterYearsPrior[$name][1]-1)*100)),
        (Format-Figure ($profitAdded/$salesAdded*100)),(Format-Figure ($capitalAdded/$salesAdded*100)),(Format-Figure $eleven.TerminalInvestment 4)
}

for ($period=1; $period -le 10; $period++) {
    $parts = @(foreach ($id in @('A','B','C','D')) {
        $item = $forecast | Where-Object { $_.ID -eq $id -and [int]$_.P -eq $period }
        (Format-Figure $item.Revenue),(Format-Figure $item.NetIncome),(Format-Figure $item.Owner),(Format-Figure $item.Book) -join ' / '
    })
    ('P{0} | ' -f $period) + ($parts -join ' | ')
}

$jsonRows = @(foreach ($item in $outcomes) {
    $name = ConvertTo-Json -InputObject $item.Name -Compress
    '  {"name": ' + $name + ', "probability": ' + (Format-Figure $item.Probability) + ', "fair_value": ' + (Format-Figure $item.Final) + '}'
})
$checkedJson = '[' + [Environment]::NewLine + ($jsonRows -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']'
$roundTrip = ConvertFrom-Json -InputObject $checkedJson
if ($roundTrip.Count -ne 5) { throw 'Wrong number of JSON outcomes.' }
[decimal]$weightedCheck = 0
[decimal]$weightsCheck = 0
for ($k=0; $k -lt $outcomes.Count; $k++) {
    $entry = $roundTrip[$k]
    $item = $outcomes[$k]
    if (($entry.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Wrong JSON columns.' }
    if ($entry.name -ne $item.Name -or [decimal]$entry.probability -ne [decimal]$item.Probability -or [decimal]$entry.fair_value -ne [decimal]$item.Final) { throw 'JSON and value table disagree.' }
    [decimal]$weight = $entry.probability
    if ($weight -ge [decimal]0.10 -and $weight % [decimal]0.05 -ne 0) { throw 'Probability step incorrect.' }
    if ($weight -lt [decimal]0.10 -and $weight % [decimal]0.01 -ne 0) { throw 'Tail probability step incorrect.' }
    $weightedCheck += $weight*[decimal]$entry.fair_value
    $weightsCheck += $weight
}
if ([Math]::Abs($weightsCheck-1) -gt [decimal]0.000000001 -or [Math]::Round($weightedCheck,2) -ne [decimal]$bridge.F3) { throw 'Printed outcomes do not tie.' }
Set-Content -LiteralPath (Join-Path $folder '03-refute-outcomes.json') -Value $checkedJson -Encoding UTF8
'Validated probability {0:F9}, sum using printed numbers {1:F4}, rounded {2:F2}' -f $weightsCheck,$weightedCheck,[Math]::Round($weightedCheck,2)
$checkedJson
