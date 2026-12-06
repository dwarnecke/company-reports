$ErrorActionPreference = 'Stop'

# Cadence Design Systems (CDNS) research-stage calculations.
# Units are USD millions except shares, per-share amounts, ratios, and counts.

function Sum-Decimal([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [decimal]100 * $Numerator / $Denominator
}

# Known arithmetic test required by the analytical policy.
$knownTest = [decimal]2 + [decimal]3
if ($knownTest -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

# Latest fiscal year (FY2025), nine months ended September 2026, and comparable
# nine months ended September 2025. Sources: FY2025 Form 10-K and Q3 2026 Form 10-Q.
$bridge = [ordered]@{
    Revenue   = @([decimal]5296.759, [decimal]4691.982, [decimal]3856.645)
    NetIncome = @([decimal]1108.888, [decimal]992.483,  [decimal]720.752)
    DA        = @([decimal]227.828,  [decimal]320.159,  [decimal]163.269)
    Capex     = @([decimal]141.871,  [decimal]163.254,  [decimal]100.830)
    SBC       = @([decimal]455.175,  [decimal]429.836,  [decimal]342.011)
    OpIncome  = @([decimal]1492.042, [decimal]1310.360, [decimal]1028.707)
}

# Working-capital convention: investment is the negative of the sum of the
# cash-flow-statement changes in operating assets and liabilities. Acquisition
# cash flows are outside this bridge. A negative investment is a source of cash.
$wcComponents = [ordered]@{
    FY2021 = @([decimal]2.014,    [decimal]-39.027, [decimal]-34.342, [decimal]-7.133,  [decimal]67.356,  [decimal]100.731, [decimal]16.199)
    FY2022 = @([decimal]-138.471, [decimal]-23.073, [decimal]-38.927, [decimal]-0.933,  [decimal]113.945, [decimal]131.462, [decimal]43.542)
    FY2023 = @([decimal]-11.748,  [decimal]-65.895, [decimal]39.015,  [decimal]-45.784, [decimal]5.415,   [decimal]-21.583, [decimal]1.802)
    FY2024 = @([decimal]-180.287, [decimal]-82.771, [decimal]-81.529, [decimal]11.866,  [decimal]33.676,  [decimal]66.478,  [decimal]23.592)
    FY2025 = @([decimal]-274.894, [decimal]-91.029, [decimal]43.382,  [decimal]-18.569, [decimal]184.897, [decimal]69.411,  [decimal]13.551)
    YTD2026 = @([decimal]-84.285, [decimal]-172.927,[decimal]39.812,  [decimal]-38.982, [decimal]-263.024,[decimal]148.835, [decimal]7.295)
    YTD2025 = @([decimal]-90.666, [decimal]-60.858, [decimal]-14.834, [decimal]5.811,   [decimal]-23.237, [decimal]44.456,  [decimal]14.546)
}

$wcInvestment = [ordered]@{}
foreach ($period in $wcComponents.Keys) {
    $wcInvestment[$period] = -1 * (Sum-Decimal $wcComponents[$period])
}

$ttm = [ordered]@{}
foreach ($line in $bridge.Keys) {
    $v = $bridge[$line]
    $ttm[$line] = $v[0] + $v[1] - $v[2]
}
$ttm['WorkingCapitalInvestment'] = $wcInvestment.FY2025 + $wcInvestment.YTD2026 - $wcInvestment.YTD2025

$history = @(
    [ordered]@{ Year=2021; Revenue=[decimal]2988.244; OpIncome=[decimal]779.089;  Capex=[decimal]65.298;  DA=[decimal]142.308; WCI=$wcInvestment.FY2021; SBC=[decimal]210.090 }
    [ordered]@{ Year=2022; Revenue=[decimal]3561.718; OpIncome=[decimal]1073.686; Capex=[decimal]123.215; DA=[decimal]132.088; WCI=$wcInvestment.FY2022; SBC=[decimal]270.439 }
    [ordered]@{ Year=2023; Revenue=[decimal]4089.986; OpIncome=[decimal]1251.225; Capex=[decimal]102.337; DA=[decimal]145.292; WCI=$wcInvestment.FY2023; SBC=[decimal]325.611 }
    [ordered]@{ Year=2024; Revenue=[decimal]4641.264; OpIncome=[decimal]1350.763; Capex=[decimal]142.542; DA=[decimal]196.935; WCI=$wcInvestment.FY2024; SBC=[decimal]391.219 }
    [ordered]@{ Year=2025; Revenue=[decimal]5296.759; OpIncome=[decimal]1492.042; Capex=[decimal]141.871; DA=[decimal]227.828; WCI=$wcInvestment.FY2025; SBC=[decimal]455.175 }
)

# Product/service economics and operating scale, FY2025.
$productRevenue = [decimal]4821.589
$productCost = [decimal]518.673
$serviceRevenue = [decimal]475.170
$serviceCost = [decimal]203.576
$rd2025 = [decimal]1768.772
$employees2025 = [decimal]13800

# Capital allocation, FY2021-FY2025 and 9M26.
$acquisitionCash2021To2025 = Sum-Decimal @([decimal]226.201,[decimal]613.785,[decimal]198.351,[decimal]737.574,[decimal]429.538)
$repurchases2021To2025 = Sum-Decimal @([decimal]612.297,[decimal]1050.091,[decimal]700.134,[decimal]550.026,[decimal]925.034)
$acquisitionCash9M26 = [decimal]2143.429
$repurchases9M26 = [decimal]800.025
$ttmAcquisitionCash = [decimal]429.538 + [decimal]2143.429 - [decimal]250.695
$ttmNetBorrowing = [decimal]0 + ([decimal]875 - [decimal]725) - [decimal]0

# Balance sheet and diluted-share construction at September 30, 2026.
$cash = [decimal]1452.020
$minimumOperatingCash = [decimal]1000.000 # Research-stage judgment; see report.
$marketableEquity = [decimal]10.530
$equityMethodInvestments = [decimal]45.800
$otherPrivateInvestments = [decimal]99.200
$debtSecurities = [decimal]80.663
$separatelyValuedInvestments = Sum-Decimal @($marketableEquity,$equityMethodInvestments,$otherPrivateInvestments,$debtSecurities)
$excessCash = $cash - $minimumOperatingCash
$excessAssets = $excessCash + $separatelyValuedInvestments
$debtPrincipal = Sum-Decimal @([decimal]150,[decimal]500,[decimal]1000,[decimal]1000)
$debtCarryingValue = [decimal]2633.242
$coverShares = [decimal]274.379
$q3IncrementalAwards = [decimal]1.530
$dilutedShares = $coverShares + $q3IncrementalAwards

# Other derived research measures.
$chinaTTM = [decimal]679.971 + [decimal]680.715 - [decimal]505.113
$goodwillSep2026 = [decimal]4926.955
$assetsSep2026 = [decimal]12224.774

# Items later stages may consider when normalizing earnings. Positive signs are
# expenses/losses; negative signs are gains. Investment marks are shown because
# they are volatile and non-operating, not because this stage prescribes a normalizer.
$oneOffs = @(
    [ordered]@{ Year='2021'; Restructuring=[decimal]-1.048; OtherTermination=[decimal]26.800; ContingentLoss=[decimal]0; AcquisitionCosts=[decimal]2.600; InvestmentGain=[decimal]-0.580; IPSaleGain=[decimal]0; AcquisitionFXLoss=[decimal]0 }
    [ordered]@{ Year='2022'; Restructuring=[decimal]0.055;  OtherTermination=[decimal]0;      ContingentLoss=[decimal]0; AcquisitionCosts=[decimal]10.100; InvestmentGain=[decimal]5.425;  IPSaleGain=[decimal]0; AcquisitionFXLoss=[decimal]0 }
    [ordered]@{ Year='2023'; Restructuring=[decimal]11.013; OtherTermination=[decimal]0;      ContingentLoss=[decimal]0; AcquisitionCosts=[decimal]12.100; InvestmentGain=[decimal]-34.602; IPSaleGain=[decimal]0; AcquisitionFXLoss=[decimal]0 }
    [ordered]@{ Year='2024'; Restructuring=[decimal]23.765; OtherTermination=[decimal]0;      ContingentLoss=[decimal]8.322; AcquisitionCosts=[decimal]14.600; InvestmentGain=[decimal]-49.593; IPSaleGain=[decimal]0; AcquisitionFXLoss=[decimal]0 }
    [ordered]@{ Year='2025'; Restructuring=[decimal]29.194; OtherTermination=[decimal]0;      ContingentLoss=[decimal]128.545; AcquisitionCosts=[decimal]30.500; InvestmentGain=[decimal]-57.589; IPSaleGain=[decimal]-11.500; AcquisitionFXLoss=[decimal]29.200 }
)
$ttmRestructuring = [decimal]29.194 + [decimal]41.802 - [decimal]27.332
$ttmAcquisitionCosts = [decimal]30.500 + [decimal]10.900 - [decimal]23.000
$ttmInvestmentGain = [decimal]57.589 + [decimal]88.611 - [decimal]10.635
$ttmContingentLoss = [decimal]128.545 + [decimal]0 - [decimal]128.545
$ttmIPSaleGain = [decimal]11.500 + [decimal]0 - [decimal]11.500

# Current company guidance and selected competitor economics.
$fy2026RevenueGuideLow = [decimal]6387
$fy2026RevenueGuideHigh = [decimal]6417
$impliedQ4RevenueLow = $fy2026RevenueGuideLow - [decimal]4691.982
$impliedQ4RevenueHigh = $fy2026RevenueGuideHigh - [decimal]4691.982
$synopsys2025Revenue = [decimal]7054.178
$synopsys2025OpIncome = [decimal]914.927
$synopsys2025RD = [decimal]2479.338
$siemensDI2025RevenueEUR = [decimal]17788
$siemensDI2025ProfitEUR = [decimal]2643

# Mechanical owner-cash bridge; net income already includes SBC expense.
$ownerCashBeforeOtherReinvestment = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WorkingCapitalInvestment + $ttmNetBorrowing
$ownerCashAfterReportedAcquisitions = $ownerCashBeforeOtherReinvestment - $ttmAcquisitionCash

Write-Output "Known decimal test: 2 + 3 = $knownTest"
Write-Output ''
Write-Output 'TTM bridge (FY2025 + 9M26 - 9M25), USD millions:'
foreach ($line in $bridge.Keys) {
    $v = $bridge[$line]
    '{0,-12} {1,10:N3} + {2,10:N3} - {3,10:N3} = {4,10:N3}' -f $line,$v[0],$v[1],$v[2],$ttm[$line] | Write-Output
}
'{0,-12} {1,10:N3} + {2,10:N3} - {3,10:N3} = {4,10:N3}' -f 'WC invest.',$wcInvestment.FY2025,$wcInvestment.YTD2026,$wcInvestment.YTD2025,$ttm.WorkingCapitalInvestment | Write-Output
Write-Output ''
Write-Output 'Working-capital investment recheck, USD millions:'
foreach ($period in $wcComponents.Keys) {
    '{0,-8} component sum {1,10:N3}; investment {2,10:N3}' -f $period,(Sum-Decimal $wcComponents[$period]),$wcInvestment[$period] | Write-Output
}
Write-Output ''
Write-Output 'Five-year operating history (ratios are % of revenue):'
Write-Output 'Year     Op margin    Capex/rev       D&A/rev        WCI/rev        SBC/rev'
foreach ($row in $history) {
    '{0} {1,13:N2}% {2,12:N2}% {3,12:N2}% {4,12:N2}% {5,12:N2}%' -f $row.Year,(Pct $row.OpIncome $row.Revenue),(Pct $row.Capex $row.Revenue),(Pct $row.DA $row.Revenue),(Pct $row.WCI $row.Revenue),(Pct $row.SBC $row.Revenue) | Write-Output
}
'TTM  {0,13:N2}% {1,12:N2}% {2,12:N2}% {3,12:N2}% {4,12:N2}%' -f (Pct $ttm.OpIncome $ttm.Revenue),(Pct $ttm.Capex $ttm.Revenue),(Pct $ttm.DA $ttm.Revenue),(Pct $ttm.WorkingCapitalInvestment $ttm.Revenue),(Pct $ttm.SBC $ttm.Revenue) | Write-Output
Write-Output ''
Write-Output ('TTM operating margin: {0:N2}%' -f (Pct $ttm.OpIncome $ttm.Revenue))
Write-Output ('FY2025 product gross margin: {0:N2}%' -f (Pct ($productRevenue-$productCost) $productRevenue))
Write-Output ('FY2025 service gross margin: {0:N2}%' -f (Pct ($serviceRevenue-$serviceCost) $serviceRevenue))
Write-Output ('FY2025 consolidated gross margin: {0:N2}%' -f (Pct (($productRevenue+$serviceRevenue)-($productCost+$serviceCost)) ($productRevenue+$serviceRevenue)))
Write-Output ('FY2025 R&D/revenue: {0:N2}%' -f (Pct $rd2025 ([decimal]5296.759)))
Write-Output ('FY2025 revenue/employee: ${0:N0}' -f (([decimal]1000000*[decimal]5296.759)/$employees2025))
Write-Output ''
Write-Output ('Cash acquisition spending FY2021-FY2025: ${0:N3}m; 9M26: ${1:N3}m' -f $acquisitionCash2021To2025,$acquisitionCash9M26)
Write-Output ('Share repurchases FY2021-FY2025: ${0:N3}m; 9M26: ${1:N3}m' -f $repurchases2021To2025,$repurchases9M26)
Write-Output ('TTM cash paid for business combinations: ${0:N3}m; TTM net borrowing: ${1:N3}m' -f $ttmAcquisitionCash,$ttmNetBorrowing)
Write-Output ('Mechanical TTM owner cash before other reinvestment: ${0:N3}m; after reported acquisition cash: ${1:N3}m' -f $ownerCashBeforeOtherReinvestment,$ownerCashAfterReportedAcquisitions)
Write-Output ('Debt principal: ${0:N3}m; carrying value: ${1:N3}m' -f $debtPrincipal,$debtCarryingValue)
Write-Output ('Investments separately valued: ${0:N3}m' -f $separatelyValuedInvestments)
Write-Output ('Excess cash: ${0:N3}m; excess assets including investments: ${1:N3}m' -f $excessCash,$excessAssets)
Write-Output ('Diluted share estimate: {0:N3}m + {1:N3}m = {2:N3}m' -f $coverShares,$q3IncrementalAwards,$dilutedShares)
Write-Output ('TTM China revenue: ${0:N3}m, or {1:N2}% of TTM revenue' -f $chinaTTM,(Pct $chinaTTM $ttm.Revenue))
Write-Output ('Goodwill as % of September 2026 assets: {0:N2}%' -f (Pct $goodwillSep2026 $assetsSep2026))
Write-Output ''
Write-Output 'Potential normalization items (expense/loss positive; gain negative), USD millions:'
foreach ($row in $oneOffs) {
    '{0}: restructuring {1:N3}; other termination {2:N3}; contingent loss {3:N3}; acquisition costs {4:N3}; investment gain/loss {5:N3}; IP sale gain {6:N3}; acquisition FX loss {7:N3}' -f $row.Year,$row.Restructuring,$row.OtherTermination,$row.ContingentLoss,$row.AcquisitionCosts,$row.InvestmentGain,$row.IPSaleGain,$row.AcquisitionFXLoss | Write-Output
}
Write-Output ('TTM: restructuring {0:N3}; acquisition costs {1:N3}; investment gain {2:N3}; contingent loss {3:N3}; IP-sale gain {4:N3}; acquisition FX loss 29.200' -f $ttmRestructuring,$ttmAcquisitionCosts,$ttmInvestmentGain,$ttmContingentLoss,$ttmIPSaleGain)
Write-Output ''
Write-Output ('FY2026 revenue guide ${0:N0}m-${1:N0}m; implied Q4 ${2:N3}m-${3:N3}m' -f $fy2026RevenueGuideLow,$fy2026RevenueGuideHigh,$impliedQ4RevenueLow,$impliedQ4RevenueHigh)
Write-Output ('Synopsys FY2025 GAAP operating margin: {0:N2}%; R&D/revenue: {1:N2}%' -f (Pct $synopsys2025OpIncome $synopsys2025Revenue),(Pct $synopsys2025RD $synopsys2025Revenue))
Write-Output ('Siemens Digital Industries FY2025 reported profit margin: {0:N2}% (segment is broader than EDA)' -f (Pct $siemensDI2025ProfitEUR $siemensDI2025RevenueEUR))
