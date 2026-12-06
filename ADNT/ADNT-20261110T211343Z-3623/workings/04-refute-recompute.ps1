# ADNT refute-stage independent recomputation
# Inputs are the stated scenario drivers in 03-model-dcf.ps1. This script uses a
# separately written cash-flow and valuation routine to test the published results.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal arithmetic smoke test required by the analytical policy.
$smoke = [decimal]2 + [decimal]3 * [decimal]4
if ($smoke -ne [decimal]14) { throw "Decimal arithmetic smoke test failed." }

# Load only the published constants and scenario-driver objects. Suppress the
# model-stage script's printed report; all calculations below are independent.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function Get-DiscountFactorRefute([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    for ($i = 1; $i -le $Period; $i++) { $factor *= ([decimal]1 + $Rate) }
    return $factor
}

function Invoke-RefuteDCF($Scenario, [decimal]$Rate, [switch]$HoldPreFade) {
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
        # In the pre-fade sensitivity, period-5 ratios are held in periods 6-10.
        $use = if ($HoldPreFade -and $i -ge 5) { 4 } else { $i }
        $americasRevenue *= ([decimal]1 + [decimal]$Scenario.AmericasGrowth[$i])
        $emeaRevenue *= ([decimal]1 + [decimal]$Scenario.EmeaGrowth[$i])
        $asiaRevenue *= ([decimal]1 + [decimal]$Scenario.AsiaGrowth[$i])
        $grossSegmentRevenue = $americasRevenue + $emeaRevenue + $asiaRevenue
        $eliminations = -([decimal]0.006) * $grossSegmentRevenue
        $revenue = $grossSegmentRevenue + $eliminations

        $americasEbitda = $americasRevenue * [decimal]$Scenario.AmericasMargin[$use]
        $emeaEbitda = $emeaRevenue * [decimal]$Scenario.EmeaMargin[$use]
        $asiaEbitda = $asiaRevenue * [decimal]$Scenario.AsiaMargin[$use]
        $corporate = -([decimal]0.006) * $revenue
        $ebitda = $americasEbitda + $emeaEbitda + $asiaEbitda + $corporate
        $da = $revenue * [decimal]$Scenario.DandARatio[$use]
        $capex = $revenue * [decimal]$Scenario.CapexRatio[$use]
        $sbc = $revenue * [decimal]0.0023
        $restructuring = [decimal]$Scenario.Restructuring[$i]
        $interest = $openingDebt * [decimal]$Scenario.InterestRate[$i]
        $ebit = $ebitda - $da - $sbc - $restructuring
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * [decimal]$Scenario.TaxRate[$use] } else { [decimal]0 }
        $netIncomeBeforeNci = $pretax - $tax
        $nciClaim = [math]::Max([decimal]0, $asiaEbitda * [decimal]$Scenario.NciClaimRatio[$use])
        $netIncomeCommon = $netIncomeBeforeNci - $nciClaim

        $endingNwc = $revenue * $tradeNwcRatio
        $workingCapitalInvestment = $endingNwc - $nwc
        $otherReinvestment = $revenue * [decimal]$Scenario.OtherReinvestmentRatio[$use]
        $netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        $netBorrowing = [decimal]$Scenario.LeverageShare[$i] * $netInvestment
        $ownerCash = $netIncomeCommon + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $depreciableAssets = $depreciableAssets + $capex - $da
        $otherOperatingCapital = $otherOperatingCapital + $otherReinvestment
        $nwc = $endingNwc
        $endingInvestedCapital = $minimumOperatingCash + $nwc + $depreciableAssets + $otherOperatingCapital
        $endingDebt = $openingDebt + $netBorrowing
        $debtIdentity = $endingDebt - ($openingDebt + $netBorrowing)
        $priorInvestedCapital = if ($i -eq 0) { $initialInvestedCapital } else { [decimal]$rows[-1].EndingInvestedCapital }
        $icIdentity = $endingInvestedCapital - ($priorInvestedCapital + $netInvestment)
        $incomeIdentity = $netIncomeCommon - ($pretax - $tax - $nciClaim)

        $discountFactor = Get-DiscountFactorRefute -Rate $Rate -Period ($i + 1)
        $presentValue = $ownerCash / $discountFactor
        $pvExplicit += $presentValue

        $rows += [pscustomobject]@{
            Period = $i + 1
            AmericasRevenue = $americasRevenue
            EmeaRevenue = $emeaRevenue
            AsiaRevenue = $asiaRevenue
            Revenue = $revenue
            AmericasEbitda = $americasEbitda
            EmeaEbitda = $emeaEbitda
            AsiaEbitda = $asiaEbitda
            Corporate = $corporate
            EBITDA = $ebitda
            Restructuring = $restructuring
            DA = $da
            EBIT = $ebit
            OpeningDebt = $openingDebt
            Interest = $interest
            Pretax = $pretax
            Tax = $tax
            ConsolidatedNetIncome = $netIncomeBeforeNci
            NciClaim = $nciClaim
            NetIncomeCommon = $netIncomeCommon
            Capex = $capex
            EndingNwc = $endingNwc
            WorkingCapitalInvestment = $workingCapitalInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            EndingDebt = $endingDebt
            EndingInvestedCapital = $endingInvestedCapital
            DebtIdentity = $debtIdentity
            InvestedCapitalIdentity = $icIdentity
            IncomeIdentity = $incomeIdentity
            DiscountFactor = $discountFactor
            PresentValue = $presentValue
        }

        $openingDebt = $endingDebt
    }

    # This is the terminal-ratio bug under audit: in the hold-pre-fade case the
    # terminal must use period-5 ratios, not period-10 ratios from the scenario.
    $terminalDriverIndex = if ($HoldPreFade) { 4 } else { 9 }
    $last = $rows[-1]
    $terminalRevenue = [decimal]$last.Revenue * ([decimal]1 + [decimal]$Scenario.TerminalGrowth)
    $terminalEbitdaMargin = [decimal]$last.EBITDA / [decimal]$last.Revenue
    $terminalEbitda = $terminalRevenue * $terminalEbitdaMargin
    $terminalDa = $terminalRevenue * [decimal]$Scenario.DandARatio[$terminalDriverIndex]
    $terminalCapex = $terminalRevenue * [decimal]$Scenario.CapexRatio[$terminalDriverIndex]
    $terminalSbc = $terminalRevenue * [decimal]0.0023
    $terminalRestructuring = [decimal]$Scenario.Restructuring[9] * ([decimal]1 + [decimal]$Scenario.TerminalGrowth)
    $terminalEbit = $terminalEbitda - $terminalDa - $terminalSbc - $terminalRestructuring
    $terminalInterest = [decimal]$last.EndingDebt * [decimal]$Scenario.InterestRate[9]
    $terminalPretax = $terminalEbit - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]$Scenario.TaxRate[$terminalDriverIndex] } else { [decimal]0 }
    $terminalAsiaEbitda = [decimal]$last.AsiaEbitda * ([decimal]1 + [decimal]$Scenario.TerminalGrowth)
    $terminalNci = [math]::Max([decimal]0, $terminalAsiaEbitda * [decimal]$Scenario.NciClaimRatio[$terminalDriverIndex])
    $terminalNetIncomeCommon = $terminalPretax - $terminalTax - $terminalNci
    $terminalEndingNwc = $terminalRevenue * $tradeNwcRatio
    $terminalWcInvestment = $terminalEndingNwc - [decimal]$last.EndingNwc
    $terminalOtherReinvestment = $terminalRevenue * [decimal]$Scenario.OtherReinvestmentRatio[$terminalDriverIndex]
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOtherReinvestment
    $terminalNetBorrowing = [decimal]$Scenario.LeverageShare[$terminalDriverIndex] * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncomeCommon + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    $terminalValueAt10 = $terminalOwnerCash / ($Rate - [decimal]$Scenario.TerminalGrowth)
    $terminalPv = $terminalValueAt10 / (Get-DiscountFactorRefute -Rate $Rate -Period 10)
    $equityValue = $pvExplicit + $terminalPv + $excessCash
    $perShare = $equityValue / $shares

    $maximumIdentityError = [decimal]0
    foreach ($row in $rows) {
        foreach ($value in @($row.DebtIdentity, $row.InvestedCapitalIdentity, $row.IncomeIdentity)) {
            $absolute = [decimal]$value
            if ($absolute -lt 0) { $absolute = -$absolute }
            if ($absolute -gt $maximumIdentityError) { $maximumIdentityError = $absolute }
        }
    }

    [pscustomobject]@{
        Rows = $rows
        PvExplicit = $pvExplicit
        TerminalOwnerCash = $terminalOwnerCash
        TerminalValueAt10 = $terminalValueAt10
        TerminalPv = $terminalPv
        EquityValue = $equityValue
        PerShare = $perShare
        MaximumIdentityError = $maximumIdentityError
        TerminalDARatio = [decimal]$Scenario.DandARatio[$terminalDriverIndex]
        TerminalCapexRatio = [decimal]$Scenario.CapexRatio[$terminalDriverIndex]
        TerminalTaxRate = [decimal]$Scenario.TaxRate[$terminalDriverIndex]
        TerminalNciClaimRatio = [decimal]$Scenario.NciClaimRatio[$terminalDriverIndex]
        TerminalLeverage = [decimal]$Scenario.LeverageShare[$terminalDriverIndex]
    }
}

function Invoke-RefuteW4([decimal]$Rate) {
    $continuation = Invoke-RefuteDCF -Scenario $W2 -Rate $Rate
    $pvPreEvent = [decimal]0
    foreach ($row in $continuation.Rows | Where-Object { $_.Period -le 4 }) {
        $pvPreEvent += [decimal]$row.OwnerCash / (Get-DiscountFactorRefute -Rate $Rate -Period ([int]$row.Period))
    }
    $df4 = [decimal]$continuation.Rows[3].DiscountFactor
    $considerationAt4 = [decimal]0
    foreach ($row in $continuation.Rows | Where-Object { $_.Period -ge 5 }) {
        $considerationAt4 += [decimal]$row.OwnerCash / ([decimal]$row.DiscountFactor / $df4)
    }
    $considerationAt4 += [decimal]$continuation.TerminalValueAt10 / ([decimal]$continuation.Rows[-1].DiscountFactor / $df4)
    $pvConsideration = $considerationAt4 / (Get-DiscountFactorRefute -Rate $Rate -Period 4)
    $equityValue = $pvPreEvent + $pvConsideration + $excessCash
    [pscustomobject]@{
        PvPreEvent = $pvPreEvent
        ConsiderationAt4 = $considerationAt4
        PvConsideration = $pvConsideration
        EquityValue = $equityValue
        PerShare = $equityValue / $shares
    }
}

function Invoke-RefuteW5([decimal]$Rate, [int]$IncludeThroughPeriod) {
    $operating = Invoke-RefuteDCF -Scenario $W5Operating -Rate $Rate
    $pvPreEvent = [decimal]0
    foreach ($row in $operating.Rows | Where-Object { $_.Period -le $IncludeThroughPeriod }) {
        $pvPreEvent += [decimal]$row.OwnerCash / (Get-DiscountFactorRefute -Rate $Rate -Period ([int]$row.Period))
    }
    $commonRecoveryAt5 = [decimal]0
    $recoveryPv = $commonRecoveryAt5 / (Get-DiscountFactorRefute -Rate $Rate -Period 5)
    $equityValue = $pvPreEvent + $recoveryPv + $excessCash
    $unfloored = $equityValue / $shares
    [pscustomobject]@{
        Operating = $operating
        IncludedThroughPeriod = $IncludeThroughPeriod
        PvPreEvent = $pvPreEvent
        RecoveryPv = $recoveryPv
        EquityValue = $equityValue
        PerShareUnfloored = $unfloored
        PerShare = if ($unfloored -lt 0) { [decimal]0 } else { $unfloored }
    }
}

Write-Output 'ADNT REFUTE-STAGE RECOMPUTATION'
Write-Output ("Smoke test: 2 + 3 * 4 = {0}" -f $smoke)

# TTM recomputation directly from the stated FY25, 9M26 and 9M25 filing inputs.
$ttmCheck = [ordered]@{
    Revenue = [decimal]14535 + [decimal]11438 - [decimal]10847
    NetIncomeCommon = [decimal]-281 + [decimal]30 - [decimal]-299
    DA = [decimal]325 + [decimal]246 - [decimal]242
    Capex = [decimal]245 + [decimal]205 - [decimal]166
    WorkingCapitalInvestment = [decimal]-37 + [decimal]36 - [decimal]10
    SBC = [decimal]32 + [decimal]26 - [decimal]20
    NetBorrowing = [decimal]-7 + [decimal]-9 - [decimal]-7
}
$ttmOwnerCash = $ttmCheck.NetIncomeCommon + $ttmCheck.DA - $ttmCheck.Capex - $ttmCheck.WorkingCapitalInvestment + $ttmCheck.NetBorrowing
Write-Output ("TTM: Revenue={0}; NI common={1}; D&A={2}; capex={3}; WC investment={4}; SBC={5}; net borrowing={6}; owner cash={7}" -f $ttmCheck.Revenue,$ttmCheck.NetIncomeCommon,$ttmCheck.DA,$ttmCheck.Capex,$ttmCheck.WorkingCapitalInvestment,$ttmCheck.SBC,$ttmCheck.NetBorrowing,$ttmOwnerCash)

$rateCheck = [decimal]0.0498 + [decimal]0.0441
$probabilityCheck = [decimal]0.23 + [decimal]0.45 + [decimal]0.21 + [decimal]0.08 + [decimal]0.03
Write-Output ("Rate: 0.0498 + 0.0441 = {0}" -f $rateCheck)
Write-Output ("Probability total = {0}" -f $probabilityCheck)

$auditW1 = Invoke-RefuteDCF -Scenario $W1 -Rate $r
$auditW2 = Invoke-RefuteDCF -Scenario $W2 -Rate $r
$auditW3 = Invoke-RefuteDCF -Scenario $W3 -Rate $r
$auditW4 = Invoke-RefuteW4 -Rate $r
$auditW5OriginalTiming = Invoke-RefuteW5 -Rate $r -IncludeThroughPeriod 4
$auditW5CorrectTiming = Invoke-RefuteW5 -Rate $r -IncludeThroughPeriod 5

Write-Output ''
Write-Output 'CENTRAL VALUE RECOMPUTATION'
Write-Output ("W1 modeled={0:N9}; independent={1:N9}; difference={2:N12}; max balance identity error={3}" -f $models.W1.PerShare,$auditW1.PerShare,($auditW1.PerShare-$models.W1.PerShare),$auditW1.MaximumIdentityError)
Write-Output ("W2 modeled={0:N9}; independent={1:N9}; difference={2:N12}; max balance identity error={3}" -f $models.W2.PerShare,$auditW2.PerShare,($auditW2.PerShare-$models.W2.PerShare),$auditW2.MaximumIdentityError)
Write-Output ("W3 modeled={0:N9}; independent={1:N9}; difference={2:N12}; max balance identity error={3}" -f $models.W3.PerShare,$auditW3.PerShare,($auditW3.PerShare-$models.W3.PerShare),$auditW3.MaximumIdentityError)
Write-Output ("W4 modeled={0:N9}; independent={1:N9}; difference={2:N12}" -f $w4PerShare,$auditW4.PerShare,($auditW4.PerShare-$w4PerShare))
Write-Output ("W5 modeled floor={0:N9}; independent original-timing floor={1:N9}; corrected-timing floor={2:N9}" -f $distress.PerShare,$auditW5OriginalTiming.PerShare,$auditW5CorrectTiming.PerShare)
Write-Output ("W5 modeled unfloored={0:N9}; independent original-timing unfloored={1:N9}; corrected-timing unfloored={2:N9}; correction={3:N9}" -f $distress.PerShareUnfloored,$auditW5OriginalTiming.PerShareUnfloored,$auditW5CorrectTiming.PerShareUnfloored,($auditW5CorrectTiming.PerShareUnfloored-$distress.PerShareUnfloored))
Write-Output ("W5 omitted P5 owner cash={0:N6}; discounted PV={1:N6}" -f $auditW5CorrectTiming.Operating.Rows[4].OwnerCash,($auditW5CorrectTiming.PvPreEvent-$auditW5OriginalTiming.PvPreEvent))

$weightedModeled = [decimal]0.23*$models.W1.PerShare + [decimal]0.45*$models.W2.PerShare + [decimal]0.21*$models.W3.PerShare + [decimal]0.08*$w4PerShare + [decimal]0.03*$distress.PerShare
$weightedCorrected = [decimal]0.23*$auditW1.PerShare + [decimal]0.45*$auditW2.PerShare + [decimal]0.21*$auditW3.PerShare + [decimal]0.08*$auditW4.PerShare + [decimal]0.03*$auditW5CorrectTiming.PerShare
Write-Output ("Weighted modeled={0:N9}; weighted corrected={1:N9}; difference={2:N12}" -f $weightedModeled,$weightedCorrected,($weightedCorrected-$weightedModeled))

Write-Output ''
Write-Output 'PRE-FADE SENSITIVITY RECOMPUTATION'
$auditW1PreFade = Invoke-RefuteDCF -Scenario $W1 -Rate $r -HoldPreFade
$auditW2PreFade = Invoke-RefuteDCF -Scenario $W2 -Rate $r -HoldPreFade
$auditW3PreFade = Invoke-RefuteDCF -Scenario $W3 -Rate $r -HoldPreFade
Write-Output ("W1 published={0:N9}; corrected={1:N9}; sensitivity correction={2:N9}" -f $modelsPreFade.W1.PerShare,$auditW1PreFade.PerShare,($auditW1PreFade.PerShare-$modelsPreFade.W1.PerShare))
Write-Output ("W2 published={0:N9}; corrected={1:N9}; sensitivity correction={2:N9}" -f $modelsPreFade.W2.PerShare,$auditW2PreFade.PerShare,($auditW2PreFade.PerShare-$modelsPreFade.W2.PerShare))
Write-Output ("W3 published={0:N9}; corrected={1:N9}; sensitivity correction={2:N9}" -f $modelsPreFade.W3.PerShare,$auditW3PreFade.PerShare,($auditW3PreFade.PerShare-$modelsPreFade.W3.PerShare))
Write-Output ("W1 terminal held ratios: D&A={0}; capex={1}; tax={2}; NCI={3}; L={4}" -f $auditW1PreFade.TerminalDARatio,$auditW1PreFade.TerminalCapexRatio,$auditW1PreFade.TerminalTaxRate,$auditW1PreFade.TerminalNciClaimRatio,$auditW1PreFade.TerminalLeverage)
Write-Output ("W2 terminal held ratios: D&A={0}; capex={1}; tax={2}; NCI={3}; L={4}" -f $auditW2PreFade.TerminalDARatio,$auditW2PreFade.TerminalCapexRatio,$auditW2PreFade.TerminalTaxRate,$auditW2PreFade.TerminalNciClaimRatio,$auditW2PreFade.TerminalLeverage)
Write-Output ("W3 terminal held ratios: D&A={0}; capex={1}; tax={2}; NCI={3}; L={4}" -f $auditW3PreFade.TerminalDARatio,$auditW3PreFade.TerminalCapexRatio,$auditW3PreFade.TerminalTaxRate,$auditW3PreFade.TerminalNciClaimRatio,$auditW3PreFade.TerminalLeverage)

# NCI fade sensitivity copied as an explicit assumption test, not an applied correction.
$savedNciPath = $W1.NciClaimRatio
$W1.NciClaimRatio = $nciCurrent
$auditW1NoNciFade = Invoke-RefuteDCF -Scenario $W1 -Rate $r
$W1.NciClaimRatio = $savedNciPath
$nciWeightedEffect = [decimal]0.23 * ($auditW1NoNciFade.PerShare - $auditW1.PerShare)
Write-Output ''
Write-Output 'UNAPPLIED NCI-FADE SENSITIVITY'
Write-Output ("W1 central={0:N9}; no-fade={1:N9}; W1 effect={2:N9}; weighted effect={3:N9}" -f $auditW1.PerShare,$auditW1NoNciFade.PerShare,($auditW1NoNciFade.PerShare-$auditW1.PerShare),$nciWeightedEffect)

# Test the apparent omission of FY2027 affiliate-dividend timing. FY2026 cash
# dividends exceeded adjusted equity income; management then guided both the
# dividend timing change and FY2027 equity income. These inputs imply little or
# no net affiliate-retention adjustment, not a separate $35 deduction.
$fy26AdjustedEquityIncome = [decimal]83
$fy26AffiliateDividends = [decimal]110
$fy27DividendTimingHeadwind = [decimal]35
$fy27EquityIncomeLow = [decimal]70
$fy27EquityIncomeHigh = [decimal]75
$fy26AffiliateCashExcess = $fy26AffiliateDividends - $fy26AdjustedEquityIncome
$fy27ImpliedDividends = $fy26AffiliateDividends - $fy27DividendTimingHeadwind
$fy27AffiliateCashExcessLow = $fy27ImpliedDividends - $fy27EquityIncomeHigh
$fy27AffiliateCashExcessHigh = $fy27ImpliedDividends - $fy27EquityIncomeLow
$fy27AffiliatePerShareUpperBound = $fy27AffiliateCashExcessHigh / (Get-DiscountFactorRefute -Rate $r -Period 1) / $shares
$fy27AffiliateWeightedUpperBound = ([decimal]0.23 + [decimal]0.45 + [decimal]0.21 + [decimal]0.08) * $fy27AffiliatePerShareUpperBound
Write-Output ''
Write-Output 'AFFILIATE-DIVIDEND CHALLENGE'
Write-Output ("FY26 dividends minus adjusted equity income = {0}" -f $fy26AffiliateCashExcess)
Write-Output ("FY27 implied dividends = {0}; guided equity income={1}-{2}; dividends minus equity income={3}-{4}" -f $fy27ImpliedDividends,$fy27EquityIncomeLow,$fy27EquityIncomeHigh,$fy27AffiliateCashExcessLow,$fy27AffiliateCashExcessHigh)
Write-Output ("If the full upper bound were a P1 receipt: per-share={0:N9}; weighted={1:N9}" -f $fy27AffiliatePerShareUpperBound,$fy27AffiliateWeightedUpperBound)

if ($rateCheck -ne $r) { throw "Rate does not reconcile." }
if ($probabilityCheck -ne [decimal]1) { throw "Probabilities do not total one." }
if ([math]::Abs([double]($auditW1.PerShare-$models.W1.PerShare)) -gt 0.00000001) { throw "W1 independent central recomputation failed." }
if ([math]::Abs([double]($auditW2.PerShare-$models.W2.PerShare)) -gt 0.00000001) { throw "W2 independent central recomputation failed." }
if ([math]::Abs([double]($auditW3.PerShare-$models.W3.PerShare)) -gt 0.00000001) { throw "W3 independent central recomputation failed." }
if ([math]::Abs([double]($auditW4.PerShare-$w4PerShare)) -gt 0.00000001) { throw "W4 independent central recomputation failed." }
if ($auditW1.MaximumIdentityError -gt [decimal]0.000000000001 -or
    $auditW2.MaximumIdentityError -gt [decimal]0.000000000001 -or
    $auditW3.MaximumIdentityError -gt [decimal]0.000000000001) {
    throw "A balance identity failed."
}
