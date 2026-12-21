$ErrorActionPreference = 'Stop'

# USD billions unless the variable names indicate euros or Canadian dollars.
# ECB December 18, 2026, and Alphabet September 2026 10-Q and November 8-Ks.
$usdPerEuro = [decimal]1.0704
$cadPerEuro = [decimal]1.5453
$euroNotes = [decimal]6
$cadNotes = [decimal]6
$septemberDebtFace = [decimal]127.485
$septemberDebtLong = [decimal]125.102
$septemberDebtCurrent = [decimal]1.016
$waymoLoan = [decimal]5
$cashAndSecurities = [decimal]265.098
$restrictedSpaceX = [decimal]75.2
$marketableEquities = [decimal]90.384
$capexNineMonths = [decimal]131.953
$capexGuidanceLow = [decimal]195
$capexGuidanceHigh = [decimal]205
$ttmCapex = [decimal]159.804
$ttmRevenue = [decimal]471.098
$fy25Capex = [decimal]91.447
$fy25Revenue = [decimal]402.836
$fy23Capex = [decimal]32.251
$fy23Revenue = [decimal]307.394
$fy25TAC = [decimal]59.926
$fy25AdRevenue = [decimal]294.691
$equitySecurityClassA = [decimal]5888
$dec2022Basic = [decimal]12849
$dec2025Basic = [decimal]12088
$oct2026Basic = [decimal]12294
$fy24EBIT = [decimal]112.390
$fy25EBIT = [decimal]129.039
$fy24PPE = [decimal]171.036
$fy25PPE = [decimal]246.597
$historicalCash = @(
    @{ Year=2008; Dep=1212; Amort=288; WC=-334,-147,-212,339,14,41 }
    @{ Year=2009; Dep=1240; Amort=284; WC=-504,262,34,243,158,76 }
    @{ Year=2010; Dep=1067; Amort=329; WC=-1129,-414,272,745,214,111 }
    @{ Year=2019; Dep=10856; Amort=925; WC=-4340,-621,428,7170,1273,37 }
    @{ Year=2020; Dep=12905; Amort=792; WC=-6524,-1330,694,5504,1639,635 }
    @{ Year=2021; Dep=11555; Amort=886; WC=-9095,-1846,283,7304,1682,774 }
)
$cycle = @(
    @{ Name='Dot-com'; PeakRevenue=[decimal]19.108; PeakEBIT=[decimal]-14.737; TroughRevenue=[decimal]347.848; TroughEBIT=[decimal]186.466; ExtraRevenue=[decimal]86.426; ExtraEBIT=[decimal]10.964 }
    @{ Name='GFC'; PeakRevenue=[decimal]21796; PeakEBIT=[decimal]6632; TroughRevenue=[decimal]23651; TroughEBIT=[decimal]8312; ExtraRevenue=[decimal]29321; ExtraEBIT=[decimal]10381 }
    @{ Name='Pandemic Q2 comparison'; PeakRevenue=[decimal]38944; PeakEBIT=[decimal]9180; TroughRevenue=[decimal]38297; TroughEBIT=[decimal]6383; ExtraRevenue=[decimal]0; ExtraEBIT=[decimal]0 }
    @{ Name='Pandemic annual'; PeakRevenue=[decimal]161857; PeakEBIT=[decimal]34231; TroughRevenue=[decimal]182527; TroughEBIT=[decimal]41224; ExtraRevenue=[decimal]257637; ExtraEBIT=[decimal]78714 }
)

if (([decimal]1.5 * [decimal]4) -ne [decimal]6) { throw 'Known decimal product failed.' }

$usdPerCad = $usdPerEuro / $cadPerEuro
$newNotesUsd = $euroNotes * $usdPerEuro + $cadNotes * $usdPerCad
'USD per CAD: {0:F7}; November EUR {1:F3}, CAD {2:F3}, total {3:F3}' -f $usdPerCad,($euroNotes*$usdPerEuro),($cadNotes*$usdPerCad),$newNotesUsd
'Disclosed debt face plus announced new borrowings {0:F3}; September carrying amount plus new gross principal {1:F3}' -f ($septemberDebtFace+$newNotesUsd+$waymoLoan),($septemberDebtLong+$septemberDebtCurrent+$newNotesUsd+$waymoLoan)
'Cash and marketable securities excluding disclosed restricted SpaceX {0:F3}' -f ($cashAndSecurities-$restrictedSpaceX)
'Cash and marketable debt excluding all marketable equity {0:F3}' -f ($cashAndSecurities-$marketableEquities)
'Implied Q4 cash capex from company guidance {0:F3}-{1:F3}' -f ($capexGuidanceLow-$capexNineMonths),($capexGuidanceHigh-$capexNineMonths)
'Cash capex / revenue FY23, FY25, TTM (%): {0:F2} | {1:F2} | {2:F2}' -f (100*$fy23Capex/$fy23Revenue),(100*$fy25Capex/$fy25Revenue),(100*$ttmCapex/$ttmRevenue)
'FY25 TAC / gross ad revenue {0:F2}%' -f (100*$fy25TAC/$fy25AdRevenue)
'Share count reduction FY22 to FY25 {0:F2}%; increase FY25 to October 2026 {1:F2}%; outstanding Class A {2}m' -f (100*($dec2022Basic-$dec2025Basic)/$dec2022Basic),(100*($oct2026Basic-$dec2025Basic)/$dec2025Basic),$equitySecurityClassA
'FY24-to-FY25 change in EBIT over change in net PP&E: {0:F2}%' -f (100*($fy25EBIT-$fy24EBIT)/($fy25PPE-$fy24PPE))

foreach ($period in $historicalCash) {
    $workingCapital = [decimal]0
    foreach ($component in $period.WC) { $workingCapital -= [decimal]$component }
    'FY{0} reported depreciation and amortization (+ reported impairment if grouped), operating working-capital use ($m): {1} | {2}' -f $period.Year,([decimal]$period.Dep+[decimal]$period.Amort),$workingCapital
}

foreach ($episode in $cycle) {
    $peakMargin = $episode.PeakEBIT / $episode.PeakRevenue
    $troughMargin = $episode.TroughEBIT / $episode.TroughRevenue
    $cycleMargin = ($episode.PeakEBIT+$episode.TroughEBIT+$episode.ExtraEBIT) / ($episode.PeakRevenue+$episode.TroughRevenue+$episode.ExtraRevenue)
    '{0}: peak {1:F2}%, trough {2:F2}%, revenue-weighted window {3:F2}%' -f $episode.Name,(100*$peakMargin),(100*$troughMargin),(100*$cycleMargin)
}
