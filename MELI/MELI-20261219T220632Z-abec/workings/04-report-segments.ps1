Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

# MercadoLibre FY2025 Form 10-K, geographic segment tables. USD millions.
$consolidatedRevenue = 28893d
$segments = @(
    @{ Name='Brazil'; Revenue=15201d; Prior=11406d; Contribution=2075d },
    @{ Name='Mexico'; Revenue=6475d; Prior=4664d; Contribution=1171d },
    @{ Name='Argentina'; Revenue=5962d; Prior=3818d; Contribution=2481d },
    @{ Name='Other countries'; Revenue=1255d; Prior=889d; Contribution=176d }
)
$unallocated=-2702d
$consolidatedOperatingIncome=3201d

if (121d/(1.10d*1.10d) -ne 100d) { throw 'Decimal arithmetic failed' }
$totalRevenue=0d
$totalContribution=0d
foreach ($segment in $segments) {
    $totalRevenue += $segment.Revenue
    $totalContribution += $segment.Contribution
    '{0}: Revenue share {1:P1}; growth {2:P1}; operating contribution USD {3:F2}bn; margin {4:P1}' -f $segment.Name,($segment.Revenue/$consolidatedRevenue),($segment.Revenue/$segment.Prior-1d),($segment.Contribution/1000d),($segment.Contribution/$segment.Revenue)
}
if ($totalRevenue -ne $consolidatedRevenue -or $totalContribution+$unallocated -ne $consolidatedOperatingIncome) { throw 'Segment totals do not reconcile' }
'Unallocated USD {0:F2}bn' -f ($unallocated/1000d)
