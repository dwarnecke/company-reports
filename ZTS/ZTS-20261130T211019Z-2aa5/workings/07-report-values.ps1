$ErrorActionPreference = 'Stop'
$reviewPath = Join-Path (Split-Path $PSScriptRoot -Parent) '06-review.md'
$latestFiledRevenue = [decimal]9467
$segmentInputs = @(
    [pscustomobject]@{ Name = 'U.S.'; Sales = [decimal]5097; PriorSales = [decimal]5074; Operating = [decimal]3438 }
    [pscustomobject]@{ Name = 'International'; Sales = [decimal]4254; PriorSales = [decimal]4102; Operating = [decimal]2265 }
)
$lenderShareInputs = @([decimal]9055, [decimal]'11208.4')
$rawClose = [decimal]'81.35'
$seniorCoupon = [decimal]'.050'
$equityCashYieldPremium = [decimal]'.015'
$matureNominalGrowth = [decimal]'.025'
$sensitivities = [ordered]@{
    'Clinical Expansion' = [decimal[]]@('129.82','94.48','95.04','108.58')
    'Portfolio Rotation' = [decimal[]]@('95.79','72.33','72.28','82.50')
    'Channel Repricing' = [decimal[]]@('65.73','51.54','50.32','57.25')
    'Safety Restriction' = [decimal[]]@('80.66','61.40','61.20','68.23')
    'Financial Restructuring' = [decimal[]]@(0,0,0,0)
}

function Round-Number ([decimal]$Value,[int]$Digits) {
    [decimal]::Round($Value,$Digits,[MidpointRounding]::AwayFromZero)
}
function Round-ShareValue ([decimal]$Value) {
    $digits = 0
    if ([Math]::Abs($Value) -lt 5) { $digits = 2 }
    Round-Number $Value $digits
}
$factor = [decimal]1
foreach ($period in 1..2) { $factor *= [decimal]'1.10' }
if ([decimal]121/$factor -ne 100) { throw 'Known decimal check failed' }

$review = Get-Content -LiteralPath $reviewPath -Raw -Encoding UTF8
$json = [regex]::Match($review,'(?s)```json\s*(.*?)\s*```').Groups[1].Value
$outcomes = ConvertFrom-Json -InputObject $json
$weighted = [decimal]0
$totalP = [decimal]0
foreach ($outcome in $outcomes) {
    $probability = [decimal]$outcome.probability
    $value = [decimal]$outcome.fair_value
    $totalP += $probability
    $weighted += $probability*$value
    $rounded = $sensitivities[$outcome.name] | ForEach-Object { Round-ShareValue $_ }
    "Outcome|$($outcome.name)|$probability|$(Round-ShareValue $value)|$($rounded -join '|')"
}
if ($totalP -ne 1) { throw 'Probability check failed' }
"Weighted|$weighted|$(Round-ShareValue $weighted)"
"Quote|$rawClose|$(Round-ShareValue $rawClose)"
foreach ($segment in $segmentInputs) {
    $share = Round-Number (100*$segment.Sales/$latestFiledRevenue) 1
    $growth = Round-Number (100*($segment.Sales/$segment.PriorSales-1)) 1
    $margin = Round-Number (100*$segment.Operating/$segment.Sales) 1
    "Segment|$($segment.Name)|$share|$growth|$margin"
}
"Debt share|$(Round-Number (100*$lenderShareInputs[0]/$lenderShareInputs[1]) 1)"
$requiredEquityCashYield = $seniorCoupon+$equityCashYieldPremium
$marketRate = $requiredEquityCashYield+$matureNominalGrowth
"Market rate|$(Round-Number (200*$marketRate) 0)/2 percent"
