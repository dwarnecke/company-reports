Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Family counts are in millions. Revenue per family is USD of reported revenue.
$marketHouseholds2036 = [decimal]147
$marketParticipation2036 = [decimal]0.65
$outcomes = @(
    @{ ID='A'; Probability=0.60; Families5=10; RevenuePerFamily5=3100; Families10=13; RevenuePerFamily10=3450 }
    @{ ID='B'; Probability=0.15; Families5=12; RevenuePerFamily5=3250; Families10=17; RevenuePerFamily10=3600 }
    @{ ID='C'; Probability=0.15; Families5=8.5; RevenuePerFamily5=2750; Families10=9; RevenuePerFamily10=2900 }
    @{ ID='D'; Probability=0.07; Families5=10; RevenuePerFamily5=2930; Families10=13; RevenuePerFamily10=3250 }
    @{ ID='E'; Probability=0.02 }
    @{ ID='F'; Probability=0.01; Families5=8.5; RevenuePerFamily5=2600; Families10=9; RevenuePerFamily10=2700 }
)

function Get-RevenueBillions ([decimal]$familiesMillions, [decimal]$revenuePerFamily) {
    return $familiesMillions * $revenuePerFamily / 1000
}

if ((Get-RevenueBillions 2 1500) -ne [decimal]3) {
    throw 'The revenue unit conversion check failed.'
}

$sumProbability = [decimal]0
$marketSize = $marketHouseholds2036 * $marketParticipation2036
Write-Output ('Estimated 2036 investing households, millions: {0:N2}' -f $marketSize)
foreach ($outcome in $outcomes) {
    $sumProbability += [decimal]$outcome.Probability
    if ($outcome.ContainsKey('Families5')) {
        $p5 = Get-RevenueBillions $outcome.Families5 $outcome.RevenuePerFamily5
        $p10 = Get-RevenueBillions $outcome.Families10 $outcome.RevenuePerFamily10
        $share = [decimal]$outcome.Families10 / $marketSize
        Write-Output ('{0} | p {1:N2} | P5 {2:N2} USD bn | P10 {3:N2} USD bn | Family share {4:P1}' -f $outcome.ID,$outcome.Probability,$p5,$p10,$share)
    } else {
        Write-Output ('{0} | p {1:N2} | Restructuring' -f $outcome.ID,$outcome.Probability)
    }
}
if ($sumProbability -ne [decimal]1) { throw 'Probabilities must sum to one.' }
Write-Output ('Probability total: {0:N2}' -f $sumProbability)
