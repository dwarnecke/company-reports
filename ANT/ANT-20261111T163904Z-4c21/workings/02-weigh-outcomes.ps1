$ErrorActionPreference = 'Stop'

# Inputs: USD millions unless stated otherwise.
[decimal]$TtmRevenue = 35282
[decimal]$Q4_2025Revenue = 2040
[decimal]$Q1_2026Revenue = 4731
[decimal]$Q2_2026Revenue = 11555
[decimal]$Q3_2026Revenue = 16956
[decimal]$OctoberRunRateRevenue = 81000
[decimal]$TtmProvisionalOperatingOwnerCash = -4616
[decimal]$NearTermCommitments = 70700
[decimal]$CommitmentsThrough2030 = 451600
[decimal]$AggregateCommitments = 900900
[decimal]$ActualCashAndInvestments = 131845
[decimal]$PreOfferingLiquidityIncludingRevolver = 146600
[decimal]$EstimatedOfferingAndPlacementProceeds = 84600

# Subjective outcome probabilities chosen from primary evidence.
[decimal]$P_FrontierPlatform = 0.22
[decimal]$P_EnterpriseUtility = 0.33
[decimal]$P_ValueSqueeze = 0.23
[decimal]$P_FrontierExit = 0.14
[decimal]$P_CapitalBreak = 0.08

# Owner-cash-margin bounds used only to size outcome economics, not DCF schedules.
$OutcomeMargins = @(
    [pscustomobject]@{ ID='O1'; Name='Frontier Platform'; P1Low=-0.10; P1High=0.05; P5Low=0.15; P5High=0.25; P10Low=0.20; P10High=0.30 },
    [pscustomobject]@{ ID='O2'; Name='Enterprise Utility'; P1Low=-0.12; P1High=0.03; P5Low=0.08; P5High=0.15; P10Low=0.12; P10High=0.20 },
    [pscustomobject]@{ ID='O3'; Name='Value Squeeze'; P1Low=-0.20; P1High=-0.05; P5Low=-0.10; P5High=0.02; P10Low=-0.05; P10High=0.05 },
    [pscustomobject]@{ ID='O4'; Name='Frontier Exit'; P1Low=-0.20; P1High=-0.05; P5Low=-0.25; P5High=-0.10; P10Low=-0.05; P10High=0.05 },
    [pscustomobject]@{ ID='O5'; Name='Capital Break'; P1Low=-1.00; P1High=0.00; P5Low=-1.00; P5High=0.00; P10Low=-1.00; P10High=0.00 }
)

# Known decimal arithmetic test required by the analytical policy.
[decimal]$Test = [decimal]1.2 + [decimal]3.4
if ($Test -ne [decimal]4.6) { throw "Decimal arithmetic test failed" }
Write-Output ("Decimal test: 1.2 + 3.4 = {0}" -f $Test)

function Growth([decimal]$Current, [decimal]$Prior) {
    return ($Current / $Prior) - [decimal]1
}

$Q1Growth = Growth $Q1_2026Revenue $Q4_2025Revenue
$Q2Growth = Growth $Q2_2026Revenue $Q1_2026Revenue
$Q3Growth = Growth $Q3_2026Revenue $Q2_2026Revenue
$RunRateToTtm = $OctoberRunRateRevenue / $TtmRevenue
$OwnerCashMargin = $TtmProvisionalOperatingOwnerCash / $TtmRevenue
$NearTermCommitmentsToCash = $NearTermCommitments / $ActualCashAndInvestments
$AggregateCommitmentsToRevenue = $AggregateCommitments / $TtmRevenue
$Through2030ToRevenue = $CommitmentsThrough2030 / $TtmRevenue
$ProFormaLiquidity = $PreOfferingLiquidityIncludingRevolver + $EstimatedOfferingAndPlacementProceeds

$ProbabilitySum = $P_FrontierPlatform + $P_EnterpriseUtility + $P_ValueSqueeze + $P_FrontierExit + $P_CapitalBreak
$Tolerance = [decimal]0.000000001
if ([math]::Abs([double]($ProbabilitySum - [decimal]1)) -gt [double]$Tolerance) {
    throw "Probabilities do not sum to 1 within tolerance: $ProbabilitySum"
}

Write-Output ""
Write-Output "Evidence-derived diagnostics:"
Write-Output ("Sequential revenue growth: Q1={0:P1}; Q2={1:P1}; Q3={2:P1}" -f $Q1Growth,$Q2Growth,$Q3Growth)
Write-Output ("October run-rate / TTM revenue = {0:N3}x" -f $RunRateToTtm)
Write-Output ("Provisional operating owner cash / TTM revenue = {0:P1}" -f $OwnerCashMargin)
Write-Output ("Near-term commitments / actual cash and investments = {0:P1}" -f $NearTermCommitmentsToCash)
Write-Output ("Commitments through 2030 / TTM revenue = {0:N2}x" -f $Through2030ToRevenue)
Write-Output ("Aggregate commitments / TTM revenue = {0:N2}x" -f $AggregateCommitmentsToRevenue)
Write-Output ("Pre-offering liquidity plus estimated offering/placement proceeds = USD {0:N0} million" -f $ProFormaLiquidity)

Write-Output ""
Write-Output "Outcome probabilities:"
Write-Output ("O1 Frontier Platform   {0:N9}" -f $P_FrontierPlatform)
Write-Output ("O2 Enterprise Utility  {0:N9}" -f $P_EnterpriseUtility)
Write-Output ("O3 Value Squeeze       {0:N9}" -f $P_ValueSqueeze)
Write-Output ("O4 Frontier Exit       {0:N9}" -f $P_FrontierExit)
Write-Output ("O5 Capital Break       {0:N9}" -f $P_CapitalBreak)
Write-Output ("SUM                    {0:N9}" -f $ProbabilitySum)

Write-Output ""
Write-Output "Outcome owner-cash-margin sizing bounds:"
$OutcomeMargins | Format-Table -AutoSize
