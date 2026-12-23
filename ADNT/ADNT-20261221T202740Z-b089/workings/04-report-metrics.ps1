$ErrorActionPreference = 'Stop'

# Inputs in USD millions except published rates, probabilities and per share.
$reviewPath = Join-Path $PSScriptRoot '..\03-refute.md'
$treasuryPar = [decimal]0.0498
$equityPremium = [decimal]0.0462
$marketRateStep = [decimal]0.005
$fiveYearEquityBeta = [decimal]1.66
$fy26ConsolidatedRevenue = [decimal]15168
$dilutedShares = [decimal]79.649306
$bookDebt = [decimal]2352
$operatingInvestedCapital = [decimal]3599
$fy26BuybackOutlay = [decimal]100
$fy26SharesRepurchased = [decimal]4.9
$segments = @(
    @{ Name='Americas'; Description='Complete seats and components for OEM programs in North and South America'; Latest=7369; Prior=6856; Operating=274 },
    @{ Name='EMEA'; Description='Complete seats and components for European and nearby OEM production'; Latest=4742; Prior=4773; Operating=-4 },
    @{ Name='Asia'; Description='Complete seats and components for Chinese and other Asian OEMs through owned plants and partnerships'; Latest=3148; Prior=2983; Operating=288 },
    @{ Name='Unallocated costs and eliminations'; Description='Central finance, management, legal and development costs, plus intersegment sales eliminations'; Latest=-91; Prior=-77; Operating=-90 }
)
$yearTenSalesMillions = [ordered]@{
    'Program Renewal'=19088.6
    'Modular Adoption'=23345.9
    'Captivity Breaks'=14783.5
    'European Exit'=16387.1
    'Tax Shield Lost'=19088.6
    'Partner Cash Block'=19088.6
}
$descriptions = @{
    'Program Renewal'='Ordinary rebids and Asian launches replace expiring programs as Europe adjusts, and surviving lines recover after an industry downturn.'
    'Modular Adoption'='Several automakers adopt modular designs from Adient across vehicle platforms, raising content per vehicle as repeat awards follow the initial launch spending.'
    'Captivity Breaks'='Automakers qualify alternative suppliers or bring production in-house before redesign, and the industry recovery lifts only the seating business Adient retains.'
    'European Exit'='Permanent European factory consolidation prompts Adient to close or sell underused sites and concentrate production in its viable regional clusters.'
    'Creditor Restructuring'='A vehicle and credit downturn depletes cash and collateral, and creditors take control when cost cuts and replacement financing fall short.'
    'Tax Shield Lost'='An ownership change limits usable U.S. tax benefits while renewals and replacement programs keep the seating business on its usual path.'
    'Partner Cash Block'='A partner blocks joint-venture distributions until Adient sells the affected stake, while consolidated seating operations recover from the industry downturn.'
}

$culture = [cultureinfo]::InvariantCulture
function Format-PerShare([decimal]$value) {
    if ([math]::Abs($value) -lt 5) { return ('\$' + $value.ToString('0.00',$culture)) }
    '\$' + ([math]::Round($value,0,[MidpointRounding]::AwayFromZero)).ToString('0',$culture)
}
function Format-Percent([decimal]$proportion) { $proportion.ToString('0.0%',$culture) }

$review = Get-Content -LiteralPath $reviewPath -Encoding utf8 -Raw
$outcomeHeading = [regex]::Match($review,'(?m)^## Outcome table\s*$')
if (!$outcomeHeading.Success) { throw 'The final outcome table is missing.' }
$outcomeSection = $review.Substring($outcomeHeading.Index)
$outcomes = @(
    foreach ($row in [regex]::Matches($outcomeSection,'(?m)^\| ([A-Z]) \| ([^|]+?) \| ([\d.]+) \| \$([\d.]+) \|\s*$')) {
        [pscustomobject]@{ Key=$row.Groups[1].Value; Name=$row.Groups[2].Value; Probability=[decimal]$row.Groups[3].Value; Value=[decimal]$row.Groups[4].Value }
    }
)
if ($outcomes.Count -ne $descriptions.Count) { throw 'Outcome rows and descriptions differ.' }
$weight = [decimal]0
$weighted = [decimal]0
foreach ($row in $outcomes) { $weight += $row.Probability; $weighted += $row.Probability*$row.Value }
if ($weight -ne [decimal]1) { throw 'Probabilities must sum to one.' }

$sensitivityMap = @{}
foreach ($match in [regex]::Matches($review,'(?m)^\| ([A-Z]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|\s*$')) {
    $sensitivityMap[$match.Groups[1].Value] = @(foreach ($index in 2..5) { Format-PerShare ([decimal]$match.Groups[$index].Value) })
}
$marketRaw = $treasuryPar + $fiveYearEquityBeta*$equityPremium
$marketRate = [math]::Round($marketRaw/$marketRateStep,0,[MidpointRounding]::AwayFromZero)*$marketRateStep
$debtShare = $bookDebt/$operatingInvestedCapital

'Weighted fair value {0}; full amount {1}; probability {2}' -f (Format-PerShare $weighted),$weighted,$weight
'Market rate {0}; full amount {1}' -f (Format-Percent $marketRate),$marketRaw
'Debt share {0}; shares in millions {1}' -f (Format-Percent $debtShare),$dilutedShares.ToString('0.0',$culture)
'Estimated FY26 average buyback price {0}' -f (Format-PerShare ($fy26BuybackOutlay/$fy26SharesRepurchased))
foreach ($name in $yearTenSalesMillions.Keys) { '{0}, year-ten sales in billions {1:F2}' -f $name,($yearTenSalesMillions[$name]/1000) }

$outcomeTable = @(
    '| Outcome | Description | Probability | Value |'
    '|---|---|---:|---:|'
    foreach ($row in $outcomes) {
        '| {0} | {1} | {2:0.00} | {3} |' -f $row.Name,$descriptions[$row.Name],$row.Probability,(Format-PerShare $row.Value)
    }
)
$segmentTable = @(
    '| Segment | Description | Revenue share | Revenue growth | Operating income | Operating margin |'
    '|---|---|---:|---:|---:|---:|'
    foreach ($row in $segments) {
        $growth = Format-Percent (([decimal]$row.Latest-$row.Prior)/$row.Prior)
        $margin = '-'
        if ($row.Latest -gt 0) { $margin = Format-Percent ([decimal]$row.Operating/$row.Latest) }
        if ($row.Latest -lt 0) { $growth += ' higher eliminations' }
        $income = ([decimal]$row.Operating).ToString('0.0; (0.0)',$culture)
        '| {0} | {1} | {2} | {3} | {4} | {5} |' -f $row.Name,$row.Description,(Format-Percent ([decimal]$row.Latest/$fy26ConsolidatedRevenue)),$growth,$income.Trim(),$margin
    }
)
$sensitivityTable = @(
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($outcome in $outcomes) {
        if (!$sensitivityMap.ContainsKey($outcome.Key)) { throw "Missing sensitivity for $($outcome.Name)." }
        '| {0} | {1} |' -f $outcome.Name,($sensitivityMap[$outcome.Key] -join ' | ')
    }
)
$tables = [ordered]@{'04-report-01-outcomes.md'=$outcomeTable; '04-report-02-segments.md'=$segmentTable; '04-report-03-sensitivities.md'=$sensitivityTable}
foreach ($tableName in $tables.Keys) {
    $tables[$tableName] | Set-Content -LiteralPath (Join-Path $PSScriptRoot $tableName) -Encoding utf8
    $tables[$tableName]
}

