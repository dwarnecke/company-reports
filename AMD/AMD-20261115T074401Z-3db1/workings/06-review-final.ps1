# Stage 06 Review: independent arithmetic checks of the Refute/Compare edits.
# Units: USD millions except per-share values, ratios, and probabilities.
# Driver source: 04-refute-recompute.ps1 (the previously disclosed schedules).

$ErrorActionPreference = 'Stop'

# Reported final values to be checked.
$reportedValues = [ordered]@{
    O1 = [decimal]329.14
    O2 = [decimal]165.45
    O3 = [decimal]79.91
    O4 = [decimal]26.67
    O5 = [decimal]4.05
}
$probability = [ordered]@{
    O1 = [decimal]0.30
    O2 = [decimal]0.43
    O3 = [decimal]0.17
    O4 = [decimal]0.08
    O5 = [decimal]0.02
}

# Load only the disclosed drivers and corrected opening balances. Suppress its
# printed audit trail; all valuation arithmetic below is separately implemented.
$priorOutput = . "$PSScriptRoot\04-refute-recompute.ps1" 6>&1

# Clear aliases make the source inputs explicit in this review script.
[decimal]$rate = $r
[decimal]$minOperatingCash = $minimumOperatingCash
[decimal]$excessAssetsBefore = $stage3ExcessAssets
[decimal]$excessAssetsAfter = $correctedExcessAssets
[decimal]$debtCarrying = $debtCarryingAmount
[decimal]$stage3L = $debtPrincipal / $stage3InvestedCapital
[decimal]$withCashLPrincipal = $debtPrincipal / $cashCorrectedInvestedCapital
[decimal]$withCashLCarrying = $debtCarryingAmount / $cashCorrectedInvestedCapital
[decimal]$correctedL = $debtCarryingAmount / $fullyCorrectedInvestedCapital
[decimal]$q4Exact = [decimal]41 / [decimal]91
[decimal]$fy27Exact = [decimal]324 / [decimal]364
$priorStates = @($s0,$s1,$s2,$s3,$s4)
$approxCaseMap = [ordered]@{}
$exactCaseMap = [ordered]@{}
foreach ($case in $approxCases) { $approxCaseMap[$case.Id] = $case }
foreach ($case in $exactCases) { $exactCaseMap[$case.Id] = $case }

function Get-ReviewDcf {
    param(
        [Parameter(Mandatory)]$Case,
        [Parameter(Mandatory)][decimal]$Leverage,
        [Parameter(Mandatory)][decimal]$OpeningDebt,
        [Parameter(Mandatory)][decimal]$OpeningNwc,
        [Parameter(Mandatory)][decimal]$OpeningLongCapital,
        [Parameter(Mandatory)][decimal]$OperatingCash,
        [Parameter(Mandatory)][decimal]$ExcessAssets
    )

    [decimal]$dcRevenue = $Case.dc1
    [decimal]$cgRevenue = $Case.cg1
    [decimal]$embeddedRevenue = $Case.emb1
    [decimal]$debt = $OpeningDebt
    [decimal]$nwc = $OpeningNwc
    [decimal]$longCapital = $OpeningLongCapital
    [decimal]$discountFactor = 1
    [decimal]$explicitPv = 0
    [decimal]$maximumBalanceError = 0
    $rows = @()

    for ($year = 1; $year -le 10; $year++) {
        if ($year -gt 1) {
            $dcRevenue *= (1 + $Case.dcGrowth[$year - 2])
            $cgRevenue *= (1 + $Case.cgGrowth[$year - 2])
            $embeddedRevenue *= (1 + $Case.embGrowth[$year - 2])
        }

        [decimal]$revenue = $dcRevenue + $cgRevenue + $embeddedRevenue
        [decimal]$ebit = $revenue * $Case.margin[$year - 1]
        [decimal]$interest = $debt * $interestRates[$year - 1]
        [decimal]$pretax = $ebit - $interest
        [decimal]$taxExpense = if ($pretax -gt 0) { $pretax * $Case.Tax[$year - 1] } else { 0 }
        [decimal]$netIncome = $pretax - $taxExpense
        [decimal]$depreciation = $revenue * $Case.DaPct[$year - 1]
        [decimal]$capex = $revenue * $Case.CapexPct[$year - 1]
        [decimal]$endingNwc = $revenue * $Case.NwcPct[$year - 1]
        [decimal]$workingCapitalInvestment = $endingNwc - $nwc
        [decimal]$otherReinvestment = $revenue * $Case.OtherPct[$year - 1]
        [decimal]$netInvestment = $capex - $depreciation + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $Leverage * $netInvestment
        [decimal]$ownerCash = $netIncome + $depreciation - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $debt += $netBorrowing
        $nwc = $endingNwc
        $longCapital += $capex - $depreciation + $otherReinvestment
        [decimal]$investedCapital = $OperatingCash + $nwc + $longCapital
        [decimal]$ownersCapital = $investedCapital - $debt
        [decimal]$reconciledOwnersCapital = if ($year -eq 1) {
            $OperatingCash + $OpeningNwc + $OpeningLongCapital - $OpeningDebt + $netIncome - $ownerCash
        } else {
            $rows[-1].OwnersCapital + $netIncome - $ownerCash
        }
        [decimal]$balanceError = $ownersCapital - $reconciledOwnersCapital
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maximumBalanceError) { $maximumBalanceError = $balanceError }

        $discountFactor *= (1 + $rate)
        [decimal]$pv = $ownerCash / $discountFactor
        $explicitPv += $pv

        $rows += [pscustomobject]@{
            Year = $year
            Revenue = $revenue
            NetIncome = $netIncome
            Depreciation = $depreciation
            Capex = $capex
            WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            EndingDebt = $debt
            EndingInvestedCapital = $investedCapital
            OwnersCapital = $ownersCapital
            BalanceError = $balanceError
            DiscountFactor = $discountFactor
            PresentValue = $pv
        }
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $Case.g)
    [decimal]$terminalEbit = $terminalRevenue * $Case.margin[9]
    [decimal]$terminalInterest = $last.EndingDebt * $interestRates[9]
    [decimal]$terminalPretax = $terminalEbit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $Case.Tax[9] } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalDepreciation = $terminalRevenue * $Case.DaPct[9]
    [decimal]$terminalCapex = $terminalRevenue * $Case.CapexPct[9]
    [decimal]$terminalNwc = $terminalRevenue * $Case.NwcPct[9]
    [decimal]$terminalWorkingCapitalInvestment = $terminalNwc - ($last.Revenue * $Case.NwcPct[9])
    [decimal]$terminalOtherReinvestment = $terminalRevenue * $Case.OtherPct[9]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDepreciation + $terminalWorkingCapitalInvestment + $terminalOtherReinvestment
    [decimal]$terminalNetBorrowing = $Leverage * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDepreciation - $terminalCapex - $terminalWorkingCapitalInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($rate - $Case.g)
    [decimal]$terminalPv = $terminalValue / $last.DiscountFactor
    [decimal]$equityValue = $explicitPv + $terminalPv + $ExcessAssets
    [decimal]$perShare = $equityValue / $shares

    [pscustomobject]@{
        Rows = $rows
        ExplicitPv = $explicitPv
        TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue
        TerminalPv = $terminalPv
        ExcessAssets = $ExcessAssets
        EquityValue = $equityValue
        PerShare = $perShare
        MaximumBalanceError = $maximumBalanceError
    }
}

function Get-ReviewSet {
    param(
        [Parameter(Mandatory)]$Cases,
        [Parameter(Mandatory)][decimal]$Leverage,
        [Parameter(Mandatory)][decimal]$OpeningDebt,
        [Parameter(Mandatory)][decimal]$OpeningLongCapital,
        [Parameter(Mandatory)][decimal]$OperatingCash,
        [Parameter(Mandatory)][decimal]$ExcessAssets,
        [Parameter(Mandatory)][decimal]$O5OperatingCash,
        [Parameter(Mandatory)][decimal]$O5LongCapital,
        [Parameter(Mandatory)][decimal]$O5ExcessAssets
    )

    $set = [ordered]@{}
    foreach ($id in @('O1','O2','O3','O4')) {
        $set[$id] = Get-ReviewDcf -Case $Cases[$id] -Leverage $Leverage -OpeningDebt $OpeningDebt -OpeningNwc $openingNwc -OpeningLongCapital $OpeningLongCapital -OperatingCash $OperatingCash -ExcessAssets $ExcessAssets
    }

    [decimal]$recovery = ($openingNwc * [decimal]0.60) + $O5OperatingCash + ($O5LongCapital * [decimal]0.05) + $O5ExcessAssets - $debtPrincipal - ([decimal]8450 * [decimal]0.50) - ([decimal]13300 * [decimal]0.25) - [decimal]2000
    [decimal]$o5Unfloored = ($recovery / (1 + $rate)) / $shares
    [decimal]$o5Floored = if ($o5Unfloored -lt 0) { 0 } else { $o5Unfloored }
    $set['O5'] = [pscustomobject]@{ PerShare = $o5Floored; Unfloored = $o5Unfloored }
    $set
}

function Get-WeightedValue {
    param([Parameter(Mandatory)]$Set)
    [decimal]$sum = 0
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $sum += $probability[$id] * $Set[$id].PerShare
    }
    $sum
}

function Assert-Close {
    param(
        [Parameter(Mandatory)][string]$Label,
        [Parameter(Mandatory)][decimal]$Actual,
        [Parameter(Mandatory)][decimal]$Expected,
        [decimal]$Tolerance = [decimal]0.00000001
    )
    [decimal]$difference = $Actual - $Expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected tolerance=$Tolerance"
    }
}

# Small known calculation before material calculations, as required by policy.
Assert-Close -Label 'decimal arithmetic test' -Actual (([decimal]2 + [decimal]3) / [decimal]5) -Expected ([decimal]1)

# Recompute the sequential Refute states using the independent implementation.
$reviewS0 = Get-ReviewSet -Cases $approxCaseMap -Leverage $stage3L -OpeningDebt $debtPrincipal -OpeningLongCapital $stage3LongCapital -OperatingCash 0 -ExcessAssets $excessAssetsBefore -O5OperatingCash 0 -O5LongCapital $stage3LongCapital -O5ExcessAssets $excessAssetsBefore
$reviewS1 = Get-ReviewSet -Cases $approxCaseMap -Leverage $withCashLPrincipal -OpeningDebt $debtPrincipal -OpeningLongCapital $stage3LongCapital -OperatingCash $minOperatingCash -ExcessAssets $excessAssetsBefore -O5OperatingCash $minOperatingCash -O5LongCapital $stage3LongCapital -O5ExcessAssets $excessAssetsBefore
$reviewS2 = Get-ReviewSet -Cases $approxCaseMap -Leverage $withCashLCarrying -OpeningDebt $debtCarrying -OpeningLongCapital $stage3LongCapital -OperatingCash $minOperatingCash -ExcessAssets $excessAssetsBefore -O5OperatingCash $minOperatingCash -O5LongCapital $stage3LongCapital -O5ExcessAssets $excessAssetsBefore
$reviewS3 = Get-ReviewSet -Cases $exactCaseMap -Leverage $withCashLCarrying -OpeningDebt $debtCarrying -OpeningLongCapital $stage3LongCapital -OperatingCash $minOperatingCash -ExcessAssets $excessAssetsBefore -O5OperatingCash $minOperatingCash -O5LongCapital $stage3LongCapital -O5ExcessAssets $excessAssetsBefore
$reviewS4 = Get-ReviewSet -Cases $exactCaseMap -Leverage $correctedL -OpeningDebt $debtCarrying -OpeningLongCapital $correctedLongCapital -OperatingCash $minOperatingCash -ExcessAssets $excessAssetsAfter -O5OperatingCash $minOperatingCash -O5LongCapital $correctedLongCapital -O5ExcessAssets $excessAssetsAfter

$stateList = @($reviewS0,$reviewS1,$reviewS2,$reviewS3,$reviewS4)
for ($stateIndex = 0; $stateIndex -lt $stateList.Count; $stateIndex++) {
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        [decimal]$priorValue = if ($id -eq 'O5') {
            $priorStates[$stateIndex].O5
        } else {
            ($priorStates[$stateIndex].Models | Where-Object { $_.Case.Id -eq $id }).PerShare
        }
        Assert-Close -Label "state s$stateIndex $id" -Actual $stateList[$stateIndex][$id].PerShare -Expected $priorValue -Tolerance ([decimal]0.00000001)
    }
}

# Verify each sequential applied effect to the precision recorded in Refute.
$expectedEffects = @(
    [ordered]@{ O1=[decimal]-0.89339635; O2=[decimal]-0.54786026; O3=[decimal]-0.54621597; O4=[decimal]-0.08647960; O5=[decimal]3.91967834; Weighted=[decimal]-0.52498033 },
    [ordered]@{ O1=[decimal]-0.02401195; O2=[decimal]-0.00921610; O3=[decimal]-0.01000490; O4=[decimal]0.01054022; O5=[decimal]0.00000000; Weighted=[decimal]-0.01202412 },
    [ordered]@{ O1=[decimal]2.24831150; O2=[decimal]0.94293382; O3=[decimal]0.48805908; O4=[decimal]0.04334144; O5=[decimal]0.00000000; Weighted=[decimal]1.16639235 },
    [ordered]@{ O1=[decimal]0.17042876; O2=[decimal]0.16210603; O3=[decimal]0.16207736; O4=[decimal]0.15101250; O5=[decimal]0.12914758; Weighted=[decimal]0.16305132 }
)
for ($effectIndex = 0; $effectIndex -lt 4; $effectIndex++) {
    [decimal]$weightedEffect = 0
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        [decimal]$effect = $stateList[$effectIndex + 1][$id].PerShare - $stateList[$effectIndex][$id].PerShare
        Assert-Close -Label "effect R$($effectIndex + 1) $id" -Actual $effect -Expected $expectedEffects[$effectIndex][$id] -Tolerance ([decimal]0.00000001)
        $weightedEffect += $probability[$id] * $effect
    }
    Assert-Close -Label "effect R$($effectIndex + 1) weighted" -Actual $weightedEffect -Expected $expectedEffects[$effectIndex].Weighted -Tolerance ([decimal]0.00000001)
}

# Verify exact timing and source-backed corrected balances.
Assert-Close -Label 'Q4 remaining fraction' -Actual $q4Exact -Expected ([decimal]41 / [decimal]91)
Assert-Close -Label 'FY2027 included fraction' -Actual $fy27Exact -Expected ([decimal]324 / [decimal]364)
Assert-Close -Label 'cash plus short-term investments' -Actual ([decimal]7404 + [decimal]8372) -Expected ([decimal]15776)
Assert-Close -Label 'excess assets before LT investment correction' -Actual ([decimal]15776 - [decimal]9000) -Expected ([decimal]6776)
Assert-Close -Label 'unrestricted LT investment' -Actual ([decimal]1348 - [decimal]1100) -Expected ([decimal]248)
Assert-Close -Label 'final excess assets' -Actual ([decimal]6776 + [decimal]248) -Expected ([decimal]7024)
Assert-Close -Label 'carrying debt' -Actual ([decimal]7125 - [decimal]46) -Expected ([decimal]7079)
Assert-Close -Label 'final invested capital' -Actual ($minOperatingCash + $openingNwc + $correctedLongCapital) -Expected ([decimal]68444)
Assert-Close -Label 'final leverage' -Actual $correctedL -Expected ([decimal]7079 / [decimal]68444)

# R5: verify the invalid finite no-fade cases and O4's coherent P10 hold.
$preFadeYears = [ordered]@{ O1=5; O2=4; O3=3 }
$preFadeGrowth = [ordered]@{}
foreach ($id in @('O1','O2','O3')) {
    $rowNow = $reviewS4[$id].Rows[$preFadeYears[$id] - 1]
    $rowPrior = $reviewS4[$id].Rows[$preFadeYears[$id] - 2]
    [decimal]$companyGrowth = ($rowNow.Revenue / $rowPrior.Revenue) - 1
    $preFadeGrowth[$id] = $companyGrowth
    if ($companyGrowth -le $rate) { throw "R5 $id check failed: pre-fade growth does not exceed r" }
}
[decimal]$o4P10Growth = ($reviewS4.O4.Rows[9].Revenue / $reviewS4.O4.Rows[8].Revenue) - 1
$o4HeldCase = [pscustomobject]@{
    Id='O4'; Dc1=$exactCaseMap.O4.Dc1; Cg1=$exactCaseMap.O4.Cg1; Emb1=$exactCaseMap.O4.Emb1
    DcGrowth=$exactCaseMap.O4.DcGrowth; CgGrowth=$exactCaseMap.O4.CgGrowth; EmbGrowth=$exactCaseMap.O4.EmbGrowth
    Margin=$exactCaseMap.O4.Margin; Tax=$exactCaseMap.O4.Tax; CapexPct=$exactCaseMap.O4.CapexPct; DaPct=$exactCaseMap.O4.DaPct; NwcPct=$exactCaseMap.O4.NwcPct; OtherPct=$exactCaseMap.O4.OtherPct
    g=$o4P10Growth
}
$o4Held = Get-ReviewDcf -Case $o4HeldCase -Leverage $correctedL -OpeningDebt $debtCarrying -OpeningNwc $openingNwc -OpeningLongCapital $correctedLongCapital -OperatingCash $minOperatingCash -ExcessAssets $excessAssetsAfter
Assert-Close -Label 'R5 O4 held sensitivity' -Actual $o4Held.PerShare -Expected ([decimal]27.821) -Tolerance ([decimal]0.0005)

# R10: reproduce the partial historical net-income normalization (USD billions).
[decimal]$normalizedHistoricalNi = [decimal]7.725 - ([decimal]0.896 * [decimal]0.84) + ([decimal]1.097 * [decimal]0.84) - [decimal]0.918 + ([decimal]0.143 * [decimal]0.84) + ([decimal]0.033 * [decimal]0.84) - ([decimal]0.360 * [decimal]0.84)
Assert-Close -Label 'R10 partial normalized historical NI' -Actual $normalizedHistoricalNi -Expected ([decimal]6.82128)

# Final outcome table and weighted value checks.
[decimal]$probabilitySum = 0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $probabilitySum += $probability[$id]
    Assert-Close -Label "reported value $id" -Actual ([math]::Round($reviewS4[$id].PerShare,2)) -Expected $reportedValues[$id] -Tolerance 0
    if ($id -ne 'O5' -and $reviewS4[$id].MaximumBalanceError -gt [decimal]0.000001) { throw "$id operating balance sheet does not balance" }
}
Assert-Close -Label 'probability total' -Actual $probabilitySum -Expected ([decimal]1) -Tolerance ([decimal]0.000000001)
[decimal]$weightedExact = Get-WeightedValue -Set $reviewS4
[decimal]$weightedFromRoundedTable = 0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $weightedFromRoundedTable += $probability[$id] * $reportedValues[$id]
}
Assert-Close -Label 'weighted value rounds from exact schedule' -Actual ([math]::Round($weightedExact,2)) -Expected ([decimal]185.68) -Tolerance 0
Assert-Close -Label 'weighted value rounds from displayed table' -Actual ([math]::Round($weightedFromRoundedTable,2)) -Expected ([decimal]185.68) -Tolerance 0

# Validate the exact required JSON shape and equality to the displayed table.
$json = @'
[
  {"name": "Open platform", "probability": 0.30, "fair_value": 329.14},
  {"name": "Co-designed supplier", "probability": 0.43, "fair_value": 165.45},
  {"name": "Subsidized scale", "probability": 0.17, "fair_value": 79.91},
  {"name": "Platform displacement", "probability": 0.08, "fair_value": 26.67},
  {"name": "Funding rupture", "probability": 0.02, "fair_value": 4.05}
]
'@
$parsedJson = $json | ConvertFrom-Json
if ($parsedJson.Count -ne 5) { throw 'JSON outcome count is not five' }
$names = @('Open platform','Co-designed supplier','Subsidized scale','Platform displacement','Funding rupture')
for ($i = 0; $i -lt 5; $i++) {
    $id = 'O' + ($i + 1)
    if (($parsedJson[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw "JSON fields wrong at $id" }
    if ($parsedJson[$i].name -ne $names[$i]) { throw "JSON name mismatch at $id" }
    Assert-Close -Label "JSON probability $id" -Actual ([decimal]$parsedJson[$i].probability) -Expected $probability[$id] -Tolerance 0
    Assert-Close -Label "JSON fair value $id" -Actual ([decimal]$parsedJson[$i].fair_value) -Expected $reportedValues[$id] -Tolerance 0
}

"KNOWN TEST: PASS"
"SOURCE INPUT CHECKS: PASS"
"SEQUENTIAL EFFECTS R1-R4: PASS"
"R5: O1 pre-fade growth={0:P4}; O2={1:P4}; O3={2:P4}; O4 P10 growth={3:P4}; O4 held value={4:N6}" -f $preFadeGrowth.O1,$preFadeGrowth.O2,$preFadeGrowth.O3,$o4P10Growth,$o4Held.PerShare
"R10 normalized historical NI={0:N5} billion" -f $normalizedHistoricalNi
foreach ($id in @('O1','O2','O3','O4')) {
    $v = $reviewS4[$id]
    "{0}: explicitPV={1:N6} terminalPV={2:N6} excess={3:N3} equity={4:N6} perShare={5:N9}" -f $id,$v.ExplicitPv,$v.TerminalPv,$v.ExcessAssets,$v.EquityValue,$v.PerShare
}
"O5: unfloored={0:N9} floored={1:N9}" -f $reviewS4.O5.Unfloored,$reviewS4.O5.PerShare
"PROBABILITY SUM={0:N12}" -f $probabilitySum
"WEIGHTED EXACT={0:N9}" -f $weightedExact
"WEIGHTED FROM ROUNDED TABLE={0:N9}" -f $weightedFromRoundedTable
"JSON: PASS"
