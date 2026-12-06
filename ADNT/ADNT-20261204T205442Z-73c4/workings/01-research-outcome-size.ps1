$ErrorActionPreference = 'Stop'

# Judgment inputs. Units are millions of light-vehicle seat-set equivalents.
$valuationDate = [datetime]'2026-12-04'
[decimal]$fy26SalesBillions = 15.168
[decimal]$fy26WorldLightVehicles = 92.6
[decimal]$fy26NotionalContent = 800
[decimal]$period5WorldLightVehicles = 97
[decimal]$period10WorldLightVehicles = 104
[decimal]$marketPeak = 97.3
[decimal]$marketTrough = 77.6
[decimal]$companyPreCovidSales = 16526
[decimal]$companyCovidSales = 12670
$cases = @(
    @{ ID = 'A'; Probability = [decimal]0.60; P5Units = [decimal]20.5; P5Content = [decimal]850; P10Units = [decimal]21.6; P10Content = [decimal]925 }
    @{ ID = 'B'; Probability = [decimal]0.15; P5Units = [decimal]23; P5Content = [decimal]895; P10Units = [decimal]26.5; P10Content = [decimal]1010 }
    @{ ID = 'C'; Probability = [decimal]0.20; P5Units = [decimal]16; P5Content = [decimal]815; P10Units = [decimal]14; P10Content = [decimal]870 }
)
[decimal]$distressProbability = 0.05

if (([decimal]2 * [decimal]750 / [decimal]1000) -ne [decimal]1.5) { throw 'Known unit check failed.' }

[decimal]$sum = $distressProbability
Write-Output ('P5 ends {0:yyyy-MM-dd}; P10 ends {1:yyyy-MM-dd}' -f $valuationDate.AddYears(5), $valuationDate.AddYears(10))
[pscustomobject]@{
    FY26ImpliedEquivalentsMillions = $fy26SalesBillions * [decimal]1000 / $fy26NotionalContent
    FY26ImpliedWorldSharePct = [decimal]100 * $fy26SalesBillions * [decimal]1000 / $fy26NotionalContent / $fy26WorldLightVehicles
    GlobalCycleDeclinePct = [decimal]100 * ($marketTrough / $marketPeak - [decimal]1)
    AdientCovidRevenueDeclinePct = [decimal]100 * ($companyCovidSales / $companyPreCovidSales - [decimal]1)
} | Format-List

foreach ($case in $cases) {
    $sum += $case.Probability
    [pscustomobject]@{
        ID = $case.ID
        Probability = $case.Probability
        P5RevenueUSD_Billions = $case.P5Units * $case.P5Content / [decimal]1000
        P10RevenueUSD_Billions = $case.P10Units * $case.P10Content / [decimal]1000
        P5WorldUnitsMillions = $period5WorldLightVehicles
        P10WorldUnitsMillions = $period10WorldLightVehicles
        P10UnitSharePct = [decimal]100 * $case.P10Units / $period10WorldLightVehicles
    }
}
[pscustomobject]@{ ID = 'D'; Probability = $distressProbability }
if ($sum -ne [decimal]1) { throw "Outcome probabilities sum to $sum." }
Write-Output "Total probability: $sum"
