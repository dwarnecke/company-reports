$ErrorActionPreference = 'Stop'

# USD billions. Historical reported revenues and market size inputs.
$latestRevenue = 34.446
$latestOther = 1.403
$pastRevenue = @{Year2018=16.705; Year2019=14.608; Year2021=23.063; Year2022=25.785; Year2025=28.368}
$newWFE = 156.7
$newPackaging = 7.7
$serviceAndUsed = 35.6 # Judgment covering services, upgrade and used-tool substitutes.
$pastTotalEquipment = @{Year2018=64.5; Year2019=59.8; Year2022=107.6; Year2025=134.7}
$period5 = 5
$period10 = 10
$scenarios = @'
ID,Name,Probability,P5Revenue,P10Revenue,P10NewTools,P10ServiceAndUsed,P10Other
A,Broad Adoption,0.40,58,79,330,70,2
B,Integration Capture,0.20,72,105,360,80,2
C,Compute Retrenchment,0.15,42,57,235,55,2
D,China Displacement,0.10,49,64,330,70,2
E,Qualification Erosion,0.10,52,65,330,70,2
F,Taiwan Disruption,0.02,38,61,290,65,2
G,Export Suspension,0.02,46,70,330,70,2
H,Creditor Restructuring,0.01,,,,,
'@ | ConvertFrom-Csv

function Get-CagrPct([double]$start, [double]$end, [int]$years) {
    [math]::Round(100 * ([math]::Pow($end / $start, 1.0 / $years) - 1), 1)
}

$todayMarket = $newWFE + $newPackaging + $serviceAndUsed
$todayShare = [math]::Round(100 * ($latestRevenue - $latestOther) / $todayMarket, 1)
$probability = [decimal]0
foreach ($scenario in $scenarios) {
    $weight = [decimal]$scenario.Probability
    if ($weight -lt 0.01 -or ($weight -ge 0.10 -and $weight % 0.05 -ne 0)) {
        throw "Invalid probability for $($scenario.ID)"
    }
    $probability += $weight
}
if ($probability -ne 1) { throw "Probabilities sum to $probability" }

Write-Output "Current main market: $todayMarket. Current AMAT share proxy: $todayShare%. Probability sum: $probability."
Write-Output ('AMAT historical CAGR: FY18 to FY26 {0}%; FY19 to FY26 {1}%; FY21 to FY26 {2}%; FY22 to FY26 {3}%; FY25 to FY26 {4}%.' -f
    (Get-CagrPct $pastRevenue.Year2018 $latestRevenue 8), (Get-CagrPct $pastRevenue.Year2019 $latestRevenue 7),
    (Get-CagrPct $pastRevenue.Year2021 $latestRevenue 5), (Get-CagrPct $pastRevenue.Year2022 $latestRevenue 4),
    (Get-CagrPct $pastRevenue.Year2025 $latestRevenue 1))
Write-Output ('SEMI historical total OEM equipment CAGR: CY18 to CY25 {0}%; CY19 to CY25 {1}%; CY22 to CY25 {2}%.' -f
    (Get-CagrPct $pastTotalEquipment.Year2018 $pastTotalEquipment.Year2025 7),
    (Get-CagrPct $pastTotalEquipment.Year2019 $pastTotalEquipment.Year2025 6),
    (Get-CagrPct $pastTotalEquipment.Year2022 $pastTotalEquipment.Year2025 3))

$rows = foreach ($scenario in $scenarios | Where-Object P5Revenue) {
    $revenue5 = [double]$scenario.P5Revenue
    $revenue10 = [double]$scenario.P10Revenue
    $market10 = [double]$scenario.P10NewTools + [double]$scenario.P10ServiceAndUsed
    [pscustomobject]@{ID=$scenario.ID; P5Revenue=$revenue5; P10Revenue=$revenue10; P10Market=$market10
        P10SharePct=[math]::Round(100*($revenue10-[double]$scenario.P10Other)/$market10,1)
        MarketCagrPct=(Get-CagrPct $todayMarket $market10 $period10)
        RevenueCagrToP5Pct=(Get-CagrPct $latestRevenue $revenue5 $period5)
        RevenueCagrP5ToP10Pct=(Get-CagrPct $revenue5 $revenue10 ($period10-$period5))
        RevenueCagrToP10Pct=(Get-CagrPct $latestRevenue $revenue10 $period10)}
}
$rows | Format-Table -AutoSize | Out-String -Width 200 | Write-Output
