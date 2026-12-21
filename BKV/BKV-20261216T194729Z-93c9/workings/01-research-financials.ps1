$ErrorActionPreference = 'Stop'

# BKV 2025 Form 10-K/A consolidated statements and Q3 2026 Form 10-Q.
# USD thousands. Quarterly inputs are the nine months ended September 30.
$filingRows = @(
    @('Revenue and other operating income', 1530589, 1037781, 1303241, 1376752, 1090701),
    @('Derivative gains', 379869, 207460, 290724, 281232, 257378),
    @('Operating income', 303710, -64238, 241148, 274919, 200395),
    @('Net income', 188316, -133380, 132023, 167560, 120595),
    @('Net income attributable to BKV', 179156, -138651, 123556, 149311, 109292),
    @('DD&A and accretion, operating line', 195737, 255500, 255122, 160559, 144605),
    @('Equity-based compensation', 12845, 16316, 25756, 15124, 9080),
    @('Cash capex', 305119, 105361, 201513, 274855, 209599),
    @('Cash asset acquisition', 272096, 0, 480261, 140909, 220283),
    @('Cash business combination', 0, 0, 0, 200430, 0),
    @('Operating cash flow', 280374, 115410, 260268, 346211, 214803),
    @('Interest expense, total', 91985, 123717, 127544, 85619, 65066)
)
$workingCapitalChanges = @(
    @(-46829, 3812, 28256, -2632),
    @(-12956, -14812, -27883, 438),
    @(86120, -143, -90902, -6729),
    @(-22394, 141, 27502, 1412),
    @(-40721, 3874, 17572, 5585)
)
$depositNineMonths2026 = [decimal]243345
$depositNineMonths2025 = [decimal]15000
$quarterAwardDilution = [decimal]274000
$decemberBasicShares = [decimal]106011321
$fullyVestedAwards = [decimal]2632000
$septemberDebtPrincipal = [decimal]2037751
$septemberCash = [decimal]619558
$unrealizedNetGains = @(117974, 47633, 46067)
$latestDisclosedRevolverDraw = [decimal]280000
$latestDisclosedLettersOfCredit = [decimal]15500
$decemberElectedCommitment = [decimal]829000
$septemberRepurchaseCost = [decimal]35000000
$septemberRepurchasedShares = [decimal]1452282
$eagleFordTrailingDirectMargin = [decimal]420799
$eagleFordHeadlinePrice = [decimal]2000000

function Get-TrailingAmount($annual, $latestNineMonths, $priorNineMonths) {
    [decimal]$annual + [decimal]$latestNineMonths - [decimal]$priorNineMonths
}

if ((Get-TrailingAmount 120 100 90) -ne 130 -or ([decimal]110 / [decimal]100) -ne [decimal]1.10) {
    throw 'Known calculation check failed.'
}

$periodsByLine = @{}
foreach ($row in $filingRows) {
    $periodsByLine[$row[0]] = @( (Get-TrailingAmount $row[1] $row[4] $row[5]), $row[1], $row[2], $row[3] )
}
$sales = for ($i = 0; $i -lt 4; $i++) {
    [decimal]$periodsByLine['Revenue and other operating income'][$i] - [decimal]$periodsByLine['Derivative gains'][$i]
}
$periodsByLine['Revenue and other operating income ex derivatives'] = @($sales)
$workingCapitalInvestment = foreach ($cashChanges in $workingCapitalChanges) {
    $sum = [decimal]0
    foreach ($change in $cashChanges) { $sum += [decimal]$change }
    -$sum
}
$periodsByLine['Working capital investment'] = @(
    (Get-TrailingAmount $workingCapitalInvestment[0] $workingCapitalInvestment[3] $workingCapitalInvestment[4]),
    $workingCapitalInvestment[0], $workingCapitalInvestment[1], $workingCapitalInvestment[2]
)

'Line | TTM Sep 2026 | 2025 | 2024 | 2023 (USD millions)'
foreach ($label in ($periodsByLine.Keys | Sort-Object)) {
    $amounts = $periodsByLine[$label] | ForEach-Object { '{0:F3}' -f ([decimal]$_ / 1000) }
    "$label | $($amounts -join ' | ')"
}
"Nine-month deposit increase, USDm: $(($depositNineMonths2026 - $depositNineMonths2025) / 1000)"
"Point-in-time diluted-share proxy: $($decemberBasicShares + $quarterAwardDilution)"
"Point-in-time gross award sensitivity: $($decemberBasicShares + $fullyVestedAwards)"
"September net debt, USDm: $(($septemberDebtPrincipal - $septemberCash) / 1000)"
"TTM reported EBIT/gross interest: $([decimal]$periodsByLine['Operating income'][0] / $periodsByLine['Interest expense, total'][0])"
"TTM EBIT excluding all derivative revenue/gross interest: $(([decimal]$periodsByLine['Operating income'][0] - $periodsByLine['Derivative gains'][0]) / $periodsByLine['Interest expense, total'][0])"
$trailingMarks = Get-TrailingAmount $unrealizedNetGains[0] $unrealizedNetGains[1] $unrealizedNetGains[2]
"TTM EBIT excluding net unrealized gains/gross interest: $(([decimal]$periodsByLine['Operating income'][0] - $trailingMarks) / $periodsByLine['Interest expense, total'][0])"
"December RBL headroom assuming unchanged November utilization, USDm: $(($decemberElectedCommitment - $latestDisclosedRevolverDraw - $latestDisclosedLettersOfCredit) / 1000)"
"September repurchase dollars per share: $($septemberRepurchaseCost / $septemberRepurchasedShares)"
"Eagle Ford headline price divided by trailing direct margin: $($eagleFordHeadlinePrice / $eagleFordTrailingDirectMargin)"
