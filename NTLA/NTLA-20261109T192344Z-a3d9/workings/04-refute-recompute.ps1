$ErrorActionPreference = 'Stop'

# NTLA Stage 04 refutation and independent arithmetic checks.
# Money amounts are USD millions unless stated otherwise.
$decimalTest = [decimal]'0.10' + [decimal]'0.20'
if ($decimalTest -ne [decimal]'0.30') { throw 'Decimal arithmetic test failed' }

# Load the stated model inputs and schedules, suppressing its report output.  Every
# valuation below is then recomputed from the schedule components rather than by
# accepting the model's reported totals.
$modelReport = . .\03-model-dcf.ps1

function Floor-Zero([decimal]$value) {
    if ($value -gt [decimal]0) { return $value }
    return [decimal]0
}

function Get-IndependentCheck($scenario) {
    $dfs = Get-DiscountFactors $r
    $pvOwner = [decimal]0
    $maxBridgeDifference = [decimal]0
    $rolledIC = $openingInvestedCapital
    foreach ($row in $scenario.Rows) {
        $bridge = $row.NetIncome + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
        $difference = [decimal][math]::Abs([double]($bridge - $row.OwnerCash))
        if ($difference -gt $maxBridgeDifference) { $maxBridgeDifference = $difference }
        $pvOwner += $bridge * $dfs[$row.Period-1]
        $rolledIC += $row.Capex - $row.DA + $row.WCInvestment + $row.OtherReinvestment
    }

    $pvTerminal = [decimal]0
    if ($scenario.Terminal -ne $null) {
        $pvTerminal = ($scenario.Terminal.OwnerCash / ($r - $g)) * $dfs[9]
    }
    $settlement = [decimal]0
    if ($scenario.Definition.Runoff) {
        $settlement = $scenario.Rows[9].Debt * [decimal]'1.07' * $dfs[9]
    }
    $assetAdd = if ($scenario.Definition.Distress) { [decimal]0 } else { $excessAssets }
    $unfloored = $pvOwner + $pvTerminal + $assetAdd - $settlement
    $equity = Floor-Zero $unfloored
    return [pscustomobject]@{
        PVOwner=$pvOwner
        PVTerminal=$pvTerminal
        Settlement=$settlement
        Unfloored=$unfloored
        PerShare=$equity/$shares
        MaxBridgeDifference=$maxBridgeDifference
        RolledIC=$rolledIC
        ICRollDifference=$rolledIC-$scenario.Rows[9].InvestedCapital
    }
}

# Filing-derived TTM baseline recheck: FY 2025 + 9M 2026 - 9M 2025.
$ttmInputs = @(
    [pscustomobject]@{Line='Revenue'; FY25=[decimal]'67.671'; YTD26=[decimal]'29.870'; YTD25=[decimal]'44.654'},
    [pscustomobject]@{Line='Net income'; FY25=[decimal]'-412.694'; YTD26=[decimal]'-330.350'; YTD25=[decimal]'-316.908'},
    [pscustomobject]@{Line='D&A'; FY25=[decimal]'9.767'; YTD26=[decimal]'6.207'; YTD25=[decimal]'7.387'},
    [pscustomobject]@{Line='Capex'; FY25=[decimal]'1.129'; YTD26=[decimal]'2.776'; YTD25=[decimal]'1.003'},
    [pscustomobject]@{Line='WC investment'; FY25=[decimal]'54.698'; YTD26=[decimal]'28.769'; YTD25=[decimal]'49.596'},
    [pscustomobject]@{Line='SBC'; FY25=[decimal]'80.219'; YTD26=[decimal]'45.950'; YTD25=[decimal]'63.480'}
)
foreach ($line in $ttmInputs) {
    $line | Add-Member -NotePropertyName TTM -NotePropertyValue ($line.FY25 + $line.YTD26 - $line.YTD25)
}
$ttmOwnerCash = [decimal]'-426.136' + [decimal]'8.587' - [decimal]'2.902' - [decimal]'33.871' + [decimal]'75.000'

# R1: use the filed Q3 cash-flow run rate, including capex, for the 40-day
# September 30-to-November 9 valuation-date stub.
$q3OperatingCashUse = [decimal]'285.889' - [decimal]'200.459'
$q3Capex = [decimal]'2.776' - [decimal]'1.888'
$correctedStubBurn = ($q3OperatingCashUse + $q3Capex) * [decimal]4 * $stubDays / [decimal]365
$correctedExcessAssets = $grossExcessAssets - $correctedStubBurn
$excessAssetCorrection = $correctedExcessAssets - $excessAssets

# R3: post-September 30 awards known by the valuation date were absent from the
# September award roll-forward and are not issued cover-page common shares.
$october1RSUs = [decimal]'0.044450'
$october26RSUs = [decimal]'0.199822'
$november1RSUs = [decimal]'0.012900'
$october26Options = [decimal]'0.275061'
$correctedShares = $shares + $october1RSUs + $october26RSUs + $november1RSUs

# R4: the filed maturity cash obligation is principal plus a 4.75% exit fee.
# Convert the carrying amount to that cash obligation instead of calling 1.07 an
# exit-fee rate.
$initialPrincipal = [decimal]'75.000'
$maturityExitFeeRate = [decimal]'0.0475'
$maturityCashObligation = $initialPrincipal * ([decimal]1 + $maturityExitFeeRate)
$carryingToMaturityCashFactor = $maturityCashObligation / $openingDebt

function Get-CorrectedValue($scenario, [bool]$correctStub, [bool]$correctTerminal, [bool]$correctRunoffSettlement, [decimal]$shareCount) {
    $dfs = Get-DiscountFactors $r
    $check = Get-IndependentCheck $scenario
    $assetAdd = if ($scenario.Definition.Distress) { [decimal]0 } elseif ($correctStub) { $correctedExcessAssets } else { $excessAssets }

    $terminalNOPAT = [decimal]0
    $terminalOwnerCash = [decimal]0
    $terminalPV = [decimal]0
    $actualTerminalROC = [decimal]0
    $terminalWasCapped = $false
    if ($scenario.Terminal -ne $null) {
        $p10 = $scenario.Rows[9]
        $actualTerminalROC = $scenario.Terminal.NOPAT / $p10.InvestedCapital
        $terminalNOPAT = $scenario.Terminal.NOPAT
        $terminalOwnerCash = $scenario.Terminal.OwnerCash
        if ($correctTerminal) {
            $competitiveNOPAT = $r * $p10.InvestedCapital
            if ($terminalNOPAT -gt $competitiveNOPAT) {
                $terminalWasCapped = $true
                $terminalNOPAT = $competitiveNOPAT
                $terminalEBIT = $terminalNOPAT / [decimal]'0.79'
                $terminalInterest = $p10.Debt * [decimal]'0.111'
                $terminalPretax = $terminalEBIT - $terminalInterest
                $terminalNI = if ($terminalPretax -gt [decimal]0) { $terminalPretax * [decimal]'0.79' } else { $terminalPretax }
                $terminalNetInvestment = $terminalNOPAT * $g / $r
                $terminalNetBorrowing = $L * $terminalNetInvestment
                $terminalOwnerCash = $terminalNI - $terminalNetInvestment + $terminalNetBorrowing
            }
        }
        $terminalPV = ($terminalOwnerCash / ($r - $g)) * $dfs[9]
    }

    $settlementPV = [decimal]0
    if ($scenario.Definition.Runoff) {
        $factor = if ($correctRunoffSettlement) { $carryingToMaturityCashFactor } else { [decimal]'1.07' }
        $settlementPV = $scenario.Rows[9].Debt * $factor * $dfs[9]
    }
    $unfloored = $check.PVOwner + $terminalPV + $assetAdd - $settlementPV
    $equity = Floor-Zero $unfloored
    return [pscustomobject]@{
        Unfloored=$unfloored
        PerShare=$equity/$shareCount
        UnflooredPerShare=$unfloored/$shareCount
        PVOwner=$check.PVOwner
        PVTerminal=$terminalPV
        SettlementPV=$settlementPV
        TerminalNOPAT=$terminalNOPAT
        TerminalOwnerCash=$terminalOwnerCash
        ActualTerminalROC=$actualTerminalROC
        TerminalWasCapped=$terminalWasCapped
    }
}

$checks = @{}
$stage0 = @{}
$stage1 = @{}
$stage2 = @{}
$stage3 = @{}
$stage4 = @{}
foreach ($scenario in $scenarios) {
    $id = $scenario.Definition.ID
    $checks[$id] = Get-IndependentCheck $scenario
    $stage0[$id] = Get-CorrectedValue $scenario $false $false $false $shares
    $stage1[$id] = Get-CorrectedValue $scenario $true  $false $false $shares
    $stage2[$id] = Get-CorrectedValue $scenario $true  $true  $false $shares
    $stage3[$id] = Get-CorrectedValue $scenario $true  $true  $false $correctedShares
    $stage4[$id] = Get-CorrectedValue $scenario $true  $true  $true  $correctedShares
}

function Get-WeightedValue($values) {
    $weighted = [decimal]0
    foreach ($scenario in $scenarios) {
        $weighted += $scenario.Definition.Probability * $values[$scenario.Definition.ID].PerShare
    }
    return $weighted
}
$weighted0 = Get-WeightedValue $stage0
$weighted1 = Get-WeightedValue $stage1
$weighted2 = Get-WeightedValue $stage2
$weighted3 = Get-WeightedValue $stage3
$weighted4 = Get-WeightedValue $stage4

# Non-applied gross-option sensitivity.  This deliberately ignores exercise
# proceeds and is therefore an upper dilution estimate, not the corrected base.
$grossOptionShares = $correctedShares + $october26Options
$grossOptionSensitivity = @{}
$grossOptionWeighted = [decimal]0
foreach ($scenario in $scenarios) {
    $id = $scenario.Definition.ID
    $grossOptionPerShare = (Floor-Zero $stage4[$id].Unfloored) / $grossOptionShares
    $grossOptionSensitivity[$id] = $grossOptionPerShare
    $grossOptionWeighted += $scenario.Definition.Probability * $grossOptionPerShare
}

# Non-applied adoption sensitivity.  The company-sponsored physician research
# reported willingness for 54% of about 4,000 managed patients (2,160); this is
# not a hard market cap, so it remains a sensitivity rather than a correction.
$originalBroadTreatments = @($haeBroadTreatments)
$surveyStarts = [decimal]'4000' * [decimal]'0.54'
$modeledBroadStarts = [decimal]0
foreach ($value in $originalBroadTreatments) { $modeledBroadStarts += $value }
$surveyScale = $surveyStarts / $modeledBroadStarts
$haeBroadTreatments = @()
foreach ($value in $originalBroadTreatments) { $haeBroadTreatments += $value * $surveyScale }
$adoptionSensitivity = @{}
foreach ($definition in $outcomeDefinitions | Where-Object { $_.ID -in @('O1','O2') }) {
    $sensitiveScenario = Build-Scenario $definition
    $adoptionSensitivity[$definition.ID] = Get-CorrectedValue $sensitiveScenario $true $true $true $correctedShares
}
$haeBroadTreatments = $originalBroadTreatments

# Period-1 run-rate recheck.
$q3RevenueAnnualized = [decimal]'7.163' * [decimal]4
$q3OperatingLossAnnualized = [decimal]'122.325' * [decimal]4
$q3OperatingMargin = -$q3OperatingLossAnnualized / $q3RevenueAnnualized
$q3CapexAnnualized = $q3Capex * [decimal]4
$q3DAAnnualized = ([decimal]'6.207' - [decimal]'4.284') * [decimal]4

"Known decimal test: 0.10 + 0.20 = $decimalTest"
"TTM baseline"
$ttmInputs | Format-Table -AutoSize | Out-String
"TTM owner cash: $ttmOwnerCash"
"Rate: $treasury10Y + $impliedERP = $r; probability sum=$probabilitySum"
"Q3 cash use: $q3OperatingCashUse; Q3 capex: $q3Capex"
"Original stub burn: $stubBurn; corrected stub burn: $correctedStubBurn"
"Original excess assets: $excessAssets; corrected: $correctedExcessAssets; correction: $excessAssetCorrection"
"Original shares: $shares; corrected shares: $correctedShares"
"Maturity obligation: $maturityCashObligation; carrying-to-cash factor: $carryingToMaturityCashFactor"
"P1 run rates: revenue=$q3RevenueAnnualized; margin=$q3OperatingMargin; capex=$q3CapexAnnualized; DA=$q3DAAnnualized"
""
"Independent model and correction checks"
$(foreach ($scenario in $scenarios) {
    $id = $scenario.Definition.ID
    [pscustomobject]@{
        ID=$id
        Model=$scenario.PerShare
        Recomputed=$checks[$id].PerShare
        BridgeMaxDiff=$checks[$id].MaxBridgeDifference
        ICRollDiff=$checks[$id].ICRollDifference
        ActualTerminalROC=$stage0[$id].ActualTerminalROC
        AfterR1=$stage1[$id].PerShare
        AfterR2=$stage2[$id].PerShare
        AfterR3=$stage3[$id].PerShare
        AfterR4=$stage4[$id].PerShare
        CorrectedUnfloored=$stage4[$id].UnflooredPerShare
        CorrectedPVTerminal=$stage4[$id].PVTerminal
    }
}) | Format-Table -AutoSize | Out-String
"Weighted: original=$weighted0; R1=$weighted1; R2=$weighted2; R3=$weighted3; R4=$weighted4"
"Gross new-option sensitivity: shares=$grossOptionShares; weighted=$grossOptionWeighted"
""
"Pre-fade sensitivity recheck"
$scenarios | ForEach-Object { [pscustomobject]@{ID=$_.Definition.ID; Model=$_.PerShare; P7Ratios=$_.PreFadePerShare} } | Format-Table -AutoSize | Out-String
""
"Non-applied HAE adoption sensitivity"
$(foreach ($id in @('O1','O2')) {
    [pscustomobject]@{ID=$id; CorrectedBase=$stage4[$id].PerShare; SurveyScaled=$adoptionSensitivity[$id].PerShare; Effect=$adoptionSensitivity[$id].PerShare-$stage4[$id].PerShare}
}) | Format-Table -AutoSize | Out-String
