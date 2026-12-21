$ErrorActionPreference = 'Stop'

# Revenue and market figures are USD billions. Case and market endpoints are judgments.
$ttmRevenue = [decimal]'15.431'
$fy22 = [decimal]'7.245'
$fy23 = [decimal]'8.971'
$fy24 = [decimal]'10.984'
$fy25 = [decimal]'13.278'
$nineM26 = [decimal]'11.863'
$nineM25 = [decimal]'9.710'
$salesforceFy19 = [decimal]'13.282'
$salesforceFy24 = [decimal]'34.857'
$salesforceFy26 = [decimal]'41.525'
$adobeFy20 = [decimal]12.87
$adobeFy25 = [decimal]23.77
$marketSoftware = [decimal]145
$marketManual = [decimal]80
$latestActiveCustomersFloor = [decimal]8800
$fy25SubscriptionRevenue = [decimal]12883
$fy25SubscriptionCost = [decimal]2569
$cases = @(
    [pscustomobject]@{ ID = 'A'; Probability = [decimal]0.45; P5 = [decimal]32; P10 = [decimal]53; MarketP10 = [decimal]420 }
    [pscustomobject]@{ ID = 'B'; Probability = [decimal]0.25; P5 = [decimal]40; P10 = [decimal]78; MarketP10 = [decimal]520 }
    [pscustomobject]@{ ID = 'C'; Probability = [decimal]0.15; P5 = [decimal]25; P10 = [decimal]36; MarketP10 = [decimal]390 }
    [pscustomobject]@{ ID = 'D'; Probability = [decimal]0.10; P5 = [decimal]20; P10 = [decimal]23; MarketP10 = [decimal]375 }
    [pscustomobject]@{ ID = 'E'; Probability = [decimal]0.02; P5 = [decimal]28; P10 = [decimal]45; MarketP10 = [decimal]420 }
    [pscustomobject]@{ ID = 'F'; Probability = [decimal]0.02; P5 = [decimal]30; P10 = [decimal]50; MarketP10 = [decimal]420 }
    [pscustomobject]@{ ID = 'G'; Probability = [decimal]0.01; P5 = $null; P10 = $null; MarketP10 = $null }
)

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $ratio = $End / $Start
    $low = [decimal]0
    $high = [decimal]2
    if ($ratio -gt $high) { $high = $ratio }
    for ($iteration = 0; $iteration -lt 75; $iteration++) {
        $factor = ($low + $high) / 2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) {
            $compounded *= $factor
        }
        if ($compounded -lt $ratio) { $low = $factor } else { $high = $factor }
    }
    return [decimal]($low + $high) / 2 - 1
}

$check = Get-AnnualGrowth 100 121 2
if ([decimal]::Round($check, 12) -ne [decimal]'0.10') { throw 'Known compound growth check failed.' }

$marketToday = $marketSoftware + $marketManual
$probability = [decimal]0
foreach ($case in $cases) {
    $probability += $case.Probability
    if ($null -eq $case.P5) { continue }
    [pscustomobject]@{
        ID = $case.ID
        P5Growth = (Get-AnnualGrowth $ttmRevenue $case.P5 5).ToString('P1')
        P10Growth = (Get-AnnualGrowth $ttmRevenue $case.P10 10).ToString('P1')
        P6ToP10Growth = (Get-AnnualGrowth $case.P5 $case.P10 5).ToString('P1')
        MarketToday = $marketToday
        P10Market = $case.MarketP10
        MarketAnnualGrowth = (Get-AnnualGrowth $marketToday $case.MarketP10 10).ToString('P1')
        ShareToday = ($ttmRevenue / $marketToday).ToString('P1')
        ShareP10 = ($case.P10 / $case.MarketP10).ToString('P1')
    }
}
if ($probability -ne [decimal]1) { throw 'Probabilities must sum to one without rescaling.' }
Write-Output ('Probabilities sum: {0}' -f $probability)
Write-Output ('ServiceNow growth, FY23, FY24, FY25, 9M26, FY22-FY25: {0:P1} / {1:P1} / {2:P1} / {3:P1} / {4:P1}' -f ($fy23/$fy22-1), ($fy24/$fy23-1), ($fy25/$fy24-1), ($nineM26/$nineM25-1), (Get-AnnualGrowth $fy22 $fy25 3))
Write-Output ('Salesforce FY19-FY24 and FY24-FY26, CAGR: {0:P1} / {1:P1}' -f (Get-AnnualGrowth $salesforceFy19 $salesforceFy24 5), (Get-AnnualGrowth $salesforceFy24 $salesforceFy26 2))
Write-Output ('FY25 approximate upper bound: subscription revenue per year-end customer {0:N3}m and cost per customer {1:N3}m.' -f ($fy25SubscriptionRevenue/$latestActiveCustomersFloor), ($fy25SubscriptionCost/$latestActiveCustomersFloor))



Write-Output ('Adobe FY20–FY25 CAGR: {0:P1}' -f (Get-AnnualGrowth $adobeFy20 $adobeFy25 5))
