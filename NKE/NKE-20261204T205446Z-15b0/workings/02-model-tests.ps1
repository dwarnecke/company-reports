param([switch]$PassThru)
$ErrorActionPreference = 'Stop'

# One-at-a-time ranges anchored in the fiscal statements, past cycles,
# management's charge framework, and reconstructed opening balances.
$ranges = [ordered]@{
    MarginRecovery = @(-0.022,0.022)
    WestVolume = @(-0.020,0.017)
    ChinaVolume = @(-0.055,0.055)
    RealizedPrice = @(-0.0035,0.0045)
    Pace = @(0.30,1.70)
    G = @(0.020,0.038)
    ROIC = @(-0.0225,0.040)
    Capex = @(-0.003,0.005)
    DA = @(-0.002,0.002)
    WCDays = @(-12,17)
    Tax = @(-0.025,0.025)
    Interest = @(-0.004,0.012)
    CashBridge = @(-800,850)
    CashMinimum = @(1800,3300)
    CycleDepth = @(0.034,0.14)
    ExitCost = @(300,1400)
    P1Sales = @(-0.027,0.023)
    BrandCosts = @(-400,500)
}
$model = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$base = & $model -PassThru
$rows = foreach ($key in $ranges.Keys) {
    $low = [decimal]$ranges[$key][0]
    $high = [decimal]$ranges[$key][1]
    $atLow = & $model -PassThru -Override @{$key=$low}
    $atHigh = & $model -PassThru -Override @{$key=$high}
    [pscustomobject]@{
        Assumption=$key; Low=$low; High=$high; Base=$base.Weighted
        WeightedLow=$atLow.Weighted; WeightedHigh=$atHigh.Weighted
        Span=[math]::Abs($atHigh.Weighted-$atLow.Weighted)
    }
}
$minus = & $model -PassThru -RateChange ([decimal](-0.01))
$plus = & $model -PassThru -RateChange ([decimal]0.01)
$noDebt = & $model -PassThru -NoNewBorrowing
$prefade = & $model -PassThru -HoldRatios
$sensitivity = for ($i=0; $i -lt $base.Summary.Count; $i++) {
    [pscustomobject]@{
        ID=$base.Summary[$i].ID; Base=$base.Summary[$i].PerShare
        Minus100bp=$minus.Summary[$i].PerShare; Plus100bp=$plus.Summary[$i].PerShare
        WithoutNewBorrowing=$noDebt.Summary[$i].PerShare
        PrefadeRatios=$prefade.Summary[$i].PerShare
    }
}
$ranked = $rows | Sort-Object -Property Span -Descending
if ($PassThru) { return [pscustomobject]@{ Base=$base; Ranking=$ranked; Sensitivities=$sensitivity } }
$ranked | Export-Csv (Join-Path $PSScriptRoot '02-model-evidence-tests.csv') -NoTypeInformation
$sensitivity | Export-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
$ranked | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize

