# FIS research-stage calculations. All dollar inputs are USD millions.
# Primary inputs: FIS 2025 Form 10-K and 2026 Q3 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) { return [math]::Round(($numerator / $denominator) * (D '100'), 2) }
function Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) { return $fy + $currentYtd - $priorYtd }

# Reproducibility test required by the analytical policy.
if (((D '10') / (D '4')) -ne (D '2.5')) { throw 'Decimal arithmetic test failed.' }

$baseline = [ordered]@{
    Revenue = [ordered]@{ FY2025 = D '10677'; YTD2026 = D '10126'; YTD2025 = D '7865' }
    NetIncomeAttributableToFIS = [ordered]@{ FY2025 = D '382'; YTD2026 = D '2954'; YTD2025 = D '-128' }
    DepreciationAndAmortization = [ordered]@{ FY2025 = D '1883'; YTD2026 = D '1969'; YTD2025 = D '1415' }
    # Capital expenditures include financed hardware/software as well as cash additions.
    CapitalExpenditures = [ordered]@{ FY2025 = D '1174'; YTD2026 = D '1086'; YTD2025 = D '806' }
    StockBasedCompensation = [ordered]@{ FY2025 = D '181'; YTD2026 = D '146'; YTD2025 = D '136' }
    # Positive value means investment/cash use. Settlement timing and deferred contract costs excluded.
    WorkingCapitalInvestment = [ordered]@{ FY2025 = D '55'; YTD2026 = D '532'; YTD2025 = D '30' }
    # Net cash use in capitalized implementation/contract costs, shown separately from working capital.
    DeferredContractCostInvestment = [ordered]@{ FY2025 = D '469'; YTD2026 = D '292'; YTD2025 = D '304' }
    # Gross borrowings less repayments/financing arrangements; includes acquisition financing.
    NetBorrowing = [ordered]@{ FY2025 = (D '55428') - (D '54348'); YTD2026 = (D '86990') - (D '79313'); YTD2025 = (D '38159') - (D '37155') }
}

"DECIMAL TEST: 10 / 4 = $((D '10') / (D '4'))"
"`nTTM BRIDGE (USD millions)"
"Line | FY2025 | YTD Sep-2026 | YTD Sep-2025 | TTM"
foreach ($name in $baseline.Keys) {
    $row = $baseline[$name]
    $ttm = Ttm $row.FY2025 $row.YTD2026 $row.YTD2025
    "$name | $($row.FY2025) | $($row.YTD2026) | $($row.YTD2025) | $ttm"
}

"`nWORKING-CAPITAL RECONCILIATION (positive = investment/cash use; USD millions)"
$workingCapital = @(
    [pscustomobject]@{ Period = 'FY2025'; TradeOtherReceivables = D '246'; RelatedPartyReceivable = D '-44'; PrepaidsOtherAssets = D '135'; DeferredRevenue = D '-64'; PayablesOtherLiabilities = D '-218' }
    [pscustomobject]@{ Period = 'YTD2026'; TradeOtherReceivables = D '76'; RelatedPartyReceivable = D '-39'; PrepaidsOtherAssets = D '169'; DeferredRevenue = D '88'; PayablesOtherLiabilities = D '238' }
    [pscustomobject]@{ Period = 'YTD2025'; TradeOtherReceivables = D '-59'; RelatedPartyReceivable = D '-50'; PrepaidsOtherAssets = D '1'; DeferredRevenue = D '37'; PayablesOtherLiabilities = D '101' }
)
foreach ($row in $workingCapital) {
    $total = $row.TradeOtherReceivables + $row.RelatedPartyReceivable + $row.PrepaidsOtherAssets + $row.DeferredRevenue + $row.PayablesOtherLiabilities
    "$($row.Period) | $($row.TradeOtherReceivables) | $($row.RelatedPartyReceivable) | $($row.PrepaidsOtherAssets) | $($row.DeferredRevenue) | $($row.PayablesOtherLiabilities) | $total"
}
$ttmWc = Ttm (D '55') (D '532') (D '30')
"TTM working-capital investment = 55 + 532 - 30 = $ttmWc"

"`nTTM RATIOS"
$ttmRevenue = Ttm (D '10677') (D '10126') (D '7865')
foreach ($name in @('NetIncomeAttributableToFIS','DepreciationAndAmortization','CapitalExpenditures','StockBasedCompensation','WorkingCapitalInvestment','DeferredContractCostInvestment')) {
    $row = $baseline[$name]
    $ttm = Ttm $row.FY2025 $row.YTD2026 $row.YTD2025
    "$name / revenue = $(Pct $ttm $ttmRevenue)%"
}

"`nLATEST ANNUAL SEGMENTS (USD millions)"
$segments = @(
    [pscustomobject]@{ Segment = 'Banking Solutions'; Revenue2025 = D '7285'; Revenue2024 = D '6892'; Profit2025 = D '3165'; Profit2024 = D '3032' }
    [pscustomobject]@{ Segment = 'Capital Market Solutions'; Revenue2025 = D '3196'; Revenue2024 = D '2979'; Profit2025 = D '1657'; Profit2024 = D '1519' }
    [pscustomobject]@{ Segment = 'Corporate and Other'; Revenue2025 = D '196'; Revenue2024 = D '256'; Profit2025 = D '-491'; Profit2024 = D '-415' }
)
foreach ($row in $segments) {
    "$($row.Segment) | $($row.Revenue2025) | $($row.Revenue2024) | $($row.Profit2025) | $($row.Profit2024) | margin 2025 $(Pct $row.Profit2025 $row.Revenue2025)% | margin 2024 $(Pct $row.Profit2024 $row.Revenue2024)%"
}

"`nRECURRING-REVENUE ECONOMICS"
$recurringRevenue2025 = D '8543'
$remainingPerformanceObligations = D '23500'
"Recurring revenue / FY2025 revenue = $(Pct $recurringRevenue2025 (D '10677'))%"
"Remaining performance obligations / FY2025 revenue = $([math]::Round(($remainingPerformanceObligations / (D '10677')), 2))x"

"`nSHARE COUNT"
$coverShares = D '515.470244'
$incrementalDilution = D '1'
$estimatedDilutedShares = $coverShares + $incrementalDilution
"Cover shares (Nov. 2, 2026, millions) = $coverShares"
"Incremental common-stock equivalents (Q3 2026 diluted less basic, millions) = $incrementalDilution"
"Best-supported valuation-date diluted count (millions; derived) = $estimatedDilutedShares"

"`nFIVE-YEAR CONTINUING-OPERATIONS HISTORY AND RATIOS"
# Working-capital investment excludes settlement balances and deferred contract costs.
# 2021 continuing-operations working-capital components were not separately recast in a later filing.
$history = @(
    [pscustomobject]@{ Year = 2021; Revenue = D '9339'; OperatingIncome = D '1040'; NetIncomeToFIS = D '320'; DA = D '1871'; Capex = D '953'; WC = $null; DeferredContract = $null; SBC = D '283' }
    [pscustomobject]@{ Year = 2022; Revenue = D '9720'; OperatingIncome = D '1176'; NetIncomeToFIS = D '576'; DA = D '1878'; Capex = D '1059'; WC = D '314'; DeferredContract = D '415'; SBC = D '189' }
    [pscustomobject]@{ Year = 2023; Revenue = D '9831'; OperatingIncome = D '1447'; NetIncomeToFIS = D '502'; DA = D '1744'; Capex = D '833'; WC = D '-306'; DeferredContract = D '418'; SBC = D '120' }
    [pscustomobject]@{ Year = 2024; Revenue = D '10127'; OperatingIncome = D '1709'; NetIncomeToFIS = D '787'; DA = D '1737'; Capex = D '1004'; WC = D '280'; DeferredContract = D '509'; SBC = D '186' }
    [pscustomobject]@{ Year = 2025; Revenue = D '10677'; OperatingIncome = D '1741'; NetIncomeToFIS = D '382'; DA = D '1883'; Capex = D '1174'; WC = D '55'; DeferredContract = D '469'; SBC = D '181' }
)
"Year | Revenue | Operating margin | Net margin attributable to FIS | D&A/revenue | Capex/revenue | WC investment/revenue | Deferred-contract investment/revenue | SBC/revenue"
foreach ($row in $history) {
    $wcRatio = if ($null -eq $row.WC) { 'not separately available' } else { "$(Pct $row.WC $row.Revenue)%" }
    $dcRatio = if ($null -eq $row.DeferredContract) { 'not separately available' } else { "$(Pct $row.DeferredContract $row.Revenue)%" }
    "$($row.Year) | $($row.Revenue) | $(Pct $row.OperatingIncome $row.Revenue)% | $(Pct $row.NetIncomeToFIS $row.Revenue)% | $(Pct $row.DA $row.Revenue)% | $(Pct $row.Capex $row.Revenue)% | $wcRatio | $dcRatio | $(Pct $row.SBC $row.Revenue)%"
}

"`nTTM IDENTIFIED NON-RECURRING / NORMALIZATION ITEMS (USD millions)"
$ttmImpairments = Ttm (D '18') (D '104') (D '4')
$ttmAcqIntegrationOther = Ttm (D '689') (D '532') (D '503')
$ttmSaleLoss = Ttm (D '119') (D '-2') (D '97')
$ttmEquityMethodIncome = Ttm (D '-526') (D '2214') (D '-692')
$ttmPurchaseAccountingAmortization = Ttm (D '668') (D '931') (D '517')
"Asset impairments = 18 + 104 - 4 = $ttmImpairments expense"
"Acquisition, integration and other costs = 689 + 532 - 503 = $ttmAcqIntegrationOther expense"
"Loss/(gain) on sales, investments and other = 119 + (-2) - 97 = $ttmSaleLoss expense"
"Equity-method income, net of tax = (-526) + 2214 - (-692) = $ttmEquityMethodIncome income (dominated by Worldpay-sale gain)"
"Purchase-accounting amortization = 668 + 931 - 517 = $ttmPurchaseAccountingAmortization expense (recurring accounting charge, not labeled a one-off)"

"`nBALANCE-SHEET AND CAPITAL-RETURN CHECKS (USD millions)"
$debtDec2025 = (D '2729') + (D '10253')
$debtSep2026 = (D '3904') + (D '16865')
$equityDec2025 = D '13902'
$equitySep2026 = D '16231'
$cashDec2025 = D '599'
$cashSep2026 = D '740'
$investedCapitalDec2025 = $debtDec2025 + $equityDec2025 - $cashDec2025
$investedCapitalSep2026 = $debtSep2026 + $equitySep2026 - $cashSep2026
$averageInvestedCapital = ($investedCapitalDec2025 + $investedCapitalSep2026) / (D '2')
$ttmOperatingIncome = Ttm (D '1741') (D '1590') (D '1212')
$illustrativeTaxRate = D '0.25'
$ttmNopat = $ttmOperatingIncome * ((D '1') - $illustrativeTaxRate)
"Debt at Dec. 31, 2025 = 2,729 + 10,253 = $debtDec2025"
"Debt at Sep. 30, 2026 = 3,904 + 16,865 = $debtSep2026"
"Invested capital at Dec. 31, 2025 = 12,982 + 13,902 - 599 = $investedCapitalDec2025"
"Invested capital at Sep. 30, 2026 = 20,769 + 16,231 - 740 = $investedCapitalSep2026"
"Simple average invested capital = $averageInvestedCapital"
"TTM operating income = 1,741 + 1,590 - 1,212 = $ttmOperatingIncome"
"Illustrative NOPAT at 25% normalized tax rate = $ttmNopat"
"Illustrative GAAP operating return on simple average invested capital = $(Pct $ttmNopat $averageInvestedCapital)%"
"Illustrative GAAP operating return on ending invested capital = $(Pct $ttmNopat $investedCapitalSep2026)%"

$minimumOperatingCash = D '500'
$excessCash = $cashSep2026 - $minimumOperatingCash
"Judged minimum operating cash = $minimumOperatingCash"
"Excess unrestricted cash = 740 - 500 = $excessCash"

"`nDEBT MATURITIES AT SEP. 30, 2026 (principal; USD millions)"
$maturities = [ordered]@{ 'Remainder 2026' = D '38'; '2027' = D '1710'; '2028' = D '4301'; '2029' = D '3457'; '2030' = D '1729'; 'Thereafter' = D '5904' }
$maturityTotal = D '0'
foreach ($key in $maturities.Keys) { $maturityTotal += $maturities[$key]; "$key | $($maturities[$key])" }
"Total contractual long-term principal = $maturityTotal"
"Commercial paper / short-term borrowings, outside maturity schedule = 3904"

"`nISSUER SOLUTIONS DISCLOSED CONTRIBUTION"
$issuerRevenueYtd26 = D '1920'
$issuerPretaxYtd26 = D '110'
$issuerRevenueQ326 = D '662'
$issuerPretaxQ326 = D '38'
"Jan. 9-Sep. 30 pre-tax margin = $(Pct $issuerPretaxYtd26 $issuerRevenueYtd26)% = 110 / 1,920"
"Q3 pre-tax margin = $(Pct $issuerPretaxQ326 $issuerRevenueQ326)% = 38 / 662"

"`nSELECTED PEER GAAP OPERATING MARGINS"
$fiservRevenue25 = D '21193'
$fiservOperating25 = D '5818'
$jackRevenue26 = D '2544.339'
$jackOperating26 = D '635.033'
$broadridgeRevenue26 = D '7476.8'
$broadridgeOperating26 = D '1300.6'
"Fiserv FY2025 = $(Pct $fiservOperating25 $fiservRevenue25)% = 5,818 / 21,193"
"Jack Henry FY2026 = $(Pct $jackOperating26 $jackRevenue26)% = 635.033 / 2,544.339"
"Broadridge FY2026 = $(Pct $broadridgeOperating26 $broadridgeRevenue26)% = 1,300.6 / 7,476.8"

"`nMECHANICAL REPORTED OWNER-CASH BRIDGE (USD millions; not normalized)"
$ttmOtherReinvestment = Ttm (D '469') (D '292') (D '304')
$ttmNetBorrowing = Ttm (D '1080') (D '7677') (D '1004')
$ttmNetIncomeBridge = Ttm $baseline.NetIncomeAttributableToFIS.FY2025 $baseline.NetIncomeAttributableToFIS.YTD2026 $baseline.NetIncomeAttributableToFIS.YTD2025
$ttmDABridge = Ttm $baseline.DepreciationAndAmortization.FY2025 $baseline.DepreciationAndAmortization.YTD2026 $baseline.DepreciationAndAmortization.YTD2025
$ttmCapexBridge = Ttm $baseline.CapitalExpenditures.FY2025 $baseline.CapitalExpenditures.YTD2026 $baseline.CapitalExpenditures.YTD2025
$ttmWCBridge = Ttm $baseline.WorkingCapitalInvestment.FY2025 $baseline.WorkingCapitalInvestment.YTD2026 $baseline.WorkingCapitalInvestment.YTD2025
$ttmOwnerCashBeforeBorrowing = $ttmNetIncomeBridge + $ttmDABridge - $ttmCapexBridge - $ttmWCBridge - $ttmOtherReinvestment
$ttmOwnerCash = $ttmOwnerCashBeforeBorrowing + $ttmNetBorrowing
"Before net borrowing = 3,464 + 2,437 - 1,454 - 557 - 457 = $ttmOwnerCashBeforeBorrowing"
"Net borrowing = 1,080 + 7,677 - 1,004 = $ttmNetBorrowing"
"Mechanical reported owner cash = $ttmOwnerCashBeforeBorrowing + $ttmNetBorrowing = $ttmOwnerCash"
