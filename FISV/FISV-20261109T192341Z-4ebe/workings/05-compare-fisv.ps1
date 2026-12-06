$ErrorActionPreference = 'Stop'

# Fiserv (FISV) Stage Compare. Currency is USD millions except per-share data.
# Valuation date: 2026-11-09. All material arithmetic uses [decimal].

[decimal]$compareKnown = ([decimal]7 + [decimal]5) / [decimal]4
if ($compareKnown -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }

# Import the independently rebuilt and corrected Refute schedules. Suppress its
# printed report while retaining the schedules, probabilities, and functions.
$refuteNoise = . (Join-Path $PSScriptRoot '04-refute-independent-dcf.ps1')

# Outside consensus snapshot: Tenet Investing, consensus as of 2026-11-06.
# Revenue is Street/adjusted revenue; EPS is Street-basis adjusted EPS.
# FY26-FY28 annual revenue is rounded to the displayed $0.1 billion, so the
# rebased revenue diagnostic inherits +/- $50 million per annual input.
[decimal]$fy2026ConsensusAdjustedRevenue = 19500
[decimal]$fy2027ConsensusAdjustedRevenue = 20200
[decimal]$fy2028ConsensusAdjustedRevenue = 20900
[decimal]$fy2026ConsensusAdjustedEps = [decimal]'7.27'
[decimal]$fy2027ConsensusAdjustedEps = [decimal]'7.96'
[decimal]$fy2028ConsensusAdjustedEps = [decimal]'8.98'

# Primary filing facts for the nine months ended 2026-09-30.
[decimal]$nineMonthAdjustedRevenue = 14490
[decimal]$nineMonthAdjustedNetIncome = 2876

# Match the model's period timing convention: 53/92 of Q4 2026 remains after
# the valuation date; P1 also contains 0.75 + 39/368 of FY2027. P2 contains
# the other 53/368 of FY2027 and the same fraction of FY2028.
[decimal]$remainingQ4Factor = [decimal]53 / [decimal]92
[decimal]$firstFollowingYearFactor = [decimal]'0.75' + ([decimal]39 / [decimal]368)
[decimal]$followingYearRemainder = [decimal]1 - $firstFollowingYearFactor

[decimal]$fy2026ConsensusAdjustedNetIncome = $fy2026ConsensusAdjustedEps * $shares
[decimal]$fy2027ConsensusAdjustedNetIncome = $fy2027ConsensusAdjustedEps * $shares
[decimal]$fy2028ConsensusAdjustedNetIncome = $fy2028ConsensusAdjustedEps * $shares

[decimal]$p1ConsensusAdjustedRevenue = `
    (($fy2026ConsensusAdjustedRevenue - $nineMonthAdjustedRevenue) * $remainingQ4Factor) + `
    ($fy2027ConsensusAdjustedRevenue * $firstFollowingYearFactor)
[decimal]$p2ConsensusAdjustedRevenue = `
    ($fy2027ConsensusAdjustedRevenue * $followingYearRemainder) + `
    ($fy2028ConsensusAdjustedRevenue * $firstFollowingYearFactor)

[decimal]$p1ConsensusAdjustedNetIncome = `
    (($fy2026ConsensusAdjustedNetIncome - $nineMonthAdjustedNetIncome) * $remainingQ4Factor) + `
    ($fy2027ConsensusAdjustedNetIncome * $firstFollowingYearFactor)
[decimal]$p2ConsensusAdjustedNetIncome = `
    ($fy2027ConsensusAdjustedNetIncome * $followingYearRemainder) + `
    ($fy2028ConsensusAdjustedNetIncome * $firstFollowingYearFactor)

# Model comparisons. Add the probability-weighted modeled Corporate and Other
# pass-through revenue to Street adjusted revenue to make revenue comparable to
# the schedules' GAAP revenue. Earnings remain explicitly Street adjusted versus
# model GAAP because no forward GAAP consensus is published.
$comparisonRows = @()
$gapRows = @()
foreach ($index in 0..1) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNetIncome = 0
    [decimal]$weightedCorporateRevenue = 0
    foreach ($result in $auditResults) {
        [decimal]$probability = $probabilities[$result.Id]
        $weightedRevenue += $probability * $result.Rows[$index].Revenue
        $weightedNetIncome += $probability * $result.Rows[$index].NetIncome
        $weightedCorporateRevenue += $probability * $result.Rows[$index].CRevenue
    }

    $e3Result = $auditResults | Where-Object { $_.Id -eq 'E3' }
    $e3Row = $e3Result.Rows[$index]
    [decimal]$consensusAdjustedRevenue = $(if ($index -eq 0) { $p1ConsensusAdjustedRevenue } else { $p2ConsensusAdjustedRevenue })
    [decimal]$consensusAdjustedNetIncome = $(if ($index -eq 0) { $p1ConsensusAdjustedNetIncome } else { $p2ConsensusAdjustedNetIncome })
    [decimal]$consensusGaapComparableRevenue = $consensusAdjustedRevenue + $weightedCorporateRevenue

    $comparisonRows += [pscustomobject]@{
        Period = $index + 1
        ConsensusAdjustedRevenue = $consensusAdjustedRevenue
        ConsensusCorporateRebase = $weightedCorporateRevenue
        ConsensusRevenue = $consensusGaapComparableRevenue
        ConsensusNetIncome = $consensusAdjustedNetIncome
        ConsensusEps = $consensusAdjustedNetIncome / $shares
        WeightedRevenue = $weightedRevenue
        WeightedNetIncome = $weightedNetIncome
        WeightedEps = $weightedNetIncome / $shares
        E3Revenue = $e3Row.Revenue
        E3NetIncome = $e3Row.NetIncome
        E3Eps = $e3Row.NetIncome / $shares
    }

    # Gap is consensus adjusted NI less E3 GAAP NI. The only forward basis item
    # that can be estimated from primary evidence is acquired-intangible
    # amortization: Q3 2026 $297m annualized, after E3's 22% tax rate. Other
    # exclusions are not forecast by Fiserv, so the residual is not a clean
    # operating-margin discrepancy.
    [decimal]$netIncomeGap = $consensusAdjustedNetIncome - $e3Row.NetIncome
    [decimal]$identifiedBasisEstimate = [decimal]297 * [decimal]4 * ([decimal]1 - [decimal]'0.22')
    [decimal]$e3NetMargin = $e3Row.NetIncome / $e3Row.Revenue
    [decimal]$scaleEffect = ($consensusGaapComparableRevenue - $e3Row.Revenue) * $e3NetMargin
    [decimal]$marginAndUnquantifiedBasis = $netIncomeGap - $identifiedBasisEstimate - $scaleEffect
    if (($identifiedBasisEstimate + $scaleEffect + $marginAndUnquantifiedBasis) -ne $netIncomeGap) {
        throw "P$($index + 1) gap bridge failed."
    }
    $gapRows += [pscustomobject]@{
        Period = $index + 1
        Gap = $netIncomeGap
        BasisEstimate = $identifiedBasisEstimate
        Scale = $scaleEffect
        MarginAndUnquantifiedBasis = $marginAndUnquantifiedBasis
    }
}

# Morningstar's latest accessible method-disclosed report is dated 2025-03-03
# and therefore stale. These are one-convention-at-a-time diagnostics only.
[decimal]$baseRate = $r
[decimal]$baseWeightedValue = $correctedWeighted
$r = [decimal]'0.075'
[decimal]$morningstarEquityRateWeightedValue = 0
foreach ($config in $outcomes) {
    $rateResult = Rebuild-AuditOutcome -Config $config
    $morningstarEquityRateWeightedValue += $probabilities[$config.Id] * $rateResult.CorrectedValue
}
$r = $baseRate
[decimal]$morningstarEquityRateEffect = $morningstarEquityRateWeightedValue - $baseWeightedValue

[decimal]$morningstarProjectedShares = 556
[decimal]$morningstarShareOnlyValue = $baseWeightedValue * $shares / $morningstarProjectedShares
[decimal]$morningstarShareEffect = $morningstarShareOnlyValue - $baseWeightedValue

# Moving the label for perpetuity from P10 to P15 while preserving the same
# exact rolled cash flows only splits one present-value series into two pieces.
[decimal]$pureHorizonShiftValue = $baseWeightedValue
[decimal]$pureHorizonShiftEffect = $pureHorizonShiftValue - $baseWeightedValue

Write-Output ('DECIMAL_TEST={0}' -f $compareKnown)
Write-Output ('TIMING remainingQ4={0}; firstFollowingYear={1}; remainder={2}' -f $remainingQ4Factor,$firstFollowingYearFactor,$followingYearRemainder)
Write-Output ('ANNUAL_CONSENSUS|YEAR|ADJ_REVENUE|ADJ_EPS|NI_ON_RUN_SHARES')
Write-Output ('FY26|{0}|{1}|{2}' -f $fy2026ConsensusAdjustedRevenue,$fy2026ConsensusAdjustedEps,$fy2026ConsensusAdjustedNetIncome)
Write-Output ('FY27|{0}|{1}|{2}' -f $fy2027ConsensusAdjustedRevenue,$fy2027ConsensusAdjustedEps,$fy2027ConsensusAdjustedNetIncome)
Write-Output ('FY28|{0}|{1}|{2}' -f $fy2028ConsensusAdjustedRevenue,$fy2028ConsensusAdjustedEps,$fy2028ConsensusAdjustedNetIncome)
Write-Output ('CONSENSUS|P|ADJ_REVENUE|CORPORATE_REBASE|GAAP_COMPARABLE_REVENUE|ADJ_NI|ADJ_EPS|WEIGHTED_REVENUE|WEIGHTED_GAAP_NI|WEIGHTED_GAAP_EPS|E3_REVENUE|E3_GAAP_NI|E3_GAAP_EPS')
foreach ($row in $comparisonRows) {
    Write-Output ('P{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}' -f $row.Period,$row.ConsensusAdjustedRevenue,$row.ConsensusCorporateRebase,$row.ConsensusRevenue,$row.ConsensusNetIncome,$row.ConsensusEps,$row.WeightedRevenue,$row.WeightedNetIncome,$row.WeightedEps,$row.E3Revenue,$row.E3NetIncome,$row.E3Eps)
}
Write-Output ('GAPS|P|NET_INCOME_GAP|IDENTIFIED_BASIS_ESTIMATE|SCALE|MARGIN_AND_UNQUANTIFIED_BASIS')
foreach ($row in $gapRows) {
    Write-Output ('P{0}|{1}|{2}|{3}|{4}' -f $row.Period,$row.Gap,$row.BasisEstimate,$row.Scale,$row.MarginAndUnquantifiedBasis)
}
Write-Output ('BRIDGE base={0}; rate75={1}; rateEffect={2}; shares556={3}; shareEffect={4}; horizon15={5}; horizonEffect={6}' -f $baseWeightedValue,$morningstarEquityRateWeightedValue,$morningstarEquityRateEffect,$morningstarShareOnlyValue,$morningstarShareEffect,$pureHorizonShiftValue,$pureHorizonShiftEffect)
