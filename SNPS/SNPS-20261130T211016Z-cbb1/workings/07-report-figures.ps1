$ErrorActionPreference = 'Stop'

# Latest regular-session close from Investing.com daily history, corroborated by MarketWatch.
$close = [decimal]427.39
$closeDate = '2026-11-30'
$marketRate = [decimal]0.10
$treasuryYield = [decimal]0.0493
$adjustedPayoutEquityPremium = [decimal]0.0441
$investedCapitalThousands = [decimal]38578646
$expectedWeightedCents = [decimal]270.77
$culture = [Globalization.CultureInfo]::InvariantCulture
$runDirectory = Split-Path -Parent $PSScriptRoot

function Format-PerShare([decimal]$value) {
    if ([Math]::Abs($value) -lt [decimal]5) { return [Math]::Round($value,2,[MidpointRounding]::AwayFromZero).ToString('F2',$culture) }
    [Math]::Round($value,0,[MidpointRounding]::AwayFromZero).ToString('F0',$culture)
}

function Format-Billions([decimal]$thousands) {
    $billions = $thousands / [decimal]1000000
    $places = 2
    if ($billions -ne 0 -and [Math]::Abs($billions) -lt [decimal]0.01) { $places = 3 }
    if ($billions -ne 0 -and [Math]::Abs($billions) -lt [decimal]0.001) { $places = 4 }
    [Math]::Round($billions,$places,[MidpointRounding]::AwayFromZero).ToString(('F' + $places),$culture)
}

if ((Format-PerShare ([decimal]270.77)) -cne '271' -or (Format-Billions 1250000) -cne '1.25' -or
    ([decimal]0.6 * [decimal]80 + [decimal]0.4 * [decimal]12.5 -ne [decimal]53)) { throw 'Known calculation failed.' }

$reviewText = Get-Content -LiteralPath (Join-Path $runDirectory '06-review.md') -Raw -Encoding UTF8
$finalTable = ($reviewText -split '(?m)^## Outcome table\s*$',2)[1]
$rowPattern = '(?m)^\|\s*(?<Id>[A-Z])\s*\|\s*(?<Name>[^|]+?)\s*\|\s*(?<Probability>\d+\.\d{2})\s*\|\s*\$(?<Value>\d+\.\d{2})\s*\|'
$outcomes = [regex]::Matches($finalTable,$rowPattern)
$outcomeNames = @{}
$probabilityTotal = [decimal]0
$weighted = [decimal]0
$lowValue = [decimal]::MaxValue
$highValue = [decimal]::MinValue
foreach ($outcome in $outcomes) {
    $name = $outcome.Groups['Name'].Value
    $probability = [decimal]$outcome.Groups['Probability'].Value
    $fairValue = [decimal]$outcome.Groups['Value'].Value
    $outcomeNames[$outcome.Groups['Id'].Value] = $name
    $probabilityTotal += $probability
    $weighted += $probability * $fairValue
    $lowValue = [Math]::Min($lowValue,$fairValue)
    $highValue = [Math]::Max($highValue,$fairValue)
    Write-Output ('{0} | {1:F2} | {2}' -f $name,$probability,(Format-PerShare $fairValue))
}
if ($outcomes.Count -ne 6 -or $probabilityTotal -ne 1 -or [Math]::Round($weighted,2) -ne $expectedWeightedCents) { throw 'Reviewed outcomes did not reconcile.' }
Write-Output ('Weighted {0:F4}, report {1}; range {2} to {3}; close {4} on {5}; above range {6}.' -f $weighted,(Format-PerShare $weighted),(Format-PerShare $lowValue),(Format-PerShare $highValue),(Format-PerShare $close),$closeDate,($close -gt $highValue))

. (Join-Path $PSScriptRoot '01-research-baseline.ps1') | Out-Null
$currentRevenue = [decimal]$filingInputs.Revenue[0]
$unallocated = [decimal]$filingInputs.OperatingIncome[0]
foreach ($segment in @('DesignAutomation','DesignIP')) {
    $sales = $filingInputs[($segment + 'Revenue')]
    $income = [decimal]$filingInputs[($segment + 'AdjustedOperatingIncome')][0]
    $unallocated -= $income
    Write-Output ('{0}: revenue share {1:P1}, growth {2:P1}, income (billions) {3}, margin {4:P1}' -f $segment,([decimal]$sales[0]/$currentRevenue),([decimal]$sales[0]/[decimal]$sales[3]-1),(Format-Billions $income),($income/[decimal]$sales[0]))
}
Write-Output ('Unallocated (billions) {0}; debt share {1:P1}; share estimate {2}; discount {3:P2}; market rate {4:P1}' -f (Format-Billions $unallocated),($julyDebtCarryingAmount/$investedCapitalThousands),($basicSharesAugust24-$octoberInitialRepurchaseShares+$julyQuarterIncrementalDilution),($treasuryYield+$adjustedPayoutEquityPremium),$marketRate)

$reportLines = @('Revenue','TimeBasedProducts','UpfrontProducts','MaintenanceAndService','OperatingIncome','NetIncomeConsolidated',
    'NetIncomeAttributed','ContinuingNetIncomeAttributed','DepreciationAndAmortization','AcquiredIntangiblesAmortization','CapitalExpenditures',
    'WorkingCapitalInvestment','WorkingCapitalIncludingOtherLongTermAssets','StockBasedCompensation','ContinuingStockBasedCompensation',
    'RAndDExpense','CapitalizedSoftwareDevelopment','AcquisitionsNetOfCashAcquired','StrategicInvestmentPurchases','DivestitureProceedsNetOfCashDivested',
    'OperatingCashFlow','OperatingCashFlowLessCapitalExpenditures','InterestExpense')
$workingCapitalInputs = @('AccountsReceivableCashEffect','InventoryCashEffect','PrepaidAndOtherCurrentCashEffect','PayablesAndAccrualsCashEffect','DeferredRevenueCashEffect')
$narrow = [decimal[]]@(0,0,0,0,0)
$broad = [decimal[]]@(0,0,0,0,0)
$cashLessCapex = [decimal[]]@(0,0,0,0,0)
for ($period = 0; $period -lt $narrow.Count; $period++) {
    foreach ($inputName in $workingCapitalInputs) { $narrow[$period] -= [decimal]$filingInputs[$inputName][$period] }
    $broad[$period] = $narrow[$period] - [decimal]$filingInputs.OtherLongTermAssetsCashEffect[$period]
    $cashLessCapex[$period] = [decimal]$filingInputs.OperatingCashFlow[$period] - [decimal]$filingInputs.CapitalExpenditures[$period]
}
$reportSeries = @{
    WorkingCapitalInvestment = $narrow
    WorkingCapitalIncludingOtherLongTermAssets = $broad
    OperatingCashFlowLessCapitalExpenditures = $cashLessCapex
}
foreach ($line in $reportLines) {
    $amounts = $filingInputs[$line]
    if ($reportSeries.ContainsKey($line)) { $amounts = $reportSeries[$line] }
    if (!$amounts) { throw "No historical values for $line." }
    $trailing = Get-TrailingTwelveMonths $amounts[0] $amounts[1] $amounts[2]
    Write-Output ('{0} | {1} | {2} | {3} | {4}' -f $line,(Format-Billions $trailing),(Format-Billions $amounts[0]),(Format-Billions $amounts[3]),(Format-Billions $amounts[4]))
}

$compareText = Get-Content -LiteralPath (Join-Path $runDirectory '05-compare.md') -Raw -Encoding UTF8
$sensitivitySection = (($compareText -split '(?m)^## Sensitivities\s*$',2)[1] -split '(?m)^## Outcome table\s*$',2)[0]
$sensitivityPattern = '(?m)^\|\s*(?<Id>[A-Z])\s*(?:\|\s*\$(?<Amount>\d+\.\d{2})\s*){4}\|'
$sensitivityRows = [regex]::Matches($sensitivitySection,$sensitivityPattern)
if ($sensitivityRows.Count -ne $outcomes.Count) { throw 'Sensitivity rows did not match the final outcome count.' }
foreach ($entry in $sensitivityRows) {
    $amounts = $entry.Groups['Amount'].Captures | ForEach-Object { Format-PerShare ([decimal]$_.Value) }
    Write-Output ($outcomeNames[$entry.Groups['Id'].Value] + ' | ' + ($amounts -join ' | '))
}
