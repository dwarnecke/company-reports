$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Stage 06 review. Rebuild the corrected valuation from the stage-03 operating
# drivers rather than from the stage-04 valuation outputs.
$originalOutput = . "$PSScriptRoot\03-model-dcf.ps1" 6>&1

$treasury10Y = [decimal]0.0488
$impliedErp = [decimal]0.0441
$reviewRate = $treasury10Y + $impliedErp
$reviewExcessAssets = [decimal]7153
$reviewDilutedShares = [decimal]4079.222444
$valuationDate = [datetime]'2026-11-09'
$expectedValuationDate = [datetime]'2026-11-09'

if ($valuationDate.Date -ne $expectedValuationDate.Date) { throw 'Valuation-date mismatch.' }
if ($reviewRate -ne [decimal]0.0929) { throw 'Rate sum failed.' }

function Get-ReviewDiscountFactor {
    param([int]$Period, [decimal]$Rate)
    $factor = [decimal]1
    1..$Period | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    return ([decimal]1 / $factor)
}

function Get-ReviewAbsolute {
    param([decimal]$Value)
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Get-ReviewScenario {
    param(
        [object]$Scenario,
        [decimal]$DiscountRate = $reviewRate
    )

    $rows = @()
    $openingNwc = [decimal]$startNWC
    $openingPpe = [decimal]$startPPE
    $openingOther = [decimal]$startOtherNOA
    $openingDebt = [decimal]$startDebt
    $openingInvestedCapital = [decimal]$startInvestedCapital
    $explicitPv = [decimal]0

    for ($period = 1; $period -le 10; $period++) {
        $factor = Get-ReviewDiscountFactor -Period $period -Rate $DiscountRate

        if ($period -gt $Scenario.ActivePeriods) {
            $revenue = [decimal]0
            $netIncome = [decimal]0
            $da = [decimal]0
            $capex = [decimal]0
            $wcInvestment = [decimal]0
            $otherReinvestment = [decimal]0
            $netInvestment = [decimal]0
            $netBorrowing = [decimal]0
            $ownerCash = [decimal]0
            $endingNwc = [decimal]0
            $endingPpe = [decimal]0
            $endingOther = [decimal]0
            $endingDebt = [decimal]0
            $endingInvestedCapital = [decimal]0
        }
        else {
            $upstreamRevenue = [decimal]$baseUpstreamRevenue * ([decimal]$Scenario.Production[$period - 1] / [decimal]$baseProduction) * [decimal]$Scenario.UpPrice[$period - 1]
            $energyRevenue = [decimal]$baseEnergyRevenue * ([decimal]$Scenario.EnergySales[$period - 1] / [decimal]$baseEnergySales) * [decimal]$Scenario.EnergyPrice[$period - 1]
            $chemicalRevenue = [decimal]$baseChemicalRevenue * ([decimal]$Scenario.ChemicalSales[$period - 1] / [decimal]$baseChemicalSales) * [decimal]$Scenario.ChemicalPrice[$period - 1]
            $specialtyRevenue = [decimal]$baseSpecialtyRevenue * ([decimal]$Scenario.SpecialtySales[$period - 1] / [decimal]$baseSpecialtySales) * [decimal]$Scenario.SpecialtyPrice[$period - 1]
            $revenue = $upstreamRevenue + $energyRevenue + $chemicalRevenue + $specialtyRevenue

            $netIncome = $revenue * [decimal]$Scenario.NIMargin[$period - 1]
            $da = $revenue * [decimal]$Scenario.DARatio[$period - 1]
            $endingNwc = $revenue * [decimal]$Scenario.NWCRatio[$period - 1]
            $wcInvestment = $endingNwc - $openingNwc
            $otherReinvestment = $revenue * [decimal]$Scenario.OtherRatio[$period - 1]

            if ($period -lt 10) {
                $capex = $revenue * [decimal]$Scenario.CapexRatio[$period - 1]
            }
            else {
                $requiredNetInvestment = [decimal]$Scenario.TerminalGrowth * $openingInvestedCapital
                $capex = $da + $requiredNetInvestment - $wcInvestment - $otherReinvestment
            }

            $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
            $netBorrowing = [decimal]$Scenario.LenderShare * $netInvestment
            $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
            $endingPpe = $openingPpe + $capex - $da
            $endingOther = $openingOther + $otherReinvestment
            $endingDebt = $openingDebt + $netBorrowing
            $endingInvestedCapital = [decimal]$minimumOperatingCash + $endingPpe + $endingNwc + $endingOther
        }

        $pv = $ownerCash * $factor
        $explicitPv += $pv
        $rows += [pscustomobject]@{
            Period = $period
            EndDate = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Revenue = $revenue
            OwnerCash = $ownerCash
            Capex = $capex
            OtherReinvestment = $otherReinvestment
            DiscountFactor = $factor
            PresentValue = $pv
            InvestedCapital = $endingInvestedCapital
            Debt = $endingDebt
        }

        $openingNwc = $endingNwc
        $openingPpe = $endingPpe
        $openingOther = $endingOther
        $openingDebt = $endingDebt
        $openingInvestedCapital = $endingInvestedCapital
    }

    $row10 = $rows[9]
    if ($Scenario.ActivePeriods -lt 10) {
        $terminalOwnerCash = [decimal]0
        $terminalValue = [decimal]0
    }
    else {
        $terminalRevenue = [decimal]$row10.Revenue * ([decimal]1 + [decimal]$Scenario.TerminalGrowth)
        $terminalNetIncome = $terminalRevenue * [decimal]$Scenario.NIMargin[9]
        $terminalDa = $terminalRevenue * [decimal]$Scenario.DARatio[9]
        $terminalEndingNwc = $terminalRevenue * [decimal]$Scenario.NWCRatio[9]
        $terminalWcInvestment = $terminalEndingNwc - ([decimal]$row10.Revenue * [decimal]$Scenario.NWCRatio[9])
        $terminalOtherReinvestment = $terminalRevenue * [decimal]$Scenario.OtherRatio[9]
        $terminalNetInvestment = [decimal]$Scenario.TerminalGrowth * [decimal]$row10.InvestedCapital
        $terminalCapex = $terminalDa + $terminalNetInvestment - $terminalWcInvestment - $terminalOtherReinvestment
        $terminalNetBorrowing = [decimal]$Scenario.LenderShare * $terminalNetInvestment
        $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
        $terminalValue = $terminalOwnerCash / ($DiscountRate - [decimal]$Scenario.TerminalGrowth)
    }

    $terminalPv = $terminalValue * [decimal]$row10.DiscountFactor
    $unflooredEquity = $explicitPv + $terminalPv + $reviewExcessAssets
    $reportedEquity = if ($unflooredEquity -lt 0) { [decimal]0 } else { $unflooredEquity }
    $perShare = $reportedEquity / $reviewDilutedShares

    [pscustomobject]@{
        Id = $Scenario.Id
        Probability = [decimal]$Scenario.Probability
        Rows = $rows
        ExplicitPv = $explicitPv
        TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue
        TerminalPv = $terminalPv
        UnflooredEquity = $unflooredEquity
        PerShare = $perShare
    }
}

$reviewResults = @($scenarios | ForEach-Object { Get-ReviewScenario -Scenario $_ -DiscountRate $reviewRate })
$oldRate = [decimal]0.0908
$oldRateResults = @($scenarios | ForEach-Object { Get-ReviewScenario -Scenario $_ -DiscountRate $oldRate })
$expectedValues = [ordered]@{
    O1 = [decimal]160.704374
    O2 = [decimal]122.378768
    O3 = [decimal]76.364453
    O4 = [decimal]34.477801
    O5 = [decimal]83.480543
    O6 = [decimal]0
}

foreach ($result in $reviewResults) {
    if ((Get-ReviewAbsolute ($result.PerShare - $expectedValues[$result.Id])) -gt [decimal]0.000001) {
        throw "Independent valuation mismatch for $($result.Id): $($result.PerShare)"
    }
}

$expectedOldValues = [ordered]@{
    O1 = [decimal]165.860857
    O2 = [decimal]125.864546
    O3 = [decimal]78.274479
    O4 = [decimal]35.095946
    O5 = [decimal]85.945643
    O6 = [decimal]0
}
foreach ($result in $oldRateResults) {
    if ((Get-ReviewAbsolute ($result.PerShare - $expectedOldValues[$result.Id])) -gt [decimal]0.000001) {
        throw "Old-rate valuation mismatch for $($result.Id): $($result.PerShare)"
    }
}

$probabilitySum = [decimal]0
$weightedExact = [decimal]0
$weightedRounded = [decimal]0
$weightedOld = [decimal]0
foreach ($result in $reviewResults) {
    $probabilitySum += $result.Probability
    $weightedExact += $result.Probability * $result.PerShare
    $weightedRounded += $result.Probability * [decimal]::Round($result.PerShare, 2)
    $matchingOld = $oldRateResults | Where-Object Id -eq $result.Id
    $weightedOld += $result.Probability * [decimal]$matchingOld.PerShare
}
if ((Get-ReviewAbsolute ($probabilitySum - [decimal]1)) -gt [decimal]0.000000001) { throw 'Probability sum failed.' }
if ([decimal]::Round($weightedExact, 2) -ne [decimal]113.50) { throw 'Exact weighted value failed.' }
if ([decimal]::Round($weightedRounded, 2) -ne [decimal]113.50) { throw 'Rounded-table weighted value failed.' }

# Confirm every valuation changed by R1 is represented by a before/after row in
# the saved refute-stage change log, and that compare explicitly adopted none.
$refuteDocument = Get-Content "$PSScriptRoot\..\04-refute.md" -Raw
$compareDocument = Get-Content "$PSScriptRoot\..\05-compare.md" -Raw
$changeLogValues = [ordered]@{
    O1 = @('$165.86', '$160.70')
    O2 = @('$125.86', '$122.38')
    O3 = @('$78.27', '$76.36')
    O4 = @('$35.10', '$34.48')
    O5 = @('$85.95', '$83.48')
    O6 = @('$0.00', '$0.00')
}
foreach ($id in $changeLogValues.Keys) {
    $line = ($refuteDocument -split "`r?`n") | Where-Object { $_ -match "^\| R1 \| $id \|" }
    if (@($line).Count -ne 1) { throw "Missing or duplicated R1 change-log row for $id." }
    foreach ($amount in $changeLogValues[$id]) {
        if ($line -notmatch [regex]::Escape($amount)) { throw "Missing $amount in R1 change-log row for $id." }
    }
}
if ($compareDocument -notmatch 'No outside discrepancy was adopted') { throw 'Compare-stage no-change statement missing.' }

# Exhaustive partition audit. Each Boolean vector is assigned once by the
# ordered rule: solvency, sovereign rupture, transition displacement, core
# delivery, integrated conversion, residual core-asset path.
$partitionCounts = [ordered]@{ O1 = 0; O2 = 0; O3 = 0; O4 = 0; O5 = 0; O6 = 0 }
$assignmentCount = 0
foreach ($solvencyBreak in @($false, $true)) {
    foreach ($sovereignRupture in @($false, $true)) {
        foreach ($transitionDisplacement in @($false, $true)) {
            foreach ($coreDelivery in @($false, $true)) {
                foreach ($conversionPass in @($false, $true)) {
                    if ($solvencyBreak) { $assigned = 'O6' }
                    elseif ($sovereignRupture) { $assigned = 'O5' }
                    elseif ($transitionDisplacement) { $assigned = 'O4' }
                    elseif (-not $coreDelivery) { $assigned = 'O3' }
                    elseif ($conversionPass) { $assigned = 'O1' }
                    else { $assigned = 'O2' }
                    $partitionCounts[$assigned]++
                    $assignmentCount++
                }
            }
        }
    }
}
if ($assignmentCount -ne 32) { throw 'Partition coverage failed.' }
if (($partitionCounts.Values | Measure-Object -Sum).Sum -ne 32) { throw 'Partition exclusivity failed.' }

$jsonText = @'
[
  {
    "id": "O1",
    "name": "Integrated conversion",
    "description": "No solvency, sovereign, or transition break occurs; core assets and integrated conversion both pass, with Product Solutions and newer businesses becoming material owner-cash engines.",
    "probability": 0.24,
    "fair_value": 160.70
  },
  {
    "id": "O2",
    "name": "Core asset growth",
    "description": "No solvency, sovereign, or transition break occurs; core assets pass while integrated conversion fails, leaving growth led by hydrocarbons and existing integrated sites.",
    "probability": 0.43,
    "fair_value": 122.38
  },
  {
    "id": "O3",
    "name": "Execution dilution",
    "description": "No solvency, sovereign, or transition break occurs, but fewer than two core engines pass because execution, cost, liability, or project delays dilute delivery.",
    "probability": 0.23,
    "fair_value": 76.36
  },
  {
    "id": "O4",
    "name": "Transition displacement",
    "description": "Solvency and sovereign rupture are absent, but structural substitution or regulation strands material assets and replacement businesses restore less than half the lost owner cash.",
    "probability": 0.065,
    "fair_value": 34.48
  },
  {
    "id": "O5",
    "name": "Sovereign rupture",
    "description": "Solvency remains intact, but conflict, expropriation, sanctions, or forced fiscal change causes a qualifying sovereign loss of production, earnings, rights, or capacity.",
    "probability": 0.03,
    "fair_value": 83.48
  },
  {
    "id": "O6",
    "name": "Solvency break",
    "description": "A bankruptcy, qualifying distressed exchange, going-concern finding, or cancellation of the existing common equity triggers a solvency break and zero common recovery.",
    "probability": 0.005,
    "fair_value": 0.00
  }
]
'@

$parsedJson = @(($jsonText | ConvertFrom-Json) | ForEach-Object { $_ })
if ($parsedJson.Count -ne $reviewResults.Count) { throw 'JSON outcome count failed.' }
if (@($parsedJson.id | Sort-Object -Unique).Count -ne $parsedJson.Count) { throw 'JSON IDs are not unique.' }
$jsonProbabilitySum = [decimal]0
$jsonWeighted = [decimal]0
foreach ($item in $parsedJson) {
    if (($item.probability -is [string]) -or ($item.fair_value -is [string])) { throw 'JSON numeric field encoded as text.' }
    $matching = $reviewResults | Where-Object Id -eq $item.id
    if (@($matching).Count -ne 1) { throw "JSON ID mismatch: $($item.id)" }
    if ([decimal]$item.probability -ne [decimal]$matching.Probability) { throw "JSON probability mismatch: $($item.id)" }
    if ([decimal]$item.fair_value -ne [decimal]::Round([decimal]$matching.PerShare, 2)) { throw "JSON value mismatch: $($item.id)" }
    $jsonProbabilitySum += [decimal]$item.probability
    $jsonWeighted += [decimal]$item.probability * [decimal]$item.fair_value
}
if ((Get-ReviewAbsolute ($jsonProbabilitySum - [decimal]1)) -gt [decimal]0.000000001) { throw 'JSON probability sum failed.' }
if ([decimal]::Round($jsonWeighted, 2) -ne [decimal]113.50) { throw 'JSON weighted value failed.' }

'KNOWN_TEST'
'100 / (1 + 0.25) = {0:F6}' -f ([decimal]100 / ([decimal]1 + [decimal]0.25))
'CONSTANTS'
'Rate={0:P4}; Treasury={1:P4}; ERP={2:P4}; ValuationDate={3:yyyy-MM-dd}; Shares={4:F1}; ExcessAssets={5:F0}' -f $reviewRate, $treasury10Y, $impliedErp, $valuationDate, $reviewDilutedShares, $reviewExcessAssets
'DISCOUNT_FACTORS'
1..10 | ForEach-Object { 'P{0} {1:yyyy-MM-dd} {2:F12}' -f $_, $valuationDate.AddYears($_), (Get-ReviewDiscountFactor -Period $_ -Rate $reviewRate) }
'VALUATION_RECOMPUTATION'
foreach ($result in $reviewResults) {
    '{0} ExplicitPV={1:F6} TerminalOCF={2:F6} TerminalValue={3:F6} TerminalPV={4:F6} UnflooredEquity={5:F6} PerShare={6:F9}' -f $result.Id, $result.ExplicitPv, $result.TerminalOwnerCash, $result.TerminalValue, $result.TerminalPv, $result.UnflooredEquity, $result.PerShare
}
'R1_EFFECT_RECOMPUTATION'
foreach ($result in $reviewResults) {
    $matchingOld = $oldRateResults | Where-Object Id -eq $result.Id
    '{0} Old={1:F9} Corrected={2:F9} Effect={3:F9} EffectRounded={4:F2}' -f $result.Id, $matchingOld.PerShare, $result.PerShare, ($result.PerShare - $matchingOld.PerShare), ([decimal]::Round(($result.PerShare - $matchingOld.PerShare), 2))
}
'Weighted Old={0:F9} Corrected={1:F9} Effect={2:F9} EffectRounded={3:F2}' -f $weightedOld, $weightedExact, ($weightedExact - $weightedOld), ([decimal]::Round(($weightedExact - $weightedOld), 2))
'P1_CAPEX_COMPARATOR'
foreach ($result in $reviewResults) {
    $p1 = $result.Rows[0]
    '{0} PPE={1:F6} Other={2:F6} Combined={3:F6}' -f $result.Id, $p1.Capex, $p1.OtherReinvestment, ($p1.Capex + $p1.OtherReinvestment)
}
'AnnualizedQ3 PPE={0:F6} CashCapex={1:F6}' -f ([decimal]7178 * [decimal]4), ([decimal]7002 * [decimal]4)
'TABLE_CHECKS'
'ProbabilitySum={0:F12}; WeightedExact={1:F9}; WeightedRoundedTable={2:F9}; BothRounded={3:F2}' -f $probabilitySum, $weightedExact, $weightedRounded, ([decimal]::Round($weightedExact, 2))
'CHANGE_LOG_CHECKS'
'R1 outcome rows=6; Compare adopted changes=0'
'PARTITION_CHECKS'
'Vectors={0}; {1}' -f $assignmentCount, (($partitionCounts.GetEnumerator() | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join '; ')
'JSON_CHECKS'
'Parsed={0}; UniqueIds={1}; ProbabilitySum={2:F12}; Weighted={3:F9}; Rounded={4:F2}' -f $parsedJson.Count, @($parsedJson.id | Sort-Object -Unique).Count, $jsonProbabilitySum, $jsonWeighted, ([decimal]::Round($jsonWeighted, 2))
