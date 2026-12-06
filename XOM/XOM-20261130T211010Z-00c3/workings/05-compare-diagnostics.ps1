$ErrorActionPreference = 'Stop'

# November 30, 2026. Money and share counts are in billions except per-share values.
# Refute-stage constants and corrected annual CSVs, excluding the restructuring case.
$rate = 0.0934d
$shares = 4.119876444d
$excess = 6.071165824d
$openingDebt = 32.594443d
$openingOperatingCash = 5d
$lendingShare = 34.359d / 299.726d
$debtRate = 0.05d
$interestTaxShield = 0.25d
$minorityAllocation = 0.035d
$cases = @'
ID,Probability,G,R
A,0.60,0.0225,0.11
B,0.10,0.0225,0.11
C,0.15,0.0175,0.11
D,0.06,0.0150,0.0934
E,0.08,0.0150,0.11
F,0.01,,
'@ | ConvertFrom-Csv
$recoveryPerShare = 0d
$expectedRefuteValue = 106.046593505570791d

# MarketScreener, Projected Income Statement and Forecast Financial Ratios.
# Q4 2028 is unavailable. FY2028/12 is the December stub in period 2.
$consensus = @'
Year,AnnualRevenue,AnnualNetIncome,AnnualEPS,Q4Revenue,Q4NetIncome
2026,436.265,52.395,12.83,124.936,16.319
2027,436.430,51.665,12.84,104.266,13.059
2028,412.092,44.901,11.37,,
'@ | ConvertFrom-Csv
# Bulios Fair Price Index, dated November 5 XOM report and valuation methodology.
$fpiTargetWeight = 0.20d
$fpiMeanTarget = 170.11d
# Fundamentalytics, November 11, Valuation models and Cash-flow model.
$fundamentalyticsRate = 0.085d
$fundamentalyticsTerminalGrowth = 0.025d
$fundamentalyticsFadeStartsAfter = 5

function Get-DiscountFactor([decimal]$discountRate, [int]$period) {
    $denominator = 1d
    for ($year = 1; $year -le $period; $year++) {
        $denominator *= 1d + $discountRate
    }
    return 1d / $denominator
}

$testInvestment = 50d * 0.02d / 0.10d
if ((Get-DiscountFactor 0.10d 2) * 121d -ne 100d -or $testInvestment -ne 10d) {
    throw 'Known calculation failed.'
}
$probabilitySum = 0d
foreach ($case in $cases) { $probabilitySum += [decimal]$case.Probability }
if ($probabilitySum -ne 1d) { throw 'Probabilities do not sum to one.' }

$schedules = @{}
foreach ($case in $cases) {
    if ($case.ID -eq 'F') { continue }
    $path = Join-Path $PSScriptRoot ("04-refute-{0}-annual.csv" -f $case.ID)
    $schedules[$case.ID] = @(Import-Csv -LiteralPath $path)
    if ($schedules[$case.ID].Count -ne 10) { throw "Invalid schedule for $($case.ID)." }
}

foreach ($index in 0..1) {
    $old = $consensus[$index]
    $new = $consensus[$index + 1]
    $oldDecemberRevenue = [decimal]$old.Q4Revenue / 3d
    $oldDecemberIncome = [decimal]$old.Q4NetIncome / 3d
    $newDecemberRevenue = [decimal]$new.AnnualRevenue / 12d
    $newDecemberIncome = [decimal]$new.AnnualNetIncome / 12d
    if ($new.Q4Revenue) {
        $newDecemberRevenue = [decimal]$new.Q4Revenue / 3d
        $newDecemberIncome = [decimal]$new.Q4NetIncome / 3d
    }
    $revenue = [decimal]$new.AnnualRevenue - $newDecemberRevenue + $oldDecemberRevenue
    $income = [decimal]$new.AnnualNetIncome - $newDecemberIncome + $oldDecemberIncome

    $weightedSales = 0d
    $weightedIncome = 0d
    $weightedAffiliate = 0d
    foreach ($case in $cases) {
        if ($case.ID -eq 'F') { continue }
        $row = $schedules[$case.ID][$index]
        $probability = [decimal]$case.Probability
        $affiliate = [decimal]$row.NOPAT - ([decimal]$row.EBIT - [decimal]$row.OperatingTax) * (1d - $minorityAllocation)
        $weightedSales += $probability * [decimal]$row.Sales
        $weightedAffiliate += $probability * $affiliate
        $weightedIncome += $probability * [decimal]$row.NI
    }
    $mostLikely = $schedules['A'][$index]
    $caseSales = [decimal]$mostLikely.Sales
    $caseIncome = [decimal]$mostLikely.NI
    $caseAffiliate = [decimal]$mostLikely.NOPAT -
        ([decimal]$mostLikely.EBIT - [decimal]$mostLikely.OperatingTax) * (1d - $minorityAllocation)

    # Sales-only scale and net-income basis cannot be separated from the public data.
    # This diagnostic uses the broader modeled revenue denominator including affiliates.
    $broadCaseRevenue = $caseSales + $caseAffiliate
    $broadScale = ($revenue - $broadCaseRevenue) * ($caseIncome / $broadCaseRevenue)
    $gap = $income - $caseIncome

    [pscustomobject]@{
        Period = $index + 1
        ConsensusRevenue = $revenue; ConsensusNI = $income; ConsensusEPS = $income / $shares
        WeightedSales = $weightedSales; WeightedNI = $weightedIncome; WeightedEPS = $weightedIncome / $shares
        WeightedBroadRevenue = $weightedSales + $weightedAffiliate
        ASales = $caseSales; ANetIncome = $caseIncome; AEPS = $caseIncome / $shares
        AAffiliate = $caseAffiliate; ABroadRevenue = $broadCaseRevenue
        A_NetIncomeMarginOnBroadRevenue = $caseIncome / $broadCaseRevenue
        NetIncomeGap = $gap; BroadScaleDiagnostic = $broadScale
        BasisAndMarginResidual = $gap - $broadScale
        AnnualDecemberProxyRevenue = $oldDecemberRevenue + [decimal]$new.AnnualRevenue * 11d / 12d
        AnnualDecemberProxyNI = $oldDecemberIncome + [decimal]$new.AnnualNetIncome * 11d / 12d
    } | ConvertTo-Json -Compress
}

function Get-BridgeCases([bool]$enterpriseCashFlow, [decimal]$discountRate, [bool]$returnEqualsRate,
    [decimal]$growthOverride = -1d, [bool]$cashFlowFade = $false, [bool]$cashFlowTerminal = $false,
    [decimal]$incrementalCash = 0d) {
    foreach ($case in $cases) {
        $probability = [decimal]$case.Probability
        if ($case.ID -eq 'F') {
            [pscustomobject]@{ ID = $case.ID; Probability = $probability; Value = $recoveryPerShare }
            continue
        }
        $years = $schedules[$case.ID]
        $g = [decimal]$case.G
        if ($growthOverride -ge 0d) { $g = $growthOverride }
        $terminalReturn = [decimal]$case.R
        if ($returnEqualsRate) { $terminalReturn = $discountRate }
        $discountedInterim = 0d
        $previousCashFlow = 0d
        $preFadeCashGrowth = 0d
        for ($period = 1; $period -le $years.Count; $period++) {
            $row = $years[$period - 1]
            $cashFlow = [decimal]$row.OwnerCash
            if ($enterpriseCashFlow) { $cashFlow = [decimal]$row.NOPAT - [decimal]$row.NetInvestment }
            if ($cashFlowFade -and $period -eq $fundamentalyticsFadeStartsAfter) {
                $preFadeCashGrowth = $cashFlow / $previousCashFlow - 1d
            }
            if ($cashFlowFade -and $period -gt $fundamentalyticsFadeStartsAfter) {
                $weight = [decimal]($period - $fundamentalyticsFadeStartsAfter) /
                    [decimal]($years.Count - $fundamentalyticsFadeStartsAfter)
                $cashFlow = $previousCashFlow * (1d + (1d - $weight) * $preFadeCashGrowth + $weight * $g)
            }
            $discountedInterim += $cashFlow * (Get-DiscountFactor $discountRate $period)
            $previousCashFlow = $cashFlow
        }
        $last = $years[-1]
        $nextNOPAT = [decimal]$last.NOPAT * (1d + $g)
        $investment = $nextNOPAT * $g / $terminalReturn
        $nextCash = $nextNOPAT - $investment
        $openingAdjustment = $excess + $incrementalCash
        if ($enterpriseCashFlow) {
            $openingAdjustment -= $openingDebt
        } else {
            $nextCash += $lendingShare * $investment - [decimal]$last.Debt * $debtRate * (1d - $interestTaxShield)
        }
        if ($cashFlowTerminal) { $nextCash = $previousCashFlow * (1d + $g) }
        $discountedTerminal = $nextCash / ($discountRate - $g) * (Get-DiscountFactor $discountRate $years.Count)
        $equityValue = ($discountedInterim + $discountedTerminal + $openingAdjustment) / $shares
        if ($equityValue -lt 0d) { $equityValue = 0d }
        [pscustomobject]@{ ID = $case.ID; Probability = $probability; Value = $equityValue }
    }
}

function Get-WeightedValue($caseValues) {
    $weighted = 0d
    foreach ($case in $caseValues) { $weighted += $case.Probability * $case.Value }
    return $weighted
}

$baseCases = @(Get-BridgeCases $false $rate $false)
$base = Get-WeightedValue $baseCases
if ([math]::Abs($base - $expectedRefuteValue) -gt 0.000001d) { throw 'Refute baseline failed to reproduce.' }

$enterprise = Get-WeightedValue @(Get-BridgeCases $true $rate $false)
# An internal value-weight proxy using the model's book financing share.
# Use only to illustrate changing the rate convention, never as either publisher's WACC.
$internalWacc = (1d - $lendingShare) * $rate + $lendingShare * $debtRate * (1d - $interestTaxShield)
$waccStep = Get-WeightedValue @(Get-BridgeCases $true $internalWacc $false)
$perpetuityStep = Get-WeightedValue @(Get-BridgeCases $true $internalWacc $true)
$fundamentalyticsRateStep = Get-WeightedValue @(Get-BridgeCases $true $fundamentalyticsRate $false)
$fundamentalyticsGrowthStep = Get-WeightedValue @(
    Get-BridgeCases $true $fundamentalyticsRate $false $fundamentalyticsTerminalGrowth
)
$fundamentalyticsFadeStep = Get-WeightedValue @(
    Get-BridgeCases $true $fundamentalyticsRate $false $fundamentalyticsTerminalGrowth $true
)
$fundamentalyticsTerminalStep = Get-WeightedValue @(
    Get-BridgeCases $true $fundamentalyticsRate $false $fundamentalyticsTerminalGrowth $true $true
)
$fundamentalyticsCashStep = Get-WeightedValue @(
    Get-BridgeCases $true $fundamentalyticsRate $false $fundamentalyticsTerminalGrowth $true $true $openingOperatingCash
)

# Diagnostic after the FPI DCF comparison. The external target is never a DCF input.
$fpiPartialBlend = (1d - $fpiTargetWeight) * $waccStep + $fpiTargetWeight * $fpiMeanTarget
$probabilityToMedian = 0d
foreach ($case in ($baseCases | Sort-Object -Property Value)) {
    $probabilityToMedian += $case.Probability
    if ($probabilityToMedian -ge 0.50d) { $median = $case.Value; break }
}

[pscustomobject]@{
    Base = $base
    EnterpriseCashFlow = $enterprise; EnterpriseEffect = $enterprise - $base
    InternalWacc = $internalWacc; WaccStep = $waccStep; WaccEffect = $waccStep - $enterprise
    NeutralReturnStep = $perpetuityStep; NeutralReturnEffect = $perpetuityStep - $waccStep
    FundamentalyticsRateStep = $fundamentalyticsRateStep
    FundamentalyticsRateEffect = $fundamentalyticsRateStep - $enterprise
    FundamentalyticsGrowthStep = $fundamentalyticsGrowthStep
    FundamentalyticsGrowthEffect = $fundamentalyticsGrowthStep - $fundamentalyticsRateStep
    FundamentalyticsFadeStep = $fundamentalyticsFadeStep
    FundamentalyticsFadeEffect = $fundamentalyticsFadeStep - $fundamentalyticsGrowthStep
    FundamentalyticsTerminalStep = $fundamentalyticsTerminalStep
    FundamentalyticsTerminalEffect = $fundamentalyticsTerminalStep - $fundamentalyticsFadeStep
    FundamentalyticsCashStep = $fundamentalyticsCashStep
    FundamentalyticsCashEffect = $fundamentalyticsCashStep - $fundamentalyticsTerminalStep
    FpiPartialBlend = $fpiPartialBlend; FpiTargetEffect = $fpiPartialBlend - $waccStep
    WeightedMedian = $median; WeightedMedianEffect = $median - $base
    CaseValues = $baseCases
} | ConvertTo-Json -Depth 5

