$ErrorActionPreference = 'Stop'
# Rate inputs from the dated Treasury and Damodaran publications and S&P Global Market Intelligence's LPLA statistics.
$treasury = 0.0498d
$equityPremium = 0.0462d
$companyBeta = 0.54d
$rateIncrement = 0.005d
$fiscal25Revenue = 16989.5d
$fiscal24Revenue = 12385.1d
$fiscal25OperatingIncome = 1552.9d
# Prices and share count disclosures were already reviewed in the September 2026 10-Q.
$sepQuarterRepurchaseAmount = 300600000d
$sepQuarterSharesRepurchased = 893176d

$refute = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-refute.md') -Raw -Encoding UTF8
$section = ($refute -split '(?m)^## Outcome table\s*$',2)[1]
if (!$section) { throw 'Missing final outcome table.' }
$money = '\$([0-9]+\.[0-9]{2})'
$outcomePattern = '(?m)^\|\s*(A[1-6])\s*\|\s*([^|]+?)\s*\|\s*(0\.[0-9]+)\s*\|\s*' + $money + '\s*\|'
$final = foreach ($row in [regex]::Matches($section,$outcomePattern)) {
    [pscustomobject]@{
        Id=$row.Groups[1].Value
        Outcome=$row.Groups[2].Value
        Probability=[decimal]$row.Groups[3].Value
        Value=[decimal]$row.Groups[4].Value
    }
}
if ($final.Count -ne 6) { throw 'Expected six outcomes.' }
$exact = 0d
$probabilitySum = 0d
foreach ($row in $final) {
    $exact += $row.Probability * $row.Value
    $probabilitySum += $row.Probability
}
if ($probabilitySum -ne 1d) { throw 'Probabilities do not sum to one.' }

$marketRate = $treasury + $companyBeta * $equityPremium
$roundedMarketRate = [math]::Round($marketRate/$rateIncrement,0,[MidpointRounding]::AwayFromZero)*$rateIncrement
$segmentGrowth = $fiscal25Revenue/$fiscal24Revenue - 1
$segmentMargin = $fiscal25OperatingIncome/$fiscal25Revenue
$repurchasePrice = $sepQuarterRepurchaseAmount/$sepQuarterSharesRepurchased

function Format-ShareDollars([decimal]$dollars) {
    $precision = if ([math]::Abs($dollars) -lt 5d) { 2 } else { 0 }
    $rounded = [math]::Round($dollars,$precision,[MidpointRounding]::AwayFromZero)
    '\$' + $rounded.ToString("F$precision",[Globalization.CultureInfo]::InvariantCulture)
}

$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$sensitivityRows = foreach ($row in $final) {
    $match = $values | Where-Object Id -eq $row.Id
    if ([decimal]$match.Value -ne $row.Value) { throw "Final values disagree for $($row.Outcome)." }
    '| {0} | {1} | {2} | {3} | {4} |' -f $row.Outcome,
        (Format-ShareDollars $match.Minus100),(Format-ShareDollars $match.Plus100),
        (Format-ShareDollars $match.NoBorrow),(Format-ShareDollars $match.Peak)
}

$descriptions = @{
    A1='Commonwealth settles onto LPL''s self-clearing platform, and ordinary advisor recruiting and selective institutional mandates support modest market-share gains through the cycle.'
    A2='LPL finances and acquires retiring advisors'' practices, recruits successors, and brings outside books onto the platform while retaining more of their economics.'
    A3='Rival custodians simplify transfers and finance advisor exits, prompting LPL to cut advisory pricing or pay advisors more to retain assets.'
    A4='Regulation, customer sorting or peer pricing raises the interest LPL pays clients permanently, while the advice and custody business continues growing.'
    A5='A Commonwealth service or control failure prompts further departures, and LPL incurs remediation costs and slows acquisitions while stabilizing its core platform.'
    A6='A severe regulatory or clearing liquidity event cuts off refinancing, and LPL curtails spending and seeks asset sales before creditors take control.'
}
$summaryRows = foreach ($row in $final) {
    '| {0} | {1} | {2:F2} | {3} |' -f $row.Outcome,$descriptions[$row.Id],$row.Probability,(Format-ShareDollars $row.Value)
}
$output = @(
    '## Valuation Summary'
    ''
    ('Weighted fair value is {0} per share.' -f (Format-ShareDollars $exact))
    ''
    '| Outcome | Description | Probability | Value |'
    '|:--|:--|--:|--:|'
    $summaryRows
    ''
    '## Business Segments'
    ''
    '| Segment | Description | Revenue share | Revenue growth | Operating income | Operating margin |'
    '|:--|:--|--:|--:|--:|--:|'
    ('| Integrated brokerage and advisory platform | Advisory, brokerage and operating services for financial advisors and institutions, plus cash sweep, lending and related fees. | 100.0% | {0:P1} | \${1:F2} billion | {2:P1} |' -f $segmentGrowth,($fiscal25OperatingIncome/1000d),$segmentMargin)
    '| Unallocated costs | Corporate expenses are included in the segment. | — | — | Included above | — |'
    ''
    '## Competitive Moat'
    ''
    '| Bucket | Moat | Benefit | Barrier | Durability class | End condition |'
    '|:--|:--|:--|:--|:--|:--|'
    '| Customer captivity | Installed workflows and account migration | Retains fee-paying advisor assets | Reworking agreements, permissions, clearing and supervision | Outcome-dependent | Funded migrations become routine |'
    '| Customer captivity | Unvested transition-loan repayment | Raises the cost of leaving | Unforgiven balance becomes repayable | Time-boxed | Forgiveness, waiver or rival-funded buyout |'
    ''
    '## Financial Analysis'
    ''
    '| Line, USD millions | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |'
    '|:--|--:|--:|--:|--:|'
    '| Revenue | 20,401.6 | 16,989.5 | 12,385.1 | 10,052.8 |'
    '| Operating income before corporate borrowing costs and debt extinguishment | 2,296.0 | 1,552.9 | 1,671.1 | 1,631.6 |'
    '| Net income | 1,392.9 | 863.0 | 1,058.6 | 1,066.3 |'
    '| Depreciation and amortization | 731.2 | 630.0 | 443.8 | 354.2 |'
    '| Of which acquired-intangible amortization | 293.2 | 236.6 | 135.2 | 107.2 |'
    '| Cash capital expenditure, including qualifying software | 766.6 | 570.4 | 562.5 | 403.3 |'
    '| Working-capital investment, cash use | 1,209.8 | 2,598.1 | 1,645.9 | 1,195.4 |'
    '| Of which net advisor-loan cash deployment | 947.2 | 1,751.7 | 1,103.9 | 594.4 |'
    '| Advisor-loan forgiveness added back in operating cash flow | 571.3 | 430.8 | 292.4 | 223.5 |'
    '| Share-based compensation | 89.1 | 79.4 | 91.8 | 68.7 |'
    '| Acquisitions net of acquired cash | 393.8 | 1,787.6 | 1,020.2 | 453.5 |'
    '| Contingent consideration classified as financing | 41.9 | 47.4 | 50.1 | — |'
    '| Capitalized borrowing interest separate from cash capital expenditure | 10.7 | 6.8 | 9.6 | — |'
    '| Operating cash flow | 1,774.5 | (411.4) | 277.6 | 512.6 |'
    '| Identified unusual pretax charges and credits | 272.2 acquisition and integration | 732.0 acquisition and integration | 105.9 acquisition, 18.0 anti-money-laundering, (14.4) former chief executive departure credit, 4.0 debt extinguishment | 48.1 acquisition, 40.0 off-channel communications |'
    ''
    '## Risks'
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|:--|--:|--:|--:|--:|'
    $sensitivityRows
)
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
'Weighted fair value: {0:F4}; Probability: {1:F2}; Market rate: {2:P1}' -f $exact,$probabilitySum,$roundedMarketRate
'Fiscal-year revenue growth: {0:P1}; Operating margin: {1:P1}; Latest documented quarter average repurchase price: {2:F2}' -f
    $segmentGrowth,$segmentMargin,$repurchasePrice
$output


