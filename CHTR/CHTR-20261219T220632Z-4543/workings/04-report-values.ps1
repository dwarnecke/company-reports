$ErrorActionPreference = 'Stop'
$powershellDecimalCheck = [decimal]121 / [decimal]1.1 / [decimal]1.1
if ([math]::Abs($powershellDecimalCheck - 100) -gt [decimal]0.000000001) { throw 'Decimal check failed' }

# Use the final outcome table's machine-readable copy for the weighted value.
$refute = Get-Content -LiteralPath (Join-Path (Split-Path $PSScriptRoot) '03-refute.md') -Raw -Encoding UTF8
$json = [regex]::Match($refute, '(?ms)^```json\r?\n(?<outcomes>.*?)^\x60\x60\x60\s*$')
if (-not $json.Success) { throw 'Final outcome JSON was not found' }
$outcomes = ConvertFrom-Json -InputObject $json.Groups['outcomes'].Value
$fullValue = [decimal]0
$totalProbability = [decimal]0
foreach ($outcome in $outcomes) {
    $fullValue += [decimal]$outcome.probability * [decimal]$outcome.fair_value
    $totalProbability += [decimal]$outcome.probability
    '{0}, probability {1:P0}, fair value {2}' -f $outcome.name,[decimal]$outcome.probability,
        [decimal]::Round([decimal]$outcome.fair_value,0,[MidpointRounding]::AwayFromZero)
}
if ($totalProbability -ne 1) { throw 'Probability total is not one' }
'Weighted before display {0:F4}; report {1:F0}' -f $fullValue,
    [decimal]::Round($fullValue,0,[MidpointRounding]::AwayFromZero)

# Obtain full-precision inputs for rounding sensitivity figures to whole dollars.
$null = . (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -PassData
$tests = @(
    (Get-AuditStage 5 ($r-[decimal]0.01) Base).Cases
    (Get-AuditStage 5 ($r+[decimal]0.01) Base).Cases
    (Get-AuditStage 5 $r NoBorrow).Cases
    (Get-AuditStage 5 $r Hold).Cases
)
foreach ($caseId in @('A','B','C')) {
    $values = foreach($test in $tests) {
        $amount = $test[$caseId].V
        '{0:F5} -> {1:F0}' -f $amount,[decimal]::Round($amount,0,[MidpointRounding]::AwayFromZero)
    }
    '{0}: {1}' -f $caseId,($values -join ', ')
}
