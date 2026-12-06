# Microsoft compare-stage consensus rebase and outside-method bridges.
# Monetary inputs are USD billions except per-share amounts and where noted.
# All numeric work uses [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# --------------------------- inputs ---------------------------
# Consensus as of 25 November 2026 (Kaplio), fiscal years ending 30 June.
[decimal]$ConsensusFy27Revenue = 396
[decimal]$ConsensusFy28Revenue = 478
[decimal]$ConsensusFy29Revenue = 586
[decimal]$ConsensusFy27AdjustedEps = 20.08
[decimal]$ConsensusFy28AdjustedEps = 24.10
[decimal]$ConsensusFy29AdjustedEps = 29.59

# Microsoft's Q2 FY27 guide for other income/(expense), excluding OpenAI.
# The annualized value is a judgmental basis proxy because the consensus
# aggregators do not publish their non-operating-income assumptions.
[decimal]$GuidedQuarterlyNetOtherIncomeExpense = -0.300

# The run's period dates allocate seven months to the earlier Microsoft fiscal
# year and five months to the next. The run holds diluted shares constant.
[decimal]$EarlierFiscalWeight = [decimal]7 / [decimal]12
[decimal]$LaterFiscalWeight = [decimal]5 / [decimal]12

# Disclosed outside-method conventions used only for diagnostic bridges.
[decimal]$PierceDiscountRate = 0.085
[decimal]$PierceTerminalGrowth = 0.035
[int]$PierceExplicitYears = 5
[decimal]$VertexDiscountRate = 0.05
[decimal]$VertexTerminalGrowth = 0.01

# Import the independently reconstructed Refute model and its corrected
# valuation-date debt/cash state. Its verbose report output is suppressed.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# ------------------------- controls ---------------------------
[decimal]$Known = [decimal]100 / [decimal]4
if ($Known -ne [decimal]25) { throw 'Known decimal calculation failed.' }
if (($EarlierFiscalWeight + $LaterFiscalWeight) -ne [decimal]1) { throw 'Fiscal weights do not sum to one.' }
if ($CorrectedWeighted -ne [decimal]'331.95164635636138673299106748') { throw "Unexpected corrected base value: $CorrectedWeighted" }

function Rebase-Fiscal {
    param([decimal]$Earlier,[decimal]$Later)
    return ($Earlier * $EarlierFiscalWeight) + ($Later * $LaterFiscalWeight)
}

function Value-WithConvention {
    param(
        $Case,
        $Base,
        [decimal]$Rate,
        [decimal]$Growth,
        [decimal]$ReturnOnNewCapital,
        [int]$Horizon = 10
    )
    if ($Horizon -lt 1 -or $Horizon -gt 10) { throw "Unsupported horizon: $Horizon" }
    if ($Rate -le $Growth) { throw 'Discount rate must exceed growth.' }

    [decimal]$DiscountFactor = 1
    [decimal]$PvExplicit = 0
    for ($i=0; $i -lt $Horizon; $i++) {
        $DiscountFactor /= ([decimal]1 + $Rate)
        $PvExplicit += [decimal]$Base.Rows[$i].OwnerCashFlow * $DiscountFactor
    }

    $Last = $Base.Rows[$Horizon-1]
    [decimal]$NextRevenue = [decimal]$Last.Revenue * ([decimal]1 + $Growth)
    [decimal]$NextOperatingIncome = $NextRevenue * [decimal]$Last.OperatingMargin
    [decimal]$NextNopat = $NextOperatingIncome * ([decimal]1 - $TaxRate)
    [decimal]$NextNetIncome = ($NextOperatingIncome - ([decimal]$Last.ClosingDebt * $InterestRate)) * ([decimal]1 - $TaxRate)
    [decimal]$NextNetInvestment = ($Growth / $ReturnOnNewCapital) * $NextNopat
    [decimal]$NextBorrowing = $DebtShare * $NextNetInvestment
    [decimal]$NextOwnerCashFlow = $NextNetIncome - $NextNetInvestment + $NextBorrowing
    [decimal]$TerminalValue = $NextOwnerCashFlow / ($Rate - $Growth)
    [decimal]$EquityValue = $PvExplicit + ($TerminalValue * $DiscountFactor) + $CorrectedExcessAssets
    return $EquityValue / $Shares
}

function Weighted-WithConvention {
    param(
        [decimal]$Rate,
        [object]$GrowthOverride = $null,
        [object]$ReturnOverride = $null,
        [int]$Horizon = 10
    )
    [decimal]$WeightedValue = 0
    foreach ($Case in $Cases) {
        [decimal]$Growth = [decimal]$Case.G
        [decimal]$ReturnOnNewCapital = [decimal]$Case.NewR
        if ($null -ne $GrowthOverride) { $Growth = [decimal]$GrowthOverride }
        if ($null -ne $ReturnOverride) { $ReturnOnNewCapital = [decimal]$ReturnOverride }
        [decimal]$Value = Value-WithConvention -Case $Case -Base $CorrectedResults[$Case.Id] -Rate $Rate -Growth $Growth -ReturnOnNewCapital $ReturnOnNewCapital -Horizon $Horizon
        $WeightedValue += [decimal]$Case.P * $Value
    }
    return $WeightedValue
}

# ------------------------- consensus --------------------------
[decimal]$ConsensusP1Revenue = Rebase-Fiscal $ConsensusFy27Revenue $ConsensusFy28Revenue
[decimal]$ConsensusP2Revenue = Rebase-Fiscal $ConsensusFy28Revenue $ConsensusFy29Revenue
[decimal]$ConsensusP1Eps = Rebase-Fiscal $ConsensusFy27AdjustedEps $ConsensusFy28AdjustedEps
[decimal]$ConsensusP2Eps = Rebase-Fiscal $ConsensusFy28AdjustedEps $ConsensusFy29AdjustedEps
[decimal]$ConsensusP1NetIncome = $ConsensusP1Eps * $Shares
[decimal]$ConsensusP2NetIncome = $ConsensusP2Eps * $Shares

[decimal[]]$WeightedRevenue = @(0,0)
[decimal[]]$WeightedNetIncome = @(0,0)
foreach ($Case in $Cases) {
    for ($i=0; $i -lt 2; $i++) {
        $WeightedRevenue[$i] += [decimal]$Case.P * [decimal]$CorrectedResults[$Case.Id].Rows[$i].Revenue
        $WeightedNetIncome[$i] += [decimal]$Case.P * [decimal]$CorrectedResults[$Case.Id].Rows[$i].NetIncome
    }
}
[decimal[]]$WeightedEps = @(($WeightedNetIncome[0]/$Shares),($WeightedNetIncome[1]/$Shares))

$MostLikely = $CorrectedResults['O1']
[decimal[]]$MostLikelyRevenue = @([decimal]$MostLikely.Rows[0].Revenue,[decimal]$MostLikely.Rows[1].Revenue)
[decimal[]]$MostLikelyNetIncome = @([decimal]$MostLikely.Rows[0].NetIncome,[decimal]$MostLikely.Rows[1].NetIncome)
[decimal[]]$MostLikelyEps = @(($MostLikelyNetIncome[0]/$Shares),($MostLikelyNetIncome[1]/$Shares))

# Both series exclude the disclosed OpenAI item and use the run's share count.
# The remaining basis difference is non-operating income: consensus adjusted
# EPS normally includes it, while the model removes investment income and
# charges modeled interest. Annualize management's latest -$0.3bn quarterly
# guide as a transparent proxy and compare it with O1's modeled interest.
[decimal]$AnnualizedGuidedNetOtherIncomeExpense = $GuidedQuarterlyNetOtherIncomeExpense * [decimal]4
[decimal]$O1P1ModeledInterest = $CorrectedOpeningDebt * $InterestRate
[decimal]$O1P2ModeledInterest = [decimal]$MostLikely.Rows[0].ClosingDebt * $InterestRate
[decimal[]]$Basis = @(
    (($AnnualizedGuidedNetOtherIncomeExpense + $O1P1ModeledInterest) * ([decimal]1-$TaxRate)),
    (($AnnualizedGuidedNetOtherIncomeExpense + $O1P2ModeledInterest) * ([decimal]1-$TaxRate))
)
[decimal[]]$NetIncomeGap = @(($ConsensusP1NetIncome-$MostLikelyNetIncome[0]),($ConsensusP2NetIncome-$MostLikelyNetIncome[1]))
[decimal[]]$Scale = @(0,0)
[decimal[]]$Margin = @(0,0)
for ($i=0; $i -lt 2; $i++) {
    [decimal]$MostLikelyNetMargin = $MostLikelyNetIncome[$i] / $MostLikelyRevenue[$i]
    [decimal]$ConsensusRevenue = @($ConsensusP1Revenue,$ConsensusP2Revenue)[$i]
    $Scale[$i] = ($ConsensusRevenue - $MostLikelyRevenue[$i]) * $MostLikelyNetMargin
    $Margin[$i] = $NetIncomeGap[$i] - $Basis[$i] - $Scale[$i]
    if (($Basis[$i] + $Scale[$i] + $Margin[$i]) -ne $NetIncomeGap[$i]) { throw "Gap bridge does not add for P$($i+1)." }
}

# --------------------------- bridges --------------------------
[decimal]$PierceRateValue = Weighted-WithConvention -Rate $PierceDiscountRate
[decimal]$PierceGrowthValue = Weighted-WithConvention -Rate $R -GrowthOverride $PierceTerminalGrowth
[decimal]$PierceHorizonValue = Weighted-WithConvention -Rate $R -Horizon $PierceExplicitYears
[decimal]$PierceRateGrowthValue = Weighted-WithConvention -Rate $PierceDiscountRate -GrowthOverride $PierceTerminalGrowth
[decimal]$PierceAllDisclosedValue = Weighted-WithConvention -Rate $PierceDiscountRate -GrowthOverride $PierceTerminalGrowth -Horizon $PierceExplicitYears
[decimal]$MorningstarImmediateFadeValue = Weighted-WithConvention -Rate $R -ReturnOverride $R
[decimal]$VertexRateValue = Weighted-WithConvention -Rate $VertexDiscountRate
[decimal]$VertexGrowthValue = Weighted-WithConvention -Rate $R -GrowthOverride $VertexTerminalGrowth
[decimal]$VertexRateGrowthValue = Weighted-WithConvention -Rate $VertexDiscountRate -GrowthOverride $VertexTerminalGrowth

# ---------------------------- output --------------------------
Write-Output 'CONSENSUS REBASE'
[pscustomobject]@{Period='P1';Series='Consensus adjusted, rebased';Revenue=$ConsensusP1Revenue;NetIncome=$ConsensusP1NetIncome;EPS=$ConsensusP1Eps} | Format-List
[pscustomobject]@{Period='P1';Series='Probability-weighted model';Revenue=$WeightedRevenue[0];NetIncome=$WeightedNetIncome[0];EPS=$WeightedEps[0]} | Format-List
[pscustomobject]@{Period='P1';Series='Most likely O1';Revenue=$MostLikelyRevenue[0];NetIncome=$MostLikelyNetIncome[0];EPS=$MostLikelyEps[0]} | Format-List
[pscustomobject]@{Period='P2';Series='Consensus adjusted, rebased';Revenue=$ConsensusP2Revenue;NetIncome=$ConsensusP2NetIncome;EPS=$ConsensusP2Eps} | Format-List
[pscustomobject]@{Period='P2';Series='Probability-weighted model';Revenue=$WeightedRevenue[1];NetIncome=$WeightedNetIncome[1];EPS=$WeightedEps[1]} | Format-List
[pscustomobject]@{Period='P2';Series='Most likely O1';Revenue=$MostLikelyRevenue[1];NetIncome=$MostLikelyNetIncome[1];EPS=$MostLikelyEps[1]} | Format-List

Write-Output 'GAPS VS MOST LIKELY O1'
[pscustomobject]@{Period='P1';NetIncomeGap=$NetIncomeGap[0];Basis=$Basis[0];Scale=$Scale[0];Margin=$Margin[0]} | Format-List
[pscustomobject]@{Period='P2';NetIncomeGap=$NetIncomeGap[1];Basis=$Basis[1];Scale=$Scale[1];Margin=$Margin[1]} | Format-List

Write-Output 'OUTSIDE METHOD BRIDGES'
[pscustomobject]@{Method='Pierce';Convention='8.5% rate';Value=$PierceRateValue;Effect=($PierceRateValue-$CorrectedWeighted)} | Format-List
[pscustomobject]@{Method='Pierce';Convention='then 3.5% terminal growth';Value=$PierceRateGrowthValue;Effect=($PierceRateGrowthValue-$PierceRateValue);IsolatedValue=$PierceGrowthValue} | Format-List
[pscustomobject]@{Method='Pierce';Convention='then 5-year explicit horizon';Value=$PierceAllDisclosedValue;Effect=($PierceAllDisclosedValue-$PierceRateGrowthValue);IsolatedValue=$PierceHorizonValue} | Format-List
[pscustomobject]@{Method='Morningstar';Convention='Immediate R fade to r at P11 (lower-bound proxy)';Value=$MorningstarImmediateFadeValue;Effect=($MorningstarImmediateFadeValue-$CorrectedWeighted)} | Format-List
[pscustomobject]@{Method='VertexUno';Convention='5% fixed rate';Value=$VertexRateValue;Effect=($VertexRateValue-$CorrectedWeighted)} | Format-List
[pscustomobject]@{Method='VertexUno';Convention='then 1% terminal growth';Value=$VertexRateGrowthValue;Effect=($VertexRateGrowthValue-$VertexRateValue);IsolatedValue=$VertexGrowthValue} | Format-List

Write-Output 'FIRST-PERIOD CAPEX CHECK'
[decimal]$WeightedP1Capex = 0
foreach ($Case in $Cases) {
    [decimal]$CaseCapex = [decimal]$CorrectedResults[$Case.Id].Rows[0].Capex
    $WeightedP1Capex += [decimal]$Case.P * $CaseCapex
    [pscustomobject]@{Id=$Case.Id;P1Revenue=$CorrectedResults[$Case.Id].Rows[0].Revenue;P1Capex=$CaseCapex;P1CapexRatio=($CaseCapex/[decimal]$CorrectedResults[$Case.Id].Rows[0].Revenue)} | Format-List
}
Write-Output ('Weighted P1 capex: {0:N12}' -f $WeightedP1Capex)
