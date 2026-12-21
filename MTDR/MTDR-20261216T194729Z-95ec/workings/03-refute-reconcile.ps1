$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
Set-Location -LiteralPath $PSScriptRoot

# S&P Global Market Intelligence through Simply Wall St, growth forecast table,
# USD bn, snapshot December 14, 2026, retrieved December 16, 2026.
$annualSales = @([decimal]4.349,[decimal]4.821,[decimal]4.776)
$annualEarnings = @([decimal]0.8324,[decimal]1.191,[decimal]0.9575)
$shares = [decimal]0.123827774
$periodDays = @(365,366)
$stub = [decimal]15/365
$r = [decimal]0.0946
$g = [decimal]0.02

$schedules = Import-Csv -LiteralPath .\03-refute-schedules.csv
$values = Import-Csv -LiteralPath .\03-refute-values.csv
$stages = Import-Csv -LiteralPath .\03-refute-change-stages.csv
$modeled = Import-Csv -LiteralPath .\02-model-values.csv
$names = @{}
foreach ($row in $modeled) { $names[$row.ID] = $row.Name }
if ($schedules.Count -ne 50 -or $values.Count -ne 6) { throw 'Incorrect schedule or scenario count.' }

function Format-Decimal([decimal]$value,[int]$places=3) {
  $value.ToString("F$places",[Globalization.CultureInfo]::InvariantCulture)
}
function To-Cent([decimal]$value) { [decimal]::Round($value,2,[MidpointRounding]::AwayFromZero) }

[decimal]$sumP = 0
[decimal]$weightedUnrounded = 0
[decimal]$weightedPrinted = 0
$jsonEntries = foreach ($case in $values) {
  $p = [decimal]$case.P
  $sumP += $p
  if ($p -ge 0.10 -and $p % [decimal]0.05 -ne 0) { throw "Probability increment failed for $($case.ID)." }
  if ($p % [decimal]0.01 -ne 0) { throw "Probability precision failed for $($case.ID)." }
  if ($case.ID -ne 'F') {
    if ([Math]::Abs([decimal]$case.TInvest-([decimal]$case.TNopat*$g/$r)) -gt [decimal]0.000000001) { throw 'Terminal investment identity failed.' }
    if ([Math]::Abs([decimal]$case.ExplicitPV+[decimal]$case.TerminalPV-[decimal]$case.Raw*$shares) -gt [decimal]0.000000001) { throw 'DCF total failed.' }
  }
  $fv = To-Cent $case.Value
  $weightedUnrounded += $p*[decimal]$case.Value
  $weightedPrinted += $p*$fv
  if (-not $names.ContainsKey($case.ID)) { throw 'Missing scenario name.' }
  '  {"name": "'+$names[$case.ID]+'", "probability": '+(Format-Decimal $p 2)+', "fair_value": '+(Format-Decimal $fv 2)+'}'
}
if ([Math]::Abs($sumP-1) -gt [decimal]0.000000001) { throw 'Probability sum failed.' }
if ((To-Cent $weightedUnrounded) -ne (To-Cent $weightedPrinted)) { throw 'Rounded and unrounded weighted results disagree.' }
$json = '[' + [Environment]::NewLine + ($jsonEntries -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']'
$parsed = ConvertFrom-Json $json
if ($parsed.Count -ne $values.Count) { throw 'JSON scenario count failed.' }
for ($i=0;$i -lt $parsed.Count;$i++) {
  if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
      $parsed[$i].name -ne $names[$values[$i].ID] -or [decimal]$parsed[$i].probability -ne [decimal]$values[$i].P -or
      [decimal]$parsed[$i].fair_value -ne (To-Cent $values[$i].Value)) { throw 'JSON mismatch.' }
}
$json | Set-Content -LiteralPath .\03-refute-verified-json.txt -Encoding UTF8

$log = foreach ($item in $stages | Where-Object { [int]$_.Stage -gt 0 }) {
  $prior = $stages | Where-Object { $_.ID -eq $item.ID -and [int]$_.Stage -eq ([int]$item.Stage-1) }
  if ([decimal]$prior.Value -eq [decimal]$item.Value -and [decimal]$prior.P -eq [decimal]$item.P) { continue }
  [pscustomobject]@{Finding=('F'+$item.Stage); ID=$item.ID; ProbabilityBefore=$prior.P; ProbabilityAfter=$item.P; Before=(To-Cent $prior.Value); After=(To-Cent $item.Value); Effect=([decimal]$item.Value-[decimal]$prior.Value)}
}
$log | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath .\03-refute-change-log.csv

$consensus = for ($p=1;$p -le 2;$p++) {
  $right = 1-[decimal]15/$periodDays[$p-1]
  $consRevenue = $annualSales[$p-1]*$stub+$annualSales[$p]*$right
  $consNI = $annualEarnings[$p-1]*$stub+$annualEarnings[$p]*$right
  $a = $schedules | Where-Object { $_.ID -eq 'A' -and [int]$_.Period -eq $p }
  [decimal]$weightRevenue = 0
  [decimal]$weightNI = 0
  foreach ($case in $values) {
    # Restructuring occurs in P3. A is the pre-event proxy for F in this
    # diagnostic only. There are no modeled revenues or earnings for F.
    $row = if ($case.ID -eq 'F') { $a } else {
      $schedules | Where-Object { $_.ID -eq $case.ID -and [int]$_.Period -eq $p }
    }
    $weightRevenue += [decimal]$case.P*[decimal]$row.Rev
    $weightNI += [decimal]$case.P*[decimal]$row.NI
  }
  $gap = $consNI-[decimal]$a.NI
  $scale = ($consRevenue-[decimal]$a.Rev)*[decimal]$a.NI/[decimal]$a.Rev
  [pscustomobject]@{P=$p; ConsRevenue=$consRevenue; ConsNI=$consNI; ConsEPS=($consNI/$shares); WeightedRevenue=$weightRevenue;
    WeightedNI=$weightNI; WeightedEPS=($weightNI/$shares); ARevenue=$a.Rev; ANI=$a.NI; AEPS=([decimal]$a.NI/$shares);
    Gap=$gap; Scale=$scale; BasisAndMargin=($gap-$scale)}
}
$consensus | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath .\03-refute-consensus.csv

$changed = foreach ($case in $values | Where-Object ID -ne F) {
  "### $($case.ID)"
  ''
  $header = '| P | Revenue | Book NI / cash NI | End WC / change | Net borrowing | Owner CF | Net assets / debt / equity |'
  $alignment = '|---:|---:|---:|---:|---:|---:|---:|'
  if ($case.ID -eq 'D') {
    $header += ' Woodford wells | D&A / capex / land |'
    $alignment += '---:|---:|'
  }
  $header
  $alignment
  foreach ($row in $schedules | Where-Object ID -eq $case.ID) {
    if ([Math]::Abs([decimal]$row.Assets-[decimal]$row.Debt-[decimal]$row.Equity) -gt [decimal]0.000000001) {
      throw "Balance identity failed in $($row.ID) P$($row.Period)."
    }
    if ([Math]::Abs([decimal]$row.CashNI-[decimal]$row.NetInvestment+[decimal]$row.NewDebt-[decimal]$row.FCFE) -gt [decimal]0.000000001) {
      throw "Owner cash flow identity failed in $($row.ID) P$($row.Period)."
    }
    $fields = @(
      $row.Period
      (Format-Decimal $row.Rev)
      ((Format-Decimal $row.NI)+' / '+(Format-Decimal $row.CashNI))
      ((Format-Decimal $row.WC)+' / '+(Format-Decimal $row.ChangeWC))
      (Format-Decimal $row.NewDebt)
      (Format-Decimal $row.FCFE)
      ((Format-Decimal $row.Assets)+' / '+(Format-Decimal $row.Debt)+' / '+(Format-Decimal $row.Equity))
    )
    if ($case.ID -eq 'D') {
      $fields += (Format-Decimal $row.WoodfordWells 2)
      $fields += ((Format-Decimal $row.DA)+' / '+(Format-Decimal $row.Capex)+' / '+(Format-Decimal $row.Land))
    }
    '| '+($fields -join ' | ')+' |'
  }
  ''
}
$changed | Set-Content -LiteralPath .\03-refute-corrected-schedules.md -Encoding UTF8
if (([decimal]3.696277+[decimal]3.020672-[decimal]2.848285) -ne [decimal]3.868664) { throw 'Trailing revenue check failed.' }
if (([decimal]0.759221+[decimal]0.526900-[decimal]0.566674) -ne [decimal]0.719447) { throw 'Trailing earnings check failed.' }
'Printed weighted {0:F6}. Full-precision weighted {1:F6}. Probability {2:F9}.' -f $weightedPrinted,$weightedUnrounded,$sumP
$consensus | Format-List
$json
