$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$source = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$recomputed = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.json') | ConvertFrom-Json

# Run the original model engine with only the confirmed corrections and compare
# it with the separately implemented rebuild before certifying the print values.
$fixes = [ordered]@{
    '([decimal]0.90 / [decimal]1.045), [decimal]0.93' = '([decimal]0.90 / [decimal]1.050), (([decimal]1162 / [decimal]1219) / ([decimal]1.050 * [decimal]1.047))'
    '$capexRatio = [decimal]$a.Capex[$i] + $inputs.CapexShift * $phase' = '$capexRatio = [decimal]$a.Capex[$i] + $inputs.CapexShift * $phase + $sbcRatio * ([decimal]123 / [decimal]1079)'
}
foreach ($old in $fixes.Keys) {
    $occurrences = [regex]::Matches($source,[regex]::Escape($old)).Count
    if ($occurrences -ne 1) { throw "Expected one occurrence of confirmed formula: $old" }
    $source = $source.Replace($old,$fixes[$old])
}
$engine = [scriptblock]::Create($source)
$modes = [ordered]@{Base='Value'; Minus100='Minus100'; Plus100='Plus100'; NoNewDebt='NoNewDebt'; PreFade='PreFade'}
$checks = @{Revenue='Revenue'; EBIT='EBIT'; NetIncome='NI'; Investment='NetInvestment'; Borrowing='NewDebt'; OwnerCF='Cash'; PVCF='PV'; Debt='Debt'; InvestedCapital='IC'; OperatingEquity='Equity'}
$tolerance = [decimal]0.00000001
foreach ($mode in $modes.Keys) {
    $result = & $engine -Mode $mode -ReturnObject
    foreach ($j in 0..4) {
        $originalEngine = $result.Cases[$j]
        $reference = $recomputed.Sensitivities[$j]
        if ($mode -eq 'Base') { $reference = $recomputed.Final[$j] }
        $column = $modes[$mode]
        if ($originalEngine.Id -ne $reference.ID -or [math]::Abs($originalEngine.Value - [decimal]$reference.$column) -gt $tolerance) { throw "Valuation mismatch for $($reference.ID) $mode" }
        if ($mode -ne 'Base' -or $j -eq 4) { continue }
        if ([math]::Abs($originalEngine.TerminalValue - [decimal]$reference.TerminalValue) -gt $tolerance) { throw "Terminal mismatch for $($reference.ID)" }
        foreach ($row in $originalEngine.Rows) {
            $rebuilt = $reference.Rows[$row.P-1]
            foreach ($field in $checks.Keys) {
                if ([math]::Abs($row.$field - [decimal]$rebuilt.($checks[$field])) -gt $tolerance) { throw "$($reference.ID) P$($row.P) $field differs" }
            }
        }
    }
}

$invariant = [Globalization.CultureInfo]::InvariantCulture
$lines = @(foreach ($case in $recomputed.Comparison) {
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $case.Name,([decimal]$case.Probability).ToString('0.00',$invariant),([decimal]$case.After).ToString('0.00',$invariant)
})
$printedJson = "[`n" + ($lines -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $printedJson
if ($parsed.Count -ne 5) { throw 'Wrong number of JSON cases' }
[decimal]$probabilitySum = 0; [decimal]$price = 0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $row = $parsed[$i]; $saved = $recomputed.Comparison[$i]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'Wrong JSON schema' }
    if ($saved.Name -cne $row.name -or [decimal]$saved.Probability -ne [decimal]$row.probability -or [decimal]$saved.After -ne [decimal]$row.fair_value) { throw 'Printed outcome mismatch' }
    $probabilitySum += [decimal]$row.probability
    $price += [decimal]$row.probability*[decimal]$row.fair_value
}
if ([math]::Abs($probabilitySum-1) -gt [decimal]0.000000001 -or $price -ne [decimal]$recomputed.Constants.WeightedFinal) { throw 'Printed weighted value mismatch' }
$printedJson | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')
'Original engine and independent rebuild match in all five modes. All 40 annual balance sheets reconcile.'
'Printed JSON probability {0:F9} and weighted value {1:F4} ({1:F2} to the cent).' -f $probabilitySum,$price
$printedJson
