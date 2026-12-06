# Micron Technology research-stage baseline calculations
# Units: USD millions except shares (millions), percentages, and per-share amounts.
# Source inputs: Micron FY2026 Form 10-K, pp. 56, 69, 92-93; FY2024 Form 10-K, pp. 56, 62-63.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known-calculation check required by the common policy.
[decimal]$knownA = 3
[decimal]$knownB = 2
if (($knownA + $knownB) -ne [decimal]5) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output 'Decimal check: 3 + 2 = 5 (passed)'

$years = @(
    [pscustomobject]@{
        FiscalYear = 2026
        Revenue = [decimal]133188
        OperatingIncome = [decimal]99340
        NetIncome = [decimal]84969
        DandA = [decimal]9503
        CashFromOperations = [decimal]89675
        ResearchAndDevelopment = [decimal]5650
        GrossPPECapex = [decimal]30712
        EquipmentContractPayments = [decimal]0
        GovernmentCapexProceeds = [decimal]3316
        PPESaleProceeds = [decimal]29
        SBCExpense = [decimal]1282
        ReceivablesCashImpact = [decimal]-25206
        InventoryCashImpact = [decimal]-2017
        AccountsPayableAndAccruedCashImpact = [decimal]8707
        OtherCurrentLiabilitiesCashImpact = [decimal]3141
        NonmarketableEquityPurchases = [decimal]1046
        DilutedWeightedAverageShares = [decimal]1143
    },
    [pscustomobject]@{
        FiscalYear = 2025
        Revenue = [decimal]37378
        OperatingIncome = [decimal]9770
        NetIncome = [decimal]8539
        DandA = [decimal]8352
        CashFromOperations = [decimal]17525
        ResearchAndDevelopment = [decimal]3798
        GrossPPECapex = [decimal]15857
        EquipmentContractPayments = [decimal]0
        GovernmentCapexProceeds = [decimal]2005
        PPESaleProceeds = [decimal]48
        SBCExpense = [decimal]975
        ReceivablesCashImpact = [decimal]-1776
        InventoryCashImpact = [decimal]520
        AccountsPayableAndAccruedCashImpact = [decimal]862
        OtherCurrentLiabilitiesCashImpact = [decimal]-272
        NonmarketableEquityPurchases = [decimal]34
        DilutedWeightedAverageShares = [decimal]1125
    },
    [pscustomobject]@{
        FiscalYear = 2024
        Revenue = [decimal]25111
        OperatingIncome = [decimal]1304
        NetIncome = [decimal]778
        DandA = [decimal]7780
        CashFromOperations = [decimal]8507
        ResearchAndDevelopment = [decimal]3430
        GrossPPECapex = [decimal]8386
        EquipmentContractPayments = [decimal]149
        GovernmentCapexProceeds = [decimal]315
        PPESaleProceeds = [decimal]99
        SBCExpense = [decimal]821
        ReceivablesCashImpact = [decimal]-3581
        InventoryCashImpact = [decimal]-488
        AccountsPayableAndAccruedCashImpact = [decimal]1915
        OtherCurrentLiabilitiesCashImpact = [decimal]989
        NonmarketableEquityPurchases = [decimal]10
        DilutedWeightedAverageShares = [decimal]1118
    },
    [pscustomobject]@{
        FiscalYear = 2023
        Revenue = [decimal]15540
        OperatingIncome = [decimal]-5745
        NetIncome = [decimal]-5833
        DandA = [decimal]7756
        CashFromOperations = [decimal]1559
        ResearchAndDevelopment = [decimal]3114
        GrossPPECapex = [decimal]7676
        EquipmentContractPayments = [decimal]138
        GovernmentCapexProceeds = [decimal]710
        PPESaleProceeds = [decimal]92
        SBCExpense = [decimal]557
        ReceivablesCashImpact = [decimal]2763
        InventoryCashImpact = [decimal]-3555
        AccountsPayableAndAccruedCashImpact = [decimal]-1302
        OtherCurrentLiabilitiesCashImpact = [decimal]-817
        # Not presented as a separate cash-flow line in this filing.
        NonmarketableEquityPurchases = $null
        DilutedWeightedAverageShares = [decimal]1093
    },
    [pscustomobject]@{
        FiscalYear = 2022
        Revenue = [decimal]30758
        OperatingIncome = [decimal]9702
        NetIncome = [decimal]8687
        DandA = [decimal]7116
        CashFromOperations = [decimal]15181
        ResearchAndDevelopment = [decimal]3011
        GrossPPECapex = [decimal]12067
        EquipmentContractPayments = [decimal]141
        GovernmentCapexProceeds = [decimal]115
        PPESaleProceeds = [decimal]888
        SBCExpense = [decimal]496
        ReceivablesCashImpact = [decimal]190
        InventoryCashImpact = [decimal]-2179
        AccountsPayableAndAccruedCashImpact = [decimal]334
        OtherCurrentLiabilitiesCashImpact = [decimal]400
        # Not presented as a separate cash-flow line in this filing.
        NonmarketableEquityPurchases = $null
        DilutedWeightedAverageShares = [decimal]1122
    }
)

$results = foreach ($year in $years) {
    [decimal]$workingCapitalCashImpact =
        $year.ReceivablesCashImpact +
        $year.InventoryCashImpact +
        $year.AccountsPayableAndAccruedCashImpact +
        $year.OtherCurrentLiabilitiesCashImpact

    [decimal]$workingCapitalInvestment = -$workingCapitalCashImpact
    [decimal]$netPPECapex =
        $year.GrossPPECapex +
        $year.EquipmentContractPayments -
        $year.GovernmentCapexProceeds -
        $year.PPESaleProceeds

    [decimal]$cashAfterNetPPECapex = $year.CashFromOperations - $netPPECapex

    [pscustomobject]@{
        FiscalYear = $year.FiscalYear
        Revenue = $year.Revenue
        RevenueGrowthPct = $null
        OperatingMarginPct = [decimal]100 * $year.OperatingIncome / $year.Revenue
        NetMarginPct = [decimal]100 * $year.NetIncome / $year.Revenue
        DandA = $year.DandA
        CashFromOperations = $year.CashFromOperations
        ResearchAndDevelopment = $year.ResearchAndDevelopment
        GrossPPECapex = $year.GrossPPECapex
        NetPPECapex = $netPPECapex
        CashAfterNetPPECapex = $cashAfterNetPPECapex
        GrossCapexPctRevenue = [decimal]100 * $year.GrossPPECapex / $year.Revenue
        WorkingCapitalInvestment = $workingCapitalInvestment
        SBCExpense = $year.SBCExpense
        NonmarketableEquityPurchases = $year.NonmarketableEquityPurchases
        DilutedWeightedAverageShares = $year.DilutedWeightedAverageShares
    }
}

for ($index = 0; $index -lt ($results.Count - 1); $index++) {
    $results[$index].RevenueGrowthPct =
        [decimal]100 * ($results[$index].Revenue / $results[$index + 1].Revenue - [decimal]1)
}

Write-Output ''
Write-Output 'Derived baseline results (USD millions except percentages and shares):'
foreach ($result in $results) {
    $growth = if ($null -eq $result.RevenueGrowthPct) { 'n/a' } else { '{0:N1}%' -f $result.RevenueGrowthPct }
    $equityPurchases = if ($null -eq $result.NonmarketableEquityPurchases) { 'not separately disclosed' } else { '{0:N0}' -f $result.NonmarketableEquityPurchases }
    Write-Output (
        'FY{0}: revenue={1:N0}; revenue growth={2}; operating margin={3:N1}%; net margin={4:N1}%; D&A={5:N0}; CFO={6:N0}; R&D={7:N0}; gross PP&E capex={8:N0}; net PP&E capex={9:N0}; cash after net PP&E capex={10:N0}; gross capex/revenue={11:N1}%; working-capital investment={12:N0}; SBC expense={13:N0}; nonmarketable equity purchases={14}; diluted weighted-average shares={15:N0}' -f
        $result.FiscalYear, $result.Revenue, $growth, $result.OperatingMarginPct,
        $result.NetMarginPct, $result.DandA, $result.CashFromOperations,
        $result.ResearchAndDevelopment, $result.GrossPPECapex, $result.NetPPECapex,
        $result.CashAfterNetPPECapex, $result.GrossCapexPctRevenue,
        $result.WorkingCapitalInvestment, $result.SBCExpense,
        $equityPurchases, $result.DilutedWeightedAverageShares
    )
}

Write-Output 'Definition: working-capital investment = -(cash-flow effects of receivables + inventory + accounts payable/accrued expenses + other current liabilities).'
Write-Output 'Definition: net PP&E capex = gross PP&E expenditures + equipment-contract payments - government capex proceeds - PP&E sale proceeds.'
Write-Output 'Cash after net PP&E capex is an analytical measure, not a Micron GAAP or non-GAAP measure.'
Write-Output 'Non-marketable equity purchases are shown separately and are not treated as operating reinvestment.'

# Balance-sheet bridge for later valuation work. Customer deposits are not debt,
# but they are refundable when Micron performs its obligations under the SCAs.
[decimal]$cashAndMarketableInvestments = 73450
[decimal]$debtAndFinanceLeasesCarryingValue = 5179
[decimal]$strategicCustomerAgreementDeposits = 12747
[decimal]$headlineNetCash = $cashAndMarketableInvestments - $debtAndFinanceLeasesCarryingValue
[decimal]$depositAdjustedNetCash = $headlineNetCash - $strategicCustomerAgreementDeposits

Write-Output ''
Write-Output 'Balance-sheet bridge at September 3, 2026 (USD millions):'
Write-Output ("Headline net cash: {0:N0}" -f $headlineNetCash)
Write-Output ("Net cash after treating refundable SCA deposits as liability-like: {0:N0}" -f $depositAdjustedNetCash)
