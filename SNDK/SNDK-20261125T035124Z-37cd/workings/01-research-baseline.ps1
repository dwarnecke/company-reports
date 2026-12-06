# Sandisk research-stage baseline calculations.
# All dollar inputs are USD millions unless stated otherwise.
# TTM convention: FY2026 + Q1 FY2027 - Q1 FY2026.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known arithmetic check required by the common policy.
[decimal]$checkA = 2
[decimal]$checkB = 3
if (($checkA + $checkB) -ne 5) { throw 'Decimal arithmetic check failed.' }

# Income statement and reinvestment inputs.
$fy26 = [ordered]@{
    Revenue = [decimal]20248; GrossProfit = [decimal]14472; OperatingIncome = [decimal]12389; NetIncome = [decimal]11433
    DA = [decimal]149; Capex = [decimal]177; SBC = [decimal]232; OperatingCashFlow = [decimal]11671
    DatacenterRevenue = [decimal]5153; EdgeRevenue = [decimal]12160; ConsumerRevenue = [decimal]2935
    FlashNotesIssued = [decimal]462; FlashNotesRepaid = [decimal]187; FlashDistributions = [decimal]0
}
$fy25 = [ordered]@{
    Revenue = [decimal]7355; GrossProfit = [decimal]2212; OperatingIncome = [decimal]-1377; NetIncome = [decimal]-1641
    DA = [decimal]163; Capex = [decimal]204; SBC = [decimal]182; OperatingCashFlow = [decimal]84
    DatacenterRevenue = [decimal]960; EdgeRevenue = [decimal]4127; ConsumerRevenue = [decimal]2268
    FlashNotesIssued = [decimal]333; FlashNotesRepaid = [decimal]515; FlashDistributions = [decimal]176
}
$fy24 = [ordered]@{
    Revenue = [decimal]6663; GrossProfit = [decimal]1072; OperatingIncome = [decimal]-468; NetIncome = [decimal]-672
    DA = [decimal]224; Capex = [decimal]166; SBC = [decimal]149; OperatingCashFlow = [decimal]-309
    DatacenterRevenue = [decimal]325; EdgeRevenue = [decimal]4069; ConsumerRevenue = [decimal]2269
    FlashNotesIssued = [decimal]243; FlashNotesRepaid = [decimal]482; FlashDistributions = [decimal]0
}
$q1fy27 = [ordered]@{
    Revenue = [decimal]11031; GrossProfit = [decimal]9378; OperatingIncome = [decimal]8780; NetIncome = [decimal]8101
    DA = [decimal]43; Capex = [decimal]54; SBC = [decimal]91; OperatingCashFlow = [decimal]6363
    DatacenterRevenue = [decimal]4802; EdgeRevenue = [decimal]5832; ConsumerRevenue = [decimal]397
    FlashNotesIssued = [decimal]151; FlashNotesRepaid = [decimal]3; FlashDistributions = [decimal]0
}
$q1fy26 = [ordered]@{
    Revenue = [decimal]2308; GrossProfit = [decimal]687; OperatingIncome = [decimal]176; NetIncome = [decimal]112
    DA = [decimal]36; Capex = [decimal]50; SBC = [decimal]53; OperatingCashFlow = [decimal]488
    DatacenterRevenue = [decimal]269; EdgeRevenue = [decimal]1387; ConsumerRevenue = [decimal]652
    FlashNotesIssued = [decimal]87; FlashNotesRepaid = [decimal]97; FlashDistributions = [decimal]0
}

# Cash-flow-statement effects of changes in operating assets and liabilities,
# excluding income taxes payable. Positive effects are cash sources. This broad
# definition includes AR, inventory, trade/related AP, accrued expenses and
# compensation, refund liabilities, contract liabilities, and other operating
# assets/liabilities. "Investment" below reverses the sign, so a cash use is positive.
$wcEffects = [ordered]@{
    FY2026 = @([decimal]-3640,[decimal]-619,[decimal]109,[decimal]60,[decimal]10,[decimal]460,[decimal]1374,[decimal]1217,[decimal]-129)
    FY2025 = @([decimal]-100,[decimal]-160,[decimal]93,[decimal]-23,[decimal]-1,[decimal]21,[decimal]25,[decimal]-11,[decimal]-224)
    FY2024 = @([decimal]-395,[decimal]314,[decimal]32,[decimal]21,[decimal]-30,[decimal]99,[decimal]-38,[decimal]17,[decimal]-106)
    Q1FY2027 = @([decimal]-1877,[decimal]-318,[decimal]197,[decimal]89,[decimal]-24,[decimal]-215,[decimal]97,[decimal]287,[decimal]14)
    Q1FY2026 = @([decimal]-125,[decimal]172,[decimal]30,[decimal]86,[decimal]-65,[decimal]35,[decimal]25,[decimal]-3,[decimal]135)
}

# Share inputs are pre-split millions except the exact outstanding-share figure.
[decimal]$stockSplitRatio = 8
[decimal]$q1DilutedWeightedAveragePreSplit = 154
[decimal]$q2GuidedDilutedSharesPreSplit = 151
[decimal]$basicSharesOutstandingOct26Exact = 142289365

function Get-Ttm([string]$key) {
    return [decimal]$fy26[$key] + [decimal]$q1fy27[$key] - [decimal]$q1fy26[$key]
}

function Get-Sum([decimal[]]$values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += $value }
    return $sum
}

function Get-FlashNetInvestment($period) {
    return [decimal]$period.FlashNotesIssued - [decimal]$period.FlashNotesRepaid - [decimal]$period.FlashDistributions
}

$results = [ordered]@{}
foreach ($key in @('Revenue','GrossProfit','OperatingIncome','NetIncome','DA','Capex','SBC','OperatingCashFlow','DatacenterRevenue','EdgeRevenue','ConsumerRevenue')) {
    $results[$key] = Get-Ttm $key
}
$results['WorkingCapitalInvestmentFY2026'] = -1 * (Get-Sum $wcEffects.FY2026)
$results['WorkingCapitalInvestmentFY2025'] = -1 * (Get-Sum $wcEffects.FY2025)
$results['WorkingCapitalInvestmentFY2024'] = -1 * (Get-Sum $wcEffects.FY2024)
$results['WorkingCapitalInvestmentTTM'] = -1 * ((Get-Sum $wcEffects.FY2026) + (Get-Sum $wcEffects.Q1FY2027) - (Get-Sum $wcEffects.Q1FY2026))
$results['FlashNetInvestmentFY2026'] = Get-FlashNetInvestment $fy26
$results['FlashNetInvestmentFY2025'] = Get-FlashNetInvestment $fy25
$results['FlashNetInvestmentFY2024'] = Get-FlashNetInvestment $fy24
$results['FlashNetInvestmentTTM'] = (Get-FlashNetInvestment $fy26) + (Get-FlashNetInvestment $q1fy27) - (Get-FlashNetInvestment $q1fy26)
$results['NanyaStrategicEquityInvestmentFY2026'] = [decimal]970
$results['NanyaStrategicEquityInvestmentFY2025'] = [decimal]0
$results['NanyaStrategicEquityInvestmentFY2024'] = [decimal]0
$results['NanyaStrategicEquityInvestmentTTM'] = [decimal]970
$results['TotalOtherReinvestmentFY2026'] = $results.FlashNetInvestmentFY2026 + $results.NanyaStrategicEquityInvestmentFY2026
$results['TotalOtherReinvestmentFY2025'] = $results.FlashNetInvestmentFY2025 + $results.NanyaStrategicEquityInvestmentFY2025
$results['TotalOtherReinvestmentFY2024'] = $results.FlashNetInvestmentFY2024 + $results.NanyaStrategicEquityInvestmentFY2024
$results['TotalOtherReinvestmentTTM'] = $results.FlashNetInvestmentTTM + $results.NanyaStrategicEquityInvestmentTTM
$results['OperatingSpecialChargesTTM'] = [decimal]79 + [decimal]0 - [decimal]16
$results['EquitySecuritiesGainTTM'] = [decimal]808 + [decimal]513 - [decimal]0
$results['Q1DilutedWeightedAveragePostSplitMillions'] = $q1DilutedWeightedAveragePreSplit * $stockSplitRatio
$results['Q2GuidedDilutedSharesPostSplitMillions'] = $q2GuidedDilutedSharesPreSplit * $stockSplitRatio
$results['BasicSharesOutstandingOct26PostSplitExact'] = $basicSharesOutstandingOct26Exact * $stockSplitRatio
$results['TTMOperatingMarginPct'] = $results.OperatingIncome / $results.Revenue * [decimal]100
$results['TTMNetMarginPct'] = $results.NetIncome / $results.Revenue * [decimal]100
$results['TTMGrossMarginPct'] = $results.GrossProfit / $results.Revenue * [decimal]100
$results['TTMFreeCashFlowBeforeFlashFunding'] = $results.OperatingCashFlow - $results.Capex

Write-Output 'Decimal check: 2 + 3 = 5 (passed)'
Write-Output 'TTM and share results:'
foreach ($entry in $results.GetEnumerator()) {
    Write-Output (('{0} = {1:N3}' -f $entry.Key, $entry.Value))
}
