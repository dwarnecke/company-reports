$ErrorActionPreference = 'Stop'
# SAP Investor Relations 2026 repurchase table, Tranche 2. Date | trade shares | EUR consideration.
$rows = @(
    '2026-07-27|79424|11501850.10'
    '2026-07-28|130261|19982480.29'
    '2026-07-29|647000|103902377.00'
    '2026-07-30|657253|104181698.83'
    '2026-07-31|670492|104750227.62'
    '2026-08-03|711000|117357304.50'
    '2026-08-04|616250|102267550.25'
    '2026-08-05|694655|118391788.29'
    '2026-08-06|729903|124443206.20'
    '2026-08-07|142291|25137398.41'
    '2026-08-10|10000|1779882.00'
    '2026-08-11|10000|1810825.00'
    '2026-08-12|10000|1777853.00'
    '2026-08-13|10000|1773020.00'
    '2026-08-14|10000|1826065.00'
    '2026-08-17|10000|1790935.00'
    '2026-08-18|10000|1818812.00'
    '2026-08-19|10000|1831966.00'
    '2026-08-20|10000|1849027.00'
    '2026-08-21|10000|1855804.00'
    '2026-08-24|10000|1867849.00'
    '2026-08-25|10000|1857071.00'
    '2026-08-26|638365|114653545.83'
    '2026-08-27|8218|1522680.35'
    '2026-08-28|10000|1897781.00'
    '2026-08-31|10000|1899602.00'
    '2026-09-01|10000|1858182.00'
    '2026-09-02|10000|1825625.00'
    '2026-09-03|10000|1855827.00'
    '2026-09-04|536917|100480419.21'
    '2026-09-07|330855|60233112.23'
    '2026-09-08|416952|75742999.98'
    '2026-09-09|10000|1844730.00'
    '2026-09-10|530250|94429253.10'
    '2026-09-11|535800|94711544.28'
    '2026-09-14|10000|1850371.00'
    '2026-09-15|10000|1854025.00'
    '2026-09-16|10000|1851634.00'
    '2026-09-17|10000|1870775.00'
    '2026-09-18|10000|1851785.00'
    '2026-09-21|10000|1842794.00'
    '2026-09-22|10000|1843709.00'
    '2026-09-23|10000|1853608.00'
    '2026-09-24|550000|100981100.00'
    '2026-09-25|10000|1847390.00'
    '2026-09-28|10000|1829067.00'
    '2026-09-29|10000|1852021.00'
    '2026-09-30|10000|1841113.00'
    '2026-10-01|10000|1866261.00'
    '2026-10-02|10000|1862771.00'
    '2026-10-05|10000|1863214.00'
    '2026-10-06|10000|1888545.00'
    '2026-10-07|10000|1873055.00'
    '2026-10-08|10000|1877576.00'
    '2026-10-09|10000|1913519.00'
    '2026-10-12|10000|1938202.00'
    '2026-10-13|10000|1960188.00'
    '2026-10-14|10000|1976736.00'
    '2026-10-15|8222|1638980.88'
    '2026-10-16|10000|2020080.00'
    '2026-10-19|10000|1993506.00'
    '2026-10-20|10000|2015686.00'
    '2026-10-21|10000|2058571.00'
    '2026-10-22|2848|590704.82'
    '2026-10-23|10000|2134734.00'
    '2026-10-26|10000|2148032.00'
    '2026-10-27|10000|2140349.00'
    '2026-10-28|10000|2119346.00'
    '2026-10-29|10000|2093269.00'
    '2026-10-30|10000|2124310.00'
    '2026-11-02|10000|2095977.00'
    '2026-11-03|429395|87766835.12'
    '2026-11-04|6017|1266715.69'
    '2026-11-05|10000|2176284.00'
    '2026-11-06|10000|2102437.00'
    '2026-11-09|10000|2136296.00'
    '2026-11-10|10000|2106190.00'
    '2026-11-11|10000|2102819.00'
    '2026-11-12|10000|2106310.00'
    '2026-11-13|10000|2135620.00'
    '2026-11-16|10000|2134827.00'
    '2026-11-17|419163|84955663.43'
    '2026-11-18|495000|97994358.00'
    '2026-11-19|506700|95396561.01'
    '2026-11-20|507300|93339750.36'
)
$studyFx = [decimal]'1.0894'
$modelCashEURm = [decimal]'521.90732230'
$windowEndShares = [decimal]'1154.2'
$beforeQuarterShares = [decimal]16280097
$reportedSeptemberProgramTotal = [decimal]25205983
$publishedTrancheTotal = [decimal]11590531
$adrMillions = [decimal]'1149.609469'
# SAP audited FY25, FY24 capital components excluding non-operating balances.
# Source: audited balance sheet and income statement, and Notes B.4 and C.5.
[decimal[]]$capital2024 = 31264,2706,4493,6774,2682,209,3990,-1988,-5537,-716,-5978,
    -10,-749,-494,-88,707,359,2674,-585,-512,-326,19
[decimal[]]$capital2025 = 29014,2282,4497,6675,3212,218,4419,-2431,-4849,-537,-6581,
    -2,-524,-550,-144,598,244,2163,-968,-562,-72,19
[decimal]$closing2024 = [decimal]34176 * [decimal]'.03'
[decimal]$closing2025 = [decimal]36800 * [decimal]'.03'
foreach ($component in $capital2024) { $closing2024 += $component }
foreach ($component in $capital2025) { $closing2025 += $component }
if (([decimal]'1.25' + [decimal]'0.75') -ne [decimal]2) { throw 'Known sum failed' }
[decimal]$allShares = 0
[decimal]$postQuarterShares = 0
[decimal]$postQuarterEUR = 0
[decimal]$weightedRepurchases = 0
$quarterEndExclusive = [datetime]'2026-10-01'
$quarterLength = ($quarterEndExclusive - [datetime]'2026-07-01').Days
foreach ($line in $rows) {
    $tradeDate, $sharesText, $costText = $line.Split('|')
    $tradeShares = [decimal]$sharesText
    $allShares += $tradeShares
    if ([datetime]$tradeDate -ge $quarterEndExclusive) {
        $postQuarterShares += $tradeShares
        $postQuarterEUR += [decimal]$costText
    } else {
        $weightedRepurchases += $tradeShares * ($quarterEndExclusive - [datetime]$tradeDate).Days
    }
}
if ($allShares -ne $publishedTrancheTotal -or
    $allShares - $postQuarterShares + $beforeQuarterShares -ne $reportedSeptemberProgramTotal) {
    throw 'Share table does not reconcile to both issuer totals'
}
'Tranche 2 total shares {0:F0}; post-quarter shares {1:F0}' -f $allShares,$postQuarterShares
'Post-quarter cost EUR {0:F2}; USD {1:F2}' -f $postQuarterEUR,($postQuarterEUR*$studyFx)
'Change to equity value per ADR with exact cost, if any: {0:F12}' -f (
    (($modelCashEURm - $postQuarterEUR/1000000)*$studyFx)/$adrMillions)
'Independent Q3 time-weighted basic share proxy (millions), trade-date timing and no stock awards: {0:F5}' -f
    ($windowEndShares - $weightedRepurchases / $quarterLength / 1000000)
'Reported-EBIT after-tax ROIC: FY24 closing {0:P4}; FY25 average {1:P4}' -f (
    ([decimal]4665*(1-[decimal]'.339'))/$closing2024
),(([decimal]9617*(1-[decimal]'.287'))/(($closing2024+$closing2025)/2))
'A USD 1bn opening asset error changes each going-concern ADR by USD {0:F6} and weighted ADR by USD {1:F6}' -f
    ([decimal]1000/$adrMillions),([decimal]990/$adrMillions)
