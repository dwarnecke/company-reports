# SNDK research-stage baseline calculations
# Units: USD millions except shares and per-share amounts.
# Sources: Sandisk FY2026 10-K, Q1 FY2027 10-Q, FY2025 10-K, and Q1 FY2027 earnings release.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal check required by the run policy.
[decimal]$known = [decimal]'1.1' + [decimal]'2.2'
if ($known -ne [decimal]'3.3') { throw 'Decimal arithmetic check failed.' }

# Inputs: fiscal-year statements.
$fy26 = [ordered]@{
    Revenue = [decimal]20248; GrossProfit = [decimal]14472; OperatingIncome = [decimal]12389
    NetIncome = [decimal]11433; CFO = [decimal]11671; DA = [decimal]149; Capex = [decimal]177; SBC = [decimal]232
    RAndD = [decimal]1328; FlashLoansIssued = [decimal]462; FlashLoansRepaid = [decimal]187
    # Cash-flow effects of changes in operating assets and liabilities; positive is a cash source.
    AR = [decimal]-3640; Inventory = [decimal]-619; AP = [decimal]109; RelatedAP = [decimal]60
    AccruedExpenses = [decimal]10; AccruedComp = [decimal]460; RefundLiability = [decimal]1374
    ContractLiability = [decimal]1217; IncomeTaxesPayable = [decimal]1370; OtherAssetsLiabilities = [decimal]-129
}
$fy25 = [ordered]@{
    Revenue = [decimal]7355; GrossProfit = [decimal]2212; OperatingIncome = [decimal]-1377
    NetIncome = [decimal]-1641; CFO = [decimal]84; DA = [decimal]163; Capex = [decimal]204; SBC = [decimal]182
    RAndD = [decimal]1132; FlashLoansIssued = [decimal]333; FlashLoansRepaid = [decimal]515
    AR = [decimal]-100; Inventory = [decimal]-160; AP = [decimal]93; RelatedAP = [decimal]-23
    AccruedExpenses = [decimal]-1; AccruedComp = [decimal]21; RefundLiability = [decimal]25
    ContractLiability = [decimal]-11; IncomeTaxesPayable = [decimal]0; OtherAssetsLiabilities = [decimal]-224
}
$fy24 = [ordered]@{
    Revenue = [decimal]6663; GrossProfit = [decimal]1072; OperatingIncome = [decimal]-468
    NetIncome = [decimal]-672; CFO = [decimal]-309; DA = [decimal]224; Capex = [decimal]166; SBC = [decimal]149
    RAndD = [decimal]1061; FlashLoansIssued = [decimal]243; FlashLoansRepaid = [decimal]482
    AR = [decimal]-395; Inventory = [decimal]314; AP = [decimal]32; RelatedAP = [decimal]21
    AccruedExpenses = [decimal]-30; AccruedComp = [decimal]99; RefundLiability = [decimal]-38
    ContractLiability = [decimal]17; IncomeTaxesPayable = [decimal]0; OtherAssetsLiabilities = [decimal]-106
}
$fy23 = [ordered]@{
    Revenue = [decimal]6086; OperatingIncome = [decimal]-2035; NetIncome = [decimal]-2143
    DA = [decimal]448; Capex = [decimal]219; SBC = [decimal]165; RAndD = [decimal]1167
    FlashLoansIssued = [decimal]627; FlashLoansRepaid = [decimal]641
}

# Inputs: first-quarter comparative statements.
$q1fy27 = [ordered]@{
    Revenue = [decimal]11031; GrossProfit = [decimal]9378; OperatingIncome = [decimal]8780
    NetIncome = [decimal]8101; CFO = [decimal]6363; DA = [decimal]43; Capex = [decimal]54; SBC = [decimal]91
    RAndD = [decimal]384; FlashLoansIssued = [decimal]151; FlashLoansRepaid = [decimal]3
    AR = [decimal]-1877; Inventory = [decimal]-318; AP = [decimal]197; RelatedAP = [decimal]89
    AccruedExpenses = [decimal]-24; AccruedComp = [decimal]-215; RefundLiability = [decimal]97
    ContractLiability = [decimal]287; IncomeTaxesPayable = [decimal]403; OtherAssetsLiabilities = [decimal]14
}
$q1fy26 = [ordered]@{
    Revenue = [decimal]2308; GrossProfit = [decimal]687; OperatingIncome = [decimal]176
    NetIncome = [decimal]112; CFO = [decimal]488; DA = [decimal]36; Capex = [decimal]50; SBC = [decimal]53
    RAndD = [decimal]316; FlashLoansIssued = [decimal]87; FlashLoansRepaid = [decimal]97
    AR = [decimal]-125; Inventory = [decimal]172; AP = [decimal]30; RelatedAP = [decimal]86
    AccruedExpenses = [decimal]-65; AccruedComp = [decimal]35; RefundLiability = [decimal]25
    ContractLiability = [decimal]-3; IncomeTaxesPayable = [decimal]-40; OtherAssetsLiabilities = [decimal]135
}

function Get-TotalWorkingCapitalInvestment($period) {
    # Negative of the total cash-flow effect: positive result means cash invested.
    [decimal]$cashEffect = $period.AR + $period.Inventory + $period.AP + $period.RelatedAP +
        $period.AccruedExpenses + $period.AccruedComp + $period.RefundLiability +
        $period.ContractLiability + $period.IncomeTaxesPayable + $period.OtherAssetsLiabilities
    return -$cashEffect
}

function Get-CoreWorkingCapitalInvestment($period) {
    # Excludes income-tax payable and the opaque "other assets and liabilities, net" line.
    [decimal]$cashEffect = $period.AR + $period.Inventory + $period.AP + $period.RelatedAP +
        $period.AccruedExpenses + $period.AccruedComp + $period.RefundLiability + $period.ContractLiability
    return -$cashEffect
}

function Get-TTM([decimal]$annual, [decimal]$currentQuarter, [decimal]$priorQuarter) {
    return $annual + $currentQuarter - $priorQuarter
}

$metrics = 'Revenue','GrossProfit','OperatingIncome','NetIncome','CFO','DA','Capex','SBC','RAndD'
$ttm = [ordered]@{}
foreach ($metric in $metrics) {
    $ttm[$metric] = Get-TTM $fy26[$metric] $q1fy27[$metric] $q1fy26[$metric]
}

$fy26.TotalWCInvestment = Get-TotalWorkingCapitalInvestment $fy26
$fy25.TotalWCInvestment = Get-TotalWorkingCapitalInvestment $fy25
$fy24.TotalWCInvestment = Get-TotalWorkingCapitalInvestment $fy24
$q1fy27.TotalWCInvestment = Get-TotalWorkingCapitalInvestment $q1fy27
$q1fy26.TotalWCInvestment = Get-TotalWorkingCapitalInvestment $q1fy26
$ttm.TotalWCInvestment = Get-TTM $fy26.TotalWCInvestment $q1fy27.TotalWCInvestment $q1fy26.TotalWCInvestment

$fy26.CoreWCInvestment = Get-CoreWorkingCapitalInvestment $fy26
$fy25.CoreWCInvestment = Get-CoreWorkingCapitalInvestment $fy25
$fy24.CoreWCInvestment = Get-CoreWorkingCapitalInvestment $fy24
$q1fy27.CoreWCInvestment = Get-CoreWorkingCapitalInvestment $q1fy27
$q1fy26.CoreWCInvestment = Get-CoreWorkingCapitalInvestment $q1fy26
$ttm.CoreWCInvestment = Get-TTM $fy26.CoreWCInvestment $q1fy27.CoreWCInvestment $q1fy26.CoreWCInvestment

foreach ($period in @($fy26,$fy25,$fy24,$q1fy27,$q1fy26)) {
    $period.FlashLoanNetInvestment = $period.FlashLoansIssued - $period.FlashLoansRepaid
}
$ttm.FlashLoanNetInvestment = Get-TTM $fy26.FlashLoanNetInvestment $q1fy27.FlashLoanNetInvestment $q1fy26.FlashLoanNetInvestment
$ttm.UnadjustedFCF = $ttm.CFO - $ttm.Capex
$fy26.UnadjustedFCF = $fy26.CFO - $fy26.Capex
$fy25.UnadjustedFCF = $fy25.CFO - $fy25.Capex
$fy24.UnadjustedFCF = $fy24.CFO - $fy24.Capex

# End-market TTM revenue.
[decimal]$ttmDatacenter = Get-TTM ([decimal]5153) ([decimal]4802) ([decimal]269)
[decimal]$ttmEdge = Get-TTM ([decimal]12160) ([decimal]5832) ([decimal]1387)
[decimal]$ttmConsumer = Get-TTM ([decimal]2935) ([decimal]397) ([decimal]652)
if (($ttmDatacenter + $ttmEdge + $ttmConsumer) -ne $ttm.Revenue) { throw 'End-market TTM revenue does not reconcile.' }

# Post-split share information.
[decimal]$splitRatio = [decimal]8
[decimal]$basicOutstandingPreSplit = [decimal]'142.289365'
[decimal]$q1DilutedWAPreSplit = [decimal]154
[decimal]$q2GuidedDilutedPreSplit = [decimal]151
[decimal]$basicOutstandingPostSplit = $basicOutstandingPreSplit * $splitRatio
[decimal]$q1DilutedWAPostSplit = $q1DilutedWAPreSplit * $splitRatio
[decimal]$q2GuidedDilutedPostSplit = $q2GuidedDilutedPreSplit * $splitRatio

# Reconciliation checks against reported cash-flow totals.
if ($fy26.TotalWCInvestment -ne [decimal]-212) { throw 'FY2026 working-capital reconciliation failed.' }
if ($fy25.TotalWCInvestment -ne [decimal]380) { throw 'FY2025 working-capital reconciliation failed.' }
if ($fy24.TotalWCInvestment -ne [decimal]86) { throw 'FY2024 working-capital reconciliation failed.' }
if ($q1fy27.TotalWCInvestment -ne [decimal]1347) { throw 'Q1 FY2027 working-capital reconciliation failed.' }
if ($q1fy26.TotalWCInvestment -ne [decimal]-250) { throw 'Q1 FY2026 working-capital reconciliation failed.' }

Write-Output 'Decimal test: 1.1 + 2.2 = 3.3 (passed)'
Write-Output 'USD millions unless noted'
Write-Output ('Metric | TTM | FY2026 | FY2025 | FY2024')
foreach ($metric in @('Revenue','OperatingIncome','NetIncome','CFO','Capex','UnadjustedFCF','DA','TotalWCInvestment','CoreWCInvestment','SBC','RAndD','FlashLoanNetInvestment')) {
    Write-Output ('{0} | {1} | {2} | {3} | {4}' -f $metric,$ttm[$metric],$fy26[$metric],$fy25[$metric],$fy24[$metric])
}
Write-Output ('TTM gross margin: {0:N2}%' -f (($ttm.GrossProfit / $ttm.Revenue) * [decimal]100))
Write-Output ('TTM operating margin: {0:N2}%' -f (($ttm.OperatingIncome / $ttm.Revenue) * [decimal]100))
Write-Output ('TTM end markets: Datacenter {0}; Edge {1}; Consumer {2}' -f $ttmDatacenter,$ttmEdge,$ttmConsumer)
Write-Output ('Post-split basic outstanding at 2026-10-26: {0:N6} million' -f $basicOutstandingPostSplit)
Write-Output ('Post-split Q1 diluted weighted average: {0:N0} million' -f $q1DilutedWAPostSplit)
Write-Output ('Post-split Q2 guided diluted shares: approximately {0:N0} million' -f $q2GuidedDilutedPostSplit)
Write-Output ('Cycle context FY2023: revenue {0}; operating income {1}; net income {2}; D&A {3}; capex {4}; SBC {5}; R&D {6}; net Flash Ventures loan investment {7}' -f $fy23.Revenue,$fy23.OperatingIncome,$fy23.NetIncome,$fy23.DA,$fy23.Capex,$fy23.SBC,$fy23.RAndD,($fy23.FlashLoansIssued-$fy23.FlashLoansRepaid))
