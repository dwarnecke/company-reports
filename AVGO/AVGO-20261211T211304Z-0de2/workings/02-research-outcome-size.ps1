$ErrorActionPreference = 'Stop'

# USD billions. AVGO market numerator includes qualifying legacy data center content.
$currentRevenue = [decimal]106.531
$currentChipMarket = [decimal]500
$currentQualifyingRevenue = [decimal]61
$hist = @(@{Year=2018;Revenue=20.848},@{Year=2022;Revenue=33.203},@{Year=2023;Revenue=35.819},@{Year=2024;Revenue=51.574},@{Year=2025;Revenue=63.887})
$paths = @(
    @{ID='A'; P=[decimal]0.35; AI5=187; OtherChip5=20; Software5=43; AI10=245; OtherChip10=25; Software10=50; LegacyDC10=6; Market10=1650}
    @{ID='B'; P=[decimal]0.20; AI5=295; OtherChip5=22; Software5=43; AI10=444; OtherChip10=26; Software10=50; LegacyDC10=7; Market10=2300}
    @{ID='C'; P=[decimal]0.15; AI5=107; OtherChip5=20; Software5=43; AI10=125; OtherChip10=25; Software10=50; LegacyDC10=6; Market10=1650}
    @{ID='D'; P=[decimal]0.10; AI5=187; OtherChip5=20; Software5=28; AI10=245; OtherChip10=25; Software10=25; LegacyDC10=6; Market10=1650}
    @{ID='E'; P=[decimal]0.10; AI5=58; OtherChip5=17; Software5=30; AI10=66; OtherChip10=21; Software10=38; LegacyDC10=5; Market10=780}
    @{ID='F'; P=[decimal]0.08; AI5=84; OtherChip5=18; Software5=38; AI10=106; OtherChip10=21; Software10=38; LegacyDC10=6; Market10=1300}
)
$defaultProbability=[decimal]0.02

if (([decimal]100 * [decimal]1.10 * [decimal]1.10) -ne [decimal]121) { throw 'Arithmetic check failed.' }
function Get-AnnualGrowth([decimal]$Start,[decimal]$End,[int]$Years) {
    $low=[decimal]0
    $high=[decimal]10
    for ($trial=0;$trial -lt 70;$trial++) {
        $factor=($low+$high)/2
        $test=$Start
        for ($year=1;$year -le $Years;$year++) { $test *= $factor }
        if ($test -gt $End) { $high=$factor } else { $low=$factor }
    }
    return ($low+$high)/2-1
}
$growthCheck=Get-AnnualGrowth 100 121 2
if ($growthCheck -lt [decimal]0.09999999 -or $growthCheck -gt [decimal]0.10000001) { throw 'Growth check failed.' }
'Arithmetic and growth checks passed: 100 to 121 in two years is 10% per year.'
'Today data center market share proxy: {0:P1}' -f ($currentQualifyingRevenue/$currentChipMarket)
foreach ($h in $hist) {
    'FY{0} to FY2026 CAGR: {1:P1}' -f $h.Year,(Get-AnnualGrowth ([decimal]$h.Revenue) $currentRevenue (2026-$h.Year))
}
$totalProbability=$defaultProbability
foreach ($path in $paths) {
    $totalProbability+=$path.P
    $p5=[decimal]$path.AI5+$path.OtherChip5+$path.Software5
    $p10=[decimal]$path.AI10+$path.OtherChip10+$path.Software10
    if ($path.LegacyDC10 -gt $path.OtherChip10) { throw 'Qualifying legacy data center revenue exceeds non-AI chip revenue.' }
    $share=([decimal]$path.AI10+$path.LegacyDC10)/$path.Market10
    '{0}: P5 {1}; P10 {2}; P0-P5 {3:P1}; P0-P10 {4:P1}; P5-P10 {5:P1}; P10 share {6:P1}; Market CAGR {7:P1}' -f $path.ID,$p5,$p10,(Get-AnnualGrowth $currentRevenue $p5 5),(Get-AnnualGrowth $currentRevenue $p10 10),(Get-AnnualGrowth $p5 $p10 5),$share,(Get-AnnualGrowth $currentChipMarket $path.Market10 10)
}
if ($totalProbability -ne [decimal]1) { throw 'Probability must total one.' }
'Total probability including default: {0:F2}' -f $totalProbability


