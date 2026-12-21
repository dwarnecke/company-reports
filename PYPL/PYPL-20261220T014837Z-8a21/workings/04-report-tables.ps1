$ErrorActionPreference = 'Stop'

$reviewPath = Join-Path $PSScriptRoot '..\03-refute.md'
$researchPath = Join-Path $PSScriptRoot '..\01-research.md'
$modelPath = Join-Path $PSScriptRoot '..\02-model.md'
$currency = '\$'
$culture = [Globalization.CultureInfo]::InvariantCulture
$descriptions = @{
    A = 'Braintree wins profitable processing contracts and sells more paid services, while Venmo grows and branded checkout stabilizes below online commerce growth.'
    B = 'Better placement, authentication and repeat conversion win higher-yield branded payments across more merchants and improve the contribution from checkout.'
    C = 'Venmo turns recurring group payments into habitual debit spending, merchant checkout and consumer financial services, with higher contribution from paying users.'
    D = 'Device wallets, merchant storefronts and shopping agents capture new and repeat checkout, leaving PayPal with a smaller branded business and scaled processing.'
    E = 'A bank-native or interoperable network wins Venmo groups, weakening the route from recurring person-to-person payments into debit, merchant checkout and financial services.'
    F = 'Binding competition remedies change merchant pricing or raise wallet funding costs across material payment markets, compressing fees on retained volume.'
    G = 'A safeguarding or operating loss triggers partner withdrawals and leaves an uncovered settlement gap, forcing a creditor-led restructuring or run-off.'
    H = 'Advertisers pay for placement and purchase measurement across merchants, building a material commerce media business alongside the existing payments franchise.'
}

function Read-Rows($File, $Heading) {
    $content = Get-Content -LiteralPath $File -Raw -Encoding UTF8
    $escapedHeading = [regex]::Escape($Heading)
    $section = [regex]::Match($content, "(?ms)^$escapedHeading\s*\r?\n(.*?)(?=^#|\z)")
    if (-not $section.Success) { throw "Missing heading $Heading in $File" }
    foreach ($line in ($section.Groups[1].Value -split '\r?\n')) {
        if ($line -match '^\|\s*[A-H]\s*\|') {
            ,@($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
        }
    }
}

function Money([decimal]$Value) {
    $digits = if ([math]::Abs($Value) -lt 5) { 2 } else { 0 }
    $rounded = [math]::Round($Value, $digits, [MidpointRounding]::AwayFromZero)
    $currency + $rounded.ToString("F$digits", $culture)
}

function Read-Amount([string]$Value) {
    [decimal]::Parse($Value.TrimStart('$').Replace([char]0x2212, '-'), $culture)
}

$outcomes = @(Read-Rows $reviewPath '## Final outcomes')
$sensitivities = @{}
foreach ($row in (Read-Rows $modelPath '### Sensitivities')) { $sensitivities[$row[0]] = $row }
foreach ($row in (Read-Rows $reviewPath '## Sensitivities')) { $sensitivities[$row[0]] = $row }
$latestSensitivities = @(Read-Rows $reviewPath '## Sensitivities')
$changes = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv'))
foreach ($id in ($changes.ID | Select-Object -Unique)) {
    if ($id -notin ($latestSensitivities | ForEach-Object { $_[0] })) { throw "Missing dated sensitivity for $id." }
}

if ($outcomes.Count -ne $descriptions.Count) { throw 'Outcome coverage changed.' }
$weightedFairValue = 0d
$probabilityTotal = 0d
$summary = @(
    '| Outcome | Description | Probability | Value |'
    '|---|---|---:|---:|'
    foreach ($row in $outcomes) {
        $probability = [decimal]::Parse($row[2], $culture)
        $value = Read-Amount $row[3]
        $probabilityTotal += $probability
        $weightedFairValue += $probability * $value
        "| $($row[1]) | $($descriptions[$row[0]]) | $($probability.ToString('0%', $culture)) | $(Money $value) |"
    }
)
if ($probabilityTotal -ne 1d) { throw 'Outcome probabilities must sum to one.' }

$sensitivityTable = @(
    '| Outcome | Base minus 100 basis points | Base plus 100 basis points | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    foreach ($outcome in $outcomes) {
        $row = $sensitivities[$outcome[0]]
        if (-not $row) { throw "No sensitivity for $($outcome[1])." }
        $rounded = foreach ($cell in $row[1..4]) { Money (Read-Amount $cell) }
        "| $($outcome[1]) | $($rounded -join ' | ') |"
    }
)

$financialNames = @{
    'GAAP operating margin D' = @('GAAP operating margin')
    'SBC expense / cash-flow addback' = @('Stock-based compensation expense', 'Stock-based compensation added back in operating cash flow')
    'Capitalized software and website development / capitalized SBC included' = @('Capitalized software and website development', 'Stock-based compensation included in capitalized software')
    'Net loan investment D, originally held for sale / held for investment' = @('Net investment in loans originally held for sale', 'Net investment in loans held for investment')
    'Restructuring and other expense / held-for-sale loan marks and sale losses included' = @('Restructuring and other expense', 'Loan marks and sale losses included in restructuring and other')
    'Operating cash flow / operating cash flow less cash capex D' = @('Operating cash flow', 'Operating cash flow less cash capex')
}

$research = Get-Content -LiteralPath $researchPath -Raw -Encoding UTF8
$financialSection = [regex]::Match($research, '(?s)### Financials(.*?)### Security')
$financialTable = @(
    '| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |'
    '|---|---:|---:|---:|---:|'
    foreach ($line in ($financialSection.Groups[1].Value -split '\r?\n')) {
        if ($line -notmatch '^\| [A-Z]' -or $line -match '^\| Line') { continue }
        $row = @($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
        $label = $row[0]
        $names = @(if ($financialNames.ContainsKey($label)) { $financialNames[$label] } else { $label -replace ' D$', '' })
        for ($i = 0; $i -lt $names.Count; $i++) {
            $values = foreach ($cell in $row[1..4]) {
                $part = ($cell -split ' / ')[$i]
                if ($part -match '%$') {
                    $rate = [decimal]::Parse($part.TrimEnd('%'), $culture)
                    $rate.ToString('0.0', $culture) + '%'
                } elseif ($part -match '^[0-9\u2212-]') {
                    $number = Read-Amount $part
                    ($number / 1000d).ToString('0.00;(0.00);0.00', $culture)
                } elseif ($part -match 'unavailable') {
                    'Unavailable'
                } else {
                    $part
                }
            }
            "| $($names[$i]) | $($values -join ' | ') |"
        }
    }
)

$summary | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-outcomes.md')
$financialTable | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-financials.md')
$sensitivityTable | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-sensitivities.md')
"Weighted fair value: $(Money $weightedFairValue)"
$summary
$financialTable
$sensitivityTable
