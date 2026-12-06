# DUOL stage 05: consensus rebase, net-income gap, and outside-method bridges
# USD millions except per-share values. All arithmetic is [decimal].
# Discount factors are built by repeated multiplication; [math]::Pow is not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------------- Inputs ----------------
[decimal]$ConsensusFY26Revenue = 1222d   # S&P Global consensus via Simply Wall St, 2026-11-15
[decimal]$ConsensusFY27Revenue = 1395d
[decimal]$ConsensusFY28Revenue = 1617d
[decimal]$ConsensusFY26NI = 137d
[decimal]$ConsensusFY27NI = 176d
[decimal]$ConsensusFY28NI = 233d
[decimal]$NineMonthFY26Revenue = 899.428d # DUOL Q3 2026 Form 10-Q
[decimal]$NineMonthFY26NI = 103.783d
[decimal]$RunShares = 50.8d
[decimal]$ResidualQ4Weight = 37d / 92d
[decimal]$FY27P1Weight = 328d / 365d
[decimal]$FY27P2Weight = 37d / 365d
[decimal]$FY28P2Weight = 329d / 366d
[decimal]$Q3InterestIncome = 12.426d       # DUOL Q3 2026 Form 10-Q
[decimal]$P1BookTaxRate = 0.240d
[decimal]$P2BookTaxRate = 0.240d + 0.010d / 9d
[decimal]$FY25CFO = 387.823d
[decimal]$NineMonthFY25CFO = 280.545d
[decimal]$NineMonthFY26CFO = 328.475d
[decimal]$TtmPPECapex = 28.728d
[decimal]$TtmCapitalizedSoftware = 11.537d

[decimal]$FundamentalyticsRate = 0.085d
[decimal]$FundamentalyticsTerminalGrowth = 0.025d
[decimal]$FundamentalyticsNetCash = 1200d  # source publishes rounded $1.2bn
[decimal]$FundamentalyticsShares = 50d     # source publishes rounded 50m
[decimal]$MeqiriRate = 0.094d
[decimal]$MeqiriTerminalGrowth = 0.038d
[decimal]$MeqiriDCF = 84.25d
[decimal]$MeqiriBlendedValue = 81.07d

# Reuse the independently corrected schedules and valuation functions from refute.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Abs-Decimal([decimal]$Value) {
    if ($Value -lt 0d) { return -$Value }
    return $Value
}

function F2([decimal]$Value) {
    return $Value.ToString('0.00', [Globalization.CultureInfo]::InvariantCulture)
}

function F3([decimal]$Value) {
    return $Value.ToString('0.000', [Globalization.CultureInfo]::InvariantCulture)
}

# Revalue the existing probability distribution after changing only the named
# valuation conventions. Operating paths and probabilities remain untouched.
function Weighted-ConventionValue {
    param(
        [decimal]$UseRate,
        [decimal]$OverrideGrowth = -1d,
        [bool]$RemoveTerminalReinvestment = $false,
        [decimal]$OverrideAssets = -1d,
        [decimal]$OverrideShares = -1d
    )

    [decimal]$discount10 = 1d
    [decimal]$discountStep = 1d / (1d + $UseRate)
    for ($period = 1; $period -le 10; $period++) { $discount10 *= $discountStep }

    [decimal]$weighted = 0d
    foreach ($caseInput in $Cases) {
        [decimal]$savedGrowth = $caseInput.g
        if ($OverrideGrowth -ge 0d) { $caseInput.g = $OverrideGrowth }
        $value = Revalue -CaseInput $caseInput -UseRate $UseRate
        [decimal]$equity = $value.Unfloored

        if ($RemoveTerminalReinvestment) {
            # Replace P11 NOPAT less required investment with P11 NOPAT.
            [decimal]$terminalInvestmentPV = ($value.P11Investment / ($UseRate - $caseInput.g)) * $discount10
            $equity += $terminalInvestmentPV
        }
        if ($OverrideAssets -ge 0d) { $equity += $OverrideAssets - $ExcessAssets }
        [decimal]$denominator = if ($OverrideShares -gt 0d) { $OverrideShares } else { $Shares }
        $weighted += $caseInput.Probability * ($equity / $denominator)
        $caseInput.g = $savedGrowth
    }
    return $weighted
}

# ---------------- Known calculation ----------------
[decimal]$known = 100d
[decimal]$knownStep = 1d / 1.10d
$known *= $knownStep
$known *= $knownStep
if ((Abs-Decimal ($known - 82.64462809917355371900826446d)) -gt 0.00000000000000000000000001d) {
    throw 'Known repeated-multiplication discount check failed.'
}
Write-Output ("KNOWN|PV_of_100_in_2_years_at_10pct={0}" -f $known)

# ---------------- Consensus rebase ----------------
[decimal]$ConsensusQ4Revenue = $ConsensusFY26Revenue - $NineMonthFY26Revenue
[decimal]$ConsensusQ4NI = $ConsensusFY26NI - $NineMonthFY26NI
[decimal]$ConsensusP1Revenue = $ConsensusQ4Revenue * $ResidualQ4Weight + $ConsensusFY27Revenue * $FY27P1Weight
[decimal]$ConsensusP1NI = $ConsensusQ4NI * $ResidualQ4Weight + $ConsensusFY27NI * $FY27P1Weight
[decimal]$ConsensusP2Revenue = $ConsensusFY27Revenue * $FY27P2Weight + $ConsensusFY28Revenue * $FY28P2Weight
[decimal]$ConsensusP2NI = $ConsensusFY27NI * $FY27P2Weight + $ConsensusFY28NI * $FY28P2Weight

[decimal]$WeightedP1Revenue = 0d
[decimal]$WeightedP1NI = 0d
[decimal]$WeightedP2Revenue = 0d
[decimal]$WeightedP2NI = 0d
[decimal]$E2P1Revenue = 0d
[decimal]$E2P1NI = 0d
[decimal]$E2P2Revenue = 0d
[decimal]$E2P2NI = 0d
foreach ($caseInput in $Cases) {
    $value = Revalue -CaseInput $caseInput -UseRate $Rate
    $WeightedP1Revenue += $caseInput.Probability * $value.Rows[0].Revenue
    $WeightedP1NI += $caseInput.Probability * $value.Rows[0].BookNI
    $WeightedP2Revenue += $caseInput.Probability * $value.Rows[1].Revenue
    $WeightedP2NI += $caseInput.Probability * $value.Rows[1].BookNI
    if ($caseInput.Id -eq 'E2') {
        $E2P1Revenue = $value.Rows[0].Revenue
        $E2P1NI = $value.Rows[0].BookNI
        $E2P2Revenue = $value.Rows[1].Revenue
        $E2P2NI = $value.Rows[1].BookNI
    }
}

Write-Output ("CONSENSUS|P1|revenue={0}|NI={1}|EPS={2}" -f (F3 $ConsensusP1Revenue),(F3 $ConsensusP1NI),(F2 ($ConsensusP1NI/$RunShares)))
Write-Output ("MODEL_WEIGHTED|P1|revenue={0}|NI={1}|EPS={2}" -f (F3 $WeightedP1Revenue),(F3 $WeightedP1NI),(F2 ($WeightedP1NI/$RunShares)))
Write-Output ("MODEL_E2|P1|revenue={0}|NI={1}|EPS={2}" -f (F3 $E2P1Revenue),(F3 $E2P1NI),(F2 ($E2P1NI/$RunShares)))
Write-Output ("CONSENSUS|P2|revenue={0}|NI={1}|EPS={2}" -f (F3 $ConsensusP2Revenue),(F3 $ConsensusP2NI),(F2 ($ConsensusP2NI/$RunShares)))
Write-Output ("MODEL_WEIGHTED|P2|revenue={0}|NI={1}|EPS={2}" -f (F3 $WeightedP2Revenue),(F3 $WeightedP2NI),(F2 ($WeightedP2NI/$RunShares)))
Write-Output ("MODEL_E2|P2|revenue={0}|NI={1}|EPS={2}" -f (F3 $E2P2Revenue),(F3 $E2P2NI),(F2 ($E2P2NI/$RunShares)))

# NI gap: consensus minus E2. The basis estimate annualizes filed Q3 interest
# and taxes it at the model's book rate. Scale uses E2's modeled net margin.
[decimal]$P1Gap = $ConsensusP1NI - $E2P1NI
[decimal]$P1Basis = $Q3InterestIncome * 4d * (1d - $P1BookTaxRate)
[decimal]$P1Scale = ($ConsensusP1Revenue - $E2P1Revenue) * ($E2P1NI / $E2P1Revenue)
[decimal]$P1Margin = $P1Gap - $P1Basis - $P1Scale
[decimal]$P2Gap = $ConsensusP2NI - $E2P2NI
[decimal]$P2Basis = $Q3InterestIncome * 4d * (1d - $P2BookTaxRate)
[decimal]$P2Scale = ($ConsensusP2Revenue - $E2P2Revenue) * ($E2P2NI / $E2P2Revenue)
[decimal]$P2Margin = $P2Gap - $P2Basis - $P2Scale
Write-Output ("GAP|P1|gap={0}|basis={1}|scale={2}|margin={3}|check={4}" -f (F3 $P1Gap),(F3 $P1Basis),(F3 $P1Scale),(F3 $P1Margin),(F3 ($P1Basis+$P1Scale+$P1Margin-$P1Gap)))
Write-Output ("GAP|P2|gap={0}|basis={1}|scale={2}|margin={3}|check={4}" -f (F3 $P2Gap),(F3 $P2Basis),(F3 $P2Scale),(F3 $P2Margin),(F3 ($P2Basis+$P2Scale+$P2Margin-$P2Gap)))

# The outside models use different meanings of free cash flow. This filing
# bridge isolates the capitalized-software amount excluded by a PPE-only metric.
[decimal]$TtmCFO = $FY25CFO - $NineMonthFY25CFO + $NineMonthFY26CFO
[decimal]$PPEOnlyFCF = $TtmCFO - $TtmPPECapex
[decimal]$CompanyDefinedFCF = $PPEOnlyFCF - $TtmCapitalizedSoftware
Write-Output ("CASHFLOW_BASIS|TTM_CFO={0}|less_PPE_only={1}|less_PPE_and_capitalized_software={2}|software_difference={3}" -f (F3 $TtmCFO),(F3 $PPEOnlyFCF),(F3 $CompanyDefinedFCF),(F3 $TtmCapitalizedSoftware))

# ---------------- Outside-method bridges ----------------
[decimal]$RunBase = Weighted-ConventionValue -UseRate $Rate

[decimal]$FundRate = Weighted-ConventionValue -UseRate $FundamentalyticsRate
[decimal]$FundGrowth = Weighted-ConventionValue -UseRate $FundamentalyticsRate -OverrideGrowth $FundamentalyticsTerminalGrowth
[decimal]$FundNoReinvestment = Weighted-ConventionValue -UseRate $FundamentalyticsRate -OverrideGrowth $FundamentalyticsTerminalGrowth -RemoveTerminalReinvestment $true
[decimal]$FundCash = Weighted-ConventionValue -UseRate $FundamentalyticsRate -OverrideGrowth $FundamentalyticsTerminalGrowth -RemoveTerminalReinvestment $true -OverrideAssets $FundamentalyticsNetCash
[decimal]$FundShares = Weighted-ConventionValue -UseRate $FundamentalyticsRate -OverrideGrowth $FundamentalyticsTerminalGrowth -RemoveTerminalReinvestment $true -OverrideAssets $FundamentalyticsNetCash -OverrideShares $FundamentalyticsShares
Write-Output ("BRIDGE|Fundamentalytics|r_9.32_to_8.5|effect={0}|cumulative={1}" -f (F2 ($FundRate-$RunBase)),(F2 $FundRate))
Write-Output ("BRIDGE|Fundamentalytics|terminal_g_to_2.5|effect={0}|cumulative={1}" -f (F2 ($FundGrowth-$FundRate)),(F2 $FundGrowth))
Write-Output ("BRIDGE|Fundamentalytics|remove_terminal_reinvestment|effect={0}|cumulative={1}" -f (F2 ($FundNoReinvestment-$FundGrowth)),(F2 $FundNoReinvestment))
Write-Output ("BRIDGE|Fundamentalytics|excess_assets_to_rounded_net_cash_1200|effect={0}|cumulative={1}" -f (F2 ($FundCash-$FundNoReinvestment)),(F2 $FundCash))
Write-Output ("BRIDGE|Fundamentalytics|shares_50.8_to_rounded_50|effect={0}|cumulative={1}" -f (F2 ($FundShares-$FundCash)),(F2 $FundShares))

[decimal]$MeqRate = Weighted-ConventionValue -UseRate $MeqiriRate
[decimal]$MeqGrowth = Weighted-ConventionValue -UseRate $MeqiriRate -OverrideGrowth $MeqiriTerminalGrowth
[decimal]$MeqNoReinvestment = Weighted-ConventionValue -UseRate $MeqiriRate -OverrideGrowth $MeqiriTerminalGrowth -RemoveTerminalReinvestment $true
[decimal]$MeqNoAssets = Weighted-ConventionValue -UseRate $MeqiriRate -OverrideGrowth $MeqiriTerminalGrowth -RemoveTerminalReinvestment $true -OverrideAssets 0d
Write-Output ("BRIDGE|Meqiri|r_9.32_to_9.4|effect={0}|cumulative={1}" -f (F2 ($MeqRate-$RunBase)),(F2 $MeqRate))
Write-Output ("BRIDGE|Meqiri|terminal_g_to_3.8|effect={0}|cumulative={1}" -f (F2 ($MeqGrowth-$MeqRate)),(F2 $MeqGrowth))
Write-Output ("BRIDGE|Meqiri|remove_terminal_reinvestment|effect={0}|cumulative={1}" -f (F2 ($MeqNoReinvestment-$MeqGrowth)),(F2 $MeqNoReinvestment))
Write-Output ("BRIDGE|Meqiri|remove_excess_assets|effect={0}|cumulative={1}" -f (F2 ($MeqNoAssets-$MeqNoReinvestment)),(F2 $MeqNoAssets))
Write-Output ("BRIDGE|Meqiri|replace_explicit_cash_flows_with_published_series|effect={0}|cumulative={1}" -f (F2 ($MeqiriDCF-$MeqNoAssets)),(F2 $MeqiriDCF))
Write-Output ("BRIDGE|Meqiri|blend_DCF_50pct_with_PE_50pct|effect={0}|cumulative={1}" -f (F2 ($MeqiriBlendedValue-$MeqiriDCF)),(F2 $MeqiriBlendedValue))

Write-Output ("CHECKS|run_base={0}|probability_sum={1}|P1_gap_check={2}|P2_gap_check={3}" -f (F2 $RunBase),(F3 (($Cases | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum)),(F3 ($P1Basis+$P1Scale+$P1Margin-$P1Gap)),(F3 ($P2Basis+$P2Scale+$P2Margin-$P2Gap)))
