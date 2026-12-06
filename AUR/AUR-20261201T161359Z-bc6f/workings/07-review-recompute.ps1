$ErrorActionPreference = 'Stop'

# Read assumptions only. This audit does not execute the Refute valuation or
# read its forecast schedules. The independent calculations follow below.
$driverPath = Join-Path $PSScriptRoot '05-refute-rebuild.ps1'
$driverText = Get-Content -LiteralPath $driverPath -Raw
$driverStart = $driverText.IndexOf('# Aurora FY2025 Form 10-K')
$driverEnd = $driverText.IndexOf('function Get-CompoundFactor')
if ($driverStart -lt 0 -or $driverEnd -le $driverStart) { throw 'Refute driver declarations were not found.' }
. ([scriptblock]::Create($driverText.Substring($driverStart, $driverEnd - $driverStart)))

$tolerance = [decimal]0.000000000001
$periods = 10
$monthsOf2027 = [decimal]11 / 12
$r = $treasury + $erp
$startPpe = $septemberPpe + ($q4Capex - $q4PhysicalDa) * ([decimal]2 / 3)
$startWc = $otherAssets - $restrictedCash - $otherOperatingLiabilities
$cashExcess = $septemberCash + $septemberInvestments - $operatingCash - $q4CashUse * ([decimal]2 / 3)
$fixedOperatingAssets = $operatingCash + $restrictedCash + $rou
$septemberInvested = $fixedOperatingAssets + $septemberPpe + $septemberTechnology + $startWc - $operatingLeases
if ($septemberInvested -ne ($reportedBookEquity + $sponsorDerivative + $operatingCash - $septemberCash - $septemberInvestments) -or $fundedDebt -ne 0) {
    throw 'Opening capital or debt assumption failed.'
}

function Assert-Close {
    param([decimal]$Actual, [decimal]$Expected, [string]$Check)
    if ([math]::Abs($Actual - $Expected) -gt $tolerance) { throw "$Check did not reconcile. Actual $Actual, expected $Expected." }
}

$twoYearFactor = [decimal]1
foreach ($year in 1..2) { $twoYearFactor *= [decimal]1.10 }
if ([math]::Round(100 / $twoYearFactor, 6) -ne [decimal]82.644628) { throw 'Known decimal check failed.' }

$history = [decimal[]]::new(13)
for ($i = 0; $i -lt $history.Length; $i++) {
    $history[$i] = [decimal]$filings.FY2025[$i] - [decimal]$filings.YTD2025[$i] + [decimal]$filings.YTD2026[$i]
}
$ttmEbit = $history[0] - $history[1] - $history[2] - $history[3]
$ttmNetIncome = $ttmEbit + $history[11] + $history[12]
Assert-Close $ttmNetIncome $history[4] 'TTM income statement'
Assert-Close $ttmEbit -1005 'TTM EBIT'
Assert-Close $ttmNetIncome -933 'TTM net income'
Assert-Close ($history[10] - $history[6]) -800 'TTM reported CFO less capex'
Assert-Close ($octoberClassA + $octoberClassB) 2020.447857 'Basic share count'
Assert-Close ([math]::Round($octoberClassA + $octoberClassB + $restrictedShareUnits + $options * ($researchShareReference - $optionStrike) / $researchShareReference, 6)) $dilutedShares 'Diluted share convention'

function Get-ReviewedCase {
    param(
        $Driver,
        [decimal]$Discount,
        [switch]$RetainOperatingCost,
        [switch]$ApplyCreditThreshold,
        [switch]$FreezeRatios
    )

    $sales = [decimal[]]::new($periods)
    $directCost = [decimal[]]::new($periods)
    $licenseCost = [decimal[]]::new($periods)
    $licensedAmortizationBase = [decimal]0
    for ($i = 0; $i -lt $periods; $i++) {
        $year = $i + 1
        $commercialYearFraction = [decimal]1
        if ($year -eq 1) { $commercialYearFraction = $monthsOf2027 }
        $freightMiles = [decimal]$Driver.FreightTrucks[$i] * [decimal]$Driver.FreightMiles[$i] * $commercialYearFraction / 1000
        $originalLicenseMiles = [decimal]$Driver.LicenseMilesModel[$i]
        $billableReduction = [decimal]0
        if ($year -ge 3) {
            $phase = [decimal]$year - 2
            if ($phase -gt 6) { $phase = 6 }
            $billableReduction = ([decimal]$Driver.LicenseMilesModel[9] - [decimal]$Driver.LicenseMilesP10) * ($phase / 6)
        }
        $activeTrucks = [decimal]$Driver.LicenseTrucks[$i] * $commercialYearFraction
        $paidMileage = $activeTrucks * ($originalLicenseMiles - $billableReduction) / 1000
        $costMileage = $paidMileage
        if ($RetainOperatingCost) { $costMileage += $activeTrucks * $billableReduction / 1000 }
        $sales[$i] = $freightMiles * [decimal]$Driver.FreightPrice[$i] + $paidMileage * [decimal]$Driver.LicensePrice[$i]
        $licenseCost[$i] = $costMileage * [decimal]$Driver.LicenseCost[$i]
        $directCost[$i] = $freightMiles * [decimal]$Driver.FreightCost[$i] + $licenseCost[$i] + [decimal]$Driver.Network[$i]
        if ($year -eq 1) {
            $sales[$i] += $decemberSales
            $directCost[$i] += ($decemberSales / $decemberFee) * $decemberCost
        }
        if ($year -lt $technologyExpiryYear) { $licensedAmortizationBase += $sales[$i] }
        if ($year -eq $technologyExpiryYear) { $licensedAmortizationBase += $technologyFinalYearWeight * $sales[$i] }
    }

    $ppe = $startPpe
    $intangibles = $septemberTechnology
    $netWorking = $startWc
    $operatingEquity = $fixedOperatingAssets + $ppe + $intangibles + $netWorking - $operatingLeases
    $nol = $openingNol
    $credit = $openingCredits
    $endingEbit = [decimal]0
    $discountFactor = [decimal]1
    $presentValue = [decimal]0
    $flows = [decimal[]]::new($periods)
    $rows = for ($i = 0; $i -lt $periods; $i++) {
        $year = $i + 1
        $capex = [decimal]$Driver.Capex[$i]
        $cashExpenses = $directCost[$i] + [decimal]$Driver.CashResearch[$i] + [decimal]$Driver.CashAdmin[$i]
        $wcAssets = $sales[$i] * ($arDays / 365 + $workingAssetShare) + $workingAssetBase
        $wcLiabilities = $cashExpenses * ($payableDays / 365)
        $stockCompensation = [decimal]$Driver.ResearchSbc[$i] + [decimal]$Driver.AdminSbc[$i]
        $amortization = [decimal]0
        if ($year -lt $technologyExpiryYear) {
            $amortization = $sales[$i] / $licensedAmortizationBase * ($septemberTechnology - [decimal]$Driver.Impairment)
        }
        if ($year -eq $technologyExpiryYear) { $amortization = $intangibles }
        $da = ([decimal]$Driver.PhysicalRate[$i] * ($ppe + $capex / 2)) + $amortization
        $ebit = $sales[$i] - $cashExpenses - $stockCompensation - $da
        if ($FreezeRatios -and $year -gt $Driver.Anchor) {
            $growthFromAnchor = $sales[$i] / $anchorSales
            $ebit = $anchorEbit * $growthFromAnchor
            $capex = $anchorCapex * $growthFromAnchor
            $da = $anchorDa * $growthFromAnchor
            $wcAssets = $anchorWcAssets * $growthFromAnchor
            $wcLiabilities = $anchorWcLiabilities * $growthFromAnchor
        }
        if ($year -eq $Driver.Anchor) {
            $anchorSales = $sales[$i]
            $anchorEbit = $ebit
            $anchorCapex = $capex
            $anchorDa = $da
            $anchorWcAssets = $wcAssets
            $anchorWcLiabilities = $wcLiabilities
        }

        $taxable = $ebit + $amortization
        $tax = [decimal]0
        if ($taxable -lt 0) { $nol -= $taxable }
        if ($taxable -gt 0) {
            $nolClaimed = [math]::Min($nol, $nolLimit * $taxable)
            $federalBeforeCredit = $federal * ($taxable - $nolClaimed)
            $restrictedTax = $federalBeforeCredit * $creditTaxFraction
            if ($ApplyCreditThreshold) {
                $restrictedTax = $creditTaxFraction * [math]::Max([decimal]0, $federalBeforeCredit - $creditThreshold)
            }
            $creditClaimed = [math]::Min($credit, $federalBeforeCredit - $restrictedTax)
            $tax = $federalBeforeCredit - $creditClaimed + $stateNetOfFederal * $taxable
            $nol -= $nolClaimed
            $credit -= $creditClaimed
        }
        $nextNetWorking = $wcAssets - $wcLiabilities
        $flow = $ebit - $tax - ($capex - $da + $nextNetWorking - $netWorking)
        $flows[$i] = $flow
        $discountFactor *= 1 + $Discount
        $presentValue += $flow / $discountFactor
        $endingEbit = $ebit

        $impairment = [decimal]0
        if ($year -eq 2) { $impairment = [decimal]$Driver.Impairment }
        $ppe += $capex - ($da - $amortization)
        $intangibles -= $amortization + $impairment
        $netWorking = $nextNetWorking
        $operatingEquity += $ebit - $tax - $impairment - $flow
        Assert-Close ($fixedOperatingAssets + $ppe + $intangibles + $wcAssets - $wcLiabilities - $operatingLeases) $operatingEquity "Period $year operating balance sheet"
        [pscustomobject]@{ Period = $year; Sales = $sales[$i]; Tax = $tax; OwnerFlow = $flow }
    }
    $g = [decimal]$Driver.G
    $returnOnNewCapital = $Discount
    if ($null -ne $Driver.R) { $returnOnNewCapital = [decimal]$Driver.R }
    $afterTax11 = $endingEbit * (1 + $g) * (1 - $federal - $stateNetOfFederal)
    $reinvest11 = $afterTax11 * $g / $returnOnNewCapital
    $terminal = ($afterTax11 - $reinvest11) / ($Discount - $g)
    $pvTerminal = $terminal / $discountFactor

    $reversePv = $terminal
    for ($i = $periods - 1; $i -ge 0; $i--) { $reversePv = ($reversePv + $flows[$i]) / (1 + $Discount) }
    Assert-Close ($presentValue + $pvTerminal) $reversePv 'Terminal and explicit flow timing'
    $value = ($reversePv + $cashExcess) / $dilutedShares
    [pscustomobject]@{
        Weight = [decimal]$Driver.Weight; Rows = $rows; FinalLicenseCost = $licenseCost[-1]
        PresentValue = $presentValue; PvTerminal = $pvTerminal; Nopat11 = $afterTax11; Reinvestment11 = $reinvest11
        Raw = $value; Floored = [math]::Max([decimal]0, $value)
    }
}

$names = [ordered]@{ A = 'Validation Leader'; B = 'Competitive DaaS'; C = 'Dedicated Freight'; D = 'Forced Restructuring' }
$preRefute = [decimal]0
$afterR1 = [decimal]0
$afterR2 = [decimal]0
$review = [ordered]@{}
foreach ($id in $cases.Keys) {
    $driver = $cases[$id]
    $before = Get-ReviewedCase $driver $r
    $r1 = Get-ReviewedCase $driver $r -RetainOperatingCost
    $r2 = Get-ReviewedCase $driver $r -RetainOperatingCost -ApplyCreditThreshold
    $lower = Get-ReviewedCase $driver ($r - $treasuryShock) -RetainOperatingCost -ApplyCreditThreshold
    $higher = Get-ReviewedCase $driver ($r + $treasuryShock) -RetainOperatingCost -ApplyCreditThreshold
    $held = Get-ReviewedCase $driver $r -RetainOperatingCost -ApplyCreditThreshold -FreezeRatios
    Assert-Close $before.Raw $caseAnchors[$id] "$id before Refute"
    $preRefute += $before.Weight * $before.Floored
    $afterR1 += $r1.Weight * $r1.Floored
    $afterR2 += $r2.Weight * $r2.Floored
    $review[$id] = [pscustomobject]@{
        Id = $id; Name = $names[$id]; Probability = $r2.Weight; Raw = $r2.Raw; Floored = $r2.Floored
        Before = $before.Raw; AfterR1 = $r1.Raw; AfterR2 = $r2.Raw
        LicenseCostChangeP10 = $r1.FinalLicenseCost - $before.FinalLicenseCost
        Revenue5 = $r2.Rows[4].Sales; Revenue10 = $r2.Rows[9].Sales
        PresentValue = $r2.PresentValue; PvTerminal = $r2.PvTerminal; Nopat11 = $r2.Nopat11; Reinvestment11 = $r2.Reinvestment11
        SensitivitiesRaw = @($lower.Raw, $higher.Raw, $r2.Raw, $held.Raw)
    }
}
$residual = [decimal]0
foreach ($proceeds in $distressCashAndProceeds) { $residual += [decimal]$proceeds }
foreach ($claim in $distressClaims) { $residual -= [decimal]$claim }
$distressFactor = [decimal]1
foreach ($i in 1..$distressYear) { $distressFactor *= 1 + $r }
$dRaw = $residual / $distressFactor / $dilutedShares
$dFloor = [math]::Max([decimal]0, $dRaw)
if ($dFloor -ne 0) { throw 'Add the distressed recovery to the stage reconciliation.' }
$review.D = [pscustomobject]@{ Id = 'D'; Name = $names.D; Probability = $distressWeight; Raw = $dRaw; Floored = $dFloor }
Assert-Close ($afterR1 - $preRefute) ([decimal]'-0.0825236134518978550552909670') 'Refute finding R1'
Assert-Close ($afterR2 - $afterR1) ([decimal]'0.0000001699066702320545403422') 'Refute finding R2'
Assert-Close $afterR2 ([decimal]'1.2068885691696239272517083710') 'Compare weighted value before presentation rounding'
Assert-Close $review.A.LicenseCostChangeP10 168.02 'A mileage-cost correction'
Assert-Close $review.B.LicenseCostChangeP10 91.632 'B mileage-cost correction'
$bWeighGaps = @(
    $review.B.Revenue5 / [decimal]$cases.B.SizeWeigh[0] - 1
    $review.B.Revenue10 / [decimal]$cases.B.SizeWeigh[1] - 1
)
$steerMidMileage = $steer2035Miles * $steerMidAdoption
$bGrossMileage = [decimal]$cases.B.LicenseTrucks[9] * $refuteBGrossMilesPerTruck10 / 1000000
Assert-Close $steerMidMileage 18.08 'Steer middle adoption mileage'
Assert-Close $bGrossMileage 5.175 'B date-aligned operating mileage reference'

# Check the outcome tables and change logs as printed, independently of the
# valuation. The previous stages showed six decimal places for per-share values.
$docs = Join-Path $PSScriptRoot '..'
$refuteDoc = Get-Content -LiteralPath (Join-Path $docs '05-refute.md') -Raw -Encoding UTF8
$compareDoc = Get-Content -LiteralPath (Join-Path $docs '06-compare.md') -Raw -Encoding UTF8
$reinforceDoc = Get-Content -LiteralPath (Join-Path $docs '04-reinforce.md') -Raw -Encoding UTF8
$rowPattern = '(?m)^\| (?<ID>[A-D]) \| (?<Name>[^|]+?) \| (?<Odds>\d+)% \| \$(?<Value>\d+\.\d+) \|\r?$'
$found = @([regex]::Matches($refuteDoc,$rowPattern))
$comparison = @([regex]::Matches($compareDoc,$rowPattern))
if ($found.Count -ne 4 -or $comparison.Count -ne 4) { throw 'Expected four final rows in both stage documents.' }
for ($i = 0; $i -lt $found.Count; $i++) {
    $id = $found[$i].Groups['ID'].Value
    if ($found[$i].Value.Trim() -cne $comparison[$i].Value.Trim()) { throw 'Compare altered the Refute outcome table.' }
    if ($found[$i].Groups['Name'].Value -cne $review[$id].Name) { throw "Outcome name mismatch for $id." }
    Assert-Close ([decimal]$found[$i].Groups['Odds'].Value / 100) $review[$id].Probability "$id published probability"
    Assert-Close ([decimal]$found[$i].Groups['Value'].Value) ([math]::Round($review[$id].Floored, 6)) "$id published per-share value"
}
$expectedChanges = @('R1|A','R1|B','R2|A','R2|B','R2|C')
$arrow = [char]0x2192
$minus = [char]0x2212
$observedChanges = foreach ($line in [regex]::Matches($refuteDoc,'(?m)^\| (R[12]) \| ([A-C]) \| (\d+%) \u2192 (\d+%) \| (.+) \|\r?$')) {
    $finding = $line.Groups[1].Value
    $id = $line.Groups[2].Value
    $entry = $review[$id]
    $probability = '{0:P0}' -f $entry.Probability
    if (($line.Groups[3].Value -ne $probability) -or ($line.Groups[4].Value -ne $probability)) { throw "$finding $id probability log mismatch." }
    $old = $entry.Before
    $new = $entry.AfterR1
    if ($finding -eq 'R2') {
        $old = $entry.AfterR1
        $new = $entry.AfterR2
    }
    $logged = $line.Groups[5].Value
    $flooredPair = '${0:F2} {2} ${1:F2}' -f [math]::Max([decimal]0,$old),[math]::Max([decimal]0,$new),$arrow
    if (-not $logged.StartsWith($flooredPair)) { throw "$finding $id floored values do not match the log." }
    if ($old -lt 0 -and $new -lt 0) {
        $rawPair = '{2}${0:F2} {3} {2}${1:F2}' -f ([math]::Abs($old)),([math]::Abs($new)),$minus,$arrow
        if (-not $logged.Contains($rawPair)) { throw "$finding $id unfloored values do not match the log." }
    }
    "$finding|$id"
}
if (($expectedChanges -join ',') -ne ($observedChanges -join ',') -or -not $compareDoc.Contains('| None adopted |')) {
    throw 'Applied findings and stage change logs do not reconcile.'
}
foreach ($id in @('A','B')) {
    if ($reinforceDoc -notmatch "(?m)^\| N4 \| $id \| ") { throw "Missing Reinforce change for $id." }
}

$formattedRows = foreach ($entry in $review.Values) {
    [pscustomobject]@{ name = $entry.Name; probability = $entry.Probability; fair_value = [math]::Round($entry.Floored, 2) }
}
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$jsonItems = foreach ($row in $formattedRows) {
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f ($row.name | ConvertTo-Json -Compress),
        $row.probability.ToString('F2',$culture), $row.fair_value.ToString('F2',$culture)
}
$jsonOutput = '[' + "`n" + ($jsonItems -join ",`n") + "`n]"
$decoded = ConvertFrom-Json -InputObject $jsonOutput
if ($decoded.Count -ne $formattedRows.Count) { throw 'JSON array count is wrong.' }
$printedWeighted = [decimal]0
$probabilities = [decimal]0
for ($i = 0; $i -lt $decoded.Count; $i++) {
    $object = $decoded[$i]
    $line = $jsonItems[$i]
    $numberTokens = [regex]::Match($line, '"probability": (\d+\.\d{2}), "fair_value": (\d+\.\d{2})')
    if ((($object.PSObject.Properties.Name) -join ',') -cne 'name,probability,fair_value' -or
        $object.name -cne $formattedRows[$i].name -or
        -not $numberTokens.Success -or
        $object.probability -is [string] -or $object.fair_value -is [string]) { throw 'JSON schema or number formatting is wrong.' }
    $p = [decimal]::Parse($numberTokens.Groups[1].Value,$culture)
    $v = [decimal]::Parse($numberTokens.Groups[2].Value,$culture)
    if (($p % [decimal]0.05) -ne 0) { throw 'Probability is off the Weigh grid.' }
    Assert-Close $p $formattedRows[$i].probability "$($object.name) JSON probability"
    Assert-Close $v $formattedRows[$i].fair_value "$($object.name) JSON value"
    $probabilities += $p
    $printedWeighted += $p * $v
}
if ([math]::Abs($probabilities - 1) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one.' }
Assert-Close ([math]::Round($printedWeighted,2)) ([math]::Round($afterR2,2)) 'Cent-rounded weighted value'

$review.Values
[pscustomobject]@{
    ReinforceWeighted = $preRefute; R1Effect = $afterR1 - $preRefute; R2Effect = $afterR2 - $afterR1
    RefuteWeighted = $afterR2; PrintedWeighted = $printedWeighted; FairValueToCent = [math]::Round($printedWeighted,2)
    Probabilities = $probabilities; DebtShare = $fundedDebt / $septemberInvested; Rate = $r; DistressResidual = $residual
    BRevenueGapsVsWeigh = $bWeighGaps; SteerMiddleMiles = $steerMidMileage
}
$jsonOutput
