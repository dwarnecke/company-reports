# Report-only presentation calculations from figures already recorded in Research and Review.
# Units: USD millions except percentages and per-share values.
$ErrorActionPreference = 'Stop'

# Decimal smoke test.
[decimal]$test = ([decimal]2 + [decimal]3)
if ($test -ne 5) { throw 'Decimal smoke test failed' }

[decimal]$totalRevenue = 34639
$segments = @(
    [pscustomobject]@{ Name='Data Center'; Revenue=[decimal]16635; Prior=[decimal]12579; OperatingIncome=[decimal]3603 },
    [pscustomobject]@{ Name='Client and Gaming'; Revenue=[decimal]14550; Prior=[decimal]9649; OperatingIncome=[decimal]2855 },
    [pscustomobject]@{ Name='Embedded'; Revenue=[decimal]3454; Prior=[decimal]3557; OperatingIncome=[decimal]1243 }
)

foreach ($segment in $segments) {
    [decimal]$share = $segment.Revenue / $totalRevenue
    [decimal]$growth = $segment.Revenue / $segment.Prior - 1
    [decimal]$margin = $segment.OperatingIncome / $segment.Revenue
    '{0}: revenue share={1:P1}; revenue growth={2:P1}; operating margin={3:P1}' -f $segment.Name,$share,$growth,$margin
}

[decimal]$weighted = ([decimal]0.30 * [decimal]329.14) + ([decimal]0.43 * [decimal]165.45) + ([decimal]0.17 * [decimal]79.91) + ([decimal]0.08 * [decimal]26.67) + ([decimal]0.02 * [decimal]4.05)
'Weighted from displayed table={0:N4}; nearest whole dollar={1:N0}' -f $weighted,$weighted

