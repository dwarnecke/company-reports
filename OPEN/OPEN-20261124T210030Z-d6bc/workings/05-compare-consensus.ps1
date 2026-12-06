Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# OPEN compare-stage calculations. USD millions except per-share figures.
# Outside estimates are diagnostics only and do not enter the model valuation.
[decimal]$ConsensusFy2026Revenue = 3684
[decimal]$ConsensusFy2027Revenue = 6806
[decimal]$ConsensusFy2028Revenue = 8971
[decimal]$ConsensusFy2026NetIncome = -722.4
[decimal]$ConsensusFy2027NetIncome = -529.4
[decimal]$ConsensusFy2028NetIncome = -464.9
[decimal]$ReportedNineMonth2026Revenue = 2625
[decimal]$ReportedNineMonth2026NetIncome = -553
[decimal]$Q4StubDays = 37
[decimal]$Q4Days = 92
[decimal]$Fy2027StubDays = 328
[decimal]$Fy2027Days = 365
[decimal]$Fy2028StubDays = 329
[decimal]$Fy2028Days = 366

# Published outside-method conventions used only for the bridge.
[decimal]$SimplyWallNarrativeRate = 0.1010
[decimal]$SimplyWallAnnualShareGrowth = 0.07
[int]$SimplyWallShareGrowthYears = 3
[decimal]$ValueInvestingRate = 0.0860
[decimal]$ValueInvestingShares = 964.74

# Reuse the independently checked refute model and suppress its report output.
. .\04-refute-recompute.ps1 | Out-Null

function F3([decimal]$Value) { return $Value.ToString('0.000') }
function F6([decimal]$Value) { return $Value.ToString('0.000000') }

# Confirm decimal arithmetic and repeated-division discounting locally.
[decimal]$CompareKnownDf = Get-DiscountFactor 0.10 2
[decimal]$CompareExpectedDf = 1 / 1.10 / 1.10
if ((Get-DecimalAbs ($CompareKnownDf - $CompareExpectedDf)) -gt 0.0000000001) {
    throw 'Compare-stage discount-factor check failed.'
}

[decimal]$ConsensusQ4Revenue = $ConsensusFy2026Revenue - $ReportedNineMonth2026Revenue
[decimal]$ConsensusQ4NetIncome = $ConsensusFy2026NetIncome - $ReportedNineMonth2026NetIncome
[decimal]$ConsensusP1Revenue = ($ConsensusQ4Revenue * $Q4StubDays / $Q4Days) + ($ConsensusFy2027Revenue * $Fy2027StubDays / $Fy2027Days)
[decimal]$ConsensusP1NetIncome = ($ConsensusQ4NetIncome * $Q4StubDays / $Q4Days) + ($ConsensusFy2027NetIncome * $Fy2027StubDays / $Fy2027Days)
[decimal]$ConsensusP2Revenue = ($ConsensusFy2027Revenue * $Q4StubDays / $Fy2027Days) + ($ConsensusFy2028Revenue * $Fy2028StubDays / $Fy2028Days)
[decimal]$ConsensusP2NetIncome = ($ConsensusFy2027NetIncome * $Q4StubDays / $Fy2027Days) + ($ConsensusFy2028NetIncome * $Fy2028StubDays / $Fy2028Days)

[decimal]$WeightedP1Revenue = 0
[decimal]$WeightedP1NetIncome = 0
[decimal]$WeightedP2Revenue = 0
[decimal]$WeightedP2NetIncome = 0
foreach ($Scenario in $Scenarios) {
    $Result = $baseResults[$Scenario.Id]
    $WeightedP1Revenue += $Scenario.Probability * $Result.Rows[0].Revenue
    $WeightedP1NetIncome += $Scenario.Probability * $Result.Rows[0].NetIncome
    $WeightedP2Revenue += $Scenario.Probability * $Result.Rows[1].Revenue
    $WeightedP2NetIncome += $Scenario.Probability * $Result.Rows[1].NetIncome
}
# O4 is a liquidation/restructuring recovery outcome and contributes zero to
# the probability-weighted operating forecast, consistent with its schedule.
$MostLikely = $baseResults['O2']

Write-Output "Known DF check=$(F6 $CompareKnownDf)"
Write-Output "Corrected constant shares=$(F6 $Shares)"
Write-Output "Consensus P1: revenue=$(F6 $ConsensusP1Revenue); NI=$(F6 $ConsensusP1NetIncome); EPS=$(F6 ($ConsensusP1NetIncome/$Shares))"
Write-Output "Consensus P2: revenue=$(F6 $ConsensusP2Revenue); NI=$(F6 $ConsensusP2NetIncome); EPS=$(F6 ($ConsensusP2NetIncome/$Shares))"
Write-Output "Weighted model P1: revenue=$(F6 $WeightedP1Revenue); NI=$(F6 $WeightedP1NetIncome); EPS=$(F6 ($WeightedP1NetIncome/$Shares))"
Write-Output "Weighted model P2: revenue=$(F6 $WeightedP2Revenue); NI=$(F6 $WeightedP2NetIncome); EPS=$(F6 ($WeightedP2NetIncome/$Shares))"
Write-Output "O2 P1: revenue=$(F6 $MostLikely.Rows[0].Revenue); NI=$(F6 $MostLikely.Rows[0].NetIncome); EPS=$(F6 ($MostLikely.Rows[0].NetIncome/$Shares)); net margin=$(F6 ($MostLikely.Rows[0].NetIncome/$MostLikely.Rows[0].Revenue))"
Write-Output "O2 P2: revenue=$(F6 $MostLikely.Rows[1].Revenue); NI=$(F6 $MostLikely.Rows[1].NetIncome); EPS=$(F6 ($MostLikely.Rows[1].NetIncome/$Shares)); net margin=$(F6 ($MostLikely.Rows[1].NetIncome/$MostLikely.Rows[1].Revenue))"

[decimal]$P1Gap = $ConsensusP1NetIncome - $MostLikely.Rows[0].NetIncome
[decimal]$P2Gap = $ConsensusP2NetIncome - $MostLikely.Rows[1].NetIncome
[decimal]$P1Scale = ($ConsensusP1Revenue - $MostLikely.Rows[0].Revenue) * ($MostLikely.Rows[0].NetIncome / $MostLikely.Rows[0].Revenue)
[decimal]$P2Scale = ($ConsensusP2Revenue - $MostLikely.Rows[1].Revenue) * ($MostLikely.Rows[1].NetIncome / $MostLikely.Rows[1].Revenue)
Write-Output "Gap P1 (consensus minus O2): NI=$(F6 $P1Gap); scale=$(F6 $P1Scale); basis+margin residual=$(F6 ($P1Gap-$P1Scale))"
Write-Output "Gap P2 (consensus minus O2): NI=$(F6 $P2Gap); scale=$(F6 $P2Scale); basis+margin residual=$(F6 ($P2Gap-$P2Scale))"

function Get-WeightedValueAtRateAndShares {
    param([decimal]$Rate, [decimal]$ShareCount)
    [decimal]$Total = 0
    foreach ($Scenario in $Scenarios) {
        $Total += $Scenario.Probability * (Get-ScenarioValue $Scenario -DiscountRate $Rate -ShareCount $ShareCount).PerShare
    }
    return $Total
}

function Get-FiveYearScenarioValue {
    param([object]$Scenario, [decimal]$Rate, [decimal]$ShareCount)
    $Result = $baseResults[$Scenario.Id]
    [decimal]$PvFlows = 0
    for ($Index = 0; $Index -lt 5; $Index++) {
        $PvFlows += $Result.Rows[$Index].OwnerCashFlow * (Get-DiscountFactor $Rate ($Index + 1))
    }
    $Last = $Result.Rows[4]
    [decimal]$Revenue6 = $Last.Revenue * (1 + $G)
    [decimal]$Ebit6 = $Revenue6 * $Last.OperatingMargin
    [decimal]$Interest6 = $Last.Debt * $RefinanceRate
    [decimal]$Pretax6 = $Ebit6 - $Interest6
    [decimal]$Tax6 = if ($Pretax6 -gt 0) { $Pretax6 * $TaxRate } else { 0 }
    [decimal]$NetIncome6 = $Pretax6 - $Tax6
    [decimal]$Nopat6 = $Ebit6 * (1 - $TaxRate)
    [decimal]$TerminalReturn = if ($Scenario.Id -eq 'O1') { $Scenario.TerminalR } else { $Rate }
    [decimal]$NetInvestment6 = ($G / $TerminalReturn) * $Nopat6
    [decimal]$NetBorrowing6 = $DebtShare * $NetInvestment6
    [decimal]$OwnerCashFlow6 = $NetIncome6 - $NetInvestment6 + $NetBorrowing6
    [decimal]$TerminalValue5 = $OwnerCashFlow6 / ($Rate - $G)
    [decimal]$EquityValue = $PvFlows + $TerminalValue5 * (Get-DiscountFactor $Rate 5) + $ExcessCash
    return Get-DecimalMax 0 ($EquityValue / $ShareCount)
}

function Get-WeightedFiveYearValue {
    param([decimal]$Rate, [decimal]$ShareCount)
    [decimal]$Total = 0
    foreach ($Scenario in $Scenarios) {
        $Total += $Scenario.Probability * (Get-FiveYearScenarioValue $Scenario $Rate $ShareCount)
    }
    return $Total
}

[decimal]$BaseWeighted = Get-WeightedValueAtRateAndShares $R $Shares
[decimal]$SimplyRateValue = Get-WeightedValueAtRateAndShares $SimplyWallNarrativeRate $Shares
[decimal]$SimplyFutureShares = $Shares
for ($Year = 1; $Year -le $SimplyWallShareGrowthYears; $Year++) {
    $SimplyFutureShares *= 1 + $SimplyWallAnnualShareGrowth
}
[decimal]$SimplyRateAndSharesValue = Get-WeightedValueAtRateAndShares $SimplyWallNarrativeRate $SimplyFutureShares

[decimal]$ValueInvestingRateValue = Get-WeightedValueAtRateAndShares $ValueInvestingRate $Shares
[decimal]$ValueInvestingFiveYearValue = Get-WeightedFiveYearValue $ValueInvestingRate $Shares
[decimal]$ValueInvestingFiveYearSharesValue = Get-WeightedFiveYearValue $ValueInvestingRate $ValueInvestingShares

Write-Output "Bridge base=$(F6 $BaseWeighted)"
Write-Output "SWS rate 10.10%=$(F6 $SimplyRateValue); incremental effect=$(F6 ($SimplyRateValue-$BaseWeighted))"
Write-Output "SWS then 7% share growth for 3 years: shares=$(F6 $SimplyFutureShares); value=$(F6 $SimplyRateAndSharesValue); incremental effect=$(F6 ($SimplyRateAndSharesValue-$SimplyRateValue))"
Write-Output "ValueInvesting rate 8.60%=$(F6 $ValueInvestingRateValue); incremental effect=$(F6 ($ValueInvestingRateValue-$BaseWeighted))"
Write-Output "ValueInvesting then 5-year horizon=$(F6 $ValueInvestingFiveYearValue); incremental effect=$(F6 ($ValueInvestingFiveYearValue-$ValueInvestingRateValue))"
Write-Output "ValueInvesting then 964.74 shares=$(F6 $ValueInvestingFiveYearSharesValue); incremental effect=$(F6 ($ValueInvestingFiveYearSharesValue-$ValueInvestingFiveYearValue))"
