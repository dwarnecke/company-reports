$ErrorActionPreference = 'Stop'
$base = @(Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv'))
$cases = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv'))
$schedules = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv'))
$payload = ConvertFrom-Json (Get-Content -Raw (Join-Path $PSScriptRoot '03-refute-verified-outcomes.json'))
$r = [decimal]0.097
$g = [decimal]0.0275
$shares = [decimal]0.190684646
$excess = [decimal]2.1178651232876712328767123289
$prob = [decimal]0
$weighted = [decimal]0
$oldWeighted = [decimal]0
$afterF1 = [decimal]0
$newWeighted = [decimal]0
$maxError = [decimal]0
if ($base.Count -ne 7 -or $cases.Count -ne 7 -or $payload.Count -ne 7 -or $schedules.Count -ne 70) { throw 'Count check failed.' }
foreach ($i in 0..($cases.Count - 1)) {
    $case = $cases[$i]
    $old = $base[$i]
    $json = $payload[$i]
    [decimal]$p = $case.Probability
    $prob += $p
    if ($old.ID -ne $case.ID -or $case.Name -ne $json.name -or $p -ne [decimal]$json.probability -or
        (@($json.PSObject.Properties.Name) -join ',') -ne 'name,probability,fair_value') { throw 'Outcome identity or JSON schema.' }
    if ([Math]::Abs([decimal]$old.Value - [decimal]$case.Prior) -gt [decimal]0.000000001) { throw "Legacy reproduction: $($case.ID)" }
    $value = [Math]::Round([decimal]$case.Final, 2, [MidpointRounding]::AwayFromZero)
    if ($value -ne [decimal]$json.fair_value) { throw 'Printed JSON value' }
    $weighted += $p * $value
    $oldWeighted += $p * [decimal]$case.Prior
    $afterF1 += $p * [decimal]$case.F1
    $newWeighted += $p * [decimal]$case.Final
    if ($case.ID -eq 'D') {
        if ($value -ne 0) { throw 'Distress floor' }
        continue
    }

    $periods = @($schedules | Where-Object ID -eq $case.ID)
    $pv = [decimal]0
    $discount = [decimal]1
    foreach ($line in $periods) {
        $residual = [Math]::Abs([decimal]$line.IC - [decimal]$line.Debt - [decimal]$line.Equity)
        $maxError = [Math]::Max($maxError, $residual)
        $owner = [decimal]$line.NI + [decimal]$line.DA - [decimal]$line.Capex - [decimal]$line.WC -
            [decimal]$line.Other + [decimal]$line.Borrow
        if ([Math]::Abs($owner - [decimal]$line.Owner) -gt [decimal]0.000000001) { throw 'Owner cash-flow mismatch' }
        if ([Math]::Abs([decimal]$line.EDA + [decimal]$line.SA + [decimal]$line.IP -
                [decimal]$line.Sales) -gt [decimal]0.000000001) { throw 'Segment sum mismatch' }
        $discount *= 1 + $r
        $pv += $owner / $discount
    }
    $terminalInvestment = $g / [decimal]$case.TerminalR * [decimal]$case.NOPAT
    $terminalCash = [decimal]$case.TerminalNI - $terminalInvestment + [decimal]$case.TerminalBorrow
    $terminalValue = $terminalCash / ($r - $g)
    $recomputed = ($pv + $terminalValue / $discount + $excess) / $shares
    if ([Math]::Abs($recomputed - [decimal]$case.Final) -gt [decimal]0.000000001) { throw 'Exported final value mismatch' }
    $first = $periods[0]
    $last = $periods[-1]
    $incremental = ([decimal]$last.EBIT - [decimal]$first.EBIT) / ([decimal]$last.Sales - [decimal]$first.Sales)
    '{0}, sales first {1:F6}, P5 {2:F6}, P10 {3:F6}; margin {4:P2}; incr. EBIT {5:P2}; NOPAT {6:F6}; net investment {7:F6}; terminal cash {8:F6}; PV {9:F6}; PVTV {10:F6}; debt/IC/equity {11:F4}/{12:F4}/{13:F4}' -f
        $case.ID,[decimal]$first.Sales,[decimal]$periods[4].Sales,[decimal]$periods[9].Sales,
        [decimal]$last.Margin,$incremental,[decimal]$case.NOPAT,$terminalInvestment,$terminalCash,$pv,
        ($terminalValue / $discount),[decimal]$last.Debt,[decimal]$last.IC,[decimal]$last.Equity
}

if ([Math]::Abs($prob - 1) -gt [decimal]0.000000001 -or $maxError -gt [decimal]0.000000001) { throw 'Probability or balances.' }
'Final weighted from printed {0:F8}; max balance residual {1:G}; F1 effect {2:F8}; F2 effect {3:F8}.' -f
    $weighted,$maxError,($afterF1 - $oldWeighted),($newWeighted - $afterF1)
foreach ($period in 1..2) {
    $rows = @($schedules | Where-Object Year -eq $period)
    $sales = [decimal]0
    $ni = [decimal]0
    $book = [decimal]0
    foreach ($row in $rows) {
        $p = [decimal]($cases | Where-Object ID -eq $row.ID).Probability
        $sales += $p * [decimal]$row.Sales
        $ni += $p * [decimal]$row.NI
        $book += $p * [decimal]$row.BookNI
    }
    $mode = $rows | Where-Object ID -eq 'S'
    'P{0} weighted Rev {1:F6} NI {2:F6} EPS {3:F6} Book {4:F6}; S Rev {5:F6} NI {6:F6} EPS {7:F6} Book {8:F6} PPA {9:F6}' -f
        $period,$sales,$ni,($ni / $shares),$book,[decimal]$mode.Sales,[decimal]$mode.NI,
        ([decimal]$mode.NI / $shares),[decimal]$mode.BookNI,[decimal]$mode.Ppa
}

'Year | P | S | A | I | F | G (sales / opening-debt interest / NI / owner CF)'
foreach ($period in 1..20) {
    $cells = foreach ($id in 'P','S','A','I','F','G') {
        $item = $schedules | Where-Object { $_.ID -eq $id -and $_.Year -eq $period }
        if ($item) {
            '{0:F2} / {1:F3} / {2:F2} / {3:F2}' -f [decimal]$item.Sales,[decimal]$item.Interest,
                [decimal]$item.NI,[decimal]$item.Owner
        } else { '—' }
    }
    '| {0} | {1} |' -f $period,($cells -join ' | ')
}
