$ErrorActionPreference = 'Stop'

# Reported inputs are USD millions. Forecast judgments come from the model input grids.
$valuationDate = [datetime]'2026-11-30'
[decimal]$treasury = 0.0493
[decimal]$premium = 0.0441
[decimal]$rate = $treasury + $premium
[decimal]$shares = 50.8
[decimal]$minCash = 0.085
[decimal]$firstTax = 0.24
[decimal]$laterTax = 0.25
[decimal]$fee = 0.23
[decimal]$shieldTaxCap = 0.80
[decimal]$third = [decimal]1 / 3
[decimal]$twoThirds = 2 * $third
[decimal]$sepInterestAccrual = 1.9
[decimal]$sepNetTaxPayable = [decimal]2.265 - [decimal]0.618
[decimal]$sepNetDta = [decimal]203.605 - [decimal]0.242
[decimal]$sepUnrestrictedFairValue = [decimal]1482.597 - [decimal]1.4
[decimal]$sepYtdBuybacks = 76.455
[decimal]$octBuybacks = 82
[decimal]$sepYtdSales = 899.428
[decimal]$sepYtdSbc = 120.334
[decimal]$q4Bookings = 382
[decimal]$q4Sales = 322
$q4Products = [decimal[]]@(279, 0, 23.5, 9.6, 8.5, 1.4)
[decimal]$q4GrossMargin = 0.72
[decimal]$q4AdjEbitda = 84
[decimal]$fySbcRate = 0.14
[decimal]$q4Da = 4.6
[decimal]$q4EbitAdjustments = 2
[decimal]$q4Capex = 13.5
[decimal]$q4Interest = 12.426
[decimal]$q4CashTax = 4
[decimal]$q4DtaUse = 6
[decimal]$q4AwardWithholding = 5
[decimal]$q4NonDeferredWcUse = [decimal]15 + 4 - 2 - 5
[decimal]$sepCurrentAssetsBeforeOpCash = [decimal]142.056 + [decimal]106.188 + [decimal]29.582
[decimal]$sepTradeLiabilities = [decimal]13.740 + [decimal]70.536 - [decimal]7.204 + [decimal]513.567
[decimal]$sepFixed = [decimal]53.020 + [decimal]26.216 + [decimal]40.341 + [decimal]4.422
[decimal]$sepLeaseAsset = 73.359
[decimal]$sepLeaseLiability = [decimal]84.216 + [decimal]7.204
[decimal]$leaseGrowth = 0.0225
[int]$finalCreditYear = 2045

$cases = [ordered]@{
    A = @{ Name = 'Language Franchise'; P = [decimal]0.55; G = [decimal]0.0325; R = [decimal]0.17; AdCost = [decimal]0.40; ItemCost = [decimal]0.30; Prior = [decimal]120.905517; Sens = [decimal[]]@(140.52,106.86,120.89,109.70) }
    B = @{ Name = 'Multi-Subject Platform'; P = [decimal]0.15; G = [decimal]0.0375; R = [decimal]0.19; AdCost = [decimal]0.40; ItemCost = [decimal]0.31; Prior = [decimal]150.957196; Sens = [decimal[]]@(181.80,129.63,150.95,115.47) }
    C = @{ Name = 'Habit Displacement'; P = [decimal]0.25; G = [decimal]0.02; R = $null; AdCost = [decimal]0.42; ItemCost = [decimal]0.32; Prior = [decimal]40.106030; Sens = [decimal[]]@(42.08,38.87,40.29,34.98) }
    D = @{ Name = 'Gatekeeper Capture'; P = [decimal]0.04; G = [decimal]0.03; R = [decimal]0.125; AdCost = [decimal]0.40; ItemCost = [decimal]0.35; Prior = [decimal]78.331148; Sens = [decimal[]]@(88.54,70.92,78.32,65.76) }
    E = @{ Name = 'Forced Restructuring'; P = [decimal]0.01; Recovery = [decimal]0 }
}
$history = @'
Year,Sales,Ebit,Equity,Cash,Short,Long,Restricted,Interest,CurrentTaxAsset,CurrentTaxLiability,Dta,Dtl
2022,369.495,0,542.078,608.180,0,0,0,0,0,1.069,0.633,0
2023,531.109,-13.259,655.501,747.610,0,0,2.735,0,0,0.792,0.766,0
2024,748.024,62.595,824.550,785.791,91.854,98.292,2.735,1.487,0.027,6.591,0.675,0.291
2025,1037.589,135.570,1347.006,1036.389,104.078,135.098,2.735,2.099,14.067,1.257,227.339,0.249
'@ | ConvertFrom-Csv

function Check-Near([decimal]$Actual, [decimal]$Expected, [string]$Label, [decimal]$Tolerance = 0.000001) {
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) { throw "$Label differs ($Actual versus $Expected)." }
}

function Read-Grid([string]$Text, [string]$Name) {
    $match = [regex]::Match($Text, '(?ms)^\$' + $Name + " = @'\r?\n(.*?)\r?\n'@ \| ConvertFrom-Csv")
    if (!$match.Success) { throw "Missing grid $Name." }
    $match.Groups[1].Value | ConvertFrom-Csv
}

[decimal]$test = 1
for ($i = 0; $i -lt 2; $i++) { $test *= [decimal]1.10 }
Check-Near ([decimal]121 / $test) 100 'Two-period discount check' 0
$model = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw -Encoding UTF8
$windows = @(Read-Grid $model 'periodOneInputs')
$annual = @(Read-Grid $model 'pathInputs')
$weigh = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\02-weigh.md') -Raw -Encoding UTF8
$refute = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$compare = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8

$fySales = $sepYtdSales + $q4Sales
$q4Sbc = $fySbcRate * $fySales - $sepYtdSbc
$q4Gross = $q4Sales * $q4GrossMargin
$q4Ebit = $q4AdjEbitda - $q4Sbc - $q4Da - $q4EbitAdjustments
$netDeferredChange = ($q4Bookings - $q4Sales) * (1 - $fee)
$q4WcUse = $q4NonDeferredWcUse - $netDeferredChange
$q4Cash = $q4Ebit + $q4Interest - $q4CashTax + $q4Sbc + $q4Da - $q4Capex - $q4WcUse - $q4AwardWithholding
$minimumOpCash = $fySales * $minCash
$priorExcess = $sepUnrestrictedFairValue + $twoThirds * $q4Cash - ($octBuybacks - $sepYtdBuybacks) - $minimumOpCash
$correctExcess = $priorExcess + $sepInterestAccrual
$priorOpeningWc = $minimumOpCash + $sepCurrentAssetsBeforeOpCash - $sepTradeLiabilities + $twoThirds * $q4WcUse
$q4CurrentProvision = ($q4Ebit + $q4Interest) * $firstTax - $q4DtaUse
$openingTaxPayable = $sepNetTaxPayable + $twoThirds * ($q4CurrentProvision - $q4CashTax)
$correctOpeningWc = $priorOpeningWc - $sepInterestAccrual - $openingTaxPayable
$openingDta = $sepNetDta * [decimal]0.75 - $twoThirds * $q4DtaUse

function Project-Operations([string]$Id, [bool]$Freeze) {
    $case = $cases[$Id]
    $window = $windows | Where-Object ID -eq $Id
    $yearRows = $annual | Where-Object ID -eq $Id | Sort-Object { [int]$_.Y }
    $j = [decimal[]]@(
        ([decimal]$window.Core9 * [decimal]$window.Price9 * 9 + [decimal]$window.CoreQ4 * [decimal]$window.PriceQ4 * 2),
        ([decimal]$window.Adj9 * [decimal]$window.AdjPrice9 * 9 + [decimal]$window.AdjQ4 * [decimal]$window.AdjPriceQ4 * 2),
        ([decimal]$window.Ads9 + [decimal]$window.AdsQ4 * $twoThirds),
        ([decimal]$window.Test9 + [decimal]$window.TestQ4 * $twoThirds),
        ([decimal]$window.Iap9 + [decimal]$window.IapQ4 * $twoThirds),
        ([decimal]$window.Other9 + [decimal]$window.OtherQ4 * $twoThirds)
    )
    $products = [decimal[]]@(0,0,0,0,0,0)
    $hold = $null
    foreach ($y in $yearRows) {
        [int]$p = $y.Y
        if ($p -eq 1) {
            for ($k = 0; $k -lt 6; $k++) { $products[$k] = $j[$k] + $q4Products[$k] * $third }
            $costBasis = $j
        } else {
            $products[0] *= (1 + [decimal]$y.P / 100) * (1 + [decimal]$y.Price / 100)
            $products[1] = 12 * [decimal]$y.Adj * [decimal]$y.AdjPrice
            $products[2] *= (1 + [decimal]$y.AdVol / 100) * (1 + [decimal]$y.AdYield / 100)
            $products[3] *= (1 + [decimal]$y.TestVol / 100) * (1 + [decimal]$y.TestPrice / 100)
            $products[4] *= 1 + [decimal]$y.Iap / 100
            $products[5] *= 1 + [decimal]$y.Other / 100
            $costBasis = $products
        }
        [decimal]$costSales = 0
        [decimal]$revenue = 0
        foreach ($k in 0..5) { $costSales += $costBasis[$k]; $revenue += $products[$k] }
        $direct = [decimal[]]@(([decimal]$y.SubCost / 100), ([decimal]$y.AdjCost / 100), $case.AdCost, .35, $case.ItemCost, .40)
        [decimal]$cost = 0
        foreach ($k in 0..5) { $cost += $direct[$k] * $costBasis[$k] }
        $ebit = $costSales * (1 - ([decimal]$y.RD + [decimal]$y.SM + [decimal]$y.GA) / 100) - $cost
        $capex = $costSales * [decimal]$y.Cap / 100
        $da = $costSales * [decimal]$y.DA / 100
        $mna = $costSales * [decimal]$y.MNA / 100
        if ($p -eq 1) {
            $ebit += $q4Ebit * $third
            $capex += $q4Capex * $third
            $da += $q4Da * $third
            Check-Near ($revenue - $costSales) ($q4Sales * $third) "$Id December sales"
        }
        $deferred = ($products[0] + $products[1]) * [decimal]$y.Def / 100
        $currentAssets = $revenue * [decimal]0.228 + $fee * $deferred
        $currentLiab = $revenue * [decimal]0.062 + $deferred
        if ($Freeze -and $p -gt 5) {
            $scale = $revenue / $hold.Revenue
            $ebit = $hold.Ebit * $scale
            $capex = $hold.Capex * $scale
            $da = $hold.Da * $scale
            $currentAssets = $hold.CurrentAssets * $scale
            $currentLiab = $hold.CurrentLiab * $scale
        }
        $row = [pscustomobject]@{
            Period = $p; Date = $valuationDate.AddYears($p); Revenue = $revenue; Ebit = $ebit; Capex = $capex; Da = $da
            Mna = $mna; CurrentAssets = $currentAssets; CurrentLiab = $currentLiab; Wc = $currentAssets - $currentLiab
            TaxLimit = [decimal]$y.Shield; DecemberMna = $q4Sales * $third * [decimal]$y.MNA / 100
        }
        if ($p -eq 5) { $hold = $row }
        $row
    }
}

function Value-Operations([string]$Id, $Operations, [decimal]$DiscountRate) {
    $case = $cases[$Id]
    $end = $Operations[-1]
    $g = $case.G
    $spread = $DiscountRate - $g
    $return = $case.R
    $fadeReturn = $case.R
    if ($null -eq $return) { $return = $DiscountRate; $fadeReturn = $rate }
    $nextNopat = $end.Ebit * (1 - $laterTax) * (1 + $g)
    $requiredInvestment = $nextNopat * $g / $return
    $investmentWithoutFade = ($end.Capex - $end.Da + $end.Mna) * (1 + $g) + $end.Wc * $g
    $fadeNeed = $nextNopat * $g / $fadeReturn - $investmentWithoutFade
    $otherRateAtEnd = $fadeNeed / ($end.Revenue * (1 + $g))
    $year11Flow = $nextNopat - $requiredInvestment
    $terminal = $year11Flow / $spread
    $discount = [decimal]1
    $pv = [decimal]0
    $pool = $openingDta
    $wc = $correctOpeningWc
    $fixed = $sepFixed + $twoThirds * ($q4Capex - $q4Da)
    $rou = $sepLeaseAsset
    $lease = $sepLeaseLiability
    $equity = $wc + $fixed + $pool + $rou - $lease
    $firstFlow = $null
    foreach ($p in $Operations) {
        $discount *= 1 + $DiscountRate
        $bookRate = $laterTax
        if ($p.Period -le 2) { $bookRate = $firstTax }
        $tax = [math]::Max([decimal]0,$p.Ebit) * $bookRate
        $benefit = [math]::Min($p.TaxLimit, [math]::Min($pool,$tax * $shieldTaxCap))
        $bookIncome = $p.Ebit - $tax
        $other = $p.Mna + $p.Revenue * $otherRateAtEnd * [math]::Max([decimal]0,([decimal]($p.Period - 5) / 5))
        $flow = $bookIncome + $benefit - ($p.Capex - $p.Da + $p.Wc - $wc + $other)
        if ($p.Period -eq 1) { $firstFlow = $flow }
        $pv += $flow / $discount
        $wc = $p.Wc
        $pool -= $benefit
        $fixed += $p.Capex - $p.Da + $other
        $rou += $lease * $leaseGrowth
        $lease *= 1 + $leaseGrowth
        $equity += $bookIncome - $flow
        Check-Near ($p.CurrentAssets + $fixed + $rou + $pool) ($p.CurrentLiab + $lease + $equity) "$Id balance on $($p.Date.ToString('yyyy-MM-dd'))"
    }
    $terminalPv = $terminal / $discount
    if ($DiscountRate -eq $rate) {
        Check-Near ($investmentWithoutFade + $otherRateAtEnd * $end.Revenue * (1 + $g)) $requiredInvestment "$Id terminal investment"
    }
    if ([math]::Abs($end.Revenue / $Operations[-2].Revenue - 1 - $g) -gt [decimal]0.02) { throw "$Id growth fade fails." }
    $remainingAtEnd = $pool
    [decimal]$taxPv = 0
    $runoff = @()
    $grossNextTax = $end.Ebit * (1 + $g) * $laterTax
    for ($year = $end.Date.Year + 1; $year -le $finalCreditYear -and $pool -gt 0; $year++) {
        $discount *= 1 + $DiscountRate
        $benefit = [math]::Min($end.TaxLimit,[math]::Min($pool,$grossNextTax * $shieldTaxCap))
        $taxPv += $benefit / $discount
        $pool -= $benefit
        $grossNextTax *= 1 + $g
        $runoff += $benefit
    }
    $raw = ($pv + $terminalPv + $taxPv + $correctExcess) / $shares
    [pscustomobject]@{
        Value = [math]::Max([decimal]0,$raw); P1Flow = $firstFlow; Pv = $pv; TerminalPv = $terminalPv; TaxPv = $taxPv
        NextNopat = $nextNopat; NextInvestment = $requiredInvestment; Terminal = $terminal; DtaLeft = $remainingAtEnd; Runoff = $runoff
    }
}

$culture = [System.Globalization.CultureInfo]::InvariantCulture
$weightedEffects = [decimal[]]@(0,0,0,0)
$logChecks = 0
[decimal]$sumP = 0
[decimal]$weightedRaw = 0
[decimal]$weightedPrinted = 0
$published = [ordered]@{}
'Opening cash {0:F6}; Q4 EBIT {1:F6}; total excess {2:F6}; opening WC {3:F6}; net tax payable {4:F6}; opening usable DTA {5:F6}; Q4 gross profit {6:F6}' -f
    $minimumOpCash,$q4Ebit,$correctExcess,$correctOpeningWc,$openingTaxPayable,$openingDta,$q4Gross
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $pattern = '(?m)^\| ' + $id + ' \| ' + [regex]::Escape($case.Name) + ' \| (0\.\d{2}) \| \$([0-9]+\.[0-9]{2}) \|'
    $entry = [regex]::Match($compare,$pattern)
    $oldEntry = [regex]::Match($refute,$pattern)
    if (!$entry.Success -or !$oldEntry.Success -or $entry.Value -cne $oldEntry.Value) { throw "$id outcome row differs." }
    $probability = [decimal]::Parse($entry.Groups[1].Value,$culture)
    $printedValue = [decimal]::Parse($entry.Groups[2].Value,$culture)
    Check-Near $probability $case.P "$id probability" 0.000000001
    if ($probability -lt 0.01 -or ($probability -ge 0.10 -and $probability % [decimal]0.05 -ne 0) -or $probability % [decimal]0.01 -ne 0) { throw "$id invalid probability step." }
    $weighPrefix = '| ' + $id + ' | ' + $case.Name + ' | '
    $weighLine = @($weigh -split '\r?\n' | Where-Object { $_.StartsWith($weighPrefix) })[0]
    if ($weighLine -notmatch ('\| \*\*' + [regex]::Escape($probability.ToString('F2',$culture)) + '\*\* \|')) { throw "$id diverges from Weigh." }
    if ($id -eq 'E') {
        $value = [math]::Max([decimal]0,$case.Recovery / $shares)
        "$id common recovery $value"
    } else {
        $operating = @(Project-Operations $id $false)
        if ($operating.Count -ne 10) { throw "$id missing schedules." }
        $base = Value-Operations $id $operating $rate
        $value = $base.Value
        $pv1 = 1 + $rate
        $effects = [decimal[]]@(
            ($operating[0].DecemberMna / $pv1 / $shares),
            ($sepInterestAccrual * (1 - 1 / $pv1) / $shares),
            (-$openingTaxPayable / $pv1 / $shares),
            ($base.TaxPv / $shares)
        )
        $prior = $value - $effects[0] - $effects[1] - $effects[2] - $effects[3]
        Check-Near $prior $case.Prior "$id before Refute changes"
        for ($i = 0; $i -lt 4; $i++) {
            $weightedEffects[$i] += $effects[$i] * $probability
            if ($effects[$i] -eq 0) { continue }
            $after = $prior + $effects[$i]
            $logPattern = '(?m)^\| R' + ($i + 1) + ' \| ' + $id + ' \| ([0-9.]+) \u2192 ([0-9.]+) \| \$([0-9.]+) \u2192 \$([0-9.]+) \|'
            $log = [regex]::Match($refute,$logPattern)
            if (!$log.Success) { throw "Missing R$($i + 1) $id change log." }
            Check-Near ([decimal]$log.Groups[1].Value) $probability "R$($i + 1) $id opening weight" 0
            Check-Near ([decimal]$log.Groups[2].Value) $probability "R$($i + 1) $id closing weight" 0
            Check-Near ([decimal]$log.Groups[3].Value) ([math]::Round($prior,2)) "R$($i + 1) $id before" 0
            Check-Near ([decimal]$log.Groups[4].Value) ([math]::Round($after,2)) "R$($i + 1) $id after" 0
            $prior = $after
            $logChecks++
        }
        $low = Value-Operations $id $operating ($rate - [decimal]0.01)
        $high = Value-Operations $id $operating ($rate + [decimal]0.01)
        $frozen = Value-Operations $id @(Project-Operations $id $true) $rate
        $sens = @($low.Value,$high.Value,$value,$frozen.Value)
        for ($i = 0; $i -lt 4; $i++) { Check-Near ([math]::Round($sens[$i],2)) $case.Sens[$i] "$id sensitivity $i" 0 }
        '{0}: P1 {1:F6}; P1-P10 PV {2:F6}; P11 NOPAT / reinvestment {3:F6} / {4:F6}; terminal {5:F6}; terminal PV {6:F6}; tax runoff PV {7:F6}; value {8:F8}' -f
            $id,$base.P1Flow,$base.Pv,$base.NextNopat,$base.NextInvestment,$base.Terminal,$base.TerminalPv,$base.TaxPv,$value
        if ($base.Runoff.Count -gt 0) { "DTA left $($base.DtaLeft), cash benefits $($base.Runoff -join ', ')" }
    }
    Check-Near ([math]::Round($value,2)) $printedValue "$id value to the cent" 0
    $sumP += $probability
    $weightedRaw += $probability * $value
    $weightedPrinted += $probability * $printedValue
    $published[$id] = @{ Name = $case.Name; Probability = $probability; Value = $printedValue }
}
Check-Near $sumP 1 'Probability sum' 0.000000001
Check-Near ([math]::Round($weightedPrinted,2)) ([math]::Round($weightedRaw,2)) 'Weighted value from printed and full precision' 0
Check-Near $logChecks ([regex]::Matches($refute,'(?m)^\| R[1-4] \| [A-D] \| 0\.\d{2} \u2192').Count) 'Change logs checked exhaustively' 0
if ($compare -match '(?m)^\| C\d+ \| outside discrepancy \| .* \| Confirmed \|') { throw 'Compare contains an adopted finding.' }
for ($i = 0; $i -lt 5; $i++) {
    [decimal]$effect = 0
    if ($i -lt 4) { $effect = $weightedEffects[$i] }
    $finding = [regex]::Match($refute, ('(?m)^\| R' + ($i + 1) + ' \| .* \| [^\r\n|]*applied \| ([+\u2212-]?)\$([0-9.]+) \|'))
    if (!$finding.Success) { throw "R$($i + 1) weighted effect is missing." }
    $sign = $finding.Groups[1].Value.Replace([char]0x2212,[char]'-')
    $reportedEffect = [decimal]::Parse(($sign + $finding.Groups[2].Value),$culture)
    Check-Near ([math]::Round($effect,6)) $reportedEffect "R$($i + 1) weighted effect" 0
}
'Raw / printed-input weighted values: {0:F8} / {1:F8}; change log rows checked: {2}' -f $weightedRaw,$weightedPrinted,$logChecks
'Refute weighted effects: {0:+0.000000;-0.000000} / {1:+0.000000;-0.000000} / {2:+0.000000;-0.000000} / {3:+0.000000;-0.000000}' -f $weightedEffects[0],$weightedEffects[1],$weightedEffects[2],$weightedEffects[3]

$priorCapital = $null
foreach ($h in $history) {
    $financialAssets = [decimal]$h.Cash + [decimal]$h.Short + [decimal]$h.Long + [decimal]$h.Restricted + [decimal]$h.Interest
    $netTaxAssets = [decimal]$h.CurrentTaxAsset + [decimal]$h.Dta - [decimal]$h.CurrentTaxLiability - [decimal]$h.Dtl
    $capital = [decimal]$h.Equity + [decimal]$h.Sales * $minCash - $financialAssets - $netTaxAssets
    if ($null -ne $priorCapital) {
        $avg = ($priorCapital + $capital) / 2
        'FY{0} average operating capital {1:F6}; reference ROIC {2:P4}' -f $h.Year,$avg,([decimal]$h.Ebit * (1 - $laterTax) / $avg)
    }
    $priorCapital = $capital
}

$jsonRows = foreach ($case in $published.Values) {
    '  {"name": ' + (ConvertTo-Json -InputObject $case.Name -Compress) + ', "probability": ' +
        $case.Probability.ToString('F2',$culture) + ', "fair_value": ' + $case.Value.ToString('F2',$culture) + '}'
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $published.Count) { throw 'JSON must contain one object for each outcome.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $data = $parsed[$i]
    $case = @($published.Values)[$i]
    if (($data.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $data.name -cne $case.Name -or [decimal]$data.probability -ne $case.Probability -or
        [decimal]$data.fair_value -ne $case.Value) { throw "JSON row $i fails the table check." }
}
$json
