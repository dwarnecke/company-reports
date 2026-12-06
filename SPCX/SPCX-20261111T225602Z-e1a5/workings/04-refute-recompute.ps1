$ErrorActionPreference = 'Stop'

# SPCX stage 4 independent recomputation and corrections.
# Units are USD billions except per-share amounts, ratios, and operating drivers.
# Raw driver arrays and constants are imported from the stage-3 input register, but
# every schedule, bridge, discount factor, terminal value, and check below is
# independently reimplemented and does not read the stage-3 modeled schedules.

$decimalTest = [decimal]10 / [decimal]4
if ($decimalTest -ne [decimal]2.5) { throw 'Decimal arithmetic control failed.' }
Write-Output ("Decimal control: 10 / 4 = {0}" -f $decimalTest)

. .\03-model-dcf.ps1 | Out-Null

function Audit-DiscountFactor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($j = 1; $j -le $period; $j++) { $factor *= ([decimal]1 + $rate) }
    return $factor
}

function Audit-Outcome {
    param(
        $InputOutcome,
        [bool]$HoldPreFade = $false,
        [decimal]$AuditL = $L,
        [decimal]$AuditExcessAssets = $excessAssets
    )

    $rows = @()
    $debtBalance = $openingDebt
    $investedCapitalBalance = $openingInvestedCapital
    $priorRevenue = [decimal]0
    $period6Growth = [decimal]0
    $period6Mix = $null
    $periodCount = if ($InputOutcome.EventPeriod -gt 0) { $InputOutcome.EventPeriod } else { 10 }

    for ($i = 0; $i -lt $periodCount; $i++) {
        $spaceRevenue = $InputOutcome.Launches[$i] * $InputOutcome.RevenuePerLaunch[$i] + $InputOutcome.OtherSpace[$i]
        $connectivityRevenue = $InputOutcome.Subscribers[$i] * $InputOutcome.Arpu[$i] * [decimal]12 / [decimal]1000 + $InputOutcome.EnterpriseConnectivity[$i]
        $computeRevenue = $InputOutcome.AverageGw[$i] * $InputOutcome.RevenuePerGw[$i]
        $siRevenue = $computeRevenue + $InputOutcome.Applications[$i]
        $revenue = $spaceRevenue + $connectivityRevenue + $siRevenue
        $spaceMargin = $InputOutcome.SpaceMargin[$i]
        $connectivityMargin = $InputOutcome.ConnectivityMargin[$i]
        $siMargin = $InputOutcome.SiMargin[$i]
        $capexRatio = $InputOutcome.CapexRatio[$i]
        $daRatio = $InputOutcome.DaRatio[$i]
        $wcRatio = $InputOutcome.WcRatio[$i]
        $otherReinvestment = $InputOutcome.OtherReinvestment[$i]

        if ($i -eq 5) {
            $period6Growth = $revenue / $priorRevenue - [decimal]1
            $period6Mix = [pscustomobject]@{
                Space = $spaceRevenue / $revenue
                Connectivity = $connectivityRevenue / $revenue
                SI = $siRevenue / $revenue
                ComputeWithinSI = if ($siRevenue -ne 0) { $computeRevenue / $siRevenue } else { [decimal]0 }
            }
        }
        if ($HoldPreFade -and $i -ge 6) {
            $revenue = $priorRevenue * ([decimal]1 + $period6Growth)
            $spaceRevenue = $revenue * $period6Mix.Space
            $connectivityRevenue = $revenue * $period6Mix.Connectivity
            $siRevenue = $revenue * $period6Mix.SI
            $computeRevenue = $siRevenue * $period6Mix.ComputeWithinSI
            $spaceMargin = $InputOutcome.SpaceMargin[5]
            $connectivityMargin = $InputOutcome.ConnectivityMargin[5]
            $siMargin = $InputOutcome.SiMargin[5]
            $capexRatio = $InputOutcome.CapexRatio[5]
            $daRatio = $InputOutcome.DaRatio[5]
            $wcRatio = $InputOutcome.WcRatio[5]
            $p6Revenue = $InputOutcome.Launches[5] * $InputOutcome.RevenuePerLaunch[5] + $InputOutcome.OtherSpace[5] +
                $InputOutcome.Subscribers[5] * $InputOutcome.Arpu[5] * [decimal]12 / [decimal]1000 + $InputOutcome.EnterpriseConnectivity[5] +
                $InputOutcome.AverageGw[5] * $InputOutcome.RevenuePerGw[5] + $InputOutcome.Applications[5]
            $otherReinvestment = $revenue * ($InputOutcome.OtherReinvestment[5] / $p6Revenue)
        }

        $operatingIncome = $spaceRevenue * $spaceMargin + $connectivityRevenue * $connectivityMargin + $siRevenue * $siMargin
        $interest = $debtBalance * $InputOutcome.InterestRate[$i]
        $pretaxIncome = $operatingIncome - $interest
        $tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $InputOutcome.TaxRate[$i] } else { [decimal]0 }
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $wcInvestment = $revenue * $wcRatio
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $lenderShare = if ($InputOutcome.Id -eq 'O5' -and $i -ge 2) { [decimal]0 } else { $AuditL }
        $netBorrowing = $lenderShare * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $discountFactor = Audit-DiscountFactor $r ($i + 1)

        $openingDebtAudit = $debtBalance
        $openingIcAudit = $investedCapitalBalance
        $debtBalance += $netBorrowing
        $investedCapitalBalance += $netInvestment
        $debtCheck = $debtBalance - $openingDebtAudit - $netBorrowing
        $icCheck = $investedCapitalBalance - $openingIcAudit - $netInvestment
        $bridgeCheck = $ownerCash - ($netIncome - $netInvestment + $netBorrowing)

        $rows += [pscustomobject]@{
            Period = $i + 1
            Revenue = $revenue
            SpaceRevenue = $spaceRevenue
            ConnectivityRevenue = $connectivityRevenue
            SIRevenue = $siRevenue
            ComputeRevenue = $computeRevenue
            OperatingIncome = $operatingIncome
            Interest = $interest
            Tax = $tax
            NetIncome = $netIncome
            DA = $da
            Capex = $capex
            WCInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            DiscountFactor = $discountFactor
            PvOwnerCash = $ownerCash / $discountFactor
            ClosingDebt = $debtBalance
            ClosingIC = $investedCapitalBalance
            DebtCheck = $debtCheck
            IcCheck = $icCheck
            BridgeCheck = $bridgeCheck
            CapexRatio = $capexRatio
            DaRatio = $daRatio
            WcRatio = $wcRatio
        }
        $priorRevenue = $revenue
    }

    $pvFlows = [decimal]0
    $maxCheck = [decimal]0
    foreach ($row in $rows) {
        $pvFlows += $row.PvOwnerCash
        foreach ($check in @($row.DebtCheck, $row.IcCheck, $row.BridgeCheck)) {
            $absoluteCheck = if ($check -lt 0) { -$check } else { $check }
            if ($absoluteCheck -gt $maxCheck) { $maxCheck = $absoluteCheck }
        }
    }

    $terminal = $null
    $pvTerminal = [decimal]0
    if ($InputOutcome.EventPeriod -eq 0) {
        $last = $rows[-1]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
        $terminalOperatingIncome = $last.OperatingIncome * ([decimal]1 + $g)
        $terminalInterest = $last.ClosingDebt * $InputOutcome.InterestRate[9]
        $terminalPretax = $terminalOperatingIncome - $terminalInterest
        $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]0.21 } else { [decimal]0 }
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalDa = $terminalRevenue * $last.DaRatio
        $terminalCapex = $terminalRevenue * $last.CapexRatio
        $terminalWcInvestment = $terminalRevenue * $last.WcRatio
        $terminalOtherReinvestment = $terminalRevenue * ($last.OtherReinvestment / $last.Revenue)
        $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOtherReinvestment
        $terminalNetBorrowing = $AuditL * $terminalNetInvestment
        $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
        $terminalValue = $terminalOwnerCash / ($r - $g)
        $pvTerminal = $terminalValue / $last.DiscountFactor
        $terminalNopat = $terminalOperatingIncome * ([decimal]1 - [decimal]0.21)
        $period10Nopat = $last.OperatingIncome * ([decimal]1 - [decimal]0.21)
        $nopatReinvestmentRate = $terminalNetInvestment / $terminalNopat
        $growthOverNopatReinvestment = $g / $nopatReinvestmentRate
        $incrementalNopatReturn = ($terminalNopat - $period10Nopat) / $terminalNetInvestment
        $terminal = [pscustomobject]@{
            Revenue = $terminalRevenue
            OperatingIncome = $terminalOperatingIncome
            NOPAT = $terminalNopat
            NetIncome = $terminalNetIncome
            DA = $terminalDa
            Capex = $terminalCapex
            WCInvestment = $terminalWcInvestment
            OtherReinvestment = $terminalOtherReinvestment
            NetInvestment = $terminalNetInvestment
            NetBorrowing = $terminalNetBorrowing
            OwnerCash = $terminalOwnerCash
            Value = $terminalValue
            NopatReinvestmentRate = $nopatReinvestmentRate
            GrowthOverNopatReinvestment = $growthOverNopatReinvestment
            IncrementalNopatReturn = $incrementalNopatReturn
        }
    }

    $unflooredEquity = $pvFlows + $pvTerminal + $AuditExcessAssets
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    return [pscustomobject]@{
        Rows = $rows
        Terminal = $terminal
        PvFlows = $pvFlows
        PvTerminal = $pvTerminal
        UnflooredEquity = $unflooredEquity
        PerShare = $equity / $shares
        MaxIdentityCheck = $maxCheck
    }
}

# TTM baseline re-derived directly from FY 2025, current nine months, and prior nine months.
$baselineLines = [ordered]@{
    Revenue = @([decimal]18.674, [decimal]27.083, [decimal]13.714)
    NetIncomeCommon = @([decimal]-4.937, [decimal]-1.084, [decimal]-2.590)
    DA = @([decimal]6.701, [decimal]8.934, [decimal]4.784)
    Capex = @([decimal]20.737, [decimal]48.069, [decimal]13.846)
    WCInvestment = @([decimal]-2.089, [decimal]-0.375, [decimal]-0.455)
    SBC = @([decimal]1.947, [decimal]3.833, [decimal]1.044)
    OtherReinvestment = @([decimal]0.000, [decimal]0.866, [decimal]0.000)
    NetBorrowing = @([decimal]8.902, [decimal]11.719, [decimal]4.720)
}
Write-Output ''
Write-Output 'TTM BASELINE RECOMPUTATION'
foreach ($line in $baselineLines.GetEnumerator()) {
    $ttm = $line.Value[0] + $line.Value[1] - $line.Value[2]
    Write-Output ('{0}|FY25={1:N3}|9M26={2:N3}|9M25={3:N3}|TTM={4:N3}' -f $line.Key, $line.Value[0], $line.Value[1], $line.Value[2], $ttm)
}
$ttmOwnerCash = [decimal]-3.431 + [decimal]10.851 - [decimal]54.960 - [decimal]-2.009 - [decimal]0.866 + [decimal]15.901
Write-Output ('OwnerCash|-3.431 + 10.851 - 54.960 - (-2.009) - 0.866 + 15.901 = {0:N3}' -f $ttmOwnerCash)

$auditResults = [ordered]@{}
$auditPreFade = [ordered]@{}
Write-Output ''
Write-Output 'INDEPENDENT OUTCOME RECOMPUTATION'
foreach ($outcome in $outcomes) {
    $audit = Audit-Outcome $outcome $false
    $auditResults[$outcome.Id] = $audit
    if ($outcome.EventPeriod -eq 0) { $auditPreFade[$outcome.Id] = Audit-Outcome $outcome $true }
    $modeledValue = $results[$outcome.Id].PerShare
    $difference = $audit.PerShare - $modeledValue
    Write-Output ('{0}|modeled={1:N8}|recomputed={2:N8}|difference={3:N12}|PVflows={4:N6}|PVterminal={5:N6}|unfloored={6:N6}|max identity error={7}' -f $outcome.Id, $modeledValue, $audit.PerShare, $difference, $audit.PvFlows, $audit.PvTerminal, $audit.UnflooredEquity, $audit.MaxIdentityCheck)
    if ($audit.Terminal) {
        $oldTerminal = $results[$outcome.Id].Terminal
        Write-Output ('{0} terminal|old g/reinvestment(NI)={1:P4}|old pre-tax balance-sheet return={2:P4}|NOPAT={3:N6}|net investment={4:N6}|reinvestment/NOPAT={5:P4}|corrected g/reinvestment={6:P4}|incremental NOPAT return={7:P4}|pre-fade value={8:N8}' -f $outcome.Id, $oldTerminal.IncrementalReturn, $oldTerminal.BalanceSheetReturn, $audit.Terminal.NOPAT, $audit.Terminal.NetInvestment, $audit.Terminal.NopatReinvestmentRate, $audit.Terminal.GrowthOverNopatReinvestment, $audit.Terminal.IncrementalNopatReturn, $auditPreFade[$outcome.Id].PerShare)
    }
}

$auditProbabilitySum = [decimal]0
$auditWeightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $auditProbabilitySum += $probabilities[$outcome.Id]
    $auditWeightedValue += $probabilities[$outcome.Id] * $auditResults[$outcome.Id].PerShare
}
Write-Output ("RATE|Treasury {0} + ERP {1} = r {2}" -f $treasury10y, $impliedErp, $r)
Write-Output ("PROBABILITIES|sum={0}" -f $auditProbabilitySum)
Write-Output ('WEIGHTED|recomputed={0:N8}' -f $auditWeightedValue)

# Period-1 comparisons and depreciation plausibility.
$q3AnnualizedRevenue = [decimal]14.575 * [decimal]4
$q3AnnualizedCapex = [decimal]19.593 * [decimal]4
$q3AnnualizedDa = [decimal]3.644 * [decimal]4
$q3NormalizedOpMargin = ([decimal]2.791 + [decimal]1.217 + [decimal]0.008) / [decimal]14.575
Write-Output ''
Write-Output ('P1 COMPARATOR|Q3 annualized revenue={0:N3}|normalized margin={1:P4}|capex={2:N3}|DA={3:N3}|Q1 guidance=33-37|Q4 capex guidance=35-40' -f $q3AnnualizedRevenue, $q3NormalizedOpMargin, $q3AnnualizedCapex, $q3AnnualizedDa)
foreach ($outcome in $outcomes) {
    $p1 = $auditResults[$outcome.Id].Rows[0]
    Write-Output ('{0}|revenue={1:N3}|margin={2:P4}|capex={3:N3}|DA={4:N3}|revenue vs run rate={5:P2}|capex vs run rate={6:P2}|DA vs run rate={7:P2}' -f $outcome.Id, $p1.Revenue, ($p1.OperatingIncome/$p1.Revenue), $p1.Capex, $p1.DA, ($p1.Revenue/$q3AnnualizedRevenue-[decimal]1), ($p1.Capex/$q3AnnualizedCapex-[decimal]1), ($p1.DA/$q3AnnualizedDa-[decimal]1))
}

# Finding R2: the stated minimum operating cash was omitted from the invested-capital
# denominator used to calculate L. First isolate the error using the model's $25bn
# reserve, before updating the amount of that reserve.
$oldOperatingLiquidity = [decimal]25
$lIncludingOldOperatingCash = $openingDebt / ($openingInvestedCapital + $oldOperatingLiquidity)
$l25Results = [ordered]@{}
$r2Effects = [ordered]@{}
$r2WeightedEffect = [decimal]0
Write-Output ''
Write-Output ('R2 LEVERAGE|reported debt={0:N6}|IC excluding cash={1:N6}|operating cash={2:N6}|modeled L={3:P6}|corrected L={4:P6}' -f $openingDebt, $openingInvestedCapital, $oldOperatingLiquidity, $L, $lIncludingOldOperatingCash)
foreach ($outcome in $outcomes) {
    $result = Audit-Outcome $outcome $false $lIncludingOldOperatingCash $excessAssets
    $l25Results[$outcome.Id] = $result
    $effect = $result.PerShare - $auditResults[$outcome.Id].PerShare
    $r2Effects[$outcome.Id] = $effect
    $r2WeightedEffect += $probabilities[$outcome.Id] * $effect
    Write-Output ('R2 {0}|modeled={1:N8}|cash-in-IC={2:N8}|effect={3:N8}|unfloored={4:N8}' -f $outcome.Id, $auditResults[$outcome.Id].PerShare, $result.PerShare, $effect, ($result.UnflooredEquity/$shares))
}
Write-Output ('R2 weighted effect={0:N8}' -f $r2WeightedEffect)

function Get-ComputeMoatEffect {
    param($InputOutcome, $InputAudit, [decimal]$InputL)
    $last = $InputAudit.Rows[-1]
    $terminal = $InputAudit.Terminal
    $computeP10 = $last.ComputeRevenue
    $computeIncrementalNopat = $computeP10 * $g * $InputOutcome.SiMargin[9] * ([decimal]1 - [decimal]0.21)
    $requiredInvestmentAtR = $computeIncrementalNopat / $r
    $existingAllocatedInvestment = $terminal.NetInvestment * ($computeP10 / $last.Revenue)
    $additionalInvestment = $requiredInvestmentAtR - $existingAllocatedInvestment
    if ($additionalInvestment -lt 0) { $additionalInvestment = [decimal]0 }
    $ownerCashReduction = ([decimal]1 - $InputL) * $additionalInvestment
    $perShareEffect = -($ownerCashReduction / ($r - $g) / $last.DiscountFactor / $shares)
    return [pscustomobject]@{
        ComputeP10 = $computeP10
        IncrementalNopat = $computeIncrementalNopat
        ExistingInvestment = $existingAllocatedInvestment
        RequiredInvestment = $requiredInvestmentAtR
        AdditionalInvestment = $additionalInvestment
        OwnerCashReduction = $ownerCashReduction
        PerShareEffect = $perShareEffect
        CorrectedTerminalNetInvestment = $terminal.NetInvestment + $additionalInvestment
        CorrectedTerminalNetBorrowing = $InputL * ($terminal.NetInvestment + $additionalInvestment)
        CorrectedTerminalOwnerCash = $terminal.OwnerCash - $ownerCashReduction
    }
}

# Finding R3: remove unsupported terminal excess returns from external compute only.
# Existing terminal net investment is allocated to compute by its revenue share;
# required compute investment is incremental after-tax SI profit divided by r.
$computeMoatEffectsAtL25 = [ordered]@{}
$r3Effects = [ordered]@{}
$r3WeightedEffect = [decimal]0
foreach ($outcome in $outcomes) { $r3Effects[$outcome.Id] = [decimal]0 }
foreach ($id in @('O1','O2')) {
    $outcome = $outcomes | Where-Object Id -eq $id
    $audit = $l25Results[$id]
    $terminal = $audit.Terminal
    $effect = Get-ComputeMoatEffect $outcome $audit $lIncludingOldOperatingCash
    $computeMoatEffectsAtL25[$id] = $effect
    $r3Effects[$id] = $effect.PerShareEffect
    Write-Output ('R3 {0}|P10 compute revenue={1:N6}|incremental NOPAT={2:N6}|allocated net investment={3:N6}|required at r={4:N6}|additional={5:N6}|terminal net investment {6:N6}->{7:N6}|terminal borrowing {8:N6}->{9:N6}|terminal owner cash {10:N6}->{11:N6}|per-share effect={12:N8}' -f $id, $effect.ComputeP10, $effect.IncrementalNopat, $effect.ExistingInvestment, $effect.RequiredInvestment, $effect.AdditionalInvestment, $terminal.NetInvestment, $effect.CorrectedTerminalNetInvestment, $terminal.NetBorrowing, $effect.CorrectedTerminalNetBorrowing, $terminal.OwnerCash, $effect.CorrectedTerminalOwnerCash, $effect.PerShareEffect)
}
foreach ($outcome in $outcomes) { $r3WeightedEffect += $probabilities[$outcome.Id] * $r3Effects[$outcome.Id] }
Write-Output ('R3 weighted effect={0:N8}' -f $r3WeightedEffect)

# Finding R4: update the operating-liquidity reserve using the research stage's
# one-quarter spending method, but with management's current Q4 capex guidance.
$q3CashOperatingCost = [decimal]11.784 - [decimal]3.644 - [decimal]2.363
$q4CapexGuidanceMidpoint = ([decimal]35 + [decimal]40) / [decimal]2
$updatedOperatingLiquidity = $q3CashOperatingCost + $q4CapexGuidanceMidpoint
$excessAssetReduction = $updatedOperatingLiquidity - $oldOperatingLiquidity
$correctedExcessAssets = $excessAssets - $excessAssetReduction
$cashPerShareEffect = -$excessAssetReduction / $shares
$lIncludingUpdatedOperatingCash = $openingDebt / ($openingInvestedCapital + $updatedOperatingLiquidity)
Write-Output ('R4|Q3 cash operating cost={0:N6}|Q4 capex midpoint={1:N6}|updated reserve={2:N6}|old reserve={3:N6}|excess-asset reduction={4:N6}|corrected excess assets={5:N6}|L {6:P6}->{7:P6}|cash-only per-share effect={8:N8}' -f $q3CashOperatingCost, $q4CapexGuidanceMidpoint, $updatedOperatingLiquidity, $oldOperatingLiquidity, $excessAssetReduction, $correctedExcessAssets, $lIncludingOldOperatingCash, $lIncludingUpdatedOperatingCash, $cashPerShareEffect)

$correctedValues = [ordered]@{}
$correctedWeighted = [decimal]0
$r4Effects = [ordered]@{}
$r4WeightedEffect = [decimal]0
Write-Output ''
Write-Output 'CORRECTED VALUES'
foreach ($outcome in $outcomes) {
    $baseValue = $auditResults[$outcome.Id].PerShare
    $afterR2 = $l25Results[$outcome.Id].PerShare
    $afterR3Unfloored = $l25Results[$outcome.Id].UnflooredEquity + $r3Effects[$outcome.Id] * $shares
    $afterR3 = if ($afterR3Unfloored -gt 0) { $afterR3Unfloored / $shares } else { [decimal]0 }

    $finalBase = Audit-Outcome $outcome $false $lIncludingUpdatedOperatingCash $correctedExcessAssets
    $finalR3Effect = [decimal]0
    $finalComputeEffect = $null
    if ($outcome.Id -in @('O1','O2')) {
        $finalComputeEffect = Get-ComputeMoatEffect $outcome $finalBase $lIncludingUpdatedOperatingCash
        $finalR3Effect = $finalComputeEffect.PerShareEffect
    }
    $unflooredCorrected = $finalBase.UnflooredEquity + $finalR3Effect * $shares
    $correctedValue = if ($unflooredCorrected -gt 0) { $unflooredCorrected / $shares } else { [decimal]0 }
    $r4Effect = $correctedValue - $afterR3
    $r4Effects[$outcome.Id] = $r4Effect
    $correctedValues[$outcome.Id] = $correctedValue
    $correctedWeighted += $probabilities[$outcome.Id] * $correctedValue
    $r4WeightedEffect += $probabilities[$outcome.Id] * $r4Effect
    $adjustedPvTerminal = $finalBase.PvTerminal + $finalR3Effect * $shares
    Write-Output ('{0}|modeled={1:N8}|R2={2:N8}|R3={3:N8}|R4={4:N8}|corrected={5:N8}|PV flows={6:N6}|adjusted PV terminal={7:N6}|excess={8:N6}|unfloored corrected={9:N8}' -f $outcome.Id, $baseValue, $r2Effects[$outcome.Id], $r3Effects[$outcome.Id], $r4Effect, $correctedValue, $finalBase.PvFlows, $adjustedPvTerminal, $correctedExcessAssets, ($unflooredCorrected/$shares))
    if ($finalComputeEffect) {
        Write-Output ('{0} final terminal|net investment {1:N6}->{2:N6}|net borrowing {3:N6}->{4:N6}|owner cash {5:N6}->{6:N6}|compute correction at final L={7:N8}/share' -f $outcome.Id, $finalBase.Terminal.NetInvestment, $finalComputeEffect.CorrectedTerminalNetInvestment, $finalBase.Terminal.NetBorrowing, $finalComputeEffect.CorrectedTerminalNetBorrowing, $finalBase.Terminal.OwnerCash, $finalComputeEffect.CorrectedTerminalOwnerCash, $finalComputeEffect.PerShareEffect)
    }
}
Write-Output ('R2 weighted effect={0:N8}|R3 weighted effect={1:N8}|R4 weighted effect={2:N8}|total effect={3:N8}|corrected weighted={4:N8}' -f $r2WeightedEffect, $r3WeightedEffect, $r4WeightedEffect, ($correctedWeighted-$auditWeightedValue), $correctedWeighted)
