$ErrorActionPreference = 'Stop'

$researchPath = Join-Path $PSScriptRoot '01-research-baseline.ps1'
$reviewPath = Join-Path (Split-Path -Parent $PSScriptRoot) '06-review.md'
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$baselineLines = @(
    'Revenue', 'OperatingIncome', 'NetIncome', 'OrdinaryShareholderNetIncome',
    'InterestAndInvestmentIncome', 'PropertyDaPlusIntangibleAmortization',
    'PropertyDaPlusCopyrightAmortization', 'TotalCapex', 'WorkingCapitalInvestment',
    'TotalSbc', 'NonCashSbc', 'ProductDevelopmentExpense', 'GrossBusinessCombinationPayments',
    'PurchasedIntangibles', 'AdditionalSubsidiaryStakes', 'NetInvestmentAndAcquisitionInflows',
    'OperatingCashFlow', 'CompanyFreeCashFlow', 'CompanyAdjustedEbita', 'CompanyNonGaapNetIncome'
)

if ((100d / 1.25d) -ne 80d) { throw 'Known decimal calculation failed.' }

. $researchPath | Out-Null

$review = Get-Content -Raw -LiteralPath $reviewPath
$outcomeBlock = [regex]::Match($review, '(?s)```json\s*(?<Outcomes>\[.*?\])\s*```')
if (-not $outcomeBlock.Success) { throw 'Review outcome table is missing.' }
$outcomes = [regex]::Matches(
    $outcomeBlock.Groups['Outcomes'].Value,
    '\{"name":\s*"(?<Name>[^"]+)",\s*"probability":\s*(?<Probability>\d+\.\d+),\s*"fair_value":\s*(?<Value>\d+\.\d+)\}'
)
if ($outcomes.Count -eq 0) { throw 'Review outcome rows are missing.' }

$probabilityTotal = 0d
$weightedValue = 0d
foreach ($outcome in $outcomes) {
    $probability = [decimal]::Parse($outcome.Groups['Probability'].Value, $culture)
    $value = [decimal]::Parse($outcome.Groups['Value'].Value, $culture)
    $probabilityTotal += $probability
    $weightedValue += $probability * $value
    '{0} | Probability {1:F2} | USD per ADS {2:F2}' -f $outcome.Groups['Name'].Value, $probability, $value
}
if ($probabilityTotal -ne 1d) { throw 'Outcome probabilities do not sum to one.' }
'Weighted USD per ADS {0:F4} | Report USD per ADS {1:F0}' -f $weightedValue, $weightedValue

$reportableSegments = $annualSegments | Where-Object { $_.Name -notin @('Unallocated', 'Intersegment elimination') }
$grossSegmentRevenue = 0d
foreach ($segment in $reportableSegments) {
    $grossSegmentRevenue += [decimal] $segment.Revenue[1]
}

foreach ($segment in $reportableSegments) {
    $revenue = [decimal] $segment.Revenue[1]
    $share = 100d * $revenue / $grossSegmentRevenue
    $growth = 100d * ($revenue / [decimal] $segment.Revenue[0] - 1d)
    $margin = 100d * [decimal] $segment.Ebita[1] / $revenue
    $profit = [decimal] $segment.Ebita[1] / $cnyPerUsd / 1000d
    '{0} | Revenue share {1:F1}% | Growth {2:F1}% | Adjusted EBITA USD bn {3:F2} | Margin {4:F1}%' -f `
        $segment.Name, $share, $growth, $profit, $margin
}

$ttm['WorkingCapitalInvestment'] = $ttmWorkingCapitalProxy
'Baseline in USD billions | Trailing | FY2026 | FY2025 | FY2024'
foreach ($line in $baselineLines) {
    $trailing = 'Unavailable'
    if ($ttm.Contains($line)) {
        $trailing = ([decimal] $ttm[$line] / $cnyPerUsd / 1000d).ToString('F2', $culture)
    }
    $fiscal = foreach ($period in @(2, 1, 0)) {
        ([decimal] $annual[$line][$period] / $cnyPerUsd / 1000d).ToString('F2', $culture)
    }
    '{0} | {1} | {2}' -f $line, $trailing, ($fiscal -join ' | ')
}
