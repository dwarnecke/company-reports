$ErrorActionPreference = 'Stop'

# USD millions. Working-capital components use the signs in the cash flow statement.
$periods = @(
    @{ Year=2018; Revenue=20848; EBIT=5135; Amort=3566; Dep=515; WC=@(-652,417,-325,6,369) }
    @{ Year=2019; Revenue=22597; EBIT=3444; Amort=5239; Dep=569; WC=@(486,250,-42,-294,-283) }
    @{ Year=2020; Revenue=23888; EBIT=4014; Amort=6335; Dep=570; WC=@(981,-31,-3,217,331) }
    @{ Year=2021; Revenue=27450; EBIT=8519; Amort=5502; Dep=539; WC=@(210,-294,243,186,-177) }
    @{ Year=2022; Revenue=33203; EBIT=14225; Amort=4455; Dep=529; WC=@(-870,-627,-79,136,222) }
    @{ Year=2023; Revenue=35819; EBIT=16207; Interest=1622; Amort=3333; Dep=502; WC=@(-187,27,209,-279,-628) }
    @{ Year=2024; Revenue=51574; EBIT=13463; Interest=3953; Amort=9417; Dep=593; WC=@(2327,150,121,78,-5323) }
    @{ Year=2025; Revenue=63887; EBIT=25484; Interest=3210; Amort=8201; Dep=574; WC=@(-2717,-510,-118,300,-1837) }
    @{ Year=2026; Revenue=106531; EBIT=54742; Interest=3005; Amort=8089; Dep=669; WC=@(-12743,-3463,4475,-392,-4158) }
)
$operatingCycles = @(@(2018,2019),@(2022,2023))
$repurchases = @(@{Year=2023; Cash=5824; Shares=91},@{Year=2024; Cash=7176; Shares=67},@{Year=2025; Cash=2450; Shares=16},@{Year=2026; Cash=8450; Shares=25})
$pointBasic= [decimal]4779 # Replace with reported point-in-time count if a closer count is published
$q4WeightedBasic=[decimal]4779
$q4WeightedDiluted=[decimal]4882
$yearEndCash=[decimal]28624
$carryingDebt=[decimal]57223
$principalAtQ3=[decimal]61079
$q4PrincipalPaid=[decimal]2252

if (([decimal]100 * [decimal]1.10 * [decimal]1.10) -ne [decimal]121) { throw 'Arithmetic check failed.' }
'Arithmetic check: 100 times 1.10 times 1.10 = 121'
foreach ($p in $periods) {
    $wc = [decimal]0
    foreach ($x in $p.WC) { $wc -= [decimal]$x }
    $coverage = if ($p.Interest) { '{0:F2}' -f ([decimal]$p.EBIT / $p.Interest) } else { 'n/a' }
    '{0}: D&A {1}; working capital invested {2}; EBIT margin {3:F2}%; EBIT coverage {4}' -f $p.Year,([decimal]$p.Amort+$p.Dep),$wc,([decimal]100*$p.EBIT/$p.Revenue),$coverage
}
foreach ($years in $operatingCycles) {
    $peak=$periods | Where-Object { $_.Year -eq $years[0] }
    $trough=$periods | Where-Object { $_.Year -eq $years[1] }
    $mean=([decimal]$peak.EBIT/$peak.Revenue+[decimal]$trough.EBIT/$trough.Revenue)/2
    '{0}-{1} arithmetic mean margin: {2:P2}' -f $peak.Year,$trough.Year,$mean
}
foreach ($repurchase in $repurchases) {
    '{0} program cash paid per share: {1:F2}' -f $repurchase.Year,([decimal]$repurchase.Cash/$repurchase.Shares)
}
'Net carrying debt: {0}; estimated year-end principal: {1}; diluted proxy: {2}' -f ($carryingDebt-$yearEndCash),($principalAtQ3-$q4PrincipalPaid),($pointBasic+$q4WeightedDiluted-$q4WeightedBasic)
'FY2026 combined segment adjusted operating income proxy: {0}' -f ([decimal]54742+7948+8328+380+2)


$vmwareCapital=[decimal]79.648+8.250-3.485
$softwareIncomeIncrease=[decimal]20.765-5.639
'VMware capital proxy: {0:F3}; software income increase: {1:F3}; divided by capital: {2:P2}' -f $vmwareCapital,$softwareIncomeIncrease,($softwareIncomeIncrease/$vmwareCapital)
$avagoMargins = @(([decimal]48/1527),([decimal]160/1699),([decimal]-105/1484))
'Avago FY07-09 average margin: {0:P2}' -f (($avagoMargins[0]+$avagoMargins[1]+$avagoMargins[2])/3)
