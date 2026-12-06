$ErrorActionPreference = 'Stop'

# Users and revenue in millions. Prices in USD per average paying account-year.
# Values bridge the conditional midpoint sizes and do not constitute a full forecast.
$inputs = @(
    @{ID='A'; Period=5; CoreMAU=280; CoreAttach=0.105; CorePrice=82; Other=320; NewMAU=0; NewAttach=0; NewPrice=0; NewOther=0}
    @{ID='A'; Period=10; CoreMAU=420; CoreAttach=0.115; CorePrice=89; Other=500; NewMAU=0; NewAttach=0; NewPrice=0; NewOther=0}
    @{ID='B'; Period=5; CoreMAU=280; CoreAttach=0.105; CorePrice=82; Other=320; NewMAU=65; NewAttach=0.08; NewPrice=78; NewOther=65}
    @{ID='B'; Period=10; CoreMAU=420; CoreAttach=0.115; CorePrice=89; Other=500; NewMAU=170; NewAttach=0.10; NewPrice=85; NewOther=160}
    @{ID='C'; Period=5; CoreMAU=145; CoreAttach=0.07; CorePrice=71; Other=145; NewMAU=0; NewAttach=0; NewPrice=0; NewOther=0}
    @{ID='C'; Period=10; CoreMAU=135; CoreAttach=0.065; CorePrice=70; Other=135; NewMAU=0; NewAttach=0; NewPrice=0; NewOther=0}
    @{ID='E'; Period=5; CoreMAU=160; CoreAttach=0.085; CorePrice=78; Other=170; NewMAU=0; NewAttach=0; NewPrice=0; NewOther=0}
    @{ID='E'; Period=10; CoreMAU=205; CoreAttach=0.09; CorePrice=85; Other=225; NewMAU=0; NewAttach=0; NewPrice=0; NewOther=0}
)
$probabilities = [ordered]@{A=[decimal]0.55; B=[decimal]0.20; C=[decimal]0.20; E=[decimal]0.04; D=[decimal]0.01}
$annualLearners = [decimal]2500
$monthlyParticipation = [decimal]0.54
$substitutionMonthlyParticipation = [decimal]0.46
$languageShareOfCoreMAU = [decimal]0.95

if ([decimal]10 * [decimal]0.2 * [decimal]4 + [decimal]2 -ne [decimal]10) {
    throw 'Known revenue arithmetic check failed.'
}
$probabilitySum = [decimal]0
foreach ($probability in $probabilities.Values) { $probabilitySum += $probability }
if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum." }

$rows = foreach ($point in $inputs) {
    $core = [decimal]$point.CoreMAU * [decimal]$point.CoreAttach * [decimal]$point.CorePrice + [decimal]$point.Other
    $incremental = [decimal]$point.NewMAU * [decimal]$point.NewAttach * [decimal]$point.NewPrice + [decimal]$point.NewOther
    $market = $annualLearners * $monthlyParticipation
    if ($point.ID -eq 'C') { $market = $annualLearners * $substitutionMonthlyParticipation }
    $languageMAU = [decimal]$point.CoreMAU * $languageShareOfCoreMAU
    [pscustomobject]@{
        Outcome = $point.ID
        Period = $point.Period
        Probability = $probabilities[$point.ID]
        RevenueUSDm = $core + $incremental
        Part10LanguageMAUm = $(if ($point.Period -eq 10) { $languageMAU })
        Part10MarketMAUm = $(if ($point.Period -eq 10) { $market })
        Part10MarketSharePct = $(if ($point.Period -eq 10) {
            [decimal]::Round($languageMAU / $market * [decimal]100, 1)
        })
    }
}
$rows | Format-Table -AutoSize
"D probability = $($probabilities.D). Sum = $probabilitySum."
