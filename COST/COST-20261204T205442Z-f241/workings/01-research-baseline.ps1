$ErrorActionPreference = 'Stop'

# Costco FY26 10-K, in USD millions except member and share counts in millions.
# Preliminary net sales are from the Dec. 2, 2026 November sales release.
$financials = @(
    [pscustomobject]@{ Year = 2026; Revenue = 303154d; Sales = 297247d; Fees = 5907d; EBIT = 11685d; Interest = 145d; DA = 2674d; Capex = 6435d; InventoryCash = -1153d; PayableCash = 2755d; OtherOperatingCash = 718d }
    [pscustomobject]@{ Year = 2025; Revenue = 275235d; Sales = 269912d; Fees = 5323d; EBIT = 10383d; Interest = 154d; DA = 2426d; Capex = 5498d; InventoryCash = 559d; PayableCash = 404d; OtherOperatingCash = 801d }
    [pscustomobject]@{ Year = 2024; Revenue = 254453d; Sales = 249625d; Fees = 4828d; EBIT = 9285d; Interest = 169d; DA = 2237d; Capex = 4710d; InventoryCash = -2068d; PayableCash = 1938d; OtherOperatingCash = 741d }
)
$quarterNetSales = 74360d
$priorQuarterNetSales = 65980d
$cashAndInvestments26 = 21301d
$cashAndInvestments25 = 15284d
$cardSettlementCash = 2842d
$debtCarrying26 = 6162d
$debtCarrying25 = 5788d
$equity26 = 35803d
$equity25 = 29164d
$financeLeaseDebt26 = 1413d
$financeLeaseDebt25 = 1479d
$annualBasicShares = 443.953d
$annualDilutedShares = 444.427d
$fiscalEndBasicShares = 443.266d
$vestedUndeliveredShares = 0.704d
$sepBasicShares = 443.129349d
$fiscalEndPaidMembers = 84.1d
$priorPaidMembers = 81d
$fiscalEndExecutiveMembers = 42.3d
$executiveShareSales = 0.752d
$fiscalEndSites = 939d
$priorSites = 914d
$merchandiseCost = 264279d
$salesUS = 219823d
$tariffGrossMarginBps = 3d
$afterTaxTariffEPS = 0.15d
$specialDividendPerShare = 30d
$taxRate = 0.25d
$endCashDividends = 13300d
$endInventory = 19324d
$priorInventory = 18116d
$endPayables = 22591d
$priorPayables = 19783d
$baseYearShares = 442.793d
$buybacks = @(847d, 903d, 698d)
$financialStress = @(
    [pscustomobject]@{ Year = 2008; Revenue = 72483d; EBIT = 1969d }
    [pscustomobject]@{ Year = 2009; Revenue = 71422d; EBIT = 1777d }
    [pscustomobject]@{ Year = 2010; Revenue = 77946d; EBIT = 2077d }
)
$samsNetSales16 = 56828d
$samsNetSales26 = 93015d
$samsRevenue26 = 95540d
$samsEBIT26 = 2442d
$foodAndSundries26 = 116788d
$freshFood26 = 41715d
$indicators = @(
    [pscustomobject]@{ Year = 2016; Revenue = 118719d; Sites = 715d }
    [pscustomobject]@{ Year = 2021; Revenue = 195929d; Sites = 815d }
    [pscustomobject]@{ Year = 2026; Revenue = 303154d; Sites = 939d }
)

if ((0.1d + 0.2d) -ne 0.3d) { throw 'Decimal arithmetic check failed' }

$fy26 = $financials[0]
$avgMembers = ($fiscalEndPaidMembers + $priorPaidMembers) / 2d
$avgSites = ($fiscalEndSites + $priorSites) / 2d
$avgInventory = ($endInventory + $priorInventory) / 2d
$avgPayables = ($endPayables + $priorPayables) / 2d
$investedCapital26 = $equity26 + $debtCarrying26 + $financeLeaseDebt26 - $cashAndInvestments26
$investedCapital25 = $equity25 + $debtCarrying25 + $financeLeaseDebt25 - $cashAndInvestments25
$tariffEBIT = $fy26.Sales * $tariffGrossMarginBps / 10000d
$normalizedEBIT = $fy26.EBIT - $tariffEBIT
$dilution = $annualDilutedShares - $annualBasicShares

$financials | Select-Object Year,
    @{Name='WorkingCapitalInvestment'; Expression={ -($_.InventoryCash + $_.PayableCash + $_.OtherOperatingCash) }},
    @{Name='OperatingMarginPct'; Expression={ 100d * $_.EBIT / $_.Revenue }},
    @{Name='InterestCoverage'; Expression={ $_.EBIT / $_.Interest }},
    @{Name='NetCashCapex'; Expression={ $_.Capex - $_.DA }} | Format-Table

[pscustomobject]@{
    PreliminaryNovemberTTMNetSales = $fy26.Sales + $quarterNetSales - $priorQuarterNetSales
    SepBasicSharesMillions = $sepBasicShares
    FiscalEndDilutedProxyMillions = $fiscalEndBasicShares + $vestedUndeliveredShares + $dilution
    BasicSharesChangeMillionsSinceFY23 = $fiscalEndBasicShares - $baseYearShares
    ThreeYearBuybackCost = $buybacks[0] + $buybacks[1] + $buybacks[2]
    NetSpecialDividendIllustration = $cashAndInvestments26 - $endCashDividends
    SpecialDividendFromSeptemberShares = $sepBasicShares * $specialDividendPerShare
    AugustCashInvestmentsExCardSettlement = $cashAndInvestments26 - $cardSettlementCash
    DerivedFY26TariffEBITBenefit = $tariffEBIT
    DerivedFY26TariffNetIncomeBenefit = $afterTaxTariffEPS * $annualDilutedShares
    NormalizedFY26EBIT = $normalizedEBIT
    AverageInvestedCapital = ($investedCapital25 + $investedCapital26) / 2d
    NormalizedReturnOnCapitalPct = 100d * $normalizedEBIT * (1d - $taxRate) / (($investedCapital25 + $investedCapital26) / 2d)
    NormalizedReturnWithCardFloatInCapitalPct = 100d * $normalizedEBIT * (1d - $taxRate) / (($investedCapital25 + $investedCapital26) / 2d + ($cardSettlementCash + 2670d) / 2d)
    InventoryDays = 365d * $avgInventory / $merchandiseCost
    PayableDays = 365d * $avgPayables / $merchandiseCost
    NetSalesPerAverageSite = $fy26.Sales / $avgSites
    EBITPerAverageSite = $fy26.EBIT / $avgSites
    FeePerAveragePaidMember = $fy26.Fees / $avgMembers
    MerchandiseSalesPerAveragePaidMember = $fy26.Sales / $avgMembers
    ExecutiveNetSalesPerEndingExecutiveMember = $fy26.Sales * $executiveShareSales / $fiscalEndExecutiveMembers
    OtherNetSalesPerEndingOtherMember = $fy26.Sales * (1d - $executiveShareSales) / ($fiscalEndPaidMembers - $fiscalEndExecutiveMembers)
    USConsolidatedRevenueSharePct = 100d * $salesUS / $fy26.Revenue
    RevenueMultiple2016To2026 = $indicators[2].Revenue / $indicators[0].Revenue
    AverageNetSitesAdded2016To2026 = ($indicators[2].Sites - $indicators[0].Sites) / 10d
    FeesAsPercentageOfEBIT = 100d * $fy26.Fees / $fy26.EBIT
    FoodsPlusSundriesPercentageOfNetSales = 100d * ($foodAndSundries26 + $freshFood26) / $fy26.Sales
    RevenueDeclineFY09Pct = 100d * ($financialStress[1].Revenue / $financialStress[0].Revenue - 1d)
    EBITDeclineFY09Pct = 100d * ($financialStress[1].EBIT / $financialStress[0].EBIT - 1d)
    SamsNetSalesMultiple2016To2026 = $samsNetSales26 / $samsNetSales16
    SamsFY26MarginPct = 100d * $samsEBIT26 / $samsRevenue26
} | Format-List
