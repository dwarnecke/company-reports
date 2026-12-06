$ErrorActionPreference = 'Stop'

$annualSales = [decimal]6720
$segments = @(
    [pscustomobject]@{ Name = 'Health and Wellness'; Sales = 2697; PriorSales = 2697; Profit = 678 }
    [pscustomobject]@{ Name = 'Household'; Sales = 1787; PriorSales = 2001; Profit = 192 }
    [pscustomobject]@{ Name = 'Lifestyle'; Sales = 1123; PriorSales = 1303; Profit = 208 }
    [pscustomobject]@{ Name = 'International'; Sales = 1113; PriorSales = 1065; Profit = 113 }
)
$outcomeRecord = Join-Path $PSScriptRoot '..\outcomes.json'
if (-not (Test-Path -LiteralPath $outcomeRecord)) {
    $outcomeRecord = Join-Path $PSScriptRoot '03-refute-checked-outcomes.json'
}
$outcomes = Get-Content -LiteralPath $outcomeRecord -Raw | ConvertFrom-Json
$regularClose = [decimal]112.74
$marketRate = [decimal]'.09'

$probabilitySum = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += [decimal]$outcome.probability
    $weightedValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
}
if ($outcomes.Count -ne 6 -or $probabilitySum -ne 1 -or $weightedValue -ne [decimal]'85.5233') {
    throw 'The final outcome weights or values do not match the report inputs.'
}
$maximumOutcome = [decimal](($outcomes | Measure-Object -Property fair_value -Maximum).Maximum)
if ($regularClose -le $maximumOutcome) { throw 'The quote comparison does not match the report.' }

$segments | ForEach-Object {
    [pscustomobject]@{
        Segment = $_.Name
        RevenueShare = ([decimal]$_.Sales / $annualSales).ToString('P1')
        Growth = ([decimal]$_.Sales / [decimal]$_.PriorSales - 1).ToString('P1')
        OperatingMargin = ([decimal]$_.Profit / [decimal]$_.Sales).ToString('P1')
    }
} | Format-Table -AutoSize
"Weighted value: $weightedValue. Dollar presentation: $([decimal]::Round($weightedValue, 0))."
"Regular close: $regularClose. Dollar presentation: $([decimal]::Round($regularClose, 0))."
"Market rate: $($marketRate.ToString('P1'))."
