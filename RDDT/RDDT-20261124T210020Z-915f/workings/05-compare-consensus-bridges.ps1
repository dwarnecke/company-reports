# RDDT compare-stage calculations. USD millions except per-share amounts.
# Inputs are stated here or inherited from the independently reproducible
# refute script named below.
$RefuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$Shares = [decimal]206.3
$ValuationDate = [datetime]'2026-11-24'

# MarketScreener consensus as retrieved 2026-11-24.
$ConsensusQ4_2026 = [ordered]@{
    Revenue = [decimal]1025.0
    EBIT = [decimal]361.1
    EBT = [decimal]385.1
    NetIncome = [decimal]372.6
}
$ConsensusFY2027 = [ordered]@{
    Revenue = [decimal]4346.0
    EBIT = [decimal]1439.0
    EBT = [decimal]1568.0
    NetIncome = [decimal]1437.0
}
$ConsensusFY2028 = [ordered]@{
    Revenue = [decimal]5375.0
    EBIT = [decimal]1888.0
    EBT = [decimal]2066.0
    NetIncome = [decimal]1783.0
}
$DaysAfterValuationInQ4 = [decimal]37
$DaysInQ4 = [decimal]92
$DaysInFY2027ForPeriod1 = [decimal]328
$DaysInFY2027 = [decimal]365
$DaysInFY2027ForPeriod2 = [decimal]37
$DaysInFY2028ForPeriod2 = [decimal]329
$DaysInFY2028 = [decimal]366

# Outside-method conventions used only for diagnostic bridges.
$ChargedAlphaRate = [decimal]0.12
$ChargedAlphaG = [decimal]0.03
$ChargedAlphaCash = [decimal]3033.432
$FundamentalyticsRate = [decimal]0.085
$FundamentalyticsG = [decimal]0.025
$MorningstarOldShareForecast = [decimal]202.0

# Filed inputs for testing Fundamentalytics' stated $177m TTM FCF-after-SBC base.
$FY2025CFO = [decimal]690.875
$NineMonth2026CFO = [decimal]937.926
$NineMonth2025CFO = [decimal]424.068
$FY2025Capex = [decimal]6.706
$NineMonth2026Capex = [decimal]3.453
$NineMonth2025Capex = [decimal]3.542
$FY2025SBC = [decimal]343.180
$NineMonth2026SBC = [decimal]300.594
$NineMonth2025SBC = [decimal]258.002

# Small exact-decimal check before the substantive calculations.
$CompareKnown = [decimal]1
for ($i = 1; $i -le 2; $i++) { $CompareKnown = [decimal]($CompareKnown * [decimal]2) }
if ($CompareKnown -ne [decimal]4) { throw 'Decimal multiplication self-check failed.' }

# Reuse the refute stage's complete inputs and valuation functions.
. $RefuteScript | Out-Null

function Get-RebasedPeriod1([decimal]$Q4, [decimal]$FY2027) {
    return [decimal](($Q4 * $DaysAfterValuationInQ4 / $DaysInQ4) +
        ($FY2027 * $DaysInFY2027ForPeriod1 / $DaysInFY2027))
}

function Get-RebasedPeriod2([decimal]$FY2027, [decimal]$FY2028) {
    return [decimal](($FY2027 * $DaysInFY2027ForPeriod2 / $DaysInFY2027) +
        ($FY2028 * $DaysInFY2028ForPeriod2 / $DaysInFY2028))
}

$ConsensusP1Revenue = Get-RebasedPeriod1 $ConsensusQ4_2026.Revenue $ConsensusFY2027.Revenue
$ConsensusP1NI = Get-RebasedPeriod1 $ConsensusQ4_2026.NetIncome $ConsensusFY2027.NetIncome
$ConsensusP2Revenue = Get-RebasedPeriod2 $ConsensusFY2027.Revenue $ConsensusFY2028.Revenue
$ConsensusP2NI = Get-RebasedPeriod2 $ConsensusFY2027.NetIncome $ConsensusFY2028.NetIncome

$ProbabilityWeighted = @()
foreach ($PeriodIndex in 0,1) {
    $WeightedRevenue = [decimal]0
    $WeightedNI = [decimal]0
    foreach ($Result in $RCorrectedResults) {
        $WeightedRevenue = [decimal]($WeightedRevenue + ($Result.P * $Result.Rows[$PeriodIndex].Revenue))
        $WeightedNI = [decimal]($WeightedNI + ($Result.P * $Result.Rows[$PeriodIndex].NI))
    }
    # O7 Financial Failure has zero revenue and net income in this diagnostic.
    $ProbabilityWeighted += [pscustomobject]@{
        Period = $PeriodIndex + 1
        Revenue = $WeightedRevenue
        NetIncome = $WeightedNI
        EPS = [decimal]($WeightedNI / $Shares)
    }
}

$O1 = $RCorrectedResults | Where-Object ID -eq 'O1'
$MostLikely = @(
    [pscustomobject]@{ Period=1; Revenue=[decimal]$O1.Rows[0].Revenue; NetIncome=[decimal]$O1.Rows[0].NI; EPS=[decimal]($O1.Rows[0].NI / $Shares) },
    [pscustomobject]@{ Period=2; Revenue=[decimal]$O1.Rows[1].Revenue; NetIncome=[decimal]$O1.Rows[1].NI; EPS=[decimal]($O1.Rows[1].NI / $Shares) }
)
$ConsensusRebased = @(
    [pscustomobject]@{ Period=1; Revenue=$ConsensusP1Revenue; NetIncome=$ConsensusP1NI; EPS=[decimal]($ConsensusP1NI / $Shares) },
    [pscustomobject]@{ Period=2; Revenue=$ConsensusP2Revenue; NetIncome=$ConsensusP2NI; EPS=[decimal]($ConsensusP2NI / $Shares) }
)

# Gap decomposition: consensus minus O1. "Basis" is after-tax non-operating
# income embedded in consensus but excluded from the model forecast. Its tax
# rate is the consensus year's implied net-income/EBT retention ratio.
$Q4AfterTaxNonOperating = [decimal](($ConsensusQ4_2026.EBT - $ConsensusQ4_2026.EBIT) *
    ($ConsensusQ4_2026.NetIncome / $ConsensusQ4_2026.EBT))
$FY27AfterTaxNonOperating = [decimal](($ConsensusFY2027.EBT - $ConsensusFY2027.EBIT) *
    ($ConsensusFY2027.NetIncome / $ConsensusFY2027.EBT))
$FY28AfterTaxNonOperating = [decimal](($ConsensusFY2028.EBT - $ConsensusFY2028.EBIT) *
    ($ConsensusFY2028.NetIncome / $ConsensusFY2028.EBT))
$BasisP1 = Get-RebasedPeriod1 $Q4AfterTaxNonOperating $FY27AfterTaxNonOperating
$BasisP2 = Get-RebasedPeriod2 $FY27AfterTaxNonOperating $FY28AfterTaxNonOperating
$Gaps = @()
foreach ($i in 0,1) {
    $Gap = [decimal]($ConsensusRebased[$i].NetIncome - $MostLikely[$i].NetIncome)
    $Basis = if ($i -eq 0) { $BasisP1 } else { $BasisP2 }
    $O1NetMargin = [decimal]($MostLikely[$i].NetIncome / $MostLikely[$i].Revenue)
    $Scale = [decimal](($ConsensusRebased[$i].Revenue - $MostLikely[$i].Revenue) * $O1NetMargin)
    $Margin = [decimal]($Gap - $Basis - $Scale)
    $GapError = [decimal](($Basis + $Scale + $Margin) - $Gap)
    if ($GapError -lt [decimal]0) { $GapError = [decimal](0 - $GapError) }
    if ($GapError -gt [decimal]0.000001) { throw 'Gap decomposition failed.' }
    $Gaps += [pscustomobject]@{ Period=$i+1; Gap=$Gap; Basis=$Basis; Scale=$Scale; Margin=$Margin }
}

function Get-WeightedAtRate([decimal]$Rate) {
    $Weighted = [decimal]0
    foreach ($C in $Outcomes) {
        $OriginalR = [decimal]$C.R
        if ($C.ID -eq 'O1' -or $C.ID -eq 'O3') { $C.R = [decimal]$CorrectedHighMoatR }
        $Result = Get-Value $C $Rate $false $false
        $PerShareCorrected = [decimal]($Result.PerShare + $StubPerShare)
        $Weighted = [decimal]($Weighted + ($C.P * $PerShareCorrected))
        $C.R = [decimal]$OriginalR
    }
    return $Weighted
}

function Get-WeightedAtCommonG([decimal]$CommonG) {
    $Weighted = [decimal]0
    foreach ($C in $Outcomes) {
        $OriginalR = [decimal]$C.R
        $OriginalG = [decimal]$C.G
        if ($C.ID -eq 'O1' -or $C.ID -eq 'O3') { $C.R = [decimal]$CorrectedHighMoatR }
        $C.G = [decimal]$CommonG
        $Result = Get-Value $C $BaseRate $false $false
        $PerShareCorrected = [decimal]($Result.PerShare + $StubPerShare)
        $Weighted = [decimal]($Weighted + ($C.P * $PerShareCorrected))
        $C.R = [decimal]$OriginalR
        $C.G = [decimal]$OriginalG
    }
    return $Weighted
}

function Get-WeightedAtFiveYearHorizon() {
    $Weighted = [decimal]0
    $CorrectedExcess = [decimal]($Excess + $StubExcessCorrection)
    foreach ($Result in $RCorrectedResults) {
        $PVFive = [decimal]0
        for ($i = 0; $i -lt 5; $i++) { $PVFive = [decimal]($PVFive + $Result.Rows[$i].PV) }
        $P5 = $Result.Rows[4]
        $P6Revenue = [decimal]($P5.Revenue * ([decimal]1 + $Result.G))
        $P6NOPAT = [decimal]($P6Revenue * $P5.Margin * ([decimal]1 - $TaxRate))
        $P6Investment = [decimal](($Result.G / $Result.R) * $P6NOPAT)
        $P6OwnerCash = [decimal]($P6NOPAT - $P6Investment)
        $TV = [decimal]($P6OwnerCash / ($BaseRate - $Result.G))
        $DF5 = [decimal]1
        for ($Year = 1; $Year -le 5; $Year++) { $DF5 = [decimal]($DF5 / ([decimal]1 + $BaseRate)) }
        $PerShare = [decimal](($PVFive + ($TV * $DF5) + $CorrectedExcess) / $Shares)
        if ($PerShare -lt [decimal]0) { $PerShare = [decimal]0 }
        $Weighted = [decimal]($Weighted + ($Result.P * $PerShare))
    }
    return $Weighted
}

$BaseWeighted = [decimal]$CorrectedWeighted
$BridgeRate12 = Get-WeightedAtRate $ChargedAlphaRate
$BridgeRate85 = Get-WeightedAtRate $FundamentalyticsRate
$BridgeHorizon5 = Get-WeightedAtFiveYearHorizon
$BridgeG3 = Get-WeightedAtCommonG $ChargedAlphaG
$BridgeG25 = Get-WeightedAtCommonG $FundamentalyticsG
$CorrectedExcess = [decimal]($Excess + $StubExcessCorrection)
$ChargedCashEffect = [decimal]([decimal]0.99 * ($ChargedAlphaCash - $CorrectedExcess) / $Shares)
$MorningstarShareValue = [decimal]($BaseWeighted * $Shares / $MorningstarOldShareForecast)
$FiledTTMCFO = [decimal]($FY2025CFO + $NineMonth2026CFO - $NineMonth2025CFO)
$FiledTTMCapex = [decimal]($FY2025Capex + $NineMonth2026Capex - $NineMonth2025Capex)
$FiledTTMFCF = [decimal]($FiledTTMCFO - $FiledTTMCapex)
$FiledTTMSBC = [decimal]($FY2025SBC + $NineMonth2026SBC - $NineMonth2025SBC)
$FiledTTMFCFAfterSBC = [decimal]($FiledTTMFCF - $FiledTTMSBC)

Write-Output ('Decimal self-check={0}; valuation date={1:yyyy-MM-dd}; shares={2:N3}' -f $CompareKnown,$ValuationDate,$Shares)
Write-Output ('Base weighted value={0:N6}; corrected excess={1:N3}' -f $BaseWeighted,$CorrectedExcess)
Write-Output ('Filed TTM CFO={0:N3}; capex={1:N3}; FCF={2:N3}; SBC={3:N3}; FCF after SBC={4:N3}' -f $FiledTTMCFO,$FiledTTMCapex,$FiledTTMFCF,$FiledTTMSBC,$FiledTTMFCFAfterSBC)
Write-Output ''
Write-Output 'Rebased consensus and model comparison:'
@($ProbabilityWeighted + $MostLikely + $ConsensusRebased) | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output 'Gap decomposition (consensus minus O1):'
$Gaps | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output 'Bridge diagnostics, each change made separately from the corrected base:'
[pscustomobject]@{
    ChargedAlphaRate12Value=$BridgeRate12
    ChargedAlphaRate12Effect=[decimal]($BridgeRate12-$BaseWeighted)
    FiveYearHorizonValue=$BridgeHorizon5
    FiveYearHorizonEffect=[decimal]($BridgeHorizon5-$BaseWeighted)
    CommonG3Value=$BridgeG3
    CommonG3Effect=[decimal]($BridgeG3-$BaseWeighted)
    ChargedCashEffect=$ChargedCashEffect
    FundamentalyticsRate85Value=$BridgeRate85
    FundamentalyticsRate85Effect=[decimal]($BridgeRate85-$BaseWeighted)
    CommonG25Value=$BridgeG25
    CommonG25Effect=[decimal]($BridgeG25-$BaseWeighted)
    MorningstarShares202Value=$MorningstarShareValue
    MorningstarShares202Effect=[decimal]($MorningstarShareValue-$BaseWeighted)
} | Format-List | Out-String -Width 180 | Write-Output
