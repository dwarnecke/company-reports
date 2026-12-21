$ErrorActionPreference = 'Stop'

# Google 2009 and 2010 Forms 10-K and Alphabet 2021 Form 10-K.
# USD millions, except Ofcom market observations (GBP billions) used as a ratio.
$revenue = [decimal[]]@(16593.986,21795.550,23650.563,29321,161857,182527,257637)
$ebit = [decimal[]]@(5084.400,6631.969,8312.186,10381,34231,41224,78714)
$netIncome = [decimal[]]@(4203.720,4226.858,6520.448,8505,34343,40269,76033)
$depreciation = [decimal[]]@(807.743,1212.237,1240.030,1067,10856,12905,11555)
$amortization = [decimal[]]@(159.915,287.650,284.278,329,925,792,886)
$capex = [decimal[]]@(2402.840,2358.461,809.888,4018,23548,22281,24640)
$sbc = [decimal[]]@(868.646,1119.766,1164.054,1376,10794,12991,15376)
$acquisitions = [decimal[]]@(906.651,3320.299,108.024,1067,2515,738,2618)
$rd = [decimal[]]@(2119.985,2793.192,2843.027,3762,26018,27573,31562)
$workingCapital = [decimal[]]@(
    ([decimal]837.247+298.689-70.135-418.905-150.310-70.329),
    ([decimal]334.464+147.132+211.539-338.907-14-41.433),
    ([decimal]504.039-262.035-33.642-243.138-157.669-76.066),
    (1129+414-272-745-214-111),
    (4340+621-428-7170-1273-37),
    (6524+1330-694-5504-1639-635),
    (9095+1846-283-7304-1682-774)
)
$years = @(2007,2008,2009,2010,2019,2020,2021)
$ofcomGlobalPeak = [decimal]303
$ofcomGlobalTrough = [decimal]262
$magnaGlobalPeak = [decimal]594
$magnaGlobalTrough = [decimal]569
$quarterlyRevenue = [decimal[]]@(38944,41159,38297)
$quarterlyEbit = [decimal[]]@(9180,7977,6383)
$earlyAdRevenue = [decimal[]]@(8087,6010)
$earlyGoogleRevenue = [decimal[]]@(19.108,86.426,439.508,1465.934,3189.223)
$earlyGoogleEbit = [decimal[]]@(-14.737,10.964,186.466,342.464,640.192)

function Get-Change([decimal]$start, [decimal]$end) { $end / $start - 1 }
if ((Get-Change 100 90) -ne [decimal]-0.10) { throw 'Percentage change check failed.' }

'| Fiscal year | Revenue | EBIT | Net income | D&A incl. any grouped impairments | Capex | Working-capital investment | SBC addback | Acquisitions and intangibles | Expensed R&D |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
for ($index = 0; $index -lt $years.Count; $index++) {
    '| {0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3} | {8:N3} | {9:N3} |' -f $years[$index],($revenue[$index]/1000),($ebit[$index]/1000),($netIncome[$index]/1000),(($depreciation[$index]+$amortization[$index])/1000),($capex[$index]/1000),($workingCapital[$index]/1000),($sbc[$index]/1000),($acquisitions[$index]/1000),($rd[$index]/1000)
}
foreach ($span in @(@(1,2,3),@(4,5,6))) {
    $first,$bottom,$last = $span
    $cycleRevenue = $revenue[$first]+$revenue[$bottom]+$revenue[$last]
    $cycleIncome = $ebit[$first]+$ebit[$bottom]+$ebit[$last]
    '{0}-{1}: starting margin {2:P1}, trough-year margin {3:P1}, weighted margin {4:P1}, capex change {5:P1}' -f $years[$first],$years[$last],($ebit[$first]/$revenue[$first]),($ebit[$bottom]/$revenue[$bottom]),($cycleIncome/$cycleRevenue),(Get-Change $capex[$first] $capex[$bottom])
}
'Ofcom market change {0:P1}; MAGNA market change {1:P1}' -f (Get-Change $ofcomGlobalPeak $ofcomGlobalTrough),(Get-Change $magnaGlobalPeak $magnaGlobalTrough)
'Q2 2020 revenue YoY {0:P1}, Q1/Q2 2020 margins {1:P1}/{2:P1}, Q2 2019 margin {3:P1}' -f (Get-Change $quarterlyRevenue[0] $quarterlyRevenue[2]),($quarterlyEbit[1]/$quarterlyRevenue[1]),($quarterlyEbit[2]/$quarterlyRevenue[2]),($quarterlyEbit[0]/$quarterlyRevenue[0])
$earlyCycleRevenue = [decimal]0
$earlyCycleIncome = [decimal]0
for ($index = 0; $index -lt $earlyGoogleRevenue.Count; $index++) {
    $earlyCycleRevenue += $earlyGoogleRevenue[$index]
    $earlyCycleIncome += $earlyGoogleEbit[$index]
}
'Dotcom cycle US internet market decline {0:P1}; Google 2000 and 2002 margins {1:P1}/{2:P1}; blended FY2000-04 margin {3:P1}' -f (Get-Change $earlyAdRevenue[0] $earlyAdRevenue[1]),($earlyGoogleEbit[0]/$earlyGoogleRevenue[0]),($earlyGoogleEbit[2]/$earlyGoogleRevenue[2]),($earlyCycleIncome/$earlyCycleRevenue)
