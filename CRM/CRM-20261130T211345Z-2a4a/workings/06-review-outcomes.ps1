# USD millions except per-share values. Earlier reports stay read-only.
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$refuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
. $refuteScript | Out-Null

# Salesforce September Investor Day, July 10-Q, and Anthropic offering documents.
$asrPrepaid = [decimal]25000
$asrInitial = [decimal]103
$asrExpectedPrice = [decimal]182
$anthropicConcentration = [decimal]0.45
$seriesHPreferredPrice = [decimal]589.0095
$seriesHConversion = [decimal]10
$ipoPrice = [decimal]83
$distressPortfolioFraction = [decimal]0.40
$probabilityTolerance = [decimal]0.000000001
$priorIDs = @('A','B','C','D')

$asrRemaining = $asrPrepaid/$asrExpectedPrice-$asrInitial
$finalShares = $shares-$asrRemaining
$julyStake = [decimal]$july.Strategic*$anthropicConcentration
$stakeUnits = $julyStake/($seriesHPreferredPrice/$seriesHConversion)
$stakeUplift = $stakeUnits*$ipoPrice-$julyStake
$excessWithoutIPO = $excess-$loopsNetCash
$excessAfterIPO = $excessWithoutIPO+$stakeUplift*$common.PortfolioFraction

function Format-ReviewNumber([decimal]$number,[string]$format) {
    $number.ToString($format,[CultureInfo]::InvariantCulture)
}
function Get-ReviewSection([string]$path,[string]$heading) {
    $body = Get-Content -LiteralPath $path -Encoding UTF8 -Raw
    $pattern = '(?ms)^## '+[regex]::Escape($heading)+'\s*\r?\n(.*?)(?=^## |\z)'
    $matched = [regex]::Match($body,$pattern)
    if (!$matched.Success) { throw "Missing heading $heading in $path" }
    $matched.Groups[1].Value -split '\r?\n'
}
function Get-ReportOutcome([string]$path) {
    $result = [ordered]@{}
    foreach ($line in (Get-ReviewSection $path 'Outcome table')) {
        if ($line -match '^\|\s*([A-D])\s*\|\s*([^|]+?)\s*\|\s*([\d.]+)\s*\|\s*\$([\d.]+)\s*\|') {
            $result[$Matches[1]] = [pscustomobject]@{
                Name=$Matches[2]; Probability=[decimal]$Matches[3]; Value=[decimal]$Matches[4]
            }
        }
    }
    if ($result.Count -ne $priorIDs.Count) { throw "Incomplete prior outcomes in $path" }
    $result
}
function Get-ReportChanges([string]$path) {
    $result = @{}
    foreach ($line in (Get-ReviewSection $path 'Change log')) {
        $pattern = '^\|\s*([RC]\d+)\s*\|\s*([A-D])\s*\|\s*([\d.]+)\s*(?:\u2192|->)\s*([\d.]+)\s*\|\s*\$([\d.]+)\s*(?:\u2192|->)\s*\$([\d.]+)\s*\|'
        if ($line -match $pattern) {
            $result["$($Matches[1])-$($Matches[2])"] = [pscustomobject]@{
                BeforeWeight=[decimal]$Matches[3]; AfterWeight=[decimal]$Matches[4]
                Before=[decimal]$Matches[5]; After=[decimal]$Matches[6]
            }
        }
    }
    $result
}
function Get-PriorSensitivities([string]$path) {
    $result = @{}
    foreach ($line in (Get-ReviewSection $path 'Sensitivities')) {
        if ($line -match '^\|\s*([A-C])\s*\|\s*\$([\d.]+)\s*\|\s*\$([\d.]+)\s*\|\s*\$([\d.]+)\s*\|\s*\$([\d.]+)\s*\|') {
            $result[$Matches[1]] = [decimal[]]@($Matches[2],$Matches[3],$Matches[4],$Matches[5])
        }
    }
    $result
}
function Get-ReviewPV($driver,[decimal]$rate,[bool]$noBorrow,[bool]$freeze) {
    # Rebuild the annual schedules from the original drivers with the retained R1 and R3 inputs.
    $flow = Get-PayoutPV $driver $rate $true $false $noBorrow $freeze $loopsNetCash
    $factor = [decimal]1
    $explicitPV = [decimal]0
    foreach ($year in $flow.Years) {
        $ownerFlow = $year.NI+$year.DA-$year.Capex-$year.dWC-$year.OtherInvestment+$year.NetBorrowing
        Assert-Near $ownerFlow $year.OwnerCF $maxError "Owner cash flow, year $($year.Year)"
        Assert-Near ($year.Debt+$year.Equity) $year.IC $maxError "Operating balance sheet, year $($year.Year)"
        $factor /= 1+$rate
        $explicitPV += $factor*$ownerFlow
    }
    $year10 = $flow.Years[9]
    $terminalEBIT = $year10.EBIT*(1+$flow.G)
    $terminalNOPAT = $terminalEBIT*(1-$common.StableTax)
    $terminalInterest = Get-Interest $year10.Debt ([decimal]$driver.Refinancing) 11
    $terminalNI = ($terminalEBIT-$terminalInterest)*(1-$common.StableTax)
    $terminalInvestment = $flow.G*$terminalNOPAT/$flow.R
    $terminalBorrowing = $L*$terminalInvestment
    if ($noBorrow) { $terminalBorrowing = [decimal]0 }
    $terminalOwner = $terminalNI-$terminalInvestment+$terminalBorrowing
    $terminalValue = $terminalOwner/($rate-$flow.G)
    $terminalPV = $terminalValue*$factor
    Assert-Near $explicitPV $flow.PVCF $maxError 'Explicit PV'
    Assert-Near $terminalOwner $flow.OwnerCF11 $maxError 'Terminal owner cash flow'
    Assert-Near $terminalValue $flow.Gordon $maxError 'Prescribed terminal formula'
    $value = ($explicitPV+$terminalPV+$excessAfterIPO)/$finalShares
    [pscustomobject]@{
        Value=[math]::Max([decimal]0,$value); ExplicitPV=$explicitPV; Factor10=$factor
        Period1Revenue=$flow.Years[0].Revenue; Period1Owner=$flow.Years[0].OwnerCF
        TerminalNI=$terminalNI; TerminalNOPAT=$terminalNOPAT; TerminalInterest=$terminalInterest
        Investment=$terminalInvestment; Borrowing=$terminalBorrowing; Owner11=$terminalOwner
        Terminal=$terminalValue; TerminalPV=$terminalPV; EquityValue=$value*$finalShares
    }
}

Assert-Near (121*(Get-Factor ([decimal]0.10) 2)) 100 $probabilityTolerance 'Known discounting example'
Assert-Near $r ([decimal]0.0934) 0 'Dated discount rate'
Assert-Near $ttm.Revenue 43938 0 'Trailing revenue'
Assert-Near $ttm.EBIT 8735 0 'Trailing operating income'
Assert-Near $ttm.NetIncome 9662 0 'Trailing net income'

$weighPath = Join-Path $PSScriptRoot '..\02-weigh.md'
$weighRows = @{}
foreach ($line in (Get-ReviewSection $weighPath 'Outcomes')) {
    if ($line -match '^\|\s*([A-D])\s*\|\s*([^|]+?)\s*\|[^|]+\|\s*\*{0,2}([\d.]+)\*{0,2}\s*\|') {
        $weighRows[$Matches[1]] = [pscustomobject]@{Name=$Matches[2];Weight=[decimal]$Matches[3]}
    }
}
if ($weighRows.Count -ne 4) { throw 'Incomplete weigh outcomes' }

$comparePath = Join-Path $PSScriptRoot '..\05-compare.md'
$refutePath = Join-Path $PSScriptRoot '..\04-refute.md'
$publishedCompare = Get-ReportOutcome $comparePath
$publishedRefute = Get-ReportOutcome $refutePath
$refuteChanges = Get-ReportChanges $refutePath
$compareChanges = Get-ReportChanges $comparePath
$publishedSens = Get-PriorSensitivities $comparePath
$rawWeights = [decimal]0
$weightedPrintedBefore = [decimal]0
$weightedPrintedFinal = [decimal]0
$weightedPrior = [decimal[]]@(0,0,0,0,0,0)
$weightedFinal = [decimal]0
$revised = [ordered]@{}

'Audit of applied findings, tabulated values and final terminal schedule'
'ID|R0|R1|R2|R3|C1|C2|V1|Period1Sales|Period1Owner|NI11|Investment11|Borrowing11|Owner11|ExplicitPV|TV10|PVTerminal|EquityValue'
foreach ($caseID in $priorIDs) {
    $weight = $weights[$caseID]
    $rawWeights += $weight
    if ($weight -lt [decimal]0.10) { $step = [decimal]0.01 } else { $step = [decimal]0.05 }
    Assert-Near ($weight % $step) 0 0 "Probability increment for $caseID"
    Assert-Near $weight $publishedCompare[$caseID].Probability 0 "Compare probability for $caseID"
    Assert-Near $weight $publishedRefute[$caseID].Probability 0 "Refute probability for $caseID"
    Assert-Near $weight $weighRows[$caseID].Weight 0 "Weigh probability for $caseID"
    if ($publishedCompare[$caseID].Name -ne $publishedRefute[$caseID].Name) { throw "Name changed for $caseID" }
    if ($publishedCompare[$caseID].Name -ne $weighRows[$caseID].Name) { throw "Weigh name changed for $caseID" }
    $weightedPrintedBefore += $weight*$publishedCompare[$caseID].Value
    if ($caseID -eq 'D') {
        $recovery = ($distressedEq-$loopsNetCash+$stakeUplift*$distressPortfolioFraction)*(Get-Factor $r 4)/$finalShares
        $newD = [math]::Max([decimal]0,$recovery)
        Assert-Near $newD $publishedCompare[$caseID].Value 0 'Distress recovery floor'
        $revised[$caseID] = [pscustomobject]@{ Name=$publishedCompare[$caseID].Name; Weight=$weight; Value=$newD }
        "D unfloored recovery: $(Format-ReviewNumber $recovery '0.0000')"
        continue
    }
    $driver = $drivers[$caseID]
    $initial = (Get-PayoutPV $driver $r $false $false $false $false).Value
    $afterR1 = (Get-PayoutPV $driver $r $true $false $false $false).Value
    $afterR2 = (Get-PayoutPV $driver $r $true $true $false $false).Value
    $afterR3 = (Get-PayoutPV $driver $r $true $true $false $false $loopsNetCash).Value
    $afterC1 = $afterR3*$shares/$finalShares
    $afterC2 = ($afterR3*$shares+$stakeUplift*$common.PortfolioFraction)/$finalShares
    $values = @($initial,$afterR1,$afterR2,$afterR3,$afterC1,$afterC2)
    Assert-Near ([math]::Round($afterR3,2)) $publishedRefute[$caseID].Value 0 "Refute table $caseID"
    Assert-Near ([math]::Round($afterC2,2)) $publishedCompare[$caseID].Value 0 "Compare table $caseID"

    $sequence = @('R1','R2','R3','C1','C2')
    for ($i=0; $i -lt $sequence.Count; $i++) {
        $key = "$($sequence[$i])-$caseID"
        $beforeAfter = $refuteChanges[$key]
        if ($i -ge 3) { $beforeAfter = $compareChanges[$key] }
        if ($null -eq $beforeAfter) { throw "Missing earlier change $key" }
        Assert-Near $beforeAfter.BeforeWeight $weight 0 "Before weight $key"
        Assert-Near $beforeAfter.AfterWeight $weight 0 "After weight $key"
        Assert-Near ([math]::Round($values[$i],2)) $beforeAfter.Before 0 "Before value $key"
        Assert-Near ([math]::Round($values[$i+1],2)) $beforeAfter.After 0 "After value $key"
    }
    for ($i=0; $i -lt $values.Count; $i++) { $weightedPrior[$i] += $weight*$values[$i] }

    $fix = Get-ReviewPV $driver $r $false $false
    $roundValue = [math]::Round($fix.Value,2)
    $weightedPrintedFinal += $weight*$roundValue
    $weightedFinal += $weight*$fix.Value
    $revised[$caseID] = [pscustomobject]@{ Name=$publishedCompare[$caseID].Name; Weight=$weight; Value=$roundValue }
    @($caseID) + @(@($initial,$afterR1,$afterR2,$afterR3,$afterC1,$afterC2,$fix.Value,$fix.Period1Revenue,
        $fix.Period1Owner,$fix.TerminalNI,$fix.Investment,$fix.Borrowing,$fix.Owner11,$fix.ExplicitPV,$fix.Terminal,
        $fix.TerminalPV,$fix.EquityValue) | ForEach-Object { Format-ReviewNumber $_ '0.0000' }) -join '|'
}

Assert-Near $rawWeights 1 $probabilityTolerance 'Probability sum'
Assert-Near ([math]::Round($weightedPrintedBefore,2)) ([decimal]216.45) 0 'Compare printed weighted value'
Assert-Near ([math]::Round($weightedPrintedFinal,2)) ([math]::Round($weightedFinal,2)) 0 'Final weighted cents'

[pscustomobject]@{
    Discount10=Get-Factor $r 10; RefuteR1=$weightedPrior[1]-$weightedPrior[0]
    RefuteR2=$weightedPrior[2]-$weightedPrior[1]; RefuteR3=$weightedPrior[3]-$weightedPrior[2]
    CompareC1=$weightedPrior[4]-$weightedPrior[3]; CompareC2=$weightedPrior[5]-$weightedPrior[4]
    WeightedBefore=$weightedPrior[5]; WeightedFinal=$weightedFinal; WeightedPrintedFinal=$weightedPrintedFinal
    ReviewV1=$weightedFinal-$weightedPrior[5]; FinalShares=$finalShares; ExcessAfterIPO=$excessAfterIPO
} | Format-List | Out-String

'ID|Minus100|Plus100|NoBorrowing|FrozenRatios'
foreach ($caseID in @('A','B','C')) {
    $driver = $drivers[$caseID]
    $originalStress = @(
        (Get-PayoutPV $driver ($r-[decimal]0.01) $true $true $false $false $loopsNetCash).Value
        (Get-PayoutPV $driver ($r+[decimal]0.01) $true $true $false $false $loopsNetCash).Value
        (Get-PayoutPV $driver $r $true $true $true $false $loopsNetCash).Value
        (Get-PayoutPV $driver $r $true $true $false $true $loopsNetCash).Value
    )
    for ($i=0; $i -lt 4; $i++) {
        $before = ($originalStress[$i]*$shares+$stakeUplift*$common.PortfolioFraction)/$finalShares
        Assert-Near ([math]::Round($before,2)) $publishedSens[$caseID][$i] 0 "Compare stress $caseID/$i"
    }
    $stress = @(
        (Get-ReviewPV $driver ($r-[decimal]0.01) $false $false).Value
        (Get-ReviewPV $driver ($r+[decimal]0.01) $false $false).Value
        (Get-ReviewPV $driver $r $true $false).Value
        (Get-ReviewPV $driver $r $false $true).Value
    )
    @($caseID) + @($stress | ForEach-Object { Format-ReviewNumber $_ '0.00' }) -join '|'
}

$jsonRows = foreach ($caseID in $priorIDs) {
    $entry = $revised[$caseID]
    $name = ConvertTo-Json $entry.Name -Compress
    $p = Format-ReviewNumber $entry.Weight '0.00'
    $v = Format-ReviewNumber $entry.Value '0.00'
    '  {"name": '+$name+', "probability": '+$p+', "fair_value": '+$v+'}'
}
$reviewJson = '['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$parsed = ConvertFrom-Json -InputObject $reviewJson
if ($parsed.Count -ne $priorIDs.Count) { throw 'JSON record count' }
$jsonWeighted = [decimal]0
for ($i=0; $i -lt $priorIDs.Count; $i++) {
    $entry = $revised[$priorIDs[$i]]
    $parsedItem = $parsed[$i]
    $fields = $parsedItem.PSObject.Properties.Name -join ','
    if ($fields -ne 'name,probability,fair_value' -or $parsedItem.name -ne $entry.Name) { throw 'JSON fields or names' }
    Assert-Near ([decimal]$parsedItem.probability) $entry.Weight 0 'JSON probability'
    Assert-Near ([decimal]$parsedItem.fair_value) $entry.Value 0 'JSON fair value'
    $jsonWeighted += [decimal]$parsedItem.probability*[decimal]$parsedItem.fair_value
}
Assert-Near $jsonWeighted $weightedPrintedFinal 0 'JSON-weighted value'
$reviewJson

