$ErrorActionPreference = 'Stop'

# Published inputs. All financial statement data are in USD millions.
$ReviewPath = Join-Path $PSScriptRoot '..\03-refute.md'
$ResearchPath = Join-Path $PSScriptRoot '..\01-research.md'
$TreasuryRate = 0.0498D
$MarketPremium = 0.0462D
$FiservEquityBeta = 0.78D # S&P Global Market Intelligence via Stock Analysis, Dec. 19, 2026.
$MarketRateStep = 0.005D
$Descriptions = @{
    A = 'Bank and merchant renewals sustain the installed base as Clover and modern cores grow steadily and platform overlap declines.'
    B = 'Bank and software partners bring more merchants onto Clover, increasing both payment volume and software fees across the installed base.'
    C = 'Distributors and merchants shift to rival payment bundles at renewal, leaving Fiserv with a smaller, lower-yield acquiring book and some processing contracts.'
    D = 'Banks move core systems and related services to competitors, reducing recurring fees as Fiserv supports migrations and retires redundant platforms.'
    E = 'Large merchants steer checkout toward lower-fee bank payments, and Fiserv earns less per dollar even where it retains routing and connectivity.'
    F = 'A material resolution of the guidance-related matters requires a cash payment and remediation that slows new business and strains renewals.'
    G = 'Service and security problems lead to bank-client remediation and lost renewals across digital banking, card issuing and core processing.'
    H = 'Fiserv moves customers to its retained debit network, sells the remaining network and applies the net proceeds to debt.'
    X = 'Weak earnings and refinancing constraints overwhelm cash preservation and asset sales, leading to a creditor-led workout that exhausts common equity.'
}
$Revenue = 21193D
$Segments = @(
    @{ Name = 'Merchant Solutions'; Sales = 10140D; PriorSales = 9631D; OperatingIncome = 3502D },
    @{ Name = 'Financial Solutions'; Sales = 9664D; PriorSales = 9477D; OperatingIncome = 4380D },
    @{ Name = 'Corporate and Other, including unallocated costs'; Sales = 1389D; PriorSales = 1348D; OperatingIncome = -2064D }
)
$ResearchAmounts = @(
    @{ Name = 'Revenue'; Amounts = @(20799,21193,20456,19093) },
    @{ Name = 'GAAP operating income'; Amounts = @(-2270,5818,5879,5014) },
    @{ Name = 'Consolidated net income'; Amounts = @(-3923,3490,3180,3129) },
    @{ Name = 'Net income attributable to Fiserv'; Amounts = @(-3932,3480,3131,3068) },
    @{ Name = 'Depreciation and amortization excluding financing'; Amounts = @(3323,3161,3095,3121) },
    @{ Name = 'Acquired-intangible amortization'; Amounts = @(1234,1304,1423,1642) },
    @{ Name = 'Cash capital expenditures including capitalized software and intangibles'; Amounts = @(1880,1763,1569,1388) },
    @{ Name = 'Noncash financed software and other intangibles'; Amounts = @(194,578,151,188) },
    @{ Name = 'Noncash financed hardware'; Amounts = @(31,202,0,0) },
    @{ Name = 'Working-capital investment'; Amounts = @(258,9,338,912) },
    @{ Name = 'Stock-based compensation'; Amounts = @(400,357,367,342) },
    @{ Name = 'Cash acquisitions, net'; Amounts = @(451,820,0,13) },
    @{ Name = 'Net merchant advance investment'; Amounts = @(-8,111,0,0) },
    @{ Name = 'Net settlement anticipation advance investment'; Amounts = @(-197,525,801,0) },
    @{ Name = 'Goodwill impairment'; Amounts = @(6452,0,0,0) },
    @{ Name = 'Facility operating-lease asset impairment'; Amounts = @(68,0,0,0) },
    @{ Name = 'Net operating gain on dispositions'; Amounts = @(194,120,0,167) },
    @{ Name = 'Operating cash flow'; Amounts = @(5038,6062,6631,5162) },
    @{ Name = 'Operating cash flow less cash capital expenditures'; Amounts = @(3158,4299,5062,3774) }
)

function AsDollar([decimal]$amount) {
    $places = 0
    if ([math]::Abs($amount) -lt 5) { $places = 2 }
    $rounded = [math]::Round($amount, $places, [MidpointRounding]::AwayFromZero)
    '\$' + $rounded.ToString("F$places", [CultureInfo]::InvariantCulture)
}
function AsPercent([decimal]$fraction, [int]$places = 1) {
    (100D * $fraction).ToString("F$places", [CultureInfo]::InvariantCulture) + '%'
}
function ParseValue([string]$inputText) {
    [decimal]::Parse($inputText.Trim().Replace('$','').Replace(',',''), [CultureInfo]::InvariantCulture)
}
$review = Get-Content -LiteralPath $ReviewPath -Raw -Encoding UTF8
$research = Get-Content -LiteralPath $ResearchPath -Raw -Encoding UTF8
$start = $review.LastIndexOf('### Outcome table')
if ($start -lt 0 -or $research -notmatch '\| Merchant Solutions .*10,140 \| 9,631 \| 3,502 \|') {
    throw 'The published outcome table or annual segment inputs could not be verified.'
}
$cases = foreach ($line in ($review.Substring($start) -split "\r?\n")) {
    if ($line -match '^\| [A-Z] \|') {
        $cells = $line.Trim().Trim('|').Split('|').Trim()
        [pscustomobject]@{
            Id=$cells[0]; Outcome=$cells[1]; Probability=(ParseValue $cells[2]); Value=(ParseValue $cells[3])
        }
    }
}
$probability = 0D
$fairValue = 0D
$byId = @{}
foreach ($case in $cases) {
    $byId[$case.Id] = $case
    $probability += $case.Probability
    $fairValue += $case.Probability * $case.Value
}
if ($cases.Count -ne 9 -or $probability -ne 1D -or $fairValue -ne 80.7980D) {
    throw 'The nine published outcome probabilities or values did not reconcile.'
}
$marketRate = $TreasuryRate + $FiservEquityBeta * $MarketPremium
$marketRounded = $MarketRateStep * [math]::Round($marketRate / $MarketRateStep, 0, [MidpointRounding]::AwayFromZero)
[pscustomobject]@{
    ExpectedFairValue = $fairValue
    ReportedFairValue = (AsDollar $fairValue)
    Probability = $probability
    MarketRate = (AsPercent $marketRounded)
    DiscountRate = (AsPercent ($TreasuryRate + $MarketPremium) 2)
} | Format-List

$outcomeLines = @('| Outcome | Description | Probability | Value |','|---|---|---:|---:|')
foreach ($case in $cases) {
    $outcomeLines += "| $($case.Outcome) | $($Descriptions[$case.Id]) | $(AsPercent $case.Probability 0) | $(AsDollar $case.Value) |"
}
$outcomeLines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-outcomes.md') -Encoding UTF8
$outcomeLines

$sensitivityBody = ($review -split '### Sensitivities',2)[1] -split '### Change log',2
$sensLines = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
foreach ($line in ($sensitivityBody[0] -split "\r?\n")) {
    if ($line -match '^\| [A-Z] \|') {
        $cells = $line.Trim().Trim('|').Split('|').Trim()
        $values = for ($index = 1; $index -lt $cells.Count; $index++) { AsDollar (ParseValue $cells[$index]) }
        $sensLines += "| $($byId[$cells[0]].Outcome) | $($values -join ' | ') |"
    }
}
if ($sensLines.Count -ne ($cases.Count + 2)) { throw 'The outcome sensitivities were incomplete.' }
$sensLines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-sensitivities.md') -Encoding UTF8
$sensLines

$segmentLines = @('| Segment | Revenue share | Revenue growth | Operating income | Operating margin |','|---|---:|---:|---:|---:|')
foreach ($segment in $Segments) {
    $share = AsPercent ($segment.Sales / $Revenue)
    $growth = AsPercent ($segment.Sales / $segment.PriorSales - 1D)
    $income = ($segment.OperatingIncome / 1000D).ToString('F2',[CultureInfo]::InvariantCulture)
    $margin = AsPercent ($segment.OperatingIncome / $segment.Sales)
    $segmentLines += "| $($segment.Name) | $share | $growth | $income | $margin |"
}
$segmentLines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-segments.md') -Encoding UTF8
$segmentLines

$financialLines = @('| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |','|---|---:|---:|---:|---:|')
foreach ($row in $ResearchAmounts) {
    $values = foreach ($amount in $row.Amounts) {
        ([decimal]$amount / 1000D).ToString('F2', [CultureInfo]::InvariantCulture)
    }
    $financialLines += "| $($row.Name) | $($values -join ' | ') |"
}
$financialLines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-financials.md') -Encoding UTF8
$financialLines

