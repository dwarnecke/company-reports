$ErrorActionPreference = 'Stop'
$openingRevenue = 713.163d
$segments = @(
    @{ Name='Walmart U.S.'; Current=485.599d; Prior=465.009d; Op=25.158d }
    @{ Name='Walmart International'; Current=131.988d; Prior=123.363d; Op=5.103d }
    @{ Name='Sam’s Club U.S.'; Current=95.540d; Prior=92.561d; Op=2.442d }
)
$outcomes = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json') | ConvertFrom-Json
[decimal]$value = 0d
[decimal]$sum = 0d
foreach ($item in $outcomes) {
    $value += [decimal]$item.probability * [decimal]$item.fair_value
    $sum += [decimal]$item.probability
}
if ($sum -ne 1d -or $value -ne 43.2411d) { throw 'Outcome table failed validation.' }
foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment = $segment.Name
        RevenueShare = '{0:P1}' -f ($segment.Current / $openingRevenue)
        RevenueGrowth = '{0:P1}' -f ($segment.Current / $segment.Prior - 1d)
        OperatingMargin = '{0:P1}' -f ($segment.Op / $segment.Current)
    }
}
[pscustomobject]@{ WeightedValue=$value; ProbabilitySum=$sum; MarketReturn=0.035d+0.05d }
