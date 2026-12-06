$ErrorActionPreference = 'Stop'

# USD millions, except per share, share units in millions, and rates.
# Sources are the August 2026 and November 2025 Forms 10-Q and FY2025 10-K.
# Balance-sheet order: inventory, receivables, prepaids, payables, accruals,
# gift cards and deposits, deferred revenue. Liabilities are negative.
$aug25Stock = @(81.758,13.526,10.026,-16.659,-19.110,-14.343,-3.964)
$nov25Stock = @(83.275,15.566,11.568,-17.442,-19.853,-14.163,-4.792)
$jan26Stock = @(82.203,21.459,9.603,-15.318,-26.104,-15.289,-5.264)
$aug26Stock = @(81.130,16.383,11.378,-16.017,-14.731,-13.789,-3.925)
# Cash-flow changes in inventories, receivables, prepaids, trade accruals,
# gift cards/deposits and deferred revenue, respectively.
$half25Flows = @(-11.240,2.928,2.950,3.657,-1.513,-0.083)
$nineMonth25Flows = @(-12.882,0.817,0.903,4.014,-1.680,0.705)
$full25Flows = @(-11.317,-5.433,3.340,8.021,-0.586,1.147)
$aug26UsableCash = [decimal]14.004-[decimal]0.403
$augPpe = [decimal]79.058
$augNetOther = [decimal]7.180+[decimal]5.208-[decimal]1.131
$augRou = [decimal]119.760
$augLeases = [decimal]28.138+[decimal]97.373
$minCash = [decimal]12
$shareCount = [decimal]12.319335+([decimal]12.431533-[decimal]12.420379)
$discountRate = [decimal]0.0493+[decimal]0.0441
$taxRate = [decimal]0.24

# Model's August guidance and FY2026/27 cutoff assumptions.
$cutoff = [datetime]'2026-11-30'
$quarterStart = [datetime]'2026-10-31'
$fy26End = [datetime]'2027-01-30'
$fy27End = [datetime]'2028-01-29'
$preCutoffH2Start = [datetime]'2026-08-01'
$budgetedFy26Sales = @(469.250,38.750,4.500)
$reportedHalfSales = @(220.010,19.034,1.517)
$estimatedQ3Sales = @(108.400,8.500,1.100)
$reportedHalfPretax = [decimal]35.511
$guidancePretaxMidpoint = ([decimal]60+[decimal]68)/2
$estimatedQ3Ebit = [decimal]8.500
$fy26Depreciation = [decimal]17
$fy26Capex = [decimal]25
$reportedHalfDa = [decimal]8.114
$reportedHalfCapex = [decimal]15.421
$estimatedQ3Da = [decimal]4.150
$estimatedQ3Capex = [decimal]4.500
$novemberHolidayShare = [decimal]0.30
$interestH2 = [decimal]0.289
$sbcShareOfSales = [decimal]0.0055
$reportedAndEstimatedBuyback = [decimal]4.200
$committedDividends = 2*[decimal]0.23*[decimal]12.319335
$separationCash = [decimal]0.501500+[decimal]0.03172392

# Outcome E, amounts and recoveries in Model and Refute.
$distressGrossProceeds = [decimal]3 + 55*[decimal]0.45 + 12*[decimal]0.65 + 55*[decimal]0.22 + 12
$distressSecuredLoan = 36*[decimal]0.60 + 2*[decimal]0.90 - [decimal]0.5 - 4 - [decimal]1.9
$distressOtherClaims = [decimal]11+18+22
$distressYear = 3
$distressName = 'Financial Restructuring'
$distressProbability = [decimal]0.02
$expectedFindingEffects = @{}
$culture = [cultureinfo]::InvariantCulture
$allIds = @('A','B','C','D','E')

function Sum-ReviewDecimals($Items) {
    $total = [decimal]0
    foreach ($item in $Items) { $total += [decimal]$item }
    return $total
}

function Get-ReviewDiscountFactor([decimal]$Rate,[int]$Years) {
    $factor = [decimal]1
    for ($year=0; $year -lt $Years; $year++) { $factor *= 1+$Rate }
    return $factor
}

function Round-ReviewCents([decimal]$Value) {
    return [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero)
}

if ([decimal]121/(Get-ReviewDiscountFactor 0.10 2) -ne 100 -or (Round-ReviewCents 1.005) -ne 1.01) {
    throw 'Known discount or financial rounding check failed.'
}

$driverText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$driverBlock = [regex]::Match($driverText,'(?s)\$cases\s*=\s*\[ordered\](@\{.+?\r?\n\})(?=\r?\n\r?\n# Trade working)')
if (!$driverBlock.Success) { throw 'Scenario driver block missing.' }
$tokens = $null
$errors = $null
$driverAst = [System.Management.Automation.Language.Parser]::ParseInput(
    $driverBlock.Groups[1].Value.Replace('[decimal]','').Replace('$null','0'),[ref]$tokens,[ref]$errors)
if ($errors.Count -gt 0 -or $driverAst.EndBlock.Statements.Count -ne 1) { throw 'Scenario drivers are not valid literals.' }
$drivers = $driverAst.EndBlock.Statements[0].PipelineElements[0].Expression.SafeGetValue()
$drivers['E'] = @{Name=$distressName; Probability=$distressProbability}

$historicalAugWc = Sum-ReviewDecimals $aug25Stock
$historicalNovWc = Sum-ReviewDecimals $nov25Stock
$historicalJanWc = Sum-ReviewDecimals $jan26Stock
$cashInvestment = (Sum-ReviewDecimals $half25Flows) - (Sum-ReviewDecimals $nineMonth25Flows) +
    $novemberHolidayShare*((Sum-ReviewDecimals $nineMonth25Flows)-(Sum-ReviewDecimals $full25Flows))
$bookInvestment = $historicalNovWc-$historicalAugWc+$novemberHolidayShare*($historicalJanWc-$historicalNovWc)
$oldOpeningWc = (Sum-ReviewDecimals $aug26Stock)+$cashInvestment
$reviewOpeningWc = (Sum-ReviewDecimals $aug26Stock)+$bookInvestment

$fy26Sales = Sum-ReviewDecimals $budgetedFy26Sales
$q4SalesBySegment = @(for ($segment=0; $segment -lt 3; $segment++) {
    [decimal]$budgetedFy26Sales[$segment]-[decimal]$reportedHalfSales[$segment]-[decimal]$estimatedQ3Sales[$segment]
})
$q4Sales = Sum-ReviewDecimals $q4SalesBySegment
$q4Ebit = $guidancePretaxMidpoint-$reportedHalfPretax-$interestH2+$separationCash-$estimatedQ3Ebit
$q4Da = $fy26Depreciation-$reportedHalfDa-$estimatedQ3Da
$q4Capex = $fy26Capex-$reportedHalfCapex-$estimatedQ3Capex
$q4Days = [decimal]($fy26End-$quarterStart).Days
$beforeCutoff = [decimal]($cutoff-$quarterStart).Days/$q4Days
$remainingQuarterDays = [decimal]($fy26End-$cutoff).Days
$afterCutoff = $remainingQuarterDays/$q4Days
$nextFiscalFraction = [decimal]($cutoff.AddYears(1)-$fy26End).Days/[decimal]($fy27End-$fy26End).Days
$holidayTailShare = 1-$novemberHolidayShare
$stubSales = (Sum-ReviewDecimals $estimatedQ3Sales)+$novemberHolidayShare*$q4Sales
$stubDa = $estimatedQ3Da+$beforeCutoff*$q4Da
$stubCapex = $estimatedQ3Capex+$beforeCutoff*$q4Capex
$oldOpeningCash = $aug26UsableCash+($estimatedQ3Ebit+$novemberHolidayShare*$q4Ebit)*(1-$taxRate)+
    $stubDa-$stubCapex-$cashInvestment-$reportedAndEstimatedBuyback-$committedDividends-$separationCash
$sbcR1 = $stubSales*$sbcShareOfSales
$interestR1 = $interestH2*[decimal]($cutoff-$preCutoffH2Start).Days/[decimal]($fy26End-$preCutoffH2Start).Days*(1-$taxRate)
$reviewOpeningCash = $oldOpeningCash+$sbcR1+$interestR1

function Split-ReviewChannels($Segments) {
    return @(
        ([decimal]$Segments[0]*[decimal]0.90),([decimal]$Segments[0]*[decimal]0.10),
        ([decimal]$Segments[1]*[decimal]0.75),([decimal]$Segments[1]*[decimal]0.25),[decimal]$Segments[2]
    )
}

function Get-ReviewChannelMultipliers($Case,[int]$Index) {
    $ticket = 1+[decimal]$Case.Ticket[$Index]/100
    return @(
        ((1+[decimal]$Case.Stores[$Index]/100)*(1+[decimal]$Case.Traffic[$Index]/100)*$ticket),
        ((1+[decimal]$Case.Online[$Index]/100)*$ticket),
        ((1+[decimal]$Case.PartnerSites[$Index]/100)*(1+[decimal]$Case.PartnerPer[$Index]/100)),
        (1+[decimal]$Case.Packaged[$Index]/100),
        ((1+[decimal]$Case.FranchiseSites[$Index]/100)*(1+[decimal]$Case.FranchisePer/100))
    )
}

function Get-ReviewEbit($Channels,$Case,[int]$Index) {
    $retailContribution = ($Channels[0]+$Channels[1])*([decimal]$Case.RetailGp[$Index]-[decimal]$Case.RetailDirect[$Index])
    $partnerContribution = $Channels[2]*([decimal]$Case.PartnerGp-[decimal]$Case.PartnerDirect)
    $packagedContribution = $Channels[3]*([decimal]$Case.PackGp-[decimal]$Case.PackDirect)
    $franchiseContribution = $Channels[4]*([decimal]$Case.FranchiseGp-[decimal]$Case.FranchiseDirect)
    return ($retailContribution+$partnerContribution+$packagedContribution+$franchiseContribution-
        (Sum-ReviewDecimals $Channels)*[decimal]$Case.OH[$Index])/100
}

function Get-ReviewEquity($Case,[decimal]$Rate,[bool]$FreezeRatios=$false) {
    $fy26Channels = Split-ReviewChannels $budgetedFy26Sales
    $holidayChannels = Split-ReviewChannels $q4SalesBySegment
    $initialMultiplier = Get-ReviewChannelMultipliers $Case 0
    $fy27Stub = @(for ($ch=0; $ch -lt 5; $ch++) {
        ($fy26Channels[$ch]-$holidayTailShare*$holidayChannels[$ch])*$initialMultiplier[$ch]
    })
    $annualizedFy27 = Sum-ReviewDecimals @(for ($ch=0; $ch -lt 5; $ch++) {
        $fy26Channels[$ch]*$initialMultiplier[$ch]
    })
    $channels = @(for ($ch=0; $ch -lt 5; $ch++) { $fy27Stub[$ch]+$holidayTailShare*$holidayChannels[$ch] })
    $priorWorking = $minCash+$reviewOpeningWc
    $ppe = $augPpe+$stubCapex-$stubDa
    $otherAssets = $augNetOther
    $leaseNet = $augRou-$augLeases
    $rolledEquity = $priorWorking+$ppe+$otherAssets+$leaseNet
    $pvYears = [decimal]0
    $factor = [decimal]1
    $maxBalanceError = [decimal]0
    for ($index=0; $index -lt 10; $index++) {
        if ($index -gt 0) {
            $multipliers = Get-ReviewChannelMultipliers $Case $index
            for ($ch=0; $ch -lt 5; $ch++) { $channels[$ch] *= $multipliers[$ch] }
        }
        $sales = Sum-ReviewDecimals $channels
        $ebit = Get-ReviewEbit $channels $Case $index
        $da = $sales*[decimal]$Case.DA[$index]/100
        $capex = $sales*[decimal]$Case.Capex[$index]/100
        if ($index -eq 0) {
            $ebit = (Get-ReviewEbit $fy27Stub $Case 0)+$holidayTailShare*$q4Ebit
            $da = $afterCutoff*$q4Da+$nextFiscalFraction*$annualizedFy27*[decimal]$Case.DA[0]/100
            $capex = $afterCutoff*$q4Capex+$nextFiscalFraction*$annualizedFy27*[decimal]$Case.Capex[0]/100
        }
        $receivable = ($channels[0]+$channels[1])*[decimal]0.014 + $channels[2]*[decimal]0.19 +
            $channels[3]*[decimal]$Case.ArPack/100 + $channels[4]*[decimal]0.16
        $nonCashWc = $sales*([decimal]$Case.Stock[$index]/100-[decimal]0.091)+$receivable
        if ($index -eq 4) { $yearFiveRatios = @(($ebit/$sales),($da/$sales),($capex/$sales),($nonCashWc/$sales)) }
        if ($index -gt 4 -and $FreezeRatios) {
            $ebit = $sales*$yearFiveRatios[0]
            $da = $sales*$yearFiveRatios[1]
            $capex = $sales*$yearFiveRatios[2]
            $nonCashWc = $sales*$yearFiveRatios[3]
        }
        $working = $minCash*$sales/$fy26Sales+$nonCashWc
        $otherInvestment = $sales*[decimal]$Case.Other/100
        $net = $ebit-[Math]::Max([decimal]0,$taxRate*$ebit)
        $owner = $net+$da-$capex-($working-$priorWorking)-$otherInvestment
        $factor *= 1+$Rate
        $pvYears += $owner/$factor
        $ppe += $capex-$da
        $otherAssets += $otherInvestment
        $rolledEquity += $net-$owner
        $netAssets = $working+$ppe+$otherAssets+$leaseNet
        $maxBalanceError = [Math]::Max($maxBalanceError,[Math]::Abs($netAssets-$rolledEquity))
        $priorWorking = $working
        if ($index -eq 0) { $first = @($sales,$ebit,$owner) }
    }
    $growth = [decimal]$Case.G
    $returnOnCapital = $Rate
    if ($Case.MoatReturn -gt 0) { $returnOnCapital = [decimal]$Case.MoatReturn }
    $nextNopat = $ebit*(1+$growth)*(1-$taxRate)
    $terminalInvestment = $nextNopat*$growth/$returnOnCapital
    $terminal = ($nextNopat-$terminalInvestment)/($Rate-$growth)
    $pvTerminal = $terminal/$factor
    return @{
        First=$first; PvYears=$pvYears; Terminal=$terminal; PvTerminal=$pvTerminal; Investment=$terminalInvestment
        Raw=($pvYears+$pvTerminal+$reviewOpeningCash-$minCash)/$shareCount; BalanceError=$maxBalanceError
    }
}

function Get-ReviewTable($Report,[string]$Heading,[string]$KeyPattern) {
    $escapedHeading = [regex]::Escape($Heading)
    $section = [regex]::Match($Report,"(?ms)^## $escapedHeading\s*\r?\n(.*?)(?=^## |\z)")
    if (!$section.Success) { throw "Missing section $Heading." }
    foreach ($line in ($section.Groups[1].Value -split '\r?\n')) {
        if ($line -match "^\|\s*$KeyPattern\s*\|") { ,@($line.Trim().Trim('|').Split('|').Trim()) }
    }
}

function Parse-ReviewNumber([string]$Text) {
    return [decimal]::Parse($Text.Replace('$','').Replace([string][char]0x2212,'-'),$culture)
}

$parent = Split-Path $PSScriptRoot
$weigh = Get-Content -LiteralPath (Join-Path $parent '02-weigh.md') -Raw -Encoding UTF8
$model = Get-Content -LiteralPath (Join-Path $parent '03-model.md') -Raw -Encoding UTF8
$refute = Get-Content -LiteralPath (Join-Path $parent '04-refute.md') -Raw -Encoding UTF8
$compare = Get-Content -LiteralPath (Join-Path $parent '05-compare.md') -Raw -Encoding UTF8
$caseValues = @{}
foreach ($id in $allIds[0..3]) {
    $result = Get-ReviewEquity $drivers[$id] $discountRate
    if ($result.BalanceError -gt [decimal]0.00000000000001) { throw "Balance sheet failed for $id." }
    $caseValues[$id] = @{
        Before=$result.Raw-($reviewOpeningCash-$oldOpeningCash)/$shareCount+
            ($oldOpeningWc-$reviewOpeningWc)/(1+$discountRate)/$shareCount
        R1=$result.Raw+($oldOpeningWc-$reviewOpeningWc)/(1+$discountRate)/$shareCount
        Final=$result.Raw; Result=$result
    }
    $result.Sens = @(
        (Get-ReviewEquity $drivers[$id] ($discountRate-[decimal]0.01)).Raw,
        (Get-ReviewEquity $drivers[$id] ($discountRate+[decimal]0.01)).Raw,
        $result.Raw,
        (Get-ReviewEquity $drivers[$id] $discountRate $true).Raw
    )
}
$rawDistress = ($distressGrossProceeds-$distressSecuredLoan-$distressOtherClaims)/
    (Get-ReviewDiscountFactor $discountRate $distressYear)/$shareCount
$distressFloor = [Math]::Max([decimal]0,$rawDistress)
$caseValues.E = @{Before=$distressFloor; R1=$distressFloor; Final=$distressFloor}

$probabilityTotal = [decimal]0
$printedWeighted = [decimal]0
$fullWeighted = [decimal]0
$fullOriginal = [decimal]0
$fullR1 = [decimal]0
$jsonLines = @()
'Opening WC Aug 2025 / Nov 2025 / Jan 2026 / cash change / book change / opening old / revised'
@($historicalAugWc,$historicalNovWc,$historicalJanWc,$cashInvestment,$bookInvestment,$oldOpeningWc,$reviewOpeningWc) -join ' | '
'Cutoff P1 days FY26 Q4 / FY27; stub sales / SBC / interest / cash old / revised'
@($remainingQuarterDays,($cutoff.AddYears(1)-$fy26End).Days,$stubSales,$sbcR1,$interestR1,$oldOpeningCash,$reviewOpeningCash) -join ' | '
'ID | Model | R1 | R2 | P1 revenue | P1 EBIT | P1 owner cash | PV explicit | P11 reinvestment | Terminal | PV Terminal'
foreach ($id in $allIds) {
    $outcome = $caseValues[$id]
    $name = [string]$drivers[$id].Name
    $p = [decimal]$drivers[$id].Probability
    $step = [decimal]0.05
    if ($p -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($p -lt 0 -or $p -gt 1 -or $p % $step -ne 0 -or !$name) { throw "Outcome $id has an invalid name or probability." }
    $weighRows = @(Get-ReviewTable $weigh 'Outcomes' $id)
    if ($weighRows.Count -ne 1 -or $weighRows[0][1] -cne $name -or (Parse-ReviewNumber ($weighRows[0][3].Trim('*'))) -ne $p) {
        throw "Weigh outcome $id did not reconcile."
    }
    $rounded = Round-ReviewCents $outcome.Final
    $probabilityTotal += $p
    $fullWeighted += $p*$outcome.Final
    $fullOriginal += $p*$outcome.Before
    $fullR1 += $p*$outcome.R1
    $printedWeighted += $p*$rounded
    $jsonName = ConvertTo-Json -InputObject $name -Compress
    $jsonProbability = $p.ToString('F2',$culture)
    $jsonFairValue = $rounded.ToString('F2',$culture)
    $jsonLines += '  {"name": '+$jsonName+', "probability": '+$jsonProbability+', "fair_value": '+$jsonFairValue+'}'
    $before = Round-ReviewCents $outcome.Before
    $checks = @(@{Report=$model; Value=$before},@{Report=$refute; Value=$rounded},@{Report=$compare; Value=$rounded})
    foreach ($check in $checks) {
        $rows = @(Get-ReviewTable $check.Report 'Outcome table' $id)
        if ($rows.Count -ne 1 -or $rows[0][1] -cne $name -or (Parse-ReviewNumber $rows[0][2]) -ne $p -or
            (Parse-ReviewNumber $rows[0][3]) -ne $check.Value) { throw "Published outcome $id did not reconcile." }
    }
    if ($id -ne 'E') {
        $result = $outcome.Result
        $refuteSensitivity = @(Get-ReviewTable $refute 'Sensitivities' $id)
        for ($s=0; $s -lt 4; $s++) {
            if ($refuteSensitivity.Count -ne 1 -or (Parse-ReviewNumber $refuteSensitivity[0][$s+1]) -ne (Round-ReviewCents $result.Sens[$s])) {
                throw "Sensitivity $s did not reconcile for $id."
            }
        }
        @($id,$outcome.Before,$outcome.R1,$outcome.Final)+$result.First+
            @($result.PvYears,$result.Investment,$result.Terminal,$result.PvTerminal) -join ' | '
    } else { @($id,$outcome.Before,$outcome.R1,$outcome.Final,$rawDistress) -join ' | ' }
}
$expectedFindingEffects.R1 = $fullR1-$fullOriginal
$expectedFindingEffects.R2 = $fullWeighted-$fullR1
$changeRows = @(Get-ReviewTable $refute 'Change log' 'R[12]')
if ($changeRows.Count -ne 8 -or @(Get-ReviewTable $compare 'Change log' 'C\d+').Count -ne 0) {
    throw 'Prior change log coverage differs from the two applied findings.'
}
foreach ($finding in @('R1','R2')) {
    $findingRows = @(Get-ReviewTable $refute 'Findings' $finding)
    if ($findingRows.Count -ne 1 -or $findingRows[0][-2] -notlike '*applied*' -or
        (Parse-ReviewNumber $findingRows[0][-1]) -ne [decimal]::Round($expectedFindingEffects[$finding],5)) {
        throw "Applied finding $finding has a different reported effect."
    }
    foreach ($id in $allIds[0..3]) {
        $matching = @($changeRows | Where-Object { $_[0] -eq $finding -and $_[1] -eq $id })
        if ($matching.Count -ne 1) { throw "Missing or duplicate $finding change for $id." }
        $actualProbabilities = @([regex]::Matches($matching[0][2],'\d+\.\d{2}') | ForEach-Object { Parse-ReviewNumber $_.Value })
        $actualValues = @([regex]::Matches($matching[0][3],'\d+\.\d{2}') | ForEach-Object { Parse-ReviewNumber $_.Value })
        $outcome = $caseValues[$id]
        $priorValue = $outcome.Before
        $nextValue = $outcome.R1
        if ($finding -eq 'R2') { $priorValue = $outcome.R1; $nextValue = $outcome.Final }
        if ($actualProbabilities.Count -ne 2 -or $actualValues.Count -ne 2 -or
            $actualProbabilities[0] -ne [decimal]$drivers[$id].Probability -or $actualProbabilities[1] -ne $actualProbabilities[0] -or
            $actualValues[0] -ne (Round-ReviewCents $priorValue) -or $actualValues[1] -ne (Round-ReviewCents $nextValue)) {
            throw "Change log amounts failed for $finding and $id."
        }
    }
}
$compareFindings = @(Get-ReviewTable $compare 'Findings' 'C\d+')
if ($compareFindings.Count -eq 0 -or @($compareFindings | Where-Object { $_[-2] -ne 'Rejected' }).Count -gt 0) {
    throw 'Compare findings have an unexpected disposition.'
}
if ([Math]::Abs($probabilityTotal-1) -gt [decimal]0.000000001 -or
    (Round-ReviewCents $printedWeighted) -ne (Round-ReviewCents $fullWeighted)) {
    throw 'Probability total or rounded weighted value did not reconcile.'
}

$json = "[`n"+($jsonLines -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if (!$json.StartsWith('[') -or $parsed.Count -ne $allIds.Count) { throw 'Final JSON is not the five-item array.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $id = $allIds[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $item.name -cne $drivers[$id].Name -or [decimal]$item.probability -ne [decimal]$drivers[$id].Probability -or
        [decimal]$item.fair_value -ne (Round-ReviewCents $caseValues[$id].Final)) {
        throw "JSON payload disagreed for $id."
    }
}
'Original / R1 only / R2 corrected / signed R1 / signed R2 / printed inputs weighted / final cents'
@($fullOriginal,$fullR1,$fullWeighted,$expectedFindingEffects.R1,$expectedFindingEffects.R2,$printedWeighted,
    (Round-ReviewCents $printedWeighted)) -join ' | '
$json
