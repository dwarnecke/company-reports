$ErrorActionPreference = 'Stop'

# Final outcomes and historical operating returns from the valuation analysis.
$outcomes = @(
    @{Name='Lot Access Holds'; Probability=[decimal]'0.55'; Value=[decimal]'150.09'}
    @{Name='Lot Advantage Erodes'; Probability=[decimal]'0.30'; Value=[decimal]'83.49'}
    @{Name='Acquisition-Led Expansion'; Probability=[decimal]'0.10'; Value=[decimal]'177.20'}
    @{Name='Liquidity-Driven Restructuring'; Probability=[decimal]'0.05'; Value=[decimal]'0.00'}
)
$recentReturns = [decimal[]]('8.51','14.67')
$consolidatedRevenue = [decimal]'34186.9'
$segments = @(
    @{Name='Homebuilding East'; Current='6970.2'; Prior='8254.6'; Profit='703.8'}
    @{Name='Homebuilding Central'; Current='7756.1'; Prior='7875.4'; Profit='668.1'}
    @{Name='Homebuilding South Central'; Current='5604.4'; Prior='4787.1'; Profit='493.1'}
    @{Name='Homebuilding West'; Current='11909.1'; Prior='12955.9'; Profit='1116.3'}
    @{Name='Homebuilding Other'; Current='26.8'; Prior='33.5'; Profit='34.0'}
    @{Name='Financial Services'; Current='1198.2'; Prior='1109.3'; Profit='612.5'}
    @{Name='Multifamily'; Current='680.6'; Prior='411.5'; Profit='-75.5'}
    @{Name='Lennar Other'; Current='41.4'; Prior='14.2'; Profit='-19.1'}
)

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal arithmetic check failed' }

# Use recent operating returns for an owner-return judgment before seeing the quote.
$marketRateAnchor = ($recentReturns[0] + $recentReturns[1]) / 2
$marketRate = [Math]::Round($marketRateAnchor * 2,0) / 2
$weightedValue = [decimal]0
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability * $outcome.Value
    $probabilitySum += $outcome.Probability
}
if ($probabilitySum -ne 1 -or [Math]::Round($weightedValue,2) -ne [decimal]'125.32') { throw 'Final outcome table does not reconcile' }

'Recent operating return midpoint {0:F2}%, judgment for annual market return {1:F1}%' -f $marketRateAnchor,$marketRate
'Weighted fair value at full precision {0:F4}, displayed {0:F0}' -f $weightedValue

foreach ($segment in $segments) {
    $current = [decimal]$segment.Current
    $prior = [decimal]$segment.Prior
    $profit = [decimal]$segment.Profit
    '{0} | {1:P1} | {2:P1} | {3:F1} | {4:P1}' -f $segment.Name,($current/$consolidatedRevenue),($current/$prior-1),$profit,($profit/$current)
}
