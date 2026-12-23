$ErrorActionPreference = 'Stop'

# Historical revenues in USD billions and closings in millions.
$fy20Revenue = 22.488854
$fy22Revenue = 33.671010
$fy25Revenue = 34.186934
$fy26Revenue = 30.251613
$fy26HomeSalesRevenue = 28.941094
$fy26Closings = 0.077670
$fy26DeliveredPrice = 374000
$fy22Closings = 0.066399
$market2025All = 4.739
$market2025New = 0.679
$marketTodayAll = 4.589
$marketTodayNew = 0.634

# Revenue and transaction volume anchors are research judgments. The blended
# home price is an implication of the revenue, volume and trailing sales mix.
$outcomes = @(
    @{ Id = 'A'; Probability = 0.55; Revenue5 = 35; Revenue10 = 44; AllMarket10 = 5.25; NewMarket10 = 0.80; Closings10 = 0.093 },
    @{ Id = 'B'; Probability = 0.20; Revenue5 = 41; Revenue10 = 55; AllMarket10 = 5.25; NewMarket10 = 0.80; Closings10 = 0.120 },
    @{ Id = 'C'; Probability = 0.15; Revenue5 = 27; Revenue10 = 33; AllMarket10 = 4.45; NewMarket10 = 0.66; Closings10 = 0.077 },
    @{ Id = 'D'; Probability = 0.08; Revenue5 = 29; Revenue10 = 36; AllMarket10 = 5.25; NewMarket10 = 0.80; Closings10 = 0.080 },
    @{ Id = 'E'; Probability = 0.02 }
)

function Get-Cagr($Initial, $Final, $Years) {
    [math]::Pow($Final / $Initial, 1.0 / $Years) - 1
}

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.Probability
    if ($probability -lt 0.01 -or ($probability -ge 0.10 -and $probability % 0.05 -ne 0)) { throw "Invalid probability for $($outcome.Id)" }
    $probabilitySum += $probability
}
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to exactly 1.' }
"Probability sum: {0:N2}" -f $probabilitySum
"Historical revenue CAGR from FY20 / FY22 / FY25: {0:P2} / {1:P2} / {2:P2}; FY22-26 deliveries CAGR: {3:P2}" -f (Get-Cagr $fy20Revenue $fy26Revenue 6), (Get-Cagr $fy22Revenue $fy26Revenue 4), (Get-Cagr $fy25Revenue $fy26Revenue 1), (Get-Cagr $fy22Closings $fy26Closings 4)
"Today all / new share: {0:P2} / {1:P2}; FY25-26 all / new market change: {2:P2} / {3:P2}" -f ($fy26Closings / $marketTodayAll), ($fy26Closings / $marketTodayNew), (Get-Cagr $market2025All $marketTodayAll 1), (Get-Cagr $market2025New $marketTodayNew 1)
$homeSalesMix = $fy26HomeSalesRevenue / $fy26Revenue
foreach ($outcome in $outcomes) {
    if ($outcome.ContainsKey('Revenue10')) {
        $impliedPrice = $outcome.Revenue10 / $outcome.Closings10 * $homeSalesMix * 1000
        "{0} revenue CAGR 0-5 / 5-10 / 0-10: {1:P2} / {2:P2} / {3:P2}; all / new market CAGR: {4:P2} / {5:P2}" -f $outcome.Id, (Get-Cagr $fy26Revenue $outcome.Revenue5 5), (Get-Cagr $outcome.Revenue5 $outcome.Revenue10 5), (Get-Cagr $fy26Revenue $outcome.Revenue10 10), (Get-Cagr $marketTodayAll $outcome.AllMarket10 10), (Get-Cagr $marketTodayNew $outcome.NewMarket10 10)
        "  All / new share: {0:P2} / {1:P2}; implied home price {2:C0}; closing / price CAGR {3:P2} / {4:P2}" -f ($outcome.Closings10 / $outcome.AllMarket10), ($outcome.Closings10 / $outcome.NewMarket10), $impliedPrice, (Get-Cagr $fy26Closings $outcome.Closings10 10), (Get-Cagr $fy26DeliveredPrice $impliedPrice 10)
    }
}
