$ErrorActionPreference = 'Stop'
# Beating The Bull, 16 November 2026, p.5-6, one-year exit bridge (USD billions).
$externalRevenue = [decimal]24
$externalMargin = [decimal]0.50
$externalMultiple = [decimal]6.5
$externalStakes = [decimal]2.5
$externalNetDebt = [decimal]33
$externalShares = [decimal]0.350
$externalRate = [decimal]0.12
$publishedOn = [datetime]'2026-11-16'
$valuation = [datetime]'2026-12-04'
$externalExit = $publishedOn.AddYears(1)
$runShares = [decimal]0.326197152
$runRate = [decimal]0.097

function Accrual([decimal]$DailyRate, [int]$Days) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $Days; $i++) { $factor *= 1 + $DailyRate }
    $factor
}
$lower = [decimal]0
$upper = $runRate
for ($i = 0; $i -lt 48; $i++) {
    $mid = ($lower + $upper) / 2
    if ((Accrual $mid 365) -lt (1 + $runRate)) { $lower = $mid } else { $upper = $mid }
}
$terminalEquity = $externalRevenue * $externalMargin * $externalMultiple + $externalStakes - $externalNetDebt
$reported = $terminalEquity / ((1 + $externalRate) * $externalShares)
$dates = ($externalExit - $valuation).Days
$rebased = $terminalEquity / (Accrual (($lower+$upper)/2) $dates) / $runShares
'External modeled equity payoff {0:N3}; original value per share {1:N4}; time window {2} days; share/date/rate-only adjustment {3:N4}' -f $terminalEquity,$reported,$dates,$rebased
