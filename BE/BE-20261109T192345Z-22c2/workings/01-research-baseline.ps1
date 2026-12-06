# Bloom Energy research-stage calculations.
# Source units are USD thousands unless otherwise stated.

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw "Decimal arithmetic self-test failed" }
Write-Output "Decimal arithmetic self-test: 2 + 3 = $known"

# TTM bridge: FY 2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.
$ttmInputs = [ordered]@{
    Revenue = @([decimal]2023994, [decimal]3052256, [decimal]1246311)
    NetIncomeAttributableToCommon = @([decimal]-88434, [decimal]517214, [decimal]-89526)
    DepreciationAndAmortization = @([decimal]50566, [decimal]40830, [decimal]37382)
    CapitalExpenditures = @([decimal]56759, [decimal]231310, [decimal]33805)
    StockBasedCompensationExpense = @([decimal]145015, [decimal]173515, [decimal]100532)
}

Write-Output "`nTTM bridge (FY 2025 + 9M 2026 - 9M 2025; USD thousands):"
foreach ($line in $ttmInputs.GetEnumerator()) {
    $result = $line.Value[0] + $line.Value[1] - $line.Value[2]
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $line.Key, $line.Value[0], $line.Value[1], $line.Value[2], $result)
}

# Operating working-capital cash-flow effects. Positive values are cash sources and
# negative values are cash uses in the cash-flow statement. This definition includes
# current operating accounts and excludes leases, debt/financing obligations,
# other long-term balances, and customer-consideration assets.
$wc = [ordered]@{
    FY2021 = @([decimal]8608, -21874, -885, 17567, 1520, 13017, 1481, -2144, -22677)
    FY2022 = @([decimal]-162864, -21525, -124878, -24282, -17590, 86498, 5586, 43243, 35156)
    FY2023 = @([decimal]-89888, 5361, -231689, 1655, -5754, -29080, 1994, -13785, -42635)
    FY2024 = @([decimal]7133, -103796, -44527, -13070, 3790, -36629, -2767, 8662, 139868)
    FY2025 = @([decimal]-35525, -96024, -119212, 27172, -3601, 110911, 3454, 80337, -142605)
    NineM2025 = @([decimal]-75681, -113722, -179162, 34409, 1461, 76175, -1877, 27723, -198100)
    NineM2026 = @([decimal]-264825, -618002, -285458, -82697, -128439, 285086, 50254, 248149, 610565)
}

$wcInvestments = @{}
Write-Output "`nOperating working-capital investment (negative of cash-flow effect; USD thousands):"
foreach ($period in $wc.GetEnumerator()) {
    [decimal]$cashEffect = 0
    foreach ($amount in $period.Value) { $cashEffect += $amount }
    $investment = -$cashEffect
    $wcInvestments[$period.Key] = $investment
    Write-Output ("{0}: cash-flow effect {1}; investment {2}" -f $period.Key, $cashEffect, $investment)
}
$ttmWcInvestment = $wcInvestments.FY2025 + $wcInvestments.NineM2026 - $wcInvestments.NineM2025
Write-Output ("TTM working-capital investment: {0} + {1} - {2} = {3}" -f $wcInvestments.FY2025, $wcInvestments.NineM2026, $wcInvestments.NineM2025, $ttmWcInvestment)

$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]972176; GrossProfit=[decimal]197581; Capex=[decimal]49810; DA=[decimal]53454; SBC=[decimal]76132; WC=$wcInvestments.FY2021; NetIncomeCommon=[decimal]-164473},
    [pscustomobject]@{Year=2022; Revenue=[decimal]1199125; GrossProfit=[decimal]148288; Capex=[decimal]116823; DA=[decimal]61608; SBC=[decimal]113966; WC=$wcInvestments.FY2022; NetIncomeCommon=[decimal]-301708},
    [pscustomobject]@{Year=2023; Revenue=[decimal]1333470; GrossProfit=[decimal]197794; Capex=[decimal]83739; DA=[decimal]62609; SBC=[decimal]87095; WC=$wcInvestments.FY2023; NetIncomeCommon=[decimal]-302116},
    [pscustomobject]@{Year=2024; Revenue=[decimal]1473856; GrossProfit=[decimal]404648; Capex=[decimal]58852; DA=[decimal]53048; SBC=[decimal]82995; WC=$wcInvestments.FY2024; NetIncomeCommon=[decimal]-29227},
    [pscustomobject]@{Year=2025; Revenue=[decimal]2023994; GrossProfit=[decimal]587400; Capex=[decimal]56759; DA=[decimal]50566; SBC=[decimal]145015; WC=$wcInvestments.FY2025; NetIncomeCommon=[decimal]-88434}
)

Write-Output "`nFive-year history (ratios as percentages of revenue):"
foreach ($row in $history) {
    $grossMargin = [decimal]100 * $row.GrossProfit / $row.Revenue
    $capexRatio = [decimal]100 * $row.Capex / $row.Revenue
    $daRatio = [decimal]100 * $row.DA / $row.Revenue
    $wcRatio = [decimal]100 * $row.WC / $row.Revenue
    $sbcRatio = [decimal]100 * $row.SBC / $row.Revenue
    $netMargin = [decimal]100 * $row.NetIncomeCommon / $row.Revenue
    Write-Output ("{0}: gross margin {1:N2}%; net margin {2:N2}%; capex {3:N2}%; D&A {4:N2}%; WC investment {5:N2}%; SBC {6:N2}%; NI common {7}" -f $row.Year, $grossMargin, $netMargin, $capexRatio, $daRatio, $wcRatio, $sbcRatio, $row.NetIncomeCommon)
}

# Revenue-stream gross margins. Bloom reports one operating/reportable segment;
# these are disaggregated revenue streams, not separate accounting segments.
$streamHistory = @(
    [pscustomobject]@{Year='2021'; ProductRevenue=[decimal]663512; ProductCost=[decimal]471654; InstallationRevenue=[decimal]96059; InstallationCost=[decimal]110214; ServiceRevenue=[decimal]144184; ServiceCost=[decimal]148286; ElectricityRevenue=[decimal]68421; ElectricityCost=[decimal]44441},
    [pscustomobject]@{Year='2022'; ProductRevenue=[decimal]880664; ProductCost=[decimal]616178; InstallationRevenue=[decimal]92120; InstallationCost=[decimal]104111; ServiceRevenue=[decimal]150954; ServiceCost=[decimal]168491; ElectricityRevenue=[decimal]75387; ElectricityCost=[decimal]162057},
    [pscustomobject]@{Year='2023'; ProductRevenue=[decimal]975245; ProductCost=[decimal]630105; InstallationRevenue=[decimal]92796; InstallationCost=[decimal]105735; ServiceRevenue=[decimal]183065; ServiceCost=[decimal]220927; ElectricityRevenue=[decimal]82364; ElectricityCost=[decimal]178909},
    [pscustomobject]@{Year='2024'; ProductRevenue=[decimal]1085153; ProductCost=[decimal]685847; InstallationRevenue=[decimal]122318; InstallationCost=[decimal]129446; ServiceRevenue=[decimal]213542; ServiceCost=[decimal]214961; ElectricityRevenue=[decimal]52843; ElectricityCost=[decimal]38954},
    [pscustomobject]@{Year='2025'; ProductRevenue=[decimal]1531281; ProductCost=[decimal]992841; InstallationRevenue=[decimal]204068; InstallationCost=[decimal]205946; ServiceRevenue=[decimal]228295; ServiceCost=[decimal]205389; ElectricityRevenue=[decimal]60350; ElectricityCost=[decimal]32418},
    [pscustomobject]@{Year='9M2026'; ProductRevenue=[decimal]2662371; ProductCost=[decimal]1690167; InstallationRevenue=[decimal]161764; InstallationCost=[decimal]176863; ServiceRevenue=[decimal]198459; ServiceCost=[decimal]165320; ElectricityRevenue=[decimal]29662; ElectricityCost=[decimal]21686}
)
Write-Output "`nRevenue-stream gross margins:"
foreach ($row in $streamHistory) {
    $productMargin = [decimal]100 * ($row.ProductRevenue - $row.ProductCost) / $row.ProductRevenue
    $installationMargin = [decimal]100 * ($row.InstallationRevenue - $row.InstallationCost) / $row.InstallationRevenue
    $serviceMargin = [decimal]100 * ($row.ServiceRevenue - $row.ServiceCost) / $row.ServiceRevenue
    $electricityMargin = [decimal]100 * ($row.ElectricityRevenue - $row.ElectricityCost) / $row.ElectricityRevenue
    Write-Output ("{0}: product {1:N2}%; installation {2:N2}%; service {3:N2}%; electricity {4:N2}%" -f $row.Year, $productMargin, $installationMargin, $serviceMargin, $electricityMargin)
}

$ttmGrossProfit = [decimal]587400 + [decimal]998220 - [decimal]347505
$ttmRevenue = [decimal]3829939
Write-Output ("TTM gross profit and margin: 587400 + 998220 - 347505 = {0}; {0} / {1} = {2:N2}%" -f $ttmGrossProfit, $ttmRevenue, ([decimal]100 * $ttmGrossProfit / $ttmRevenue))

# 2023 unit economics; 268 MW accepted equals 268,000 kW.
$acceptedKw = [decimal]268000
$productRevenue = [decimal]975245
$productCost = [decimal]630105
$installationRevenue = [decimal]92796
$installationCost = [decimal]105735
Write-Output "`n2023 accepted-system unit economics (USD per accepted kW):"
Write-Output ("Product revenue/kW: {0:N2}" -f ([decimal]1000 * $productRevenue / $acceptedKw))
Write-Output ("Product gross profit/kW: {0:N2}" -f ([decimal]1000 * ($productRevenue - $productCost) / $acceptedKw))
Write-Output ("Installation revenue/kW: {0:N2}" -f ([decimal]1000 * $installationRevenue / $acceptedKw))
Write-Output ("Installation gross profit/kW: {0:N2}" -f ([decimal]1000 * ($installationRevenue - $installationCost) / $acceptedKw))
Write-Output ("Combined product + installation gross profit/kW: {0:N2}" -f ([decimal]1000 * (($productRevenue - $productCost) + ($installationRevenue - $installationCost)) / $acceptedKw))

# Latest balance-sheet and share-count calculations.
$cash = [decimal]2486702
$minimumOperatingCash = [decimal]1000000 # Judgment, not a sourced figure.
$excessCash = $cash - $minimumOperatingCash
$restrictedCash = [decimal]21444
$debtCarryingValue = [decimal]2476449
$financingObligations = [decimal]42783 + [decimal]142212
$coverShares = [decimal]295656689
$q3BasicWeightedAverage = [decimal]294757000
$q3DilutedWeightedAverage = [decimal]324289000
$incrementalDilution = $q3DilutedWeightedAverage - $q3BasicWeightedAverage
$pointInTimeDilutedShares = $coverShares + $incrementalDilution

Write-Output "`nBalance sheet and shares:"
Write-Output ("Excess cash judgment: {0} - {1} = {2} (USD thousands); restricted cash excluded: {3}" -f $cash, $minimumOperatingCash, $excessCash, $restrictedCash)
Write-Output ("Net excess assets after debt, for cross-check only: {0} - {1} = {2} (USD thousands)" -f $excessCash, $debtCarryingValue, ($excessCash - $debtCarryingValue))
Write-Output ("Debt-like carrying value including financing obligations: {0} + {1} = {2} (USD thousands)" -f $debtCarryingValue, $financingObligations, ($debtCarryingValue + $financingObligations))
Write-Output ("Incremental Q3 diluted securities: {0} - {1} = {2} shares" -f $q3DilutedWeightedAverage, $q3BasicWeightedAverage, $incrementalDilution)
Write-Output ("Point-in-time diluted-share estimate: {0} + {1} = {2} shares" -f $coverShares, $incrementalDilution, $pointInTimeDilutedShares)

# TTM specifically identified unusual items. Positive means expense/add-back candidate;
# negative means gain/deduction candidate. The Oracle amount is contra-revenue and is
# presented separately rather than added mechanically to net income.
$ttmDebtInducementExpense = [decimal]66241
$ttmAssetImpairments = [decimal]34546 + [decimal]3143 - [decimal]21846
$ttmFailedSaleLeasebackGain = [decimal]827 + [decimal]22927 - [decimal]827
$ttmOracleContraRevenue = [decimal]15947 + [decimal]1402 - [decimal]0
Write-Output "`nTTM identified unusual items (USD thousands):"
Write-Output ("Debt conversion inducement expense: {0}" -f $ttmDebtInducementExpense)
Write-Output ("Asset/inventory impairments: 34546 + 3143 - 21846 = {0}" -f $ttmAssetImpairments)
Write-Output ("Failed sale-leaseback gain: 827 + 22927 - 827 = {0}" -f $ttmFailedSaleLeasebackGain)
Write-Output ("Oracle warrant contra-revenue: 15947 + 1402 - 0 = {0}" -f $ttmOracleContraRevenue)
