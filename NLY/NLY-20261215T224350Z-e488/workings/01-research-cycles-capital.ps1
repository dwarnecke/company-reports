$ErrorActionPreference = 'Stop'
# USD millions unless stated. Ordered by year. Older statements do not break out servicing.
$cycleData = @(
    @{ Year=2005; Interest=705.046; InterestCost=568.560; Servicing=0; ServicingCost=0; Overhead=34.278; WC=@(10.555,-0.425,-1.138,-7.727,0.753) }
    @{ Year=2006; Interest=1221.882; InterestCost=1055.013; Servicing=0; ServicingCost=0; Overhead=43.507; WC=@(-76.224,-0.238,0.319,56.004,9.978) }
    @{ Year=2007; Interest=2355.447; InterestCost=1926.465; Servicing=0; ServicingCost=0; Overhead=66.313; WC=@(-123.322,-2.264,-0.420,173.610,17.872) }
    @{ Year=2008; Interest=3115.428; InterestCost=1888.912; Servicing=0; ServicingCost=0; Overhead=105.211; WC=@(-8.405,0.340,0.345,-57.623,-28.867) }
    @{ Year=2016; Interest=2210.951; InterestCost=657.752; Servicing=0; ServicingCost=0; Overhead=250.356; WC=@(-110.417,27.712,6.337,43.020) }
    @{ Year=2017; Interest=2493.126; InterestCost=1008.354; Servicing=0; ServicingCost=0; Overhead=224.124; WC=@(-58.715,-52.202,89.777,48.646) }
    @{ Year=2018; Interest=3332.563; InterestCost=1897.860; Servicing=0; ServicingCost=0; Overhead=329.873; WC=@(98.104,-19.563,295.640,-185.283) }
    @{ Year=2019; Interest=3787.297; InterestCost=2784.875; Servicing=0; ServicingCost=0; Overhead=271.768; WC=@(-39.880,-85.951,-94.593,31.838) }
    @{ Year=2020; Interest=2229.625; InterestCost=899.112; Servicing=94.190; ServicingCost=26.437; Overhead=222.195; WC=@(249.778,159.320,-285.219,-31.870) }
    @{ Year=2021; Interest=1983.036; InterestCost=249.243; Servicing=69.018; ServicingCost=12.202; Overhead=186.014; WC=@(31.044,32.926,-99.590,1.725) }
    @{ Year=2022; Interest=2778.887; InterestCost=1309.735; Servicing=246.926; ServicingCost=25.145; Overhead=162.729; WC=@(-11.437,-403.613,233.753,-41.777) }
    @{ Year=2023; Interest=3731.581; InterestCost=3842.965; Servicing=364.157; ServicingCost=37.652; Overhead=162.553; WC=@() }
    @{ Year=2024; Interest=4840.034; InterestCost=4592.238; Servicing=485.406; ServicingCost=49.469; Overhead=171.356; WC=@() }
    @{ Year=2025; Interest=5959.205; InterestCost=4823.705; Servicing=579.592; ServicingCost=60.273; Overhead=199.629; WC=@() }
)
$bookEquity = [decimal]15819.923
$q3Shares = [decimal]784.673349
$latestShares = [decimal]787.862972
$q3PotentialAwards = [decimal]3.7
$q2DilutiveAwards = [decimal]1.329977
$preferredShares = [decimal]74.5
$redeemedPreferred = [decimal]17.7
$preferredPar = [decimal]25
$ttmInterestCost = [decimal]5347.185
$ttmOperatingIncome = [decimal]2231.341
$ttmPretaxIncome = [decimal]1149.502
$priorSharesFY24 = [decimal]578.357118

if (([decimal]40 / [decimal]80) -ne [decimal]0.5) { throw 'Margin check failed' }
$margins = @{}
foreach ($row in $cycleData) {
    $revenue = [decimal]("$($row.Interest)") + [decimal]("$($row.Servicing)")
    $income = $revenue - [decimal]("$($row.InterestCost)") - [decimal]("$($row.ServicingCost)") - [decimal]("$($row.Overhead)")
    $wc = [decimal]0
    foreach ($v in $row.WC) { $wc -= [decimal]("$v") }
    $margins[$row.Year] = $income / $revenue
    "{0}: revenue {1:N3}; margin income {2:N3}; margin {3:P2}; WC {4}" -f $row.Year, $revenue, $income, $margins[$row.Year], $(if ($row.WC.Count) { $wc } else { 'n/a here' })
}
"Cycle average 2016-18: {0:P2}; 2021-23: {1:P2}; 2019-20: {2:P2}" -f (($margins[2016]+$margins[2017]+$margins[2018])/3), (($margins[2021]+$margins[2022]+$margins[2023])/3), (($margins[2019]+$margins[2020])/2)
'Cycle average 2005-08: {0:P2}' -f (($margins[2005]+$margins[2006]+$margins[2007]+$margins[2008])/4)
'Common book Q3 $m {0}; on Q3 shares {1:N4}; updated fully diluted share proxy millions {2}; remaining pref claim $m {3}' -f ($bookEquity-$preferredShares*$preferredPar), (($bookEquity-$preferredShares*$preferredPar)/$q3Shares), ($latestShares+$q3PotentialAwards), (($preferredShares-$redeemedPreferred)*$preferredPar)
'Using Q2 incremental EPS dilution, share count proxy in millions {0}' -f ($latestShares+$q2DilutiveAwards)
"Underlying / GAAP pretax interest coverage {0:N2}x / {1:N2}x" -f (1+$ttmOperatingIncome/$ttmInterestCost), (1+$ttmPretaxIncome/$ttmInterestCost)
'Common count gain since FY24 {0:P1}; 2020 buyback cost per old share ${1:N2} and per current equivalent ${2:N2}' -f ($latestShares/$priorSharesFY24-1), ([decimal]208.9 / [decimal]32.4), (4 * [decimal]208.9 / [decimal]32.4)
'Two-issuer net revenue 2021 vs 2023 {0:N3} to {1:N3}; decline {2:P1}' -f ([decimal]1733.793+[decimal]56.816+[decimal]1286), ([decimal](-111.384)+[decimal]326.505-[decimal]246), (([decimal](-111.384)+[decimal]326.505-[decimal]246)/([decimal]1733.793+[decimal]56.816+[decimal]1286)-1)
'Two-issuer net interest 2016 vs 2018 {0:N3} to {1:N3}; decline {2:P1}' -f ([decimal]1553.199+[decimal]927), ([decimal]1434.703+[decimal]776), (([decimal]1434.703+[decimal]776)/([decimal]1553.199+[decimal]927)-1)
'Two-issuer gross interest 2019 to 2020 {0:N3} to {1:N3}; decline {2:P1}' -f ([decimal]3787.297+[decimal]778.367), ([decimal]2229.625+[decimal]280.166), (([decimal]2229.625+[decimal]280.166)/([decimal]3787.297+[decimal]778.367)-1)
'MSR gross / direct cost bps per closing UPB {0:N2}/{1:N2}; dollars per closing loan {2:N2}/{3:N2}' -f (10000*[decimal]663.419/267000), (10000*[decimal]67.987/267000), (1000000*[decimal]663.419/827000), (1000000*[decimal]67.987/827000)
'GAAP debt-like carrying value $m {0}; undrawn MSR commitments approx $m {1}; Q3 issuance net per share ${2:N2}' -f ([decimal]85525.065+[decimal]1125+[decimal]38380.269+[decimal]2200.562), ([decimal]2300-[decimal]1125), ([decimal]757.7/[decimal]34.1)
