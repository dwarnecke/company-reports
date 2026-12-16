$ErrorActionPreference = 'Stop'

# USD millions. Fiscal years end December 31. Interim values cover nine months.
# Sources: GE Vernova 2025 and 2024 Forms 10-K, 3Q 2026 Form 10-Q,
# and May 2024 S-1/A for pre-spin equity compensation.
$periods = @(
    @{ Name='FY25'; Revenue=38068; Equipment=20934; Service=17134; EBIT=1388; Net=4879; ParentNet=4884; PPD=615; IntangibleAmort=238; Capex=1277; Receivables=-1928; Inventory=-1433; ContractAssets=-456; Payables=-105; Advances=8019; SBC=257; RD=1197; CFO=4987; EquityInvest=87; BusinessSales=60 },
    @{ Name='FY24'; Revenue=34935; Equipment=18952; Service=15983; EBIT=471; Net=1559; ParentNet=1552; PPD=895; IntangibleAmort=277; Capex=883; Receivables=-1297; Inventory=-641; ContractAssets=-409; Payables=667; Advances=2799; SBC=(155+34); RD=982; CFO=2583; EquityInvest=114; BusinessSales=813 },
    @{ Name='FY23'; Revenue=33239; Equipment=18258; Service=14981; EBIT=-923; Net=-474; ParentNet=-438; PPD=724; IntangibleAmort=240; Capex=744; Receivables=-839; Inventory=-240; ContractAssets=113; Payables=-716; Advances=2812; SBC=118; RD=896; CFO=1186; EquityInvest=83; BusinessSales=0 },
    @{ Name='FY22'; Revenue=29654; Equipment=15819; Service=13835; EBIT=-2881; Net=-2722; ParentNet=-2736; PPD=779; IntangibleAmort=1018; Capex=513; Receivables=(-870-4); Inventory=-949; ContractAssets=353; Payables=(643+124); Advances=1282; SBC=123; RD=979; CFO=-114; EquityInvest=393; BusinessSales=0 },
    @{ Name='9M26'; Revenue=33084; Equipment=20053; Service=13031; EBIT=2227; Net=6687; ParentNet=6704; PPD=548; IntangibleAmort=650; Capex=1430; Receivables=-1667; Inventory=-2052; ContractAssets=-345; Payables=1522; Advances=19511; SBC=194; RD=996; CFO=16737; EquityInvest=39; BusinessSales=600; Acquisitions=4877 },
    @{ Name='9M25'; Revenue=27112; Equipment=14971; Service=12141; EBIT=787; Net=1209; ParentNet=1220; PPD=446; IntangibleAmort=177; Capex=606; Receivables=563; Inventory=-1047; ContractAssets=-656; Payables=566; Advances=2419; SBC=180; RD=832; CFO=2508; EquityInvest=57; BusinessSales=60; Acquisitions=164 }
)
$sharesSeptember = [decimal]264.677066
$octoberRepurchases = [decimal]1.4
$potentialDilution = [decimal]3
$notePrincipals = [decimal[]]@(600,1000,1000)
$noteCoupons = [decimal[]]@('0.04250','0.04875','0.05500')
$powerFY25 = [decimal[]]@(2902,467)
$windFY25 = [decimal[]]@(-598,228)
$gridFY25 = [decimal[]]@(1433,95)

$testDenominator = [decimal]1
foreach ($year in 1..2) { $testDenominator *= [decimal]1.10 }
if ([decimal]121 / $testDenominator -ne 100) { throw 'Decimal discount check failed.' }
'Decimal check: 121 / (1.10 x 1.10) = 100'

$ttm = @{ Name='TTM' }
foreach ($label in $periods[0].Keys) {
    if ($label -eq 'Name') { continue }
    $ttm[$label] = [decimal]$periods[0][$label] + [decimal]$periods[4][$label] - [decimal]$periods[5][$label]
}
$ttm['Acquisitions'] = $null
foreach ($period in @($ttm) + $periods) {
    $wc = -([decimal]$period.Receivables + $period.Inventory + $period.ContractAssets + $period.Payables + $period.Advances)
    $da = [decimal]$period.PPD + $period.IntangibleAmort
    $fcf = [decimal]$period.CFO - $period.Capex
    '{0}: Revenue {1}; Eqpt {2}; Service {3}; EBIT {4}; Net {5}; Parent net {6}; D&A {7}; Capex {8}; NWC investment {9}; Contract liabilities cash flow {10}; SBC {11}; R&D {12}; CFO {13}; FCF {14}; Equity-method buys {15}; Business sale cash {16}' -f $period.Name,$period.Revenue,$period.Equipment,$period.Service,$period.EBIT,$period.Net,$period.ParentNet,$da,$period.Capex,$wc,$period.Advances,$period.SBC,$period.RD,$period.CFO,$fcf,$period.EquityInvest,$period.BusinessSales
}
$coupon = [decimal]0
for ($i=0; $i -lt $notePrincipals.Length; $i++) { $coupon += $notePrincipals[$i] * $noteCoupons[$i] }
$pointShares = $sharesSeptember - $octoberRepurchases + $potentialDilution
$segmentProxy = @($powerFY25[0]-$powerFY25[1]; $windFY25[0]-$windFY25[1]; $gridFY25[0]-$gridFY25[1])
$unallocated = [decimal]$periods[0].EBIT - ($segmentProxy[0] + $segmentProxy[1] + $segmentProxy[2])
'Diluted shares proxy (millions): {0:N3}; annual senior-note coupons: {1:N2}; EBIT/coupons: {2:N2}x' -f $pointShares,$coupon,($ttm.EBIT/$coupon)
'Segment EBIT proxies Power/Wind/Electrification/unallocated: {0}, {1}, {2}, {3}' -f $segmentProxy[0],$segmentProxy[1],$segmentProxy[2],$unallocated
'FY25 average repurchase cost: {0:N0}; 9M26 average repurchase cost: {1:N0}; year-end 2024 to October proxy share decline: {2:P1}' -f ([decimal]3316/[decimal]8.2),([decimal]5296/6),(1-($sharesSeptember-$octoberRepurchases)/[decimal]275.880314)
