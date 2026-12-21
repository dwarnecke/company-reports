$ErrorActionPreference = 'Stop'
$values = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv'))
$values += [pscustomobject]@{Id='G'; Name='Creditor Restructuring'; P='0.01'; Value='0'}
$schedules = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv'))
$sens = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv'))
if ($values.Count -ne 7 -or $schedules.Count -ne 60 -or $sens.Count -ne 6) { throw 'Missing outcome or schedule.' }
[decimal]$tolerance = 0.000000001D
foreach ($row in $schedules) {
    [decimal]$funding = [decimal]$row.Debt + [decimal]$row.Deposits + [decimal]$row.TaxDue + [decimal]$row.Equity
    [decimal]$segmentEbit = [decimal]$row.CloudEbit + [decimal]$row.CoreEbit + [decimal]$row.MobileEbit + [decimal]$row.AutoEbit + [decimal]$row.OtherEbit + [decimal]$row.Unallocated
    [decimal]$segmentSales = [decimal]$row.Cloud + [decimal]$row.Core + [decimal]$row.Mobile + [decimal]$row.Auto + [decimal]$row.Other
    [decimal]$cashCheck = [decimal]$row.Net + [decimal]$row.Da - [decimal]$row.Capex - [decimal]$row.Wc - [decimal]$row.OtherInv + [decimal]$row.Borrow
    if ([math]::Abs($funding - [decimal]$row.Assets) -gt $tolerance -or [math]::Abs($segmentEbit - [decimal]$row.Ebit) -gt $tolerance -or [math]::Abs($segmentSales - [decimal]$row.Sales) -gt $tolerance -or [math]::Abs($cashCheck - [decimal]$row.Owner) -gt $tolerance) {
        throw "Schedule failed at $($row.Id)/$($row.P)."
    }
}
foreach ($row in ($values | Where-Object Id -ne 'G')) {
    [decimal]$targetInvestment = 0.035D/[decimal]$row.R*[decimal]$row.TerminalNOPAT
    if ([math]::Abs($targetInvestment - [decimal]$row.TerminalReinvest) -gt $tolerance) { throw "Terminal investment failed at $($row.Id)." }
}

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('[')
[decimal]$probabilitySum=0
[decimal]$weighted=0
for ($i=0; $i -lt $values.Count; $i++) {
    $outcome=$values[$i]
    [decimal]$probability=$outcome.P
    [decimal]$value=[math]::Round([decimal]$outcome.Value,2)
    $comma=','
    if ($i -eq $values.Count-1) { $comma='' }
    if ($probability -ge 0.10D -and $probability%0.05D -ne 0D) { throw 'Probability interval failed.' }
    $fields = '"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2}' -f $outcome.Name,$probability,$value
    $lines.Add('  {' + $fields + '}' + $comma)
    $probabilitySum+=$probability
    $weighted+=$probability*$value
}
$lines.Add(']')
$json=$lines -join [Environment]::NewLine
[object[]]$decoded = ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne 7 -or [math]::Abs($probabilitySum-1D) -gt $tolerance -or [math]::Round($weighted,2) -ne 633.80D) {
    throw ('Output check failed: count {0}, probability {1}, weighted {2}.' -f $decoded.Count,$probabilitySum,$weighted)
}
for ($k=0; $k -lt $decoded.Count; $k++) {
    if (@($decoded[$k].PSObject.Properties).Count -ne 3) { throw 'Unexpected JSON field.' }
    if ($decoded[$k].Name -ne $values[$k].Name -or [decimal]$decoded[$k].Probability -ne [decimal]$values[$k].P -or [decimal]$decoded[$k].Fair_Value -ne [math]::Round([decimal]$values[$k].Value,2)) { throw 'JSON/table mismatch.' }
}
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding utf8
'60 rows and six terminal reinvestment records passed. Probability {0:F9}; weighted from cents {1:F4}, rounded {1:F2}.' -f $probabilitySum,$weighted
$json
