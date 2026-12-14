$ErrorActionPreference = 'Stop'
$periods = 'FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025'
# USD millions. Working-capital components use the cash-flow statement sign.
$source = [ordered]@{
    Sales = @(3680,3793,3965,2614,2719)
    EBIT = @(-422,-879,-85,84,-283)
    NetIncome = @(-598,-910,-132,23,-453)
    ParentNetIncome = @(-598,-910,-132,25,-452)
    Depreciation = @(141,133,132,110,104)
    IntangibleAmortization = @(211,216,211,136,155)
    Capex = @(131,180,149,128,90)
    TradeReceivables = @(-91,104,-58,67,-56)
    Inventory = @(-17,17,6,-78,-61)
    Prepaids = @(-7,38,-58,-5,-10)
    TradePayables = @(11,-30,14,-21,-9)
    Accruals = @(-74,-39,17,-61,-66)
    SBC = @(33,39,46,25,25)
    RAndD = @(150,165,184,131,110)
    Impairment = @(650,1014,307,3,497)
    Restructuring = @(24,53,67,67,18)
    OperatingCashFlow = @(235,461,377,171,134)
    NetInterest = @(88,69,81,71,66)
    CTS = @(1036,1062,1169,715,737)
    EDS = @(1469,1454,1468,1069,1097)
    OIS = @(850,973,1040,567,648)
    Wellspect = @(325,304,288,263,237)
    CTSEBIT = @(52,70,101,-11,29)
    EDSEBIT = @(514,479,478,420,403)
    OISEBIT = @(108,80,156,28,104)
    WellspectEBIT = @(102,98,87,72,78)
    Corporate = @(311,320,319,218,225)
}
$knownBasicShares = [decimal]198.153678
$incrementalAwards = [decimal]1.0
$tariffRefund = [decimal]47
$inventoryEstimate = [decimal]39
$debt2024 = [decimal]2135
$cash2024 = [decimal]272
$equity2024 = [decimal]1943
$debt2025 = [decimal]2329
$cash2025 = [decimal]326
$equity2025 = [decimal]1340
$illustrativeTax = [decimal]0.25
$unitCosts2025 = [decimal[]]@(614,555,392,131)
$segmentRevenue2025 = [decimal[]]@(1036,1469,850,325)
$q3ReportedRevenue = [decimal]836
$q3ReportedEbit = [decimal]37
$q3CompanyAdjustedEbitda = [decimal]146
$q3CadCamDealerInventory2026 = [decimal]-9
$q3CadCamDealerInventory2025 = [decimal]20
$revolverAndPaperCapacity = [decimal]700
$commercialPaper = [decimal]215
$uncommittedLines = [decimal]18
$septCash = [decimal]195
$cashInRussia = [decimal]51
$reported2022Shares = [decimal]215.2

function Get-Ltm([decimal[]]$series) {
    return $series[0] + $series[3] - $series[4]
}
if ((Get-Ltm @(100,0,0,75,60)) -ne [decimal]115) {
    throw 'Known rolling-year calculation failed.'
}
$result = [ordered]@{}
foreach ($line in $source.Keys) {
    $result[$line] = [decimal[]](@((Get-Ltm $source[$line])) + $source[$line])
}
$workingCapital = [decimal[]]@(0,0,0,0,0,0)
for ($index = 0; $index -lt $workingCapital.Count; $index++) {
    $workingCapital[$index] = -($result.TradeReceivables[$index] + $result.Inventory[$index] +
        $result.Prepaids[$index] + $result.TradePayables[$index] + $result.Accruals[$index])
}
'Columns: LTM | ' + ($periods -join ' | ')
foreach ($line in $result.Keys) {
    '{0}: {1}' -f $line, ($result[$line] -join ' | ')
}
'Working-capital investment: ' + ($workingCapital -join ' | ')
'D&A: {0}' -f ($result.Depreciation[0] + $result.IntangibleAmortization[0])
'Operating cash flow less capex: {0}' -f ($result.OperatingCashFlow[0] - $result.Capex[0])
'GAAP EBIT/net interest: {0:N2}' -f ($result.EBIT[0] / $result.NetInterest[0])
$adjustedEbit = $result.EBIT[0] + $result.Impairment[0] + $result.Restructuring[0] -
    $tariffRefund - $inventoryEstimate
'EBIT after identified adjustments: {0}' -f $adjustedEbit
'Adjusted EBIT/net interest: {0:N2}' -f ($adjustedEbit / $result.NetInterest[0])
'Adjusted EBITDA/net interest: {0:N2}' -f (($adjustedEbit + $result.Depreciation[0] +
    $result.IntangibleAmortization[0]) / $result.NetInterest[0])
'Valuation diluted shares proxy (millions): {0}' -f ($knownBasicShares + $incrementalAwards)
$averageCapital = ($debt2024 - $cash2024 + $equity2024 + $debt2025 - $cash2025 + $equity2025) / 2
'FY2025 book invested capital average: {0}' -f $averageCapital
'FY2025 impairment-adjusted book ROIC: {0:P1}' -f (($source.EBIT[0] + $source.Impairment[0]) *
    (1 - $illustrativeTax) / $averageCapital)
'FY2025 GAAP EBIT/book invested capital: {0:P1}' -f ($source.EBIT[0] / $averageCapital)
'9M2026 repurchase average approximate: {0:C2}' -f ([decimal]25 / [decimal]2.5)
'Net debt September 2026: {0}' -f ([decimal]2200 - [decimal]195)
'FY2025 adjusted segment sum less corporate: {0}' -f ($source.CTSEBIT[0] + $source.EDSEBIT[0] +
    $source.OISEBIT[0] + $source.WellspectEBIT[0] - $source.Corporate[0])
'LTM CFO less capex excluding tariff cash refunds: {0}' -f ($result.OperatingCashFlow[0] - $result.Capex[0] - $tariffRefund)
'FY2025 EBIT excluding impairment: {0}' -f ($source.EBIT[0] + $source.Impairment[0])
'FY2025 EBIT excluding impairment and the restructuring line: {0}' -f ($source.EBIT[0] + $source.Impairment[0] + $source.Restructuring[0])
'Q3 2026 EBIT without the inventory estimate: {0}' -f ($q3ReportedEbit - $inventoryEstimate)
'Q3 2026 reported adjusted EBITDA without the inventory estimate: {0} ({1:P2})' -f ($q3CompanyAdjustedEbitda - $inventoryEstimate), (($q3CompanyAdjustedEbitda - $inventoryEstimate) / $q3ReportedRevenue)
'YoY difference in Q3 dealer inventory movement: {0}' -f ($q3CadCamDealerInventory2026 - $q3CadCamDealerInventory2025)
for ($segment = 0; $segment -lt $unitCosts2025.Count; $segment++) {
    'FY2025 adjusted cost of sales divided by sales, segment {0}: {1:P1}' -f ($segment + 1), ($unitCosts2025[$segment] / $segmentRevenue2025[$segment])
}
'Unutilized common revolver / commercial paper backstop: {0}' -f ($revolverAndPaperCapacity - $commercialPaper)
'Reported borrowings available including uncommitted lines: {0}' -f ($revolverAndPaperCapacity - $commercialPaper + $uncommittedLines)
'Cash plus committed cushion excluding Russian cash: {0}' -f ($septCash - $cashInRussia + $revolverAndPaperCapacity - $commercialPaper)
'Basic shares change since FY2022: {0:P2}' -f ($knownBasicShares / $reported2022Shares - 1)
