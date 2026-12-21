$ErrorActionPreference = 'Stop'

# USD billions. Commercial FY25 GGR and 2026 YTD growth: AGA tracker.
# Tribal gaming FY25: NIGC; illegal/unregulated gaming estimate: AGA.
$commercialFY25 = 78.72
$commercialYTDGrowth = 0.051
$tribalFY25 = 46.2
$unregulated = 53.9
$ttmTotalRevenue = 6.407567
$ttmSportsAndCasino = 6.005540
$fy25Revenue = 6.054525
$fy23Revenue = 3.665393
$fy24Revenue = 4.767699
$usFractionOfRelevantRevenue = 0.97

# Period-10 operator pool is net revenue (house win after promos plus exchange
# fees where applicable). Broad market uses gross consumer gaming spend.
$cases = @(
    @{ ID='S'; Name='State-Led Growth'; P=0.35; Y5=9.4; NetPool=50; Capture=0.245; Other=0.55; BroadInPerson=154; BroadRemote=88 }
    @{ ID='C'; Name='Casino Legalization'; P=0.15; Y5=12.1; NetPool=67; Capture=0.245; Other=0.58; BroadInPerson=151; BroadRemote=110 }
    @{ ID='E'; Name='Exchange Breakthrough'; P=0.20; Y5=12.8; NetPool=76; Capture=0.24; Other=0.56; BroadInPerson=152; BroadRemote=106 }
    @{ ID='D'; Name='Exchange Displacement'; P=0.15; Y5=6.6; NetPool=56; Capture=0.14; Other=0.66; BroadInPerson=153; BroadRemote=92 }
    @{ ID='T'; Name='Tax Squeeze'; P=0.08; Y5=7.5; NetPool=45; Capture=0.20; Other=0.60; BroadInPerson=154; BroadRemote=77 }
    @{ ID='M'; Name='Concession Reset'; P=0.05; Y5=9.30; NetPool=50; Capture=0.243; Other=0.55; BroadInPerson=154; BroadRemote=88 }
    @{ ID='R'; Name='Debt Restructuring'; P=0.02 }
)
$marketNow = $commercialFY25*(1+$commercialYTDGrowth) + $tribalFY25 + $unregulated
$probabilitySum = ($cases.P | Measure-Object -Sum).Sum
if ([math]::Abs($probabilitySum - 1) -gt 0.0000001) { throw "Probabilities sum to $probabilitySum" }
[pscustomobject][ordered]@{
    ProbabilitySum=$probabilitySum
    BroadMarketNow=$marketNow
    ComparableShareNowPct=100*$ttmSportsAndCasino*$usFractionOfRelevantRevenue/$marketNow
    FY23toFY25CompanyCAGRPct=100*([math]::Sqrt($fy25Revenue/$fy23Revenue)-1)
    FY25CompanyGrowthPct=100*($fy25Revenue/$fy24Revenue-1)
    TTMVersusFY25CompanyGrowthPct=100*($ttmTotalRevenue/$fy25Revenue-1)
} | Format-List | Out-String -Width 140

$sizeRows = foreach ($case in $cases) {
    if (-not $case.ContainsKey('Y5')) { continue }
    $y10 = $case.NetPool*$case.Capture + $case.Other
    $market10 = $case.BroadInPerson + $case.BroadRemote
    [pscustomobject][ordered]@{
        ID=$case.ID; P=$case.P; Revenue5=$case.Y5; Revenue10=[math]::Round($y10,2)
        Market10=$market10
        Share10Pct=[math]::Round(100*($y10-$case.Other)*$usFractionOfRelevantRevenue/$market10,2)
        RevCAGR0to5Pct=[math]::Round(100*([math]::Pow($case.Y5/$ttmTotalRevenue,1.0/5)-1),2)
        RevCAGR5to10Pct=[math]::Round(100*([math]::Pow($y10/$case.Y5,1.0/5)-1),2)
        RevCAGR0to10Pct=[math]::Round(100*([math]::Pow($y10/$ttmTotalRevenue,1.0/10)-1),2)
    }
}
$sizeRows | Format-Table -AutoSize | Out-String -Width 160
