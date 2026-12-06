# Honeywell Aerospace (HONA) research-stage baseline calculations
# All dollar inputs and outputs are USD millions unless stated otherwise.
# Sources: 2026-06-15 Information Statement, audited statements pp. F-5/F-8/F-35-F-36;
#          2026-09-26 Form 10-Q, statements pp. 4/7 and Note 17 pp. 30-32.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

function Ttm([decimal]$fy, [decimal]$cytd, [decimal]$pytd) {
    return $fy + $cytd - $pytd
}

# Required arithmetic sanity check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }
"Known decimal test: 2 + 3 = $known"

# TTM bridge inputs.
$bridge = [ordered]@{
    Revenue = @{ FY2025 = [decimal]17404; YTD2026 = [decimal]13518; YTD2025 = [decimal]12896 }
    NetIncomeAttributable = @{ FY2025 = [decimal]2687; YTD2026 = [decimal]1606; YTD2025 = [decimal]2265 }
    DepreciationAndAmortization = @{ FY2025 = [decimal](275 + 137); YTD2026 = [decimal](214 + 141); YTD2025 = [decimal](204 + 99) }
    CapitalExpenditures = @{ FY2025 = [decimal]504; YTD2026 = [decimal]428; YTD2025 = [decimal]372 }
    StockCompensation = @{ FY2025 = [decimal]83; YTD2026 = [decimal]89; YTD2025 = [decimal]62 }
}

# Core operating working-capital investment is the negative of the cash-flow effects
# of A/R + inventory + contract assets + A/P + contract liabilities.
# Other assets and other liabilities are shown separately because they mix tax,
# environmental, litigation, and separation-related balances with operating items.
$wc = [ordered]@{
    FY2025 = @{ AR = -118; Inventory = -390; ContractAssets = -149; AP = 196; ContractLiabilities = 268; OtherAssets = -31; OtherLiabilities = 581 }
    YTD2026 = @{ AR = -231; Inventory = -323; ContractAssets = -95; AP = 23; ContractLiabilities = 14; OtherAssets = -185; OtherLiabilities = -143 }
    YTD2025 = @{ AR = -390; Inventory = -262; ContractAssets = -76; AP = -57; ContractLiabilities = 4; OtherAssets = 78; OtherLiabilities = 59 }
}

function CoreWcInvestment($x) {
    $cashEffect = [decimal]$x.AR + [decimal]$x.Inventory + [decimal]$x.ContractAssets + [decimal]$x.AP + [decimal]$x.ContractLiabilities
    return -$cashEffect
}

function BroadWcInvestment($x) {
    return (CoreWcInvestment $x) - [decimal]$x.OtherAssets - [decimal]$x.OtherLiabilities
}

"`nTTM bridge"
foreach ($name in $bridge.Keys) {
    $x = $bridge[$name]
    $ttm = Ttm $x.FY2025 $x.YTD2026 $x.YTD2025
    "{0}: FY2025 {1}; YTD2026 {2}; YTD2025 {3}; TTM {4}" -f $name, $x.FY2025, $x.YTD2026, $x.YTD2025, $ttm
}

$coreFy = CoreWcInvestment $wc.FY2025
$coreCy = CoreWcInvestment $wc.YTD2026
$corePy = CoreWcInvestment $wc.YTD2025
$coreTtm = Ttm $coreFy $coreCy $corePy
$broadFy = BroadWcInvestment $wc.FY2025
$broadCy = BroadWcInvestment $wc.YTD2026
$broadPy = BroadWcInvestment $wc.YTD2025
$broadTtm = Ttm $broadFy $broadCy $broadPy
"Core operating WC investment: FY2025 $coreFy; YTD2026 $coreCy; YTD2025 $corePy; TTM $coreTtm"
"Broad reported change-line WC investment: FY2025 $broadFy; YTD2026 $broadCy; YTD2025 $broadPy; TTM $broadTtm"

# Historical inputs. D&A uses the cash-flow statement; segment profit uses the CODM measure.
$history = @(
    [pscustomobject]@{ Year='2023'; Revenue=[decimal]13790; NetIncomeAttr=[decimal]2886; SegmentProfit=[decimal]3775; Capex=[decimal]387; DA=[decimal](226+76); SBC=[decimal]73; CoreWc=[decimal]275; BroadWc=[decimal]167; ProductSales=[decimal]7098; ProductCost=[decimal]5361; ServiceSales=[decimal]6692; ServiceCost=[decimal]3146 },
    [pscustomobject]@{ Year='2024'; Revenue=[decimal]15445; NetIncomeAttr=[decimal]2817; SegmentProfit=[decimal]3708; Capex=[decimal]488; DA=[decimal](246+100); SBC=[decimal]74; CoreWc=[decimal]745; BroadWc=[decimal]467; ProductSales=[decimal]8135; ProductCost=[decimal]6441; ServiceSales=[decimal]7310; ServiceCost=[decimal]3502 },
    [pscustomobject]@{ Year='2025'; Revenue=[decimal]17404; NetIncomeAttr=[decimal]2687; SegmentProfit=[decimal]4085; Capex=[decimal]504; DA=[decimal](275+137); SBC=[decimal]83; CoreWc=$coreFy; BroadWc=$broadFy; ProductSales=[decimal]9985; ProductCost=[decimal]7550; ServiceSales=[decimal]7419; ServiceCost=[decimal]3791 },
    [pscustomobject]@{ Year='TTM 2026-09-26'; Revenue=(Ttm 17404 13518 12896); NetIncomeAttr=(Ttm 2687 1606 2265); SegmentProfit=(Ttm 4085 3251 3257); Capex=(Ttm 504 428 372); DA=(Ttm 412 355 303); SBC=(Ttm 83 89 62); CoreWc=$coreTtm; BroadWc=$broadTtm; ProductSales=(Ttm 9985 7723 7191); ProductCost=(Ttm 7550 5805 5422); ServiceSales=(Ttm 7419 5795 5705); ServiceCost=(Ttm 3791 2787 2730) }
)

"`nHistory and ratios"
foreach ($h in $history) {
    $productGp = $h.ProductSales - $h.ProductCost
    $serviceGp = $h.ServiceSales - $h.ServiceCost
    "{0}: attributable net margin {1:N2}%; segment-profit margin {2:N2}%; capex/revenue {3:N2}%; D&A/revenue {4:N2}%; core-WC investment/revenue {5:N2}%; broad-WC investment/revenue {6:N2}%; SBC/revenue {7:N2}%; product gross margin {8:N2}%; service gross margin {9:N2}%" -f $h.Year, (Pct $h.NetIncomeAttr $h.Revenue), (Pct $h.SegmentProfit $h.Revenue), (Pct $h.Capex $h.Revenue), (Pct $h.DA $h.Revenue), (Pct $h.CoreWc $h.Revenue), (Pct $h.BroadWc $h.Revenue), (Pct $h.SBC $h.Revenue), (Pct $productGp $h.ProductSales), (Pct $serviceGp $h.ServiceSales)
}

# TTM identified items from the segment-profit reconciliation.
$items = [ordered]@{
    AcquisitionIntangibleAmortization = (Ttm 52 72 37)
    StockCompensation = (Ttm 83 89 62)
    TransactionCosts = (Ttm 269 540 160)
    EnvironmentalExpense = (Ttm 389 61 363)
    HoneywellTrademarkLicenseExpense = (Ttm 0 54 0)
}
"`nTTM identified items"
foreach ($name in $items.Keys) { "${name}: $($items[$name])" }

# Balance-sheet and share inputs.
$cash = [decimal]1558
$minimumOperatingCash = [decimal]1000
$excessCash = $cash - $minimumOperatingCash
$debtPrincipal = [decimal]16005
$netDebtAfterExcessCash = $debtPrincipal - $excessCash
$basicShares = [decimal]317.031836
$incrementalDilution = [decimal]0.7
$dilutedShares = $basicShares + $incrementalDilution
"`nBalance sheet and shares"
"Cash $cash; judged minimum operating cash $minimumOperatingCash; excess cash $excessCash"
"Debt principal $debtPrincipal; debt less excess cash $netDebtAfterExcessCash"
"Basic shares $basicShares; incremental dilutive shares $incrementalDilution; supported diluted count $dilutedShares"

# Additional research-stage diagnostics. These are not forecasts.
$ttmRevenue = Ttm 17404 13518 12896
$ttmNetIncome = Ttm 2687 1606 2265
$ttmDa = Ttm 412 355 303
$ttmCapex = Ttm 504 428 372
$reportedOwnerCashBeforeOtherReinvestmentAndBorrowing = $ttmNetIncome + $ttmDa - $ttmCapex - $coreTtm
$netDebtCashProceeds = [decimal]15954
$mechanicalOwnerCashIncludingBorrowing = $reportedOwnerCashBeforeOtherReinvestmentAndBorrowing + $netDebtCashProceeds
$backlog = [decimal]19324
$governmentSales2025 = [decimal]4604
$environmentalAccrual = [decimal]815
$environmentalTotalLow = [decimal]2 * $environmentalAccrual
$environmentalTotalHigh = [decimal]3 * $environmentalAccrual
$environmentalIncrementalLow = $environmentalTotalLow - $environmentalAccrual
$environmentalIncrementalHigh = $environmentalTotalHigh - $environmentalAccrual
"`nResearch-stage diagnostics"
"Reported TTM owner cash before normalization, other reinvestment, and net borrowing: $reportedOwnerCashBeforeOtherReinvestmentAndBorrowing"
"Mechanical amount after $netDebtCashProceeds of debt cash proceeds: $mechanicalOwnerCashIncludingBorrowing (not sustainable; debt funded the separation distribution)"
"Backlog/revenue: {0:N2}%" -f (Pct $backlog $ttmRevenue)
"2025 U.S. government sales/revenue: {0:N2}%" -f (Pct $governmentSales2025 17404)
"Debt principal/TTM revenue: {0:N2}%" -f (Pct $debtPrincipal $ttmRevenue)
"Environmental total reasonably possible: $environmentalTotalLow to $environmentalTotalHigh; incremental above accrual: $environmentalIncrementalLow to $environmentalIncrementalHigh"

# Segment table (2025 and 2024).
$segments = @(
    [pscustomobject]@{ Segment='Electronic Solutions'; Rev2025=6816; Rev2024=6025; Profit2025=1988; Profit2024=1912 },
    [pscustomobject]@{ Segment='Engines & Power Systems'; Rev2025=5411; Rev2024=4731; Profit2025=691; Profit2024=692 },
    [pscustomobject]@{ Segment='Control Systems'; Rev2025=5177; Rev2024=4689; Profit2025=1523; Profit2024=1226 },
    [pscustomobject]@{ Segment='Corporate and All Other'; Rev2025=0; Rev2024=0; Profit2025=-117; Profit2024=-122 }
)
"`nSegments"
foreach ($s in $segments) {
    if ($s.Rev2025 -ne 0) {
        "{0}: revenue 2025 {1}; 2024 {2}; segment profit 2025 {3}; 2024 {4}; margin 2025 {5:N2}%; 2024 {6:N2}%" -f $s.Segment, $s.Rev2025, $s.Rev2024, $s.Profit2025, $s.Profit2024, (Pct $s.Profit2025 $s.Rev2025), (Pct $s.Profit2024 $s.Rev2024)
    } else {
        "{0}: revenue 2025 {1}; 2024 {2}; segment profit 2025 {3}; 2024 {4}" -f $s.Segment, $s.Rev2025, $s.Rev2024, $s.Profit2025, $s.Profit2024
    }
}
