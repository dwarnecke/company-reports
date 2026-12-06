# UnitedHealth Group weigh-stage calculations
# Monetary inputs are USD millions. Ratios and probabilities are decimals.
# Sources for historical inputs: UNH 2025 Form 10-K and Q3 2026 Form 10-Q.
# Outcome inputs are the weigh-stage judgments documented in the report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required small known decimal test.
$known = [decimal]100 * ([decimal]1 + [decimal]0.10)
if ($known -ne [decimal]110) { throw 'Decimal arithmetic test failed.' }

function Pct([decimal]$Value) {
    return [math]::Round($Value * [decimal]100, 3)
}

function Compound-Decimal([decimal]$Start, [decimal]$Rate, [int]$Years) {
    [decimal]$factor = 1
    1..$Years | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    return $Start * $factor
}

# TTM reported inputs: FY2025 + nine months 2026 - nine months 2025.
[decimal]$ttmRevenue = 449662
[decimal]$reportedNetIncomeCommon = 15884
[decimal]$da = 4259
[decimal]$capex = 3369
[decimal]$workingCapitalInvestment = -3832
[decimal]$otherIdentifiedReinvestment = 3951
[decimal]$netBorrowing = -4787

# TTM unusual items. A positive amount is expense to add back; a negative
# amount is a gain to remove. The 21% normalization tax rate is a judgment
# anchored to the U.S. federal statutory rate, not a reported allocation.
[decimal]$cyberReserveExpense = 799
[decimal]$portfolioNetGain = -648
[decimal]$restructuringExpense = 2600
[decimal]$normalizationTaxRate = 0.21
# Prior-period reserve development is recurring, so it is not set to zero.
# Normalize only the excess over the 2021-2025 median.
[decimal]$fy2025FavorableReserveDevelopment = 140
[decimal]$ytd2026FavorableReserveDevelopment = 1440
[decimal]$ytd2025FavorableReserveDevelopment = 30
[decimal]$ttmFavorableReserveDevelopment = $fy2025FavorableReserveDevelopment + $ytd2026FavorableReserveDevelopment - $ytd2025FavorableReserveDevelopment
[decimal[]]$annualFavorableReserveDevelopment = @([decimal]1700,[decimal]410,[decimal]840,[decimal]700,[decimal]140)
$sortedReserveDevelopment = $annualFavorableReserveDevelopment | Sort-Object
[decimal]$fiveYearMedianFavorableReserveDevelopment = $sortedReserveDevelopment[2]
[decimal]$excessFavorableReserveDevelopment = $ttmFavorableReserveDevelopment - $fiveYearMedianFavorableReserveDevelopment
[decimal]$netPretaxNormalization = $cyberReserveExpense + $portfolioNetGain + $restructuringExpense - $excessFavorableReserveDevelopment
[decimal]$afterTaxNormalization = $netPretaxNormalization * ([decimal]1 - $normalizationTaxRate)
[decimal]$normalizedNetIncomeCommon = $reportedNetIncomeCommon + $afterTaxNormalization
[decimal]$normalizedOwnerCash = $normalizedNetIncomeCommon + $da - $capex - $workingCapitalInvestment - $otherIdentifiedReinvestment + $netBorrowing
[decimal]$normalizedOwnerCashMargin = $normalizedOwnerCash / $ttmRevenue

# Outcome economics. Revenue CAGR is a ten-year sizing input, not a DCF.
# Owner cash follows: normalized common NI + D&A - capex - WC investment
# - other identified reinvestment + net borrowing. SBC remains an expense.
$outcomes = @(
    [pscustomobject]@{Id='O1'; Name='Integrated compounding'; Probability=[decimal]0.17; RevenueCagr=[decimal]0.070; NIMargin=[decimal]0.0520; DAMargin=[decimal]0.0100; CapexMargin=[decimal]0.0090; WCMargin=[decimal]0.0010; OtherReinvestmentMargin=[decimal]0.0110; NetBorrowingMargin=[decimal]0.0000},
    [pscustomobject]@{Id='O2'; Name='Selective normalization'; Probability=[decimal]0.44; RevenueCagr=[decimal]0.050; NIMargin=[decimal]0.0450; DAMargin=[decimal]0.0100; CapexMargin=[decimal]0.0085; WCMargin=[decimal]0.0010; OtherReinvestmentMargin=[decimal]0.0090; NetBorrowingMargin=[decimal]0.0000},
    [pscustomobject]@{Id='O3'; Name='Public-program squeeze'; Probability=[decimal]0.22; RevenueCagr=[decimal]0.025; NIMargin=[decimal]0.0320; DAMargin=[decimal]0.0090; CapexMargin=[decimal]0.0075; WCMargin=[decimal]0.0010; OtherReinvestmentMargin=[decimal]0.0050; NetBorrowingMargin=[decimal]-0.0010},
    [pscustomobject]@{Id='O4'; Name='Forced separation'; Probability=[decimal]0.10; RevenueCagr=[decimal]0.035; NIMargin=[decimal]0.0340; DAMargin=[decimal]0.0070; CapexMargin=[decimal]0.0065; WCMargin=[decimal]0.0010; OtherReinvestmentMargin=[decimal]0.0040; NetBorrowingMargin=[decimal]-0.0040},
    [pscustomobject]@{Id='O5'; Name='Trust-led erosion'; Probability=[decimal]0.065; RevenueCagr=[decimal]0.000; NIMargin=[decimal]0.0170; DAMargin=[decimal]0.0090; CapexMargin=[decimal]0.0060; WCMargin=[decimal]0.0020; OtherReinvestmentMargin=[decimal]0.0020; NetBorrowingMargin=[decimal]-0.0030},
    [pscustomobject]@{Id='O6'; Name='Parent restructuring'; Probability=[decimal]0.005; RevenueCagr=$null; NIMargin=$null; DAMargin=$null; CapexMargin=$null; WCMargin=$null; OtherReinvestmentMargin=$null; NetBorrowingMargin=$null}
)

[decimal]$probabilitySum = 0
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

Write-Output "Known decimal test: 100 * (1 + 10%) = $known"
Write-Output ''
Write-Output 'Normalized TTM owner-cash bridge:'
Write-Output ("Excess favorable reserve development: {0} TTM - {1} five-year median = {2}" -f $ttmFavorableReserveDevelopment,$fiveYearMedianFavorableReserveDevelopment,$excessFavorableReserveDevelopment)
Write-Output ("Pretax normalization: cyber {0} - portfolio gain {1} + restructuring {2} - excess reserve development {3} = {4}" -f $cyberReserveExpense,(-$portfolioNetGain),$restructuringExpense,$excessFavorableReserveDevelopment,$netPretaxNormalization)
Write-Output ("After-tax normalization at {0}%: {1}" -f (Pct $normalizationTaxRate),$afterTaxNormalization)
Write-Output ("Normalized common net income: {0} + {1} = {2}" -f $reportedNetIncomeCommon,$afterTaxNormalization,$normalizedNetIncomeCommon)
Write-Output ("Owner cash: {0} + {1} - {2} - ({3}) - {4} + ({5}) = {6}" -f $normalizedNetIncomeCommon,$da,$capex,$workingCapitalInvestment,$otherIdentifiedReinvestment,$netBorrowing,$normalizedOwnerCash)
Write-Output ("Normalized owner-cash margin: {0}%" -f (Pct $normalizedOwnerCashMargin))
Write-Output ''
Write-Output ("Direct probability sum (not rescaled): {0}" -f $probabilitySum)
Write-Output ''
Write-Output 'Outcome sizing (ten-year endpoint is not a DCF):'
foreach ($o in $outcomes) {
    if ($null -eq $o.RevenueCagr) {
        Write-Output ("{0} {1}: probability {2}%; common owner-cash margin <= 0% until reorganization; going-concern endpoint not meaningful" -f $o.Id,$o.Name,(Pct $o.Probability))
        continue
    }
    [decimal]$ownerCashMargin = $o.NIMargin + $o.DAMargin - $o.CapexMargin - $o.WCMargin - $o.OtherReinvestmentMargin + $o.NetBorrowingMargin
    [decimal]$year10Revenue = Compound-Decimal $ttmRevenue $o.RevenueCagr 10
    Write-Output ("{0} {1}: probability {2}%; revenue CAGR {3}%; year-10 revenue {4:N0}; bridge {5}% + {6}% - {7}% - {8}% - {9}% + ({10}%) = owner-cash margin {11}%" -f $o.Id,$o.Name,(Pct $o.Probability),(Pct $o.RevenueCagr),$year10Revenue,(Pct $o.NIMargin),(Pct $o.DAMargin),(Pct $o.CapexMargin),(Pct $o.WCMargin),(Pct $o.OtherReinvestmentMargin),(Pct $o.NetBorrowingMargin),(Pct $ownerCashMargin))
}
