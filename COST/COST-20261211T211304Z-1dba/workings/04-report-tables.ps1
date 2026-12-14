$ErrorActionPreference = 'Stop'

# Earlier final outcome table, fiscal segment reports, and verified close.
$outcomeNames = @('Warehouse Replication','Partner-Led Expansion','Club Convergence','Liquidity Failure')
$probabilities = @(0.64d,0.20d,0.15d,0.01d)
$equityValues = @(374.10d,409.17d,195.10d,0.00d)
$TreasuryYield = 0.0493d
$equityPremium = 0.0462d
$marketRate = 0.085d
$regularClose = 1048.88d
$segments = @('United States','Canada','Other International')
$fiscal26 = @(219823d,40561d,42770d)
$fiscal25 = @(200046d,36923d,38266d)
$operatingIncome = @(7647d,2107d,1931d)
$totalRevenue = 303154d

if (121d / (1.1d * 1.1d) -ne 100d) { throw 'Known decimal calculation failed.' }
if ($TreasuryYield + $equityPremium -ne 0.0955d) { throw 'Discount components do not reconcile.' }
$weighted = 0d
$totalProbability = 0d
for ($i = 0; $i -lt $outcomeNames.Count; $i++) {
    $weighted += $probabilities[$i] * $equityValues[$i]
    $totalProbability += $probabilities[$i]
}
if ($totalProbability -ne 1d) { throw 'Final probabilities do not sum to one.' }

'Weighted at full precision {0:F3}; report {1:F0}; regular close {2:F0}; market rate {3:P1}' -f
    $weighted,$weighted,$regularClose,$marketRate
for ($i = 0; $i -lt $segments.Count; $i++) {
    '{0}: share {1:P1}, growth {2:P1}, operating income {3:F2}bn, margin {4:P1}' -f
        $segments[$i],($fiscal26[$i]/$totalRevenue),($fiscal26[$i]/$fiscal25[$i]-1d),
        ($operatingIncome[$i]/1000d),($operatingIncome[$i]/$fiscal26[$i])
}

Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') | ForEach-Object {
    '{0}: {1:F0}, {2:F0}, {3:F0}, {4:F0}' -f
        $_.ID,[decimal]$_.Minus100,[decimal]$_.Plus100,[decimal]$_.NoBorrow,[decimal]$_.Freeze
}
