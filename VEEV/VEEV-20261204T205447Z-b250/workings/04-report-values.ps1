$ErrorActionPreference = 'Stop'
$expectedNames = @('Vault Standardization','Commercial Unbundling','Paid Workflow Automation','Record Portability','Capital Impairment')
$expectedProbabilities = [decimal[]]@(0.55,0.20,0.15,0.09,0.01)
$expectedValues = [decimal[]]@(212.79,167.71,327.87,107.64,0.00)
$assessedRequiredReturn = [decimal]0.09
$latestRegularClose = [decimal]274.73
$closingSession = 'December 4, 2026'
$fullyDilutedShares = [decimal]167.650
$outcomeDescriptions = @(
    'Life sciences customers standardize on Vault for more regulated workflows, while Veeva retains most committed production CRM volume and adds adjacent applications.',
    'Rival CRM bundles win enough primary use to pressure Veeva''s seat prices and related sales, while Development and Quality continues expanding.',
    'Veeva earns recurring fees for executing regulated work at scale, adding a meaningful revenue stream to its existing software subscriptions.',
    'Repeatable migration and revalidation let buyers re-bid major regulated workflows, weakening Veeva''s ability to retain applications and sustain prices.',
    'An integrity failure across customers leads to liabilities and customer losses that exhaust liquidity and force restructuring or liquidation.'
)
$verifiedSensitivities = @(
    @(245.86,188.84,212.79,212.98),
    @(191.29,150.62,167.71,160.37),
    @(393.15,281.06,327.87,337.12),
    @(115.33,101.43,107.64,106.38),
    @(0.00,0.00,0.00,0.00)
)
$financials = [ordered]@{
    'Revenue' = @(3600.298,3195.311,2746.619,2363.673)
    'Subscription revenue' = @(2996.883,2684.194,2284.659,1901.593)
    'Professional services and other' = @(603.415,511.117,461.960,462.080)
    'GAAP operating income' = @(1096.130,916.369,691.435,429.334)
    'Net income' = @(1083.078,908.906,714.138,525.705)
    'Depreciation and amortization' = @(41.898,37.972,39.383,32.628)
    'Capital expenditure proxy' = @(21.044,29.131,20.519,26.196)
    'Operating working-capital investment' = @(-17.831,63.789,-38.288,-71.054)
    'Stock-based compensation' = @(503.172,472.703,437.350,393.733)
    'Acquisitions, net cash outflow' = @(81.833,0,0,0)
    'Sales commissions capitalized' = @(21.045,20.001,17.995,10.268)
    'Sales commissions amortized' = @(18.978,16.423,15.528,18.177)
    'Expensed research and development' = @(857.673,767.386,693.078,629.031)
    'Cash from operations' = @(1709.412,1415.225,1090.051,911.339)
    'Other income, net' = @(294.920,278.139,227.946,158.689)
}

function Format-PerShare([decimal]$amount) {
    $format = 'F0'
    if ([math]::Abs($amount) -lt 5) { $format = 'F2' }
    '\$' + $amount.ToString($format,[Globalization.CultureInfo]::InvariantCulture)
}

if (([decimal]0.25*[decimal]100+[decimal]0.75*[decimal]20) -ne 40) {
    throw 'Known weighted value check failed.'
}
$rows = ConvertFrom-Json (Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json'))
if ($rows.Count -ne $expectedNames.Count) { throw 'The number of outcomes differs from the final outcome table.' }
$sumOfProbabilities = [decimal]0
$weightedFairValue = [decimal]0
$outcomeTable = @('| Outcome | Description | Probability | Value |','|---|---|---:|---:|')
$sensitivityTable = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |','|---|---:|---:|---:|---:|')
for($index=0; $index -lt $rows.Count; $index++) {
    $row = $rows[$index]
    $probability = [decimal]$row.probability
    $value = [decimal]$row.fair_value
    if ($row.name -ne $expectedNames[$index] -or $probability -ne $expectedProbabilities[$index] -or $value -ne $expectedValues[$index]) {
        throw "Value, name or probability at position $index differs from the final outcome table."
    }
    $sumOfProbabilities += $probability
    $weightedFairValue += $probability*$value
    $outcomeTable += '| {0} | {1} | {2:F2} | {3} |' -f $row.name,$outcomeDescriptions[$index],$probability,(Format-PerShare $value)
    $sensitivities = foreach ($sensitivity in $verifiedSensitivities[$index]) { Format-PerShare ([decimal]$sensitivity) }
    $sensitivityTable += '| ' + $row.name + ' | ' + ($sensitivities -join ' | ') + ' |'
}
if ($sumOfProbabilities -ne 1 -or $weightedFairValue -ne [decimal]209.4446) {
    throw 'The outcome weights or final valuation do not tie.'
}
if (($assessedRequiredReturn % [decimal]0.005) -ne 0) { throw 'The market rate must be in half-point steps.' }
$financialTable = @('| Line | Trailing twelve months | Latest fiscal year (FY26) | Prior fiscal year (FY25) | Two fiscal years ago (FY24) |','|---|---:|---:|---:|---:|')
foreach ($line in $financials.Keys) {
    $figures = $financials[$line]
    $financialTable += '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} |' -f $line,[decimal]$figures[0],[decimal]$figures[1],[decimal]$figures[2],[decimal]$figures[3]
}
'Weighted fair value {0}, full precision {1:F4}' -f (Format-PerShare $weightedFairValue),$weightedFairValue
'Regular-session close {0} on {1}, observed {2:F2} USD' -f (Format-PerShare $latestRegularClose),$closingSession,$latestRegularClose
'Market rate {0:P1}, diluted shares {1:F1} million' -f $assessedRequiredReturn,[math]::Round($fullyDilutedShares,1,[MidpointRounding]::AwayFromZero)
$tables = $outcomeTable + @('') + $financialTable + @('') + $sensitivityTable
$tables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md') -Encoding UTF8
$tables


