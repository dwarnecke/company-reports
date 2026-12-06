[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Final review calculation. Values are USD millions except per-share amounts.
# Import only the raw driver arrays and sourced constants from the refute-stage
# working; all schedules and valuations below are rebuilt independently.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function ReviewDecimal([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function ReviewDiscount([decimal]$Rate, [int]$Periods) {
    [decimal]$Factor = 1
    for ($n = 1; $n -le $Periods; $n++) { $Factor *= (1 + $Rate) }
    return $Factor
}

function ReviewMax([decimal]$A, [decimal]$B) {
    if ($A -gt $B) { return $A }
    return $B
}

function ReviewMin([decimal]$A, [decimal]$B) {
    if ($A -lt $B) { return $A }
    return $B
}

# Re-derive the two refute-stage corrections from their reported inputs.
[decimal]$ReviewOpeningInvestedCapital = (ReviewDecimal '600') + ((ReviewDecimal '2568')-(ReviewDecimal '2364')) + (ReviewDecimal '-42') + (ReviewDecimal '170')
[decimal]$ReviewL = (ReviewDecimal '698') / $ReviewOpeningInvestedCapital
[decimal]$ReviewCashYield = ((ReviewDecimal '7')*(ReviewDecimal '4')) / (((ReviewDecimal '962')+(ReviewDecimal '1008'))/(ReviewDecimal '2'))
[decimal]$ReviewOperatingInterest = $ReviewCashYield * ((ReviewDecimal '600')+(ReviewDecimal '98'))

$ReviewP4Start = [datetime]'2029-11-13'
$ReviewP4End = [datetime]'2030-11-12'
[decimal]$ReviewP4Days = ($ReviewP4End-$ReviewP4Start).Days + 1
[decimal]$ReviewDaysToA = ([datetime]'2030-05-15'-$ReviewP4Start).Days + 1
[decimal]$ReviewDaysToB = ([datetime]'2030-08-15'-$ReviewP4Start).Days + 1

function ReviewScenario {
    param(
        [Parameter(Mandatory)]$Scenario,
        [bool]$IncludeOperatingInterest = $true,
        [bool]$CorrectMaturityTiming = $true
    )

    [decimal]$PriorWarehouse = ReviewDecimal '2364'
    [decimal]$PriorNetInventory = (ReviewDecimal '2568')-(ReviewDecimal '2364')
    [decimal]$PriorOtherNwc = ReviewDecimal '-42'
    [decimal]$ProductiveAssets = ReviewDecimal '170'
    [decimal]$TotalDebt = ReviewDecimal '698'
    [decimal]$LegacyA = ReviewDecimal '59'
    [decimal]$LegacyB = ReviewDecimal '639'
    [decimal]$NewDebt = 0
    [decimal]$Nol = ReviewDecimal '3000'
    $Rows = @()

    for ($Index = 0; $Index -lt 10; $Index++) {
        [decimal]$HomeRevenue = $Scenario.HomeUnits[$Index] * $Scenario.HomePrice[$Index]
        [decimal]$ServiceRevenue = $Scenario.ServiceUnits[$Index] * $Scenario.ServicePrice[$Index]
        [decimal]$Revenue = $HomeRevenue + $ServiceRevenue
        [decimal]$ClosingWarehouse = $Scenario.Inventory[$Index] * $Scenario.WarehouseShare[$Index]
        [decimal]$PropertyInterest = (($PriorWarehouse+$ClosingWarehouse)/(ReviewDecimal '2')) * $Scenario.WarehouseRate[$Index]
        [decimal]$Contribution = ($HomeRevenue*$Scenario.HomeCm[$Index]) + ($ServiceRevenue*$Scenario.ServiceCm[$Index])
        [decimal]$CashCosts = ($HomeRevenue*$Scenario.HomeExtra[$Index]) + ($ServiceRevenue*$Scenario.ServiceExtra[$Index]) + $Scenario.Fixed[$Index]
        [decimal]$Sbc = $Scenario.ExistingSbc[$Index] + ($Revenue*$Scenario.SbcPct[$Index])
        [decimal]$Ebit = $Contribution-$PropertyInterest-$CashCosts-$Sbc-$Scenario.DA[$Index]

        [decimal]$CorporateInterest = 0
        if (-not $CorrectMaturityTiming) {
            [decimal]$LegacyBlendedRate = (((ReviewDecimal '59')*(ReviewDecimal '0.0948'))+((ReviewDecimal '639')*(ReviewDecimal '0.0045')))/(ReviewDecimal '698')
            [decimal]$CorporateRate = if ($Index -le 3) { $LegacyBlendedRate } else { $Scenario.RefinanceRate }
            $CorporateInterest = $TotalDebt*$CorporateRate
        } elseif ($Index -le 2) {
            $CorporateInterest = ($LegacyA*(ReviewDecimal '0.0948')) + ($LegacyB*(ReviewDecimal '0.0045')) + ($NewDebt*$Scenario.RefinanceRate)
        } elseif ($Index -eq 3) {
            [decimal]$BlendedA = (($ReviewDaysToA/$ReviewP4Days)*(ReviewDecimal '0.0948')) + ((($ReviewP4Days-$ReviewDaysToA)/$ReviewP4Days)*$Scenario.RefinanceRate)
            [decimal]$BlendedB = (($ReviewDaysToB/$ReviewP4Days)*(ReviewDecimal '0.0045')) + ((($ReviewP4Days-$ReviewDaysToB)/$ReviewP4Days)*$Scenario.RefinanceRate)
            $CorporateInterest = ($LegacyA*$BlendedA)+($LegacyB*$BlendedB)+($NewDebt*$Scenario.RefinanceRate)
        } else {
            $CorporateInterest = $TotalDebt*$Scenario.RefinanceRate
        }

        [decimal]$OtherIncome = if ($IncludeOperatingInterest) { $ReviewOperatingInterest } else { 0 }
        [decimal]$Ebt = $Ebit-$CorporateInterest+$OtherIncome
        [decimal]$Tax = 0
        if ($Ebt -gt 0) {
            if ($Nol -gt 0) {
                $Tax = $Ebt*(ReviewDecimal '0.042')
                $Nol -= ReviewMin $Nol ($Ebt*(ReviewDecimal '0.80'))
            } else {
                $Tax = $Ebt*(ReviewDecimal '0.25')
            }
        }
        [decimal]$NetIncome = $Ebt-$Tax
        [decimal]$NetInventory = $Scenario.Inventory[$Index]-$ClosingWarehouse
        [decimal]$OtherNwc = -($Revenue*(ReviewDecimal '0.01'))
        [decimal]$WorkingCapitalInvestment = ($NetInventory+$OtherNwc)-($PriorNetInventory+$PriorOtherNwc)
        [decimal]$NetInvestment = $Scenario.Capex[$Index]-$Scenario.DA[$Index]+$WorkingCapitalInvestment
        [decimal]$NetBorrowing = $ReviewL*$NetInvestment
        [decimal]$OwnerCash = $NetIncome+$Scenario.DA[$Index]-$Scenario.Capex[$Index]-$WorkingCapitalInvestment+$NetBorrowing

        [decimal]$DebtBefore = $TotalDebt
        $TotalDebt += $NetBorrowing
        if ($NetBorrowing -ge 0) {
            $NewDebt += $NetBorrowing
        } elseif ($DebtBefore -ne 0) {
            [decimal]$RepaymentFactor = $TotalDebt/$DebtBefore
            $LegacyA *= $RepaymentFactor
            $LegacyB *= $RepaymentFactor
            $NewDebt *= $RepaymentFactor
        }

        $ProductiveAssets = ReviewMax 0 ($ProductiveAssets+$Scenario.Capex[$Index]-$Scenario.DA[$Index])
        [decimal]$InvestedCapital = (ReviewDecimal '600')+$NetInventory+$OtherNwc+$ProductiveAssets
        [decimal]$PresentValue = $OwnerCash/(ReviewDiscount (ReviewDecimal '0.0951') ($Index+1))

        $Rows += [pscustomobject]@{
            Period=$Index+1
            EndDate=([datetime]'2026-11-12').AddYears($Index+1).ToString('yyyy-MM-dd')
            Revenue=$Revenue; NetIncome=$NetIncome; DA=$Scenario.DA[$Index]; Capex=$Scenario.Capex[$Index]
            WCInvestment=$WorkingCapitalInvestment; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash
            CorporateDebt=$TotalDebt; InvestedCapital=$InvestedCapital; PVOwnerCash=$PresentValue
            EBIT=$Ebit; NOL=$Nol
        }
        $PriorWarehouse = $ClosingWarehouse
        $PriorNetInventory = $NetInventory
        $PriorOtherNwc = $OtherNwc
    }

    $Final = $Rows[-1]
    [decimal]$TerminalRevenue = $Final.Revenue*(ReviewDecimal '1.02')
    [decimal]$TerminalEbit = $TerminalRevenue*($Final.EBIT/$Final.Revenue)
    [decimal]$TerminalInvestment = $Final.InvestedCapital*(ReviewDecimal '0.02')
    [decimal]$TerminalDa = $Final.DA*(ReviewDecimal '1.02')
    [decimal]$TerminalCapex = $TerminalDa+($TerminalInvestment*(ReviewDecimal '0.60'))
    [decimal]$TerminalWc = $TerminalInvestment*(ReviewDecimal '0.40')
    [decimal]$TerminalBorrowing = $ReviewL*$TerminalInvestment
    [decimal]$TerminalOtherIncome = if ($IncludeOperatingInterest) { $ReviewOperatingInterest*(ReviewDecimal '1.02') } else { 0 }
    [decimal]$TerminalEbt = $TerminalEbit-($Final.CorporateDebt*$Scenario.RefinanceRate)+$TerminalOtherIncome
    [decimal]$TerminalTax = 0
    if ($TerminalEbt -gt 0) {
        $TerminalTax = if ($Final.NOL -gt 0) { $TerminalEbt*(ReviewDecimal '0.042') } else { $TerminalEbt*(ReviewDecimal '0.25') }
    }
    [decimal]$TerminalNetIncome = $TerminalEbt-$TerminalTax
    [decimal]$TerminalOwnerCash = $TerminalNetIncome+$TerminalDa-$TerminalCapex-$TerminalWc+$TerminalBorrowing
    [decimal]$PvExplicit = ($Rows | ForEach-Object { $_.PVOwnerCash } | Measure-Object -Sum).Sum
    [decimal]$TerminalValue = $TerminalOwnerCash/((ReviewDecimal '0.0951')-(ReviewDecimal '0.02'))
    [decimal]$PvTerminal = $TerminalValue/(ReviewDiscount (ReviewDecimal '0.0951') 10)
    [decimal]$UnflooredEquity = $PvExplicit+$PvTerminal+(ReviewDecimal '358')
    [decimal]$FlooredEquity = ReviewMax 0 $UnflooredEquity

    return [pscustomobject]@{
        ID=$Scenario.ID; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$Rows
        TerminalRevenue=$TerminalRevenue; TerminalNetIncome=$TerminalNetIncome
        TerminalInvestment=$TerminalInvestment; TerminalOwnerCash=$TerminalOwnerCash
        TerminalValue=$TerminalValue; PvExplicit=$PvExplicit; PvTerminal=$PvTerminal
        UnflooredEquity=$UnflooredEquity; FlooredEquity=$FlooredEquity
        UnflooredPerShare=$UnflooredEquity/(ReviewDecimal '961.834753')
        PerShare=$FlooredEquity/(ReviewDecimal '961.834753')
    }
}

$Expected = @{
    O1=[pscustomobject]@{ Value=(ReviewDecimal '0.482438194'); Unfloored=(ReviewDecimal '0.482438194') }
    O2=[pscustomobject]@{ Value=(ReviewDecimal '0.277034564'); Unfloored=(ReviewDecimal '0.277034564') }
    O3=[pscustomobject]@{ Value=(ReviewDecimal '0'); Unfloored=(ReviewDecimal '-0.296679614') }
    O4=[pscustomobject]@{ Value=(ReviewDecimal '0'); Unfloored=(ReviewDecimal '-6.199612570') }
}

$ReviewResults = @()
$FindingChecks = @()
foreach ($Scenario in $Scenarios) {
    $BeforeR1 = ReviewScenario -Scenario $Scenario -IncludeOperatingInterest:$false -CorrectMaturityTiming:$false
    $AfterR1 = ReviewScenario -Scenario $Scenario -IncludeOperatingInterest:$true -CorrectMaturityTiming:$false
    $Review = ReviewScenario -Scenario $Scenario -IncludeOperatingInterest:$true -CorrectMaturityTiming:$true
    $ReviewResults += $Review
    $FindingChecks += [pscustomobject]@{
        ID=$Scenario.ID; Probability=$Scenario.Probability
        BeforeR1=$BeforeR1; AfterR1=$AfterR1; Corrected=$Review
        R1UnflooredEffect=$AfterR1.UnflooredPerShare-$BeforeR1.UnflooredPerShare
        R2UnflooredEffect=$Review.UnflooredPerShare-$AfterR1.UnflooredPerShare
        R1FlooredEffect=$AfterR1.PerShare-$BeforeR1.PerShare
        R2FlooredEffect=$Review.PerShare-$AfterR1.PerShare
    }
    [decimal]$ValueDelta = $Review.PerShare-$Expected[$Scenario.ID].Value
    [decimal]$UnflooredDelta = $Review.UnflooredPerShare-$Expected[$Scenario.ID].Unfloored
    "{0} earlier={1:N9} review={2:N9} delta={3:N12} earlier_unfloored={4:N9} review_unfloored={5:N9} unfloored_delta={6:N12}" -f `
        $Scenario.ID,$Expected[$Scenario.ID].Value,$Review.PerShare,$ValueDelta,$Expected[$Scenario.ID].Unfloored,$Review.UnflooredPerShare,$UnflooredDelta
    "{0} PV_explicit={1:N9} PV_terminal={2:N9} excess_assets=358.000000000 unfloored_equity={3:N9} terminal_owner_cash={4:N9} terminal_value={5:N9}" -f `
        $Scenario.ID,$Review.PvExplicit,$Review.PvTerminal,$Review.UnflooredEquity,$Review.TerminalOwnerCash,$Review.TerminalValue
}

[decimal]$R1WeightedEffect = 0
[decimal]$R2WeightedEffect = 0
foreach ($Check in $FindingChecks) {
    $R1WeightedEffect += $Check.Probability*$Check.R1FlooredEffect
    $R2WeightedEffect += $Check.Probability*$Check.R2FlooredEffect
    "Finding check {0}: R1_unfloored_effect={1:N12} R2_unfloored_effect={2:N12}" -f $Check.ID,$Check.R1UnflooredEffect,$Check.R2UnflooredEffect
}
"Finding check weighted: R1_effect=$R1WeightedEffect R2_effect=$R2WeightedEffect"

# O5 did not change, but recompute its value to validate the final weighted sum.
[decimal]$O5Recovery = (ReviewDecimal '22.25')/(ReviewDecimal '1.0951')
[decimal]$O5Value = $O5Recovery/(ReviewDecimal '961.834753')
[decimal]$ProbabilitySum = ($ReviewResults | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + (ReviewDecimal '0.08')
[decimal]$WeightedPrecise = (ReviewDecimal '0.08')*$O5Value
foreach ($Review in $ReviewResults) { $WeightedPrecise += $Review.Probability*$Review.PerShare }

# The deliverable table and JSON repeat fair values to the cent.
$FinalOutcomes = @(
    [pscustomobject][ordered]@{ name='Integrated platform'; probability=(ReviewDecimal '0.15'); fair_value=(ReviewDecimal '0.48') },
    [pscustomobject][ordered]@{ name='Profitable market-maker'; probability=(ReviewDecimal '0.20'); fair_value=(ReviewDecimal '0.28') },
    [pscustomobject][ordered]@{ name='Orderly pivot'; probability=(ReviewDecimal '0.22'); fair_value=(ReviewDecimal '0.00') },
    [pscustomobject][ordered]@{ name='Inventory treadmill'; probability=(ReviewDecimal '0.35'); fair_value=(ReviewDecimal '0.00') },
    [pscustomobject][ordered]@{ name='Restructured runoff'; probability=(ReviewDecimal '0.08'); fair_value=(ReviewDecimal '0.02') }
)
[decimal]$WeightedRoundedInputs = 0
foreach ($Outcome in $FinalOutcomes) { $WeightedRoundedInputs += $Outcome.probability*$Outcome.fair_value }

$Json = $FinalOutcomes | ConvertTo-Json -Compress
$Parsed = $Json | ConvertFrom-Json
if ($Parsed.Count -ne 5) { throw "JSON outcome count is $($Parsed.Count), expected 5" }
foreach ($Object in $Parsed) {
    $Names = @($Object.PSObject.Properties.Name)
    if ($Names.Count -ne 3 -or $Names[0] -ne 'name' -or $Names[1] -ne 'probability' -or $Names[2] -ne 'fair_value') {
        throw "JSON keys are invalid for $($Object.name): $($Names -join ',')"
    }
}
[decimal]$JsonProbabilitySum = ($Parsed | ForEach-Object { [decimal]$_.probability } | Measure-Object -Sum).Sum
[decimal]$JsonWeighted = 0
foreach ($Object in $Parsed) { $JsonWeighted += ([decimal]$Object.probability)*([decimal]$Object.fair_value) }

"Decimal test: 1.1 x 1.1 = $((ReviewDecimal '1.1')*(ReviewDecimal '1.1'))"
"Touched baseline: invested_capital=$ReviewOpeningInvestedCapital L=$ReviewL cash_yield=$ReviewCashYield operating_interest=$ReviewOperatingInterest"
"Timing: P4_days=$ReviewP4Days A_days=$ReviewDaysToA B_days=$ReviewDaysToB"
"O5 recovery_pv=$O5Recovery per_share=$O5Value"
"Final checks: probability_sum=$ProbabilitySum precise_weighted=$WeightedPrecise rounded_to_cent=$([decimal]::Round($WeightedPrecise,2,[MidpointRounding]::AwayFromZero)) rounded_input_weighted=$WeightedRoundedInputs rounded_input_to_cent=$([decimal]::Round($WeightedRoundedInputs,2,[MidpointRounding]::AwayFromZero))"
"JSON=$Json"
"JSON checks: count=$($Parsed.Count) probability_sum=$JsonProbabilitySum weighted=$JsonWeighted weighted_to_cent=$([decimal]::Round($JsonWeighted,2,[MidpointRounding]::AwayFromZero))"

if ([math]::Abs([double]($ProbabilitySum-(ReviewDecimal '1'))) -gt 0.000000001) { throw "Probability sum failed: $ProbabilitySum" }
if ([math]::Abs([double]($JsonProbabilitySum-(ReviewDecimal '1'))) -gt 0.000000001) { throw "JSON probability sum failed: $JsonProbabilitySum" }
if ([decimal]::Round($WeightedPrecise,2,[MidpointRounding]::AwayFromZero) -ne (ReviewDecimal '0.13')) { throw "Precise weighted value does not round to 0.13" }
if ([decimal]::Round($JsonWeighted,2,[MidpointRounding]::AwayFromZero) -ne (ReviewDecimal '0.13')) { throw "JSON weighted value does not round to 0.13" }
$ExpectedFindingEffects = @{
    O1=[pscustomobject]@{ R1=(ReviewDecimal '0.234413619'); R2=(ReviewDecimal '-0.012094600') }
    O2=[pscustomobject]@{ R1=(ReviewDecimal '0.234413619'); R2=(ReviewDecimal '-0.013382843') }
    O3=[pscustomobject]@{ R1=(ReviewDecimal '0.235603417'); R2=(ReviewDecimal '-0.009794950') }
    O4=[pscustomobject]@{ R1=(ReviewDecimal '0.242421972'); R2=(ReviewDecimal '-0.050338719') }
}
foreach ($Check in $FindingChecks) {
    if ([math]::Abs([double]($Check.R1UnflooredEffect-$ExpectedFindingEffects[$Check.ID].R1)) -gt 0.000000001) { throw "$($Check.ID) R1 effect mismatch" }
    if ([math]::Abs([double]($Check.R2UnflooredEffect-$ExpectedFindingEffects[$Check.ID].R2)) -gt 0.000000001) { throw "$($Check.ID) R2 effect mismatch" }
}
if ([math]::Abs([double]($R1WeightedEffect-(ReviewDecimal '0.082044767'))) -gt 0.000000001) { throw "R1 weighted effect mismatch" }
if ([math]::Abs([double]($R2WeightedEffect-(ReviewDecimal '-0.004490759'))) -gt 0.000000001) { throw "R2 weighted effect mismatch" }
foreach ($Review in $ReviewResults) {
    if ([math]::Abs([double]($Review.PerShare-$Expected[$Review.ID].Value)) -gt 0.000000001) { throw "$($Review.ID) value mismatch" }
    if ([math]::Abs([double]($Review.UnflooredPerShare-$Expected[$Review.ID].Unfloored)) -gt 0.000000001) { throw "$($Review.ID) unfloored mismatch" }
    foreach ($Row in $Review.Rows) {
        if ([math]::Abs([double]($Row.CorporateDebt-($ReviewL*$Row.InvestedCapital))) -gt 0.000001) { throw "$($Review.ID) period $($Row.Period) debt ratio failed" }
    }
}
"All review checks passed."

# Print the four schedules changed by the refute stage; O5 was unchanged.
foreach ($Review in $ReviewResults) {
    "SCHEDULE $($Review.ID) $($Review.Name)"
    foreach ($Row in $Review.Rows) {
        "{0},{1},{2:N6},{3:N6},{4:N6},{5:N6},{6:N6},{7:N6},{8:N6},{9:N6},{10:N6},{11:N6}" -f `
            $Row.Period,$Row.EndDate,$Row.Revenue,$Row.NetIncome,$Row.DA,$Row.Capex,$Row.WCInvestment,$Row.NetBorrowing,$Row.OwnerCash,$Row.CorporateDebt,$Row.InvestedCapital,$Row.PVOwnerCash
    }
    "TERMINAL,{0:N6},{1:N6},{2:N6},{3:N6},{4:N6},{5:N6},{6:N6}" -f `
        $Review.TerminalRevenue,$Review.TerminalNetIncome,$Review.TerminalInvestment,$Review.TerminalOwnerCash,$Review.TerminalValue,$Review.PvExplicit,$Review.PvTerminal
}
