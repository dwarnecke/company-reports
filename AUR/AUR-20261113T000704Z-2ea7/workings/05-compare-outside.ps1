$ErrorActionPreference = 'Stop'

# Aurora Innovation (AUR) compare-stage calculations.
# All monetary inputs and outputs are USD millions except per-share amounts.
# The script reuses the independently reconstructed outcome cash flows from the
# refute stage, then re-bases outside calendar-year estimates to the valuation-
# anniversary periods ending 2027-11-12 and 2028-11-12.

$KnownTest = [decimal]1.25 + [decimal]2.75
if ($KnownTest -ne [decimal]4.00) { throw 'Decimal arithmetic test failed.' }

# Dot-source the refute reconstruction while suppressing its report output.
$RefuteStageOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

# Simply Wall St consensus table, last updated 2026-11-01. Earnings means GAAP
# net income in the source table. FY2026 actual YTD values are from Aurora's
# Q3 2026 filing and are removed before the remaining Q4 estimate is prorated.
$ConsensusFy2026Revenue = [decimal]9
$ConsensusFy2026NetIncome = [decimal]-977
$Actual9m2026Revenue = [decimal]6
$Actual9m2026NetIncome = [decimal]-727
$ConsensusFy2027Revenue = [decimal]150
$ConsensusFy2027NetIncome = [decimal]-1018
$ConsensusFy2028Revenue = [decimal]804
$ConsensusFy2028NetIncome = [decimal]-773

$DaysRemainingQ4AfterValuation = [decimal]49
$DaysQ4 = [decimal]92
$Days2027ThroughNovember12 = [decimal]316
$DaysRemaining2027AfterNovember12 = [decimal]49
$Days2027 = [decimal]365
$Days2028ThroughNovember12 = [decimal]317
$Days2028 = [decimal]366

$ConsensusQ4Revenue = $ConsensusFy2026Revenue - $Actual9m2026Revenue
$ConsensusQ4NetIncome = $ConsensusFy2026NetIncome - $Actual9m2026NetIncome
$ConsensusP1Revenue = $ConsensusQ4Revenue * $DaysRemainingQ4AfterValuation / $DaysQ4 + $ConsensusFy2027Revenue * $Days2027ThroughNovember12 / $Days2027
$ConsensusP1NetIncome = $ConsensusQ4NetIncome * $DaysRemainingQ4AfterValuation / $DaysQ4 + $ConsensusFy2027NetIncome * $Days2027ThroughNovember12 / $Days2027
$ConsensusP2Revenue = $ConsensusFy2027Revenue * $DaysRemaining2027AfterNovember12 / $Days2027 + $ConsensusFy2028Revenue * $Days2028ThroughNovember12 / $Days2028
$ConsensusP2NetIncome = $ConsensusFy2027NetIncome * $DaysRemaining2027AfterNovember12 / $Days2027 + $ConsensusFy2028NetIncome * $Days2028ThroughNovember12 / $Days2028
$ConsensusP1Eps = $ConsensusP1NetIncome / $Shares
$ConsensusP2Eps = $ConsensusP2NetIncome / $Shares

# Model P1/P2 series after the refute stage. O4 is an exit schedule and was not
# returned row-by-row, so its stated inputs are re-entered here.
$O4P1Revenue = [decimal]20
$O4P1NetIncome = [decimal]-795
$O4P2Revenue = [decimal]10
$O4P2NetIncome = [decimal]-430

function Get-WeightedSeries {
    param([int]$RowIndex)
    if ($RowIndex -eq 0) {
        $O4Revenue = $O4P1Revenue
        $O4NetIncome = $O4P1NetIncome
    } else {
        $O4Revenue = $O4P2Revenue
        $O4NetIncome = $O4P2NetIncome
    }
    $Revenue = $RevisedProbabilities.O1 * $O1.Rows[$RowIndex].Revenue +
               $RevisedProbabilities.O2 * $O2.Rows[$RowIndex].Revenue +
               $RevisedProbabilities.O3 * $O3.Rows[$RowIndex].Revenue +
               $RevisedProbabilities.O4 * $O4Revenue
    $NetIncome = $RevisedProbabilities.O1 * $O1.Rows[$RowIndex].NetIncome +
                 $RevisedProbabilities.O2 * $O2.Rows[$RowIndex].NetIncome +
                 $RevisedProbabilities.O3 * $O3.Rows[$RowIndex].NetIncome +
                 $RevisedProbabilities.O4 * $O4NetIncome
    return [pscustomobject]@{ Revenue=$Revenue; NetIncome=$NetIncome; Eps=$NetIncome/$Shares }
}

$WeightedP1 = Get-WeightedSeries -RowIndex 0
$WeightedP2 = Get-WeightedSeries -RowIndex 1

# Gap decomposition against O2, the highest-probability outcome. Basis is a
# disclosed proxy: the latest quarter's $10m other income annualized to $40m.
# The source does not disclose analyst basis detail. Derivative remeasurement is
# set to zero because neither its sign nor analysts' forecast can be established.
$BasisProxy = [decimal]10 * [decimal]4

function Get-GapDecomposition {
    param(
        [decimal]$ConsensusRevenue,
        [decimal]$ConsensusNetIncome,
        [decimal]$OutcomeRevenue,
        [decimal]$OutcomeNetIncome
    )
    $Gap = $ConsensusNetIncome - $OutcomeNetIncome
    $OutcomeNetMargin = $OutcomeNetIncome / $OutcomeRevenue
    $Scale = ($ConsensusRevenue - $OutcomeRevenue) * $OutcomeNetMargin
    $Margin = $Gap - $BasisProxy - $Scale
    $Check = $BasisProxy + $Scale + $Margin - $Gap
    if ($Check -gt [decimal]0.000000001 -or $Check -lt [decimal]-0.000000001) { throw 'Gap decomposition failed.' }
    return [pscustomobject]@{ Gap=$Gap; Basis=$BasisProxy; Scale=$Scale; Margin=$Margin; Check=$Check; OutcomeNetMargin=$OutcomeNetMargin }
}

$GapP1 = Get-GapDecomposition -ConsensusRevenue $ConsensusP1Revenue -ConsensusNetIncome $ConsensusP1NetIncome -OutcomeRevenue $O2.Rows[0].Revenue -OutcomeNetIncome $O2.Rows[0].NetIncome
$GapP2 = Get-GapDecomposition -ConsensusRevenue $ConsensusP2Revenue -ConsensusNetIncome $ConsensusP2NetIncome -OutcomeRevenue $O2.Rows[1].Revenue -OutcomeNetIncome $O2.Rows[1].NetIncome

# Standalone P1 current-R&D-run-rate sensitivity. It does not alter later years
# and is not applied because the filing supplies no forward R&D guide.
$Q3AnnualizedRAndD = [decimal]203 * [decimal]4
function Get-P1RndEffect {
    param([decimal]$ModeledRAndD, [decimal]$CurrentAnnualizedRAndD, [decimal]$CurrentValue)
    $ExpenseChange = $CurrentAnnualizedRAndD - $ModeledRAndD
    $Factor = [decimal]1 + $Hurdle
    $EffectBeforeFloor = -$ExpenseChange / $Factor / $Shares
    $NewValue = $CurrentValue + $EffectBeforeFloor
    if ($NewValue -lt 0) { $NewValue = [decimal]0 }
    return [pscustomobject]@{ ExpenseChange=$ExpenseChange; Effect=$NewValue-$CurrentValue; EffectBeforeFloor=$EffectBeforeFloor; NewValue=$NewValue }
}
$RndO1 = Get-P1RndEffect -ModeledRAndD ([decimal]650) -CurrentAnnualizedRAndD $Q3AnnualizedRAndD -CurrentValue $O1.CorrectedValue
$RndO2 = Get-P1RndEffect -ModeledRAndD ([decimal]670) -CurrentAnnualizedRAndD $Q3AnnualizedRAndD -CurrentValue $O2.CorrectedValue
$RndO3 = Get-P1RndEffect -ModeledRAndD ([decimal]650) -CurrentAnnualizedRAndD $Q3AnnualizedRAndD -CurrentValue $O3.CorrectedValue
$RndO4 = Get-P1RndEffect -ModeledRAndD ([decimal]600) -CurrentAnnualizedRAndD $Q3AnnualizedRAndD -CurrentValue $O4.CorrectedValue
$RndWeightedEffect = $RevisedProbabilities.O1*$RndO1.Effect + $RevisedProbabilities.O2*$RndO2.Effect + $RevisedProbabilities.O3*$RndO3.Effect + $RevisedProbabilities.O4*$RndO4.Effect

# Morningstar convention diagnostic. The accessible reproduction of its report
# states a 12.5% WACC. Substituting that rate into this FCFE-style owner-cash
# model is only a convention bridge, not an application or a methodological
# endorsement. The original cash-flow basis and every operating driver remain.
$MorningstarWacc = [decimal]0.1250

function Get-RateDiscountFactor {
    param([decimal]$Rate, [int]$Period)
    $Factor = [decimal]1
    for ($i = 1; $i -le $Period; $i++) { $Factor *= ([decimal]1 + $Rate) }
    return [decimal]1 / $Factor
}

function Get-OperatingValueAtRate {
    param([object]$Case, [decimal]$Rate)
    $PvForecast = [decimal]0
    foreach ($Row in $Case.Rows) {
        $PvForecast += $Row.OwnerCash * (Get-RateDiscountFactor -Rate $Rate -Period $Row.Period)
    }
    $PvTerminal = ($Case.TerminalOwnerCash / ($Rate - $TerminalGrowth)) * (Get-RateDiscountFactor -Rate $Rate -Period 10)

    # Revalue the finite NOL shield at the alternative rate using the same tax
    # and 80%-offset convention as the corrected refute schedule.
    $TaxShieldPv = [decimal]0
    $TerminalNol = [decimal]$Case.EndingNolP10
    $FutureOperatingIncome = [decimal]$Case.Rows[9].OperatingIncome * ([decimal]1 + $TerminalGrowth)
    for ($Period = 11; $Period -le 500 -and $TerminalNol -gt 0; $Period++) {
        $NormalTax = if ($FutureOperatingIncome -gt 0) { $FutureOperatingIncome * $TaxRate } else { [decimal]0 }
        $ActualTax = Get-Tax -PretaxIncome $FutureOperatingIncome -Nol $TerminalNol
        $TaxShieldPv += ($NormalTax - $ActualTax.Tax) * (Get-RateDiscountFactor -Rate $Rate -Period $Period)
        $TerminalNol = $ActualTax.EndingNol
        $FutureOperatingIncome *= ([decimal]1 + $TerminalGrowth)
    }
    $Unfloored = ($PvForecast + $PvTerminal + $TaxShieldPv + $CorrectedExcessAssets) / $Shares
    $Value = if ($Unfloored -lt 0) { [decimal]0 } else { $Unfloored }
    return [pscustomobject]@{ Value=$Value; Unfloored=$Unfloored; PvForecast=$PvForecast; PvTerminal=$PvTerminal; TaxShieldPv=$TaxShieldPv }
}

function Get-ExitValueAtRate {
    param([decimal]$Rate)
    $OwnerCash1 = [decimal]-810
    $OwnerCash2 = [decimal]-480
    $CommonRecovery = [decimal]65.9
    $Pv = $OwnerCash1*(Get-RateDiscountFactor -Rate $Rate -Period 1) + ($OwnerCash2+$CommonRecovery)*(Get-RateDiscountFactor -Rate $Rate -Period 2)
    $Unfloored = ($Pv + $CorrectedExcessAssets) / $Shares
    $Value = if ($Unfloored -lt 0) { [decimal]0 } else { $Unfloored }
    return [pscustomobject]@{ Value=$Value; Unfloored=$Unfloored }
}

$MsO1 = Get-OperatingValueAtRate -Case $O1 -Rate $MorningstarWacc
$MsO2 = Get-OperatingValueAtRate -Case $O2 -Rate $MorningstarWacc
$MsO3 = Get-OperatingValueAtRate -Case $O3 -Rate $MorningstarWacc
$MsO4 = Get-ExitValueAtRate -Rate $MorningstarWacc
$MsWeighted = $RevisedProbabilities.O1*$MsO1.Value + $RevisedProbabilities.O2*$MsO2.Value + $RevisedProbabilities.O3*$MsO3.Value + $RevisedProbabilities.O4*$MsO4.Value
$MsRateEffect = $MsWeighted - $RevisedWeighted

# Funding through period 2 aligned to Morningstar's 2026-2028 horizon.
$O2FundingThroughP2 = -$O2.Rows[0].OwnerCash - $O2.Rows[1].OwnerCash

Write-Output "KNOWN_TEST=$KnownTest"
Write-Output "CONSENSUS_REBASE P1 Revenue=$ConsensusP1Revenue NetIncome=$ConsensusP1NetIncome EPS=$ConsensusP1Eps Q4Revenue=$ConsensusQ4Revenue Q4NI=$ConsensusQ4NetIncome"
Write-Output "CONSENSUS_REBASE P2 Revenue=$ConsensusP2Revenue NetIncome=$ConsensusP2NetIncome EPS=$ConsensusP2Eps"
Write-Output "MODEL_WEIGHTED P1 Revenue=$($WeightedP1.Revenue) NetIncome=$($WeightedP1.NetIncome) EPS=$($WeightedP1.Eps)"
Write-Output "MODEL_WEIGHTED P2 Revenue=$($WeightedP2.Revenue) NetIncome=$($WeightedP2.NetIncome) EPS=$($WeightedP2.Eps)"
Write-Output "MODEL_O2 P1 Revenue=$($O2.Rows[0].Revenue) NetIncome=$($O2.Rows[0].NetIncome) EPS=$($O2.Rows[0].NetIncome/$Shares)"
Write-Output "MODEL_O2 P2 Revenue=$($O2.Rows[1].Revenue) NetIncome=$($O2.Rows[1].NetIncome) EPS=$($O2.Rows[1].NetIncome/$Shares)"
Write-Output "GAP P1 Gap=$($GapP1.Gap) Basis=$($GapP1.Basis) Scale=$($GapP1.Scale) Margin=$($GapP1.Margin) Check=$($GapP1.Check) OutcomeMargin=$($GapP1.OutcomeNetMargin)"
Write-Output "GAP P2 Gap=$($GapP2.Gap) Basis=$($GapP2.Basis) Scale=$($GapP2.Scale) Margin=$($GapP2.Margin) Check=$($GapP2.Check) OutcomeMargin=$($GapP2.OutcomeNetMargin)"
Write-Output "RND_SENSITIVITY RunRate=$Q3AnnualizedRAndD O1Expense=$($RndO1.ExpenseChange) O1Effect=$($RndO1.Effect) O2Expense=$($RndO2.ExpenseChange) O2Effect=$($RndO2.Effect) O3Expense=$($RndO3.ExpenseChange) O3Effect=$($RndO3.Effect) O4Expense=$($RndO4.ExpenseChange) O4Effect=$($RndO4.Effect) WeightedEffect=$RndWeightedEffect"
Write-Output "MORNINGSTAR_RATE Rate=$MorningstarWacc O1=$($MsO1.Value) O1Effect=$($MsO1.Value-$O1.CorrectedValue) O2=$($MsO2.Value) O2Effect=$($MsO2.Value-$O2.CorrectedValue) O3=$($MsO3.Value) O3Unfloored=$($MsO3.Unfloored) O4=$($MsO4.Value) O4Unfloored=$($MsO4.Unfloored) Weighted=$MsWeighted WeightedEffect=$MsRateEffect"
Write-Output "MORNINGSTAR_FUNDING O2ThroughP2=$O2FundingThroughP2 FullO2=$($O2.Funding)"
Write-Output "NO_MOAT_DIAGNOSTIC O1=$($O1.HurdleReturnValue) O1Effect=$($O1.HurdleReturnEffect) O2=$($O2.HurdleReturnValue) O2Effect=$($O2.HurdleReturnEffect) WeightedEffect=$RevisedHurdleReturnWeightedEffect"
Write-Output "FINAL ProbabilitySum=$RevisedProbabilitySum Weighted=$RevisedWeighted"
