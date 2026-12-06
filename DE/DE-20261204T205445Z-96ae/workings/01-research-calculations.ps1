$ErrorActionPreference = 'Stop'

# USD millions unless stated. Deere FY2026 8-K and FY2025 10-K, statements and segments.
$recent = @(
    [pscustomobject]@{ Year=2026; Revenue=47704; PpaSales=15682; SatSales=11739; CfSales=13871; PpaProfit=1778; SatProfit=1771; CfProfit=1473; FsProfit=1129; Receivables=-389; Inventory=-362; Payables=85; LoanCollections=26216; LoanAcquisitions=25989; LeaseSales=1977; LeaseAcquisitions=2684; EquipmentCashWc=@(-375,-223,216) },
    [pscustomobject]@{ Year=2025; Revenue=45684; PpaSales=17311; SatSales=10224; CfSales=11382; PpaProfit=2671; SatProfit=1207; CfProfit=1028; FsProfit=1114; Receivables=1084; Inventory=-275; Payables=-251; LoanCollections=26480; LoanAcquisitions=26340; LeaseSales=1917; LeaseAcquisitions=2868; EquipmentCashWc=@(-91,-138,-617) },
    [pscustomobject]@{ Year=2024; Revenue=51716; PpaSales=20834; SatSales=10969; CfSales=12956; PpaProfit=4514; SatProfit=1627; CfProfit=2009; FsProfit=889; Receivables=421; Inventory=788; Payables=-1040; LoanCollections=25162; LoanAcquisitions=28816; LeaseSales=1929; LeaseAcquisitions=3162 },
    [pscustomobject]@{ Year=2023; Revenue=61251; PpaSales=26790; SatSales=13980; CfSales=14795; PpaProfit=6996; SatProfit=2472; CfProfit=2695; FsProfit=795; Receivables=-4253; Inventory=279; Payables=830; LoanCollections=23051; LoanAcquisitions=28772; LeaseSales=1981; LeaseAcquisitions=2970 }
)
# Deere historical Form 10-K segment notes. Early cycle uses the old Agriculture & Turf segment.
$old = @(
    [pscustomobject]@{ Year=2013; AgSales=29132; CfSales=5866; AgProfit=4680; CfProfit=378 },
    [pscustomobject]@{ Year=2014; AgSales=26380; CfSales=6581; AgProfit=3649; CfProfit=648 },
    [pscustomobject]@{ Year=2015; AgSales=19812; CfSales=5963; AgProfit=1649; CfProfit=528 },
    [pscustomobject]@{ Year=2016; AgSales=18487; CfSales=4900; AgProfit=1700; CfProfit=180 }
)
# Census AIES NAICS 333111 shipments (USD billions), AEM US retail, and Deere capital data.
$shipmentPairs = @(@(39.030454,24.324409),@(31.050881,30.056551),@(42.826509,39.400569))
$cash = 7211
$securities = 1324
$debt = @(15102,5503,40612)
$equipmentBorrowing = @(475,1,8840)
$equipmentCash = 5180
$interest = 2849
$preTax = 6397
$qBasic = 269.6
$qDiluted = 270.6
$priorDiluted = 293.6
$financeInterest = 2650
$financeNetIncome = 885
$financeEquity = @(7077,7069)
$financeEarningAssets = @(43573,5668,7517,44575,6831,7600)
$historicalComparisons = @(
    @('2013-16 100+ hp 2WD',37275,18542),
    @('2013-16 4WD',6908,2314),
    @('2013-16 combines',10765,3972),
    @('2013-16 production',121.3466,70.5290),
    @('2013-16 PPI December',203.700,211.800),
    @('2019-20 production',87.1114,82.7481),
    @('2019-20 PPI December',224.600,226.800),
    @('2023-25 100+ hp 2WD',27750,17648),
    @('2023-25 4WD',4564,2543),
    @('2023-25 combines',7369,3579),
    @('2023-25 production',99.2762,76.6168),
    @('2023-26 PPI October',290.984,304.457),
    @('2023-26 PPA revenue',26790,15682),
    @('2023-25 SAT revenue',13980,10224),
    @('2023-25 CF revenue',14795,11382),
    @('2024-26 Deere PP&E capex',1640,1144),
    @('2023-25 CNH agriculture revenue',18148,12390),
    @('2023-25 AGCO revenue gross of portfolio differences',14412.4,10100)
)
$pandemic = @(@(34886,3721),@(31272,3559),@(39737,6868))
$buybacks2024Quarter = @(@(877,362.97),@(515,390.00),@(651,412.74))
$buybacks2026Quarter = @(@(176,593.97),@(157,598.96))
$historicalCash = @(
    @(2013,-1510.2,-728.4,217.1,17011.7,14088.0,1216.9,936.7),
    @(2014,-749.0,-297.9,-137.1,17240.4,15319.1,1611.0,1091.5),
    @(2015,811.6,-691.4,-503.6,14996.5,14919.7,2132.1,1049.4),
    @(2016,335.2,-106.1,-155.2,13954.5,14611.4,2310.7,1256.2),
    @(2017,-839,-1305,968,15222,14671,1997,1441),
    @(2018,-1531,-1772,722,17013,15589,2054,1483),
    @(2019,-869,-780,46,18873,16706,2329,1648),
    @(2020,2009,397,-7,19965,17381,1836,1783),
    @(2021,969,-2497,1884,23653,18959,1732,2094),
    @(2022,-2483,-2091,1133,26300,20907,2654,2093)
)

# Scenario volumes and price/mix indices against FY2026. Revenue amounts in USD billions.
$acreDenominator = 4000
$scenario = @(
    [pscustomobject]@{ Id='A'; P=.65; Period=5; Units=@(1.24,1.07,1.12); Price=@(1.10,1.10,1.10); Finance=5.9; Other=1.0; Increment=0; Acres=0 },
    [pscustomobject]@{ Id='A'; P=.65; Period=10; Units=@(1.33,1.16,1.25); Price=@(1.22,1.22,1.22); Finance=7.0; Other=1.1; Increment=0; Acres=525 },
    [pscustomobject]@{ Id='B'; P=.25; Period=5; Units=@(1.30,1.10,1.15); Price=@(1.10,1.10,1.10); Finance=6.1; Other=1.0; Increment=2.0; Acres=0 },
    [pscustomobject]@{ Id='B'; P=.25; Period=10; Units=@(1.46,1.22,1.29); Price=@(1.22,1.22,1.22); Finance=7.5; Other=1.1; Increment=5.0; Acres=725 },
    [pscustomobject]@{ Id='C'; P=.08; Period=5; Units=@(1.10,1.03,1.10); Price=@(1.04,1.07,1.10); Finance=5.5; Other=.95; Increment=0; Acres=0 },
    [pscustomobject]@{ Id='C'; P=.08; Period=10; Units=@(1.05,1.07,1.22); Price=@(1.09,1.15,1.22); Finance=5.9; Other=1.0; Increment=0; Acres=350 }
)
$distressProbability = [decimal]0.02
$acresPerHectare = [decimal]2.47105381
$croplandHectaresBillion = [decimal]1.6

if ([decimal]1.10 * [decimal]1.10 -ne [decimal]1.21) { throw 'Arithmetic self-check failed' }
function Show-Percent([decimal]$value) { '{0:0.0}%' -f (100 * $value) }

$recentEquipmentProfit = [decimal]0
$recentRevenue = [decimal]0
foreach ($row in $recent) {
    $sales = [decimal]$row.PpaSales + $row.SatSales + $row.CfSales
    $profit = [decimal]$row.PpaProfit + $row.SatProfit + $row.CfProfit
    $recentEquipmentProfit += $profit
    $recentRevenue += $sales
    $wc = -([decimal]$row.Receivables + $row.Inventory + $row.Payables)
    $receivables = [decimal]$row.LoanAcquisitions - $row.LoanCollections
    $leases = [decimal]$row.LeaseAcquisitions - $row.LeaseSales
    '{0}: equipment {1}/{2} ({3}); PPA {4}; segment profit {5} ({6}); WC {7}; loan net cash reinvestment {8}; lease net cash reinvestment {9}' -f $row.Year,$profit,$sales,(Show-Percent ($profit/$sales)),(Show-Percent ([decimal]$row.PpaProfit/$row.PpaSales)),($profit+$row.FsProfit),(Show-Percent (($profit+$row.FsProfit)/$row.Revenue)),$wc,$receivables,$leases
    if ($row.EquipmentCashWc) { '  Equipment-only working capital investment: {0}' -f (-([decimal]$row.EquipmentCashWc[0] + $row.EquipmentCashWc[1] + $row.EquipmentCashWc[2])) }
}
'Recent revenue-weighted equipment margin: '+ (Show-Percent ($recentEquipmentProfit/$recentRevenue))
$olderProfit = [decimal]0
$olderSales = [decimal]0
foreach ($row in $old) {
    $sales = [decimal]$row.AgSales + $row.CfSales
    $profit = [decimal]$row.AgProfit + $row.CfProfit
    $olderProfit += $profit
    $olderSales += $sales
    '{0}: equipment margin {1}; ag margin {2}' -f $row.Year,(Show-Percent ($profit/$sales)),(Show-Percent ([decimal]$row.AgProfit/$row.AgSales))
}
'Older revenue-weighted equipment margin: '+ (Show-Percent ($olderProfit/$olderSales))
foreach ($pair in $shipmentPairs) { 'Census shipments: {0} to {1}, {2}' -f $pair[0],$pair[1],(Show-Percent ([decimal]$pair[1]/[decimal]$pair[0]-1)) }
foreach ($pair in $historicalComparisons) { '{0}: {1} to {2}, {3}' -f $pair[0],$pair[1],$pair[2],(Show-Percent ([decimal]$pair[2]/[decimal]$pair[1]-1)) }
foreach ($pair in $pandemic) { 'Pandemic equipment margin: '+ (Show-Percent ([decimal]$pair[1]/$pair[0])) }
'Pandemic revenue-weighted equipment margin 2019-20: '+ (Show-Percent (([decimal]$pandemic[0][1]+$pandemic[1][1])/([decimal]$pandemic[0][0]+$pandemic[1][0])))
foreach ($row in $historicalCash) {
    '{0}: WC {1:0.0}, loan net cash reinvestment {2:0.0}, lease net cash reinvestment {3:0.0}' -f $row[0],(-([decimal]$row[1]+[decimal]$row[2]+[decimal]$row[3])),([decimal]$row[4]-[decimal]$row[5]),([decimal]$row[6]-[decimal]$row[7])
}
$consolidatedDebt = [decimal]$debt[0] + $debt[1] + $debt[2]
$equipmentDebt = [decimal]$equipmentBorrowing[0] + $equipmentBorrowing[1] + $equipmentBorrowing[2]
'Debt consolidated {0}; equipment {1}; FS {2}; equipment less cash {3}; consolidated cash and securities {4}; consolidated pretax plus interest / interest {5:0.00}x' -f $consolidatedDebt,$equipmentDebt,($consolidatedDebt-$equipmentDebt),($equipmentDebt-$equipmentCash),($cash+$securities),(([decimal]$preTax+$interest)/$interest)
'Latest dilution proxy {0}m; decline in quarterly proxy vs FY2023 average {1}' -f $qDiluted,(Show-Percent ([decimal]$qDiluted/[decimal]$priorDiluted-1))
'Equipment segment EBIT coverage proxy, before corporate costs: {0:0.00}x' -f ([decimal]5022/388)
'Financial Services segment coverage proxy {0:0.00}x; ROE {1}' -f (([decimal]$recent[0].FsProfit+$financeInterest)/$financeInterest),(Show-Percent ([decimal]$financeNetIncome/(([decimal]$financeEquity[0]+$financeEquity[1])/2)))
$assets = [decimal]0
foreach ($asset in $financeEarningAssets) { $assets += [decimal]$asset }
'Financial Services external revenue / average consolidated receivables and lease assets: '+ (Show-Percent ([decimal]5502/($assets/2)))
foreach ($quarter in @(,$buybacks2024Quarter; ,$buybacks2026Quarter)) {
    $cost = [decimal]0
    $shares = [decimal]0
    foreach ($month in $quarter) {
        $shares += [decimal]$month[0]
        $cost += [decimal]$month[0] * [decimal]$month[1]
    }
    'Quarterly buybacks, {0} thousand shares at a weighted USD {1:0.00}' -f $shares,($cost/$shares)
}
'FAO approximately {0:0.00}bn equivalent acres' -f ($croplandHectaresBillion*$acresPerHectare)
$probability = $distressProbability
foreach ($row in $scenario) {
    $ppa = [decimal]$recent[0].PpaSales / 1000 * [decimal]$row.Units[0] * [decimal]$row.Price[0]
    $sat = [decimal]$recent[0].SatSales / 1000 * [decimal]$row.Units[1] * [decimal]$row.Price[1]
    $cf = [decimal]$recent[0].CfSales / 1000 * [decimal]$row.Units[2] * [decimal]$row.Price[2]
    $total = $ppa + $sat + $cf + [decimal]$row.Finance + [decimal]$row.Other + [decimal]$row.Increment
    '{0} P{1}: PPA {2:0.00}, SAT {3:0.00}, CF {4:0.00}, finance {5:0.00}, other {6:0.00}, incremental technology {7:0.00}, total {8:0.00}' -f $row.Id,$row.Period,$ppa,$sat,$cf,$row.Finance,$row.Other,$row.Increment,$total
    if ($row.Period -eq 10) {
        $probability += [decimal]$row.P
        '  Area share {0}' -f (Show-Percent ([decimal]$row.Acres/$acreDenominator))
    }
}
if ($probability -ne 1) { throw 'Probabilities must sum to one' }
"Probability total: $probability"
