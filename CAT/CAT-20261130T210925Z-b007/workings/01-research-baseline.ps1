$ErrorActionPreference = 'Stop'

# USD millions unless indicated. FY inputs are Caterpillar's 2025 and 2022
# Forms 10-K, Statements 1 and 5 and the stock-based compensation notes.
# Interim inputs are its September 2026 Form 10-Q and October 29, 2026 earnings release.
# Working-capital inputs are signed cash movements in this order:
# trade receivables, inventory, payables, accrued expenses, wages, customer advances,
# other assets and other liabilities. Capex and acquisitions are positive cash uses.
$periods = @(
    @{Name='FY2025'; Revenue=67589; OperatingProfit=11151; NetIncome=8884; DA=2262; Capex=2821; LeaseCapex=1465; SBC=242; Acquisitions=47; RD=2148; CFO=11739; WC=@(-2138,-1477,1179,438,187,1933,-176,-294)}
    @{Name='FY2024'; Revenue=64809; OperatingProfit=13072; NetIncome=10792; DA=2153; Capex=1988; LeaseCapex=1227; SBC=223; Acquisitions=34; RD=2107; CFO=12035; WC=@(-160,-414,-282,191,-363,370,-97,-104)}
    @{Name='FY2023'; Revenue=67060; OperatingProfit=12966; NetIncome=10335; DA=2144; Capex=1597; LeaseCapex=1495; SBC=208; Acquisitions=75; RD=2108; CFO=12885; WC=@(-437,-364,-754,796,486,80,-95,439)}
    @{Name='FY2022'; Revenue=59427; OperatingProfit=7904; NetIncome=6705; DA=2219; Capex=1296; LeaseCapex=1303; SBC=193; Acquisitions=88; RD=1814; CFO=7766; WC=@(-220,-2589,798,317,90,768,-210,-754)}
    @{Name='FY2021'; Revenue=50971; OperatingProfit=6878; NetIncome=6489; DA=2352; Capex=1093; LeaseCapex=1379; SBC=200; Acquisitions=490; RD=1686; CFO=7198; WC=@(-1259,-2586,2041,196,1107,34,-97,-83)}
    @{Name='FY2020'; Revenue=41748; OperatingProfit=4553; NetIncome=2998; DA=2432; Capex=978; LeaseCapex=1137; SBC=202; Acquisitions=111; RD=1415; CFO=6327; WC=@(1442,-34,98,-366,-544,-126,-201,-686)}
    @{Name='9M2026'; Revenue=58640; OperatingProfit=11594; NetIncome=9429; DA=1826; Capex=2012; LeaseCapex=1214; SBC=227; Acquisitions=893; RD=1749; CFO=10593; WC=@(-3761,-4118,1752,354,107,4002,-251,237)}
    @{Name='9M2025'; Revenue=48456; OperatingProfit=8491; NetIncome=6482; DA=1664; Capex=1923; LeaseCapex=1021; SBC=202; Acquisitions=26; RD=1586; CFO=8148; WC=@(-788,-2015,1086,51,-296,1649,-138,-355)}
)
$commonSharesAtSeptember30 = [decimal]457594174
$octoberASRSharesMillions = [decimal]0.4
$quarterlyDilutionMillions = [decimal]1.8
$mpCurrentDebt = [decimal]36
$mpNoncurrentDebt = [decimal]10614
$financeShortDebt = [decimal]4855
$financeCurrentTermDebt = [decimal]8144
$financeNoncurrentDebt = [decimal]21552
$consolidatedCash = [decimal]7929
$industrialCash = [decimal]7102
$fabickCashAtClosing = [decimal]1240
$fabickEstimatedHoldback = [decimal]165
$fy2025Restructuring = [decimal]444 # Operating-profit reconciliation.
$nineMonth2025Restructuring = [decimal]125
$nineMonth2026Restructuring = [decimal]284
$nineMonth2026TariffRecovery = [decimal]520
$mpCFO = @{FY2025=[decimal]12278; NineMonth2026=[decimal]11534; NineMonth2025=[decimal]7745}
$mpCapex = @{FY2025=[decimal]2794; NineMonth2026=[decimal]2009; NineMonth2025=[decimal]1944}
$mpDA = @{FY2025=[decimal]1497; NineMonth2026=[decimal]1225; NineMonth2025=[decimal]1096}
$receivableAdditions = @{FY2025=[decimal]15329; NineMonth2026=[decimal]13123; NineMonth2025=[decimal]10964}
$receivableCollections = @{FY2025=[decimal]13515; NineMonth2026=[decimal]12149; NineMonth2025=[decimal]9890}
$receivableSales = @{FY2025=[decimal]71; NineMonth2026=[decimal]56; NineMonth2025=[decimal]26}

function Get-WorkingCapitalInvestment {
    param([decimal[]]$CashFlows)
    $investment = [decimal]0
    foreach ($flow in $CashFlows) {
        $investment -= $flow
    }
    return $investment
}

if ((Get-WorkingCapitalInvestment -CashFlows @(-100,40)) -ne [decimal]60) {
    throw 'Working-capital sign check failed.'
}

$lines = @('Revenue','OperatingProfit','NetIncome','DA','Capex','LeaseCapex','SBC','Acquisitions','RD','CFO','WorkingCapitalInvestment','GrossCapex','OperatingMarginPct')
$results = [ordered]@{}
foreach ($period in $periods) {
    $result = [ordered]@{}
    foreach ($line in $lines[0..9]) {
        $result[$line] = [decimal]$period[$line]
    }
    $result['WorkingCapitalInvestment'] = Get-WorkingCapitalInvestment $period.WC
    $result['GrossCapex'] = $result['Capex'] + $result['LeaseCapex']
    $result['OperatingMarginPct'] = [decimal]100 * $result['OperatingProfit'] / $result['Revenue']
    $results[$period.Name] = $result
}

$ttm = [ordered]@{}
foreach ($line in $lines[0..11]) {
    $ttm[$line] = $results['FY2025'][$line] + $results['9M2026'][$line] - $results['9M2025'][$line]
}
$ttm['OperatingMarginPct'] = [decimal]100 * $ttm['OperatingProfit'] / $ttm['Revenue']
$results['TTM September 2026'] = $ttm

foreach ($entry in $results.GetEnumerator()) {
    Write-Output $entry.Key
    foreach ($line in $lines) {
        Write-Output ('  {0,-26} {1,12:N2}' -f $line,$entry.Value[$line])
    }
}

$industrialDebt = $mpCurrentDebt + $mpNoncurrentDebt
$financeDebt = $financeShortDebt + $financeCurrentTermDebt + $financeNoncurrentDebt
$ttmRestructuring = $fy2025Restructuring + $nineMonth2026Restructuring - $nineMonth2025Restructuring
$supplementalOperatingProfit = $ttm['OperatingProfit'] + $ttmRestructuring - $nineMonth2026TariffRecovery
$shareProxy = $commonSharesAtSeptember30 / [decimal]1000000 - $octoberASRSharesMillions + $quarterlyDilutionMillions
$ttmMPCFO = $mpCFO.FY2025 + $mpCFO.NineMonth2026 - $mpCFO.NineMonth2025
$ttmMPCapex = $mpCapex.FY2025 + $mpCapex.NineMonth2026 - $mpCapex.NineMonth2025
$ttmAdvances = [decimal]$periods[0].WC[5] + [decimal]$periods[6].WC[5] - [decimal]$periods[7].WC[5]
$ttmReceivableAdditions = $receivableAdditions.FY2025 + $receivableAdditions.NineMonth2026 - $receivableAdditions.NineMonth2025
$ttmReceivableCollections = $receivableCollections.FY2025 + $receivableCollections.NineMonth2026 - $receivableCollections.NineMonth2025
$ttmReceivableSales = $receivableSales.FY2025 + $receivableSales.NineMonth2026 - $receivableSales.NineMonth2025

[pscustomobject][ordered]@{
    IndustrialDebt = $industrialDebt
    FinanceDebt = $financeDebt
    ConsolidatedDebt = $industrialDebt + $financeDebt
    ConsolidatedNetDebt = $industrialDebt + $financeDebt - $consolidatedCash
    IndustrialExternalDebtLessCash = $industrialDebt - $industrialCash
    FabickKnownAndEstimatedCash = $fabickCashAtClosing + $fabickEstimatedHoldback
    IndicativeDilutedSharesMillions = $shareProxy
    TTMRestructuringAdjustment = $ttmRestructuring
    TTMOperatingProfitBeforeRestructuringAndTariffRecovery = $supplementalOperatingProfit
    CorrespondingOperatingMarginPct = [decimal]100 * $supplementalOperatingProfit / $ttm['Revenue']
    TTMCustomerAdvanceInflows = $ttmAdvances
    TTMWorkingCapitalInvestmentBeforeAdvances = $ttm['WorkingCapitalInvestment'] + $ttmAdvances
    TTMNetInvestmentInFinanceReceivables = $ttmReceivableAdditions - $ttmReceivableCollections - $ttmReceivableSales
    TTMIndustrialCFO = $ttmMPCFO
    TTMIndustrialGrossCapex = $ttmMPCapex
    TTMIndustrialDandA = $mpDA.FY2025 + $mpDA.NineMonth2026 - $mpDA.NineMonth2025
    TTMIndustrialCFOlessGrossCapex = $ttmMPCFO - $ttmMPCapex
} | Format-List
