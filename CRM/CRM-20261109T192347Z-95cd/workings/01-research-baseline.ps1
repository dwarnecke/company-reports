# Salesforce (CRM) research-stage baseline calculations.
# Currency is USD millions except per-share data and ratios.
# Source inputs: Salesforce FY2026 10-K (year ended 2026-01-31),
# Salesforce Q2 FY2027 10-Q (six months ended 2026-07-31), and
# Salesforce FY2024 10-K (FY2022-FY2024 history).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$Value) { return ('{0:N2}%' -f ($Value * 100)) }
function Money([decimal]$Value) { return ('{0:N0}' -f $Value) }

# Required arithmetic smoke test.
$smoke = [decimal]'1.25' + [decimal]'2.75'
if ($smoke -ne [decimal]'4.00') { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Decimal arithmetic test: 1.25 + 2.75 = $smoke (PASS)"

# Latest fiscal year, current YTD and comparable prior-year YTD.
$fy = [ordered]@{
    Revenue = [decimal]41525
    SubscriptionRevenue = [decimal]39388
    SubscriptionCost = [decimal]6796
    ProfessionalServicesRevenue = [decimal]2137
    ProfessionalServicesCost = [decimal]2474
    NetIncome = [decimal]7457
    OperatingIncome = [decimal]8331
    PretaxIncome = [decimal]9520
    TaxExpense = [decimal]2063
    DandA = [decimal]3631
    Capex = [decimal]594
    SBC = [decimal]3509
    ContractCostAmortization = [decimal]2197
    Restructuring = [decimal]586
    StrategicInvestmentGain = [decimal]1017
    AccountsReceivableCashEffect = [decimal]-2160
    PrepaidsOtherCashEffect = [decimal]819
    AccountsPayableAccruedCashEffect = [decimal]1014
    LeaseLiabilityCashEffect = [decimal]-567
    UnearnedRevenueCashEffect = [decimal]2924
    ContractAcquisitionCostCashEffect = [decimal]-2811
    DebtProceedsNet = [decimal]6000
    DebtRepayments = [decimal]0
}
$cytd = [ordered]@{
    Revenue = [decimal]22478
    SubscriptionRevenue = [decimal]21413
    SubscriptionCost = [decimal]3974
    ProfessionalServicesRevenue = [decimal]1065
    ProfessionalServicesCost = [decimal]1245
    NetIncome = [decimal]5633
    OperatingIncome = [decimal]4678
    PretaxIncome = [decimal]7273
    TaxExpense = [decimal]1640
    DandA = [decimal]1951
    Capex = [decimal]316
    SBC = [decimal]1763
    ContractCostAmortization = [decimal]1173
    Restructuring = [decimal]174
    StrategicInvestmentGain = [decimal]3171
    AccountsReceivableCashEffect = [decimal]8035
    PrepaidsOtherCashEffect = [decimal]510
    AccountsPayableAccruedCashEffect = [decimal]-1006
    LeaseLiabilityCashEffect = [decimal]-285
    UnearnedRevenueCashEffect = [decimal]-5576
    ContractAcquisitionCostCashEffect = [decimal]-1057
    DebtProceedsNet = [decimal]24842
    DebtRepayments = [decimal]0
}
$pytd = [ordered]@{
    Revenue = [decimal]20065
    SubscriptionRevenue = [decimal]18987
    SubscriptionCost = [decimal]3256
    ProfessionalServicesRevenue = [decimal]1078
    ProfessionalServicesCost = [decimal]1251
    NetIncome = [decimal]3428
    OperatingIncome = [decimal]4274
    PretaxIncome = [decimal]4380
    TaxExpense = [decimal]952
    DandA = [decimal]1660
    Capex = [decimal]314
    SBC = [decimal]1607
    ContractCostAmortization = [decimal]1089
    Restructuring = [decimal]40
    StrategicInvestmentGain = [decimal]-57
    AccountsReceivableCashEffect = [decimal]6349
    PrepaidsOtherCashEffect = [decimal]-513
    AccountsPayableAccruedCashEffect = [decimal]-1224
    LeaseLiabilityCashEffect = [decimal]-278
    UnearnedRevenueCashEffect = [decimal]-4188
    ContractAcquisitionCostCashEffect = [decimal]-771
    DebtProceedsNet = [decimal]0
    DebtRepayments = [decimal]0
}

function Ttm([string]$Key) { return $fy[$Key] + $cytd[$Key] - $pytd[$Key] }
function CoreWcCashEffect($Period) {
    return $Period.AccountsReceivableCashEffect + $Period.PrepaidsOtherCashEffect +
        $Period.AccountsPayableAccruedCashEffect + $Period.LeaseLiabilityCashEffect +
        $Period.UnearnedRevenueCashEffect
}

$fyCoreWcEffect = CoreWcCashEffect $fy
$cytdCoreWcEffect = CoreWcCashEffect $cytd
$pytdCoreWcEffect = CoreWcCashEffect $pytd
$ttmCoreWcEffect = $fyCoreWcEffect + $cytdCoreWcEffect - $pytdCoreWcEffect
$ttmCoreWcInvestment = -$ttmCoreWcEffect
$ttmContractReinvestment = -(Ttm 'ContractAcquisitionCostCashEffect')
$ttmNetBorrowing = (Ttm 'DebtProceedsNet') - (Ttm 'DebtRepayments')
$ttmOwnerCashFlow = (Ttm 'NetIncome') + (Ttm 'DandA') - (Ttm 'Capex') -
    $ttmCoreWcInvestment - $ttmContractReinvestment + $ttmNetBorrowing
$ttmOwnerCashFlowBeforeBorrowing = $ttmOwnerCashFlow - $ttmNetBorrowing

Write-Output ''
Write-Output 'TTM bridge (FY2026 + H1 FY2027 - H1 FY2026)'
$baselineKeys = @('Revenue','NetIncome','OperatingIncome','DandA','Capex','SBC','ContractCostAmortization','Restructuring','StrategicInvestmentGain')
foreach ($key in $baselineKeys) {
    Write-Output ("{0,-32} FY {1,8} + CYTD {2,8} - PYTD {3,8} = TTM {4,8}" -f $key,(Money $fy[$key]),(Money $cytd[$key]),(Money $pytd[$key]),(Money (Ttm $key)))
}
Write-Output ("{0,-32} FY {1,8} + CYTD {2,8} - PYTD {3,8} = TTM {4,8}" -f 'Core WC cash effect',(Money $fyCoreWcEffect),(Money $cytdCoreWcEffect),(Money $pytdCoreWcEffect),(Money $ttmCoreWcEffect))
Write-Output ("Core WC investment (negative = source): {0}" -f (Money $ttmCoreWcInvestment))
Write-Output ("Other reinvestment--contract costs:  {0}" -f (Money $ttmContractReinvestment))
Write-Output ("Net borrowing:                       {0}" -f (Money $ttmNetBorrowing))
Write-Output ("Raw owner cash flow before borrowing:{0}" -f (Money $ttmOwnerCashFlowBeforeBorrowing))
Write-Output ("Raw owner cash flow incl borrowing:  {0}" -f (Money $ttmOwnerCashFlow))

# Five-year history from filed statements.
$history = @(
    [ordered]@{FY=2022; Revenue=[decimal]26492; GrossProfit=[decimal]19466; OperatingIncome=[decimal]548; NetIncome=[decimal]1444; DandA=[decimal]3298; Capex=[decimal]717; SBC=[decimal]2779; AR=[decimal]-1824; Prepaid=[decimal]114; AP=[decimal]507; Lease=[decimal]-801; Unearned=[decimal]2629; ContractReinvestment=[decimal]2283},
    [ordered]@{FY=2023; Revenue=[decimal]31352; GrossProfit=[decimal]22992; OperatingIncome=[decimal]1030; NetIncome=[decimal]208; DandA=[decimal]3786; Capex=[decimal]798; SBC=[decimal]3279; AR=[decimal]-995; Prepaid=[decimal]-302; AP=[decimal]528; Lease=[decimal]-699; Unearned=[decimal]1744; ContractReinvestment=[decimal]2345},
    [ordered]@{FY=2024; Revenue=[decimal]34857; GrossProfit=[decimal]26316; OperatingIncome=[decimal]5011; NetIncome=[decimal]4136; DandA=[decimal]3959; Capex=[decimal]736; SBC=[decimal]2787; AR=[decimal]-659; Prepaid=[decimal]-843; AP=[decimal]-478; Lease=[decimal]-621; Unearned=[decimal]1623; ContractReinvestment=[decimal]1872},
    [ordered]@{FY=2025; Revenue=[decimal]37895; GrossProfit=[decimal]29252; OperatingIncome=[decimal]7205; NetIncome=[decimal]6197; DandA=[decimal]3477; Capex=[decimal]658; SBC=[decimal]3183; AR=[decimal]-490; Prepaid=[decimal]-1495; AP=[decimal]1089; Lease=[decimal]-548; Unearned=[decimal]1584; ContractReinvestment=[decimal]2121},
    [ordered]@{FY=2026; Revenue=[decimal]41525; GrossProfit=[decimal]32255; OperatingIncome=[decimal]8331; NetIncome=[decimal]7457; DandA=[decimal]3631; Capex=[decimal]594; SBC=[decimal]3509; AR=[decimal]-2160; Prepaid=[decimal]819; AP=[decimal]1014; Lease=[decimal]-567; Unearned=[decimal]2924; ContractReinvestment=[decimal]2811}
)

Write-Output ''
Write-Output 'Five-year ratios'
Write-Output 'FY | Gross margin | Op margin | Net margin | D&A/rev | Capex/rev | Core WC invest/rev | Contract reinvest/rev | Combined reinvest/rev | SBC/rev'
foreach ($h in $history) {
    $coreEffect = $h.AR + $h.Prepaid + $h.AP + $h.Lease + $h.Unearned
    $coreInvestment = -$coreEffect
    $combined = $coreInvestment + $h.ContractReinvestment
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9}" -f $h.FY,(Pct ($h.GrossProfit/$h.Revenue)),(Pct ($h.OperatingIncome/$h.Revenue)),(Pct ($h.NetIncome/$h.Revenue)),(Pct ($h.DandA/$h.Revenue)),(Pct ($h.Capex/$h.Revenue)),(Pct ($coreInvestment/$h.Revenue)),(Pct ($h.ContractReinvestment/$h.Revenue)),(Pct ($combined/$h.Revenue)),(Pct ($h.SBC/$h.Revenue)))
}

$ttmSubscriptionRevenue = Ttm 'SubscriptionRevenue'
$ttmSubscriptionCost = Ttm 'SubscriptionCost'
$ttmServicesRevenue = Ttm 'ProfessionalServicesRevenue'
$ttmServicesCost = Ttm 'ProfessionalServicesCost'
Write-Output ''
Write-Output 'Unit economics'
Write-Output ("FY2026 subscription gross margin: {0}" -f (Pct (($fy.SubscriptionRevenue-$fy.SubscriptionCost)/$fy.SubscriptionRevenue)))
Write-Output ("TTM subscription gross margin:    {0}" -f (Pct (($ttmSubscriptionRevenue-$ttmSubscriptionCost)/$ttmSubscriptionRevenue)))
Write-Output ("FY2026 services gross margin:     {0}" -f (Pct (($fy.ProfessionalServicesRevenue-$fy.ProfessionalServicesCost)/$fy.ProfessionalServicesRevenue)))
Write-Output ("TTM services gross margin:        {0}" -f (Pct (($ttmServicesRevenue-$ttmServicesCost)/$ttmServicesRevenue)))

# Rough, period-end operating return; this is not a forecast or normalized ROIC.
$cashAndMarketable = [decimal]11403
$debtCarrying = [decimal]39288
$equity = [decimal]38378
$investedCapital = $debtCarrying + $equity - $cashAndMarketable
$ttmTaxRate = (Ttm 'TaxExpense') / (Ttm 'PretaxIncome')
$ttmNopat = (Ttm 'OperatingIncome') * (1 - $ttmTaxRate)
Write-Output ("TTM tax rate:                     {0}" -f (Pct $ttmTaxRate))
Write-Output ("Period-end invested capital:      {0}" -f (Money $investedCapital))
Write-Output ("TTM NOPAT / period-end capital:   {0}" -f (Pct ($ttmNopat/$investedCapital)))

# Balance-sheet and share-count judgments used in the research report.
$minimumOperatingCash = [decimal]6000
$reportedExcessCash = $cashAndMarketable - $minimumOperatingCash
$completedAfterQuarterCashDeals = [decimal]5100 # Contentful 1.5bn + Fin/Intercom 3.6bn
$proFormaExcessCash = $reportedExcessCash - $completedAfterQuarterCashDeals
$strategicInvestments = [decimal]11324
$debtPrincipal = [decimal]39500
$coverShares = [decimal]823
$q2BasicWeightedShares = [decimal]820
$q2DilutedWeightedShares = [decimal]821
$asrCash = [decimal]25000
$companyExpectedAsrPrice = [decimal]182 # Investor Day estimate as of 2026-08-31
$initialAsrShares = [decimal]103
$estimatedTotalAsrShares = $asrCash / $companyExpectedAsrPrice
$estimatedAdditionalAsrShares = $estimatedTotalAsrShares - $initialAsrShares
# The company expected final settlement in October 2026 but had not published the
# actual settlement by the valuation date. This is therefore a derived estimate,
# not an observed count.
$bestSupportedDilutedShares = $coverShares - $estimatedAdditionalAsrShares +
    ($q2DilutedWeightedShares-$q2BasicWeightedShares)
Write-Output ''
Write-Output 'Balance-sheet/share calculations'
Write-Output ("Reported cash + marketable:        {0}" -f (Money $cashAndMarketable))
Write-Output ("Judged minimum operating cash:    {0}" -f (Money $minimumOperatingCash))
Write-Output ("Reported-date excess cash:         {0}" -f (Money $reportedExcessCash))
Write-Output ("Pro forma excess after 2 deals:    {0}" -f (Money $proFormaExcessCash))
Write-Output ("Strategic investments:             {0}" -f (Money $strategicInvestments))
Write-Output ("Debt principal:                    {0}" -f (Money $debtPrincipal))
Write-Output ("Estimated total ASR shares:         {0:N1} million" -f $estimatedTotalAsrShares)
Write-Output ("Estimated additional ASR shares:    {0:N1} million" -f $estimatedAdditionalAsrShares)
Write-Output ("Best-supported diluted shares:      {0:N1} million" -f $bestSupportedDilutedShares)
Write-Output ("Excess cash per diluted share:     {0:N2}" -f ($reportedExcessCash/$bestSupportedDilutedShares))
Write-Output ("Strategic investments/share:       {0:N2}" -f ($strategicInvestments/$bestSupportedDilutedShares))
Write-Output ("Debt principal/share:              {0:N2}" -f ($debtPrincipal/$bestSupportedDilutedShares))
