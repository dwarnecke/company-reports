$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Stage 5 comparison inputs. USD millions except per-share values and ratios.
# MarketScreener consensus, page observed November 20, 2026.
[decimal]$CompareConsensus2026Revenue = 5037
[decimal]$CompareConsensus2027Revenue = 5518
[decimal]$CompareConsensus2028Revenue = 6033
[decimal]$CompareConsensus2026Ebit = 410
[decimal]$CompareConsensus2027Ebit = 536
[decimal]$CompareConsensus2028Ebit = 608.5
[decimal]$CompareConsensus2026InterestExpense = 284.9
[decimal]$CompareConsensus2027InterestExpense = 308.6
[decimal]$CompareConsensus2028InterestExpense = 290.3
[decimal]$CompareConsensus2026Ebt = 140.2
[decimal]$CompareConsensus2027Ebt = 236.4
[decimal]$CompareConsensus2028Ebt = 310.9
[decimal]$CompareConsensus2026NetIncome = 106
[decimal]$CompareConsensus2027NetIncome = 165.2
[decimal]$CompareConsensus2028NetIncome = 205

# QDD normalized consensus, dated November 20, 2026.
[decimal]$CompareNormalized2026Revenue = 5060
[decimal]$CompareNormalized2027Revenue = 5465
[decimal]$CompareNormalized2028Revenue = 5955
[decimal]$CompareNormalized2026Eps = 5.14
[decimal]$CompareNormalized2027Eps = 5.88
[decimal]$CompareNormalized2028Eps = 6.91

# Calendar weights from the November 24, 2026 valuation date.
[decimal]$CompareP1CurrentWeight = 37 / 365
[decimal]$CompareP1NextWeight = 328 / 365
[decimal]$CompareP2CurrentWeight = 37 / 366
[decimal]$CompareP2NextWeight = 329 / 366

# Outside-method bridge inputs from MCH Analysis and Fundamentalytics.
[decimal]$CompareMchRate = 0.0900
[decimal]$CompareFundamentalyticsRate = 0.0850
[decimal]$CompareOutsideTerminalGrowth = 0.0250
[decimal]$CompareMchShares = 96
[decimal]$CompareMchTerminalMultiple = 8

# Required small known decimal check, before importing the independently rebuilt model.
[decimal]$CompareKnown = 100
$CompareKnown *= [decimal]1.10
$CompareKnown *= [decimal]1.10
if ($CompareKnown -ne [decimal]121) { throw "Known decimal check failed: $CompareKnown" }
Write-Output ('KNOWN CHECK: 100 x 1.10 x 1.10 = ' + $CompareKnown.ToString('0.00'))

# Reuse the independent model reconstruction, not the original model. Suppress its report output.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

function Compare-Blend {
    param([decimal]$Current, [decimal]$Next, [int]$Period)
    if ($Period -eq 1) { return ($Current * $CompareP1CurrentWeight) + ($Next * $CompareP1NextWeight) }
    if ($Period -eq 2) { return ($Current * $CompareP2CurrentWeight) + ($Next * $CompareP2NextWeight) }
    throw "Period must be 1 or 2."
}

function Compare-WeightedValue {
    param([hashtable]$Results)
    return ($Results.O1.PerShare * $Cases.O1.Probability) +
        ($Results.O2.PerShare * $Cases.O2.Probability) +
        ($Results.O3.PerShare * $Cases.O3.Probability)
}

function Compare-RunAtRate {
    param([decimal]$Rate)
    $Results = @{}
    foreach ($Id in @('O1','O2','O3')) {
        $Results[$Id] = Invoke-IndependentDcf -Id $Id -Case $Cases[$Id] -Rate $Rate -CorrectConvertibleTiming $true
    }
    return $Results
}

function Compare-FiveYearGordonValue {
    param([string]$Id, [hashtable]$Case, [decimal]$Rate)
    $Result = Invoke-IndependentDcf -Id $Id -Case $Case -Rate $Rate -CorrectConvertibleTiming $true
    $Year5 = $Result.Rows[4]
    [decimal]$Margin5 = $Year5.EBIT / $Year5.Revenue
    [decimal]$Year6Revenue = $Year5.Revenue * (1 + $TerminalGrowth)
    [decimal]$Year6Ebit = $Year6Revenue * $Margin5
    [decimal]$Year6Nopat = $Year6Ebit * (1 - [decimal]0.25)
    [decimal]$Year6Interest = $Year5.DebtEnd * $ContinuingDebtRate
    [decimal]$Year6Pretax = $Year6Ebit - $Year6Interest
    [decimal]$Year6Tax = if ($Year6Pretax -gt 0) { $Year6Pretax * [decimal]0.25 } else { 0 }
    [decimal]$Year6ConsolidatedNi = $Year6Pretax - $Year6Tax
    [decimal]$Year6Nci = if ($Year6ConsolidatedNi -gt 0) { $Year6ConsolidatedNi * $NciShare } else { 0 }
    [decimal]$Year6CommonNi = $Year6ConsolidatedNi - $Year6Nci
    [decimal]$R = if ($Case.HasMoat) { $Case.TerminalR } else { $Rate }
    [decimal]$Year6NetInvestment = ($TerminalGrowth / $R) * $Year6Nopat
    [decimal]$Year6Borrowing = $DebtShare * $Year6NetInvestment
    [decimal]$Year6OwnerCashFlow = $Year6CommonNi - $Year6NetInvestment + $Year6Borrowing
    [decimal]$TerminalValue = $Year6OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$DiscountFactor = 1
    for ($Index = 0; $Index -lt 5; $Index++) { $DiscountFactor /= 1 + $Rate }
    [decimal]$PvExplicit = ($Result.Rows | Select-Object -First 5 | Measure-Object -Property PresentValue -Sum).Sum
    [decimal]$Equity = $PvExplicit + ($TerminalValue * $DiscountFactor) + $CorrectedExcessAssets
    if ($Equity -lt 0) { $Equity = 0 }
    return $Equity / $Shares
}

function Compare-ExitMultipleValue {
    param([string]$Id, [hashtable]$Case, [decimal]$Rate, [decimal]$Multiple)
    $Result = Invoke-IndependentDcf -Id $Id -Case $Case -Rate $Rate -CorrectConvertibleTiming $true
    $Year10 = $Result.Rows[9]
    # Closest like-for-like convention: apply MCH's final-year FCF multiple to policy owner cash flow.
    [decimal]$TerminalValue = $Year10.OwnerCashFlow * $Multiple
    [decimal]$Equity = $Result.PvExplicit + ($TerminalValue * $Year10.DiscountFactor) + $CorrectedExcessAssets
    if ($Equity -lt 0) { $Equity = 0 }
    return $Equity / $Shares
}

$CompareBaseResults = Compare-RunAtRate -Rate $DiscountRate
[decimal]$CompareBaseWeighted = Compare-WeightedValue -Results $CompareBaseResults

# Consensus rebasing.
[decimal]$CompareConsensusP1Revenue = Compare-Blend $CompareConsensus2026Revenue $CompareConsensus2027Revenue 1
[decimal]$CompareConsensusP2Revenue = Compare-Blend $CompareConsensus2027Revenue $CompareConsensus2028Revenue 2
[decimal]$CompareConsensusP1Ni = Compare-Blend $CompareConsensus2026NetIncome $CompareConsensus2027NetIncome 1
[decimal]$CompareConsensusP2Ni = Compare-Blend $CompareConsensus2027NetIncome $CompareConsensus2028NetIncome 2
[decimal]$CompareConsensusP1Eps = $CompareConsensusP1Ni / $Shares
[decimal]$CompareConsensusP2Eps = $CompareConsensusP2Ni / $Shares

[decimal]$CompareNormalizedP1Revenue = Compare-Blend $CompareNormalized2026Revenue $CompareNormalized2027Revenue 1
[decimal]$CompareNormalizedP2Revenue = Compare-Blend $CompareNormalized2027Revenue $CompareNormalized2028Revenue 2
[decimal]$CompareNormalizedP1Eps = Compare-Blend $CompareNormalized2026Eps $CompareNormalized2027Eps 1
[decimal]$CompareNormalizedP2Eps = Compare-Blend $CompareNormalized2027Eps $CompareNormalized2028Eps 2
[decimal]$CompareNormalizedP1Ni = $CompareNormalizedP1Eps * $Shares
[decimal]$CompareNormalizedP2Ni = $CompareNormalizedP2Eps * $Shares

[decimal]$CompareWeightedP1Revenue = 0
[decimal]$CompareWeightedP1Ni = 0
[decimal]$CompareWeightedP2Revenue = 0
[decimal]$CompareWeightedP2Ni = 0
foreach ($Id in @('O1','O2','O3')) {
    $CompareWeightedP1Revenue += $CompareBaseResults[$Id].Rows[0].Revenue * $Cases[$Id].Probability
    $CompareWeightedP1Ni += $CompareBaseResults[$Id].Rows[0].CommonNI * $Cases[$Id].Probability
    $CompareWeightedP2Revenue += $CompareBaseResults[$Id].Rows[1].Revenue * $Cases[$Id].Probability
    $CompareWeightedP2Ni += $CompareBaseResults[$Id].Rows[1].CommonNI * $Cases[$Id].Probability
}
[decimal]$CompareWeightedP1Eps = $CompareWeightedP1Ni / $Shares
[decimal]$CompareWeightedP2Eps = $CompareWeightedP2Ni / $Shares

$CompareO2P1 = $CompareBaseResults.O2.Rows[0]
$CompareO2P2 = $CompareBaseResults.O2.Rows[1]
[decimal]$CompareO2P1Eps = $CompareO2P1.CommonNI / $Shares
[decimal]$CompareO2P2Eps = $CompareO2P2.CommonNI / $Shares

# Net other/non-operating pretax income implied by outside EBIT, interest, and EBT.
[decimal]$CompareOther2026 = $CompareConsensus2026Ebt - $CompareConsensus2026Ebit + $CompareConsensus2026InterestExpense
[decimal]$CompareOther2027 = $CompareConsensus2027Ebt - $CompareConsensus2027Ebit + $CompareConsensus2027InterestExpense
[decimal]$CompareOther2028 = $CompareConsensus2028Ebt - $CompareConsensus2028Ebit + $CompareConsensus2028InterestExpense
[decimal]$CompareP1Basis = (Compare-Blend $CompareOther2026 $CompareOther2027 1) * (1 - $Cases.O2.Tax[0])
[decimal]$CompareP2Basis = (Compare-Blend $CompareOther2027 $CompareOther2028 2) * (1 - $Cases.O2.Tax[1])
[decimal]$CompareP1Gap = $CompareConsensusP1Ni - $CompareO2P1.CommonNI
[decimal]$CompareP2Gap = $CompareConsensusP2Ni - $CompareO2P2.CommonNI
[decimal]$CompareP1Scale = ($CompareConsensusP1Revenue - $CompareO2P1.Revenue) * ($CompareO2P1.CommonNI / $CompareO2P1.Revenue)
[decimal]$CompareP2Scale = ($CompareConsensusP2Revenue - $CompareO2P2.Revenue) * ($CompareO2P2.CommonNI / $CompareO2P2.Revenue)
[decimal]$CompareP1Margin = $CompareP1Gap - $CompareP1Basis - $CompareP1Scale
[decimal]$CompareP2Margin = $CompareP2Gap - $CompareP2Basis - $CompareP2Scale
if (($CompareP1Basis + $CompareP1Scale + $CompareP1Margin) -ne $CompareP1Gap) { throw 'P1 gap does not add.' }
if (($CompareP2Basis + $CompareP2Scale + $CompareP2Margin) -ne $CompareP2Gap) { throw 'P2 gap does not add.' }

# One-convention-at-a-time bridges. O4 remains zero in every bridge.
$CompareMchRateResults = Compare-RunAtRate -Rate $CompareMchRate
[decimal]$CompareMchRateWeighted = Compare-WeightedValue -Results $CompareMchRateResults
$CompareFundRateResults = Compare-RunAtRate -Rate $CompareFundamentalyticsRate
[decimal]$CompareFundRateWeighted = Compare-WeightedValue -Results $CompareFundRateResults

[decimal]$CompareOriginalGrowth = $TerminalGrowth
$TerminalGrowth = $CompareOutsideTerminalGrowth
$CompareLowerGrowthResults = Compare-RunAtRate -Rate $DiscountRate
[decimal]$CompareLowerGrowthWeighted = Compare-WeightedValue -Results $CompareLowerGrowthResults
$TerminalGrowth = $CompareOriginalGrowth

[decimal]$CompareOriginalShares = $Shares
$Shares = $CompareMchShares
$CompareMoreSharesResults = Compare-RunAtRate -Rate $DiscountRate
[decimal]$CompareMoreSharesWeighted = Compare-WeightedValue -Results $CompareMoreSharesResults
$Shares = $CompareOriginalShares

[decimal]$CompareFiveYearWeighted = 0
[decimal]$CompareExitMultipleWeighted = 0
foreach ($Id in @('O1','O2','O3')) {
    $CompareFiveYearWeighted += (Compare-FiveYearGordonValue -Id $Id -Case $Cases[$Id] -Rate $DiscountRate) * $Cases[$Id].Probability
    $CompareExitMultipleWeighted += (Compare-ExitMultipleValue -Id $Id -Case $Cases[$Id] -Rate $DiscountRate -Multiple $CompareMchTerminalMultiple) * $Cases[$Id].Probability
}

function Compare-PrintSeries([string]$Label, [decimal]$P1Revenue, [decimal]$P1Ni, [decimal]$P1Eps, [decimal]$P2Revenue, [decimal]$P2Ni, [decimal]$P2Eps) {
    Write-Output ($Label + '|P1|' + $P1Revenue.ToString('0.00') + '|' + $P1Ni.ToString('0.00') + '|' + $P1Eps.ToString('0.00'))
    Write-Output ($Label + '|P2|' + $P2Revenue.ToString('0.00') + '|' + $P2Ni.ToString('0.00') + '|' + $P2Eps.ToString('0.00'))
}

Write-Output ''
Write-Output 'CONSENSUS: Series|Period|Revenue|Net income|EPS'
Compare-PrintSeries 'Outside GAAP consensus' $CompareConsensusP1Revenue $CompareConsensusP1Ni $CompareConsensusP1Eps $CompareConsensusP2Revenue $CompareConsensusP2Ni $CompareConsensusP2Eps
Compare-PrintSeries 'Outside normalized consensus' $CompareNormalizedP1Revenue $CompareNormalizedP1Ni $CompareNormalizedP1Eps $CompareNormalizedP2Revenue $CompareNormalizedP2Ni $CompareNormalizedP2Eps
Compare-PrintSeries 'Probability-weighted model' $CompareWeightedP1Revenue $CompareWeightedP1Ni $CompareWeightedP1Eps $CompareWeightedP2Revenue $CompareWeightedP2Ni $CompareWeightedP2Eps
Compare-PrintSeries 'O2 most likely' $CompareO2P1.Revenue $CompareO2P1.CommonNI $CompareO2P1Eps $CompareO2P2.Revenue $CompareO2P2.CommonNI $CompareO2P2Eps

Write-Output ''
Write-Output 'GAPS: Period|NI gap|Basis|Scale|Margin'
Write-Output ('P1|' + $CompareP1Gap.ToString('0.00') + '|' + $CompareP1Basis.ToString('0.00') + '|' + $CompareP1Scale.ToString('0.00') + '|' + $CompareP1Margin.ToString('0.00'))
Write-Output ('P2|' + $CompareP2Gap.ToString('0.00') + '|' + $CompareP2Basis.ToString('0.00') + '|' + $CompareP2Scale.ToString('0.00') + '|' + $CompareP2Margin.ToString('0.00'))

Write-Output ''
Write-Output ('BRIDGE BASE|' + $CompareBaseWeighted.ToString('0.00'))
Write-Output ('MCH rate 9.0%|' + $CompareMchRateWeighted.ToString('0.00') + '|effect=' + ($CompareMchRateWeighted - $CompareBaseWeighted).ToString('+0.00;-0.00;0.00'))
Write-Output ('Fundamentalytics firm rate mechanically used as equity rate 8.5%|' + $CompareFundRateWeighted.ToString('0.00') + '|effect=' + ($CompareFundRateWeighted - $CompareBaseWeighted).ToString('+0.00;-0.00;0.00'))
Write-Output ('Terminal g 2.5%|' + $CompareLowerGrowthWeighted.ToString('0.00') + '|effect=' + ($CompareLowerGrowthWeighted - $CompareBaseWeighted).ToString('+0.00;-0.00;0.00'))
Write-Output ('Shares 96m|' + $CompareMoreSharesWeighted.ToString('0.00') + '|effect=' + ($CompareMoreSharesWeighted - $CompareBaseWeighted).ToString('+0.00;-0.00;0.00'))
Write-Output ('Five-year explicit horizon, run Gordon mechanics|' + $CompareFiveYearWeighted.ToString('0.00') + '|effect=' + ($CompareFiveYearWeighted - $CompareBaseWeighted).ToString('+0.00;-0.00;0.00'))
Write-Output ('8x period-10 owner-CF terminal|' + $CompareExitMultipleWeighted.ToString('0.00') + '|effect=' + ($CompareExitMultipleWeighted - $CompareBaseWeighted).ToString('+0.00;-0.00;0.00'))
