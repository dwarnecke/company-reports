# PHM research-stage baseline calculations
# All monetary inputs are USD millions; share counts are millions.
# Primary-source inputs: PulteGroup 2025 Form 10-K and Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { throw 'Zero denominator' }
    return [decimal]100 * $numerator / $denominator
}

function Fmt([decimal]$value) { return $value.ToString('N3') }
function PctFmt([decimal]$value) { return $value.ToString('N2') + '%' }

# Reproducibility check required by the analytical policy.
[decimal]$test = [decimal]10 / [decimal]4
if ($test -ne [decimal]2.5) { throw 'Decimal arithmetic test failed' }
Write-Output "Decimal test: 10 / 4 = $test (PASS)"

# TTM bridge: FY 2025 + nine months ended 9/30/26 - nine months ended 9/30/25.
$ttmBridge = [ordered]@{
    Revenue = @([decimal]17311.953, [decimal]11365.375, [decimal]12701.205)
    NetIncome = @([decimal]2218.730, [decimal]1294.726, [decimal]1717.115)
    DA = @([decimal]112.507, [decimal]76.626, [decimal]75.549)
    Capex = @([decimal]122.716, [decimal]78.221, [decimal]91.401)
    SBC = @([decimal]54.823, [decimal]44.718, [decimal]43.221)
}

# Working-capital cash-flow components. Filing signs are cash-flow signs.
$wc = [ordered]@{
    FY2025 = @([decimal]-213.372, [decimal]15.917, [decimal]-293.904, [decimal]-239.713)
    YTD2026 = @([decimal]-1149.355, [decimal]179.718, [decimal]-127.060, [decimal]244.207)
    YTD2025 = @([decimal]-635.860, [decimal]143.516, [decimal]-203.007, [decimal]-161.132)
}

$wcUse = [ordered]@{}
foreach ($period in $wc.Keys) {
    [decimal]$cashEffect = 0
    foreach ($component in $wc[$period]) { $cashEffect += $component }
    $wcUse[$period] = -$cashEffect
}

Write-Output "`nTTM bridge (USD millions)"
Write-Output 'Line | FY2025 | YTD2026 | YTD2025 | TTM'
$ttm = [ordered]@{}
foreach ($line in $ttmBridge.Keys) {
    $v = $ttmBridge[$line]
    [decimal]$result = $v[0] + $v[1] - $v[2]
    $ttm[$line] = $result
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $line,(Fmt $v[0]),(Fmt $v[1]),(Fmt $v[2]),(Fmt $result))
}
[decimal]$ttmWcUse = $wcUse.FY2025 + $wcUse.YTD2026 - $wcUse.YTD2025
Write-Output ("WorkingCapitalInvestment | {0} | {1} | {2} | {3}" -f (Fmt $wcUse.FY2025),(Fmt $wcUse.YTD2026),(Fmt $wcUse.YTD2025),(Fmt $ttmWcUse))

# Five-year history. 2021 and 2022 revenue are the restated amounts in the 2023 10-K.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]13736.995; NetIncome=[decimal]1946.320; HomeRevenue=[decimal]13186.925; HomeCost=[decimal]9652.074; DA=[decimal]69.953; Capex=[decimal]72.781; WC=[decimal]1168.432; SBC=[decimal]36.745},
    [pscustomobject]@{Year=2022; Revenue=[decimal]16002.979; NetIncome=[decimal]2617.317; HomeRevenue=[decimal]15548.119; HomeCost=[decimal]10867.879; DA=[decimal]70.918; Capex=[decimal]112.661; WC=[decimal]2235.900; SBC=[decimal]42.989},
    [pscustomobject]@{Year=2023; Revenue=[decimal]16061.578; NetIncome=[decimal]2602.372; HomeRevenue=[decimal]15598.707; HomeCost=[decimal]11030.206; DA=[decimal]80.824; Capex=[decimal]92.201; WC=[decimal]680.597; SBC=[decimal]48.200},
    [pscustomobject]@{Year=2024; Revenue=[decimal]17946.950; NetIncome=[decimal]3083.262; HomeRevenue=[decimal]17318.521; HomeCost=[decimal]12311.766; DA=[decimal]89.162; Capex=[decimal]118.545; WC=[decimal]1676.885; SBC=[decimal]54.690},
    [pscustomobject]@{Year=2025; Revenue=[decimal]17311.953; NetIncome=[decimal]2218.730; HomeRevenue=[decimal]16743.522; HomeCost=[decimal]12341.421; DA=[decimal]112.507; Capex=[decimal]122.716; WC=[decimal]731.072; SBC=[decimal]54.823}
)

Write-Output "`nFive-year ratios"
Write-Output 'Year | Net margin | Home-sale gross margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue'
foreach ($h in $history) {
    [decimal]$homeGross = $h.HomeRevenue - $h.HomeCost
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6}" -f $h.Year,
        (PctFmt (Pct $h.NetIncome $h.Revenue)),
        (PctFmt (Pct $homeGross $h.HomeRevenue)),
        (PctFmt (Pct $h.Capex $h.Revenue)),
        (PctFmt (Pct $h.DA $h.Revenue)),
        (PctFmt (Pct $h.WC $h.Revenue)),
        (PctFmt (Pct $h.SBC $h.Revenue)))
}

# Identified unusual or non-recurring items. Land charges recur cyclically and
# are shown for normalization review, not assumed to be wholly non-recurring.
$oneOffHistory = @(
    [pscustomobject]@{Year=2021; LandCharges=[decimal]12.302; InsuranceBenefit=[decimal]81.1; DebtRetirementLoss=[decimal]61.469; OtherNetGain=[decimal]0; AssetImpairments=[decimal]0},
    [pscustomobject]@{Year=2022; LandCharges=[decimal]66.656; InsuranceBenefit=[decimal]65.0; DebtRetirementLoss=[decimal]0; OtherNetGain=[decimal]49.1; AssetImpairments=[decimal]0},
    [pscustomobject]@{Year=2023; LandCharges=[decimal]43.115; InsuranceBenefit=[decimal]130.8; DebtRetirementLoss=[decimal]-0.663; OtherNetGain=[decimal]0; AssetImpairments=[decimal]0},
    [pscustomobject]@{Year=2024; LandCharges=[decimal]34.572; InsuranceBenefit=[decimal]333.9; DebtRetirementLoss=[decimal]0.222; OtherNetGain=[decimal]67.7; AssetImpairments=[decimal]0},
    [pscustomobject]@{Year=2025; LandCharges=[decimal]126.914; InsuranceBenefit=[decimal]42.298; DebtRetirementLoss=[decimal]0; OtherNetGain=[decimal]0; AssetImpairments=[decimal]88.982}
)
Write-Output "`nIdentified unusual/cyclical items by fiscal year (USD millions)"
Write-Output 'Year | Land charges | Insurance reserve benefit | Debt-retirement loss (gain) | Other net gain | Asset impairments'
foreach ($o in $oneOffHistory) {
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5}" -f $o.Year,(Fmt $o.LandCharges),(Fmt $o.InsuranceBenefit),(Fmt $o.DebtRetirementLoss),(Fmt $o.OtherNetGain),(Fmt $o.AssetImpairments))
}
Write-Output '2025 asset impairments = goodwill 28.553 + property/equipment 49.629 + intangible 10.800.'
Write-Output '2024 other net gains = minority JV-interest sale 39.500 + Florida non-homebuilding property sale 17.500 + West property sale 10.700.'
Write-Output '2022 other net gain = JV property sale 49.100.'

[decimal]$ttmLandCharges = [decimal]126.914 + [decimal]65.030 - [decimal]69.811
[decimal]$ttmInsuranceBenefit = [decimal]42.298 + [decimal]13.514 - [decimal]8.666
[decimal]$ttmAssetImpairments = [decimal]88.982
[decimal]$ttmDebtRetirementLoss = [decimal]2.637
[decimal]$ttmManufacturingGain = [decimal]21.400
Write-Output "`nTTM identified unusual/cyclical items (USD millions)"
Write-Output ("Land charges: 126.914 + 65.030 - 69.811 = {0}" -f (Fmt $ttmLandCharges))
Write-Output ("Insurance reserve benefit: 42.298 + 13.514 - 8.666 = {0}" -f (Fmt $ttmInsuranceBenefit))
Write-Output ("Asset impairments retained from Q4 2025 = {0}" -f (Fmt $ttmAssetImpairments))
Write-Output ("Debt-retirement loss in YTD 2026 = {0}; manufacturing-asset divestiture gain in YTD 2026 = {1}" -f (Fmt $ttmDebtRetirementLoss),(Fmt $ttmManufacturingGain))

# TTM owner-cash starting point. SBC is already expensed in net income and is not added back.
# Other reinvestment is investments in unconsolidated entities less capital distributions.
[decimal]$fy2025OtherReinvestment = [decimal]15.744 - [decimal]63.743
[decimal]$ytd2026OtherReinvestment = [decimal]45.773 - [decimal]21.564
[decimal]$ytd2025OtherReinvestment = [decimal]9.171 - [decimal]45.669
[decimal]$ttmOtherReinvestment = $fy2025OtherReinvestment + $ytd2026OtherReinvestment - $ytd2025OtherReinvestment

# Net borrowing includes notes and Financial Services debt, but excludes issuance costs.
[decimal]$fy2025NetBorrowing = [decimal]-24.508 + [decimal]5.432
[decimal]$ytd2026NetBorrowing = [decimal]794.784 - [decimal]612.691 - [decimal]149.093
[decimal]$ytd2025NetBorrowing = [decimal]-9.163 - [decimal]122.683
[decimal]$ttmNetBorrowing = $fy2025NetBorrowing + $ytd2026NetBorrowing - $ytd2025NetBorrowing

[decimal]$ownerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttmWcUse - $ttmOtherReinvestment + $ttmNetBorrowing
Write-Output "`nUnnormalized TTM owner-cash starting point (USD millions)"
Write-Output ("Net income {0} + D&A {1} - capex {2} - WC investment {3} - other reinvestment {4} + net borrowing {5} = {6}" -f
    (Fmt $ttm.NetIncome),(Fmt $ttm.DA),(Fmt $ttm.Capex),(Fmt $ttmWcUse),(Fmt $ttmOtherReinvestment),(Fmt $ttmNetBorrowing),(Fmt $ownerCash))
Write-Output 'SBC is not added back.'

# Balance-sheet and diluted-share judgments at the valuation date.
[decimal]$cash = [decimal]1369.902
[decimal]$minimumOperatingCash = [decimal]1000.000
[decimal]$excessCash = $cash - $minimumOperatingCash
[decimal]$homebuildingDebt = [decimal]1808.896
[decimal]$financialServicesDebt = [decimal]383.245
[decimal]$grossDebt = $homebuildingDebt + $financialServicesDebt
[decimal]$debtLessExcessCash = $grossDebt - $excessCash
[decimal]$coverShares = [decimal]184.086754
[decimal]$dilutiveIncrement = [decimal]1.205
[decimal]$dilutedShares = $coverShares + $dilutiveIncrement
Write-Output "`nBalance-sheet judgments"
Write-Output ("Unrestricted cash {0}; minimum operating cash {1}; excess cash {2}" -f (Fmt $cash),(Fmt $minimumOperatingCash),(Fmt $excessCash))
Write-Output ("Homebuilding debt {0}; Financial Services debt {1}; gross debt {2}; debt less excess cash {3}" -f (Fmt $homebuildingDebt),(Fmt $financialServicesDebt),(Fmt $grossDebt),(Fmt $debtLessExcessCash))
Write-Output ("Cover shares {0}; estimated dilutive increment {1}; diluted count {2}" -f (Fmt $coverShares),(Fmt $dilutiveIncrement),(Fmt $dilutedShares))

# Unit economics: filing income statement amounts divided by closings.
$unitPeriods = @(
    [pscustomobject]@{Period='FY2025'; Closings=[decimal]29572; HomeRevenue=[decimal]16743.522; HomeCost=[decimal]12341.421; SGA=[decimal]1573.928; HomePBT=[decimal]2753.291},
    [pscustomobject]@{Period='Q3-2026'; Closings=[decimal]6876; HomeRevenue=[decimal]3859.030; HomeCost=[decimal]2901.856; SGA=[decimal]397.198; HomePBT=[decimal]579.648}
)
Write-Output "`nUnit economics (USD thousands per closing)"
Write-Output 'Period | Revenue | Gross profit | SG&A | Homebuilding PBT'
foreach ($u in $unitPeriods) {
    [decimal]$scale = [decimal]1000 / $u.Closings
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $u.Period,
        (Fmt ($u.HomeRevenue * $scale)),
        (Fmt (($u.HomeRevenue - $u.HomeCost) * $scale)),
        (Fmt ($u.SGA * $scale)),
        (Fmt ($u.HomePBT * $scale)))
}
[decimal]$inventory2024 = [decimal]12665.813
[decimal]$inventory2025 = [decimal]12925.413
[decimal]$averageInventory2025 = ($inventory2024 + $inventory2025) / [decimal]2
[decimal]$homePbtOnAverageInventory = [decimal]2753.291 / $averageInventory2025 * [decimal]100
Write-Output ("FY2025 homebuilding PBT {0} / average inventory {1} = {2}" -f (Fmt ([decimal]2753.291)),(Fmt $averageInventory2025),(PctFmt $homePbtOnAverageInventory))

$fsUnits = @(
    [pscustomobject]@{Period='FY2025'; Loans=[decimal]18977; Principal=[decimal]8229.007; Revenue=[decimal]388.667; PBT=[decimal]158.030},
    [pscustomobject]@{Period='YTD2026'; Loans=[decimal]13056; Principal=[decimal]5599.429; Revenue=[decimal]275.712; PBT=[decimal]95.516}
)
Write-Output "`nFinancial Services unit economics (USD thousands per originated loan)"
Write-Output 'Period | Principal | Segment revenue | Segment PBT'
foreach ($f in $fsUnits) {
    [decimal]$scale = [decimal]1000 / $f.Loans
    Write-Output ("{0} | {1} | {2} | {3}" -f $f.Period,(Fmt ($f.Principal * $scale)),(Fmt ($f.Revenue * $scale)),(Fmt ($f.PBT * $scale)))
}

# Rough peer national shares use Census's 678,000 new single-family homes sold
# in calendar 2025 as denominator. Fiscal year ends differ, so these are only
# scale indicators; they are not market-share estimates with matched periods.
[decimal]$pulteClosings = [decimal]29572
[decimal]$censusNewHomeSales = [decimal]678000
$peers = @(
    @('D.R. Horton', [decimal]84863),
    @('Lennar', [decimal]82583),
    @('PulteGroup', [decimal]29572),
    @('NVR', [decimal]21915),
    @('Toll Brothers', [decimal]11292)
)
Write-Output "`nRough national share check (Census 2025 new single-family homes sold: $($censusNewHomeSales.ToString('N0')))"
Write-Output 'Builder | Closings | Rough share'
foreach ($p in $peers) {
    Write-Output ("{0} | {1:N0} | {2}" -f $p[0],$p[1],(PctFmt (Pct $p[1] $censusNewHomeSales)))
}

[decimal]$shares2020 = [decimal]266.464
[decimal]$sharesSep2026 = [decimal]184.881
[decimal]$shareReduction = [decimal]100 * ($shares2020 - $sharesSep2026) / $shares2020
Write-Output "`nCapital allocation check"
Write-Output ("Shares outstanding: Dec. 2020 {0}; Sep. 2026 {1}; reduction {2}" -f (Fmt $shares2020),(Fmt $sharesSep2026),(PctFmt $shareReduction))

# Two-year reportable-segment table (income measure is income before income taxes).
$segments = @(
    @('Northeast',1242.515,1068.199,293.867,229.996),
    @('Southeast',2959.063,2880.882,560.480,631.527),
    @('Florida',4264.540,4706.048,821.646,1121.311),
    @('Midwest',2727.733,2590.309,539.061,490.185),
    @('Texas',1675.539,2140.699,162.179,345.594),
    @('West',3876.804,3933.430,378.997,552.839),
    @('Other homebuilding/unallocated',177.092,194.389,-2.939,424.472),
    @('Financial Services',388.667,432.994,158.030,209.955)
)
Write-Output "`nSegments (USD millions)"
Write-Output 'Segment | Revenue 2025 | Revenue 2024 | PBT 2025 | PBT 2024'
foreach ($s in $segments) {
    Write-Output ("{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3}" -f $s[0],[decimal]$s[1],[decimal]$s[2],[decimal]$s[3],[decimal]$s[4])
}
