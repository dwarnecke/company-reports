param(
    [decimal]$ReturnB = 0.0970,
    [switch]$Save
)

$ErrorActionPreference = 'Stop'

# Read the submitted input tables as text. Do not run its implementation or
# use the submitted output schedules to generate the alternative schedules.
$inputText = Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
function Read-DriverTable($Name) {
    $expression = '(?ms)^\$' + $Name + " = @'\r?\n(.*?)\r?\n'@"
    $match = [regex]::Match($inputText, $expression)
    if (!$match.Success) { throw "Missing driver table $Name." }
    return @($match.Groups[1].Value | ConvertFrom-Csv)
}
$specialty = Read-DriverTable 'specialty'
$scenarios = Read-DriverTable 'paths'
$outcomes = Read-DriverTable 'cases'

# Published rates, share and capital definitions; opening forecasts are
# hypotheses disclosed by Model and have been separately checked.
$r = [decimal]0.0508 + [decimal]0.0462
$g = [decimal]0.032
$statutoryProxy = [decimal]0.20
$costOfDebt = [decimal]0.0435
$shares = ([decimal]940.745031 - 50 + [decimal]1.5) / 1000
$filedDebt = [decimal]2.517 + [decimal]46.986
$filedCash = [decimal]4.885
$requiredCash = [decimal]3
$separateClaims = [decimal]6.070 + [decimal]0.818 + [decimal]2.070
$tradablePortfolio = [decimal]0.074 + [decimal]0.355 + [decimal]0.084 + [decimal]0.760
$unquotedPortfolio = [decimal]1.191 + [decimal]1.623
$operatingCapital = $filedDebt + [decimal]40.271 + $separateClaims -
    ($filedCash - $requiredCash + $tradablePortfolio + $unquotedPortfolio)
$fundingShare = $filedDebt / $operatingCapital

$asOf = [datetime]'2026-12-04'
$quarterEnd = [datetime]'2026-12-31'
$filingDate = [datetime]'2026-09-30'
$priorDays = [decimal]($asOf - $filingDate).Days
$afterDays = [decimal]($quarterEnd - $asOf).Days
$quarterWeight = $afterDays / ($priorDays + $afterDays)
$priorWeight = 1 - $quarterWeight
$calendarWeight = ([decimal]($asOf.AddYears(1) - $quarterEnd).Days) / 365
$meridaPaid = [decimal]1
$excess = $filedCash - $requiredCash + $tradablePortfolio + $unquotedPortfolio / 2 +
    ([decimal]10.300 - [decimal]3.400 - [decimal]1.100 - [decimal]0.374) * $priorWeight -
    $meridaPaid - [decimal]1.540
$equityAdjustment = $excess - $separateClaims - [decimal]0.400

$netCurrentAssets = [decimal]22.089 + 3.142 + 18.194 + 16.862 + (0.091 - 0.074)
$netCurrentLiabilities = [decimal]5.793 + 2.292 + 24.170 + (12.224 - 0.818)
$openingWC = $netCurrentAssets - $netCurrentLiabilities + [decimal]0.700 * $priorWeight
$openingPlant = [decimal]32.188 + ([decimal]3.400 - [decimal]0.590 * [decimal]0.75) * $priorWeight
$openingIP = [decimal]18.084 + $meridaPaid +
    ([decimal]1.100 - [decimal]0.590 * [decimal]0.25) * $priorWeight
$fixedOperatingNet = $requiredCash + [decimal]9.874 + 10.955 + 7.695 - (7.749 - 2.070)

$q4Revenue = [decimal]91.500 - [decimal]67.170
$fy27Core = [decimal]21.2 * [decimal]3.45
$fy27Other = [decimal]11.20 * [decimal]1.10 + [decimal]0.235 * 48 +
    [decimal]0.300 * [decimal]20.5 + [decimal]0.250 * 8 + [decimal]0.750
$fy27Revenue = $fy27Core + $fy27Other
$filed9MCore = [decimal]29.328 + [decimal]14.440 + [decimal]0.281
$filed9MLegacy = [decimal]53.877 - $filed9MCore
$q4Core = [decimal]60.350 - $filed9MCore
$q4Legacy = [decimal]13.000 - $filed9MLegacy
$correctedP1Core = $q4Core * $quarterWeight + $fy27Core * $calendarWeight
$correctedP1Legacy = $q4Legacy * $quarterWeight + ([decimal]11.20 * [decimal]1.10) * $calendarWeight
$correctedP1Users = $q4Core / [decimal]3.55 * $quarterWeight + [decimal]21.2 * $calendarWeight
$correctedP1Price = $correctedP1Core / $correctedP1Users
$stubRisk = [decimal]0.100
$periodOne = [pscustomobject]@{
    Revenue = $q4Revenue * $quarterWeight + $fy27Revenue * $calendarWeight
    Cost = [decimal]3.950 * $quarterWeight +
        ([decimal]21.2 * [decimal]0.40 + $fy27Other * [decimal]0.22 + [decimal]1.35) * $calendarWeight
    Research = [decimal]4.700 * $quarterWeight + (11 + [decimal]0.062 * $fy27Revenue) * $calendarWeight
    Admin = [decimal]3.200 * $quarterWeight + ([decimal]8.3 + [decimal]0.047 * $fy27Revenue) * $calendarWeight
    Capex = [decimal]3.400 * $quarterWeight + [decimal]13.10 * $calendarWeight
    DA = [decimal]0.590 * $quarterWeight + [decimal]2.85 * $calendarWeight
    External = [decimal]1.100 * $quarterWeight + [decimal]4.20 * $calendarWeight
    WC = [decimal]18.5
}
$riskE = [decimal[]](0.1, 0.1, 0.8, 2.0, 2.2, 1.8, 1.5, 1.25, 1.15, 1.10)
$credit = [decimal[]](0.12, 0.08, 0, 0, 0, 0, 0, 0, 0, 0)

if ([decimal]110 * (1 / (1 + [decimal]0.10)) -lt [decimal]99.99999999) {
    throw 'Decimal discounting failed its known result.'
}
if ($q4Revenue -ne [decimal]24.330 -or $priorDays -ne 65 -or $afterDays -ne 27) {
    throw 'Filed-date/forecast stub check failed.'
}
if ($operatingCapital -ne [decimal]92.760) { throw 'Opening invested capital check failed.' }

function Get-OperatingAssumptions($Id, [int]$Period) {
    if ($Period -eq 1) { return $periodOne }
    $line = $scenarios | Where-Object { $_.ID -eq $Id -and [int]$_.Period -eq $Period }
    $s = $specialty[$Period - 1]
    $core = [decimal]$line.Users * [decimal]$line.Price
    $other = ([decimal]$s.LegacyUnits * [decimal]$s.LegacyPrice +
        [decimal]$s.OncologyUnits * [decimal]$s.OncologyPrice +
        [decimal]$s.ImmuneUnits * [decimal]$s.ImmunePrice +
        [decimal]$s.NeuroUnits * [decimal]$s.NeuroPrice +
        [decimal]$s.Other) * [decimal]$line.Specialty
    $sales = $core + $other
    return [pscustomobject]@{
        Revenue = $sales
        Cost = [decimal]$line.Users * [decimal]$line.Cost + $other * [decimal]0.22 + [decimal]1.35 + [decimal]$line.Spare
        Research = [decimal]$line.ResearchFloor + $sales * [decimal]0.062
        Admin = [decimal]$line.SellingFloor + $sales * [decimal]0.047
        Capex = [decimal]$line.Capex * $sales
        DA = [decimal]$line.DA * $sales
        External = [decimal]$line.External
        WC = [decimal]$line.NWC * $sales
    }
}

function Assert-Near($Actual, $Expected, $Label, [decimal]$Tolerance = 0.000005) {
    if ([math]::Abs(([decimal]$Actual - [decimal]$Expected)) -gt $Tolerance) {
        throw "$Label differs: calculated $Actual vs submitted $Expected"
    }
}

function Get-IndependentPath($Id, [decimal]$DiscountRate, [decimal]$NewFunding,
                             [bool]$Freeze, [decimal]$BReturn, [bool]$Compare = $false) {
    $stepDiscount = [decimal]1 / (1 + $DiscountRate)
    $discount = [decimal]1
    $debtMovement = [decimal]0
    $ownerPV = [decimal]0
    $periodWC = $openingWC
    $physical = $openingPlant
    $rights = $openingIP
    $retainedOperating = $openingPlant + $openingIP + $openingWC + $fixedOperatingNet - $filedDebt
    $schedule = [System.Collections.Generic.List[object]]::new()
    for ($period = 1; $period -le 10; $period++) {
        $forecast = Get-OperatingAssumptions $Id $period
        $risk = $stubRisk
        if ($Id -eq 'D' -and $period -ge 4) { $risk = [decimal]0.50 }
        if ($Id -eq 'E') { $risk = $riskE[$period - 1] }
        $opProfit = $forecast.Revenue - ($forecast.Cost + $forecast.Research + $forecast.Admin + $risk)
        $netWC = $forecast.WC
        $capex = $forecast.Capex
        $da = $forecast.DA
        if ($Freeze -and $period -gt 7) {
            $anchor = $schedule[6]
            $ratio = $forecast.Revenue / $anchor.Revenue
            $opProfit = $anchor.EBIT * $ratio
            $netWC = $anchor.WorkingCapital * $ratio
            $capex = $anchor.Capex * $ratio
            $da = $anchor.DA * $ratio
        }
        $deltaWC = $netWC - $periodWC
        $interest = ($filedDebt + $debtMovement) * $costOfDebt
        $earnings = ($opProfit - $interest) * (1 - $statutoryProxy) + $credit[$period - 1]
        $fundedPlant = $capex - $da
        $investment = $fundedPlant + $deltaWC + $forecast.External
        $issue = $investment * $NewFunding
        $owner = $earnings + $da - $capex - $deltaWC - $forecast.External + $issue
        $debtMovement += $issue
        $endDebt = $filedDebt + $debtMovement
        $retainedOperating += $earnings - $owner
        $physical += $capex - $da * [decimal]0.75
        $rights += $forecast.External - $da * [decimal]0.25
        $periodWC = $netWC
        $endOperating = $physical + $rights + $periodWC + $fixedOperatingNet
        Assert-Near $endOperating ($endDebt + $retainedOperating) "$Id P$period balance" 0.000000001
        $discount *= $stepDiscount
        $pv = $owner * $discount
        $ownerPV += $pv
        $schedule.Add([pscustomobject]@{
            Period=$period; Revenue=$forecast.Revenue; EBIT=$opProfit; Interest=$interest; NetIncome=$earnings
            WorkingCapital=$periodWC; DeltaWC=$deltaWC; Capex=$capex; DA=$da; External=$forecast.External
            Investment=$investment; NetBorrowing=$issue; OwnerCF=$owner; PV=$pv
            PlantSoftware=$physical; IntangibleIP=$rights; Capital=$endOperating
            DebtClose=$endDebt; OperatingEquity=$retainedOperating
        })
    }
    if ($Compare) {
        $published = @(Import-Csv (Join-Path $PSScriptRoot "02-model-outcome-$Id.csv"))
        if ($published.Count -ne 10) { throw "Invalid schedule count for $Id." }
        foreach ($rec in $schedule) {
            $publishedRow = $published[$rec.Period - 1]
            foreach ($property in $rec.PSObject.Properties) {
                Assert-Near $property.Value $publishedRow.($property.Name) "$Id P$($rec.Period) $($property.Name)"
            }
        }
    }
    $last = $schedule[-1]
    $terminalSales = $last.Revenue * (1 + $g)
    $terminalOperating = $last.EBIT * (1 + $g)
    $terminalInterest = $last.DebtClose * $costOfDebt
    $terminalNOPAT = $terminalOperating * (1 - $statutoryProxy)
    $terminalNI = $terminalNOPAT - $terminalInterest * (1 - $statutoryProxy)
    $terminalReturn = $DiscountRate
    if ($Id -eq 'B' -and $BReturn -gt 0) { $terminalReturn = $BReturn }
    $terminalInvestment = $terminalNOPAT * $g / $terminalReturn
    $newDebt = $terminalInvestment * $NewFunding
    $terminalCash = $terminalNI + $newDebt - $terminalInvestment
    $termValue = $terminalCash / ($DiscountRate - $g)
    $terminalPV = $termValue * $discount
    $raw = ($ownerPV + $terminalPV + $equityAdjustment) / $shares
    return [pscustomobject][ordered]@{
        ID=$Id; Value=[math]::Max([decimal]0, $raw); Unfloored=$raw;
        TerminalSales=$terminalSales; TerminalEBIT=$terminalOperating; TerminalInterest=$terminalInterest
        TerminalNI=$terminalNI; TerminalNOPAT=$terminalNOPAT; TerminalR=$terminalReturn
        ReinvestShare=$g/$terminalReturn; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$newDebt
        TerminalCF=$terminalCash; TerminalValue=$termValue; PVTerminal=$terminalPV
        PVExplicit=$ownerPV; Revenue5=$schedule[4].Revenue; Revenue10=$last.Revenue; Path=$schedule
    }
}

$oldPublished = Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$oldValuation = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$oldFromPrinted = [decimal]0
$oldFromFull = [decimal]0
$finalWeighted = [decimal]0
$probabilitySum = [decimal]0
$comparison = foreach ($case in $outcomes) {
    $id = $case.ID
    $prob = [decimal]$case.Probability
    if ($prob -ge [decimal]0.10 -and ($prob % [decimal]0.05) -ne 0) { throw "$id probability step." }
    if (($prob % [decimal]0.01) -ne 0) { throw "$id probability precision." }
    $probabilitySum += $prob
    $base = Get-IndependentPath $id $r $fundingShare $false ([decimal]0.14) $true
    $modeled = $oldPublished | Where-Object ID -eq $id
    $printedValue = [decimal]::Round([decimal]$modeled.Base, 2)
    $oldFromPrinted += $prob * $printedValue
    $oldFromFull += $prob * $base.Value
    Assert-Near $base.Value $modeled.Base "$id value"
    $modeledTerminal = $oldValuation | Where-Object ID -eq $id
    Assert-Near $base.TerminalInvestment $modeledTerminal.TerminalInvestment "$id terminal investment"
    Assert-Near $base.PVExplicit $modeledTerminal.PVExplicit "$id explicit PV"
    $baseMinus = Get-IndependentPath $id ($r - [decimal]0.01) $fundingShare $false ([decimal]0.14)
    $basePlus = Get-IndependentPath $id ($r + [decimal]0.01) $fundingShare $false ([decimal]0.14)
    $baseUnfunded = Get-IndependentPath $id $r 0 $false ([decimal]0.14)
    $baseFrozen = Get-IndependentPath $id $r $fundingShare $true ([decimal]0.14)
    Assert-Near $baseMinus.Value $modeled.Minus100bp "$id minus 100bp"
    Assert-Near $basePlus.Value $modeled.Plus100bp "$id plus 100bp"
    Assert-Near $baseUnfunded.Value $modeled.NoNewBorrowing "$id no new borrowing"
    Assert-Near $baseFrozen.Value $modeled.Freeze "$id freeze"
    $gap5 = $base.Revenue5 / [decimal]$case.Target5 - 1
    $gap10 = $base.Revenue10 / [decimal]$case.Target10 - 1
    if ([math]::Abs($gap5) -gt [decimal]0.25 -or [math]::Abs($gap10) -gt [decimal]0.25) { throw "$id size test." }
    $adjustedReturn = [decimal]0.14
    if ($id -eq 'B') {
        $adjustedReturn = $ReturnB
        if ($ReturnB -eq $r) { $adjustedReturn = [decimal]0 }
    }
    $final = Get-IndependentPath $id $r $fundingShare $false $adjustedReturn
    $rounded = [decimal]::Round($final.Value, 2)
    $finalWeighted += $prob * $rounded
    if ($Save -and $rounded -ne $printedValue) {
        $newMinus = Get-IndependentPath $id ($r - [decimal]0.01) $fundingShare $false $adjustedReturn
        $newPlus = Get-IndependentPath $id ($r + [decimal]0.01) $fundingShare $false $adjustedReturn
        $newUnfunded = Get-IndependentPath $id $r 0 $false $adjustedReturn
        $newFrozen = Get-IndependentPath $id $r $fundingShare $true $adjustedReturn
        $final | Select-Object * -ExcludeProperty Path | Export-Csv (Join-Path $PSScriptRoot "03-refute-terminal-$id.csv") -NoTypeInformation
        $sensitivity = [pscustomobject]@{ID=$id; Minus100bp=$newMinus.Value; Plus100bp=$newPlus.Value;
            NoBorrowing=$newUnfunded.Value; Freeze=$newFrozen.Value}
        $sensitivity | Export-Csv (Join-Path $PSScriptRoot "03-refute-sensitivities-$id.csv") -NoTypeInformation
    }
    [pscustomobject][ordered]@{
        ID=$id; Name=$case.Name; Probability=$prob; Modeled=$printedValue;
        Recomputed=[decimal]::Round($base.Value, 6); Final=$rounded; Revenue5=[decimal]::Round($final.Revenue5, 4);
        Revenue10=[decimal]::Round($final.Revenue10, 4); P1Sales=$final.Path[0].Revenue;
        P1Income=$final.Path[0].NetIncome; P2Sales=$final.Path[1].Revenue; P2Income=$final.Path[1].NetIncome
    }
}
Assert-Near $probabilitySum 1 ProbabilitySum 0.000000001
$comparison | Select-Object ID,Modeled,Recomputed,Final,Revenue5,Revenue10 | Format-Table -AutoSize
Write-Output "r = $r; shares (bn) = $shares; invested capital = $operatingCapital; L = $fundingShare; excess = $excess; adjustment = $equityAdjustment"
Write-Output "P1 calendar $priorDays pre-date days, $afterDays remaining Q4 days, $($calendarWeight * 365) FY27 days; Q4 $q4Revenue; FY27 $fy27Revenue"
Write-Output "P1 corrected product mix: core $correctedP1Core; legacy $correctedP1Legacy; core equivalents $correctedP1Users; price $correctedP1Price."
Write-Output "Original weighted sum from printed rows $oldFromPrinted; from unrounded values $oldFromFull"
Write-Output "Final weighted sum from printed rows $finalWeighted, rounded $([decimal]::Round($finalWeighted, 2))"
if ($Save) { $comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-workings.csv') -NoTypeInformation }
