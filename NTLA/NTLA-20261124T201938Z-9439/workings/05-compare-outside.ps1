# Intellia Therapeutics (NTLA) outside-view comparison
# Valuation date: 2026-11-24
# Units: USD millions except patients, rates and per-share values

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------- comparison inputs --------------------
[decimal]$ConsensusRevenue2026 = 51.88
[decimal]$ConsensusRevenue2027 = 126.30
[decimal]$ConsensusRevenue2028 = 371.70
[decimal]$ConsensusNetIncome2026 = -420.00
[decimal]$ConsensusNetIncome2027 = -374.00
[decimal]$ConsensusNetIncome2028 = -233.00

# The valuation periods run from November 25 to November 24. Annual consensus is
# prorated by calendar days because the aggregator does not publish monthly data.
[decimal]$P1Fraction2026 = 37 / [decimal]365
[decimal]$P1Fraction2027 = 328 / [decimal]365
[decimal]$P2Fraction2027 = 37 / [decimal]365
[decimal]$P2Fraction2028 = 329 / [decimal]366

# The model removes income earned on excess assets. The consensus basis adjustment
# uses the latest nine-month reported interest-income run rate; no tax is charged
# while losses and NOLs remain.
[decimal]$NineMonthInterestIncome = 16.839
[decimal]$InterestBasisAnnualized = $NineMonthInterestIncome * 4 / [decimal]3

# Wolfe Research assumptions reported on 2026-07-16.
[decimal]$TreatedUsHaeAdults = 7500
[decimal]$WolfeMarketShare = 1 / [decimal]3
[decimal]$WolfeLonvoNetPrice = 2.000

# Outside fair values/components.
[decimal]$WolfeDcfValue = 4.00
[decimal]$WolfePeakSalesValue = 6.00
[decimal]$CitizensHaeComponent = 20.00
[decimal]$CitizensTotalValue = 30.00
[decimal]$FundamentalyticsCombinedValue = 5.50
[decimal]$FundamentalyticsShareCount = 120.00

# Load the independently rebuilt, tax-corrected cases from refute. Suppress that
# script's audit printout while retaining its decimal functions and schedules.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

# Required small known decimal/repeated-multiplication check.
[decimal]$knownFactor = 1
for ($i = 1; $i -le 1; $i++) { $knownFactor *= (1 + [decimal]0.10) }
[decimal]$Known = 100 / $knownFactor
[decimal]$KnownTarget = [decimal]::Parse('90.90909090909090909090909091', [Globalization.CultureInfo]::InvariantCulture)
[decimal]$KnownError = $Known - $KnownTarget
if ($KnownError -lt 0) { $KnownError = -$KnownError }
if ($KnownError -gt [decimal]0.00000000000000000001) { throw "Known decimal test failed: $Known" }

# -------------------- consensus rebasing --------------------
[decimal]$ConsensusP1Revenue = ($ConsensusRevenue2026 * $P1Fraction2026) + ($ConsensusRevenue2027 * $P1Fraction2027)
[decimal]$ConsensusP1NetIncome = ($ConsensusNetIncome2026 * $P1Fraction2026) + ($ConsensusNetIncome2027 * $P1Fraction2027)
[decimal]$ConsensusP2Revenue = ($ConsensusRevenue2027 * $P2Fraction2027) + ($ConsensusRevenue2028 * $P2Fraction2028)
[decimal]$ConsensusP2NetIncome = ($ConsensusNetIncome2027 * $P2Fraction2027) + ($ConsensusNetIncome2028 * $P2Fraction2028)

$O2 = $Cases | Where-Object { $_.Id -eq 'O2' }
$O2P1 = $Audit.O2.Final.Rows[0]
$O2P2 = $Audit.O2.Final.Rows[1]

[decimal]$GoingConcernProbability = 0
[decimal]$PwP1Revenue = 0
[decimal]$PwP1NetIncome = 0
[decimal]$PwP2Revenue = 0
[decimal]$PwP2NetIncome = 0
foreach ($case in $Cases) {
    $GoingConcernProbability += $case.Probability
    $PwP1Revenue += $case.Probability * $Audit[$case.Id].Final.Rows[0].Revenue
    $PwP1NetIncome += $case.Probability * $Audit[$case.Id].Final.Rows[0].NetIncome
    $PwP2Revenue += $case.Probability * $Audit[$case.Id].Final.Rows[1].Revenue
    $PwP2NetIncome += $case.Probability * $Audit[$case.Id].Final.Rows[1].NetIncome
}
$PwP1Revenue /= $GoingConcernProbability
$PwP1NetIncome /= $GoingConcernProbability
$PwP2Revenue /= $GoingConcernProbability
$PwP2NetIncome /= $GoingConcernProbability

[decimal]$GapP1 = $ConsensusP1NetIncome - $O2P1.NetIncome
[decimal]$GapP2 = $ConsensusP2NetIncome - $O2P2.NetIncome
[decimal]$O2P1NetMargin = $O2P1.NetIncome / $O2P1.Revenue
[decimal]$O2P2NetMargin = $O2P2.NetIncome / $O2P2.Revenue
[decimal]$ScaleP1 = ($ConsensusP1Revenue - $O2P1.Revenue) * $O2P1NetMargin
[decimal]$ScaleP2 = ($ConsensusP2Revenue - $O2P2.Revenue) * $O2P2NetMargin
[decimal]$MarginP1 = $GapP1 - $InterestBasisAnnualized - $ScaleP1
[decimal]$MarginP2 = $GapP2 - $InterestBasisAnnualized - $ScaleP2

# -------------------- Wolfe and Citizens bridges --------------------
# A nex-z write-off maps O1 to O2 and O4 to O5. O3 already has no nex-z value.
[decimal]$HaeCoreValue = ([decimal]0.20 + [decimal]0.35) * $Audit.O2.Final.PerShare + ([decimal]0.20 * $Audit.O3.Final.PerShare)
[decimal]$NonHaeValue = $WeightedFinal - $HaeCoreValue

[decimal]$O2CumulativeUnits = 0
foreach ($units in $O2.LonvoUnits) { $O2CumulativeUnits += $units }
[decimal]$WolfeCumulativeUnits = $TreatedUsHaeAdults * $WolfeMarketShare
[decimal]$WolfeUnitScale = $WolfeCumulativeUnits / $O2CumulativeUnits
[decimal[]]$WolfeUnits = @()
foreach ($units in $O2.LonvoUnits) { $WolfeUnits += $units * $WolfeUnitScale }

$WolfeCase = New-AuditCase -Id 'WOLFE' -Name 'Wolfe HAE assumptions' -Probability 1 `
    -LonvoUnits $WolfeUnits -LonvoPrice $WolfeLonvoNetPrice `
    -NexUnits @(0,0,0,0,0,0,0,0,0,0) -NexStart 10 -NexPrice 0 `
    -Collaboration $O2.Collaboration -CogsRate $O2.CogsRate `
    -Research $O2.Research -Admin $O2.Admin `
    -TerminalMoat $true -BorrowStart $O2.BorrowStart -DebtCap $O2.DebtCap -PreFadePeriod $O2.PreFadePeriod
$WolfeModeled = Invoke-AuditCase -Case $WolfeCase -DiscountRate $BaseRate -ApplyTaxCredits $true -IncludeResidualNolShield $true
[decimal]$WolfeAssumptionValue = ([decimal]0.20 + [decimal]0.35) * $WolfeModeled.PerShare

[decimal]$CitizensAfterHae = $WeightedFinal - $HaeCoreValue + $CitizensHaeComponent
[decimal]$CitizensOtherComponents = $CitizensTotalValue - $CitizensHaeComponent

# -------------------- transparent automated-model bridge --------------------
# Recompute only the convention the run's drivers can support: terminal nominal
# growth of 2.5%. The outside page's discount-rate descriptions conflict and its
# peer margin, sales-to-capital ratio and failure haircut are not disclosed.
[decimal]$OriginalGrowth = $LongRunGrowth
$LongRunGrowth = 0.025
[decimal]$PwAtTwoPointFiveGrowth = 0.10 * $O5PerShare
foreach ($case in $Cases) {
    $changedGrowth = Invoke-AuditCase -Case $case -DiscountRate $BaseRate -ApplyTaxCredits $true -IncludeResidualNolShield $true
    $PwAtTwoPointFiveGrowth += $case.Probability * $changedGrowth.PerShare
}
$LongRunGrowth = $OriginalGrowth
[decimal]$PwAtOutsideShareCount = $WeightedFinal * $Shares / $FundamentalyticsShareCount
[decimal]$PwAtOutsideSharesAndGrowth = $PwAtTwoPointFiveGrowth * $Shares / $FundamentalyticsShareCount

# -------------------- output --------------------
"KNOWN_TEST=$($Known.ToString('0.0000000000'))"
"CONSENSUS P1 revenue=$($ConsensusP1Revenue.ToString('0.000')); net_income=$($ConsensusP1NetIncome.ToString('0.000')); eps=$(($ConsensusP1NetIncome/$Shares).ToString('0.000'))"
"CONSENSUS P2 revenue=$($ConsensusP2Revenue.ToString('0.000')); net_income=$($ConsensusP2NetIncome.ToString('0.000')); eps=$(($ConsensusP2NetIncome/$Shares).ToString('0.000'))"
"PW_GOING_CONCERN P1 revenue=$($PwP1Revenue.ToString('0.000')); net_income=$($PwP1NetIncome.ToString('0.000')); eps=$(($PwP1NetIncome/$Shares).ToString('0.000'))"
"PW_GOING_CONCERN P2 revenue=$($PwP2Revenue.ToString('0.000')); net_income=$($PwP2NetIncome.ToString('0.000')); eps=$(($PwP2NetIncome/$Shares).ToString('0.000'))"
"O2 P1 revenue=$($O2P1.Revenue.ToString('0.000')); net_income=$($O2P1.NetIncome.ToString('0.000')); eps=$(($O2P1.NetIncome/$Shares).ToString('0.000')); net_margin=$($O2P1NetMargin.ToString('0.000000'))"
"O2 P2 revenue=$($O2P2.Revenue.ToString('0.000')); net_income=$($O2P2.NetIncome.ToString('0.000')); eps=$(($O2P2.NetIncome/$Shares).ToString('0.000')); net_margin=$($O2P2NetMargin.ToString('0.000000'))"
"GAP P1 total=$($GapP1.ToString('+0.000;-0.000;0.000')); basis=$($InterestBasisAnnualized.ToString('+0.000;-0.000;0.000')); scale=$($ScaleP1.ToString('+0.000;-0.000;0.000')); margin=$($MarginP1.ToString('+0.000;-0.000;0.000')); check=$(($InterestBasisAnnualized+$ScaleP1+$MarginP1).ToString('+0.000;-0.000;0.000'))"
"GAP P2 total=$($GapP2.ToString('+0.000;-0.000;0.000')); basis=$($InterestBasisAnnualized.ToString('+0.000;-0.000;0.000')); scale=$($ScaleP2.ToString('+0.000;-0.000;0.000')); margin=$($MarginP2.ToString('+0.000;-0.000;0.000')); check=$(($InterestBasisAnnualized+$ScaleP2+$MarginP2).ToString('+0.000;-0.000;0.000'))"
"BRIDGE_BASE weighted=$($WeightedFinal.ToString('0.0000')); hae_core=$($HaeCoreValue.ToString('0.0000')); non_hae=$($NonHaeValue.ToString('0.0000'))"
"WOLFE writeoff_value=$($HaeCoreValue.ToString('0.0000')); writeoff_effect=$(($HaeCoreValue-$WeightedFinal).ToString('+0.0000;-0.0000;0.0000')); o2_cumulative_units=$($O2CumulativeUnits.ToString('0')); outside_units=$($WolfeCumulativeUnits.ToString('0')); unit_scale=$($WolfeUnitScale.ToString('0.000000')); assumption_case_ps=$($WolfeModeled.PerShare.ToString('0.0000')); weighted_assumption_value=$($WolfeAssumptionValue.ToString('0.0000')); assumption_effect=$(($WolfeAssumptionValue-$HaeCoreValue).ToString('+0.0000;-0.0000;0.0000')); dcf_residual=$(($WolfeDcfValue-$WolfeAssumptionValue).ToString('+0.0000;-0.0000;0.0000')); peak_sales_residual=$(($WolfePeakSalesValue-$WolfeAssumptionValue).ToString('+0.0000;-0.0000;0.0000'))"
"CITIZENS hae_substitution_value=$($CitizensAfterHae.ToString('0.0000')); hae_effect=$(($CitizensHaeComponent-$HaeCoreValue).ToString('+0.0000;-0.0000;0.0000')); outside_other=$($CitizensOtherComponents.ToString('0.0000')); other_effect=$(($CitizensOtherComponents-$NonHaeValue).ToString('+0.0000;-0.0000;0.0000')); final=$($CitizensTotalValue.ToString('0.0000'))"
"FUNDAMENTALYTICS outside_shares_value=$($PwAtOutsideShareCount.ToString('0.0000')); share_effect=$(($PwAtOutsideShareCount-$WeightedFinal).ToString('+0.0000;-0.0000;0.0000')); outside_shares_and_g_value=$($PwAtOutsideSharesAndGrowth.ToString('0.0000')); g_effect=$(($PwAtOutsideSharesAndGrowth-$PwAtOutsideShareCount).ToString('+0.0000;-0.0000;0.0000')); residual=$(($FundamentalyticsCombinedValue-$PwAtOutsideSharesAndGrowth).ToString('+0.0000;-0.0000;0.0000'))"
