$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions except literal per-share values, shares in millions, and FX.
$asOf = [datetime]'2026-12-21'
$fiscalYearEnd = [datetime]'2027-01-31'
$quarterStart = [datetime]'2026-10-31'
$shares = 87.064297
$reportedNineMonth = @{ Revenue=613.074; Income=148.629 }
$fiscalConsensus = @{
    2027=@{ Revenue=835.5; Income=197.7 }
    2028=@{ Revenue=941.9; Income=225.1 }
    2029=@{ Revenue=1038.0; Income=259.1 }
}
$annualCfo = @(207.680,219.272,266.246)
$annualCapex = @(5.563,6.743,5.730)
$annualAcquisitions = @(142.700,290.204,151.620)
$cadPerUsd = 1.43814
$peraltaCad = [ordered]@{ jointStress=49.69; base=103.79; bull=174.32 }
$filedCash = 262.553
$filedNonCanadianCash = 95.8
$projectedQuarterCfo = 83.0
$projectedQuarterCapex = 2.0
$foreignReserveRate = .15
$operatingReserve = 45.0
$buybackReserve = 23.8
$archivedDistressValue = 0.0
$terminal = @{
    DG1=@{ G=.030; R=.130 }; DG2=@{ G=.034; R=.140 }; DG3=@{ G=.028; R=.120 }
    DG4=@{ G=.0225; R=.096 }; DG5=@{ G=.026; R=.096 }
}

$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$standalone = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$schedules = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$changes = Import-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv') | Sort-Object Finding,ID
$json = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$survivors = $values | Where-Object ID -ne 'DG6'
$survivingMass = ($survivors | ForEach-Object { [double]$_.Probability } | Measure-Object -Sum).Sum

function Format-Number($value, $digits=2) {
    ([decimal]$value).ToString("F$digits",[cultureinfo]::InvariantCulture)
}

function New-Row($cells) { '| '+($cells -join ' | ')+' |' }

$p1QuarterDays = ($fiscalYearEnd-$asOf).Days
$p1YearDays = ($asOf.AddYears(1)-$fiscalYearEnd).Days
$p2EarlyDays = ($fiscalYearEnd.AddYears(1)-$asOf.AddYears(1)).Days
$p2LateDays = ($asOf.AddYears(2)-$fiscalYearEnd.AddYears(1)).Days
$stubWeight = $p1QuarterDays/($fiscalYearEnd-$quarterStart).Days
$p1EarlyYearWeight = $p1YearDays/($fiscalYearEnd.AddYears(1)-$fiscalYearEnd).Days
$p2EarlyYearWeight = $p2EarlyDays/($fiscalYearEnd.AddYears(1)-$fiscalYearEnd).Days
$p2LateYearWeight = $p2LateDays/($fiscalYearEnd.AddYears(2)-$fiscalYearEnd.AddYears(1)).Days
$diagnostic = foreach ($period in 1..2) {
    $consensus = @{}
    foreach ($metric in 'Revenue','Income') {
        $consensus[$metric] = if ($period -eq 1) {
            ($fiscalConsensus[2027][$metric]-$reportedNineMonth[$metric])*$stubWeight +
                $fiscalConsensus[2028][$metric]*$p1EarlyYearWeight
        } else {
            $fiscalConsensus[2028][$metric]*$p2EarlyYearWeight + $fiscalConsensus[2029][$metric]*$p2LateYearWeight
        }
    }
    [pscustomobject]@{P=$period; Series='Rebased consensus'; Revenue=$consensus.Revenue; Income=$consensus.Income}
    $weightedRevenue = ($survivors | ForEach-Object { [double]$_."Rev$period"*[double]$_.Probability } | Measure-Object -Sum).Sum
    $weightedIncome = ($survivors | ForEach-Object { [double]$_."NI$period"*[double]$_.Probability } | Measure-Object -Sum).Sum
    [pscustomobject]@{P=$period; Series='Weighted going concerns'; Revenue=$weightedRevenue/$survivingMass; Income=$weightedIncome/$survivingMass}
    [pscustomobject]@{P=$period; Series='DG1 Connected Expansion'; Revenue=$values[0]."Rev$period"; Income=$values[0]."NI$period"}
}
$consensusRows = @('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
$consensusRows += $diagnostic | ForEach-Object {
    New-Row @("P$($_.P)",$_.Series,(Format-Number $_.Revenue),(Format-Number $_.Income),(Format-Number ($_.Income/$shares)))
}
$consensusRows | Set-Content (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8

$table = @('| Outcome | Modeled value | Your recomputed value |','|---|---:|---:|')
$sens = @('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$outcomes = @('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')
$terminalRows = @('| ID | P10 revenue growth | P10 EBIT margin | g | R | Reinvestment/NOPAT | P11 NOPAT | P11 investment | P11 cash flow | PV years 1–10 | PV terminal |','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$anchor = @('| ID | P5 revenue / size | Difference | P10 revenue / size | Difference |','|---|---:|---:|---:|')
$log = @('| Finding | ID | Probability before → after | Value before → after |','|---|---|---:|---:|')
$printedTotals = [decimal]0
$oldTotal = [decimal]0
$newTotal = [decimal]0
for ($i=0; $i -lt $values.Count; $i++) {
    $row = $values[$i]
    $oldValue = if ($row.ID -eq 'DG6') { $archivedDistressValue } else {
        ($standalone | Where-Object ID -eq $row.ID).Value
    }
    if ([Math]::Abs([double]$row.RebuiltOriginal-[double]$oldValue) -gt 1e-8) { throw 'Independent frozen model reconciliation failed.' }
    $table += New-Row @($row.ID,(Format-Number $oldValue),(Format-Number $row.Fair))
    $sens += New-Row @($row.ID,(Format-Number $row.RateDown),(Format-Number $row.RateUp),(Format-Number $row.NoBorrow),(Format-Number $row.PeakValue))
    $p = [decimal]$row.Probability
    $v = [decimal]$row.Fair
    $rounded = [decimal]::Round($v,2)
    if ($json[$i].name -ne $row.Name -or [decimal]$json[$i].probability -ne $p -or [decimal]$json[$i].fair_value -ne $rounded) {
        throw 'Outcome table and JSON failed to reconcile.'
    }
    $outcomes += New-Row @($row.ID,$row.Name,(Format-Number $p),(Format-Number $v))
    $printedTotals += $p*$rounded
    $oldTotal += [decimal]$row.OriginalP*[decimal]$oldValue
    $newTotal += $p*$v
    if ($row.ID -eq 'DG6') { continue }
    $id = $row.ID
    $rows = @($schedules | Where-Object ID -eq $id)
    $p10 = $rows[-1]
    $g10 = [double]$p10.Revenue/[double]$rows[-2].Revenue-1
    $inputs = $terminal[$id]
    $terminalRows += New-Row @($id,((Format-Number (100*$g10))+'%'),((Format-Number (100*$p10.Margin))+'%'),
        ((Format-Number (100*$inputs.G))+'%'),((Format-Number (100*$inputs.R))+'%'),((Format-Number (100*$inputs.G/$inputs.R))+'%'),
        (Format-Number $row.TerminalNopat),(Format-Number $row.TerminalInvest),(Format-Number $row.TerminalOwner),
        (Format-Number $row.PVYears),(Format-Number $row.PVTerminal))
    $diff5 = [double]$row.Sales5/[double]$row.Size5-1
    $diff10 = [double]$row.Sales10/[double]$row.Size10-1
    $anchor += New-Row @($id,((Format-Number $row.Sales5)+' / '+$row.Size5),((Format-Number (100*$diff5))+'%'),
        ((Format-Number $row.Sales10)+' / '+$row.Size10),((Format-Number (100*$diff10))+'%'))
}
$summedEffect = ($changes | ForEach-Object { [double]$_.Effect } | Measure-Object -Sum).Sum
if ([Math]::Abs($summedEffect-($newTotal-$oldTotal)) -gt 1e-8) { throw 'Change log failed to reconcile.' }
if ([decimal]::Round($newTotal,2) -ne [decimal]::Round($printedTotals,2)) { throw 'Full and printed valuations disagree.' }
$log += $changes | ForEach-Object {
    New-Row @($_.Finding,$_.ID,((Format-Number $_.ProbBefore)+' → '+(Format-Number $_.ProbAfter)),
        ((Format-Number $_.Before)+' → '+(Format-Number $_.After)))
}
$table + '' + $anchor + '' + $terminalRows | Set-Content (Join-Path $PSScriptRoot '03-refute-workings.md') -Encoding UTF8
$sens + '' + $log + '' + $outcomes | Set-Content (Join-Path $PSScriptRoot '03-refute-valuation-tables.md') -Encoding UTF8

$yearTables = @()
foreach ($row in $survivors) {
    $id = $row.ID
    $yearTables += @("### $id $($row.Name)",'',
        '| P | Revenue | EBIT | Net income | D&A | Capex | ΔWC | Other investment | New-deal cash tax | Owner cash | Operating capital |',
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($year in ($schedules | Where-Object ID -eq $id)) {
        $yearTables += New-Row @($year.P,(Format-Number $year.Revenue 1),(Format-Number $year.Ebit 1),
            (Format-Number $year.Income 1),(Format-Number ([double]$year.Dep+[double]$year.Amort) 1),(Format-Number $year.Capex 1),
            (Format-Number $year.DeltaWC 1),(Format-Number ([double]$year.Deal+[double]$year.Rights+[double]$year.Earnout) 1),
            (Format-Number $year.TaxBasis 1),(Format-Number $year.Owner 1),(Format-Number $year.OIC 1))
    }
    $yearTables += ''
}
$yearTables | Set-Content (Join-Path $PSScriptRoot '03-refute-changed-schedules.md') -Encoding UTF8

$atCutoff = $filedCash+($projectedQuarterCfo-$projectedQuarterCapex)*(1-$stubWeight)
$foreign = $atCutoff*$filedNonCanadianCash/$filedCash
$leakage = $foreign*$foreignReserveRate
$excess = $atCutoff-$leakage-$operatingReserve-$buybackReserve
$dealCashShare = ($annualAcquisitions | Measure-Object -Sum).Sum /
    (($annualCfo | Measure-Object -Sum).Sum-($annualCapex | Measure-Object -Sum).Sum)
'Cash at cutoff {0:F6}, foreign {1:F6}, leakage {2:F6}, excess {3:F6}' -f $atCutoff,$foreign,$leakage,$excess
'Deal cash share of FY24–26 pre-deal free cash: {0:P4}' -f $dealCashShare
foreach ($mark in $peraltaCad.GetEnumerator()) { 'Peralta {0}: US${1:F2}' -f $mark.Key,($mark.Value/$cadPerUsd) }
'Weighted exact {0:F6} -> {1:F6}; from displayed outcomes {2:F4}; changes {3:+0.000000;-0.000000}' -f $oldTotal,$newTotal,$printedTotals,$summedEffect
Get-Content (Join-Path $PSScriptRoot '03-refute-consensus.md')
