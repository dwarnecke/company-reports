$ErrorActionPreference = 'Stop'
# USD millions. Published Vertex net product sales.
$vertexFY2024 = [decimal]10
$vertexFY2025 = [decimal]115.8
$vertexNineMonths2026 = [decimal]218.5
$vertexNineMonths2025 = [decimal]61.5
$casgevyShare = [decimal]0.4
$siriusShare = [decimal]0.5
$crspLtmCollaborationExpense = [decimal]181.208
$crspLtmRevenue = [decimal]25.172
$hemeMarketToday = [decimal]5000
$hemeMarketP10 = [decimal]12000
$lipidMarketP10 = [decimal]27900
$lymphomaMarketP10 = [decimal]11000
$anticoagulantMarketP10 = [decimal]75000
# Product sales weights for the separate broad markets use full customer-facing sales.
# Each outcome is an undiscounted middle case conditional on its own commercial event.
$outcomes = @(
    @{ Id='A'; Probability=[decimal]0.55; Heme5=[decimal]850*[decimal]1.55; Heme10=[decimal]700*[decimal]1.45; New5=0; New10=0 }
    @{ Id='B'; Probability=[decimal]0.15; Heme5=[decimal]850*[decimal]1.55; Heme10=[decimal]700*[decimal]1.45; New5=[decimal]1000*[decimal]0.15; New10=[decimal]17000*[decimal]0.10; Market10=$lipidMarketP10 }
    @{ Id='C'; Probability=[decimal]0.10; Heme5=[decimal]850*[decimal]1.55; Heme10=[decimal]700*[decimal]1.45; New5=[decimal]700*[decimal]0.30; New10=[decimal]3500*[decimal]0.30; Market10=$lymphomaMarketP10 }
    @{ Id='D'; Probability=[decimal]0.05; Heme5=[decimal]320*[decimal]1.40; Heme10=[decimal]160*[decimal]1.25; New5=0; New10=0 }
    @{ Id='E'; Probability=[decimal]0.05; Heme5=[decimal]850*[decimal]1.55; Heme10=[decimal]700*[decimal]1.45; New5=[decimal]50000*[decimal]0.003*$siriusShare; New10=[decimal]600000*[decimal]0.003*$siriusShare; GrossNew10=1800; Market10=$anticoagulantMarketP10 }
    @{ Id='F'; Probability=[decimal]0.05; Heme5=[decimal]850*[decimal]1.55; Heme10=[decimal]700*[decimal]1.45; New5=[decimal]1000*[decimal]0.15+[decimal]700*[decimal]0.30; New10=[decimal]17000*[decimal]0.10+[decimal]3500*[decimal]0.30; GrossNew10=1700; Market10=$lipidMarketP10 }
    @{ Id='G'; Probability=[decimal]0.03 }
    @{ Id='H'; Probability=[decimal]0.02; Heme5=[decimal]850*[decimal]1.55; Heme10=[decimal]340*[decimal]1.40; New5=0; New10=[decimal]3000*[decimal]0.50; Market10=$hemeMarketP10 }
)
function Get-Cagr {
    param([decimal]$StartValue, [decimal]$EndValue, [int]$Years)
    $lower = [decimal]0
    $upper = [decimal]10
    foreach ($iteration in 1..65) {
        $factor = ($lower + $upper) / 2
        $compound = [decimal]1
        foreach ($year in 1..$Years) { $compound *= $factor }
        if ($StartValue * $compound -lt $EndValue) { $lower = $factor }
        else { $upper = $factor }
    }
    return ($lower + $upper) / 2 - 1
}
if ([decimal]::Round((Get-Cagr 100 121 2), 10) -ne [decimal]0.10) {
    throw 'Decimal CAGR check failed.'
}
$probability = [decimal]0
foreach ($case in $outcomes) { $probability += [decimal]$case.Probability }
if ($probability -ne 1) { throw 'Scenario probabilities do not sum to 1.' }
$vertexLtm = $vertexFY2025 + $vertexNineMonths2026 - $vertexNineMonths2025
$currentRevenue = $vertexLtm * $casgevyShare
[pscustomobject]@{
    LtmGlobalCasgevy = $vertexLtm
    LtmCrspProRataCasgevy = $currentRevenue
    ImpliedLtmCrspCostNetOfReimbursement = $currentRevenue + $crspLtmCollaborationExpense
    FY25CasgevyGrowthPct = ($vertexFY2025 / $vertexFY2024 - 1) * 100
    NineMonthCasgevyGrowthPct = ($vertexNineMonths2026 / $vertexNineMonths2025 - 1) * 100
    TodayHemoglobinopathySharePct = 100 * $vertexLtm / $hemeMarketToday
    ProbabilityTotal = $probability
} | Format-List
foreach ($case in $outcomes) {
    if ($case.Id -eq 'G') { continue }
    $sales5 = [decimal]$case.Heme5 * $casgevyShare + [decimal]$case.New5
    $sales10 = [decimal]$case.Heme10 * $casgevyShare + [decimal]$case.New10
    $marketShare = [decimal]$case.Heme10 / $hemeMarketP10
    if ($case.Market10) {
        $grossNew = [decimal]$case.New10
        if ($case.GrossNew10) { $grossNew = [decimal]$case.GrossNew10 }
        if ($case.Id -eq 'H') { $grossNew += [decimal]$case.Heme10 }
        $marketShare = $grossNew / $case.Market10
    }
    [pscustomobject][ordered]@{
        ID = $case.Id
        Revenue5 = [decimal]::Round($sales5, 1)
        Revenue10 = [decimal]::Round($sales10, 1)
        CAGR0to5Pct = [decimal]::Round((Get-Cagr $currentRevenue $sales5 5) * 100, 1)
        CAGR0to10Pct = [decimal]::Round((Get-Cagr $currentRevenue $sales10 10) * 100, 1)
        CAGR5to10Pct = [decimal]::Round((Get-Cagr $sales5 $sales10 5) * 100, 1)
        MarketShare10Pct = [decimal]::Round($marketShare * 100, 1)
    }
}
