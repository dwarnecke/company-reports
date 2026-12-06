# PHM weigh-stage owner-cash economics and probability checks
# All monetary inputs are USD millions. Percentage inputs are percentage points.
# Primary-source baseline: PulteGroup 2025 Form 10-K and Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { throw 'Zero denominator' }
    return [decimal]100 * $numerator / $denominator
}

function OwnerCashMargin(
    [decimal]$NetIncomeMargin,
    [decimal]$DAMargin,
    [decimal]$CapexMargin,
    [decimal]$WorkingCapitalInvestmentMargin,
    [decimal]$OtherReinvestmentMargin,
    [decimal]$NetBorrowingMargin
) {
    # Policy bridge: NI attributable to common + D&A - capex - WC investment
    # - other reinvestment + net borrowing. SBC is not added back.
    return $NetIncomeMargin + $DAMargin - $CapexMargin -
        $WorkingCapitalInvestmentMargin - $OtherReinvestmentMargin +
        $NetBorrowingMargin
}

# Reproducibility check required by the analytical policy.
[decimal]$test = [decimal]10 / [decimal]4
if ($test -ne [decimal]2.5) { throw 'Decimal arithmetic test failed' }
Write-Output "Decimal test: 10 / 4 = $test (PASS)"

# Reported trailing-twelve-month bridge.
[decimal]$ttmRevenue = 15976.123
[decimal]$ttmNetIncome = 1796.341
[decimal]$ttmDA = 113.584
[decimal]$ttmCapex = 109.536
[decimal]$ttmWorkingCapitalInvestment = 727.079
[decimal]$ttmOtherReinvestment = 12.708
[decimal]$ttmNetBorrowing = 145.770

# Latest operating diagnostics from the Q3 2026 Form 10-Q.
[decimal]$q3Orders2026 = 6208
[decimal]$q3AverageCommunities2026 = 1077
[decimal]$q3Orders2025 = 6638
[decimal]$q3AverageCommunities2025 = 1002
[decimal]$controlledLots2026 = 224275
[decimal]$controlledLots2025YearEnd = 234632
[decimal]$inventory2026 = 14090.509
[decimal]$inventory2025YearEnd = 12925.413
[decimal]$ttmOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex -
    $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
[decimal]$ttmOwnerCashMargin = Pct $ttmOwnerCash $ttmRevenue

Write-Output "`nReported TTM owner-cash bridge (USDm)"
Write-Output ("{0:N3} + {1:N3} - {2:N3} - {3:N3} - {4:N3} + {5:N3} = {6:N3}" -f
    $ttmNetIncome,$ttmDA,$ttmCapex,$ttmWorkingCapitalInvestment,
    $ttmOtherReinvestment,$ttmNetBorrowing,$ttmOwnerCash)
Write-Output ("Reported TTM owner-cash margin = {0:N6}%" -f $ttmOwnerCashMargin)

[decimal]$ordersPerCommunity2026 = $q3Orders2026 / $q3AverageCommunities2026
[decimal]$ordersPerCommunity2025 = $q3Orders2025 / $q3AverageCommunities2025
[decimal]$ordersPerCommunityChange = Pct ($ordersPerCommunity2026 - $ordersPerCommunity2025) $ordersPerCommunity2025
[decimal]$controlledLotChange = Pct ($controlledLots2026 - $controlledLots2025YearEnd) $controlledLots2025YearEnd
[decimal]$inventoryChange = Pct ($inventory2026 - $inventory2025YearEnd) $inventory2025YearEnd

Write-Output "`nLatest operating diagnostics"
Write-Output ("Q3 orders/community: {0:N3} vs {1:N3}; change = {2:N3}%" -f
    $ordersPerCommunity2026,$ordersPerCommunity2025,$ordersPerCommunityChange)
Write-Output ("Controlled lots: {0:N0} vs {1:N0}; change = {2:N3}%" -f
    $controlledLots2026,$controlledLots2025YearEnd,$controlledLotChange)
Write-Output ("House and land inventory: {0:N3} vs {1:N3}; change = {2:N3}%" -f
    $inventory2026,$inventory2025YearEnd,$inventoryChange)

# Mechanical normalization of identified TTM items. Land charges recur cyclically,
# so this is a comparison baseline, not an assumption that future land charges are zero.
[decimal]$landCharges = 122.133
[decimal]$assetImpairments = 88.982
[decimal]$debtRetirementLoss = 2.637
[decimal]$insuranceReserveBenefit = 47.146
[decimal]$assetSaleGain = 21.400
[decimal]$taxRate = 24.0 / 100
[decimal]$intangibleImpairmentInDA = 10.800
[decimal]$pretaxAdjustment = $landCharges + $assetImpairments +
    $debtRetirementLoss - $insuranceReserveBenefit - $assetSaleGain
[decimal]$afterTaxAdjustment = $pretaxAdjustment * (1 - $taxRate)
[decimal]$normalizedNetIncome = $ttmNetIncome + $afterTaxAdjustment
[decimal]$normalizedDA = $ttmDA - $intangibleImpairmentInDA
[decimal]$normalizedOwnerCash = $normalizedNetIncome + $normalizedDA -
    $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment +
    $ttmNetBorrowing
[decimal]$normalizedOwnerCashMargin = Pct $normalizedOwnerCash $ttmRevenue
[decimal]$normalizedOwnerCashZeroNetBorrowing = $normalizedOwnerCash - $ttmNetBorrowing
[decimal]$normalizedOwnerCashZeroNetBorrowingMargin = Pct $normalizedOwnerCashZeroNetBorrowing $ttmRevenue

Write-Output "`nMechanical TTM normalization (USDm)"
Write-Output ("Pretax identified-item adjustment = {0:N3}" -f $pretaxAdjustment)
Write-Output ("After-tax adjustment at {0:N2}% = {1:N3}" -f ($taxRate * 100),$afterTaxAdjustment)
Write-Output ("Normalized NI = {0:N3}; normalized D&A = {1:N3}" -f $normalizedNetIncome,$normalizedDA)
Write-Output ("Normalized owner cash = {0:N3}; margin = {1:N6}%" -f $normalizedOwnerCash,$normalizedOwnerCashMargin)
Write-Output ("Normalized owner cash at zero net borrowing = {0:N3}; margin = {1:N6}%" -f
    $normalizedOwnerCashZeroNetBorrowing,$normalizedOwnerCashZeroNetBorrowingMargin)

# Outcome component ranges. These are disclosed judgments anchored to PHM's
# 2021-2025 and TTM ratios. A negative WC-investment margin is a cash release.
# Operating outcomes assume zero long-run net borrowing (debt is refinanced, not
# increased). Financing Break explicitly includes required net debt repayment.
$cases = @(
    [pscustomobject]@{ID='O1'; Name='Mix-led compounding'; Bound='Low';  NI=[decimal]13.50; DA=[decimal]0.55; Capex=[decimal]0.80; WC=[decimal]4.80; Other=[decimal]0.45; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O1'; Name='Mix-led compounding'; Bound='High'; NI=[decimal]16.00; DA=[decimal]0.75; Capex=[decimal]0.60; WC=[decimal]3.90; Other=[decimal]0.15; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O2'; Name='Price discipline'; Bound='Low';  NI=[decimal]10.50; DA=[decimal]0.55; Capex=[decimal]0.80; WC=[decimal]4.80; Other=[decimal]0.45; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O2'; Name='Price discipline'; Bound='High'; NI=[decimal]14.00; DA=[decimal]0.75; Capex=[decimal]0.60; WC=[decimal]3.50; Other=[decimal]0.15; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O3'; Name='Volume-first reset'; Bound='Low';  NI=[decimal]7.00; DA=[decimal]0.55; Capex=[decimal]0.80; WC=[decimal]3.50; Other=[decimal]0.25; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O3'; Name='Volume-first reset'; Bound='High'; NI=[decimal]10.50; DA=[decimal]0.75; Capex=[decimal]0.60; WC=[decimal]1.50; Other=[decimal]0.15; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O4'; Name='Land-cycle retrenchment'; Bound='Transition low';  NI=[decimal]2.00; DA=[decimal]0.60; Capex=[decimal]0.70; WC=[decimal]-3.00; Other=[decimal]0.30; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O4'; Name='Land-cycle retrenchment'; Bound='Transition high'; NI=[decimal]6.00; DA=[decimal]0.80; Capex=[decimal]0.50; WC=[decimal]-5.00; Other=[decimal]0.10; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O4'; Name='Land-cycle retrenchment'; Bound='Stabilized low';  NI=[decimal]2.00; DA=[decimal]0.60; Capex=[decimal]0.70; WC=[decimal]1.50; Other=[decimal]0.40; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O4'; Name='Land-cycle retrenchment'; Bound='Stabilized high'; NI=[decimal]6.00; DA=[decimal]0.80; Capex=[decimal]0.50; WC=[decimal]1.00; Other=[decimal]0.30; NetBorrowing=[decimal]0.00},
    [pscustomobject]@{ID='O5'; Name='Financing break'; Bound='Low';  NI=[decimal]-12.00; DA=[decimal]1.00; Capex=[decimal]0.50; WC=[decimal]-5.00; Other=[decimal]0.50; NetBorrowing=[decimal]-3.00},
    [pscustomobject]@{ID='O5'; Name='Financing break'; Bound='High'; NI=[decimal]-5.00; DA=[decimal]1.50; Capex=[decimal]0.50; WC=[decimal]-7.00; Other=[decimal]0.00; NetBorrowing=[decimal]-3.00}
)

Write-Output "`nOutcome owner-cash margins (percentage points of revenue)"
Write-Output 'ID | Name | Bound | NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash'
foreach ($case in $cases) {
    [decimal]$margin = OwnerCashMargin $case.NI $case.DA $case.Capex $case.WC $case.Other $case.NetBorrowing
    Write-Output ("{0} | {1} | {2} | {3:N2}% | {4:N2}% | {5:N2}% | {6:N2}% | {7:N2}% | {8:N2}% | {9:N2}%" -f
        $case.ID,$case.Name,$case.Bound,$case.NI,$case.DA,$case.Capex,
        $case.WC,$case.Other,$case.NetBorrowing,$margin)
}

# Unconditional subjective probabilities chosen from primary evidence, not rescaled.
$probabilities = [ordered]@{
    O1 = [decimal]0.20
    O2 = [decimal]0.48
    O3 = [decimal]0.18
    O4 = [decimal]0.13
    O5 = [decimal]0.01
}
[decimal]$probabilitySum = 0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
[decimal]$probabilityError = [math]::Abs([double]($probabilitySum - [decimal]1))
if ($probabilityError -gt 0.000000001) { throw "Probability sum failure: $probabilitySum" }

Write-Output "`nProbability check"
foreach ($id in $probabilities.Keys) {
    Write-Output ("{0} = {1:N2}%" -f $id,($probabilities[$id] * 100))
}
Write-Output ("Sum = {0:N12}; absolute error = {1:N12} (PASS <= 1e-9)" -f $probabilitySum,$probabilityError)
