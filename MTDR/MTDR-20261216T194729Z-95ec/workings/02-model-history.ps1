$ErrorActionPreference = 'Stop'

# Company filings, millions of USD, rates expressed as decimals.
$normalTax = [decimal]0.24
$capital = [ordered]@{
    '2022'=@(3317.091,0,465,695.245)
    '2023'=@(4127.688,500,522,1184.627)
    '2024'=@(5457.432,595.5,615,2114.908)
    '2025'=@(5996.652,398,883,2121.102)
    TTM=@(6415.262,951,1002,2367.642,647.266,23.316,2.288)
}
$income = [ordered]@{
    '2023'=@(1209.322,-9.575,-1.261)
    '2024'=@(1434.698,12.724,13.299)
    '2025'=@(1226.542,21.679,18.084)
    TTM=@(1220.773,-239.079,-207.370)
}
$plan24Oil = [decimal]99.808
$actual25Oil = [decimal]119.723
$planned26Oil = [decimal]129
$wells25 = [decimal]129.4
$wells26 = [decimal]112.6
$startingRetention = [decimal]0.79
$preservedLoans = @([decimal]2.25,[decimal]0.17,[decimal]2.40,[decimal]0.025604)
$jvBalance = [decimal]1.692
$jvShare = [decimal]0.51
$FY25PurchasedLand = [decimal]339.126
$FY25Production = [decimal]75.581
$FY24PurchasedLand = [decimal]454.443
$FY24Production = [decimal]62.495
$FY23PurchasedLand = [decimal]187.655
$FY23Production = [decimal]48.112
$cashTaxes = @([decimal]4.597,[decimal]30.004,[decimal]50.500,[decimal]-26.822)
$pretax = @([decimal]1096.385,[decimal]1263.707,[decimal]1033.444,[decimal]780.634)
$historyLabels = @('2023','2024','2025','9M2026')

function Get-Sum($Values) {
    [decimal]$sum = 0
    foreach ($v in $Values) { $sum += [decimal]$v }
    return $sum
}
if ((Get-Sum @([decimal]1.25,[decimal]-0.25,[decimal]0.01)) -ne 1.01) { throw 'Decimal check failed.' }

$sequence = @('2022','2023','2024','2025','TTM')
'Period | normalized unhedged EBIT, USD m | average invested capital, USD m | ROIC'
for ($i=1; $i -lt $sequence.Count; $i++) {
    $year = $sequence[$i]
    $a = $income[$year]
    [decimal]$ebit = [decimal]$a[0] - [decimal]$a[1] - [decimal]$a[2]
    [decimal]$avg = ((Get-Sum $capital[$sequence[$i-1]])+(Get-Sum $capital[$year]))/2
    '{0} | {1:F3} | {2:F3} | {3:P2}' -f $year,$ebit,$avg,($ebit*(1-$normalTax)/$avg)
}
for ($i=0; $i -lt $cashTaxes.Count; $i++) {
    '{0} paid USD {1:F3}m, {2:P2} of consolidated pretax' -f $historyLabels[$i],$cashTaxes[$i],($cashTaxes[$i]/$pretax[$i])
}
'Cohort contribution checks 2025 {0:F4} and 2026 {1:F4} kb/d per net well' -f (($actual25Oil-$startingRetention*$plan24Oil)/$wells25),(($planned26Oil-$startingRetention*$actual25Oil)/$wells26)
'Cash land cost per produced BOE 2023 {0:F2}, 2024 {1:F2}, 2025 {2:F2}' -f ($FY23PurchasedLand/$FY23Production),($FY24PurchasedLand/$FY24Production),($FY25PurchasedLand/$FY25Production)
'Post-transaction model common debt USD {0:F6}bn' -f ($preservedLoans[0]-$preservedLoans[1]+$preservedLoans[2]+$preservedLoans[3]+$jvBalance*$jvShare)
