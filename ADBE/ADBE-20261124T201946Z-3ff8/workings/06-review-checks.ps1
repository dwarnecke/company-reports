# Review-stage independent check of the refute-stage correction and final tables.
# USD millions except per-share values. Inputs precede calculations.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[datetime]$valuationDate = [datetime]'2026-11-24'
[decimal]$expectedWeightedRounded = 369.93
$expectedOutcomes = [ordered]@{
    A = @{ Name='Content Platform'; Probability=[decimal]0.30; Before=[decimal]601.84; Value=[decimal]593.46 }
    B = @{ Name='Professional Stronghold'; Probability=[decimal]0.35; Before=[decimal]375.07; Value=[decimal]366.19 }
    C = @{ Name='Enterprise Pivot'; Probability=[decimal]0.15; Before=[decimal]297.21; Value=[decimal]289.42 }
    D = @{ Name='Workflow Unbundling'; Probability=[decimal]0.20; Before=[decimal]104.61; Value=[decimal]101.55 }
}
$expectedSensitivities = @{
    A = @{ Minus=[decimal]719.04; Plus=[decimal]504.75; NoBorrow=[decimal]564.69; Held=[decimal]618.32 }
    B = @{ Minus=[decimal]437.22; Plus=[decimal]315.83; NoBorrow=[decimal]340.60; Held=[decimal]371.61 }
    C = @{ Minus=[decimal]346.61; Plus=[decimal]248.96; NoBorrow=[decimal]258.43; Held=[decimal]284.63 }
    D = @{ Minus=[decimal]114.68; Plus=[decimal]91.75; NoBorrow=[decimal]88.95; Held=[decimal]90.22 }
}
$expectedChangeLog = @(
    [pscustomobject]@{ Finding='R1'; Id='A'; ProbabilityBefore=[decimal]0.30; ProbabilityAfter=[decimal]0.30; ValueBefore=[decimal]601.84; ValueAfter=[decimal]593.46 },
    [pscustomobject]@{ Finding='R1'; Id='B'; ProbabilityBefore=[decimal]0.35; ProbabilityAfter=[decimal]0.35; ValueBefore=[decimal]375.07; ValueAfter=[decimal]366.19 },
    [pscustomobject]@{ Finding='R1'; Id='C'; ProbabilityBefore=[decimal]0.15; ProbabilityAfter=[decimal]0.15; ValueBefore=[decimal]297.21; ValueAfter=[decimal]289.42 },
    [pscustomobject]@{ Finding='R1'; Id='D'; ProbabilityBefore=[decimal]0.20; ProbabilityAfter=[decimal]0.20; ValueBefore=[decimal]104.61; ValueAfter=[decimal]101.55 }
)

# Load the recorded model drivers and constants, suppressing that script's report output.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

function Get-ReviewAbs([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Get-ReviewRound2([decimal]$Value) {
    return [decimal]::Round($Value, 2, [MidpointRounding]::AwayFromZero)
}

function Assert-ReviewClose([string]$Label, [decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance=[decimal]0.000001) {
    if ((Get-ReviewAbs ($Actual - $Expected)) -gt $Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected tolerance=$Tolerance"
    }
}

function Copy-ReviewCase([hashtable]$Case) {
    $copy = @{}
    foreach ($key in $Case.Keys) {
        if ($Case[$key] -is [array]) { $copy[$key] = [decimal[]]$Case[$key].Clone() }
        else { $copy[$key] = $Case[$key] }
    }
    return $copy
}

function Get-ReviewCorrectedCase([hashtable]$Case) {
    [decimal]$cm = $baseCM
    [decimal]$bpc = $baseBPC
    [decimal]$other = $baseOther
    [decimal]$priorOwc = $owcOpening
    [decimal]$priorMinimumCash = $minimumCashOpening
    [decimal]$revenue = 0
    [decimal]$workingCapitalInvestment = 0

    for ($i = 0; $i -lt 10; $i++) {
        $cm *= 1 + $Case.CM[$i]
        $bpc *= 1 + $Case.BPC[$i]
        $other *= 1 + $Case.Other[$i]
        $revenue = $cm + $bpc + $other
        [decimal]$owc = $revenue * $Case.OWC[$i]
        [decimal]$minimumCash = $revenue * [decimal]0.02
        $workingCapitalInvestment = ($owc - $priorOwc) + ($minimumCash - $priorMinimumCash)
        $priorOwc = $owc
        $priorMinimumCash = $minimumCash
    }

    [decimal]$return = if ($Case.Moat) { $Case.R } else { $r }
    [decimal]$nopat10 = $revenue * $Case.Margin[9] * ([decimal]1 - [decimal]0.22)
    [decimal]$targetNetInvestment10 = ($g / $return) * $nopat10
    [decimal]$requiredOtherReinvestment10 = $targetNetInvestment10 - ($revenue * $Case.Capex[9]) + ($revenue * $Case.DA[9]) - $workingCapitalInvestment
    [decimal]$requiredRatio10 = $requiredOtherReinvestment10 / $revenue
    [decimal]$startRatio = $Case.OtherReinv[4]
    [decimal]$step = ($requiredRatio10 - $startRatio) / [decimal]5

    $corrected = Copy-ReviewCase $Case
    for ($i = 5; $i -lt 10; $i++) {
        $corrected.OtherReinv[$i] = $startRatio + ($step * [decimal]($i - 4))
    }
    return [pscustomobject]@{ Case=$corrected; TargetNetInvestment10=$targetNetInvestment10; RequiredRatio10=$requiredRatio10 }
}

function Invoke-ReviewDcf {
    param(
        [string]$Id,
        [hashtable]$Case,
        [decimal]$Rate=$r,
        [bool]$NoBorrow=$false,
        [bool]$HoldRatios=$false
    )

    [decimal]$cm = $baseCM
    [decimal]$bpc = $baseBPC
    [decimal]$other = $baseOther
    [decimal]$priorRevenue = $launchRevenue
    [decimal]$priorOwc = $owcOpening
    [decimal]$priorMinimumCash = $minimumCashOpening
    [decimal]$debt = $debtOpening
    [decimal]$longTermNoa = $ltNoaOpening
    [decimal]$priorEquity = ($minimumCashOpening + $owcOpening + $ltNoaOpening) - $debtOpening
    [decimal]$discountFactor = 1
    [decimal]$presentValue10 = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$margin = $Case.Margin[$i]
        [decimal]$daRatio = $Case.DA[$i]
        [decimal]$capexRatio = $Case.Capex[$i]
        [decimal]$owcRatio = $Case.OWC[$i]
        if ($HoldRatios -and $i -ge 5) {
            $margin = $Case.Margin[4]
            $daRatio = $Case.DA[4]
            $capexRatio = $Case.Capex[4]
            $owcRatio = $Case.OWC[4]
        }

        $cm *= 1 + $Case.CM[$i]
        $bpc *= 1 + $Case.BPC[$i]
        $other *= 1 + $Case.Other[$i]
        [decimal]$revenue = $cm + $bpc + $other
        [decimal]$growth = ($revenue / $priorRevenue) - 1
        [decimal]$operatingIncome = $revenue * $margin
        [decimal]$interest = $debt * $debtRate
        [decimal]$taxRate = if ($i -eq 0) { [decimal]0.225 } else { [decimal]0.220 }
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $taxRate } else { 0 }
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$owc = $revenue * $owcRatio
        [decimal]$minimumCash = $revenue * [decimal]0.02
        [decimal]$workingCapitalInvestment = ($owc - $priorOwc) + ($minimumCash - $priorMinimumCash)
        [decimal]$otherReinvestment = $revenue * $Case.OtherReinv[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$borrowing = if ($NoBorrow) { 0 } else { $L * $netInvestment }
        [decimal]$endingDebt = $debt + $borrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $borrowing

        $longTermNoa += $capex - $da + $otherReinvestment
        [decimal]$netOperatingAssets = $minimumCash + $owc + $longTermNoa
        [decimal]$modeledEquity = $netOperatingAssets - $endingDebt
        [decimal]$balanceCheck = $netOperatingAssets - $endingDebt - $modeledEquity
        [decimal]$equityRollCheck = $modeledEquity - ($priorEquity + $netIncome - $ownerCashFlow)

        # Repeated decimal division: period 1 is discounted once and period 10 ten times.
        $discountFactor /= 1 + $Rate
        $presentValue10 += $ownerCashFlow * $discountFactor
        $rows += [pscustomobject]@{
            Period=$i+1; Date=$valuationDate.AddYears($i+1); Revenue=$revenue; Growth=$growth
            Margin=$margin; NetIncome=$netIncome; DandA=$da; Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCashFlow=$ownerCashFlow
            Debt=$endingDebt; BalanceCheck=$balanceCheck; EquityRollCheck=$equityRollCheck
        }

        $priorRevenue = $revenue
        $priorOwc = $owc
        $priorMinimumCash = $minimumCash
        $debt = $endingDebt
        $priorEquity = $modeledEquity
    }

    $period10 = $rows[9]
    [decimal]$revenue11 = $period10.Revenue * (1 + $g)
    [decimal]$operatingIncome11 = $revenue11 * $period10.Margin
    [decimal]$nopat11 = $operatingIncome11 * ([decimal]1 - [decimal]0.22)
    [decimal]$return11 = if ($Case.Moat) { $Case.R } else { $Rate }
    [decimal]$netInvestment11 = ($g / $return11) * $nopat11
    [decimal]$interest11 = $period10.Debt * $debtRate
    [decimal]$netIncome11 = ($operatingIncome11 - $interest11) * ([decimal]1 - [decimal]0.22)
    [decimal]$borrowing11 = if ($NoBorrow) { 0 } else { $L * $netInvestment11 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $borrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $g)
    [decimal]$presentValueTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquity = $presentValue10 + $presentValueTerminal + $excessAssets
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { 0 }
    [decimal]$perShare = $equity / $shares

    return [pscustomobject]@{
        Id=$Id; Rows=$rows; PresentValue10=$presentValue10; PresentValueTerminal=$presentValueTerminal
        Nopat11=$nopat11; NetInvestment11=$netInvestment11; OwnerCashFlow11=$ownerCashFlow11
        TerminalValue=$terminalValue; UnflooredPerShare=$unflooredEquity/$shares; PerShare=$perShare
    }
}

# Known decimal bridge before the valuation checks.
[decimal]$known = [decimal]100 + [decimal]30 - [decimal]20
if ($known -ne 110) { throw 'Known decimal bridge failed' }

# Recheck the touched trailing baseline against filing-derived inputs in the recorded workings.
Assert-ReviewClose 'TTM revenue' $baseline.Revenue ([decimal]25970)
Assert-ReviewClose 'TTM operating income' $baseline.OperatingIncome ([decimal]9271)
Assert-ReviewClose 'TTM normalized operating income' $baseline.NormalizedOperatingIncome ([decimal]9458)
Assert-ReviewClose 'TTM net income' $baseline.NetIncome ([decimal]7284)
Assert-ReviewClose 'TTM D&A' $baseline.DandA ([decimal]766)
Assert-ReviewClose 'TTM capex' $baseline.Capex ([decimal]214)
Assert-ReviewClose 'TTM working-capital investment' $baseline.WorkingCapitalInvestment ([decimal]-498)
Assert-ReviewClose 'TTM other reinvestment' $baseline.OtherReinvestment ([decimal]1558)

[decimal]$probabilitySum = 0
[decimal]$printedWeighted = 0
[decimal]$unroundedWeighted = 0
[decimal]$unroundedOriginalWeighted = 0
$reviewResults = [ordered]@{}
$reviewSensitivities = [ordered]@{}

foreach ($id in $expectedOutcomes.Keys) {
    $expected = $expectedOutcomes[$id]
    if ([string]::IsNullOrWhiteSpace($id) -or [string]::IsNullOrWhiteSpace($expected.Name)) { throw "Missing ID or name for $id" }
    $probabilitySum += $expected.Probability
    if (($expected.Probability * [decimal]20) -ne [decimal]::Truncate($expected.Probability * [decimal]20)) { throw "Probability step failed for $id" }

    $fadeCheck = Get-ReviewCorrectedCase $cases[$id]
    $review = Invoke-ReviewDcf $id $fadeCheck.Case
    $reviewResults[$id] = $review
    Assert-ReviewClose "$id printed value" (Get-ReviewRound2 $review.PerShare) $expected.Value 0
    Assert-ReviewClose "$id P10 terminal fade" $review.Rows[9].NetInvestment $fadeCheck.TargetNetInvestment10 ([decimal]0.01)
    Assert-ReviewClose "$id P11/P10 net-investment growth" $review.NetInvestment11 ($review.Rows[9].NetInvestment * (1 + $g)) ([decimal]0.01)
    if ($review.Rows[0].Date -ne $valuationDate.AddYears(1) -or $review.Rows[9].Date -ne $valuationDate.AddYears(10)) { throw "$id timing failed" }
    foreach ($row in $review.Rows) {
        Assert-ReviewClose "$id period $($row.Period) balance" $row.BalanceCheck 0 0
        Assert-ReviewClose "$id period $($row.Period) equity roll" $row.EquityRollCheck 0 ([decimal]0.01)
    }

    $sensitivity = [pscustomobject]@{
        Minus=(Invoke-ReviewDcf $id $fadeCheck.Case ($r - [decimal]0.01)).PerShare
        Plus=(Invoke-ReviewDcf $id $fadeCheck.Case ($r + [decimal]0.01)).PerShare
        NoBorrow=(Invoke-ReviewDcf $id $fadeCheck.Case $r $true).PerShare
        Held=(Invoke-ReviewDcf $id $fadeCheck.Case $r $false $true).PerShare
    }
    $reviewSensitivities[$id] = $sensitivity
    foreach ($key in @('Minus','Plus','NoBorrow','Held')) {
        Assert-ReviewClose "$id $key sensitivity" (Get-ReviewRound2 $sensitivity.$key) $expectedSensitivities[$id][$key] 0
    }

    $originalReview = Invoke-ReviewDcf $id $cases[$id]
    Assert-ReviewClose "$id pre-R1 value" (Get-ReviewRound2 $originalReview.PerShare) $expected.Before 0
    $printedWeighted += $expected.Probability * $expected.Value
    $unroundedWeighted += $expected.Probability * $review.PerShare
    $unroundedOriginalWeighted += $expected.Probability * $originalReview.PerShare
}

Assert-ReviewClose 'Probability sum' $probabilitySum 1 ([decimal]0.000000001)
Assert-ReviewClose 'Weighted value from printed table' (Get-ReviewRound2 $printedWeighted) $expectedWeightedRounded 0
Assert-ReviewClose 'R1 weighted effect' (Get-ReviewRound2 ($unroundedWeighted - $unroundedOriginalWeighted)) ([decimal]-7.41) 0

if ($expectedChangeLog.Count -ne $expectedOutcomes.Count) { throw 'Change-log coverage count failed' }
foreach ($entry in $expectedChangeLog) {
    if (-not $expectedOutcomes.Contains($entry.Id)) { throw "Unknown change-log outcome $($entry.Id)" }
    $expected = $expectedOutcomes[$entry.Id]
    if ($entry.Finding -ne 'R1') { throw "Unsupported applied finding $($entry.Finding)" }
    Assert-ReviewClose "$($entry.Id) change-log probability before" $entry.ProbabilityBefore $expected.Probability 0
    Assert-ReviewClose "$($entry.Id) change-log probability after" $entry.ProbabilityAfter $expected.Probability 0
    Assert-ReviewClose "$($entry.Id) change-log value before" $entry.ValueBefore $expected.Before 0
    Assert-ReviewClose "$($entry.Id) change-log value after" $entry.ValueAfter $expected.Value 0
}

# Parse the exact final JSON shape and compare it field-by-field with the printed table.
$json = @'
[
  {"name": "Content Platform", "probability": 0.30, "fair_value": 593.46},
  {"name": "Professional Stronghold", "probability": 0.35, "fair_value": 366.19},
  {"name": "Enterprise Pivot", "probability": 0.15, "fair_value": 289.42},
  {"name": "Workflow Unbundling", "probability": 0.20, "fair_value": 101.55}
]
'@
$parsedJson = $json | ConvertFrom-Json
if ($parsedJson.Count -ne $expectedOutcomes.Count) { throw 'JSON outcome count failed' }
$index = 0
foreach ($id in $expectedOutcomes.Keys) {
    $item = $parsedJson[$index]
    $propertyNames = @($item.PSObject.Properties.Name | Sort-Object)
    $requiredNames = @('fair_value','name','probability')
    if (($propertyNames -join ',') -ne ($requiredNames -join ',')) { throw "JSON schema failed for $id" }
    if ($item.name -ne $expectedOutcomes[$id].Name) { throw "JSON name failed for $id" }
    Assert-ReviewClose "JSON probability $id" ([decimal]$item.probability) $expectedOutcomes[$id].Probability 0
    Assert-ReviewClose "JSON fair value $id" ([decimal]$item.fair_value) $expectedOutcomes[$id].Value 0
    $index++
}

Write-Output ("Review checks passed: valuationDate={0:yyyy-MM-dd}; outcomes={1}; probability={2}; printedWeighted={3:N4}; roundedWeighted={4:N2}" -f $valuationDate,$expectedOutcomes.Count,$probabilitySum,$printedWeighted,(Get-ReviewRound2 $printedWeighted))
Write-Output ("Independent unrounded values: A={0:N6}; B={1:N6}; C={2:N6}; D={3:N6}; weighted={4:N6}; R1effect={5:N6}" -f $reviewResults.A.PerShare,$reviewResults.B.PerShare,$reviewResults.C.PerShare,$reviewResults.D.PerShare,$unroundedWeighted,($unroundedWeighted-$unroundedOriginalWeighted))
Write-Output 'ID|Value|P10NetInvestment|P11NetInvestment|P11OwnerCashFlow|TerminalValue|PV1to10|PVTerminal|Minus100|Plus100|NoBorrow|HeldRatios'
foreach ($id in $expectedOutcomes.Keys) {
    $v = $reviewResults[$id]
    $s = $reviewSensitivities[$id]
    Write-Output ("{0}|{1:N2}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N2}|{9:N2}|{10:N2}|{11:N2}" -f $id,$v.PerShare,$v.Rows[9].NetInvestment,$v.NetInvestment11,$v.OwnerCashFlow11,$v.TerminalValue,$v.PresentValue10,$v.PresentValueTerminal,$s.Minus,$s.Plus,$s.NoBorrow,$s.Held)
}
