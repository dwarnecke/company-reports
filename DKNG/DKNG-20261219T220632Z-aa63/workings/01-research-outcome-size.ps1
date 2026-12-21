$ErrorActionPreference = 'Stop'

# Revenue estimates and US market sizing inputs in USD billions.
$ltmRevenue = [decimal]6.407567
$fy25Revenue = [decimal]6.054525
$fy24Revenue = [decimal]4.767699
$fy23Revenue = [decimal]3.665393
$revenue9m26 = [decimal]4.418374
$revenue9m25 = [decimal]4.065332
$todayRelevantRevenue = [decimal]4.121205 + [decimal]1.884335
$todayRelevantFy25 = [decimal]3.827091 + [decimal]1.804613
$fy25LegalSports = [decimal]16.89
$fy25LegalCasino = [decimal]10.73
$fy25CommercialRetail = [decimal]51.06
$fy25Tribal = [decimal]46.2
$offshoreSportsEstimate = [decimal]5.0
$offshoreCasinoEstimate = [decimal]18.6
$todayBroadMarketProxy = [decimal]150

# The four revenue components are sportsbook, casino, predictions and other.
# The three direct market components are regulated sportsbook GGR, regulated
# online casino GGR and retained event-market fee/spread economics.
$cases = @(
    @{Id='A'; P=[decimal]0.45; R5=@(5.3,3.05,0.10,0.55); R10=@(6.9,4.35,0.15,0.60); M5=@(23,17,0.8); M10=@(30,26,1.2); Retail10=119; Offshore10=20}
    @{Id='B'; P=[decimal]0.15; R5=@(5.5,4.2,0.10,0.60); R10=@(7.5,7.4,0.15,0.75); M5=@(25,23,0.8); M10=@(34,40,1.2); Retail10=111; Offshore10=16}
    @{Id='C'; P=[decimal]0.15; R5=@(5.1,3.2,1.15,0.55); R10=@(6.4,4.9,2.75,0.65); M5=@(20,17,5); M10=@(25,26,10); Retail10=118; Offshore10=16}
    @{Id='D'; P=[decimal]0.15; R5=@(4.2,2.9,0.15,0.55); R10=@(4.8,3.9,0.25,0.55); M5=@(20,17,5); M10=@(24,25,10); Retail10=118; Offshore10=16}
    @{Id='E'; P=[decimal]0.08; R5=@(3.7,2.6,0.10,0.50); R10=@(3.9,3.3,0.10,0.50); M5=@(19,15,0.7); M10=@(22,21,1); Retail10=122; Offshore10=27}
)
$distressProbability = [decimal]0.02

function Get-DecimalSum([decimal[]]$Amounts) {
    $sum = [decimal]0
    foreach ($amount in $Amounts) { $sum += $amount }
    return $sum
}

function Get-AnnualGrowth([decimal]$Start, [decimal]$End, [int]$Years) {
    $target = $End / $Start
    $lower = [decimal]0
    $upper = [decimal]4
    for ($trial = 0; $trial -lt 90; $trial++) {
        $midpoint = ($lower + $upper) / 2
        $compounded = [decimal]1
        for ($year = 0; $year -lt $Years; $year++) { $compounded *= $midpoint }
        if ($compounded -lt $target) { $lower = $midpoint } else { $upper = $midpoint }
    }
    return [math]::Round((($lower + $upper) / 2 - 1) * 100, 2)
}

if ((Get-AnnualGrowth 100 121 2) -ne [decimal]10) { throw 'Known CAGR check failed.' }
$probability = $distressProbability
foreach ($case in $cases) { $probability += $case.P }
if ($probability -ne [decimal]1) { throw 'Outcome probabilities do not sum exactly to 1.' }

$todayDirect = $fy25LegalSports + $fy25LegalCasino
$broadFy25Anchor = $todayDirect + $fy25CommercialRetail + $fy25Tribal + $offshoreSportsEstimate + $offshoreCasinoEstimate
[pscustomobject]@{
    TotalProbability = $probability
    FY23ToFY25CAGR = Get-AnnualGrowth $fy23Revenue $fy25Revenue 2
    FY24ToFY25Growth = Get-AnnualGrowth $fy24Revenue $fy25Revenue 1
    Growth9M26 = Get-AnnualGrowth $revenue9m25 $revenue9m26 1
    FY25LegalMarket = $todayDirect
    BroadMarketAnchor = $broadFy25Anchor
    DraftKingsFY25BroadAnchorProxyPercent = [math]::Round(100 * $todayRelevantFy25 / $broadFy25Anchor, 2)
    DraftKingsLtmBroadProxyPercent = [math]::Round(100 * $todayRelevantRevenue / $todayBroadMarketProxy, 2)
    DraftKingsFY25LegalProxyPercent = [math]::Round(100 * $todayRelevantFy25 / $todayDirect, 2)
} | Format-List

foreach ($case in $cases) {
    $revenue5 = Get-DecimalSum $case.R5
    $revenue10 = Get-DecimalSum $case.R10
    $direct10 = Get-DecimalSum $case.M10
    $market10 = $direct10 + $case.Retail10 + $case.Offshore10
    $relevantRevenue10 = Get-DecimalSum $case.R10[0..2]
    [pscustomobject]@{
        Id = $case.Id
        Revenue5 = $revenue5
        Revenue10 = $revenue10
        CAGR5 = Get-AnnualGrowth $ltmRevenue $revenue5 5
        CAGR10 = Get-AnnualGrowth $ltmRevenue $revenue10 10
        CAGR5to10 = Get-AnnualGrowth $revenue5 $revenue10 5
        MarketBroad10 = $market10
        ProxyBroadShare10 = [math]::Round(100 * $relevantRevenue10 / $market10, 2)
        MarketDirect10 = $direct10
        ProxyDirectShare10 = [math]::Round(100 * $relevantRevenue10 / $direct10, 2)
    }
}
