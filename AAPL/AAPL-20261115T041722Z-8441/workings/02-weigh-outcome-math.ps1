# AAPL weigh-stage outcome sizing
# Valuation date: 2026-11-14
# Units: USD millions except ratios.
#
# Purpose: reproduce the owner-cash baseline, exposure sensitivities, outcome
# endpoint economics, and the exact probability sum. This is not a DCF and
# does not calculate present values or per-share fair values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal arithmetic self-test.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic self-test failed.' }

# FY2026 baseline from Apple's FY2026 Form 10-K and the research-stage
# normalization. The tariff-refund estimate is derived from Apple's rounded
# Q3/Q4 gross-margin and EPS disclosures.
$revenue = [decimal]478834
$netIncome = [decimal]132175
$depreciationAndAmortization = [decimal]13423
$capex = [decimal]9041
$workingCapitalInvestment = [decimal]14858
$reportedNetBorrowing = [decimal]-18307
$tariffRefundAfterTaxEstimate = [decimal]2350.13026
$normalizedNetIncome = $netIncome - $tariffRefundAfterTaxEstimate

# Policy bridge: normalized net income attributable to common + D&A - capex
# - working-capital investment - other identified reinvestment + net borrowing.
# Other identified reinvestment remains zero because Apple does not identify
# the cash classification of the FY2026 licensed-intangible additions.
$otherIdentifiedReinvestment = [decimal]0
$normalizedOwnerCashReportedFinancing = $normalizedNetIncome + $depreciationAndAmortization - $capex - $workingCapitalInvestment - $otherIdentifiedReinvestment + $reportedNetBorrowing
$normalizedOwnerCashDebtNeutral = $normalizedNetIncome + $depreciationAndAmortization - $capex - $workingCapitalInvestment - $otherIdentifiedReinvestment + [decimal]0

# Exposure anchors from primary evidence.
$normalizedTaxRate = [decimal]0.17
$servicesRevenue = [decimal]123301
$servicesGrossProfit = [decimal]93943
$grossLicensedIntangibles2026 = [decimal]29582
$grossLicensedIntangibles2025 = [decimal]16061
$historicalGooglePayment2022 = [decimal]20000 # court finding; not a current amount
$oneGrossMarginPointPretax = $revenue * [decimal]0.01
$oneGrossMarginPointAfterTax = $oneGrossMarginPointPretax * ([decimal]1 - $normalizedTaxRate)
$tenPointServicesGrossMarginPretax = $servicesRevenue * [decimal]0.10
$tenPointServicesGrossMarginAfterTax = $tenPointServicesGrossMarginPretax * ([decimal]1 - $normalizedTaxRate)
$licensedIntangibleGrossIncrease = $grossLicensedIntangibles2026 - $grossLicensedIntangibles2025

# Judgmental, mutually exclusive outcomes. Revenue growth is an annual rate;
# owner-cash margins use the policy bridge and assume debt maturities are
# refinanced one-for-one, so net borrowing is zero. Capital returns are not an
# owner-cash deduction. No unidentified license cash-flow adjustment is added.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Agentic expansion'; Probability=[decimal]0.20; GrowthYears1To5=[decimal]0.08; GrowthYears6To10=[decimal]0.05; OwnerCashMarginYear1=[decimal]0.235; OwnerCashMarginYear5=[decimal]0.275; OwnerCashMarginYear10=[decimal]0.280 },
    [pscustomobject]@{ ID='O2'; Name='Ecosystem renewal'; Probability=[decimal]0.42; GrowthYears1To5=[decimal]0.05; GrowthYears6To10=[decimal]0.03; OwnerCashMarginYear1=[decimal]0.230; OwnerCashMarginYear5=[decimal]0.255; OwnerCashMarginYear10=[decimal]0.250 },
    [pscustomobject]@{ ID='O3'; Name='Supplier capture'; Probability=[decimal]0.13; GrowthYears1To5=[decimal]0.04; GrowthYears6To10=[decimal]0.025; OwnerCashMarginYear1=[decimal]0.215; OwnerCashMarginYear5=[decimal]0.195; OwnerCashMarginYear10=[decimal]0.205 },
    [pscustomobject]@{ ID='O4'; Name='Platform dilution'; Probability=[decimal]0.17; GrowthYears1To5=[decimal]0.015; GrowthYears6To10=[decimal]0.01; OwnerCashMarginYear1=[decimal]0.220; OwnerCashMarginYear5=[decimal]0.175; OwnerCashMarginYear10=[decimal]0.170 },
    [pscustomobject]@{ ID='O5'; Name='Franchise fracture'; Probability=[decimal]0.08; GrowthYears1To5=[decimal]-0.035; GrowthYears6To10=[decimal]-0.01; OwnerCashMarginYear1=[decimal]0.200; OwnerCashMarginYear5=[decimal]0.140; OwnerCashMarginYear10=[decimal]0.120 }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

Write-Output 'DECIMAL SELF-TEST'
Write-Output ("1 + 2 = {0}" -f $known)

Write-Output "`nOWNER-CASH BASELINE"
Write-Output ("Normalized net income={0:N2}" -f $normalizedNetIncome)
Write-Output ("Normalized owner cash, reported financing={0:N2}; margin={1:P2}" -f $normalizedOwnerCashReportedFinancing, ($normalizedOwnerCashReportedFinancing / $revenue))
Write-Output ("Normalized owner cash, zero net borrowing={0:N2}; margin={1:P2}" -f $normalizedOwnerCashDebtNeutral, ($normalizedOwnerCashDebtNeutral / $revenue))
Write-Output ("Difference from FY2026 debt repayment={0:N2}; margin points={1:P2}" -f (-$reportedNetBorrowing), ((-$reportedNetBorrowing) / $revenue))

Write-Output "`nEXPOSURE SENSITIVITIES"
Write-Output ("One total-company gross-margin point: pretax={0:N2}; after 17% tax={1:N2}; after-tax/revenue={2:P2}" -f $oneGrossMarginPointPretax, $oneGrossMarginPointAfterTax, ($oneGrossMarginPointAfterTax / $revenue))
Write-Output ("Ten-point Services gross-margin change: pretax={0:N2}; after 17% tax={1:N2}; after-tax/revenue={2:P2}" -f $tenPointServicesGrossMarginPretax, $tenPointServicesGrossMarginAfterTax, ($tenPointServicesGrossMarginAfterTax / $revenue))
Write-Output ("Historical 2022 Google payment/current revenue={0:P2}; after 17% tax/current revenue={1:P2} (exposure anchor only)" -f ($historicalGooglePayment2022 / $revenue), (($historicalGooglePayment2022 * ([decimal]1 - $normalizedTaxRate)) / $revenue))
Write-Output ("FY2026 gross licensed-intangible increase={0:N2}; current revenue={1:P2} (cash classification unknown)" -f $licensedIntangibleGrossIncrease, ($licensedIntangibleGrossIncrease / $revenue))
Write-Output ("FY2026 Services: revenue share={0:P2}; gross-profit share={1:P2}; gross margin={2:P2}" -f ($servicesRevenue / $revenue), ($servicesGrossProfit / [decimal]233602), ($servicesGrossProfit / $servicesRevenue))

Write-Output "`nOUTCOME OPERATING ENDPOINTS (NOT A DCF)"
Write-Output 'ID | Probability | Years 1-5 growth | Years 6-10 growth | Year 5 revenue | Year 10 revenue | Owner-cash margin Y1/Y5/Y10 | Owner cash Y5 | Owner cash Y10'
foreach ($outcome in $outcomes) {
    $year5Revenue = $revenue
    1..5 | ForEach-Object { $year5Revenue = $year5Revenue * ([decimal]1 + $outcome.GrowthYears1To5) }
    $year10Revenue = $year5Revenue
    1..5 | ForEach-Object { $year10Revenue = $year10Revenue * ([decimal]1 + $outcome.GrowthYears6To10) }
    $year5OwnerCash = $year5Revenue * $outcome.OwnerCashMarginYear5
    $year10OwnerCash = $year10Revenue * $outcome.OwnerCashMarginYear10
    Write-Output ("{0} | {1:P2} | {2:P2} | {3:P2} | {4:N2} | {5:N2} | {6:P2}/{7:P2}/{8:P2} | {9:N2} | {10:N2}" -f $outcome.ID, $outcome.Probability, $outcome.GrowthYears1To5, $outcome.GrowthYears6To10, $year5Revenue, $year10Revenue, $outcome.OwnerCashMarginYear1, $outcome.OwnerCashMarginYear5, $outcome.OwnerCashMarginYear10, $year5OwnerCash, $year10OwnerCash)
}

Write-Output "`nPROBABILITY CHECK"
Write-Output ("Sum={0:N9}; tolerance=0.000000001" -f $probabilitySum)
