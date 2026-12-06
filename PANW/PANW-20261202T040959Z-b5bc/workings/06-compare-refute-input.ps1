# Emit Refute results as decimals for Compare without modifying its script.
param(
    [int]$MaximumExplicitYears = 0,
    [switch]$PerpetuityReturnEqualsDiscount,
    [decimal]$DiagnosticRate = 0
)
$ErrorActionPreference = 'Stop'
$model = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '05-refute-dcf.ps1')
$rateAnchor = '$g = [decimal]'
$tradeAnchor = '    $rows = @(Build-Trade $case)'
$resultAnchor = '    $start = $base.Annual[0]'
$estateAnchor = 'Write-Output (''E assets='
foreach ($anchor in $rateAnchor,$tradeAnchor,$resultAnchor,$estateAnchor) {
    if ([regex]::Matches($model,[regex]::Escape($anchor)).Count -ne 1) {
        throw "Refute script structure changed at $anchor"
    }
}

$rateDiagnostic = @'
if ($DiagnosticRate -gt 0) { $rate = $DiagnosticRate }
'@
$pathDiagnostic = @'
    if ($MaximumExplicitYears -gt 0 -and $case.Years -gt $MaximumExplicitYears) {
        $case.Years = $MaximumExplicitYears
        $case.PreFade = [Math]::Min($case.PreFade,$MaximumExplicitYears-1)
    }
    if ($PerpetuityReturnEqualsDiscount) { $case.R = [decimal]0 }
'@
$capture = @'
    [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Probability=$case.P; DCF=$base
        Rate=$rate; Growth=$g; TaxRate=$normalizedTax; ShareCount=$shareCount
        ExcessAssets=$excess; OpeningDebt=$note; Years=$case.Years
        Minus100=$lower.Value; Plus100=$higher.Value
        NoBorrow=$noDebt.Value; Frozen=$flat.Value
    }
    continue
'@
$captureEstate = @'
[pscustomobject]@{
    Id='E'; Name='Financial restructuring'; Probability=$estateOdds
    DCF=[pscustomobject]@{ Value=$estateValue }; ShareCount=$shareCount
}
'@
$newline = [Environment]::NewLine
$model = $model.Replace($rateAnchor,$rateDiagnostic+$newline+$rateAnchor)
$model = $model.Replace($tradeAnchor,$pathDiagnostic+$newline+$tradeAnchor)
$model = $model.Replace($resultAnchor,$capture+$newline+$resultAnchor)
$model = $model.Replace($estateAnchor,$captureEstate+$newline+$estateAnchor)
& ([scriptblock]::Create($model)) | Where-Object { $_.PSObject.Properties['DCF'] }
