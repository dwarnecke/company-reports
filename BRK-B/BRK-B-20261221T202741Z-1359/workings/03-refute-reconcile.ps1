param([switch]$WriteTables)
$ErrorActionPreference='Stop'
$run = $PSScriptRoot
$printed = Import-Csv (Join-Path $run '03-refute-outcomes.csv')
$old = Import-Csv (Join-Path $run '02-model-values.csv')
$changed = Import-Csv (Join-Path $run '03-refute-change-log.csv')
$yearly = Import-Csv (Join-Path $run '03-refute-annual.csv')
$previous = Import-Csv (Join-Path $run '02-model-annual.csv')
$scratch = Import-Csv (Join-Path $run '03-refute-independent-values.csv')
$json = Get-Content (Join-Path $run '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$count = (480476*1500+1403805594)/1e9
$officialDiscount=.096
$valuationDate=[datetime]'2026-12-21'
$targetDate=[datetime]'2027-12-31'
$penmarkEquity=1245.315
$penmarkBasisAdjusted=$penmarkEquity/$count/[math]::Pow(1+$officialDiscount,($targetDate-$valuationDate).Days/365.)
$weight = [decimal]0
$fairValue = [decimal]0
for ($k=0;$k -lt $printed.Count;$k++) {
    $scenario=$printed[$k]
    $id=$scenario.Id
    if ($scenario.Name -ne $json[$k].name -or [decimal]$scenario.Value -ne [decimal]$json[$k].fair_value -or
        [decimal]$scenario.Probability -ne [decimal]$json[$k].probability) { throw "CSV and JSON differ in $id" }
    $weight+=[decimal]$scenario.Probability
    $fairValue+=[decimal]$scenario.Probability*[decimal]$scenario.Value
    if ($id -eq 'H') { continue }
    $actualPeriods=@($yearly|Where-Object Id -eq $id)
    if ($actualPeriods.Count -ne 10) { throw "Incomplete schedule for $id" }
    $terminal=(Import-Csv (Join-Path $run '03-refute-terminal.csv'))|Where-Object Id -eq $id
    $reprice=([double]$terminal.PVAnnual+[double]$terminal.PVTV+349.568412857011)/$count
    if ([math]::Round($reprice,2) -ne [double]$scenario.Value) { throw "Schedule and total differ in $id" }
    foreach ($line in $actualPeriods) {
        if ([math]::Abs([double]$line.Assets-[double]$line.OpLiab-[double]$line.Debt-[double]$line.Common-[double]$line.Minority) -gt .000001) {
            throw "Balance check $id P$($line.P)"
        }
    }
    $logFinal=$changed|Where-Object Id -eq $id|Sort-Object Finding|Select-Object -Last 1
    if ([math]::Round([double]$logFinal.After,2) -ne [double]$scenario.Value -or $logFinal.AfterProbability -ne $scenario.Probability) {
        throw "Change log and outcome differ in $id"
    }
}
if ($weight -ne 1) { throw 'Rounded probabilities fail to sum to one' }

$draft = foreach ($case in $printed) {
    $oldCase=$old | Where-Object Id -eq $case.Id
    $cross=$scratch | Where-Object Id -eq $case.Id
    [pscustomobject]@{Id=$case.Id;Old=$oldCase.Base;Independent=$cross.Value;Final=$case.Value}
}
$draft|Format-Table
[pscustomobject]@{PrintedWeightedUnrounded=$fairValue;PrintedWeighted=[math]::Round($fairValue,2);PenmarkRebasedOnlyForDateRateShareCount=$penmarkBasisAdjusted} | Format-List

if ($WriteTables) {
    $coreChanged = @(
        '| P | GEICO EBIT increase | A NI / OCF | B NI / OCF | C NI / OCF | D NI / OCF | E NI / OCF | F NI / OCF | G NI / OCF |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($year in 1..10) {
            $caseSchedules=@($yearly | Where-Object { $_.P -eq $year -and $_.Id -ne 'I' } | Sort-Object Id)
            $oldA=$previous|Where-Object {$_.Year -eq $year -and $_.Id -eq 'A'}
            $increase=[double]$caseSchedules[0].EBIT-[double]$oldA.EBIT
            $cells=$caseSchedules|ForEach-Object {'{0:F2} / {1:F2}' -f [double]$_.NI,[double]$_.OCF}
            '| {0} | {1:F3} | {2} |' -f $year,$increase,($cells -join ' | ')
        }
    )
    $coreChanged | Set-Content (Join-Path $run '03-refute-changed-lines.md') -Encoding UTF8
}
