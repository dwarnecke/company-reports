
$ErrorActionPreference = 'Stop'

# USD millions unless stated. Q3 2026 Form 10-Q cover, GAAP balance sheet,
# Notes 3, 9, 10, 12, 13, 15, 18, and Part II Item 2.
[decimal]$cash = 1558
[decimal]$debtCarryingAmount = 15856
[decimal]$bondFairValue = 15000
[decimal]$otherDebtPrincipal = 5
[decimal]$cashDividendPerShare = 0.40
[decimal]$basicShares = 317031836
[decimal]$quarterStockPlanIncrementShares = 700000
[decimal]$optionsOutstanding = 4200000
[decimal]$rsusOutstanding = 1300000
[decimal]$currentLeaseLiability = 44
[decimal]$longTermLeaseLiability = 279
[decimal]$usPlanAssets = 9060
[decimal]$usPlanLiabilities = 6177
[decimal]$monthlyTrademarkPayment = 18.75
[decimal]$trademarkMonths = 60
$bonds = @(
    @{Maturity=2028; Principal=1250d; FixedCoupon=0.0390d; Spread=0d}
    @{Maturity=2029; Principal=1250d; FixedCoupon=0.0400d; Spread=0d}
    @{Maturity=2029; Principal=500d; FixedCoupon=0d; Spread=0.0063d}
    @{Maturity=2031; Principal=2000d; FixedCoupon=0.0430d; Spread=0d}
    @{Maturity=2033; Principal=1750d; FixedCoupon=0.0460d; Spread=0d}
    @{Maturity=2036; Principal=3250d; FixedCoupon=0.0495d; Spread=0d}
    @{Maturity=2046; Principal=1000d; FixedCoupon=0.05622d; Spread=0d}
    @{Maturity=2056; Principal=3500d; FixedCoupon=0.05732d; Spread=0d}
    @{Maturity=2066; Principal=1500d; FixedCoupon=0.05852d; Spread=0d}
)

[decimal]$bondPrincipal = 0
[decimal]$interestBeforeSOFR = 0
[decimal]$floatingPrincipal = 0
foreach ($bond in $bonds) {
    $bondPrincipal += $bond.Principal
    $interestBeforeSOFR += $bond.Principal * ($bond.FixedCoupon + $bond.Spread)
    if ($bond.Spread -gt 0d) { $floatingPrincipal += $bond.Principal }
}

[pscustomobject]@{
    BondPrincipalUSDm = $bondPrincipal
    TotalDebtPrincipalUSDm = $bondPrincipal + $otherDebtPrincipal
    NetDebtAtPrincipalUSDm = $bondPrincipal + $otherDebtPrincipal - $cash
    NetDebtAtCarryingUSDm = $debtCarryingAmount - $cash
    NetDebtAtReportedRoundedFairValueUSDm = $bondFairValue - $cash
    AnnualBondCouponsBeforeSOFRUSDm = $interestBeforeSOFR
    FloatingRatePrincipalUSDm = $floatingPrincipal
    OperatingLeaseLiabilityUSDm = $currentLeaseLiability + $longTermLeaseLiability
    USPensionFundedStatusUSDm = $usPlanAssets - $usPlanLiabilities
    AnnualTrademarkPaymentsUSDm = 12d * $monthlyTrademarkPayment
    TotalTrademarkPaymentsUSDm = $trademarkMonths * $monthlyTrademarkPayment
    DilutedSharesProxy = $basicShares + $quarterStockPlanIncrementShares
    SharesIfAllSeptemberAwardsIssueGross = $basicShares + $optionsOutstanding + $rsusOutstanding
    DividendUsingLatestReportedBasicSharesUSDm = $cashDividendPerShare * $basicShares / 1000000d
} | Format-List

