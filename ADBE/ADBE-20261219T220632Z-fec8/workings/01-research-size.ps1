# All monetary figures are USD billions. Endpoint inputs are scenario judgments.
# Allocation order: Creativity, Productivity, CXO, remainder.
$Historical = [decimal[]]@(5.8544,12.868,19.409,21.505,23.769,26.642)
$CurrentRevenue = [decimal[]]@(11.89,7.49,6.39,0.872)
$CurrentMarket = [decimal[]]@(55,30,45)
$CyclePeak = [decimal]12.949
$CycleTrough = [decimal]11.354
$Comparables = @(
    @{Company='Salesforce FY22-FY26'; Start=[decimal]26.49; End=[decimal]41.525; Periods=4},
    @{Company='Autodesk FY16-FY26'; Start=[decimal]2.50; End=[decimal]7.206; Periods=10},
    @{Company='DocuSign FY21-FY26'; Start=[decimal]1.453047; End=[decimal]3.2195; Periods=5},
    @{Company='Avid FY10-FY22'; Start=[decimal]0.678522; End=[decimal]0.417413; Periods=12}
)
$Outcomes = @(
    @{Id='A'; Probability=[decimal]0.40; BeforeDownturn=@(16,11,13,1); End=@(19,13,16,1); Market=@(105,61,88)},
    @{Id='B'; Probability=[decimal]0.20; BeforeDownturn=@(22,13,16,1); End=@(31,17,25,1); Market=@(145,75,115)},
    @{Id='C'; Probability=[decimal]0.15; BeforeDownturn=@(11,11,11,1); End=@(10,11,12,1); Market=@(112,65,90)},
    @{Id='D'; Probability=[decimal]0.15; BeforeDownturn=@(7,9,9,1); End=@(5,9,9,1); Market=@(90,63,90)},
    @{Id='E'; Probability=[decimal]0.09; BeforeDownturn=@(16,9,8,1); End=@(19,9,8,1); Market=@(105,72,105)},
    @{Id='F'; Probability=[decimal]0.01}
)

function Get-Total($Values) {
    $Total = [decimal]0
    foreach ($Value in $Values) { $Total += [decimal]$Value }
    $Total
}

function Get-Cagr([decimal]$Start, [decimal]$End, [int]$Periods) {
    $Target = $End / $Start
    $Low = [decimal]0
    $High = [decimal]2
    for ($Iteration = 0; $Iteration -lt 48; $Iteration++) {
        $Mid = ($Low + $High) / 2
        $Compounded = [decimal]1
        for ($Period = 0; $Period -lt $Periods; $Period++) { $Compounded *= $Mid }
        if ($Compounded -lt $Target) { $Low = $Mid } else { $High = $Mid }
    }
    [decimal]::Round((($Low + $High) / 2 - 1) * 100, 1)
}

function Get-Shares($Revenues, $Markets) {
    for ($Index = 0; $Index -lt $Markets.Count; $Index++) {
        [decimal]::Round([decimal]$Revenues[$Index] / $Markets[$Index] * 100, 1)
    }
}

if ((Get-Cagr 100 121 2) -ne 10) { throw 'CAGR calculation check failed.' }
if ((Get-Total ($Outcomes | ForEach-Object { $_.Probability })) -ne [decimal]1) {
    throw 'Outcome probabilities must sum to one.'
}

$CurrentTotal = Get-Total $CurrentRevenue
$CurrentMarketTotal = Get-Total $CurrentMarket
$StressFactor = $CycleTrough / $CyclePeak
$CurrentAllocated = $CurrentTotal - $CurrentRevenue[-1]
"Historical CAGR FY16-FY26: $(Get-Cagr $Historical[0] $CurrentTotal 10)%"
"Historical CAGR FY20-FY26: $(Get-Cagr $Historical[1] $CurrentTotal 6)%"
"Historical CAGR FY23-FY26: $(Get-Cagr $Historical[2] $CurrentTotal 3)%"
"Historical growth FY26: $(Get-Cagr $Historical[4] $CurrentTotal 1)%"
foreach ($Comparable in $Comparables) {
    "$($Comparable.Company) CAGR: $(Get-Cagr $Comparable.Start $Comparable.End $Comparable.Periods)%"
}
"Period-5 stress: $([decimal]::Round((1 - $StressFactor) * 100, 1))% below pre-downturn revenue"
"Current market: $CurrentMarketTotal. Current capture within modeled scope: $([decimal]::Round($CurrentAllocated / $CurrentMarketTotal * 100, 1))%."
"Current capture by category: $((Get-Shares $CurrentRevenue $CurrentMarket) -join ' / ')%"

foreach ($Outcome in $Outcomes) {
    if ($null -eq $Outcome.End) { continue }
    $BeforeDownturn = Get-Total $Outcome.BeforeDownturn
    $Period5 = $BeforeDownturn * $StressFactor
    $Period10 = Get-Total $Outcome.End
    $Market10 = Get-Total $Outcome.Market
    $CoveredRevenue = $Period10 - $Outcome.End[-1]
    [pscustomobject]@{
        ID = $Outcome.Id
        Probability = $Outcome.Probability
        Period5 = [decimal]::Round($Period5,1)
        Period10 = $Period10
        Cagr0To5 = Get-Cagr $CurrentTotal $Period5 5
        Cagr0To10 = Get-Cagr $CurrentTotal $Period10 10
        Cagr5To10 = Get-Cagr $Period5 $Period10 5
        Market10 = $Market10
        MarketCagr = Get-Cagr $CurrentMarketTotal $Market10 10
        CoveredShare10 = [decimal]::Round($CoveredRevenue / $Market10 * 100,1)
        CategoryShares10 = (Get-Shares $Outcome.End $Outcome.Market) -join ' / '
    } | Format-List
}
