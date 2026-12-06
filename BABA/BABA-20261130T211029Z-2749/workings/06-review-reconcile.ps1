$ErrorActionPreference = 'Stop'

# Filed share inputs in ordinary shares and sale inputs in USD.
$mayOutstanding = 18669888147d # FY2026 Form 20-F, Item 7.A, May 18.
$mayHkexIssued = 19193071958d # HKEX May return, section II.
$octoberHkexIssued = 19901959514d # HKEX October return, section II.
$epsAwardAdjustment = 119000000d # September Form 6-K, EPS note.
$novemberGrant = 3947118d # November 23 Form 6-K, Exhibit 99.1.
$ordinaryPerAds = 8d
$ztoSaleShares = @(17723921d, 1489042d, 5787037d) # November 25 Schedule 13D/A, Item 5(c).
$ztoSalePrice = 19.28d
$verifiedTreasuryYield = 0.0493d # November 30, 2026 Treasury par 10-year.
$verifiedPremium = 0.0441d # November 1, 2026 adjusted-payout implied ERP.
$expectedWeightedValue = 126.97d # Compare handoff, checked from printed rows below.
$probabilityTolerance = 0.000000001d
$stageDirectory = Split-Path -Parent $PSScriptRoot
$culture = [Globalization.CultureInfo]::InvariantCulture

. (Join-Path $PSScriptRoot '04-refute-dcf.ps1') | Out-Null

function Read-Section([string] $document, [string] $heading) {
    $body = Get-Content -LiteralPath (Join-Path $stageDirectory $document) -Encoding UTF8 -Raw
    $pattern = '(?ms)^## ' + [regex]::Escape($heading) + '\r?\n(.*?)(?=^## |\z)'
    $section = [regex]::Match($body, $pattern)
    if (-not $section.Success) { throw "Missing section $heading in $document." }
    $section.Groups[1].Value
}

function Read-OutcomeRows([string] $document) {
    $section = Read-Section $document 'Outcome table'
    $seen = @{}
    foreach ($row in [regex]::Matches($section, '(?m)^\| (W\d+) \| ([^|]+?) \| (\d\.\d{2}) \| \$(\d+\.\d{2}) \|\r?$')) {
        $id = $row.Groups[1].Value
        if ($seen.ContainsKey($id)) { throw "Duplicate scenario $id in $document." }
        $seen[$id] = $true
        [pscustomobject] @{
            Id = $id; Name = $row.Groups[2].Value
            Probability = [decimal]::Parse($row.Groups[3].Value, $culture)
            Value = [decimal]::Parse($row.Groups[4].Value, $culture)
        }
    }
}

function Assert-LogRow([string] $section, [string] $finding, $before, $after) {
    $arrow = [char] 0x2192
    $line = '| {0} | {1} | {2:F2} {3} {4:F2} | ${5:F2} {3} ${6:F2} |' -f `
        $finding, $before.Id, $before.Probability, $arrow, $after.Probability, $before.Value, $after.Value
    $matchingRows = @($section -split '\r?\n' | Where-Object { $_ -eq $line })
    if ($matchingRows.Count -ne 1) { throw "Missing or inconsistent change-log row $finding $($before.Id)." }
}

function Assert-SensitivityRow([string] $section, [string] $id, [decimal[]] $values) {
    $formatted = @($values | ForEach-Object { '$' + $_.ToString('F2', $culture) })
    $line = '| ' + $id + ' | ' + ($formatted -join ' | ') + ' |'
    $matchingRows = @($section -split '\r?\n' | Where-Object { $_ -eq $line })
    if ($matchingRows.Count -ne 1) { throw "Sensitivity mismatch for $id." }
}

function Get-PerShareCrossCheck([string] $id, $built, [decimal] $rate, [decimal] $shares, [decimal] $assets) {
    $drivers = $scenarios[$id]
    $growth = $drivers.TerminalGrowth
    $incrementalReturn = $drivers.MoatReturn
    if ($incrementalReturn -eq 0d) { $incrementalReturn = $rate }
    $discount = 1d
    $pvYears = 0d
    for ($index = 0; $index -lt $built.Years.Count; $index++) {
        $year = $built.Years[$index]
        $period = $index + 1
        if ($year.End -ne $valuationDate.AddYears($period).ToString('yyyy-MM-dd')) {
            throw "Timing mismatch for $id at period $period."
        }
        $netInvestment = $year.Capex - $year.DA + $year.WcUse + $year.Other
        $owner = $year.Common - $netInvestment + $year.DebtDraw
        Assert-Near $owner $year.FCFE "$id period $period owner cash flow"
        Assert-Near $year.Capital ($year.Debt + $year.CommonEquity + (Convert-ToUsdBillion $september.Noncontrolling)) "$id period $period balance"
        $discount *= 1d + $rate
        $pvYears += $owner / $discount
    }
    $last = $built.Years[-1]
    $ebit = $last.EBIT * (1d + $growth)
    $sales = $last.Sales * (1d + $growth)
    $taxRate = $drivers.Tax[-1]
    $nopat = $ebit * (1d - $taxRate)
    $netInvestment = $nopat * $growth / $incrementalReturn
    $pretax = $ebit - $last.Debt * $drivers.Interest[-1]
    $common = $pretax - (Maximum 0d ($pretax * $taxRate)) - $sales * $baseNciRevenueRate
    $cash = $common - $netInvestment + $capitalShare * $netInvestment
    $terminalValue = $cash / ($rate - $growth)
    Assert-Near $nopat $built.Nopat11 "$id terminal NOPAT"
    Assert-Near $netInvestment $built.Investment11 "$id terminal reinvestment"
    Assert-Near $terminalValue $built.Terminal10 "$id terminal value"
    Assert-Near $pvYears $built.PV10 "$id interim PV"
    Assert-Near ($terminalValue / $discount) $built.PVT "$id terminal PV"
    Maximum 0d (($pvYears + $terminalValue / $discount + $assets) / $shares)
}

$knownDiscount = 1d
for ($period = 1; $period -le 2; $period++) { $knownDiscount *= 1.25d }
Assert-Near (100d / $knownDiscount) 64d 'Known two-period PV'
$rate = $verifiedTreasuryYield + $verifiedPremium
Assert-Near $rate $marketRate 'Sourced discount rate'

$estimatedOrdinary = $octoberHkexIssued - ($mayHkexIssued - $mayOutstanding) + $epsAwardAdjustment
$preGrantShares = $estimatedOrdinary / $ordinaryPerAds / 1000000000d
$reviewShares = ($estimatedOrdinary + $novemberGrant) / $ordinaryPerAds / 1000000000d
if ($preGrantShares -ne $sharesBillions -or $reviewShares -ne $updatedShares) { throw 'Award denominator mismatch.' }

$ztoGross = (Sum-Decimal $ztoSaleShares) * $ztoSalePrice / 1000000000d
$securitiesRemoved = $ztoPreviouslyMarkedUsd / 1000d
$reviewAssets = $originalCapitalAddOn + $accessibleTreasuryFraction * $ztoGross -
    $nonTreasuryRecoveryFraction * $securitiesRemoved
Assert-Near $reviewAssets $updatedCapitalAddOn 'ZTO excess-asset bridge'

$modelRows = @(Read-OutcomeRows '03-model.md')
$refuteRows = @(Read-OutcomeRows '04-refute.md')
$compareRows = @(Read-OutcomeRows '05-compare.md')
if ($modelRows.Count -ne 5 -or $refuteRows.Count -ne 5 -or $compareRows.Count -ne 5) { throw 'Expected five outcomes per stage.' }
$weighRows = Read-Section '02-weigh.md' 'Outcomes'
$refuteLog = Read-Section '04-refute.md' 'Change log'
$compareLog = Read-Section '05-compare.md' 'Change log'
$refuteSensitivities = Read-Section '04-refute.md' 'Sensitivities'
$compareSensitivities = Read-Section '05-compare.md' 'Sensitivities'

$probabilitySum = 0d
$weightedPrinted = 0d
$weightedDetailed = 0d
$grantEffect = 0d
foreach ($index in 0..4) {
    $modelRow = $modelRows[$index]
    $refuteRow = $refuteRows[$index]
    $finalRow = $compareRows[$index]
    $id = $finalRow.Id
    $p = $finalRow.Probability
    if ($id -ne $refuteRow.Id -or $id -ne $modelRow.Id -or $finalRow.Name -ne $refuteRow.Name -or
        $finalRow.Name -ne $modelRow.Name -or $p -ne $refuteRow.Probability -or $p -ne $modelRow.Probability) {
        throw "Outcome metadata mismatch for $id."
    }
    $weighPrefix = '(?m)^\| ' + [regex]::Escape($id) + ' \| ' + [regex]::Escape($finalRow.Name) +
        ' \| [^|]*\| \*\*' + [regex]::Escape($p.ToString('F2', $culture)) + '\*\* \|'
    if ($weighRows -notmatch $weighPrefix) { throw "Weigh probability or name mismatch for $id." }
    $step = 0.05d
    if ($p -lt 0.10d) { $step = 0.01d }
    if ($p -le 0 -or $p -gt 1 -or $p % $step -ne 0) { throw "Invalid probability for $id." }

    if ($id -eq 'W5') {
        $prior = Get-Recovery $preGrantShares $false
        $afterZto = Get-Recovery $reviewShares $true
        $waterfallChange = ($distressRecovery.Treasury * $ztoGross - $distressRecovery.Securities * $securitiesRemoved) *
            (1d - $distressRecovery.Administration)
        $raw = ($prior.Assets - $prior.Costs - $prior.Claims + $waterfallChange) / $reviewShares
        Assert-Near $raw $afterZto.Raw 'Restructuring unfloored value'
        $value = Maximum 0d $raw
        Assert-Near ([decimal]::Round($prior.Value, 2)) $modelRow.Value 'Original restructuring floor'
        $sensitivities = @($value, $value, $value, $value)
        'W5 raw before {0:F8}; raw after {1:F8}; floored {2:F2}' -f $prior.Raw, $raw, $value
    } else {
        $case = @($results | Where-Object ID -eq $id)[0]
        $built = Get-RebuiltValue $id $rate 'Base' $reviewShares $reviewAssets
        $value = Get-PerShareCrossCheck $id $built $rate $reviewShares $reviewAssets
        Assert-Near $value $built.Value "$id owner-cash valuation"
        Assert-Near ([decimal]::Round($case.Legacy, 2)) $modelRow.Value "$id pre-grant value"
        $grantEffect += $p * ($case.GrantOnly - $case.Legacy)
        Assert-LogRow $refuteLog 'R1' $modelRow $refuteRow
        Assert-LogRow $compareLog 'C1' $refuteRow $finalRow
        $sensitivities = @($case.Lower, $case.Higher, $case.NoBorrow, $case.Held)
        if ($id -eq 'W2') {
            $margin = 100d * $built.Years[0].EBIT / $built.Years[0].Sales
            Assert-Near ([decimal]::Round($margin, 2)) 5.99d 'R3 displayed operating margin'
            'R3 precise W2 period-1 EBIT margin {0:F8} percent' -f $margin
        }
    }

    Assert-Near ([decimal]::Round($value, 2)) $refuteRow.Value "$id Refute value"
    Assert-Near ([decimal]::Round($value, 2)) $finalRow.Value "$id Compare value"
    Assert-SensitivityRow $refuteSensitivities $id $sensitivities
    Assert-SensitivityRow $compareSensitivities $id $sensitivities
    $probabilitySum += $p
    $weightedPrinted += $p * $finalRow.Value
    $weightedDetailed += $p * $value
    '{0} | {1} | {2:F2} | Refute {3:F2} | Compare {4:F2} | Recomputed {5:F8}' -f `
        $id, $finalRow.Name, $p, $refuteRow.Value, $finalRow.Value, $value
}

if ($probabilitySum -lt 1d - $probabilityTolerance -or $probabilitySum -gt 1d + $probabilityTolerance) {
    throw 'Probabilities fall outside the tolerance.'
}
Assert-Near ([decimal]::Round($grantEffect, 2)) (-0.03d) 'R1 findings effect'
Assert-Near ($weightedDetailed - $weightedLegacy) $grantEffect 'R2 and C1 zero valuation effect'
Assert-Near ([decimal]::Round($weightedPrinted, 2)) $expectedWeightedValue 'Printed outcome table weighted value'
Assert-Near ([decimal]::Round($weightedDetailed, 2)) $expectedWeightedValue 'Unrounded outcomes weighted value'
Assert-Near $weightedDetailed $weightedCorrected 'Refute unrounded handoff'

$jsonRows = foreach ($row in $compareRows) {
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f `
        $name, $row.Probability.ToString('F2', $culture), $row.Value.ToString('F2', $culture)
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed -isnot [array] -or $parsed.Count -ne $compareRows.Count) { throw 'JSON row count mismatch.' }
for ($index = 0; $index -lt $parsed.Count; $index++) {
    $object = $parsed[$index]
    $row = $compareRows[$index]
    if (($object.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $object.name -ne $row.Name -or $object.probability -is [string] -or $object.fair_value -is [string] -or
        [decimal] $object.probability -ne $row.Probability -or [decimal] $object.fair_value -ne $row.Value) {
        throw "JSON field or value mismatch at row $index."
    }
}

'Shares before {0:F12}; shares after {1:F12}; R1 effect {2:F8} USD per ADS' -f $preGrantShares, $reviewShares, $grantEffect
'ZTO proceeds {0:F3} USD bn; net excess assets {1:F9} USD bn' -f $ztoGross, $reviewAssets
'Weighted from printed outcomes {0:F4}; weighted using unrounded calculations {1:F10}; probability {2:F9}' -f `
    $weightedPrinted, $weightedDetailed, $probabilitySum
$json
