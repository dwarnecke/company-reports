param([switch]$WriteTables)

$ErrorActionPreference = 'Stop'
$outcomePath = Join-Path (Split-Path -Parent $PSScriptRoot) '03-refute.md'
$sensitivityPath = Join-Path $PSScriptRoot '03-refute-values.csv'
$investigationPath = Join-Path (Split-Path -Parent $PSScriptRoot) '01-research.md'
$baselinePath = Join-Path $PSScriptRoot '01-research-baseline.ps1'
. $baselinePath | Out-Null

$treasuryYield = 0.0498d
$equityPremium = 0.0462d
$fiscalRevenue = 51.125871d
$advertisingRevenue = 2.7d
$committedContent = 11.777d
$trailingOperatingIncome = [decimal]$derived.EBIT[0] / 1000000
$trailingInterest = [decimal]$derived.Interest[0] / 1000000

# Judgments for a common macro shock. Recurring paid viewing responds less
# than the market, while advertising budgets respond more. Short-term
# content commitments proxy fixed costs and other costs flex with sales.
$subscriptionDemandExposure = 0.60d
$advertisingDemandExposure = 1.50d
$adWeight = $advertisingRevenue / $fiscalRevenue
$revenueExposure = (1 - $adWeight) * $subscriptionDemandExposure + $adWeight * $advertisingDemandExposure
$operatingLeverage = 1 + $committedContent / $trailingOperatingIncome
$interestLeverage = $trailingOperatingIncome / ($trailingOperatingIncome - $trailingInterest)
$equityExposure = $revenueExposure * $operatingLeverage * $interestLeverage
$marketRate = $treasuryYield + $equityPremium * $equityExposure
$marketRateDisplayed = [math]::Round($marketRate * 200, 0, 'AwayFromZero') / 200

$outcomeDocument = Get-Content -LiteralPath $outcomePath -Raw -Encoding UTF8
$block = [regex]::Match($outcomeDocument, '(?s)```json\s*(\[.*?\])\s*```\s*$')
if (!$block.Success) { throw 'Final outcome array is missing.' }
$outcomes = $block.Groups[1].Value | ConvertFrom-Json
$probability = 0d
$weightedValue = 0d
foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($probability -ne 1) { throw 'Probabilities must sum to one.' }

function Format-PerShare([decimal]$amount) {
    if ([math]::Abs($amount) -lt 5) { return ('\${0:N2}' -f $amount) }
    return ('\${0:N0}' -f [math]::Round($amount, 0, 'AwayFromZero'))
}

'Discount rate: {0:P2}' -f ($treasuryYield + $equityPremium)
'Market rate before display rounding: {0:P4}; displayed rate: {1:P1}' -f $marketRate, $marketRateDisplayed
'Weighted fair value from final outcomes: {0:N4}; displayed value: {1}' -f $weightedValue, (Format-PerShare $weightedValue)
'Fiscal 2025 segment revenue growth: {0:P1}' -f ($inputs.Revenue[2] / $inputs.Revenue[1] - 1)
'Cash buybacks per gross share, FY2023, FY2024, FY2025 and nine months of FY2026: {0:N2}, {1:N2}, {2:N2}, {3:N2}' -f @(
    for ($period = 0; $period -lt 4; $period++) {
        $cashIndex = @(0,1,2,4)[$period]
        $inputs.CashBuybacks[$cashIndex] * 1000 / $buybackShares[$period]
    }
)

$sensitivityRows = @(Import-Csv -LiteralPath $sensitivityPath)
$table = [System.Collections.Generic.List[string]]::new()
$table.Add('## Outcome and sensitivity values')
$table.Add('')
$table.Add('| Outcome | Probability | Value |')
$table.Add('|---|---:|---:|')
foreach ($outcome in $outcomes) {
    $table.Add(('| {0} | {1:P0} | {2} |' -f $outcome.name, [decimal]$outcome.probability, (Format-PerShare $outcome.fair_value)))
}
$table.Add('')
$table.Add('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |')
$table.Add('|---|---:|---:|---:|---:|')
foreach ($outcome in $outcomes) {
    $sens = @($sensitivityRows | Where-Object Name -eq $outcome.name)
    if ($sens.Count -ne 1 -or [decimal]$sens[0].FairValue -ne [decimal]$outcome.fair_value) {
        throw "Sensitivity basis does not match the final value for $($outcome.name)."
    }
    $row = $sens[0]
    $table.Add(('| {0} | {1} | {2} | {3} | {4} |' -f $outcome.name, (Format-PerShare $row.RateMinus),
        (Format-PerShare $row.RatePlus), (Format-PerShare $row.NoNewBorrow), (Format-PerShare $row.PeakValue)))
}

$financialDocument = Get-Content -LiteralPath $investigationPath -Raw -Encoding UTF8
$financialBlock = [regex]::Match($financialDocument, '(?ms)^\| Line \| TTM Sep\. 2026[^\r\n]+\r?\n(?<rows>(?:\|[^\r\n]+\r?\n)+)')
if (!$financialBlock.Success) { throw 'Investigation financial table is missing.' }
$table.Add('')
$table.Add('## Historical financials')
$table.Add('')
$table.Add('| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |')
$table.Add('|---|---:|---:|---:|---:|')
$rowKeys = @{
    'Revenue' = 'Revenue'
    'Operating income' = 'EBIT'
    'Net income' = 'NetIncome'
    'Total D&A (derived)' = 'TotalDA'
    'Content amortization' = 'ContentAmortization'
    'Property, equipment and intangible D&A' = 'OtherDA'
    'Property and equipment capex' = 'PPECapex'
    'Non-content working-capital investment, including other noncurrent operating balances (derived)' = 'WorkingCapitalInvestment'
    'Stock-based compensation expense' = 'StockCompensation'
    'Content asset additions' = 'ContentAdditions'
    'Cash paid for content (derived)' = 'ContentCashPaid'
    'Cash content reinvestment above amortization (derived)' = 'ContentNetCashReinvestment'
    'Acquisition cash paid, net' = 'AcquisitionsCashNet'
    'Warner Bros. Discovery termination fee, pretax nonoperating income and operating cash receipt' = 'WBDTerminationFeePretax'
    'Brazil prior-period non-income tax operating expense' = 'BrazilPriorPeriodExpensePretax'
    'Brazil prior-period non-income tax payments in working capital' = 'BrazilPriorPeriodCash'
    'Cash from operations' = 'CashFromOperations'
    'Cash from operations less PP&E capex (derived)' = 'CFOlessPPE'
}
$periodOrder = @(0, 3, 2, 1)
foreach ($line in ($financialBlock.Groups['rows'].Value -split '\r?\n' | Select-Object -Skip 1)) {
    if (!$line) { continue }
    $cells = $line.Trim('|').Split('|').Trim()
    for ($i = 1; $i -lt $cells.Length; $i++) {
        $period = $periodOrder[$i - 1]
        if ($cells[0] -eq 'Operating margin (derived)') {
            $cells[$i] = '{0:P1}' -f ($derived.EBIT[$period] / $derived.Revenue[$period])
        } elseif ($cells[$i] -match '^[-\u2212]?\d+\.\d+$' -and $rowKeys.ContainsKey($cells[0])) {
            $amount = [decimal]$displayRows[$rowKeys[$cells[0]]][$period] / 1000000
            $cells[$i] = [math]::Round($amount, 2, 'AwayFromZero').ToString('0.00').Replace('-', [char]0x2212)
        }
    }
    $table.Add('| ' + ($cells -join ' | ') + ' |')
}
$table
if ($WriteTables) {
    $table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '04-report-values.md') -Encoding UTF8
}
