$ErrorActionPreference = 'Stop'

# Monetary inputs are CNY million, except where explicitly marked.
$cnyPerUsd = [decimal]6.7061
$cnyPerHkd = [decimal]0.85603
$financials = [ordered]@{
    'Revenue' = @(751766,660257,609015,608579,557395)
    'Gross profit' = @(422593,349246,293109,345609,314304)
    'Operating profit (IFRS)' = @(241562,208099,160074,193798,181224)
    'Net income (consolidated)' = @(229801,196467,118048,182508,170712)
    'Net income (parent)' = @(224842,194073,115216,177727,166582)
    'Operating cash flow' = @(303052,258521,221962,156713,236577)
    'Depreciation incl. right-of-use' = @(32799,27332,26305,34763,23249)
    'Amortization incl. land-use rights' = @(33229,28881,32703,21221,24676)
    'D&A' = @((32799+33229),(27332+28881),(26305+32703),(34763+21221),(23249+24676))
    'Capex (issuer measure, excludes media)' = @(79198,76760,23893,166153,59566)
    'SBC (employee benefits, all settlements)' = @(31859,23424,22782,20228,24649)
    'SBC (equity-settled cash-flow adjustment)' = @(25660,20702,21073,16500,19738)
    'R&D expensed' = @(85747,70686,64078,82182,61983)
    'Gross interest and related expense' = @(13456,12447,11885,10018,10133)
    'Media-content amortization' = @(30323,26166,30088,18741,22510)
}
$annualWorkingCapitalCashMovements = @(
    @(-1242,-89,17007,13741,-18745,-331,6143),
    @(-1048,20,2632,10872,-6765,-363,16533),
    @(-1010,1882,5469,8044,1349,-322,3821)
)
# Inventory, receivables, current prepayments, non-current prepayments,
# then negative payables, accruals, other taxes, and current/non-current deferred revenue.
$workingCapital2026Sep = @(727,50062,160469,162901,-199176,-92438,-5474,-129400,-1994)
$workingCapital2025Sep = @(550,52357,103016,24556,-128749,-83354,-4601,-122039,-3852)
$annualCashInvestments = [ordered]@{
    'PP&E, CIP and investment property cash paid' = @(87482,62927,21008)
    'Purchased or prepaid intangibles' = @(25399,26394,26042)
    'Land-use rights cash outflow' = @(-6,6727,357)
    'Business combinations net of cash acquired' = @(11541,7847,7633)
    'New associate and joint-venture stakes' = @((24637+10),(1967+22),(5625+25))
}
$segments = @(
    @{ Name = 'VAS'; FY25Revenue = 369281; FY24Revenue = 319168; FY25Gross = 222296 },
    @{ Name = 'Marketing'; FY25Revenue = 144973; FY24Revenue = 121374; FY25Gross = 83389 },
    @{ Name = 'FinTech and Business Services'; FY25Revenue = 229435; FY24Revenue = 211956; FY25Gross = 116616 },
    @{ Name = 'Others'; FY25Revenue = 8077; FY24Revenue = 7759; FY25Gross = 292 }
)
$otherCny = [ordered]@{
    'FY25 sales and marketing' = 41727
    'FY25 G&A' = 136127
    'FY25 operating other net loss' = 3177
    'September 2026 borrowings' = 380101
    'September 2026 notes' = 159328
    'September 2026 current financial debt' = 88722
    'September 2026 gross cash and treasury deposits/products' = 525727
    'September 2026 cash equivalents' = 231717
    'September 2026 current deposits' = 215944
    'September 2026 lease liabilities' = 20210
    'September 2026 listed investees' = 505400
    'September 2026 unlisted investees' = 397200
    'September 2026 restricted cash' = 8406
    'September 2026 listed plus unlisted investment marker' = 902600
    'Q3 2026 compute prepay implied by FCF bridge' = 86000
    'Q3 2026 capex cash payments' = 65100
    'Q3 2026 media cash payments' = 4600
    'Q4 2025 capex cash payments' = 22400
    'Q4 2025 media cash payments' = 8100
    'Ximalaya gross cash consideration' = 8000
    'Ximalaya total consideration' = 14000
    'H1 2026 cash business combinations' = 6978
    'H1 2026 cash purchased intangibles' = 11547
    'H1 2026 cash PP&E and related' = 95615
    'FY25 operating companies under structure contracts gross revenue' = 430000
    'FY25 operating companies under structure contracts net assets' = 27000
}
$issuedShares = [decimal]9090558139
$trustShares = [decimal]84278228
$q3Dilution = [decimal]114000000
$repurchases = @(
    @{ Label = 'FY24'; Hkd = 112003383926.44; Shares = 307238500 },
    @{ Label = 'FY25'; Hkd = 80036299578.20; Shares = 153415000 },
    @{ Label = 'Q3 2026'; Hkd = 7000000000; Shares = 15867600 }
)
$maturityBorrowing = @(49849,26038,193268,6412)
$maturityNotes = @(14991,4321,69926,106334)
$oldFigures = [ordered]@{
    'Revenue' = @(554552,560118)
    'Operating profit' = @(110827,124656)
    'Net income (consolidated)' = @(188709,227810)
    'D&A' = @((28444+32772),(26166+31504))
    'Capex' = @(18014,33392)
    'SBC' = @(26248,22222)
    'Cash PP&E' = @(22679,29302)
    'Cash acquired intangibles' = @(27645,31159)
    'Cash acquired land rights' = @(526,1704)
    'Cash business combinations' = @(12267,21944)
    'Cash associates/JVs' = @((11602+20),(50091+364))
    'CFO' = @(146091,175186)
}
$oldCashWorkingCapital = @(@(4336,-1201,-5840,-6518,-4851,2239,-6637),@(-4026,1297,-17782,20598,-1184,-305,2293))
$quarterCashCapex = @(22400,37000,59300,65100)
$quarterCashMedia = @(8100,5900,5000,4600)
$quarterCashLease = @(2000,1800,2200,2000)

function Convert-ToUsdBillion([decimal]$cnyMillion) {
    return ($cnyMillion / $cnyPerUsd / [decimal]1000).ToString('F2')
}
function Get-Total($values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}
if ([decimal]670.61 / $cnyPerUsd -ne [decimal]100) { throw 'FX check failed' }

'Reported CNY million, followed by USD billion'
foreach ($item in $financials.GetEnumerator()) {
    $v = $item.Value
    $ttm = [decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]
    '{0}: {1} / {2} / {3} / {4} | {5}' -f $item.Key,$ttm,$v[0],$v[1],$v[2],((@($ttm,$v[0],$v[1],$v[2]) | ForEach-Object { Convert-ToUsdBillion $_ }) -join ' / ')
}
$workingCapitalProxy = (Get-Total $workingCapital2026Sep) - (Get-Total $workingCapital2025Sep)
$workingCapitalAnnual = foreach ($movements in $annualWorkingCapitalCashMovements) { -(Get-Total $movements) }
"Working capital: $workingCapitalProxy / $($workingCapitalAnnual -join ' / ') CNY million (TTM balance change proxy)"
@($workingCapitalProxy) + $workingCapitalAnnual | ForEach-Object { Convert-ToUsdBillion $_ }
foreach ($item in $annualCashInvestments.GetEnumerator()) {
    '{0}: {1}' -f $item.Key,(($item.Value | ForEach-Object { Convert-ToUsdBillion $_ }) -join ' / ')
}
foreach ($s in $segments) {
    '{0}: {1}, {2}, {3}' -f $s.Name,(Convert-ToUsdBillion $s.FY25Revenue),(Convert-ToUsdBillion $s.FY24Revenue),(Convert-ToUsdBillion $s.FY25Gross)
}
foreach ($item in $otherCny.GetEnumerator()) {
    '{0}: {1}' -f $item.Key,(Convert-ToUsdBillion $item.Value)
}
foreach ($item in $oldFigures.GetEnumerator()) {
    '2022/21 {0}: {1}' -f $item.Key,(($item.Value | ForEach-Object { Convert-ToUsdBillion $_ }) -join ' / ')
}
foreach ($movements in $oldCashWorkingCapital) {
    $investment = -(Get-Total $movements)
    "2022/21 working capital in order: $investment CNY million / $(Convert-ToUsdBillion $investment) USD billion"
}
"Trailing cash capex: $(Convert-ToUsdBillion (Get-Total $quarterCashCapex))"
"Trailing cash media: $(Convert-ToUsdBillion (Get-Total $quarterCashMedia))"
"Trailing cash leases: $(Convert-ToUsdBillion (Get-Total $quarterCashLease))"
$dilutedAds = $issuedShares - $trustShares + $q3Dilution
"Estimated diluted ADS equivalents: $dilutedAds"
foreach ($r in $repurchases) {
    $costUsd = [decimal]$r.Hkd * $cnyPerHkd / $cnyPerUsd
    '{0} buybacks: USD {1:F3} bn at USD {2:F2} per share' -f $r.Label,($costUsd / [decimal]1000000000),($costUsd / [decimal]$r.Shares)
}
for ($i = 0; $i -lt $maturityBorrowing.Count; $i++) {
    $combined = [decimal]$maturityBorrowing[$i] + [decimal]$maturityNotes[$i]
    "Maturity bucket $($i+1): $combined CNY million = $(Convert-ToUsdBillion $combined) USD billion"
}
$ttmInterest = [decimal]13456 + [decimal]10018 - [decimal]10133
'Gross interest coverage: TTM {0:F2}x, FY25 {1:F2}x, Q3 2026 {2:F2}x' -f ([decimal]254136/$ttmInterest),([decimal]241562/[decimal]13456),([decimal]59147/[decimal]3672)
