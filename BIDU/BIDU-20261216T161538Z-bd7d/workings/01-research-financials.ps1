$ErrorActionPreference = 'Stop'
$fx = [decimal]6.7061 # CFETS official USD/CNY parity, December 16, 2026
# RMB millions, ordered FY2025, FY2024, FY2023.
$annual = [ordered]@{
    Revenue = @(129079, 133125, 134598)
    EBIT = @(-5823, 21270, 21856)
    NetIncome = @(5457, 24175, 21549)
    NetIncomeBaidu = @(5589, 23760, 20315)
    Depreciation = @(7746, 6844, 7390)
    IntangibleAmortizationAndImpairment = @(555, 295, 430)
    SBC = @(3605, 4784, 6345)
    CashCapex = @(12073, 8134, 11190)
    AccountsReceivableCashChange = @(-4509, 327, 216)
    DueFromRelatedCashChange = @(6, -220, -196)
    OtherAssetsCashChange = @(-22377, -16782, -691)
    DepositsCashChange = @(-1775, 103, 1645)
    AccrualsCashChange = @(-1844, 2298, -858)
    DeferredIncomeCashChange = @(-99, 410, 273)
    DueToRelatedCashChange = @(157, 92, -147)
    ContentPurchases = @(4858, 6530, 6381)
    ProducedContent = @(6749, 7210, 6928)
    ContentAmortizationAndImpairment = @(13050, 13382, 13637)
    AcquisitionsNet = @(1188, 0, 115)
    CashIntangiblePurchases = @(1344, 125, 105)
    OperatingCashFlow = @(-3013, 21234, 36615)
    InterestExpense = @(2784, 2824, 3248)
}
# RMB millions, H1 2025, Q3 2025, H1 2026, Q3 2026, respectively.
$interim = @{
    Revenue = @(65165, 31174, 63400, 30807)
    EBIT = @(7785, -15091, 6217, 626)
    NetIncome = @(15077, -11317, 5499, 1368)
    NetIncomeBaidu = @(15039, -11232, 5764, 1395)
    SBC = @((751 + 1081), 1044, (563 + 709), 1030)
    CashCapex = @(6700, 3401, 17306, 7349)
    OperatingCashFlow = @(-6878, 1256, 6106, 2778)
    InterestExpense = @(1502, 631, 1244, 744)
}
# Q4 2025, Q1 2026, Q2 2026, Q3 2026, EBITDA bridge and acquired-intangible lines.
$bridgeDA = @(1760, 2147, 2365, 2781)
$acquiredIntangibles = @(47, 51, 52, 56)
# Q3 2025 and Q3 2026 current accounts, respectively.
$receivable = @(11784, 13631)
$dueFromRelated = @(738, 762)
$payable = @(36662, 40130)
$deposits = @(13218, 12729)
$deferredIncome = @(508, 324)
$dueToRelated = @(1653, 1783)
$otherCurrentAssets = @(20588, 28168)
$segments = @(@('General',102485,104712,-6044), @('iQIYI',27290,29225,229), @('Eliminations',-696,-812,-8))
# FY2019 through FY2022, from FY2021 and FY2022 Forms 20-F.
$cycleHistory = [ordered]@{
    Revenue = @(107413,107074,124493,123675)
    EBIT = @(6307,14340,10518,15911)
    NetIncomeBaidu = @(2057,22472,10226,7559)
    ConventionalDA = @((5615+661),(5772+544),(5884+471),(6477+467))
    CashCapex = @(6428,5084,10896,8286)
    WorkingCapitalExContent = @(
        -(-1779-135-863+1515-1653-37-139), -(-1660+125-351+1177+208-293-157),
        -(-2144-695-3644+622+7141-29+281), -(-2369+264+965-460-1450+16-189)
    )
    ContentCash = @((12152+3596),(10528+6728),(9731+10492),(6144+7391))
    AcquisitionsNet = @(969,2396,247,14)
    CashIntangiblePurchases = @(541,247,344,107)
    OperatingCashFlow = @(28458,24200,20122,26170)
}
$sbcHistory = @(5626,6728,7056,6788) # FY2021 and FY2022 audited cash-flow statements
$peak2018 = @(102277,15530,27573,3730,12457,8772,4676,1978,385,13116,35967)
$iqQuarterlyContentCost = @(3830,3740,3820,3520) # Q4 2025 to Q3 2026, iQIYI earnings releases
$rmbHkd = [decimal]0.85603 # simultaneous CFETS fix for HKD source notes only
# Latest balance sheet debt and investments, December shares and Q3 incremental dilution.
$cash = 31013
$currentInvestments = 155331
$restrictedCash = 199
$longDeposits = 47357
$longInvestments = 43127
$currentDebt = @(23222,2164,1,6031)
$longDebt = @(25560,41586,6585)
$leaseLiabilities = @(3875,5579)
$fy25ContractualDebt = @(28704,24710,20381,21945)
$classA = [decimal]2211354192
$classB = [decimal]524020320
$pendingCancellation = [decimal]17578582 - 363850 # FF305 section II, less shares already excluded as treasury
$incrementalShares = [decimal]19000000
$sharesPerADS = [decimal]8

function Sum-Decimal($values) {
    [decimal]$total = 0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}

function Write-Amounts([string]$label, $values) {
    $formatted = foreach ($value in $values) {
        if ($null -eq $value) { 'n/d' }
        else { '{0:N3} [{1}]' -f ([decimal]$value / $fx / 1000), $value }
    }
    '| ' + $label + ' | ' + ($formatted -join ' | ') + ' |'
}

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal check failed' }
$ltm = @{}
foreach ($line in $interim.Keys) {
    $p = $interim[$line]
    $ltm[$line] = [decimal]$annual[$line][0] - $p[0] - $p[1] + $p[2] + $p[3]
}
$conventionalDA = foreach ($i in 0..2) {
    [decimal]$annual.Depreciation[$i] + $annual.IntangibleAmortizationAndImpairment[$i]
}
$workingCapital = foreach ($i in 0..2) {
    -(Sum-Decimal @($annual.AccountsReceivableCashChange[$i], $annual.DueFromRelatedCashChange[$i], $annual.OtherAssetsCashChange[$i], $annual.DepositsCashChange[$i], $annual.AccrualsCashChange[$i], $annual.DeferredIncomeCashChange[$i], $annual.DueToRelatedCashChange[$i]))
}
$narrowWorkingCapital = foreach ($i in 0..1) {
    [decimal]$receivable[$i] + $dueFromRelated[$i] - $payable[$i] - $deposits[$i] - $deferredIncome[$i] - $dueToRelated[$i]
}
$broadBalanceProxy = ($narrowWorkingCapital[1] - $narrowWorkingCapital[0]) + $otherCurrentAssets[1] - $otherCurrentAssets[0]
$contentCash = foreach ($i in 0..2) { [decimal]$annual.ContentPurchases[$i] + $annual.ProducedContent[$i] }
$ltmDA = (Sum-Decimal $bridgeDA) + (Sum-Decimal $acquiredIntangibles)
'| Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($line in $annual.Keys) {
    if ($line -in $interim.Keys) { Write-Amounts $line (@($ltm[$line]) + $annual[$line]) }
}
Write-Amounts 'Conventional D&A incl. intangible impairments' (@($ltmDA) + $conventionalDA)
Write-Amounts 'Operating working-capital investment ex content, cash basis' (@($null) + $workingCapital)
Write-Amounts 'LTM balance-sheet WC proxy incl. other current assets' @($broadBalanceProxy,$null,$null,$null)
Write-Amounts 'LTM balance-sheet WC proxy excl. other current assets' @(($narrowWorkingCapital[1] - $narrowWorkingCapital[0]),$null,$null,$null)
Write-Amounts 'Content purchases/production' (@($null) + $contentCash)
Write-Amounts 'iQIYI content P&L cost, a different measure from cash additions' @((Sum-Decimal $iqQuarterlyContentCost),15450,$null,$null)
foreach ($line in @('ContentAmortizationAndImpairment','AcquisitionsNet','CashIntangiblePurchases')) {
    Write-Amounts $line (@($null) + $annual[$line])
}
Write-Amounts 'Cash flow from operations less cash capex' @(($ltm.OperatingCashFlow - $ltm.CashCapex),(-3013-12073),(21234-8134),(36615-11190))

'| Segment | FY2025 revenue | FY2024 revenue | FY2025 EBIT |'
'|---|---:|---:|---:|'
foreach ($segment in $segments) { Write-Amounts $segment[0] ($segment[1..3]) }

'| Line | FY2019 | FY2020 | FY2021 | FY2022 |'
'|---|---:|---:|---:|---:|'
foreach ($line in $cycleHistory.Keys) { Write-Amounts $line $cycleHistory[$line] }
Write-Amounts 'SBC' $sbcHistory
$cycleMargins = foreach ($i in 0..3) { [decimal]100 * $cycleHistory.EBIT[$i] / $cycleHistory.Revenue[$i] }
'Cycle GAAP EBIT margins (2019 through 2022): ' + (($cycleMargins | ForEach-Object { '{0:N2}%' -f $_ }) -join ', ')
'Peak/trough simple average margins: {0:N2}%, {1:N2}%' -f (($cycleMargins[0]+$cycleMargins[1])/2), (($cycleMargins[2]+$cycleMargins[3])/2)
Write-Amounts 'FY2018 revenue, EBIT, parent NI, depreciation, intangible amortization incl. copyrights, capex, SBC, acquisitions, bought intangibles ex copyrights, bought copyrights, CFO' $peak2018
$peak2018Margin = [decimal]100 * $peak2018[1] / $peak2018[0]
'FY2018 and 2018-20 average margins: {0:N2}%, {1:N2}%' -f $peak2018Margin, (($peak2018Margin+$cycleMargins[0]+$cycleMargins[1])/3)
$ctrFirstTrough = [decimal]100 * (1-[decimal]0.074) * (1-[decimal]0.116)
$ctrSecondTrough = [decimal]100 * (1-[decimal]0.118)
'CTR troughs as % of each local peak: {0:N2}, {1:N2}. 2025 as % of 2021 peak: {2:N2}' -f $ctrFirstTrough, $ctrSecondTrough, ($ctrSecondTrough*[decimal]1.06*[decimal]1.016*[decimal]1.054)

Write-Amounts 'Cash, short-term, restricted, long deposits, other long investments' @($cash,$currentInvestments,$restrictedCash,$longDeposits,$longInvestments)
Write-Amounts 'Current debt, long debt, total debt, lease liabilities' @((Sum-Decimal $currentDebt),(Sum-Decimal $longDebt),((Sum-Decimal $currentDebt)+(Sum-Decimal $longDebt)),(Sum-Decimal $leaseLiabilities))
Write-Amounts 'FY2025 contractual debt periods' $fy25ContractualDebt
'Basic and estimated diluted ADS-equivalent: {0:N1}, {1:N1}' -f (($classA-$pendingCancellation+$classB)/$sharesPerADS), (($classA-$pendingCancellation+$classB+$incrementalShares)/$sharesPerADS)
'EBIT / gross interest, TTM and FY 2025 normalized: {0:N2}, {1:N2}' -f ($ltm.EBIT/$ltm.InterestExpense), (([decimal]16190+$annual.EBIT[0])/$annual.InterestExpense[0])
Write-Amounts 'Normalized EBIT, TTM and FY2025 including severance removal' @(($ltm.EBIT+708),($annual.EBIT[0]+16190+708))
Write-Amounts 'Total disclosed cash and investments; cash/short-term ex restricted; cash/short/long deposits' @(276600,($cash+$currentInvestments),($cash+$currentInvestments+$longDeposits))
'December 15 HK buyback per ADS-equivalent in USD: {0:N2}' -f ([decimal]62.7711*$rmbHkd*$sharesPerADS/$fx)
'H1 2026 blended USD per ADS-equivalent: {0:N2}' -f ([decimal]209000000/([decimal]1449881+[decimal]2434750/$sharesPerADS))
