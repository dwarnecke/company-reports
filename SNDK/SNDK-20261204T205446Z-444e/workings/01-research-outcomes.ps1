$baseNandZb = [decimal]1.30
$baseHddZb = [decimal]2.10
$annualNandGrowthFactor = [decimal]1.15
$annualHddGrowthFactor = [decimal]1.09
$projectionYears = 10
$outcomes = @(
    [pscustomobject]@{Id='A'; Probability=[decimal]0.45; Zb5=[decimal]0.50; Price5=[decimal]78; Zb10=[decimal]0.75; Price10=[decimal]65; Nand10=[decimal]5.2; Hdd10=[decimal]5.0}
    [pscustomobject]@{Id='B'; Probability=[decimal]0.30; Zb5=[decimal]0.40; Price5=[decimal]60; Zb10=[decimal]0.62; Price10=[decimal]48; Nand10=[decimal]5.2; Hdd10=[decimal]5.0}
    [pscustomobject]@{Id='C'; Probability=[decimal]0.15; Zb5=[decimal]0.66; Price5=[decimal]86; Zb10=[decimal]1.05; Price10=[decimal]67; Nand10=[decimal]6.7; Hdd10=[decimal]3.8}
    [pscustomobject]@{Id='D'; Probability=[decimal]0.09; Zb5=[decimal]0.49; Price5=[decimal]75; Zb10=[decimal]0.32; Price10=[decimal]48; Nand10=[decimal]5.2; Hdd10=[decimal]5.0}
)
$distressProbability = [decimal]0.01

if (([decimal]0.5 * [decimal]78) -ne [decimal]39) { throw 'Zettabyte times dollars per terabyte check failed.' }

$nand = $baseNandZb
$hdd = $baseHddZb
for ($year = 1; $year -le $projectionYears; $year++) {
    $nand *= $annualNandGrowthFactor
    $hdd *= $annualHddGrowthFactor
}
"Market calibration after ten multiplications, ZB: NAND $nand, HDD $hdd"
$probabilitySum = $distressProbability
$results = foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $market = $outcome.Nand10 + $outcome.Hdd10
    [pscustomobject]@{Id=$outcome.Id; Probability=$outcome.Probability; Revenue5Bn=$outcome.Zb5*$outcome.Price5; Revenue10Bn=$outcome.Zb10*$outcome.Price10; TotalMarketZb=$market; SharePercent=100*$outcome.Zb10/$market; NandSharePercent=100*$outcome.Zb10/$outcome.Nand10}
}
if ($probabilitySum -ne 1) { throw 'Outcome probabilities must total 1.' }
$results | ConvertTo-Csv -NoTypeInformation
"E probability: $distressProbability"
"Total probability: $probabilitySum"
