$ErrorActionPreference = 'Stop'

# Revenues in billions, members in millions, pricing in thousands per member-year.
# The FY25/9M25/9M26 bridge is sourced. The composition and scenario inputs are judgments.
$baseRevenue = @{ OtherUhc = [decimal]175.232; Health = [decimal]36; Insight = [decimal]7; Rx = [decimal]60.937 }
$baseMaYield = [decimal]19.8
$baseOtherSenior = [decimal]19.914
$insuredMarket = [decimal]358.5 - [decimal]37.4
$allMedicare = [decimal]82

$outcomes = @(
    @{Id='A'; Probability=[decimal]0.55; Ma=@(9.6,11.2); OtherLives=@(39,42); MaRate=0.05; SeniorRate=0.045; UhcRate=0.045; HealthRate=0.055; InsightRate=0.06; RxRate=0.057; RxRecognition=@(1,1); NewRisk=@(0,0)},
    @{Id='B'; Probability=[decimal]0.20; Ma=@(7.3,7.8); OtherLives=@(38,40); MaRate=0.032; SeniorRate=0.046; UhcRate=0.042; HealthRate=0.03; InsightRate=0.05; RxRate=0.052; RxRecognition=@(1,1); NewRisk=@(0,0)},
    @{Id='C'; Probability=[decimal]0.15; Ma=@(8.7,9.7); OtherLives=@(38,40); MaRate=0.046; SeniorRate=0.045; UhcRate=0.04; HealthRate=0.04; InsightRate=0.05; RxRate=0.054; RxRecognition=@(0.72,0.64); NewRisk=@(0,0)},
    @{Id='D'; Probability=[decimal]0.08; Ma=@(10.4,12.6); OtherLives=@(40,43); MaRate=0.05; SeniorRate=0.045; UhcRate=0.048; HealthRate=0.055; InsightRate=0.065; RxRate=0.057; RxRecognition=@(1,1); NewRisk=@(1.2,2.6)}
)
$defaultProbability = [decimal]0.02
$years = @(5, 10)
$newRiskYield = @([decimal]14, [decimal]18)

function Get-GrowthFactor([decimal]$rate, [int]$years) {
    [decimal]$factor = 1
    for ($year = 0; $year -lt $years; $year++) { $factor *= 1 + $rate }
    $factor
}
if ((Get-GrowthFactor 0.10 2) -ne [decimal]1.21) { throw 'Compound growth test failed.' }

$probabilityTotal = $defaultProbability
$results = foreach ($path in $outcomes) {
    $probabilityTotal += $path.Probability
    for ($index = 0; $index -lt $years.Count; $index++) {
        $period = $years[$index]
        $medicare = [decimal]$path.Ma[$index] * $baseMaYield * (Get-GrowthFactor $path.MaRate $period)
        $medicare += $baseOtherSenior * (Get-GrowthFactor $path.SeniorRate $period)
        $otherUhc = $baseRevenue.OtherUhc * (Get-GrowthFactor $path.UhcRate $period)
        $health = $baseRevenue.Health * (Get-GrowthFactor $path.HealthRate $period)
        $health += [decimal]$path.NewRisk[$index] * $newRiskYield[$index]
        $insight = $baseRevenue.Insight * (Get-GrowthFactor $path.InsightRate $period)
        $rx = $baseRevenue.Rx * (Get-GrowthFactor $path.RxRate $period) * [decimal]$path.RxRecognition[$index]
        $coverageLives = [decimal]$path.Ma[$index] + [decimal]$path.OtherLives[$index]
        [pscustomobject]@{
            Id=$path.Id; Period=$period; Medicare=[decimal]::Round($medicare,1); OtherUhc=[decimal]::Round($otherUhc,1)
            Health=[decimal]::Round($health,1); Insight=[decimal]::Round($insight,1); Rx=[decimal]::Round($rx,1)
            Revenue=[decimal]::Round(($medicare+$otherUhc+$health+$insight+$rx),1); CoverageLives=$coverageLives
            CoverageShare=[decimal]::Round(100*$coverageLives/$insuredMarket,1)
            AllMedicareShare=[decimal]::Round(100*[decimal]$path.Ma[$index]/$allMedicare,1)
        }
    }
}
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities must sum to one.' }
$results | Format-Table Id,Period,Medicare,OtherUhc,Health,Insight,Rx,Revenue -AutoSize
$results | Format-Table Id,Period,CoverageLives,CoverageShare,AllMedicareShare -AutoSize
"Period 10 market (millions): $insuredMarket covered; $allMedicare Medicare"
"Probability total: $probabilityTotal"
