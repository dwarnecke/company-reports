$ErrorActionPreference = 'Stop'

# USD millions except per-mile inputs, percentages and per-share outputs.
# Filed September balances and the same valuation-date estimates used by Refute.
$priceDate = [datetime]'2026-12-01'
$discountRate = [decimal]0.0493 + [decimal]0.0462
$shares = [decimal]2172.45957575
$minimumCash = [decimal]100
$openingCash = [decimal](141 + 893) - [decimal]250 * 2 / 3
$openingPpe = [decimal]189 + [decimal](150 - 92) * 2 / 3 - [decimal]18 * 2 / 9
$openingWc = [decimal](27 - 100)
$legacyTech = [decimal]617
$openingNol = [decimal](2688 + 727) + [decimal]234 * 2 / 3
$openingResearchCredits = [decimal]248
$eligibleNolShare = [decimal]0.80
$federalRate = [decimal]0.21
$stateRate = [decimal]0.04
$camtRate = [decimal]0.15
$camtThreshold = [decimal]1000
$creditThreshold = [decimal]0.025
$creditCapFraction = [decimal]0.25
$firstCreditExpiry = 2037
$distressGross = [decimal](75 + 55 + 35)
$distressSenior = [decimal](50 + 95 + 35)
$distressProbability = [decimal]0.25
$tolerance = [decimal]0.000000001
$culture = [System.Globalization.CultureInfo]::InvariantCulture

$testDiscount = [decimal]1
foreach ($n in 1..2) { $testDiscount *= [decimal]1.10 }
if ([decimal]::Round(100 / $testDiscount,6) -ne [decimal]82.644628) { throw 'Known PV calculation failed.' }

# Import the original scenario assumptions only, without reading or invoking
# any prior calculation code or schedules.
function Read-DriverAssignment([string]$fileName, [string]$variableName) {
    $tokens = $null
    $errors = $null
    $tree = [System.Management.Automation.Language.Parser]::ParseFile(
        (Join-Path $PSScriptRoot $fileName),[ref]$tokens,[ref]$errors)
    if ($errors.Count) { throw "Parse error in $fileName." }
    $assignment = $tree.Find({ param($node)
        $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $node.Left.Extent.Text -ceq ('$' + $variableName)
    }, $false)
    if (-not $assignment) { throw "Missing input table $variableName." }
    & ([scriptblock]::Create($assignment.Extent.Text + "`r`n" + '$' + $variableName))
}

$cases = Read-DriverAssignment '03-model-dcf.ps1' 'cases'
$mileage = Read-DriverAssignment '04-reinforce-sensitivities.ps1' 'revisions'
foreach ($id in $mileage.Keys) { $cases[$id].DMiles = $mileage[$id].DMiles }

# Pass 0 = pre-Refute. Passes 1-4 cumulatively apply R1, R2, R3 and R4.
function Measure-FederalAndState($tax, [decimal]$ordinaryIncome, [decimal]$bookIncome, [int]$pass) {
    $threeYearAverage = [decimal]0
    if ($tax.BookHistory.Count -ge 3) {
        $threeYearAverage = ($tax.BookHistory[-3] + $tax.BookHistory[-2] + $tax.BookHistory[-1]) / 3
    }
    $tax.BookHistory.Add($bookIncome)
    $tentativeMinimum = [decimal]0
    if ($pass -ge 2) {
        $tax.Camt = $tax.Camt -or ($threeYearAverage -gt $camtThreshold)
        $lossAllowed = [math]::Min($tax.BookLoss,[math]::Max([decimal]0,$bookIncome) * $eligibleNolShare)
        $tax.BookLoss -= $lossAllowed
        $tax.BookLoss += [math]::Max([decimal]0,-$bookIncome)
        if ($tax.Camt) { $tentativeMinimum = $camtRate * [math]::Max([decimal]0,$bookIncome-$lossAllowed) }
    } elseif ($threeYearAverage -gt $camtThreshold) {
        $tentativeMinimum = $camtRate * [math]::Max([decimal]0,$bookIncome)
    }

    $positiveIncome = [math]::Max([decimal]0,$ordinaryIncome)
    $lossCapacity = $positiveIncome * $eligibleNolShare
    $oldDeduction = [math]::Min($tax.OpeningLoss,$lossCapacity)
    $newDeduction = [math]::Min($tax.ForecastLoss,$lossCapacity-$oldDeduction)
    $tax.OpeningLoss -= $oldDeduction
    $tax.ForecastLoss = $tax.ForecastLoss - $newDeduction + [math]::Max([decimal]0,-$ordinaryIncome)
    $regular = ($positiveIncome-$oldDeduction-$newDeduction) * $federalRate
    $amTax = [math]::Max([decimal]0,$tentativeMinimum-$regular)

    $creditBase = $regular
    if ($pass -ge 3) { $creditBase += $amTax }
    $creditCap = $creditBase - $creditCapFraction * [math]::Max([decimal]0,$creditBase-$creditThreshold)
    $rdUsed = [math]::Min($creditCap,$tax.ResearchCredits)
    $tax.ResearchCredits -= $rdUsed
    $federalCash = [math]::Max($regular-$rdUsed,$tentativeMinimum)
    if ($pass -ge 3) {
        $priorCreditAllowed = [math]::Max([decimal]0,$regular-$rdUsed-$tentativeMinimum)
        $priorCreditUsed = [math]::Min($tax.PriorCamtCredit,$priorCreditAllowed)
        $federalCash = $regular + $amTax - $rdUsed - $priorCreditUsed
        $tax.PriorCamtCredit += $amTax - $priorCreditUsed
    }
    return $federalCash + $stateRate * $positiveIncome
}

function Measure-Case($driver, [decimal]$hurdle, [int]$pass, [bool]$held) {
    $years = foreach ($i in 0..9) {
        $time = [decimal]1
        $stub = [decimal]0
        if ($i -eq 0) { $time = [decimal]11/12; $stub = [decimal]1 }
        $roadMiles = [decimal]$driver.TTrucks[$i] * $driver.TMiles[$i] * $time / 1000000
        $subscriberMiles = [decimal]$driver.DTrucks[$i] * $driver.DMiles[$i] * $time / 1000000
        $sales = $roadMiles * [decimal]$driver.TPrice[$i] + $subscriberMiles * [decimal]$driver.DPrice[$i] + $stub
        $earningsBeforeDep = $sales - $roadMiles * [decimal]$driver.TCost[$i] - $subscriberMiles * [decimal]$driver.DCost[$i] -
            [decimal]$driver.Support[$i] - [decimal]$driver.RD[$i] - [decimal]$driver.SGA[$i] - [decimal]$driver.SBC[$i]
        if ($i -eq 0) { $earningsBeforeDep -= ([decimal]8/3 + 54 + [decimal]12.5 + 18) }
        $workingCapital = $sales * ([decimal]$driver.WcAssetRatio[$i] - [decimal]$driver.WcLiabilityRatio[$i]) +
            [decimal]$driver.WcAssetFloor[$i] - [decimal]$driver.WcLiabilityFloor[$i]
        $amortWeight = [decimal]0
        if ($i -lt 8) { $amortWeight = $sales }
        if ($i -eq 8) { $amortWeight = $sales * 7 / 12 }
        [pscustomobject]@{
            Sales=$sales; EarningsBeforeDep=$earningsBeforeDep; Wc=$workingCapital; W=$amortWeight
            Capex=[decimal]$driver.Capex[$i]; Dep=[decimal]$driver.RecDa[$i]
        }
    }
    $totalWeights = [decimal]0
    foreach ($year in $years) { $totalWeights += $year.W }
    $tax = @{
        OpeningLoss=$openingNol; ForecastLoss=[decimal]0; BookLoss=[decimal]0; ResearchCredits=$openingResearchCredits
        PriorCamtCredit=[decimal]0; Camt=$false; BookHistory=[System.Collections.Generic.List[decimal]]::new()
    }
    $pvOperating = $p1OperatingCash = $lastNormalizedEbit = $p1Revenue = $p2Revenue = [decimal]0
    $discountFactor = [decimal]1
    $previousWc = $openingWc
    $ppe = $openingPpe
    $unamortized = $legacyTech
    $equipmentAndWc = $openingPpe + $openingWc + $legacyTech
    $tenthTax = $ninthTax = [decimal]0
    foreach ($i in 0..9) {
        $row = $years[$i]
        $normalizedEbit = $row.EarningsBeforeDep - $row.Dep
        $dep = $row.Dep
        $capex = $row.Capex
        $wc = $row.Wc
        if ($held -and $i -ge $driver.FadeYear) {
            $anchor = $years[$driver.FadeYear-1]
            $scaling = $row.Sales / $anchor.Sales
            $normalizedEbit = ($anchor.EarningsBeforeDep-$anchor.Dep) * $scaling
            $dep = $anchor.Dep * $scaling
            $capex = $anchor.Capex * $scaling
            $wc = $anchor.Wc * $scaling
        }
        $legacyAmort = $legacyTech * $row.W / $totalWeights
        if ($i -eq 8) { $legacyAmort = $unamortized }
        $cashTax = Measure-FederalAndState $tax $normalizedEbit ($normalizedEbit-$legacyAmort) $pass
        $netIncome = $normalizedEbit - $legacyAmort - $cashTax
        $ownerCash = $normalizedEbit + $dep - $cashTax - $capex - ($wc-$previousWc)
        $previousWc = $wc
        $ppe += $capex - $dep
        $unamortized -= $legacyAmort
        $equipmentAndWc += $netIncome - $ownerCash
        if ([math]::Abs($equipmentAndWc-$ppe-$wc-$unamortized) -gt $tolerance) { throw 'Operating capital roll-forward failed.' }
        $discountFactor /= 1 + $hurdle
        $pvOperating += $ownerCash * $discountFactor
        if ($i -eq 0) { $p1Revenue = $row.Sales; $p1OperatingCash = $ownerCash }
        if ($i -eq 1) { $p2Revenue = $row.Sales }
        if ($i -eq 8) { $ninthTax = $cashTax }
        if ($i -eq 9) { $tenthTax = $cashTax }
        $lastNormalizedEbit = $normalizedEbit
    }

    $terminalReturn = $hurdle
    if ($pass -eq 0 -and $driver.ContainsKey('MoatReturn')) { $terminalReturn = $driver.MoatReturn }
    $g = $driver.Growth
    $terminalEbit = $lastNormalizedEbit * (1+$g)
    $normalizedRate = $federalRate + $stateRate
    $terminalNopat = $terminalEbit * (1-$normalizedRate)
    $netReinvestment = $terminalNopat * $g / $terminalReturn
    $terminalPv = ($terminalNopat-$netReinvestment) / ($hurdle-$g) * $discountFactor
    $attributePv = [decimal]0
    if ($pass -ge 4) {
        $tax.OpeningLoss = [decimal]0
        $profit = $terminalEbit
        $year = $priceDate.Year + 11
        while ($tax.ForecastLoss -gt 0 -or $tax.PriorCamtCredit -gt 0) {
            if ($year -gt 2136) { throw 'Tax attribute ledger did not exhaust within the expected maximum.' }
            if ($year -ge $firstCreditExpiry) { $tax.ResearchCredits = [decimal]0 }
            $discountFactor /= 1 + $hurdle
            $attributePv += ($profit*$normalizedRate - (Measure-FederalAndState $tax $profit $profit $pass)) * $discountFactor
            $profit *= 1+$g
            $year++
        }
    }
    $residual = ($pvOperating+$terminalPv+$attributePv+$openingCash-$minimumCash)/$shares
    [pscustomobject]@{
        P1Sales=$p1Revenue; P2Sales=$p2Revenue; P1Cash=$p1OperatingCash; P9Tax=$ninthTax; P10Tax=$tenthTax
        OperatingPV=$pvOperating; TerminalNopat=$terminalNopat; TerminalReinvestment=$netReinvestment
        TerminalPV=$terminalPv; TaxAttributePV=$attributePv; Unfloored=$residual; Floored=[math]::Max([decimal]0,$residual)
    }
}

function Read-PublishedTable([string]$path) {
    $doc = Get-Content -Raw -Encoding UTF8 -LiteralPath $path
    $matches = [regex]::Matches($doc,'(?m)^\| ([ABCD]) \| ([^|]+) \| (0\.\d+) \| \$([0-9.]+) \|\r?$')
    $rows = [ordered]@{}
    foreach ($match in $matches) {
        $id = $match.Groups[1].Value
        if ($rows.Contains($id)) { throw "Duplicate outcome $id in $path." }
        $rows[$id] = [pscustomobject]@{
            Id=$id; Name=$match.Groups[2].Value; Weight=[decimal]$match.Groups[3].Value; Value=[decimal]$match.Groups[4].Value
        }
    }
    if ($rows.Count -ne 4) { throw "Wrong number of outcomes in $path." }
    return $rows
}

$runDirectory = Split-Path -Parent $PSScriptRoot
$refutePath = Join-Path $runDirectory '05-refute.md'
$refute = Read-PublishedTable $refutePath
$compared = Read-PublishedTable (Join-Path $runDirectory '06-compare.md')
$weigh = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $runDirectory '02-weigh.md')
$distressUnfloored = ($distressGross-$distressSenior)/$shares
foreach ($n in 1..2) { $distressUnfloored /= (1+$discountRate) }
$distressValue = [math]::Max([decimal]0,$distressUnfloored)

$firstAndLast = @{}
$effects = [ordered]@{}
$priorWeightedValue = [decimal]0
foreach ($pass in 0..4) {
    $results = [ordered]@{}
    $weighted = $distressValue * $distressProbability
    foreach ($id in $cases.Keys) {
        $results[$id] = Measure-Case $cases[$id] $discountRate $pass $false
        $weighted += $results[$id].Floored * $cases[$id].Probability
    }
    if ($pass -gt 0) { $effects['R'+$pass] = $weighted - $priorWeightedValue }
    $firstAndLast[$pass] = $results
    $priorWeightedValue = $weighted
    "Pass $pass weighted at calculation precision = $weighted"
}

$refuteText = Get-Content -Raw -Encoding UTF8 -LiteralPath $refutePath
foreach ($finding in $effects.Keys) {
    $line = [regex]::Match($refuteText, ('(?m)^\| '+$finding+' \| .*?([+\u2212-])\$([0-9.]+) \|\r?$'))
    if (-not $line.Success) { throw "Missing effect for $finding in Refute." }
    $publishedEffect = [decimal]$line.Groups[2].Value
    if ($line.Groups[1].Value -ne '+') { $publishedEffect = -$publishedEffect }
    if ([decimal]::Round($effects[$finding],6) -ne $publishedEffect) { throw "Effect mismatch for $finding." }
    "$finding independent effect = $($effects[$finding])"
}

$logRows = [regex]::Matches($refuteText,'(?m)^\| (R[1-4]) \| ([ABC]) \| ([0-9.]+) \u2192 ([0-9.]+) \| \$([0-9.]+) \u2192 \$([0-9.]+)(?: \(unfloored \u2212\$([0-9.]+) \u2192 \u2212\$([0-9.]+)\))? \|\r?$')
if ($logRows.Count -ne 6) { throw 'Expected six Refute change-log rows.' }
foreach ($logRow in $logRows) {
    $pass = [int]$logRow.Groups[1].Value.Substring(1)
    $id = $logRow.Groups[2].Value
    $before = $firstAndLast[$pass-1][$id]
    $after = $firstAndLast[$pass][$id]
    if ([decimal]::Round($before.Floored,2) -ne [decimal]$logRow.Groups[5].Value -or
        [decimal]::Round($after.Floored,2) -ne [decimal]$logRow.Groups[6].Value -or
        [decimal]$logRow.Groups[3].Value -ne [decimal]$logRow.Groups[4].Value -or
        [decimal]$logRow.Groups[4].Value -ne $cases[$id].Probability) { throw "Refute change-log error in R$pass $id." }
    if ($logRow.Groups[7].Success -and (
        [decimal]::Round(-$before.Unfloored,2) -ne [decimal]$logRow.Groups[7].Value -or
        [decimal]::Round(-$after.Unfloored,2) -ne [decimal]$logRow.Groups[8].Value)) { throw "Refute raw change-log error in R$pass $id." }
}

$valueCell = '\$([0-9.]+)(?: \(\u2212\$([0-9.]+)\))?'
$sensitivityPattern = '(?m)^\| ([ABC]) \| ' + ((@($valueCell) * 4) -join ' \| ') + ' \|\r?$'
$publishedSensitivities = [regex]::Matches($refuteText,$sensitivityPattern)
if ($publishedSensitivities.Count -ne 3) { throw 'Expected three Refute sensitivity rows.' }
foreach ($line in $publishedSensitivities) {
    $id = $line.Groups[1].Value
    $driver = $cases[$id]
    $checks = @(
        (Measure-Case $driver ($discountRate-[decimal]0.01) 4 $false)
        (Measure-Case $driver ($discountRate+[decimal]0.01) 4 $false)
        $firstAndLast[4][$id]
        (Measure-Case $driver $discountRate 4 $true)
    )
    for ($i = 0; $i -lt 4; $i++) {
        $group = 2 + 2*$i
        if ([decimal]::Round($checks[$i].Floored,3) -ne [decimal]$line.Groups[$group].Value) {
            throw "Sensitivity value mismatch for $id, column $i."
        }
        if ($line.Groups[$group+1].Success -and
            [decimal]::Round(-$checks[$i].Unfloored,3) -ne [decimal]$line.Groups[$group+1].Value) {
            throw "Unfloored sensitivity mismatch for $id, column $i."
        }
    }
}
"All twelve published sensitivities reproduce, including the unfloored residuals where shown."

$jsonRows = [System.Collections.Generic.List[string]]::new()
$roundedWeighted = $sumWeights = [decimal]0
foreach ($id in $compared.Keys) {
    $row = $compared[$id]
    $refuteRow = $refute[$id]
    if ($row.Name -cne $refuteRow.Name -or $row.Weight -ne $refuteRow.Weight -or $row.Value -ne $refuteRow.Value) {
        throw "Compare outcome $id differs from Refute."
    }
    $weightMatch = [regex]::Match($weigh, ('(?m)^\| '+$id+' \| [^|]+ \| [^|]+ \| \*\*(0\.\d+)\*\* \|'))
    if (-not $weightMatch.Success -or $row.Weight -ne [decimal]$weightMatch.Groups[1].Value) { throw "Weight drift in $id." }
    if ($row.Weight % [decimal]0.05 -ne 0) { throw "Weight $id is off the required step." }
    $recomputed = $distressValue
    if ($cases.Contains($id)) {
        $recomputed = $firstAndLast[4][$id].Floored
        $firstAndLast[4][$id] | Add-Member -NotePropertyName Id -NotePropertyValue $id
        $firstAndLast[4][$id] | ConvertTo-Csv -NoTypeInformation
    }
    if ([decimal]::Round($recomputed,6) -ne $row.Value) { throw "Outcome $id does not reproduce." }
    $printed = [decimal]::Round($recomputed,2)
    $sumWeights += $row.Weight
    $roundedWeighted += $row.Weight * $printed
    $jsonName = ConvertTo-Json -InputObject $row.Name -Compress
    $jsonRows.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f
        $jsonName,$row.Weight.ToString('0.00',$culture),$printed.ToString('0.00',$culture)))
    "| $id | $($row.Name) | $($row.Weight.ToString('0.00',$culture)) | `$$($printed.ToString('0.00',$culture)) |"
}
if ([math]::Abs($sumWeights-1) -gt $tolerance) { throw 'Probability sum outside tolerance.' }
$finalCents = [decimal]::Round($roundedWeighted,2)
if ($finalCents -ne [decimal]::Round($priorWeightedValue,2)) { throw 'Rounded table changes the weighted cent.' }
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $compared.Count) { throw 'JSON row count does not match the outcome table.' }
$position = 0
foreach ($id in $compared.Keys) {
    $record = $parsed[$position]
    $row = $compared[$id]
    if (($record.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $record.name -isnot [string] -or $record.probability -is [string] -or $record.fair_value -is [string] -or
        $record.name -cne $row.Name -or [decimal]$record.probability -ne $row.Weight -or
        [decimal]$record.fair_value -ne [decimal]::Round($row.Value,2)) { throw "JSON record mismatch for $id." }
    $position++
}
"Weighted from printed table = $roundedWeighted; weighted to cents = $finalCents; probability sum = $sumWeights; D raw = $distressUnfloored"
$json
