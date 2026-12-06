$ErrorActionPreference = 'Stop'

# Historical FY2023, FY2018 and FY2011 FICO 10-K inputs, USD millions.
$periods = @(
    [pscustomobject]@{ Years=2021,2022,2023; Revenue=[decimal[]](1316.536,1377.270,1513.557); EBIT=[decimal[]](505.489,542.414,642.830) },
    [pscustomobject]@{ Years=2016,2017,2018; Revenue=[decimal[]](881.356,932.169,1032.475); EBIT=[decimal[]](169.592,177.200,206.437) },
    [pscustomobject]@{ Years=2012,2013,2014; Revenue=[decimal[]](676.423,743.444,788.985); EBIT=[decimal[]](168.358,161.593,161.868) },
    [pscustomobject]@{ Years=2005,2006,2007,2008,2009,2010,2011; Revenue=[decimal[]](748.509,782.995,784.188,744.842,630.735,605.643,619.683); EBIT=[decimal[]](195.018,154.400,160.327,122.283,116.747,113.349,127.337) }
)
$historicalCashFlowChanges = @(
    [pscustomobject]@{ Year=2023; Items=[decimal[]](-70.117,-11.904,2.236,4.631,-7.057,18.763) },
    [pscustomobject]@{ Year=2022; Items=[decimal[]](-31.557,7.368,-2.802,-3.637,-28.830,23.547) },
    [pscustomobject]@{ Year=2021; Items=[decimal[]](24.496,-5.722,-2.354,-13.144,-20.502,4.486) },
    [pscustomobject]@{ Year=2020; Items=[decimal[]](-59.889,-0.960,1.059,12.065,0.693,5.724) },
    [pscustomobject]@{ Year=2019; Items=[decimal[]](-36.176,-55.507,1.885,22.380,1.463,10.489) },
    [pscustomobject]@{ Year=2018; Items=[decimal[]](-42.403,-8.504,0.843,7.352,6.416,-3.197) },
    [pscustomobject]@{ Year=2017; Items=[decimal[]](-1.265,-7.115,-2.027,6.464,-0.683,8.973) },
    [pscustomobject]@{ Year=2016; Items=[decimal[]](-18.225,12.848,0.564,17.079,-4.282,5.500) },
    [pscustomobject]@{ Year=2015; Items=[decimal[]](-4.602,-15.462,-3.672,-1.506,4.113,-6.604) },
    [pscustomobject]@{ Year=2014; Items=[decimal[]](-13.649,-1.754,3.174,17.450,15.566,5.698) },
    [pscustomobject]@{ Year=2013; Items=[decimal[]](1.286,-0.822,-0.590,-11.729,1.823,-3.889) },
    [pscustomobject]@{ Year=2012; Items=[decimal[]](-26.490,0.802,6.810,11.314,1.455,10.032) },
    [pscustomobject]@{ Year=2011; Items=[decimal[]](8.571,2.060,-1.749,3.154,18.727,-2.995) },
    [pscustomobject]@{ Year=2010; Items=[decimal[]](-11.561,0.315,-0.317,5.413,-3.290,-1.096) },
    [pscustomobject]@{ Year=2009; Items=[decimal[]](31.316,0.036,-2.519,-0.976,3.214,7.298) },
    [pscustomobject]@{ Year=2008; Items=[decimal[]](20.153,1.766,-1.569,-13.363,14.033,3.427) },
    [pscustomobject]@{ Year=2007; Items=[decimal[]](-15.837,-3.400,1.584,8.864,-9.492,-4.578) },
    [pscustomobject]@{ Year=2006; Items=[decimal[]](-9.686,4.489,0.126,3.326,7.686,-8.037) },
    [pscustomobject]@{ Year=2005; Items=[decimal[]](-7.527,-2.485,-1.773,-2.395,-8.665,17.763) }
)
$originationPeaks = [decimal[]](4.436, 2.1, 2.0, 3.0)
$originationTroughs = [decimal[]](1.458, 1.6, 1.3, 1.4)
$brokerPeaks = [decimal[]](22.662680, 10.118000)
$brokerTroughs = [decimal[]](12.870247, 10.834170)

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Decimal check: 0.1 + 0.2 = 0.3'
foreach ($period in $periods) {
    $marginSum = [decimal]0
    for ($i = 0; $i -lt $period.Years.Count; $i++) {
        $margin = $period.EBIT[$i] / $period.Revenue[$i]
        $marginSum += $margin
        'FY{0} operating margin {1:P2}' -f $period.Years[$i], $margin
    }
    'FY{0} to FY{1} simple mean operating margin {2:P2}' -f $period.Years[0], $period.Years[-1], ($marginSum / $period.Years.Count)
}
foreach ($period in $historicalCashFlowChanges) {
    $investment = [decimal]0
    foreach ($item in $period.Items) { $investment -= $item }
    'FY{0} working capital investment {1:N3}' -f $period.Year, $investment
}
for ($i = 0; $i -lt $originationPeaks.Count; $i++) {
    'Market dollars {0:N3}tn to {1:N3}tn ({2:P1})' -f $originationPeaks[$i], $originationTroughs[$i], ($originationTroughs[$i] / $originationPeaks[$i] - 1)
}
for ($i = 0; $i -lt $brokerPeaks.Count; $i++) {
    'Broker revenue {0:N3}bn to {1:N3}bn ({2:P1})' -f $brokerPeaks[$i], $brokerTroughs[$i], ($brokerTroughs[$i] / $brokerPeaks[$i] - 1)
}
