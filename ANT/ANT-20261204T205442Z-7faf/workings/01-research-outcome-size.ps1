$ErrorActionPreference = 'Stop'
# Operating judgments. Hours are billions per year, yield is USD per equivalent hour.
$usWorkersMillions = [decimal]40
$geographicMultiple = [decimal]4
$qualifyingHoursPerWorker = [decimal]1500
$workflowRevenueShare = [decimal]0.90
$cyclicalDrawdown = [decimal]0.27
$newEquipmentDrawdown = [decimal]0.50
$scenarios = @(
    [pscustomobject]@{ ID='A'; Probability=[decimal]0.30; Hours5=[decimal]30; Yield5=[decimal]8.25; Hours10=[decimal]66; Yield10=[decimal]7.50 }
    [pscustomobject]@{ ID='B'; Probability=[decimal]0.30; Hours5=[decimal]28.5; Yield5=[decimal]6; Hours10=[decimal]54; Yield10=[decimal]5.50 }
    [pscustomobject]@{ ID='C'; Probability=[decimal]0.20; Hours5=[decimal]28.5; Yield5=[decimal]3; Hours10=[decimal]58.5; Yield10=[decimal]2 }
    [pscustomobject]@{ ID='D'; Probability=[decimal]0.10; Hours5=[decimal]15.75; Yield5=[decimal]6; Hours10=[decimal]33.3; Yield10=[decimal]5 }
    [pscustomobject]@{ ID='E'; Probability=[decimal]0.05; Hours5=[decimal]18; Yield5=[decimal]6; Hours10=[decimal]36; Yield10=[decimal]5.50 }
)
$defaultProbability = [decimal]0.05
if (([decimal]10 * [decimal]9 / [decimal]0.90) -ne 100) { throw 'Revenue bridge check failed' }
$totalMarketHours = $usWorkersMillions * $geographicMultiple * $qualifyingHoursPerWorker / [decimal]1000
$probability = $defaultProbability
$result = foreach ($scenario in $scenarios) {
    $probability += $scenario.Probability
    [pscustomobject]@{
        ID = $scenario.ID
        Probability = $scenario.Probability
        Revenue5USDbn = $scenario.Hours5 * $scenario.Yield5 / $workflowRevenueShare
        Revenue10USDbn = $scenario.Hours10 * $scenario.Yield10 / $workflowRevenueShare
        MarketHours10Bn = $totalMarketHours
        ShareOfMarket10 = $scenario.Hours10 / $totalMarketHours
        RevenueIndexAtInterimTrough = 1 - $cyclicalDrawdown
        NewEquipmentOrderIndexAtTrough = 1 - $newEquipmentDrawdown
    }
}
if ($probability -ne 1) { throw 'Probabilities do not sum to one' }
$result | Format-Table -AutoSize
"Default probability: $defaultProbability"
"Probability sum: $probability"

