$ErrorActionPreference = 'Stop'
$rate = [decimal]0.096
$growth = [decimal]0.03
$shares = [decimal]386.535226
$excessAssets = [decimal]0
$tolerance = [decimal]0.0000001

$forecast = Import-Csv (Join-Path $PSScriptRoot '03-refute-forecast.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$outcomes = Get-Content -Raw (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
$consensus = Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$gaps = Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv')
$report = [System.Collections.Generic.List[string]]::new()
$schedules = [System.Collections.Generic.List[string]]::new()

function Assert-Close([decimal]$Actual,[decimal]$Expected,[string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt $tolerance) { throw $Label }
}

$probabilitySum = [decimal]0
$weightedRounded = [decimal]0
$changeEffects = [ordered]@{ F1=[decimal]0; F2=[decimal]0; F3=[decimal]0; F4=[decimal]0; F5=[decimal]0 }
foreach ($outcome in $values) {
    $id = $outcome.ID
    $probability = [decimal]$outcome.Probability
    $allowedStep = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $allowedStep = [decimal]0.01 }
    if ($probability % $allowedStep -ne 0) { throw "Invalid probability step for $id" }
    $saved = @($outcomes | Where-Object name -eq $outcome.Name)
    if ($saved.Count -ne 1 -or @($saved[0].PSObject.Properties.Name).Count -ne 3 -or $saved[0].probability -ne $probability) {
        throw "Outcome mismatch for $id"
    }
    $printed = [math]::Round([decimal]$outcome.Value,2,[MidpointRounding]::AwayFromZero)
    Assert-Close ([decimal]$saved[0].fair_value) $printed "JSON fair value $id"
    $probabilitySum += $probability
    $weightedRounded += $printed*$probability
    $changeEffects.F1 += $probability*([decimal]$outcome.AfterMoat-[decimal]$outcome.Old)
    $changeEffects.F3 += $probability*([decimal]$outcome.AfterMembership-[decimal]$outcome.AfterMoat)
    $changeEffects.F4 += $probability*([decimal]$outcome.AfterMrel-[decimal]$outcome.AfterMembership)
    $changeEffects.F5 += $probability*([decimal]$outcome.Value-[decimal]$outcome.AfterMrel)
    if ($id -eq 'F') {
        $grossRecovery = [decimal]6332*[decimal]0.985 + [decimal]10001*[decimal]0.85 + [decimal]518*[decimal]0.75 + [decimal]522*[decimal]0.90 + [decimal]584*[decimal]0.45
        Assert-Close ([decimal]$outcome.Raw) (($grossRecovery-16345-200)/$shares) 'F recovery'
        continue
    }
    $schedules.Add("### $id $($outcome.Name)")
    $schedules.Add('')
    $schedules.Add('| Period | Revenue | EBIT | Common NI | D&A | Capex | Working capital | Other investment | Net borrowing | Owner cash | Closing common book |')
    $schedules.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    $rows = @($forecast | Where-Object ID -eq $id)
    if ($rows.Count -ne 10) { throw "Forecast count mismatch for $id" }
    $factor = [decimal]1
    $forecastPv = [decimal]0
    foreach ($row in $rows) {
        $line = "$id P$($row.P)"
        $factor *= 1+$rate
        $netInvestment = [decimal]$row.Capex-[decimal]$row.DA+[decimal]$row.WC+[decimal]$row.OtherInvestment
        $owner = [decimal]$row.NI-$netInvestment+[decimal]$row.Borrow
        $assets = [decimal]$row.Deposits+[decimal]$row.Linked+[decimal]$row.Debt+[decimal]$row.NCI+[decimal]$row.CommonBook
        Assert-Close $netInvestment ([decimal]$row.Investment) "$line investment"
        Assert-Close $owner ([decimal]$row.Owner) "$line owner cash"
        Assert-Close $assets ([decimal]$row.AssetsNet) "$line balance"
        Assert-Close $factor ([decimal]$row.DF) "$line discount"
        $forecastPv += $owner/$factor
        $schedules.Add(('| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:N0} | {10:N0} |' -f $row.P,[decimal]$row.Revenue,[decimal]$row.EBIT,[decimal]$row.NI,[decimal]$row.DA,[decimal]$row.Capex,[decimal]$row.WC,[decimal]$row.OtherInvestment,[decimal]$row.Borrow,$owner,[decimal]$row.CommonBook))
    }
    $schedules.Add('')
    $terminalInvestment = $growth/[decimal]$outcome.R*[decimal]$outcome.TerminalNOPAT
    $terminalOwner = [decimal]$outcome.TerminalNI-$terminalInvestment+[decimal]$outcome.TerminalBorrow
    $terminalPv = $terminalOwner/($rate-$growth)/$factor
    Assert-Close $terminalInvestment ([decimal]$outcome.TerminalInvestment) "$id terminal investment"
    Assert-Close $terminalPv ([decimal]$outcome.TerminalPV) "$id terminal PV"
    Assert-Close $forecastPv ([decimal]$outcome.ForecastPV) "$id forecast PV"
    Assert-Close (($forecastPv+$terminalPv+$excessAssets)/$shares) ([decimal]$outcome.Raw) "$id final raw share value"
}
if ($probabilitySum -ne 1) { throw 'Final probabilities do not sum to one' }

$schedules.Add('### Terminal and present values')
$schedules.Add('')
$schedules.Add('| ID | P10 EBIT margin | P11 NOPAT | P11 common NI | P11 net investment | P11 borrowing | P11 owner cash | Forecast PV | Terminal PV |')
$schedules.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($outcome in $values | Where-Object ID -ne 'F') {
    $p10 = $forecast | Where-Object { $_.ID -eq $outcome.ID -and $_.P -eq '10' }
    $schedules.Add(('| {0} | {1:P2} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} |' -f $outcome.ID,([decimal]$p10.EBIT/[decimal]$p10.Revenue),[decimal]$outcome.TerminalNOPAT,[decimal]$outcome.TerminalNI,[decimal]$outcome.TerminalInvestment,[decimal]$outcome.TerminalBorrow,[decimal]$outcome.TerminalOwner,[decimal]$outcome.ForecastPV,[decimal]$outcome.TerminalPV))
}

$report.Add('### Workings')
$report.Add('')
$report.Add('| Outcome | Modeled value | Your recomputed value | Corrected value before floor |')
$report.Add('|---|---:|---:|---:|')
foreach ($outcome in $values) {
    $report.Add(('| {0} | {1:F2} | {1:F2} | {2:F2} |' -f $outcome.ID,[decimal]$outcome.Old,[decimal]$outcome.Raw))
}
$report.Add('')
$report.Add('### Consensus')
$report.Add('')
$report.Add('| Period | Series | Revenue | Net income | EPS |')
$report.Add('|---|---|---:|---:|---:|')
foreach ($row in $consensus) {
    $report.Add(('| {0} | {1} | {2:N2} | {3:N2} | {4:F4} |' -f $row.P,$row.Series,[decimal]$row.Revenue,[decimal]$row.NI,[decimal]$row.EPS))
}
$report.Add('')
$report.Add('### Gaps')
$report.Add('')
$report.Add('| Period | Net income gap | Basis | Scale | Margin |')
$report.Add('|---|---:|---|---:|---|')
foreach ($row in $gaps) {
    $report.Add(('| {0} | {1:N2} | Not computable | {2:N2} | Not computable (basis plus margin {3:N2}) |' -f $row.P,[decimal]$row.Gap,[decimal]$row.Scale,[decimal]$row.Undecomposed))
}
$report.Add('')
$report.Add('### Sensitivities')
$report.Add('')
$report.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P6 |')
$report.Add('|---|---:|---:|---:|---:|')
foreach ($outcome in $values) {
    $report.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $outcome.ID,[decimal]$outcome.Low,[decimal]$outcome.High,[decimal]$outcome.NoBorrow,[decimal]$outcome.Ratios))
}
$report.Add('')
$report.Add('### Outcome table')
$report.Add('')
$report.Add('| ID | Name | Probability | Per-share value |')
$report.Add('|---|---|---:|---:|')
foreach ($outcome in $values) {
    $report.Add(('| {0} | {1} | {2:F2} | {3:F2} |' -f $outcome.ID,$outcome.Name,[decimal]$outcome.Probability,[decimal]$outcome.Value))
}
$report.Add('')
$report.Add(('**Weighted fair value per share is ${0:F2}.**' -f $weightedRounded))
$schedules | Set-Content (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$report | Set-Content (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
'Verified {0} years, 6 outcomes, total probability {1:F2}, and printed weighted share value ${2:F2} ({3:F8} before rounding).' -f $forecast.Count,$probabilitySum,$weightedRounded,$weightedRounded
foreach ($key in $changeEffects.Keys) { '{0} effect {1:F8}' -f $key,$changeEffects[$key] }
