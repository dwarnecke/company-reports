$ErrorActionPreference = 'Stop'
$outcomeInputs = @(
    @{Name='Workflow Recovery'; Probability=0.40d; Value=15.80d}
    @{Name='Competitive Erosion'; Probability=0.40d; Value=0.00d}
    @{Name='Wellspect Divestiture'; Probability=0.15d; Value=0.00d}
    @{Name='Financial Restructuring'; Probability=0.05d; Value=0.00d}
)
$segments = @(
    @{Name='Connected Technology Solutions'; Revenue=1036d; Prior=1062d; Income=52d}
    @{Name='Essential Dental Solutions'; Revenue=1469d; Prior=1454d; Income=514d}
    @{Name='Orthodontic and Implant Solutions'; Revenue=850d; Prior=973d; Income=108d}
    @{Name='Wellspect Healthcare'; Revenue=325d; Prior=304d; Income=102d}
)
$consolidatedSales = 3680d
$juniorFundingAnchor = 0.089d
$incrementForOrdinaryCyclicality = 0.015d
$marketRateStep = 0.005d
if (100d*0.40d -ne 40d) { throw 'Known arithmetic test failed.' }
$fairValue = 0d
$probability = 0d
foreach ($outcome in $outcomeInputs) {
    $fairValue += $outcome.Probability*$outcome.Value
    $probability += $outcome.Probability
}
if ($probability -ne 1d) { throw 'Probability does not total one.' }
$marketRate = [decimal]::Round(($juniorFundingAnchor+$incrementForOrdinaryCyclicality)/$marketRateStep,0,[MidpointRounding]::AwayFromZero)*$marketRateStep
'Market rate set before the quote: {0:P1}. Junior funding anchor and ordinary cyclical exposure are {1:P1} and {2:P1}, respectively.' -f $marketRate,$juniorFundingAnchor,$incrementForOrdinaryCyclicality
'Weighted fair value {0:0.00}, probabilities {1:0.00}' -f $fairValue,$probability
foreach ($segment in $segments) {
    '{0}: share {1:P1}; growth {2:P1}; margin {3:P1}.' -f $segment.Name,($segment.Revenue/$consolidatedSales),($segment.Revenue/$segment.Prior-1d),($segment.Income/$segment.Revenue)
}
