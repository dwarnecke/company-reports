$ErrorActionPreference = 'Stop'

$rate = [decimal]0.0493 + [decimal]0.0462
$terminalGrowth = [decimal]0.0375
$debtShare = [decimal]57.223 / [decimal]148.693
$dilutedShares = [decimal]4.882
$excessAssets = [decimal]28.624 + ([decimal]13.344 - [decimal]2.041) * 40 / 91 - 1 - 6 - [decimal]1.606
$valuationDate = [datetime]'2026-12-11'
$fiscal26End = [datetime]'2026-11-01'
$fiscal27End = [datetime]'2027-10-31'
$fiscal28End = [datetime]'2028-10-29'
$fiscal29End = [datetime]'2029-10-28'
$fiscalQuarterDays = [decimal]91
$tolerance = [decimal]0.000000001
$invariant = [System.Globalization.CultureInfo]::InvariantCulture

# USD billions. MarketScreener annual and quarterly projected income statements, retrieved 2026-12-11.
$fy27 = @{Revenue=[decimal]179.153; NetIncome=[decimal]81.699}
$fy28 = @{Revenue=[decimal]280.160; NetIncome=[decimal]136.953}
$q127 = @{Revenue=[decimal]38.797; NetIncome=[decimal]17.777}
$q128 = @{Revenue=[decimal]58.731; NetIncome=[decimal]28.902}
# Simply Wall St Future Growth, S&P Global Market Intelligence snapshot dated 2026-12-10.
$fy29 = @{Revenue=[decimal]371.2; NetIncome=[decimal]166.9}

function Read-Table([string]$File) {
    Import-Csv -LiteralPath (Join-Path $PSScriptRoot $File)
}

function Assert-Near([decimal]$Left, [decimal]$Right, [string]$Context) {
    if ([math]::Abs([decimal]($Left - $Right)) -gt $tolerance) {
        throw "$Context differs ($Left / $Right)"
    }
}

function Get-Discount([int]$Period) {
    $factor = [decimal]1
    for ($year = 1; $year -le $Period; $year++) {
        $factor *= 1 + $rate
    }
    $factor
}

Assert-Near (Get-Discount 2) ([decimal]1.20012025) 'Known decimal discount calculation'
$final = @(Read-Table '09-refute-dcf-valuations.csv')
$original = @(Read-Table '08-refute-original-rebuild.csv')
$independent = @(Read-Table '08-refute-terminal.csv')
$changes = @(Read-Table '08-refute-valuations.csv')
$annual = @(Read-Table '09-refute-dcf-schedules.csv')
$independentAnnual = @(Read-Table '08-refute-schedules.csv')
$sensitivity = @(Read-Table '09-refute-dcf-sensitivities.csv')

$probabilityTotal = [decimal]0
$before = [decimal]0
$after = [decimal]0
$changeLog = @()
$jsonRows = @()
foreach ($item in $final) {
    $old = $original | Where-Object ID -eq $item.ID
    $audit = $independent | Where-Object ID -eq $item.ID
    $change = $changes | Where-Object ID -eq $item.ID
    $sense = $sensitivity | Where-Object ID -eq $item.ID
    if (!$item.ID -or !$item.Name -or $item.Name -ne $old.Name -or $item.Name -ne $audit.Name) {
        throw "Outcome identity mismatch for $($item.ID)"
    }
    $p = [decimal]$item.P
    if ($p % [decimal]0.01 -ne 0 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0)) {
        throw "Probability step violation for $($item.ID)"
    }
    Assert-Near $p ([decimal]$old.Weight) "$($item.ID) old probability"
    Assert-Near $p ([decimal]$audit.Weight) "$($item.ID) independent probability"
    Assert-Near $p ([decimal]$change.P) "$($item.ID) change log probability"
    Assert-Near ([decimal]$item.Unfloored) ([decimal]$audit.Raw) "$($item.ID) independent unfloored value"
    Assert-Near ([decimal]$item.Value) ([decimal]$audit.Value) "$($item.ID) independent value"
    Assert-Near ([decimal]$item.Value) ([decimal]$sense.Base) "$($item.ID) sensitivity base"
    foreach ($pair in @{Minus100bp='Lower'; Plus100bp='Upper'; NoNewDebt='NoBorrow'; Held='Held'}.GetEnumerator()) {
        Assert-Near ([decimal]::Round([decimal]$sense.($pair.Key),2)) ([decimal]$change.($pair.Value)) "$($item.ID) sensitivity $($pair.Key)"
    }

    if ($item.ID -eq 'G') {
        $residual = [decimal](14 + 21 + 4 + 24 + 21 + 5 - 25 - 16 - 20) - [decimal]57.223
        Assert-Near ($residual / (Get-Discount 4) / $dilutedShares) ([decimal]$item.Unfloored) 'G residual'
        Assert-Near ([decimal]$item.Value) 0 'G equity floor'
    } else {
        $cumulativePV = [decimal]0
        $rows = @($annual | Where-Object ID -eq $item.ID)
        if ($rows.Count -ne [int]$item.Last) { throw 'Period count differs' }
        foreach ($row in $rows) {
            $period = [int]$row.Period
            $auditRow = $independentAnnual | Where-Object { $_.ID -eq $item.ID -and [int]$_.Period -eq $period }
            $capital = [decimal]$row.WorkingCapital + [decimal]$row.PPE + [decimal]$row.Intangibles + [decimal]$row.FixedOther + [decimal]$row.NetPrepay + [decimal]$row.VendorNotes + [decimal]$row.CashReserve - [decimal]$row.PriorTaxPayable
            $ownerCash = [decimal]$row.OwnerIncome - [decimal]$row.NetInvestment + [decimal]$row.Borrow
            Assert-Near $capital ([decimal]$row.InvestedCapital) "$($item.ID)-$period operating assets less liabilities"
            Assert-Near $capital ([decimal]$row.Debt + [decimal]$row.Equity) "$($item.ID)-$period financing roll"
            Assert-Near $ownerCash ([decimal]$row.OwnerCF) "$($item.ID)-$period owner flow"
            Assert-Near $ownerCash ([decimal]$auditRow.FCFE) "$($item.ID)-$period independent flow"
            Assert-Near ([decimal]$row.EBIT) ([decimal]$auditRow.EBIT) "$($item.ID)-$period independent EBIT"
            Assert-Near ($ownerCash / (Get-Discount $period)) ([decimal]$row.PV) "$($item.ID)-$period discount"
            $cumulativePV += $ownerCash / (Get-Discount $period)
        }
        $terminalReinvestment = $terminalGrowth * [decimal]$item.NOPAT / [decimal]$item.Return
        $terminalBorrow = $debtShare * $terminalReinvestment
        $terminalCF = [decimal]$item.TerminalNI - $terminalReinvestment + $terminalBorrow
        $terminalPV = $terminalCF / ($rate - $terminalGrowth) / (Get-Discount ([int]$item.Last))
        Assert-Near $terminalReinvestment ([decimal]$item.TerminalInvestment) "$($item.ID) terminal reinvestment"
        Assert-Near $terminalBorrow ([decimal]$item.TerminalBorrow) "$($item.ID) terminal borrowing"
        Assert-Near $terminalPV ([decimal]$item.PVTV) "$($item.ID) terminal present value"
        Assert-Near (($cumulativePV + $terminalPV + $excessAssets) / $dilutedShares) ([decimal]$item.Value) "$($item.ID) equity value"
    }
    $oldCents = [decimal]::Round([decimal]$old.Value,2)
    $newCents = [decimal]::Round([decimal]$item.Value,2)
    Assert-Near $oldCents ([decimal]$change.Before) "$($item.ID) printed before"
    Assert-Near $newCents ([decimal]$change.After) "$($item.ID) printed after"
    $probabilityTotal += $p
    $before += $p * $oldCents
    $after += $p * $newCents
    if ($oldCents -ne $newCents) {
        $changeLog += [pscustomobject]@{Finding='F1'; ID=$item.ID; PreviousProbability=$p; Probability=$p; PreviousValue=$oldCents; Value=$newCents}
    }
    $jsonName = ConvertTo-Json -InputObject $item.Name -Compress
    $jsonRows += '  {"name": ' + $jsonName + ', "probability": ' + $p.ToString('F2',$invariant) + ', "fair_value": ' + $newCents.ToString('F2',$invariant) + '}'
}

Assert-Near $probabilityTotal 1 'Probability total'
if (($final.ID | Sort-Object -Unique).Count -ne 7 -or $changeLog.Count -ne 6) { throw 'Outcome/change-log count' }
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
$weightedFromJson = [decimal]0
for ($index = 0; $index -lt $final.Count; $index++) {
    $row = $parsed[$index]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -ne $final[$index].Name -or $row.probability -is [string] -or $row.fair_value -is [string]) {
        throw "JSON schema, value type or name at $index"
    }
    Assert-Near ([decimal]$row.probability) ([decimal]$final[$index].P) "JSON probability $index"
    Assert-Near ([decimal]$row.fair_value) ([decimal]::Round([decimal]$final[$index].Value,2)) "JSON fair value $index"
    $weightedFromJson += [decimal]$row.probability * [decimal]$row.fair_value
}
Assert-Near $weightedFromJson $after 'Printed weighted fair value'
Set-Content -LiteralPath (Join-Path $PSScriptRoot '10-refute-outcomes.json') -Value $json -Encoding utf8
$changeLog | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '10-refute-change-log.csv') -NoTypeInformation

$daysOut27 = [decimal]($valuationDate - $fiscal26End).Days
$daysIn28 = [decimal]($valuationDate.AddYears(1) - $fiscal27End).Days
$daysIn29 = [decimal]($valuationDate.AddYears(2) - $fiscal28End).Days
$fy29Days = [decimal]($fiscal29End - $fiscal28End).Days
$diagnostics = @()
$gaps = @()
for ($period = 1; $period -le 2; $period++) {
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    $mostLikely = $annual | Where-Object { $_.ID -eq 'A' -and [int]$_.Period -eq $period }
    foreach ($row in ($annual | Where-Object { [int]$_.Period -eq $period })) {
        $p = [decimal]($final | Where-Object ID -eq $row.ID).P
        $weightedRevenue += $p * [decimal]$row.Revenue
        $weightedNI += $p * [decimal]$row.NetIncome
    }
    if ($period -eq 1) {
        $consensusRevenue = $fy27.Revenue - $daysOut27 * $q127.Revenue / $fiscalQuarterDays + $daysIn28 * $q128.Revenue / $fiscalQuarterDays
        $consensusNI = $fy27.NetIncome - $daysOut27 * $q127.NetIncome / $fiscalQuarterDays + $daysIn28 * $q128.NetIncome / $fiscalQuarterDays
    } else {
        $consensusRevenue = $fy28.Revenue - $daysIn28 * $q128.Revenue / $fiscalQuarterDays + $daysIn29 * $fy29.Revenue / $fy29Days
        $consensusNI = $fy28.NetIncome - $daysIn28 * $q128.NetIncome / $fiscalQuarterDays + $daysIn29 * $fy29.NetIncome / $fy29Days
    }
    $diagnostics += [pscustomobject]@{Period=$period; Series='Outside diagnostic'; Revenue=$consensusRevenue; NetIncome=$consensusNI; EPS=$consensusNI/$dilutedShares}
    $diagnostics += [pscustomobject]@{Period=$period; Series='Probability-weighted model'; Revenue=$weightedRevenue; NetIncome=$weightedNI; EPS=$weightedNI/$dilutedShares}
    $diagnostics += [pscustomobject]@{Period=$period; Series='Most likely / A'; Revenue=[decimal]$mostLikely.Revenue; NetIncome=[decimal]$mostLikely.NetIncome; EPS=[decimal]$mostLikely.NetIncome/$dilutedShares}
    $gap = $consensusNI - [decimal]$mostLikely.NetIncome
    $scale = ($consensusRevenue - [decimal]$mostLikely.Revenue) * [decimal]$mostLikely.NetIncome / [decimal]$mostLikely.Revenue
    $gaps += [pscustomobject]@{Period=$period; NetIncomeGap=$gap; ShareCountBasis=[decimal]0; Scale=$scale; CombinedUnknownBasisAndMargin=$gap-$scale}
}
$diagnostics | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '10-refute-consensus.csv') -NoTypeInformation
$gaps | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '10-refute-gaps.csv') -NoTypeInformation

"Dates days / $daysOut27, $daysIn28, $daysIn29, $fy29Days"
"Probability $probabilityTotal / weighted before $([decimal]::Round($before,2)) / after $([decimal]::Round($after,2)) / change $([decimal]::Round($after-$before,2))"
$diagnostics | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
$json
