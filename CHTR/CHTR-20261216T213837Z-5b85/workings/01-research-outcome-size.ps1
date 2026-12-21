$ErrorActionPreference = 'Stop'
# All revenue inputs in USD billions, customer counts in millions and yields in USD/month.
# Combined annual revenue anchor from Q3 2026 10-Q Note 2. End-period size inputs
# are judgments, with customer counts used as annual average billing equivalents.
$baseSales = [decimal]49720*4/3000
$latestFixed = [decimal]'34.314'
$latestMobile = [decimal]'12.992'
# Point Topic's 2030 base less its published U.S. net adds; rounded to 140 below.
$pointTopic2030Fixed = [decimal]150
$pointTopicNetAdds = [decimal]'8.9'
# CTIA's rounded 2025 connection base and non-phone device share; rounded below.
$ctiaConnections = [decimal]600
$ctiaNonPhoneShare = [decimal]'0.46'
$marketFixedToday = [decimal]140
$marketFixedP10 = [decimal]155
$marketMobileToday = [decimal]325
$marketMobileP10 = [decimal]360
$fy2023Sales = [decimal]'54.607'
$fy2025Sales = [decimal]'54.774'
$proFormaPriorNineMonthSales = [decimal]'50.615'
$proFormaLatestNineMonthSales = [decimal]'49.720'
$legacy2016HomeInternet = [decimal]'21.4'
$legacy2019HomeInternet = [decimal]'24.9'
$scenarios = [ordered]@{
    A = @{ Probability='0.20'; P5=@('35','79','23','31','10','12.5','7','2.2'); P10=@('38','88','30','34','7','15','8','2.4') }
    B = @{ Probability='0.50'; P5=@('31','76','20','30','10','11.5','6.5','2.0'); P10=@('30','83','24','32','6.5','12.5','7','2.0') }
    C = @{ Probability='0.25'; P5=@('26.5','69','17','28','9','10.5','6','1.8'); P10=@('22','72','16','29','5.5','10.5','6','1.6') }
    D = @{ Probability='0.05' }
}
function Get-CompoundGrowth([decimal]$multiple, [int]$periods) {
    $low = [decimal]0
    $high = [decimal]2
    for ($iteration=0; $iteration -lt 60; $iteration++) {
        $guess = ($low+$high)/2
        $power = [decimal]1
        for ($year=0; $year -lt $periods; $year++) { $power *= $guess }
        if ($power -lt $multiple) { $low = $guess } else { $high = $guess }
    }
    (($low+$high)/2)-1
}
if ([decimal]::Round((Get-CompoundGrowth 1.21 2),12) -ne [decimal]'0.10') { throw 'Compound growth check failed.' }
$probability = [decimal]0
foreach ($id in $scenarios.Keys) {
    $path = $scenarios[$id]
    $probability += [decimal]$path.Probability
    if (-not $path.ContainsKey('P5')) { continue }
    $results = @{}
    foreach ($period in @('P5','P10')) {
        $a = @($path[$period] | ForEach-Object { [decimal]$_ })
        $fixedSales = $a[0]*$a[1]*12/1000
        $mobileSales = $a[2]*$a[3]*12/1000
        $results[$period] = ($fixedSales+$mobileSales+$a[4]+$a[5]+$a[6])
        '{0} {1}: sales {2:N2}, residential fixed {3:N2}, mobile {4:N2}, fixed and mobile portion {5:P1}' -f $id,$period,$results[$period],$fixedSales,$mobileSales,(($fixedSales+$mobileSales)/$results[$period])
    }
    $p10 = @($path.P10 | ForEach-Object { [decimal]$_ })
    '{0}: CAGR to P5 {1:P2}, to P10 {2:P2}, P5-P10 {3:P2}; P10 share fixed {4:P2}, mobile (residential numerator) {5:P2}' -f $id,(Get-CompoundGrowth ($results.P5/$baseSales) 5),(Get-CompoundGrowth ($results.P10/$baseSales) 10),(Get-CompoundGrowth ($results.P10/$results.P5) 5),(($p10[0]+$p10[7])/$marketFixedP10),($p10[2]/$marketMobileP10)
}
if ($probability -ne 1) { throw 'Probabilities must sum to 1.' }
'Probability sum: {0:N2}' -f $probability
'Current fixed and mobile share proxies: {0:P2}, {1:P2}' -f ($latestFixed/$marketFixedToday),($latestMobile/$marketMobileToday)
'Legacy FY23 to FY25 CAGR: {0:P2}' -f (Get-CompoundGrowth ($fy2025Sales/$fy2023Sales) 2)
'Forecast publisher implied Q2 2026 U.S. fixed subscriber base, in millions: {0:N1}' -f ($pointTopic2030Fixed-$pointTopicNetAdds)
'CTIA implied phone connections using its rounded base, in millions: {0:N0}' -f ($ctiaConnections*(1-$ctiaNonPhoneShare))
'Pro forma 9M26 revenue year-over-year growth: {0:P2}' -f ($proFormaLatestNineMonthSales/$proFormaPriorNineMonthSales-1)
'FY2016 to FY2019 residential internet account CAGR: {0:P2}' -f (Get-CompoundGrowth ($legacy2019HomeInternet/$legacy2016HomeInternet) 3)

