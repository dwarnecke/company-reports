# Micron (MU) compare-stage consensus rebasing, gap decomposition and outside-method bridge.
# Monetary amounts are USD millions; shares are millions; per-share values are USD.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: valuation calendar and the run's fixed share basis.
$RefuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
[datetime]$ValuationDate = [datetime]'2026-11-24'
[datetime]$Period1End = [datetime]'2027-11-24'
[datetime]$Period2End = [datetime]'2028-11-24'
[datetime]$FY2027End = [datetime]'2027-09-02'
[datetime]$FY2028End = [datetime]'2028-08-31'
[datetime]$FY2029End = [datetime]'2029-08-30'
[decimal]$RunShares = [decimal]1150

# Current S&P Global consensus carried by StockAnalysis, updated 2026-11-24.
# EPS is explicitly non-GAAP adjusted.  Net income below is therefore an adjusted
# net-income proxy rebased to the run's 1,150 million shares, not provider net income.
[decimal]$ConsensusFY2027Revenue = [decimal]275310
[decimal]$ConsensusFY2028Revenue = [decimal]316400
[decimal]$ConsensusFY2027EPS = [decimal]176.18
[decimal]$ConsensusFY2028EPS = [decimal]204.99

# FY2029 is not exposed on the free S&P table.  FMP consensus carried by
# SweetValueLab (six analysts, page updated 2026-11-19) supplies the tail needed
# for 85/366 of model period 2.  Its estimate basis is not disclosed.
[decimal]$ConsensusFY2029Revenue = [decimal]344800
[decimal]$ConsensusFY2029EPS = [decimal]184.98

# Gap-basis proxies from Micron's FY2026 release / FQ1 FY2027 guidance.
[decimal]$OpeningCashAndMarketableInvestments = [decimal]73453
[decimal]$OpeningExcessAssets = [decimal]48706
[decimal]$TTMInterestIncome = [decimal]1084
[decimal]$FQ1NonGAAPToGAAPNetIncomeAdjustment = [decimal]362
[decimal]$MostLikelyP1TaxRate = [decimal]0.15
[decimal]$MostLikelyP2TaxRate = [decimal]0.16

# Morningstar report inputs, report dated 2026-10-01; valuation summary as of 2026-07-06.
[decimal]$MorningstarWACC = [decimal]0.096
[decimal]$MorningstarProjectedShares = [decimal]1129
[decimal]$MorningstarPVStage1 = [decimal]616905
[decimal]$MorningstarPVStage2 = [decimal]18878
[decimal]$MorningstarPVStage3 = [decimal]258828
[decimal]$MorningstarCash = [decimal]10307
[decimal]$MorningstarDebt = [decimal]14577
[decimal]$MorningstarStatedFairValue = [decimal]700

# SweetValueLab page updated for the 2026-11-23 close.
[decimal]$SweetValueLabWACC = [decimal]0.1280
[decimal]$SweetValueLabShares = [decimal]1150
[decimal]$SweetValueLabStatedFairValue = [decimal]1152.63

# Load the independently corrected model and its valuation function, suppressing its report.
$null = . $RefuteScript

function Get-WeightedOperatingPeriod {
    param([int]$PeriodIndex)
    [decimal]$Revenue = [decimal]0
    [decimal]$NetIncome = [decimal]0
    foreach ($Result in $Corrected) {
        [decimal]$Probability = [decimal](($Scenarios | Where-Object Id -eq $Result.Id).Probability)
        $Revenue += $Probability * [decimal]$Result.Rows[$PeriodIndex].Revenue
        $NetIncome += $Probability * [decimal]$Result.Rows[$PeriodIndex].NetIncome
    }
    [pscustomobject]@{Revenue=$Revenue; NetIncome=$NetIncome; EPS=$NetIncome/$RunShares}
}

function Get-WeightedValueAtRate {
    param([decimal]$Rate)
    [decimal]$Value = [decimal]0
    [decimal]$Equity = [decimal]0
    foreach ($Scenario in $Scenarios) {
        $Result = Invoke-RefuteValuation -Scenario $Scenario -Rate $Rate -StartingNWC $CorrectedOpeningNWC
        [decimal]$Probability = [decimal]$Scenario.Probability
        $Value += $Probability * [decimal]$Result.PerShare
        $Equity += $Probability * [decimal]$Result.UnflooredEquity
    }
    [pscustomobject]@{PerShare=$Value; WeightedEquity=$Equity}
}

# Required small known check using decimal arithmetic and repeated multiplication.
[decimal]$KnownFactor = [decimal]1
$KnownFactor = $KnownFactor * [decimal]1.10
$KnownFactor = $KnownFactor * [decimal]1.10
[decimal]$KnownPV = [decimal]100 / $KnownFactor
[decimal]$ExpectedKnownPV = [decimal]::Parse('82.64462809917355371900826446', [Globalization.CultureInfo]::InvariantCulture)
[decimal]$KnownDifference = $KnownPV - $ExpectedKnownPV
if ($KnownDifference -lt [decimal]0) { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]0.0000000000000000000001) { throw 'Known decimal check failed.' }

# Calendar weights.  A 365-day first period and leap-year 366-day second period
# are split at Micron's fiscal year-ends, then annual consensus is time-prorated.
[decimal]$P1FY2027Days = [decimal](($FY2027End - $ValuationDate).Days)
[decimal]$P1FY2028Days = [decimal](($Period1End - $FY2027End).Days)
[decimal]$P1Days = [decimal](($Period1End - $ValuationDate).Days)
[decimal]$P2FY2028Days = [decimal](($FY2028End - $Period1End).Days)
[decimal]$P2FY2029Days = [decimal](($Period2End - $FY2028End).Days)
[decimal]$P2Days = [decimal](($Period2End - $Period1End).Days)

[decimal]$ConsensusFY2027NetIncome = $ConsensusFY2027EPS * $RunShares
[decimal]$ConsensusFY2028NetIncome = $ConsensusFY2028EPS * $RunShares
[decimal]$ConsensusFY2029NetIncome = $ConsensusFY2029EPS * $RunShares
[decimal]$ConsensusP1Revenue = ($ConsensusFY2027Revenue*$P1FY2027Days + $ConsensusFY2028Revenue*$P1FY2028Days) / $P1Days
[decimal]$ConsensusP1NetIncome = ($ConsensusFY2027NetIncome*$P1FY2027Days + $ConsensusFY2028NetIncome*$P1FY2028Days) / $P1Days
[decimal]$ConsensusP2Revenue = ($ConsensusFY2028Revenue*$P2FY2028Days + $ConsensusFY2029Revenue*$P2FY2029Days) / $P2Days
[decimal]$ConsensusP2NetIncome = ($ConsensusFY2028NetIncome*$P2FY2028Days + $ConsensusFY2029NetIncome*$P2FY2029Days) / $P2Days

$WeightedP1 = Get-WeightedOperatingPeriod -PeriodIndex 0
$WeightedP2 = Get-WeightedOperatingPeriod -PeriodIndex 1
$MostLikely = $Corrected | Where-Object Id -eq 'B'
$MostLikelyP1 = $MostLikely.Rows[0]
$MostLikelyP2 = $MostLikely.Rows[1]

# Gap = outside adjusted-consensus net income less most-likely B net income.
# The identifiable basis proxy consists of annualized FQ1 GAAP/non-GAAP adjustments
# plus after-tax income on opening excess assets, which the DCF removes.
[decimal]$OpeningInterestYield = $TTMInterestIncome / $OpeningCashAndMarketableInvestments
[decimal]$P1Basis = ([decimal]4*$FQ1NonGAAPToGAAPNetIncomeAdjustment) + ($OpeningExcessAssets*$OpeningInterestYield*([decimal]1-$MostLikelyP1TaxRate))
[decimal]$P2Basis = ([decimal]4*$FQ1NonGAAPToGAAPNetIncomeAdjustment) + ($OpeningExcessAssets*$OpeningInterestYield*([decimal]1-$MostLikelyP2TaxRate))
[decimal]$P1Gap = $ConsensusP1NetIncome - [decimal]$MostLikelyP1.NetIncome
[decimal]$P2Gap = $ConsensusP2NetIncome - [decimal]$MostLikelyP2.NetIncome
[decimal]$P1Scale = ($ConsensusP1Revenue-[decimal]$MostLikelyP1.Revenue) * ([decimal]$MostLikelyP1.NetIncome/[decimal]$MostLikelyP1.Revenue)
[decimal]$P2Scale = ($ConsensusP2Revenue-[decimal]$MostLikelyP2.Revenue) * ([decimal]$MostLikelyP2.NetIncome/[decimal]$MostLikelyP2.Revenue)
[decimal]$P1MarginResidual = $P1Gap-$P1Basis-$P1Scale
[decimal]$P2MarginResidual = $P2Gap-$P2Basis-$P2Scale

# Morningstar convention bridge.  The discount-rate effect is exactly
# recomputed.  The share-count effect is applied sequentially to weighted
# equity at the Morningstar WACC.  Other method differences lack cash-flow detail.
$BaseBridge = Get-WeightedValueAtRate -Rate $CorrectedDiscountRate
$WACCBridge = Get-WeightedValueAtRate -Rate $MorningstarWACC
$SweetValueLabRateBridge = Get-WeightedValueAtRate -Rate $SweetValueLabWACC
[decimal]$BridgeWACCEffect = $WACCBridge.PerShare-$BaseBridge.PerShare
[decimal]$BridgeAtMorningstarShares = $WACCBridge.WeightedEquity/$MorningstarProjectedShares
[decimal]$BridgeShareEffect = $BridgeAtMorningstarShares-$WACCBridge.PerShare
[decimal]$GoingConcernProbability = ($Scenarios | ForEach-Object { [decimal]$_.Probability } | Measure-Object -Sum).Sum
[decimal]$MorningstarNetCashAdjustment = $MorningstarCash-$MorningstarDebt
[decimal]$BridgeBalanceSheetEffect = $GoingConcernProbability*($MorningstarNetCashAdjustment-$OpeningExcessAssets)/$MorningstarProjectedShares
[decimal]$BridgeAfterBalanceSheet = $BridgeAtMorningstarShares+$BridgeBalanceSheetEffect
[decimal]$MorningstarDisplayedEquity = $MorningstarPVStage1+$MorningstarPVStage2+$MorningstarPVStage3+$MorningstarCash-$MorningstarDebt
[decimal]$MorningstarDisplayedPerShare = $MorningstarDisplayedEquity/$MorningstarProjectedShares
[decimal]$MorningstarArithmeticGap = $MorningstarDisplayedPerShare-$MorningstarStatedFairValue

Write-Output ('KNOWN_CHECK_PV=' + $KnownPV.ToString('0.00000000000000000000000000'))
Write-Output ('DAY_WEIGHTS|P1_FY27=' + $P1FY2027Days + '|P1_FY28=' + $P1FY2028Days + '|P1_TOTAL=' + $P1Days + '|P2_FY28=' + $P2FY2028Days + '|P2_FY29=' + $P2FY2029Days + '|P2_TOTAL=' + $P2Days)
Write-Output ('CONSENSUS|P1|revenue=' + $ConsensusP1Revenue + '|net_income=' + $ConsensusP1NetIncome + '|eps=' + ($ConsensusP1NetIncome/$RunShares))
Write-Output ('CONSENSUS|P2|revenue=' + $ConsensusP2Revenue + '|net_income=' + $ConsensusP2NetIncome + '|eps=' + ($ConsensusP2NetIncome/$RunShares))
Write-Output ('MODEL_WEIGHTED|P1|revenue=' + $WeightedP1.Revenue + '|net_income=' + $WeightedP1.NetIncome + '|eps=' + $WeightedP1.EPS)
Write-Output ('MODEL_WEIGHTED|P2|revenue=' + $WeightedP2.Revenue + '|net_income=' + $WeightedP2.NetIncome + '|eps=' + $WeightedP2.EPS)
Write-Output ('MODEL_B|P1|revenue=' + $MostLikelyP1.Revenue + '|net_income=' + $MostLikelyP1.NetIncome + '|eps=' + ([decimal]$MostLikelyP1.NetIncome/$RunShares))
Write-Output ('MODEL_B|P2|revenue=' + $MostLikelyP2.Revenue + '|net_income=' + $MostLikelyP2.NetIncome + '|eps=' + ([decimal]$MostLikelyP2.NetIncome/$RunShares))
Write-Output ('GAP|P1|gap=' + $P1Gap + '|basis=' + $P1Basis + '|scale=' + $P1Scale + '|margin_residual=' + $P1MarginResidual + '|check=' + ($P1Basis+$P1Scale+$P1MarginResidual))
Write-Output ('GAP|P2|gap=' + $P2Gap + '|basis=' + $P2Basis + '|scale=' + $P2Scale + '|margin_residual=' + $P2MarginResidual + '|check=' + ($P2Basis+$P2Scale+$P2MarginResidual))
Write-Output ('BRIDGE|base=' + $BaseBridge.PerShare + '|wacc96=' + $WACCBridge.PerShare + '|wacc_effect=' + $BridgeWACCEffect + '|shares1129=' + $BridgeAtMorningstarShares + '|share_effect=' + $BridgeShareEffect)
Write-Output ('BRIDGE_BALANCE_SHEET|morningstar_net_cash=' + $MorningstarNetCashAdjustment + '|effect=' + $BridgeBalanceSheetEffect + '|after=' + $BridgeAfterBalanceSheet)
Write-Output ('MORNINGSTAR_ARITHMETIC|displayed_equity=' + $MorningstarDisplayedEquity + '|displayed_per_share=' + $MorningstarDisplayedPerShare + '|stated=' + $MorningstarStatedFairValue + '|gap=' + $MorningstarArithmeticGap)
Write-Output ('SWEETVALUELAB_BRIDGE|base=' + $BaseBridge.PerShare + '|wacc128=' + $SweetValueLabRateBridge.PerShare + '|wacc_effect=' + ($SweetValueLabRateBridge.PerShare-$BaseBridge.PerShare) + '|shares=' + $SweetValueLabShares + '|stated=' + $SweetValueLabStatedFairValue)
