$ErrorActionPreference = 'Stop'

# USD billions except shares (billions), ratios, and per-share figures.
# MarketScreener annual income statement and quarterly income statement, 2026-11-30.
$annualEstimate = @{
    Sales = [decimal[]]@(13.118, 27.138, 45.049)
    Income = [decimal[]]@(-2.612, -2.061, -0.5588)
    EBT = [decimal[]]@(-2.329, -2.429, -1.129)
    PublishedEPS = [decimal[]]@(-4.739, -3.599, -1.198)
}
$quarterEstimate = @{
    Sales = [decimal[]]@(4.851, 8.422, 9.496, 10.520, 11.831)
    Income = [decimal[]]@(-0.5379, -0.3093, -0.2269, -0.1137, 0.07887)
    EBT = [decimal[]]@(-0.4576, -0.2872, -0.2839, -0.179, -0.02594)
}
$outside = @{
    SondeRate = [decimal]0.11; SondeGrowth = [decimal]0.03; SondeReturn = [decimal]0.12
    SondeShares = [decimal]0.5821; SondeHorizon = 14
    VertexRate = [decimal]0.05; VertexShares = [decimal]0.5515
    TonEarlyRate = [decimal]0.16; TonShares = [decimal]0.575
    KiwoomRate = [decimal]0.15; KiwoomMultiple = [decimal]15
    ChargedRate = [decimal]0.13; ChargedGrowth = [decimal]0.025; ChargedReturn = [decimal]0.20
    ChargedShares = [decimal]0.559; ChargedDcfHorizon = 9
    ChargedMultiple = [decimal]12; ChargedEquityRate = [decimal]0.15
    ExitHorizon = 4; MultipleWeight = [decimal]0.25; DcfWeight = [decimal]0.50
}

# The prior stage runs its own checks and exposes the audited input drivers.
. (Join-Path $PSScriptRoot '04-refute-dcf.ps1') | Out-Null
$knownFactor = [decimal]1
foreach ($period in 1, 2) { $knownFactor *= (1 + [decimal]0.10) }
Assert-Near (121 / $knownFactor) 100 'Known decimal discount calculation'
Assert-Near ((12 + ([decimal]6 - 3) / 3)) 13 'Known December rebasing calculation'

$auditCases = [ordered]@{}
foreach ($caseId in 'W1','W2','W3','W4') {
    $auditCases[$caseId] = Rebuild-Outcome $caseId $r 'Base' $finalFlags
}
$auditWorkout = Rebuild-Workout | Select-Object -Last 1

function Get-DecemberEstimates([string]$Metric) {
    $annual = $annualEstimate[$Metric]
    $quarter = $quarterEstimate[$Metric]
    $lastQuarter = $annual[2] - $quarter[2] - $quarter[3] - $quarter[4]
    return [decimal[]]@(($quarter[0] / 3), ($quarter[1] / 3), ($lastQuarter / 3))
}

'Consensus, USD billions except EPS. Gap = consensus minus W2.'
$consensusDecember = @{}
foreach ($metric in 'Sales','Income','EBT') {
    $consensusDecember[$metric] = Get-DecemberEstimates $metric
    Print-Row (@('December estimates', $metric) + $consensusDecember[$metric])
}
foreach ($index in 0..2) {
    Print-Row @('Fiscal year and implied denominator if panels used the same earnings basis', (2026+$index),
        ($annualEstimate.Income[$index] / $annualEstimate.PublishedEPS[$index]))
}
for ($period = 1; $period -le 2; $period++) {
    $index = $period - 1
    $consensusPeriod = @{}
    foreach ($metric in 'Sales','Income','EBT') {
        $consensusPeriod[$metric] = $annualEstimate[$metric][$period] +
            $consensusDecember[$metric][$index] - $consensusDecember[$metric][$period]
    }
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($caseId in $auditCases.Keys) {
        $row = $auditCases[$caseId].Rows[$index]
        $weightedSales += $prob[$caseId] * $row.Sales
        $weightedIncome += $prob[$caseId] * $row.Income
    }
    $likely = $auditCases.W2.Rows[$index]
    $gap = $consensusPeriod.Income - $likely.Income
    $netMargin = $likely.Income / $likely.Sales
    $scale = ($consensusPeriod.Sales - $likely.Sales) * $netMargin
    $remainder = $gap - $scale
    $netBelowPretaxDifference = $consensusPeriod.Income - $consensusPeriod.EBT + $likely.Tax
    Assert-Near ($scale + $remainder) $gap 'Consensus gap identity'
    Print-Row @($period, 'Consensus fiscal aggregate rebased', $consensusPeriod.Sales, $consensusPeriod.Income, ($consensusPeriod.Income / $shareCount))
    Print-Row @($period, 'Model probability-weighted contribution', $weightedSales, $weightedIncome, ($weightedIncome / $shareCount))
    Print-Row @($period, 'Model conditional on going concern', ($weightedSales / (1-$prob.W5)), ($weightedIncome / (1-$prob.W5)), ($weightedIncome / ((1-$prob.W5)*$shareCount)))
    Print-Row @($period, 'Model W2', $likely.Sales, $likely.Income, ($likely.Income / $shareCount))
    Print-Row @($period, 'Gap, scale, basis and margin combined, W2 net margin', $gap, $scale, $remainder, $netMargin)
    Print-Row @($period, 'Consensus EBT, net minus EBT, W2 cash tax, W2 advance accretion, W2 EBIT, W2 interest', $consensusPeriod.EBT, ($consensusPeriod.Income-$consensusPeriod.EBT), $likely.Tax, $likely.Accretion, $likely.EBIT, $likely.Interest)
    Print-Row @($period, 'Located below pretax and remaining above-pretax/basis difference', $netBelowPretaxDifference, ($remainder-$netBelowPretaxDifference))
    if ($period -eq 2) {
        $annualFlatSales = $annualEstimate.Sales[2] * ([decimal]11 / 12) + $consensusDecember.Sales[1]
        $annualFlatIncome = $annualEstimate.Income[2] * ([decimal]11 / 12) + $consensusDecember.Income[1]
        Print-Row @($period, 'Alternative using December = annual / 12', $annualFlatSales, $annualFlatIncome, ($annualFlatIncome / $shareCount))
    }
}

function Get-DecimalRoot([decimal]$Value) {
    $root = [decimal]1
    foreach ($iteration in 1..8) { $root = ($root + $Value / $root) / 2 }
    return $root
}
Assert-Near (Get-DecimalRoot ([decimal]1.21)) ([decimal]1.10) 'Known midyear multiplier'

function Get-UnleveredCash([object[]]$CashRows, [decimal]$AccretionMultiple) {
    $availableLosses = [decimal]$inputs.NOL
    $availableCredits = [decimal]$inputs.Credits
    foreach ($cashRow in $CashRows) {
        $taxableIncome = $cashRow.EBIT
        $lossUsed = Min-D $availableLosses ([decimal]0.80 * (Max-D 0 $taxableIncome))
        $availableLosses += [decimal]$inputs.LegacyNOLUsability * (Max-D 0 (-$taxableIncome)) - $lossUsed
        $federalTax = [decimal]$inputs.FedTax * (Max-D 0 ($taxableIncome - $lossUsed))
        $creditUsed = Min-D $availableCredits $federalTax
        $availableCredits -= $creditUsed
        $unleveredTax = Max-D ($cashRow.Sales * [decimal]$inputs.CashFloor) (
            $federalTax - $creditUsed + [decimal]$inputs.StateTax * (Max-D 0 $taxableIncome))
        $cashRow.EBIT - $unleveredTax - $AccretionMultiple * $cashRow.Accretion - $cashRow.NetInvestment
    }
}

# Each call passes the previous bridge conventions plus exactly the next change.
# The changes are diagnostic and the original scenario weights and input drivers are read-only.
function Get-BridgeValue {
    param(
        [ValidateSet('Equity','Firm')][string]$Basis = 'Equity',
        [decimal]$Rate = $r, [decimal]$TerminalRate = $Rate,
        [Nullable[decimal]]$Growth = $null, [decimal]$Return = $r,
        [decimal]$Shares = $shareCount, [int]$Horizon = 10,
        [decimal]$ExtraAssets = 0, [switch]$Midyear, [Nullable[decimal]]$EarlyRate = $null,
        [switch]$OmitAdvanceAccretion,
        [ValidateSet('Perpetuity','EbitMultiple','IncomeMultiple')][string]$Exit = 'Perpetuity',
        [decimal]$Multiple = 0, [switch]$OmitInterim
    )
    $accretionMultiple = [decimal]1
    if ($OmitAdvanceAccretion) { $accretionMultiple = [decimal]0 }
    $value = $prob.W5 * $auditWorkout.Floored
    foreach ($caseId in $auditCases.Keys) {
        $pathResult = $auditCases[$caseId]
        $caseDrivers = $drivers[$caseId]
        $forecastRows = $pathResult.Rows
        $annualCash = $forecastRows.Owner
        $netAssets = $excessAssets + $ExtraAssets
        if ($Basis -eq 'Firm') {
            $annualCash = @(Get-UnleveredCash $forecastRows $accretionMultiple)
            $netAssets -= $opening.Debt
        }
        $cashPV = [decimal]0
        $df = [decimal]1
        foreach ($period in 1..(Min-D $Horizon 10)) {
            $currentRate = $Rate
            if ($null -ne $EarlyRate -and $period -le 4) { $currentRate = [decimal]$EarlyRate }
            $df *= 1 + $currentRate
            if (!$OmitInterim) {
                $cashAtPeriod = $annualCash[$period-1]
                if ($Midyear) { $cashAtPeriod *= Get-DecimalRoot (1 + $currentRate) }
                $cashPV += $cashAtPeriod / $df
            }
        }
        $anchor = $forecastRows[(Min-D $Horizon 10)-1]
        if ($Exit -eq 'EbitMultiple') {
            $terminal = $anchor.EBIT * $Multiple
        } elseif ($Exit -eq 'IncomeMultiple') {
            $terminal = $anchor.Income * $Multiple
        } else {
            $terminalGrowth = [decimal]$caseDrivers.G
            if ($null -ne $Growth) { $terminalGrowth = [decimal]$Growth }
            $forwardEbit = $anchor.EBIT * (1 + $terminalGrowth)
            $forwardSales = $anchor.Sales * (1 + $terminalGrowth)
            $forwardNopat = $forwardEbit * (1 - $taxRate)
            $forwardAccretion = $accretionMultiple * $observedAdvanceAccretion * $anchor.Deposits * (1 + $terminalGrowth / 2)
            $forwardInvestment = $terminalGrowth / $Return * $forwardNopat
            if ($Basis -eq 'Firm') {
                $forwardTax = Max-D ($forwardSales * [decimal]$inputs.CashFloor) ($taxRate * (Max-D 0 $forwardEbit))
                $forwardCash = $forwardEbit - $forwardTax - $forwardAccretion - $forwardInvestment
            } else {
                $forwardInterest = $anchor.Debt * [decimal]$caseDrivers.Rate[(Min-D $Horizon 10)-1]
                $forwardTax = Max-D ($forwardSales * [decimal]$inputs.CashFloor) ($taxRate * (Max-D 0 ($forwardEbit - $forwardInterest)))
                $forwardCash = $forwardEbit - $forwardTax - $forwardAccretion - $forwardInterest - $forwardInvestment + $L * $forwardInvestment
            }
            # When extending the horizon, expose the original steady cash path one year at a time.
            for ($period = 11; $period -le $Horizon; $period++) {
                $df *= 1 + $Rate
                $cashPV += $forwardCash / $df
                $forwardCash *= 1 + $terminalGrowth
            }
            $terminal = $forwardCash / ($TerminalRate - $terminalGrowth)
        }
        $equityPerShare = ($cashPV + $terminal / $df + $netAssets) / $Shares
        $value += $prob[$caseId] * (Max-D 0 $equityPerShare)
    }
    return $value
}

function Write-Bridge([string]$Label, [decimal]$Previous, [decimal]$Next) {
    Print-Row @($Label, ($Next - $Previous), $Next)
}

$bridgeBase = Get-BridgeValue
Assert-Near $bridgeBase $weighted.Final 'Bridge reproduces Refute value'
$firmBase = Get-BridgeValue -Basis Firm
Write-Bridge 'Morningstar or first enterprise step: FCFF and date-matched debt' $bridgeBase $firmBase

$next = Get-BridgeValue -Basis Firm -Rate $outside.SondeRate
Write-Bridge 'Sonde: 11% WACC' $firmBase $next
$previous = $next
$next = Get-BridgeValue -Basis Firm -Rate $outside.SondeRate -Growth $outside.SondeGrowth
Write-Bridge 'Sonde: 3% perpetual growth' $previous $next
$previous = $next
$next = Get-BridgeValue -Basis Firm -Rate $outside.SondeRate -Growth $outside.SondeGrowth -Return $outside.SondeReturn
Write-Bridge 'Sonde: 12% incremental terminal return' $previous $next
$previous = $next
$next = Get-BridgeValue -Basis Firm -Rate $outside.SondeRate -Growth $outside.SondeGrowth -Return $outside.SondeReturn -Horizon $outside.SondeHorizon
Assert-Near $next $previous 'Horizon extension of identical perpetuity'
Write-Bridge 'Sonde: through 2040, existing steady-state cash only' $previous $next
$previous = $next
$next = Get-BridgeValue -Basis Firm -Rate $outside.SondeRate -Growth $outside.SondeGrowth -Return $outside.SondeReturn -Horizon $outside.SondeHorizon -Shares $outside.SondeShares
Write-Bridge 'Sonde: 582.1m vested denominator' $previous $next
$previous = $next
$next = Get-BridgeValue -Basis Firm -Rate $outside.SondeRate -Growth $outside.SondeGrowth -Return $outside.SondeReturn -Horizon $outside.SondeHorizon -Shares $outside.SondeShares -ExtraAssets $inputs.Restricted
Write-Bridge 'Sonde: add filed restricted cash' $previous $next
$previous = $next
$next = Get-BridgeValue -Basis Firm -Rate $outside.SondeRate -Growth $outside.SondeGrowth -Return $outside.SondeReturn -Horizon $outside.SondeHorizon -Shares $outside.SondeShares -ExtraAssets $inputs.Restricted -OmitAdvanceAccretion
Write-Bridge 'Sonde: omit standalone advance accretion at existing sales and advances' $previous $next

$next = Get-BridgeValue -Basis Firm -Rate $outside.VertexRate
Write-Bridge 'VertexUno: 5% enterprise discount rate' $firmBase $next
$previous = $next
$next = Get-BridgeValue -Basis Firm -Rate $outside.VertexRate -Growth 0
Write-Bridge 'VertexUno: zero perpetual growth and resulting investment' $previous $next
$previous = $next
$next = Get-BridgeValue -Basis Firm -Rate $outside.VertexRate -Growth 0 -Shares $outside.VertexShares
Write-Bridge 'VertexUno: 551.5m basic denominator' $previous $next

$next = Get-BridgeValue -Midyear
Write-Bridge 'TON618: midyear annual owner cash' $bridgeBase $next
$previous = $next
$next = Get-BridgeValue -Midyear -EarlyRate $outside.TonEarlyRate
Write-Bridge 'TON618: 16% explicit rate in first four periods, retain later rates' $previous $next
$previous = $next
$next = Get-BridgeValue -Midyear -EarlyRate $outside.TonEarlyRate -Shares $outside.TonShares
Write-Bridge 'TON618: 575m starting denominator only' $previous $next

$equityP4 = Get-BridgeValue -Horizon $outside.ExitHorizon
Write-Bridge 'Kiwoom / Charged Alpha equity: end explicit forecast at P4' $bridgeBase $equityP4
$next = Get-BridgeValue -Exit IncomeMultiple -Multiple $outside.KiwoomMultiple -Horizon $outside.ExitHorizon
Write-Bridge 'Kiwoom: use 15x P4 earnings for exit' $equityP4 $next
$previous = $next
$next = Get-BridgeValue -Exit IncomeMultiple -Multiple $outside.KiwoomMultiple -Horizon $outside.ExitHorizon -OmitInterim
Write-Bridge 'Kiwoom: discount only 2030 earnings exit' $previous $next
$previous = $next
$next = Get-BridgeValue -Exit IncomeMultiple -Multiple $outside.KiwoomMultiple -Horizon $outside.ExitHorizon -Rate $outside.KiwoomRate -OmitInterim
Write-Bridge 'Kiwoom: 15% explicit discount rate' $previous $next
$previous = $next
$next = Get-BridgeValue -Exit IncomeMultiple -Multiple $outside.KiwoomMultiple -Horizon $outside.ExitHorizon -Rate $outside.KiwoomRate -OmitInterim -ExtraAssets (-$excessAssets)
Write-Bridge 'Kiwoom: omit separate excess-asset add-on for earnings exit' $previous $next

$chargedCommon = @{ Basis = 'Firm'; Rate = $outside.ChargedRate }
$next = Get-BridgeValue @chargedCommon
Write-Bridge 'Charged Alpha enterprise routes: 13% required return' $firmBase $next
$chargedFirmRateValue = $next
$chargedDcf = $chargedCommon.Clone()
$previous = $next
$chargedDcf.Growth = $outside.ChargedGrowth
$next = Get-BridgeValue @chargedDcf
Write-Bridge 'Charged Alpha DCF: 2.5% perpetual growth' $previous $next
$previous = $next
$chargedDcf.Return = $outside.ChargedReturn
$next = Get-BridgeValue @chargedDcf
Write-Bridge 'Charged Alpha DCF: 20% incremental terminal return' $previous $next
$previous = $next
$chargedDcf.Horizon = $outside.ChargedDcfHorizon
$next = Get-BridgeValue @chargedDcf
Write-Bridge 'Charged Alpha DCF: P9 maturity anchor' $previous $next
$previous = $next
$chargedDcf.Shares = $outside.ChargedShares
$chargedDcfValue = Get-BridgeValue @chargedDcf
Write-Bridge 'Charged Alpha DCF: 559m denominator' $previous $chargedDcfValue

$chargedEbit = $chargedCommon.Clone()
$chargedEbit.Horizon = $outside.ExitHorizon
$next = Get-BridgeValue @chargedEbit
Write-Bridge 'Charged Alpha enterprise multiple: end explicit forecast at P4' $chargedFirmRateValue $next
$previous = $next
$chargedEbit.Exit = 'EbitMultiple'
$chargedEbit.Multiple = $outside.ChargedMultiple
$next = Get-BridgeValue @chargedEbit
Write-Bridge 'Charged Alpha enterprise multiple: P4 EBIT at 12x' $previous $next
$previous = $next
$chargedEbit.Shares = $outside.ChargedShares
$chargedEbitValue = Get-BridgeValue @chargedEbit
Write-Bridge 'Charged Alpha enterprise multiple: 559m denominator' $previous $chargedEbitValue

$chargedEquity = @{ Exit = 'IncomeMultiple'; Horizon = $outside.ExitHorizon; Multiple = $outside.ChargedMultiple }
$next = Get-BridgeValue @chargedEquity
Write-Bridge 'Charged Alpha equity multiple: P4 earnings at 12x' $equityP4 $next
$previous = $next
$chargedEquity.OmitInterim = $true
$next = Get-BridgeValue @chargedEquity
Write-Bridge 'Charged Alpha equity multiple: discount only exit' $previous $next
$previous = $next
$chargedEquity.Rate = $outside.ChargedEquityRate
$next = Get-BridgeValue @chargedEquity
Write-Bridge 'Charged Alpha equity multiple: 15% required return' $previous $next
$previous = $next
$chargedEquity.ExtraAssets = -$excessAssets
$next = Get-BridgeValue @chargedEquity
Write-Bridge 'Charged Alpha equity multiple: omit separate excess-asset add-on' $previous $next
$previous = $next
$chargedEquity.Shares = $outside.ChargedShares
$chargedEquityValue = Get-BridgeValue @chargedEquity
Write-Bridge 'Charged Alpha equity multiple: 559m denominator' $previous $chargedEquityValue
$chargedComposite = $outside.DcfWeight * $chargedDcfValue + $outside.MultipleWeight * ($chargedEbitValue + $chargedEquityValue)
Write-Bridge 'Charged Alpha composite: 50% DCF, 25% per multiple' $bridgeBase $chargedComposite

Print-Row @('Unchanged final probability-weighted base', $bridgeBase)
