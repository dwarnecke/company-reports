# ADNT review-stage final audit
# Valuation date: 2026-11-10
# Units: USD millions except per-share values and ratios.
#
# Purpose:
#   1. Independently re-run the Refute-stage R1 pre-fade correction.
#   2. Independently re-run the Refute-stage R2 W5 end-P5 timing correction.
#   3. Validate the final probabilities, exact outcome values, weighted value,
#      partition flags, change-log coverage, and handoff JSON.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$reviewSmoke = [decimal]1 / [decimal]8
if ($reviewSmoke -ne [decimal]0.125) { throw 'Decimal arithmetic smoke test failed.' }

# Load the published driver objects and original model results, suppressing report output.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function Get-ReviewDiscountFactor([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    for ($i = 1; $i -le $Period; $i++) { $factor *= ([decimal]1 + $Rate) }
    return $factor
}

function Invoke-ReviewDCF($Scenario, [switch]$HoldPeriod5Ratios) {
    $rows = @()
    $americasRevenue = $startingAmericasRevenue
    $emeaRevenue = $startingEmeaRevenue
    $asiaRevenue = $startingAsiaRevenue
    $openingDebt = $debt
    $nwc = $initialTradeNwc
    $depreciableAssets = $initialDepreciableAssets
    $otherOperatingCapital = $initialOtherOperatingCapital
    $pvExplicit = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $ratioIndex = if ($HoldPeriod5Ratios -and $i -ge 5) { 4 } else { $i }
        $americasRevenue *= ([decimal]1 + [decimal]$Scenario.AmericasGrowth[$i])
        $emeaRevenue *= ([decimal]1 + [decimal]$Scenario.EmeaGrowth[$i])
        $asiaRevenue *= ([decimal]1 + [decimal]$Scenario.AsiaGrowth[$i])
        $grossRevenue = $americasRevenue + $emeaRevenue + $asiaRevenue
        $revenue = $grossRevenue - [decimal]0.006 * $grossRevenue

        $americasEbitda = $americasRevenue * [decimal]$Scenario.AmericasMargin[$ratioIndex]
        $emeaEbitda = $emeaRevenue * [decimal]$Scenario.EmeaMargin[$ratioIndex]
        $asiaEbitda = $asiaRevenue * [decimal]$Scenario.AsiaMargin[$ratioIndex]
        $ebitda = $americasEbitda + $emeaEbitda + $asiaEbitda - [decimal]0.006 * $revenue
        $da = $revenue * [decimal]$Scenario.DandARatio[$ratioIndex]
        $capex = $revenue * [decimal]$Scenario.CapexRatio[$ratioIndex]
        $sbc = $revenue * [decimal]0.0023
        $restructuring = [decimal]$Scenario.Restructuring[$i]
        $interest = $openingDebt * [decimal]$Scenario.InterestRate[$i]
        $ebit = $ebitda - $da - $sbc - $restructuring
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * [decimal]$Scenario.TaxRate[$ratioIndex] } else { [decimal]0 }
        $nci = [math]::Max([decimal]0, $asiaEbitda * [decimal]$Scenario.NciClaimRatio[$ratioIndex])
        $netIncomeCommon = $pretax - $tax - $nci

        $endingNwc = $revenue * $tradeNwcRatio
        $wcInvestment = $endingNwc - $nwc
        $otherReinvestment = $revenue * [decimal]$Scenario.OtherReinvestmentRatio[$ratioIndex]
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = [decimal]$Scenario.LeverageShare[$i] * $netInvestment
        $ownerCash = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $depreciableAssets += $capex - $da
        $otherOperatingCapital += $otherReinvestment
        $nwc = $endingNwc
        $investedCapital = $minimumOperatingCash + $nwc + $depreciableAssets + $otherOperatingCapital
        $closingDebt = $openingDebt + $netBorrowing
        $discountFactor = Get-ReviewDiscountFactor -Rate $r -Period ($i + 1)
        $pv = $ownerCash / $discountFactor
        $pvExplicit += $pv
        $ebitdaMargin = $ebitda / $revenue
        $ownerCashMargin = $ownerCash / $revenue
        $renewalPass = if ($Scenario.LaunchFlag[$i] -eq 1 -and $ebitdaMargin -ge [decimal]0.065 -and
            $ownerCashMargin -ge [decimal]0.020 -and [decimal]$Scenario.EmeaMargin[$ratioIndex] -ge [decimal]0.040) { 1 } else { 0 }
        $erosionPass = if ($Scenario.ShrinkFlag[$i] -eq 1 -and $ebitdaMargin -le [decimal]0.052 -and
            $ownerCashMargin -le [decimal]0.005 -and $restructuring -ge [decimal]60) { 1 } else { 0 }

        $rows += [pscustomobject]@{
            Period = $i + 1
            EndDate = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            Revenue = $revenue
            Ebitda = $ebitda
            DandA = $da
            Capex = $capex
            NetIncomeCommon = $netIncomeCommon
            WcInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            DiscountFactor = $discountFactor
            PresentValue = $pv
            AsiaEbitda = $asiaEbitda
            EndingNwc = $endingNwc
            ClosingDebt = $closingDebt
            InvestedCapital = $investedCapital
            RenewalPass = $renewalPass
            ErosionPass = $erosionPass
            TransactionFlag = [int]$Scenario.TransactionFlag[$i]
            CreditEventFlag = [int]$Scenario.CreditEventFlag[$i]
        }
        $openingDebt = $closingDebt
    }

    # R1 requires the terminal calculation to use P5 ratios when the explicit
    # sensitivity holds P5 ratios during P6-P10.
    $terminalIndex = if ($HoldPeriod5Ratios) { 4 } else { 9 }
    $last = $rows[-1]
    $g = [decimal]$Scenario.TerminalGrowth
    $terminalRevenue = [decimal]$last.Revenue * ([decimal]1 + $g)
    $terminalEbitda = $terminalRevenue * ([decimal]$last.Ebitda / [decimal]$last.Revenue)
    $terminalDa = $terminalRevenue * [decimal]$Scenario.DandARatio[$terminalIndex]
    $terminalCapex = $terminalRevenue * [decimal]$Scenario.CapexRatio[$terminalIndex]
    $terminalSbc = $terminalRevenue * [decimal]0.0023
    $terminalRestructuring = [decimal]$Scenario.Restructuring[9] * ([decimal]1 + $g)
    $terminalEbit = $terminalEbitda - $terminalDa - $terminalSbc - $terminalRestructuring
    $terminalInterest = [decimal]$last.ClosingDebt * [decimal]$Scenario.InterestRate[9]
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]$Scenario.TaxRate[$terminalIndex] } else { [decimal]0 }
    $terminalAsiaEbitda = [decimal]$last.AsiaEbitda * ([decimal]1 + $g)
    $terminalNci = [math]::Max([decimal]0, $terminalAsiaEbitda * [decimal]$Scenario.NciClaimRatio[$terminalIndex])
    $terminalNetIncomeCommon = $terminalPretax - $terminalTax - $terminalNci
    $terminalNwc = $terminalRevenue * $tradeNwcRatio
    $terminalWcInvestment = $terminalNwc - [decimal]$last.EndingNwc
    $terminalOtherReinvestment = $terminalRevenue * [decimal]$Scenario.OtherReinvestmentRatio[$terminalIndex]
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOtherReinvestment
    $terminalNetBorrowing = [decimal]$Scenario.LeverageShare[$terminalIndex] * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncomeCommon + $terminalDa - $terminalCapex - $terminalWcInvestment -
        $terminalOtherReinvestment + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $g)
    $terminalPv = $terminalValue / [decimal]$last.DiscountFactor
    $equityValue = $pvExplicit + $terminalPv + $excessCash
    $perShareUnfloored = $equityValue / $shares

    [pscustomobject]@{
        Scenario = $Scenario
        Rows = $rows
        PvExplicit = $pvExplicit
        TerminalValue = $terminalValue
        TerminalPv = $terminalPv
        EquityValue = $equityValue
        PerShareUnfloored = $perShareUnfloored
        PerShare = if ($perShareUnfloored -lt 0) { [decimal]0 } else { $perShareUnfloored }
    }
}

function Invoke-ReviewW4($W2Model) {
    $pvPreEvent = [decimal]0
    foreach ($row in $W2Model.Rows | Where-Object { $_.Period -le 4 }) { $pvPreEvent += [decimal]$row.PresentValue }
    $df4 = [decimal]$W2Model.Rows[3].DiscountFactor
    $considerationAtP4 = [decimal]0
    foreach ($row in $W2Model.Rows | Where-Object { $_.Period -ge 5 }) {
        $considerationAtP4 += [decimal]$row.OwnerCash / ([decimal]$row.DiscountFactor / $df4)
    }
    $considerationAtP4 += [decimal]$W2Model.TerminalValue / ([decimal]$W2Model.Rows[-1].DiscountFactor / $df4)
    $pvConsideration = $considerationAtP4 / $df4
    $equityValue = $pvPreEvent + $pvConsideration + $excessCash
    [pscustomobject]@{
        ConsiderationAtP4 = $considerationAtP4
        PerShare = $equityValue / $shares
    }
}

function Invoke-ReviewW5($OperatingModel, [int]$IncludeThroughPeriod) {
    $pvPreEvent = [decimal]0
    foreach ($row in $OperatingModel.Rows | Where-Object { $_.Period -le $IncludeThroughPeriod }) {
        $pvPreEvent += [decimal]$row.PresentValue
    }
    $recoveryAtP5 = [decimal]0
    $recoveryPv = $recoveryAtP5 / (Get-ReviewDiscountFactor -Rate $r -Period 5)
    $equityValue = $pvPreEvent + $recoveryPv + $excessCash
    $unfloored = $equityValue / $shares
    [pscustomobject]@{
        IncludedThroughPeriod = $IncludeThroughPeriod
        PvPreEvent = $pvPreEvent
        RecoveryAtP5 = $recoveryAtP5
        RecoveryPv = $recoveryPv
        EquityValue = $equityValue
        PerShareUnfloored = $unfloored
        PerShare = if ($unfloored -lt 0) { [decimal]0 } else { $unfloored }
    }
}

$reviewW1 = Invoke-ReviewDCF $W1
$reviewW2 = Invoke-ReviewDCF $W2
$reviewW3 = Invoke-ReviewDCF $W3
$reviewW4 = Invoke-ReviewW4 $reviewW2
$reviewW5Operating = Invoke-ReviewDCF $W5Operating
$reviewW5Before = Invoke-ReviewW5 $reviewW5Operating 4
$reviewW5After = Invoke-ReviewW5 $reviewW5Operating 5

$reviewPreFadeW1 = Invoke-ReviewDCF $W1 -HoldPeriod5Ratios
$reviewPreFadeW2 = Invoke-ReviewDCF $W2 -HoldPeriod5Ratios
$reviewPreFadeW3 = Invoke-ReviewDCF $W3 -HoldPeriod5Ratios

$outcomes = @(
    [pscustomobject]@{ id='W1'; name='Localized Renewal'; probability=[decimal]0.23; per_share_value=[decimal]$reviewW1.PerShare },
    [pscustomobject]@{ id='W2'; name='Incumbent Balance'; probability=[decimal]0.45; per_share_value=[decimal]$reviewW2.PerShare },
    [pscustomobject]@{ id='W3'; name='Footprint Erosion'; probability=[decimal]0.21; per_share_value=[decimal]$reviewW3.PerShare },
    [pscustomobject]@{ id='W4'; name='Strategic Combination'; probability=[decimal]0.08; per_share_value=[decimal]$reviewW4.PerShare },
    [pscustomobject]@{ id='W5'; name='Creditor Reset'; probability=[decimal]0.03; per_share_value=[decimal]$reviewW5After.PerShare }
)

$probabilitySum = [decimal]0
$weightedFairValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += [decimal]$outcome.probability
    $weightedFairValue += [decimal]$outcome.probability * [decimal]$outcome.per_share_value
}
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw 'Probability sum failed.' }
if (($outcomes.id | Select-Object -Unique).Count -ne $outcomes.Count) { throw 'Outcome IDs are not unique.' }
if ($outcomes.Count -ne 5) { throw 'Outcome count failed.' }

# Validate the unchanged partition using the representative schedules.
$partitionChecks = [ordered]@{
    W1FinalPass = ($reviewW1.Rows[8].RenewalPass -eq 1 -and $reviewW1.Rows[9].RenewalPass -eq 1)
    W2Residual = ($reviewW2.Rows[8].RenewalPass -eq 0 -and $reviewW2.Rows[9].RenewalPass -eq 0 -and
        $reviewW2.Rows[8].ErosionPass -eq 0 -and $reviewW2.Rows[9].ErosionPass -eq 0)
    W3FinalPass = ($reviewW3.Rows[8].ErosionPass -eq 1 -and $reviewW3.Rows[9].ErosionPass -eq 1)
    W4EventP4 = ($reviewW4.ConsiderationAtP4 -ne 0)
    W5EventP5 = ($reviewW5Operating.Rows[4].CreditEventFlag -eq 1)
}
foreach ($check in $partitionChecks.GetEnumerator()) {
    if (-not $check.Value) { throw "Partition schedule check failed: $($check.Key)" }
}

# Reproduce applied corrections and change-log entries.
$r1W1Effect = $reviewPreFadeW1.PerShare - [decimal]$modelsPreFade.W1.PerShare
$r1W2Effect = $reviewPreFadeW2.PerShare - [decimal]$modelsPreFade.W2.PerShare
$r1W3Effect = $reviewPreFadeW3.PerShare - [decimal]$modelsPreFade.W3.PerShare
$r2Effect = $reviewW5After.PerShareUnfloored - $reviewW5Before.PerShareUnfloored
if ([math]::Abs([double]($reviewW5Before.PerShareUnfloored - [decimal]$distress.PerShareUnfloored)) -gt 0.000000001) {
    throw 'W5 before value does not match the original model.'
}

# Show why the cent-only outcome table did not arithmetically reproduce the
# weighted value, then fix the presentation by carrying nine decimals.
$weightedFromCentValues = [decimal]0
foreach ($outcome in $outcomes) {
    $roundedValue = [decimal][math]::Round([decimal]$outcome.per_share_value, 2, [MidpointRounding]::AwayFromZero)
    $weightedFromCentValues += [decimal]$outcome.probability * $roundedValue
}
$weightedFromCentValuesRounded = [decimal][math]::Round($weightedFromCentValues, 2, [MidpointRounding]::AwayFromZero)
$weightedExactRounded = [decimal][math]::Round($weightedFairValue, 2, [MidpointRounding]::AwayFromZero)

# Generate the handoff JSON at the same 12-decimal precision printed in the
# final table, recompute its weighted value, parse it, and verify types/values.
$handoffOutcomes = @()
foreach ($outcome in $outcomes) {
    $handoffOutcomes += [pscustomobject]@{
        id = $outcome.id
        name = $outcome.name
        probability = [decimal]$outcome.probability
        per_share_value = [decimal][math]::Round([decimal]$outcome.per_share_value, 12, [MidpointRounding]::AwayFromZero)
    }
}
$handoffWeightedFairValue = [decimal]0
foreach ($outcome in $handoffOutcomes) {
    $handoffWeightedFairValue += [decimal]$outcome.probability * [decimal]$outcome.per_share_value
}
$jsonObject = [ordered]@{
    valuation_date = '2026-11-10'
    currency = 'USD'
    outcomes = $handoffOutcomes
    weighted_fair_value = [decimal][math]::Round($handoffWeightedFairValue, 12, [MidpointRounding]::AwayFromZero)
}
$json = $jsonObject | ConvertTo-Json -Depth 5
$parsed = $json | ConvertFrom-Json
if ($parsed.outcomes.Count -ne 5) { throw 'JSON outcome count failed.' }
if (($parsed.outcomes.id | Select-Object -Unique).Count -ne 5) { throw 'JSON IDs are not unique.' }
foreach ($parsedOutcome in $parsed.outcomes) {
    if ($parsedOutcome.probability -is [string] -or $parsedOutcome.per_share_value -is [string]) {
        throw 'JSON probability or value is not numeric.'
    }
    $source = @($handoffOutcomes | Where-Object { $_.id -eq $parsedOutcome.id })
    if ($source.Count -ne 1) { throw 'JSON/table ID match failed.' }
    if ([math]::Abs([double]([decimal]$parsedOutcome.probability - [decimal]$source.probability)) -gt 0.000000001) {
        throw 'JSON/table probability match failed.'
    }
    if ([math]::Abs([double]([decimal]$parsedOutcome.per_share_value - [decimal]$source.per_share_value)) -gt 0.000000001) {
        throw 'JSON/table value match failed.'
    }
}
$parsedWeightedFairValue = [decimal]0
foreach ($parsedOutcome in $parsed.outcomes) {
    $parsedWeightedFairValue += [decimal]$parsedOutcome.probability * [decimal]$parsedOutcome.per_share_value
}
if ([math]::Abs([double]([decimal]$parsed.weighted_fair_value - [decimal]$jsonObject.weighted_fair_value)) -gt 0.000000001) {
    throw 'JSON weighted value match failed.'
}
if ([math]::Abs([double]($parsedWeightedFairValue - [decimal]$parsed.weighted_fair_value)) -gt 0.000000000001) {
    throw 'JSON weighted value does not equal the outcome sum.'
}

Write-Output 'ADNT REVIEW-STAGE FINAL AUDIT'
Write-Output ("Smoke test: 1 / 8 = {0}" -f $reviewSmoke)
Write-Output ''
Write-Output 'R1 PRE-FADE CORRECTION'
Write-Output ("W1 before={0:N12}; after={1:N12}; effect={2:N12}" -f $modelsPreFade.W1.PerShare,$reviewPreFadeW1.PerShare,$r1W1Effect)
Write-Output ("W2 before={0:N12}; after={1:N12}; effect={2:N12}" -f $modelsPreFade.W2.PerShare,$reviewPreFadeW2.PerShare,$r1W2Effect)
Write-Output ("W3 before={0:N12}; after={1:N12}; effect={2:N12}" -f $modelsPreFade.W3.PerShare,$reviewPreFadeW3.PerShare,$r1W3Effect)
Write-Output ''
Write-Output 'R2 W5 CHANGED SCHEDULE'
foreach ($row in $reviewW5Operating.Rows | Where-Object { $_.Period -le 5 }) {
    Write-Output ("P{0}|End={1}|Revenue={2:N6}|NI={3:N6}|OwnerCash={4:N6}|DF={5:N12}|PV={6:N6}|Credit={7}" -f $row.Period,$row.EndDate,$row.Revenue,$row.NetIncomeCommon,$row.OwnerCash,$row.DiscountFactor,$row.PresentValue,$row.CreditEventFlag)
}
Write-Output ("Before P1-P4 PV={0:N12}; unfloored={1:N12}; floor={2:N12}" -f $reviewW5Before.PvPreEvent,$reviewW5Before.PerShareUnfloored,$reviewW5Before.PerShare)
Write-Output ("After P1-P5 PV={0:N12}; recovery={1:N12}; excess cash={2:N12}; equity={3:N12}; unfloored={4:N12}; floor={5:N12}; effect={6:N12}" -f $reviewW5After.PvPreEvent,$reviewW5After.RecoveryPv,$excessCash,$reviewW5After.EquityValue,$reviewW5After.PerShareUnfloored,$reviewW5After.PerShare,$r2Effect)
Write-Output ''
Write-Output 'FINAL OUTCOME CHECK'
foreach ($outcome in $outcomes) {
    Write-Output ("{0}|{1}|P={2}|V={3:N12}|Contribution={4:N12}" -f $outcome.id,$outcome.name,$outcome.probability,$outcome.per_share_value,([decimal]$outcome.probability*[decimal]$outcome.per_share_value))
}
Write-Output ("Probability sum={0}; weighted exact={1:N12}; weighted cents={2:N2}" -f $probabilitySum,$weightedFairValue,$weightedExactRounded)
Write-Output ("Cent-only displayed values imply={0:N12}, rounded={1:N2}" -f $weightedFromCentValues,$weightedFromCentValuesRounded)
Write-Output ("Partition checks: {0}" -f (($partitionChecks.GetEnumerator() | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join '; '))
Write-Output ''
Write-Output 'VALIDATED JSON'
Write-Output $json
