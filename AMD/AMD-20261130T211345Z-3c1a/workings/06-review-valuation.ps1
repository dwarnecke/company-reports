param()
$ErrorActionPreference = 'Stop'

# USD millions except per-share amounts and fractions.
# AMD Q3 2026 10-Q Note 5 and Sanmina FY26 10-K Note 16.
[decimal]$ztCarrying = 348
[decimal]$ztFairValue = 261
[decimal]$ztCap = 450
# AMD 2025/2026 prospectus supplements, FY25 10-K Note 9 and Xilinx 2020 8-K.
$maturityDates = @{
    2028=[datetime]'2028-03-24'; 2029=[datetime]'2029-08-17'
    2030=[datetime]'2030-06-01'; 2031=[datetime]'2031-08-17'
    2032=[datetime]'2032-06-01'; 2033=[datetime]'2033-08-17'
    2036=[datetime]'2036-08-17'; 2052=[datetime]'2052-06-01'
}
# AMD FY25 10-K, operations, cash flows and Note 4.
[decimal]$fy24ReportedEBIT = 1900
[decimal]$fy24Restructuring = 186
[decimal]$fy24InventoryLoss = 65
[decimal]$fy25ReportedEBIT = 3694
[decimal]$fy25ReservedExportCharge = 440
[decimal]$fy25InventoryRecovery = 67

if (([decimal]1.1 * [decimal]1.1) -ne [decimal]1.21) { throw 'Known discount check failed.' }

# Use Model's model engine to re-derive every stage from the drivers.
# Refute's valuation functions and cash-flow schedules are not loaded.
. (Join-Path $PSScriptRoot '03-model-dcf.ps1') -View Summary | Out-Null

function Get-CouponDay($date) {
    return $date.Year * 360 + ($date.Month - 1) * 30 + [math]::Min(30,$date.Day) - 1
}

function Get-Interest([decimal]$debtOpening,[int]$year,[decimal]$refinanceRate) {
    $startDay = Get-CouponDay ($valuationDate.AddYears($year-$valuationDate.Year-1))
    [decimal]$originalCouponCash = 0
    [decimal]$originalAmount = 0
    [decimal]$refinanceCashOnOriginal = 0
    foreach ($note in $originalDebt) {
        $due = $maturityDates[$note.Maturity]
        if ($note.Maturity -ge $year) {
            [decimal]$days = 360
            if ($useDatedCoupons) {
                $days = [math]::Min(360, (Get-CouponDay $due) - $startDay)
            }
            $originalAmount += $note.Amount
            $originalCouponCash += ($note.Amount * $note.Rate * $days) / 360
            $refinanceCashOnOriginal += ($note.Amount * $refinanceRate * (360 - $days)) / 360
        }
    }
    [decimal]$remainingBorrowing = [math]::Max([decimal]0,$debtOpening-$originalAmount)
    [decimal]$retained = 1
    if ($originalAmount -gt $debtOpening) { $retained = $debtOpening/$originalAmount }
    return ($originalCouponCash+$refinanceCashOnOriginal)*$retained + $remainingBorrowing*$refinanceRate
}

function Round-Cents([decimal]$amount) { return [math]::Round($amount,2,[MidpointRounding]::AwayFromZero) }

function Read-OutcomeTable([string]$path) {
    $result = [ordered]@{}
    $pattern = '^\|\s*(?<id>[A-F])\s*\|\s*(?<name>[^|]+?)\s*\|\s*(?<prob>\d+\.\d+)\s*\|\s*\$(?<value>[0-9,.]+)\s*\|\s*$'
    foreach ($line in Get-Content -Encoding utf8 -LiteralPath $path) {
        if ($line -match $pattern) {
            if ($result.Contains($Matches.id)) { throw "Duplicate outcome in $path" }
            $result[$Matches.id] = @{
                Name=$Matches.name.Trim(); Probability=[decimal]$Matches.prob
                Value=[decimal]$Matches.value.Replace(',','')
            }
        }
    }
    if ($result.Count -ne 6) { throw "Expected six outcome rows in $path" }
    return $result
}

$root = Split-Path -Parent $PSScriptRoot
$refutePath = Join-Path $root '04-refute.md'
$comparePath = Join-Path $root '05-compare.md'
$refuteTable = Read-OutcomeTable $refutePath
$compareTable = Read-OutcomeTable $comparePath
$originalExcess = $excess
$originalIC = $investedLatest
$balancesBefore = $opening.Clone()
if ($r -ne [decimal]0.0934 -or $shares -ne ((1656317509+466267+25000000)/[decimal]1000000)) {
    throw 'Rate or share input differs from the source check.'
}
if ($remaining -ne (26/[decimal]91) -or $nextFraction -ne (339/[decimal]364)) { throw 'First period timing failed.' }
if ((Get-DiscountDivisor $r 1) -ne ([decimal]1+$r)) { throw 'First discount divisor failed.' }
'Timing | P1 26/91 + 339/364 | rate {0:P4} | discount divisor P10 {1:F12}' -f $r,(Get-DiscountDivisor $r 10)

$cases = [ordered]@{}
foreach ($caseId in $scenarios.Keys) { $cases[$caseId] = $scenarios[$caseId].Clone() }
$baseRecords = [ordered]@{}
$finalForecast = @{}
$stageTotals = [ordered]@{}
$touches = @{}
foreach ($step in @('Model','R1','R2','R3','R4')) {
    if ($step -eq 'R1') {
        $opening.Other -= $ztCarrying
        $opening.Invested -= $ztCarrying
        $opening.Equity -= $ztCarrying
        $investedLatest -= $ztCarrying
        $L = $borrowedPrincipal/$investedLatest
        $excess += $ztFairValue
        if ($opening.Other -ne ($balancesBefore.Other-$ztCarrying) -or
            $opening.Invested -ne ($opening.Debt+$opening.Equity)) { throw 'Opening reclassification failed.' }
        'Opening | Latest IC {0:F3} to {1:F3} | excess {2:F6} to {3:F6} | L {4:P9}' -f $originalIC,$investedLatest,$originalExcess,$excess,$L
    }
    $useDatedCoupons = $step -in @('R2','R3','R4')
    if ($step -eq 'R2') {
        $daysToFirstMaturity = (Get-CouponDay $maturityDates[2028]) - (Get-CouponDay ([datetime]'2027-11-30'))
        if ($daysToFirstMaturity -ne 114) { throw 'Dated coupon split failed.' }
        'First maturity | 2028-03-24 | contract 114/360 | refinance 246/360'
    }
    if ($step -eq 'R3') {
        foreach ($caseId in @('B','C','D')) { $cases[$caseId].Return = [decimal]0 }
    }
    if ($step -eq 'R4') {
        [decimal]$normalized24 = $fy24ReportedEBIT+$fy24Restructuring+$fy24InventoryLoss
        [decimal]$normalized25 = $fy25ReportedEBIT+$fy25ReservedExportCharge-$fy25InventoryRecovery
        [decimal]$capital24 = $history[1].Equity+$history[1].Debt-$history[1].Liquid
        [decimal]$capital25 = $history[2].Equity+$history[2].Debt-$history[2].Liquid
        if ($normalized24 -ne 2151 -or $normalized25 -ne 4067) { throw 'Historic normalization did not reproduce.' }
        'R4 history | EBIT {0:F3} and {1:F3} | ROIC {2:P6} and {3:P6}' -f $normalized24,$normalized25,($normalized24*(1-$benchmarkOperatingTax)/$capital24),($normalized25*(1-$benchmarkOperatingTax)/$capital25)
    }
    $current = [ordered]@{}
    [decimal]$weighted = 0
    foreach ($caseId in $cases.Keys) {
        $terms = $cases[$caseId]
        $forecast = Get-Forecast $terms $r $false $false
        $current[$caseId] = $forecast.PerShare
        $weighted += $terms.Probability*$forecast.PerShare
        if ($step -eq 'R4') {
            $finalForecast[$caseId] = $forecast
            if ([math]::Abs($forecast.Year11Investment - ($forecast.g/$forecast.R)*$forecast.Year11NOPAT) -gt [decimal]0.000001) {
                throw "Terminal investment failed for $caseId"
            }
            $terminalPVCheck = $forecast.Year11Owner / ($r-$forecast.g) / (Get-DiscountDivisor $r 10)
            if ([math]::Abs($terminalPVCheck-$forecast.PVTerm) -gt [decimal]0.000001) { throw "Terminal PV failed for $caseId" }
        }
    }
    $stageTotals[$step] = $weighted
    if ($step -ne 'Model') {
        foreach ($caseId in $current.Keys) {
            if ([math]::Abs($current[$caseId]-$baseRecords[$caseId]) -gt [decimal]0.000000001) {
                $touches["$step/$caseId"] = @{ Before=$baseRecords[$caseId]; After=$current[$caseId] }
            }
        }
    }
    $baseRecords = $current
}

$prior = $stageTotals.Model
'Model starting value {0:F10}' -f $prior
foreach ($step in @('R1','R2','R3','R4')) {
    '{0} | weighted level {1:F10} | change {2:+0.0000000000;-0.0000000000;0.0000000000}' -f $step,$stageTotals[$step],($stageTotals[$step]-$prior)
    $prior=$stageTotals[$step]
}

[decimal]$proceeds = $distress.Cash+$distress.WorkingAssetProceeds+$distress.PPEAndContracts+$distress.StrategicStakes+$distress.ProductLineSales
[decimal]$claims = $distress.FundedDebt+$distress.LeaseAndGuaranteeClaims+$distress.SupplierAndOtherClaims+$distress.TaxesFees
$distressRaw = ($proceeds-$claims)/(Get-DiscountDivisor $r $distress.Year)/$shares
$baseRecords['F'] = [math]::Max([decimal]0,$distressRaw)
if ($proceeds+$ztCap -ge $claims -or $baseRecords['F'] -ne 0) { throw 'Review the distressed floor.' }
'F | proceeds {0:F3} | senior claims {1:F3} | raw/share {2:F6} | floor {3:F2}' -f $proceeds,$claims,$distressRaw,$baseRecords['F']

$listedTouches = @{}
$logPattern = '^\|\s*(?<f>R[1-4])\s*\|\s*(?<id>[A-F])\s*\|\s*(?<p1>0\.\d+)[^\d]+(?<p2>0\.\d+)\s*\|\s*\$(?<v1>[\d,.]+)[^$]+\$(?<v2>[\d,.]+)\s*\*\*\((?<sign>.)\$(?<delta>[\d,.]+)\)'
foreach ($line in Get-Content -Encoding utf8 -LiteralPath $refutePath) {
    if ($line -match $logPattern) {
        $key = $Matches.f+'/'+$Matches.id
        if ($listedTouches.ContainsKey($key)) { throw "Duplicate change log: $key" }
        $delta = [decimal]$Matches.delta.Replace(',','')
        if ($Matches.sign -eq [string][char]0x2212 -or $Matches.sign -eq '-') { $delta = -$delta }
        $listedTouches[$key] = @{ Before=[decimal]$Matches.v1.Replace(',',''); After=[decimal]$Matches.v2.Replace(',',''); Delta=$delta }
        if ([decimal]$Matches.p1 -ne $scenarios[$Matches.id].Probability -or [decimal]$Matches.p2 -ne $scenarios[$Matches.id].Probability) {
            throw "Probability change log differs for $key"
        }
    }
}
if ($listedTouches.Count -ne $touches.Count) { throw 'Change log count differs.' }
foreach ($key in $touches.Keys | Sort-Object) {
    $entry = $touches[$key]
    $published = $listedTouches[$key]
    if ($null -eq $published -or $published.Before -ne (Round-Cents $entry.Before) -or
        $published.After -ne (Round-Cents $entry.After) -or $published.Delta -ne (Round-Cents ($entry.After-$entry.Before))) {
        throw "Change log differs for $key"
    }
    'Change log verified {0} | {1:F8} -> {2:F8}' -f $key,$entry.Before,$entry.After
}

$refuteText = Get-Content -Encoding utf8 -LiteralPath $refutePath -Raw
$sensitivityText = ($refuteText -split '## Sensitivities',2)[1] -split '## Outcome table',2
$sensitivityRows = @{}
$sensitivityPattern = '^\|\s*(?<id>[A-E])\s*\|\s*\$(?<low>[\d,.]+)\s*\|\s*\$(?<high>[\d,.]+)\s*\|\s*\$(?<debt>[\d,.]+)\s*\|\s*\$(?<fade>[\d,.]+)\s*\|$'
foreach ($line in ($sensitivityText[0] -split '\r?\n')) {
    if ($line -match $sensitivityPattern) {
        $sensitivityRows[$Matches.id] = @($Matches.low,$Matches.high,$Matches.debt,$Matches.fade)
    }
}
if ($sensitivityRows.Count -ne $cases.Count) { throw 'Sensitivity row count differs.' }
foreach ($caseId in $cases.Keys) {
    $terms = $cases[$caseId]
    $sensitivities = @(
        (Get-Forecast $terms ($r-[decimal]0.01) $false $false).PerShare,
        (Get-Forecast $terms ($r+[decimal]0.01) $false $false).PerShare,
        (Get-Forecast $terms $r $true $false).PerShare,
        (Get-Forecast $terms $r $false $true).PerShare
    )
    for ($column=0; $column -lt $sensitivities.Count; $column++) {
        if ((Round-Cents $sensitivities[$column]) -ne [decimal]$sensitivityRows[$caseId][$column].Replace(',','')) {
            throw "Sensitivity differs for $caseId, column $column."
        }
    }
}
'All 20 Refute sensitivities reproduce to the printed cent.'

[decimal]$sum = 0
[decimal]$weightedPrinted = 0
$jsonRows = @()
$culture = [Globalization.CultureInfo]::InvariantCulture
foreach ($caseId in $compareTable.Keys) {
    $compare = $compareTable[$caseId]
    $earlier = $refuteTable[$caseId]
    $expectedProbability = $distress.Probability
    $expectedName = 'Credit Restructuring'
    if ($caseId -ne 'F') {
        $expectedProbability = $scenarios[$caseId].Probability
        $expectedName = $scenarios[$caseId].Name
        $case = $finalForecast[$caseId]
        'DCF {0} | revenue P1 {1:F6} | owner P1 {2:F6} | PV owner {3:F6} | P11 NOPAT {4:F6} | P11 net investment {5:F6} | PV terminal {6:F6} | value {7:F9}' -f $caseId,$case.Rows[0].Revenue,$case.Rows[0].Owner,$case.PVOwner,$case.Year11NOPAT,$case.Year11Investment,$case.PVTerm,$case.PerShare
    }
    if ($compare.Name -cne $expectedName -or $earlier.Name -cne $expectedName -or
        $compare.Probability -ne $expectedProbability -or $earlier.Probability -ne $expectedProbability -or
        $compare.Value -ne (Round-Cents $baseRecords[$caseId]) -or $earlier.Value -ne $compare.Value) {
        throw "Outcome table differs for $caseId."
    }
    [decimal]$steps = 100
    if ($compare.Probability -ge [decimal]0.10) { $steps = 20 }
    [decimal]$stepsTaken = $compare.Probability*$steps
    if ($stepsTaken -ne [decimal]::Truncate($stepsTaken)) { throw "Invalid probability step for $caseId." }
    $sum += $compare.Probability
    $weightedPrinted += $compare.Probability*$compare.Value
    $jsonName = ConvertTo-Json -InputObject ([string]$compare.Name) -Compress
    $jsonRows += ('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $jsonName,$compare.Probability.ToString('F2',$culture),$compare.Value.ToString('F2',$culture))
}
if ([math]::Abs($sum-1) -gt [decimal]0.000000001 -or (Round-Cents $weightedPrinted) -ne [decimal]421.58) {
    throw 'Printed weight check failed.'
}
'Printed probability sum {0:F9} | exact weighted from printed cents {1:F8} | round to {2:F2} | from unrounded model {3:F9}' -f $sum,$weightedPrinted,(Round-Cents $weightedPrinted),$stageTotals.R4

$json = "[" + [Environment]::NewLine + ($jsonRows -join (','+[Environment]::NewLine)) + [Environment]::NewLine + "]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $compareTable.Count) { throw 'JSON row count differs.' }
$index = 0
foreach ($caseId in $compareTable.Keys) {
    $record = $parsed[$index]
    $row = $compareTable[$caseId]
    $keys = @($record.PSObject.Properties.Name)
    if (($keys -join ',') -cne 'name,probability,fair_value' -or $record.name -cne $row.Name -or
        [decimal]$record.probability -ne $row.Probability -or [decimal]$record.fair_value -ne $row.Value) {
        throw "JSON failed comparison for $caseId."
    }
    $index++
}
$json
