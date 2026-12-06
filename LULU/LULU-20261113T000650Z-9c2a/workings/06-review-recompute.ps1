$ErrorActionPreference = 'Stop'

# Stage 06 final review. USD millions except percentages and per-share values.
# The prior refute script supplies only the published driver arrays and prior
# reported values. This script recomputes the cash flows with a separate bridge,
# checks every applied Refute/Compare change, validates the final table and JSON,
# and corrects the period-1 day-count narrative.

Write-Output "Arithmetic control: $([decimal]6 / [decimal]4)"

$priorTranscript = . .\04-refute-recompute.ps1 | Out-String
$priorResults = @($results)
$driverCases = @($cases)

[decimal]$reviewRate = [decimal]0.0510 + [decimal]0.0441
[decimal]$reviewShares = 110.731025
[decimal]$reviewExcessAssets = 181.837
[decimal]$reviewOpeningIC = 4511.437
$reviewSegmentStart = [ordered]@{
    Americas=[decimal]7652.251
    China=[decimal]1879.290
    ROW=[decimal]1562.414
}

function Assert-Close {
    param([string]$Label, [decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance = [decimal]0.000000000001)
    if ([math]::Abs([double]($Actual - $Expected)) -gt [double]$Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected difference=$($Actual-$Expected)"
    }
}

function Discount-ReviewCashFlows {
    param([object[]]$CashFlows, [decimal]$TerminalCash, [decimal]$Growth)
    [decimal]$factor = 1
    [decimal]$explicitPV = 0
    $discounted = @()
    foreach ($cashFlow in $CashFlows) {
        $factor = $factor * (1 + $reviewRate)
        [decimal]$pv = [decimal]$cashFlow / $factor
        $explicitPV += $pv
        $discounted += [pscustomobject]@{ Factor=$factor; PV=$pv }
    }
    [decimal]$terminalPV = ($TerminalCash / ($reviewRate - $Growth)) / $factor
    [pscustomobject]@{
        ExplicitPV=$explicitPV
        TerminalPV=$terminalPV
        TotalEquity=$explicitPV+$terminalPV+$reviewExcessAssets
        Discounted=$discounted
        Factor10=$factor
    }
}

function Invoke-ReviewCase {
    param($Case)

    [decimal]$americas = $reviewSegmentStart.Americas
    [decimal]$china = $reviewSegmentStart.China
    [decimal]$restOfWorld = $reviewSegmentStart.ROW
    [decimal]$investedCapital = $reviewOpeningIC
    $rows = @()

    for ($index=0; $index -lt 10; $index++) {
        $americas = $americas + ($americas * $Case.AmericasGrowth[$index])
        $china = $china + ($china * $Case.ChinaGrowth[$index])
        $restOfWorld = $restOfWorld + ($restOfWorld * $Case.ROWGrowth[$index])
        [decimal]$revenue = $americas + $china + $restOfWorld
        [decimal]$operatingIncome = $revenue * $Case.OperatingMargin[$index]
        [decimal]$tax = $operatingIncome * $Case.TaxRate[$index]
        [decimal]$netIncome = $operatingIncome - $tax
        [decimal]$da = $revenue * $Case.DA[$index]
        [decimal]$capex = $revenue * $Case.Capex[$index]
        [decimal]$workingCapitalInvestment = $revenue * $Case.WC[$index]
        [decimal]$otherReinvestment = $revenue * $Case.Other[$index]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment
        $investedCapital += $netInvestment

        $rows += [pscustomobject]@{
            Period=$index+1
            EndDate=([datetime]'2027-11-12').AddYears($index).ToString('yyyy-MM-dd')
            Americas=$americas
            China=$china
            ROW=$restOfWorld
            Revenue=$revenue
            OperatingMargin=$Case.OperatingMargin[$index]
            NetIncome=$netIncome
            DA=$da
            Capex=$capex
            WCInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment
            OwnerCash=$ownerCash
            InvestedCapital=$investedCapital
        }
    }

    # Terminal receipt is period 11, derived from period 10.
    $period10 = $rows[-1]
    [decimal]$terminalRevenue = $period10.Revenue * (1 + $Case.TerminalGrowth)
    [decimal]$terminalOperatingIncome = $terminalRevenue * $Case.OperatingMargin[9]
    [decimal]$terminalNetIncome = $terminalOperatingIncome - ($terminalOperatingIncome * $Case.TaxRate[9])
    [decimal]$terminalDA = $terminalRevenue * $Case.DA[9]
    [decimal]$terminalCapex = $terminalRevenue * $Case.Capex[9]
    [decimal]$terminalWC = $terminalRevenue * $Case.WC[9]
    [decimal]$terminalOther = $terminalRevenue * $Case.Other[9]
    [decimal]$uncorrectedTerminalInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    [decimal]$terminalInvestment = $uncorrectedTerminalInvestment
    if ($Case.ID -in @('O1','O2')) {
        $terminalInvestment = $terminalNetIncome * $Case.TerminalGrowth / $reviewRate
    }
    [decimal]$terminalOwnerCash = $terminalNetIncome - $terminalInvestment
    $valuation = Discount-ReviewCashFlows -CashFlows $rows.OwnerCash -TerminalCash $terminalOwnerCash -Growth $Case.TerminalGrowth

    for ($index=0; $index -lt 10; $index++) {
        $rows[$index] | Add-Member -NotePropertyName DiscountFactor -NotePropertyValue $valuation.Discounted[$index].Factor
        $rows[$index] | Add-Member -NotePropertyName PVOwnerCash -NotePropertyValue $valuation.Discounted[$index].PV
    }

    # Reperform R3: a genuine no-fade sensitivity holds period-5 consolidated
    # growth and every period-5 operating/reinvestment ratio through perpetuity.
    [decimal]$year5Growth = ($rows[4].Revenue / $rows[3].Revenue) - 1
    [decimal]$year5CashMargin = $Case.OperatingMargin[4] * (1 - $Case.TaxRate[4]) +
        $Case.DA[4] - $Case.Capex[4] - $Case.WC[4] - $Case.Other[4]
    $noFadeCashFlows = @()
    [decimal]$noFadeRevenue = 0
    for ($index=0; $index -lt 10; $index++) {
        if ($index -lt 5) {
            $noFadeRevenue = $rows[$index].Revenue
            $noFadeCashFlows += $rows[$index].OwnerCash
        } else {
            $noFadeRevenue *= (1 + $year5Growth)
            $noFadeCashFlows += $noFadeRevenue * $year5CashMargin
        }
    }
    [decimal]$noFadeTerminalRevenue = $noFadeRevenue * (1 + $year5Growth)
    [decimal]$noFadeTerminalCash = $noFadeTerminalRevenue * $year5CashMargin
    $noFadeValue = Discount-ReviewCashFlows -CashFlows $noFadeCashFlows -TerminalCash $noFadeTerminalCash -Growth $year5Growth

    [decimal]$sumInvestment = 0
    foreach ($row in $rows) { $sumInvestment += $row.NetInvestment }
    Assert-Close "$($Case.ID) owner cash bridge" $rows[-1].OwnerCash ($rows[-1].NetIncome-$rows[-1].NetInvestment)
    Assert-Close "$($Case.ID) capital roll-forward" $rows[-1].InvestedCapital ($reviewOpeningIC+$sumInvestment)

    [pscustomobject]@{
        ID=$Case.ID
        Name=$Case.Name
        Probability=$Case.Probability
        Rows=$rows
        ExplicitPV=$valuation.ExplicitPV
        TerminalPV=$valuation.TerminalPV
        EquityValue=$valuation.TotalEquity
        PerShare=$valuation.TotalEquity/$reviewShares
        TerminalRevenue=$terminalRevenue
        TerminalNetIncome=$terminalNetIncome
        TerminalDA=$terminalDA
        TerminalCapex=$terminalCapex
        TerminalWC=$terminalWC
        TerminalOther=$terminalOther
        UncorrectedTerminalInvestment=$uncorrectedTerminalInvestment
        TerminalInvestment=$terminalInvestment
        TerminalOwnerCash=$terminalOwnerCash
        TerminalRONIC=$Case.TerminalGrowth/($terminalInvestment/$terminalNetIncome)
        NoFadePerShare=$noFadeValue.TotalEquity/$reviewShares
    }
}

$reviewResults = @()
foreach ($case in $driverCases) { $reviewResults += Invoke-ReviewCase $case }

# Reproduce Refute's reported corrections independently.
foreach ($review in $reviewResults) {
    $prior = $priorResults | Where-Object ID -eq $review.ID
    Assert-Close "$($review.ID) corrected value" $review.PerShare $prior.CorrectedPerShare
    Assert-Close "$($review.ID) full no-fade" $review.NoFadePerShare $prior.FullNoFadePerShare
}

# Reperform R2 from balance-sheet inputs. Working capital already contains the
# current lease liability, so only the non-current liability is netted again.
[decimal]$operatingCash = 1000.000
[decimal]$workingCapitalExCash = 754.199
[decimal]$netPPE = 2046.363
[decimal]$rouAsset = 1947.077
[decimal]$currentLease = 366.649
[decimal]$nonCurrentLease = 1774.478
[decimal]$goodwillAndIntangibles = 188.370
[decimal]$otherNoncurrentNet = 24.537 + 332.644 - 56.987 - 60.288
[decimal]$doubleCountedIC = $operatingCash + $workingCapitalExCash + $netPPE +
    $rouAsset - $currentLease - $nonCurrentLease + $goodwillAndIntangibles + $otherNoncurrentNet
[decimal]$correctAugustIC = $operatingCash + $workingCapitalExCash + $netPPE +
    $rouAsset - $nonCurrentLease + $goodwillAndIntangibles + $otherNoncurrentNet
Assert-Close 'R2 current lease double count' ($correctAugustIC-$doubleCountedIC) $currentLease
Assert-Close 'R2 valuation-date opening IC' ($correctAugustIC+[decimal]110) $reviewOpeningIC

# Correct the narrative period-1 day count. The original DCF code starts from
# annual segment drivers, so its timing reconciliation back-solves an implied
# fiscal-year amount and does not feed the cash-flow schedule or value.
[decimal]$q4Share = 0.31
[decimal]$q4Days = 91
[decimal]$currentQ4RemainingDays = 80
[decimal]$nextQ4IncludedDays = 12
[decimal]$oldFY2027WindowFraction = 1 - ($q4Share * ([decimal]80 / $q4Days))
[decimal]$correctFY2027WindowFraction = (1-$q4Share) + ($q4Share * ($nextQ4IncludedDays/$q4Days))
$q4Total = [ordered]@{ O1=[decimal]3232.766; O2=[decimal]3232.766; O3=[decimal]3000; O4=[decimal]2600 }
$timingRows = @()
foreach ($review in $reviewResults) {
    [decimal]$remainingCurrentQ4 = $q4Total[$review.ID] * ($currentQ4RemainingDays/$q4Days)
    [decimal]$windowRevenue = $review.Rows[0].Revenue - $remainingCurrentQ4
    $timingRows += [pscustomobject]@{
        ID=$review.ID
        Period1Revenue=$review.Rows[0].Revenue
        OldWindowFraction=$oldFY2027WindowFraction
        CorrectWindowFraction=$correctFY2027WindowFraction
        OldImpliedFY2027Revenue=$windowRevenue/$oldFY2027WindowFraction
        CorrectImpliedFY2027Revenue=$windowRevenue/$correctFY2027WindowFraction
        DCFValueEffect=[decimal]0
    }
}

# Final table, weighted value, cent rounding, and exact output-JSON schema.
[decimal]$probabilityTotal = 0
[decimal]$weightedExact = 0
$finalRows = @()
foreach ($review in $reviewResults) {
    $probabilityTotal += $review.Probability
    $weightedExact += $review.Probability * $review.PerShare
    $finalRows += [pscustomobject]@{
        ID=$review.ID
        Name=$review.Name
        Probability=$review.Probability
        FairValue=[math]::Round($review.PerShare,2,[MidpointRounding]::AwayFromZero)
    }
}
Assert-Close 'probability sum' $probabilityTotal ([decimal]1) ([decimal]0.000000001)
[decimal]$weightedRounded = [math]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero)

$jsonRows = @()
foreach ($row in $finalRows) {
    $jsonRows += [ordered]@{
        name=$row.Name
        probability=$row.Probability
        fair_value=$row.FairValue
    }
}
$finalJson = $jsonRows | ConvertTo-Json -Depth 2
$parsedJson = $finalJson | ConvertFrom-Json
if ($parsedJson.Count -ne $finalRows.Count) {
    throw "JSON outcome count failed: parsed=$($parsedJson.Count) table=$($finalRows.Count) json=$finalJson"
}
for ($index=0; $index -lt $parsedJson.Count; $index++) {
    $propertyNames = @($parsedJson[$index].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON schema failed at $index" }
    if ($parsedJson[$index].name -ne $finalRows[$index].Name) { throw "JSON name mismatch at $index" }
    Assert-Close "JSON probability $index" ([decimal]$parsedJson[$index].probability) $finalRows[$index].Probability
    Assert-Close "JSON value $index" ([decimal]$parsedJson[$index].fair_value) $finalRows[$index].FairValue
}

Write-Output 'Changed-outcome schedules (O1 and O2 only)'
foreach ($review in ($reviewResults | Where-Object ID -in @('O1','O2'))) {
    Write-Output "$($review.ID) $($review.Name)"
    $review.Rows | Select-Object Period,EndDate,Revenue,OperatingMargin,NetIncome,DA,Capex,
        WCInvestment,OtherReinvestment,NetInvestment,OwnerCash,InvestedCapital,DiscountFactor,PVOwnerCash | Format-Table -AutoSize
    [pscustomobject]@{
        ID=$review.ID
        ExplicitPV=$review.ExplicitPV
        TerminalRevenue=$review.TerminalRevenue
        TerminalNetIncome=$review.TerminalNetIncome
        TerminalDA=$review.TerminalDA
        TerminalCapex=$review.TerminalCapex
        TerminalWC=$review.TerminalWC
        TerminalOther=$review.TerminalOther
        UncorrectedTerminalInvestment=$review.UncorrectedTerminalInvestment
        CorrectedTerminalInvestment=$review.TerminalInvestment
        TerminalOwnerCash=$review.TerminalOwnerCash
        TerminalRONIC=$review.TerminalRONIC
        TerminalPV=$review.TerminalPV
        ExcessAssets=$reviewExcessAssets
        EquityValue=$review.EquityValue
        PerShare=$review.PerShare
    } | Format-List
}

Write-Output 'Applied-finding checks'
foreach ($review in $reviewResults) {
    $prior = $priorResults | Where-Object ID -eq $review.ID
    [pscustomobject]@{
        ID=$review.ID
        PreR1Value=$prior.BasePerShare
        PostR1Value=$review.PerShare
        R1Effect=$review.PerShare-$prior.BasePerShare
        ReportedNoFade=$reportedNoFade[$review.ID]
        CorrectNoFade=$review.NoFadePerShare
        R3Effect=$review.NoFadePerShare-$reportedNoFade[$review.ID]
    } | Format-List
}
[pscustomobject]@{
    R2DoubleCountedAugustIC=$doubleCountedIC
    R2CorrectAugustIC=$correctAugustIC
    R2Understatement=$correctAugustIC-$doubleCountedIC
    CorrectOpeningIC=$reviewOpeningIC
    R2PerShareEffect=[decimal]0
    C7PerShareEffect=[decimal]0
} | Format-List

Write-Output 'Period-1 timing narrative correction'
$timingRows | Format-List

Write-Output 'Final controls'
$finalRows | Format-Table -AutoSize
[pscustomobject]@{
    ProbabilityTotal=$probabilityTotal
    WeightedExact=$weightedExact
    WeightedFairValue=$weightedRounded
    JsonOutcomeCount=$parsedJson.Count
    JsonSchema='name,probability,fair_value'
} | Format-List
Write-Output 'Validated JSON'
Write-Output $finalJson
