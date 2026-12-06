$ErrorActionPreference = 'Stop'

# BBWI compare-stage rebasing, gap decomposition, and outside-method bridge.
# USD millions except EPS and per-share values. All arithmetic uses [decimal].

$null = . .\04-refute-recompute.ps1

# Compare-stage primary-source corrections. The 202 million in the prior run
# was Q3's trailing weighted-average diluted count. The Q3 presentation guides
# Q4 diluted shares to about 199 million, consistent with 197.824759 million
# actual shares on 2026-11-13 plus dilution. The November dividend was declared
# after the 2026-10-31 balance sheet and must leave excess cash at valuation.
[decimal]$CorrectedShares = '199'
[decimal]$PostBalanceSheetDividend = $Dividend
[decimal]$CorrectedExcessAssets = $ExcessAssets - $PostBalanceSheetDividend
[decimal]$GoingConcernProbability = '0.95'

function Convert-GoingConcernValue([decimal]$OldPerShareValue) {
    return ($OldPerShareValue*$Shares-$PostBalanceSheetDividend)/$CorrectedShares
}
function Convert-WeightedValue([decimal]$OldWeightedValue) {
    return ($OldWeightedValue*$Shares-$GoingConcernProbability*$PostBalanceSheetDividend)/$CorrectedShares
}

# Known check: 25% of 200 must be 50.
[decimal]$Known = [decimal]'0.25' * [decimal]'200'
if ($Known -ne [decimal]'50') { throw 'Decimal arithmetic check failed.' }

# Post-Q3 consensus by quarter from Tradytics, crawled 2026-11-23.
# P1 is 2026-11-25 through 2027-11-24: 67/91 Q4 FY26, Q1-Q3 FY27,
# and 24/91 Q4 FY27. Net income is the provider's adjusted consensus.
[decimal]$Tail = [decimal]'67' / [decimal]'91'
[decimal]$Head = [decimal]'24' / [decimal]'91'
[decimal]$Q4Fy26Rev = '2660'; [decimal]$Q4Fy26Ni = '319.10'
[decimal]$Q1Fy27Rev = '1380'; [decimal]$Q1Fy27Ni = '61.94'
[decimal]$Q2Fy27Rev = '1520'; [decimal]$Q2Fy27Ni = '62.42'
[decimal]$Q3Fy27Rev = '1600'; [decimal]$Q3Fy27Ni = '52.39'
[decimal]$Q4Fy27Rev = '2700'; [decimal]$Q4Fy27Ni = '358.03'
[decimal]$ConsensusP1Rev = $Tail*$Q4Fy26Rev + $Q1Fy27Rev + $Q2Fy27Rev + $Q3Fy27Rev + $Head*$Q4Fy27Rev
[decimal]$ConsensusP1Ni = $Tail*$Q4Fy26Ni + $Q1Fy27Ni + $Q2Fy27Ni + $Q3Fy27Ni + $Head*$Q4Fy27Ni

# P2 uses current annual consensus for FY ending Jan. 2029 from QDD Research
# (revenue 7,378; EPS 3.02) and estimates its Q4 seasonality from FY ending
# Jan. 2028 (revenue 7,212; EPS 2.69; Q4 from Tradytics). This is a derived
# rebasing estimate because a full quarterly FY2028 consensus was unavailable.
[decimal]$ConsensusFy27Rev = '7212'
[decimal]$ConsensusFy27Ni = [decimal]'2.69' * $Shares
[decimal]$ConsensusFy28Rev = '7378'
[decimal]$ConsensusFy28Ni = [decimal]'3.02' * $Shares
[decimal]$Q4Fy28Rev = $ConsensusFy28Rev * ($Q4Fy27Rev / $ConsensusFy27Rev)
[decimal]$Q4Fy28Ni = $ConsensusFy28Ni * ($Q4Fy27Ni / $ConsensusFy27Ni)
[decimal]$ConsensusP2Rev = $ConsensusFy28Rev + $Tail*($Q4Fy27Rev-$Q4Fy28Rev)
[decimal]$ConsensusP2Ni = $ConsensusFy28Ni + $Tail*($Q4Fy27Ni-$Q4Fy28Ni)

# Model period values: include the 5% restructuring outcome at zero in the
# probability-weighted series. ID2 is the most likely outcome.
function Get-PeriodModel([int]$Period) {
    [decimal]$WeightedRev = [decimal]0
    [decimal]$WeightedNi = [decimal]0
    foreach ($Result in $Corrected) {
        $Case = $Cases | Where-Object Id -eq $Result.Id
        $WeightedRev += $Case.Probability * $Result.Rows[$Period-1].Revenue
        $WeightedNi += $Case.Probability * $Result.Rows[$Period-1].Ni
    }
    $Likely = $Corrected | Where-Object Id -eq 2
    return [pscustomobject]@{
        WeightedRev=$WeightedRev; WeightedNi=$WeightedNi
        LikelyRev=$Likely.Rows[$Period-1].Revenue; LikelyNi=$Likely.Rows[$Period-1].Ni
    }
}

$P1 = Get-PeriodModel 1
$P2 = Get-PeriodModel 2

# Gap decomposition versus ID2. The only quantified basis difference is
# income on excess assets, which consensus adjusted earnings retains but the
# owner-cash-flow model removes. Treasury yield is used as a disclosed proxy.
[decimal]$CashIncomeBasis = $CorrectedExcessAssets * $Treasury10Y * ([decimal]1-$TaxRate)
function Get-Gap([decimal]$ConsensusRev,[decimal]$ConsensusNi,[decimal]$ModelRev,[decimal]$ModelNi) {
    [decimal]$Gap = $ConsensusNi - $ModelNi
    [decimal]$ModelNetMargin = $ModelNi / $ModelRev
    [decimal]$Scale = ($ConsensusRev-$ModelRev) * $ModelNetMargin
    [decimal]$Margin = $Gap - $CashIncomeBasis - $Scale
    return [pscustomobject]@{Gap=$Gap;Basis=$CashIncomeBasis;Scale=$Scale;Margin=$Margin;Check=$Gap-$CashIncomeBasis-$Scale-$Margin}
}
$Gap1 = Get-Gap $ConsensusP1Rev $ConsensusP1Ni $P1.LikelyRev $P1.LikelyNi
$Gap2 = Get-Gap $ConsensusP2Rev $ConsensusP2Ni $P2.LikelyRev $P2.LikelyNi

# Morningstar bridge: change only the discount convention from the run's
# 9.33% cost of equity to its disclosed 8% WACC. Detailed FCFF schedules and
# the company-specific explicit/fade horizons are not public, so those steps
# cannot be recomputed. No-moat R=r already matches the corrected run.
[decimal]$MorningstarWacc = '0.08'
$AtMorningstarRate = @()
foreach ($Case in $Cases) {
    $AtMorningstarRate += Invoke-Recompute $Case $MorningstarWacc Corrected -CorrectCapex -CorrectTiming
}
[decimal]$WeightedAtMorningstarRate = Get-Weighted $AtMorningstarRate
[decimal]$FinalWeighted = Convert-WeightedValue $CorrectedWeighted
[decimal]$ShareOnlyWeighted = $CorrectedWeighted * $Shares / $CorrectedShares
[decimal]$WeightedAtMorningstarRateFinal = Convert-WeightedValue $WeightedAtMorningstarRate
[decimal]$RateBridgeEffect = $WeightedAtMorningstarRateFinal - $FinalWeighted

# StockTools automated DCF bridge. Its published numerical conventions are a
# 9% discount rate, 10-year explicit period, and 2.5% terminal growth. The
# run already uses 10 years. Recompute the other conventions independently;
# its 8% FCF-growth forecast and starting FCF basis cannot be mapped to the
# run's segment forecasts without the site's detailed cash-flow schedule.
[decimal]$StockToolsRate = '0.09'
$AtStockToolsRate = @()
$AtStockToolsG = @()
foreach ($Case in $Cases) {
    $AtStockToolsRate += Invoke-Recompute $Case $StockToolsRate Corrected -CorrectCapex -CorrectTiming
    [decimal]$OldG = $Case.G
    $Case.G = [decimal]'0.025'
    $AtStockToolsG += Invoke-Recompute $Case $R Corrected -CorrectCapex -CorrectTiming
    $Case.G = $OldG
}
[decimal]$WeightedAtStockToolsRate = Get-Weighted $AtStockToolsRate
[decimal]$WeightedAtStockToolsG = Get-Weighted $AtStockToolsG
[decimal]$WeightedAtStockToolsRateFinal = Convert-WeightedValue $WeightedAtStockToolsRate
[decimal]$WeightedAtStockToolsGFinal = Convert-WeightedValue $WeightedAtStockToolsG

# MCH's disclosed DCF convention uses 8.5% WACC and approximately 210 million
# diluted shares. Its five-year FCFF/8x-exit-multiple structure cannot be
# reached one convention at a time from the run's FCFE/perpetuity structure.
[decimal]$MchWacc = '0.085'
[decimal]$MchShares = '210'
$AtMchRate = @()
foreach ($Case in $Cases) {
    $AtMchRate += Invoke-Recompute $Case $MchWacc Corrected -CorrectCapex -CorrectTiming
}
[decimal]$WeightedAtMchRate = Get-Weighted $AtMchRate
[decimal]$WeightedAtMchRateFinal = Convert-WeightedValue $WeightedAtMchRate
[decimal]$AtMchShares = $FinalWeighted * $CorrectedShares / $MchShares

# Corrected outcome values and all four sensitivities.
$FinalOutcomes = @()
$FinalSens = @()
foreach ($Case in $Cases) {
    $BaseResult = $Corrected | Where-Object Id -eq $Case.Id
    $SensResult = $Sens | Where-Object Id -eq $Case.Id
    $FinalOutcomes += [pscustomobject]@{Id=$Case.Id;Before=$BaseResult.Value;AfterShares=($BaseResult.Value*$Shares/$CorrectedShares);Value=(Convert-GoingConcernValue $BaseResult.Value)}
    $FinalSens += [pscustomobject]@{
        Id=$Case.Id
        Minus=(Convert-GoingConcernValue $SensResult.Minus)
        Plus=(Convert-GoingConcernValue $SensResult.Plus)
        NoBorrow=(Convert-GoingConcernValue $SensResult.NoBorrow)
        Held=(Convert-GoingConcernValue $SensResult.Held)
    }
}

Write-Output "CHECK|known=$($Known.ToString('0.00'))|tail_plus_head=$(($Tail+$Head).ToString('0.000000'))|gap1=$(($Gap1.Check).ToString('0.000000'))|gap2=$(($Gap2.Check).ToString('0.000000'))"
Write-Output "CORRECTIONS|shares_before=$($Shares.ToString('0'))|shares_after=$($CorrectedShares.ToString('0'))|share_effect=$(($ShareOnlyWeighted-$CorrectedWeighted).ToString('0.0000'))|dividend=$($PostBalanceSheetDividend.ToString('0.000000'))|dividend_effect=$(($FinalWeighted-$ShareOnlyWeighted).ToString('0.0000'))|excess_after=$($CorrectedExcessAssets.ToString('0.000000'))|weighted_after=$($FinalWeighted.ToString('0.0000'))"
Write-Output "CONSENSUS|P1|revenue=$($ConsensusP1Rev.ToString('0.000'))|ni=$($ConsensusP1Ni.ToString('0.000'))|eps=$(($ConsensusP1Ni/$CorrectedShares).ToString('0.0000'))"
Write-Output "CONSENSUS|P2|revenue=$($ConsensusP2Rev.ToString('0.000'))|ni=$($ConsensusP2Ni.ToString('0.000'))|eps=$(($ConsensusP2Ni/$CorrectedShares).ToString('0.0000'))|estimated_q4rev=$($Q4Fy28Rev.ToString('0.000'))|estimated_q4ni=$($Q4Fy28Ni.ToString('0.000'))"
Write-Output "MODEL|P1|weighted_rev=$($P1.WeightedRev.ToString('0.000'))|weighted_ni=$($P1.WeightedNi.ToString('0.000'))|weighted_eps=$(($P1.WeightedNi/$CorrectedShares).ToString('0.0000'))|id2_rev=$($P1.LikelyRev.ToString('0.000'))|id2_ni=$($P1.LikelyNi.ToString('0.000'))|id2_eps=$(($P1.LikelyNi/$CorrectedShares).ToString('0.0000'))"
Write-Output "MODEL|P2|weighted_rev=$($P2.WeightedRev.ToString('0.000'))|weighted_ni=$($P2.WeightedNi.ToString('0.000'))|weighted_eps=$(($P2.WeightedNi/$CorrectedShares).ToString('0.0000'))|id2_rev=$($P2.LikelyRev.ToString('0.000'))|id2_ni=$($P2.LikelyNi.ToString('0.000'))|id2_eps=$(($P2.LikelyNi/$CorrectedShares).ToString('0.0000'))"
Write-Output "GAP|P1|total=$($Gap1.Gap.ToString('0.000'))|basis=$($Gap1.Basis.ToString('0.000'))|scale=$($Gap1.Scale.ToString('0.000'))|margin=$($Gap1.Margin.ToString('0.000'))"
Write-Output "GAP|P2|total=$($Gap2.Gap.ToString('0.000'))|basis=$($Gap2.Basis.ToString('0.000'))|scale=$($Gap2.Scale.ToString('0.000'))|margin=$($Gap2.Margin.ToString('0.000'))"
Write-Output "BRIDGE|base=$($FinalWeighted.ToString('0.0000'))|at_8pct=$($WeightedAtMorningstarRateFinal.ToString('0.0000'))|effect=$($RateBridgeEffect.ToString('0.0000'))|no_moat_effect=0.0000"
Write-Output "BRIDGE_STOCKTOOLS|at_9pct=$($WeightedAtStockToolsRateFinal.ToString('0.0000'))|rate_effect=$(($WeightedAtStockToolsRateFinal-$FinalWeighted).ToString('0.0000'))|at_g2_5=$($WeightedAtStockToolsGFinal.ToString('0.0000'))|g_effect=$(($WeightedAtStockToolsGFinal-$FinalWeighted).ToString('0.0000'))|horizon_effect=0.0000"
Write-Output "BRIDGE_MCH|at_8_5pct=$($WeightedAtMchRateFinal.ToString('0.0000'))|rate_effect=$(($WeightedAtMchRateFinal-$FinalWeighted).ToString('0.0000'))|at_210shares=$($AtMchShares.ToString('0.0000'))|share_effect=$(($AtMchShares-$FinalWeighted).ToString('0.0000'))"
foreach ($Item in $FinalOutcomes) { Write-Output "FINAL_OUTCOME|$($Item.Id)|before=$($Item.Before.ToString('0.0000'))|after_shares=$($Item.AfterShares.ToString('0.0000'))|value=$($Item.Value.ToString('0.0000'))" }
foreach ($Item in $FinalSens) { Write-Output "FINAL_SENS|$($Item.Id)|minus=$($Item.Minus.ToString('0.0000'))|plus=$($Item.Plus.ToString('0.0000'))|noborrow=$($Item.NoBorrow.ToString('0.0000'))|held=$($Item.Held.ToString('0.0000'))" }
