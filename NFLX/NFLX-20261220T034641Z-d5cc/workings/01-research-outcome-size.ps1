$ErrorActionPreference = 'Stop'

# USD billions. Netflix TTM revenue is 2025 + 9M26 - 9M25.
$revenueToday = 49.734633
# PwC Global Entertainment & Media Outlook 2026-2030, streaming and bundling sections.
$ott2025 = 226.6
$legacyTV2025 = 360.5
$ott2030 = 304.0
$legacyTV2030 = 341.2
$compoundBeyond2030 = 0.025 # Research judgment.
$yearToday = 2026
$yearMarketSourceEnds = 2030
$yearTen = 2036

# Middle-case research judgments for going concerns. Default has no revenue forecasts.
$outcomes = @(
    [pscustomobject]@{ ID = 'A'; Name = 'Subscription Compounding'; P = [decimal]0.45; Year5 = 75; Year10 = 98 }
    [pscustomobject]@{ ID = 'B'; Name = 'Advertising Breakthrough'; P = [decimal]0.20; Year5 = 90; Year10 = 132 }
    [pscustomobject]@{ ID = 'C'; Name = 'Broadcaster Aggregation'; P = [decimal]0.10; Year5 = 86; Year10 = 120 }
    [pscustomobject]@{ ID = 'D'; Name = 'Rival Bundle Squeeze'; P = [decimal]0.15; Year5 = 61; Year10 = 68 }
    [pscustomobject]@{ ID = 'E'; Name = 'Creator Video Shift'; P = [decimal]0.09; Year5 = 54; Year10 = 51 }
    [pscustomobject]@{ ID = 'F'; Name = 'Liquidity Failure'; P = [decimal]0.01; Year5 = $null; Year10 = $null }
)

$total = [decimal]0
foreach ($outcome in $outcomes) {
    $total += $outcome.P
    if ($outcome.P -lt [decimal]0.01 -or ($outcome.P -ge [decimal]0.10 -and $outcome.P % [decimal]0.05 -ne 0)) {
        throw "Invalid probability for $($outcome.ID)."
    }
}
if ($total -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
$market2025 = $ott2025 + $legacyTV2025
$market2030 = $ott2030 + $legacyTV2030
$marketToday = $market2025 * [math]::Pow($market2030 / $market2025, ($yearToday - 2025) / ($yearMarketSourceEnds - 2025))
$marketTen = $market2030 * [math]::Pow(1 + $compoundBeyond2030, $yearTen - $yearMarketSourceEnds)
'Market USD bn 2025 {0:N1}; 2026 {1:N1}; 2030 {2:N1}; 2036 {3:N1}' -f $market2025, $marketToday, $market2030, $marketTen
'Market 2026-36 CAGR {0:P2}; Netflix market share now {1:P2}' -f (
    ([math]::Pow($marketTen / $marketToday, 0.1) - 1), ($revenueToday / $marketToday))
foreach ($outcome in $outcomes) {
    if ($null -eq $outcome.Year5) {
        '{0} {1} {2:P0} (default, revenue forecasts inapplicable)' -f $outcome.ID, $outcome.Name, $outcome.P
        continue
    }
    $growthFirstFive = [math]::Pow($outcome.Year5 / $revenueToday, 0.2) - 1
    $growthSecondFive = [math]::Pow($outcome.Year10 / $outcome.Year5, 0.2) - 1
    $growthTen = [math]::Pow($outcome.Year10 / $revenueToday, 0.1) - 1
    '{0} {1} {2:P0}: P5 and P10 ${3:N0}bn/${4:N0}bn; growth {5:P2}/{6:P2}/{7:P2}; P10 share {8:P2}' -f (
        $outcome.ID, $outcome.Name, $outcome.P, $outcome.Year5, $outcome.Year10,
        $growthFirstFive, $growthSecondFive, $growthTen, ($outcome.Year10 / $marketTen))
}
'Probability total {0:F2}' -f $total
