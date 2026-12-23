# Audit the independent rebuild, produce the diagnostic and render final tables.
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$StageData = Import-Csv (Join-Path $PSScriptRoot '03-refute-stages.csv')
$FinalData = Import-Csv (Join-Path $PSScriptRoot '03-refute-results.csv')
$UnchangedEarlier = Import-Csv (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$OperatingData = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$ModelDiagnostic = Import-Csv (Join-Path $PSScriptRoot '03-refute-model-diagnostics.csv')
$Culture = [cultureinfo]::InvariantCulture

# MarketScreener, Projected Income Statement annual and quarterly, read Dec 21, 2026.
$Street = @{
    Rev27=95.949d; Rev28=134.184d; Ni27=25.776d; Ni28=39.383d
    RevQ426=17.057d; RevQ427=29.172d; RevQ128=28.793d; RevQ228=30.744d; RevQ328=33.807d
    NiQ426=4.112d; NiQ427=8.440d; NiQ128=8.736d; NiQ228=9.239d; NiQ328=10.616d
    PublishedEps27=15.47d; PublishedEps28=23.06d
}
$Q426End = [datetime]'2026-12-26'
$Q427End = [datetime]'2027-12-25'
$Q428End = [datetime]'2028-12-30'
$Q328End = [datetime]'2028-09-23'
$P0End = [datetime]'2026-12-21'
$P1End = $P0End.AddYears(1)
$P2End = $P0End.AddYears(2)

function Number($Value, [string]$Format='0.00') { ([double]$Value).ToString($Format,$Culture) }
function Round-Cent($Value) { [math]::Round([decimal]$Value,2,[MidpointRounding]::AwayFromZero) }
function Sum-Value($Rows) {
    $total = [decimal]0
    $p = [decimal]0
    foreach ($row in $Rows) { $p += [decimal]$row.P; $total += [decimal]$row.P*[decimal]$row.Value }
    if ($p -ne 1d) { throw "Stage probabilities $p" }
    return $total
}

$original = @($StageData | Where-Object Stage -eq 'Original')
$expected = @{}
foreach ($row in $UnchangedEarlier) { $expected[$row.ID] = Round-Cent $row.Value }
foreach ($row in $original) {
    if ([decimal]$row.Value -ne $expected[$row.ID]) { throw "Independent reproduction differs at $($row.ID)." }
}

$flow26 = ($Q426End-$P0End).Days/91d
$flow27 = ($Q427End-$P1End).Days/91d
$flow28 = ($Q428End-$P2End).Days/($Q428End-$Q328End).Days
$diagnostics = [Collections.Generic.List[object]]::new()
foreach ($period in 1..2) {
    $streetRev = if ($period -eq 1) { $Street.Rev27+$flow26*$Street.RevQ426-$flow27*$Street.RevQ427 } else { $Street.Rev28+$flow27*$Street.RevQ427-$flow28*($Street.Rev28-$Street.RevQ128-$Street.RevQ228-$Street.RevQ328) }
    $streetNi = if ($period -eq 1) { $Street.Ni27+$flow26*$Street.NiQ426-$flow27*$Street.NiQ427 } else { $Street.Ni28+$flow27*$Street.NiQ427-$flow28*($Street.Ni28-$Street.NiQ128-$Street.NiQ228-$Street.NiQ328) }
    $diagnostics.Add([pscustomobject]@{ Period=$period; Series='Rebased consensus'; Revenue=$streetRev; NetIncome=$streetNi; EPS=$streetNi/$BaseShares })
    $base = $ModelDiagnostic | Where-Object { $_.ID -eq 'A' -and [int]$_.Period -eq $period }
    $weightedRevenue = 0d
    $weightedIncome = 0d
    foreach ($row in ($ModelDiagnostic | Where-Object { [int]$_.Period -eq $period })) {
        $weightedRevenue += [decimal]$row.Probability*[decimal]$row.Revenue
        $weightedIncome += [decimal]$row.Probability*[decimal]$row.Income
    }
    $diagnostics.Add([pscustomobject]@{ Period=$period; Series='Weighted model'; Revenue=$weightedRevenue; NetIncome=$weightedIncome; EPS=$weightedIncome/$BaseShares })
    $diagnostics.Add([pscustomobject]@{ Period=$period; Series='A, most likely'; Revenue=$base.Revenue; NetIncome=$base.Income; EPS=$base.EPS })
}

$output = [Collections.Generic.List[string]]::new()
$output.Add(('Fiscal stub flows {0} / {1} / {2}' -f $flow26,$flow27,$flow28))
$output.Add('| Period | Series | Revenue | Net income | EPS |')
$output.Add('|---|---|---:|---:|---:|')
foreach ($row in $diagnostics) { $output.Add('| '+$row.Period+' | '+$row.Series+' | '+(Number $row.Revenue)+' | '+(Number $row.NetIncome)+' | '+(Number $row.EPS)+' |') }
$diagnostics | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-consensus.csv')

$compact = [Collections.Generic.List[string]]::new()
$compact.Add('| ID/P | DC / Client+Game / Embedded | COGS / R&D / SG&A / SBC | Loss / Amort | EBIT / Int / Tax / NI | Capex / D&A / dWC / Other | Inv / Borrow / OCF | WC / PPE / Intang | IC / Debt / Eq |')
$compact.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($o in $OperatingData) {
    $dc = [double]$o.CPU+[double]$o.AI+[double]$o.Network
    $cg = [double]$o.Client+[double]$o.Gaming
    $groupParts = @(
        @($dc,$cg,$o.Embedded),@($o.Cost,$o.Rd,$o.Sga,$o.Sbc),@($o.Loss,$o.Amort),@($o.Ebit,$o.Interest,$o.Tax,$o.Income),
        @($o.Capex,$o.Da,$o.DeltaWc,$o.Other),@($o.Investment,$o.Borrow,$o.Fcfe),@($o.Wc,$o.Ppe,$o.Intangibles),@($o.Assets,$o.Debt,$o.Equity)
    )
    $values = foreach ($group in $groupParts) { ($group | ForEach-Object { Number $_ '0.0' }) -join '/' }
    $compact.Add('| '+$o.ID+$o.Period+' | '+($values -join ' | ')+' |')
}
$compact | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-schedules.md')

$output.Add('')
$output.Add('| ID | Original | Independent | Corrected | P5/P10 | Low | High | No borrowing | Peak | P10 EBIT margin | Explicit PV / Terminal PV |')
$output.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $FinalData) {
    $orig = $original | Where-Object ID -eq $row.ID
    $last = $OperatingData | Where-Object { $_.ID -eq $row.ID -and $_.Period -eq '10' }
    $originalCell = if ($null -eq $orig) {'n/a'} else { Number $orig.Value }
    $originalModeled = if (!$expected.ContainsKey($row.ID)) {'n/a'} else { Number $expected[$row.ID] }
    $pSize = if (!$row.P5) {'n/a'} else { (Number $row.P5 '0.0')+'/'+(Number $row.P10 '0.0') }
    $lastMargin = if (!$last) {'n/a'} else { Number $last.Margin 'P1' }
    $pvs = if (!$row.ExplicitPV) {'n/a'} else { (Number $row.ExplicitPV)+'/'+(Number $row.TerminalPV) }
    $v = @($row.ID,$originalModeled,$originalCell,(Number $row.Value),$pSize,(Number $row.Low),(Number $row.High),(Number $row.NoBorrow),(Number $row.PeakValue),$lastMargin,$pvs)
    $output.Add('| '+($v -join ' | ')+' |')
}

$output.Add('')
$output.Add('| ID | Ordinary downturn period | Revenue drop | EBIT margin drop (pp) | P5 gap | P10 gap | P10 sales growth | Terminal NI / investment / borrowing / owner flow | Terminal value |')
$output.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in ($FinalData | Where-Object ID -ne 'G')) {
    $period = switch ($row.ID) { E { 3 } F { 7 } default { 4 } }
    $schedule = @($OperatingData | Where-Object ID -eq $row.ID)
    if ($schedule.Count -ne 10) { throw "Wrong number of periods for $($row.ID)." }
    foreach ($record in $schedule) {
        $operatingBalanceDifference = [decimal]$record.Assets-[decimal]$record.Debt-[decimal]$record.Equity
        $cashFlowDifference = [decimal]$record.Income-[decimal]$record.Investment+[decimal]$record.Borrow-[decimal]$record.Fcfe
        if ([math]::Abs($operatingBalanceDifference) -gt 1e-7 -or [math]::Abs($cashFlowDifference) -gt 1e-7) { throw "Schedule fails to reconcile at $($row.ID)$($record.Period)." }
    }
    $drop = 1-[double]$schedule[$period-1].Revenue/[double]$schedule[$period-2].Revenue
    $marginDrop = 100*([double]$schedule[$period-2].Margin-[double]$schedule[$period-1].Margin)
    if ($marginDrop -lt 3.6) { throw "Ordinary downturn is too shallow at $($row.ID)." }
    $gap5 = [double]$row.P5/[double]$row.Target5-1
    $gap10 = [double]$row.P10/[double]$row.Target10-1
    if ([math]::Abs($gap5) -gt .25 -or [math]::Abs($gap10) -gt .25) { throw "Size needs review at $($row.ID)." }
    $runRateGrowth = [double]$schedule[9].Revenue/[double]$schedule[8].Revenue-1
    if ([math]::Abs($runRateGrowth-$LongGrowth) -gt .02) { throw "Terminal revenue growth lacks convergence at $($row.ID)." }
    $terminal = ($row.TerminalNi,$row.TerminalInv,$row.TerminalBorrow,$row.TerminalCash | ForEach-Object { Number $_ }) -join '/'
    $v = @($row.ID,$period,(Number $drop '0.0%'),(Number $marginDrop '0.0'),(Number $gap5 '0.0%'),(Number $gap10 '0.0%'),(Number $runRateGrowth '0.0%'),$terminal,(Number $row.TerminalValue))
    $output.Add('| '+($v -join ' | ')+' |')
}

$stageList = @('Original','F1','F2','F3','F4','F5')
$output.Add('')
$output.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$output.Add('|---|---|---|---|')
for ($i=1;$i -lt $stageList.Count;$i++) {
    $before = @($StageData | Where-Object Stage -eq $stageList[$i-1])
    $after = @($StageData | Where-Object Stage -eq $stageList[$i])
    foreach ($row in $after) {
        $prev = $before | Where-Object ID -eq $row.ID
        if ($prev.P -eq $row.P -and $prev.Value -eq $row.Value) { continue }
        $fromP = if ($prev) { Number $prev.P } else {'0.00'}
        $fromValue = if ($prev) { Number $prev.Value } else {'n/a'}
        $output.Add('| '+$stageList[$i]+' | '+$row.ID+' | '+$fromP+' -> '+(Number $row.P)+' | '+$fromValue+' -> '+(Number $row.Value)+' |')
    }
}

$jsonRows = foreach ($row in $FinalData) {
    '  {"name": "'+$row.Name+'", "probability": '+(Number $row.Probability)+', "fair_value": '+(Number $row.Value)+'}'
}
$json = '['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$json | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-outcomes.json')
$decoded = $json | ConvertFrom-Json
$weighted = [decimal]0
$p = [decimal]0
foreach ($row in $decoded) { $weighted += [decimal]$row.probability*[decimal]$row.fair_value; $p += [decimal]$row.probability }
$baseDecimal = Sum-Value $original
$f1Decimal = Sum-Value @($StageData | Where-Object Stage -eq 'F1')
$f2Decimal = Sum-Value @($StageData | Where-Object Stage -eq 'F2')
$f3Decimal = Sum-Value @($StageData | Where-Object Stage -eq 'F3')
$f4Decimal = Sum-Value @($StageData | Where-Object Stage -eq 'F4')
$f5Decimal = Sum-Value @($StageData | Where-Object Stage -eq 'F5')
if ($weighted -ne $f5Decimal -or $p -ne 1d) { throw 'JSON fails weighted printed-table arithmetic.' }
$output.Add('')
$output.Add(('Stage weights {0:F4} / {1:F4} / {2:F4} / {3:F4} / {4:F4} / {5:F4}; final rounded {6:F2}' -f $baseDecimal,$f1Decimal,$f2Decimal,$f3Decimal,$f4Decimal,$f5Decimal,(Round-Cent $weighted)))
$output.Add($json)
$output | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-checks.md')
$output
