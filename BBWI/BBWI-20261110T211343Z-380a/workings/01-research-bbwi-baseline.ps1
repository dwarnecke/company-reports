$ErrorActionPreference = 'Stop'

# Bath & Body Works research-stage calculations.
# All monetary values are USD millions unless otherwise stated.
# Inputs are transcribed from the company's filings and releases cited in the report.

function D([string]$value) { return [decimal]$value }
function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return ($numerator / $denominator) * (D '100')
}
function Fmt([decimal]$value, [int]$places = 2) {
    return $value.ToString("N$places")
}

# Known-value arithmetic check required by the analytical policy.
$check = (D '10') / (D '4')
if ($check -ne (D '2.5')) { throw 'Decimal arithmetic check failed.' }
Write-Output "Arithmetic check: 10 / 4 = $check"

# Latest fiscal year and latest 26-week interim periods.
$fy2025 = [ordered]@{
    Revenue = D '7291'; GrossProfit = D '3189'; OperatingIncome = D '1126'
    NetIncome = D '649'; DA = D '254'; Capex = D '237'; SBC = D '31'
    ARCashEffect = D '25'; InventoryCashEffect = D '37'
    APAccruedCashEffect = D '111'; OtherAssetsLiabilitiesCashEffect = D '-3'
    IncomeTaxPayableCashEffect = D '-57'; NetBorrowing = D '0'
}
$ytd2026 = [ordered]@{
    Revenue = D '2892'; GrossProfit = D '1279'; OperatingIncome = D '447'
    NetIncome = D '301'; DA = D '120'; Capex = D '98'; SBC = D '10'
    ARCashEffect = D '26'; InventoryCashEffect = D '-185'
    APAccruedCashEffect = D '191'; OtherAssetsLiabilitiesCashEffect = D '-37'
    IncomeTaxPayableCashEffect = D '-56'; NetBorrowing = D '-289'
}
$ytd2025 = [ordered]@{
    Revenue = D '2974'; GrossProfit = D '1287'; OperatingIncome = D '367'
    NetIncome = D '169'; DA = D '128'; Capex = D '93'; SBC = D '18'
    ARCashEffect = D '75'; InventoryCashEffect = D '-241'
    APAccruedCashEffect = D '157'; OtherAssetsLiabilitiesCashEffect = D '-22'
    IncomeTaxPayableCashEffect = D '-139'; NetBorrowing = D '0'
}

function OperatingWcInvestment($period) {
    # Investment is the negative of the cash-flow-statement cash effects.
    # Income taxes payable are excluded from operating working capital.
    return -($period.ARCashEffect + $period.InventoryCashEffect +
        $period.APAccruedCashEffect + $period.OtherAssetsLiabilitiesCashEffect)
}
function BroadWcInvestment($period) {
    return (OperatingWcInvestment $period) - $period.IncomeTaxPayableCashEffect
}

$baselineLines = @('Revenue', 'NetIncome', 'DA', 'Capex', 'SBC', 'GrossProfit', 'OperatingIncome')
Write-Output "`nTTM baseline (FY2025 + YTD2026 - YTD2025)"
foreach ($line in $baselineLines) {
    $ttm = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
    Write-Output ("{0,-18} FY {1,9} + CYTD {2,9} - PYTD {3,9} = TTM {4,9}" -f
        $line, (Fmt $fy2025[$line]), (Fmt $ytd2026[$line]), (Fmt $ytd2025[$line]), (Fmt $ttm))
}

$fyWc = OperatingWcInvestment $fy2025
$cytdWc = OperatingWcInvestment $ytd2026
$pytdWc = OperatingWcInvestment $ytd2025
$ttmWc = $fyWc + $cytdWc - $pytdWc
$ttmBroadWc = (BroadWcInvestment $fy2025) + (BroadWcInvestment $ytd2026) - (BroadWcInvestment $ytd2025)
Write-Output ("{0,-18} FY {1,9} + CYTD {2,9} - PYTD {3,9} = TTM {4,9}" -f
    'WC investment', (Fmt $fyWc), (Fmt $cytdWc), (Fmt $pytdWc), (Fmt $ttmWc))
Write-Output ("Broad WC including income-tax payables: TTM {0}; difference {1}" -f
    (Fmt $ttmBroadWc), (Fmt ($ttmBroadWc - $ttmWc)))

# Supplier-finance balances: FY growth plus current YTD growth less prior YTD growth.
# The filing classifies these obligations in accounts payable and operating cash flow,
# and states that scheduled terms are unchanged and the company gives no guarantee.
$scfFeb2025 = D '7'; $scfJan2026 = D '115'; $scfAug2026 = D '208'; $scfAug2025 = D '90'
$scfTtmGrowth = ($scfJan2026 - $scfFeb2025) + ($scfAug2026 - $scfJan2026) - ($scfAug2025 - $scfFeb2025)
$wcRelease = -$ttmWc
$wcReleaseExScfGrowth = $wcRelease - $scfTtmGrowth
Write-Output ("Supplier-finance TTM balance growth = ({0} - {1}) + ({2} - {0}) - ({3} - {1}) = {4}" -f
    (Fmt $scfJan2026), (Fmt $scfFeb2025), (Fmt $scfAug2026), (Fmt $scfAug2025), (Fmt $scfTtmGrowth))
Write-Output ("Operating-WC cash release {0} - supplier-finance growth {1} = underlying release {2}" -f
    (Fmt $wcRelease), (Fmt $scfTtmGrowth), (Fmt $wcReleaseExScfGrowth))

$ttm = [ordered]@{}
foreach ($line in $baselineLines) { $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line] }
$ttm.NetBorrowing = $fy2025.NetBorrowing + $ytd2026.NetBorrowing - $ytd2025.NetBorrowing
$ttm.WcInvestment = $ttmWc
$rawOwnerCashFlow = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WcInvestment + $ttm.NetBorrowing
Write-Output ("Raw, unnormalized owner cash flow = NI {0} + D&A {1} - capex {2} - WC investment ({3}) + net borrowing ({4}) = {5}" -f
    (Fmt $ttm.NetIncome), (Fmt $ttm.DA), (Fmt $ttm.Capex), (Fmt $ttm.WcInvestment),
    (Fmt $ttm.NetBorrowing), (Fmt $rawOwnerCashFlow))

# Five-year continuing-operations history. FY2021 D&A/capex/SBC exclude the
# Victoria's Secret discontinued operation; working capital cannot be separated.
$history = @(
    [ordered]@{ FiscalYear='2021'; Revenue=D '7882'; GrossProfit=D '3855'; OperatingIncome=D '2009'; NetIncome=D '1075'; DA=D '205'; Capex=D '205'; WcInvestment=$null; SBC=D '31' },
    [ordered]@{ FiscalYear='2022'; Revenue=D '7560'; GrossProfit=D '3255'; OperatingIncome=D '1376'; NetIncome=D '794'; DA=D '221'; Capex=D '328'; WcInvestment=D '-29'; SBC=D '38' },
    [ordered]@{ FiscalYear='2023'; Revenue=D '7429'; GrossProfit=D '3236'; OperatingIncome=D '1285'; NetIncome=D '878'; DA=D '269'; Capex=D '298'; WcInvestment=D '116'; SBC=D '43' },
    [ordered]@{ FiscalYear='2024'; Revenue=D '7307'; GrossProfit=D '3234'; OperatingIncome=D '1266'; NetIncome=D '798'; DA=D '282'; Capex=D '226'; WcInvestment=D '70'; SBC=D '40' },
    [ordered]@{ FiscalYear='2025'; Revenue=D '7291'; GrossProfit=D '3189'; OperatingIncome=D '1126'; NetIncome=D '649'; DA=D '254'; Capex=D '237'; WcInvestment=D '-170'; SBC=D '31' }
)
Write-Output "`nFive-year ratios as a percentage of revenue"
foreach ($row in $history) {
    $wcText = if ($null -eq $row.WcInvestment) { 'N/A' } else { (Fmt (Pct $row.WcInvestment $row.Revenue)) + '%' }
    Write-Output ("FY{0}: gross {1}% | operating {2}% | net {3}% | D&A {4}% | capex {5}% | WC investment {6} | SBC {7}%" -f
        $row.FiscalYear, (Fmt (Pct $row.GrossProfit $row.Revenue)),
        (Fmt (Pct $row.OperatingIncome $row.Revenue)), (Fmt (Pct $row.NetIncome $row.Revenue)),
        (Fmt (Pct $row.DA $row.Revenue)), (Fmt (Pct $row.Capex $row.Revenue)),
        $wcText, (Fmt (Pct $row.SBC $row.Revenue)))
}
Write-Output ("TTM: gross {0}% | operating {1}% | net {2}% | D&A {3}% | capex {4}% | WC investment {5}% | SBC {6}%" -f
    (Fmt (Pct $ttm.GrossProfit $ttm.Revenue)), (Fmt (Pct $ttm.OperatingIncome $ttm.Revenue)),
    (Fmt (Pct $ttm.NetIncome $ttm.Revenue)), (Fmt (Pct $ttm.DA $ttm.Revenue)),
    (Fmt (Pct $ttm.Capex $ttm.Revenue)), (Fmt (Pct $ttm.WcInvestment $ttm.Revenue)),
    (Fmt (Pct $ttm.SBC $ttm.Revenue)))

# Current company guidance: percentage decline applied mechanically to FY2025 revenue.
$guidanceLow = $fy2025.Revenue * ((D '1') - (D '0.04'))
$guidanceHigh = $fy2025.Revenue * ((D '1') - (D '0.025'))
Write-Output "`nGuidance-derived FY2026 revenue range"
Write-Output ('7,291 * (1 - 4.0%) = {0}; 7,291 * (1 - 2.5%) = {1}' -f (Fmt $guidanceLow 3), (Fmt $guidanceHigh 3))

# Debt and excess-asset bridge. The August 19 redemption and September dividend
# are known subsequent cash outflows; intervening operating cash flows are unknown.
$cashAug1 = D '794'
$minimumOperatingCash = D '350' # Judgment based on scale, seasonality, and the prior-year $364m seasonal low.
$redemptionCash = D '253'
$septemberDividend = D '40'
$decemberDeclaredDividend = (D '0.20') * (D '201.645313')
$knownOutflowProFormaCash = $cashAug1 - $redemptionCash - $septemberDividend
$knownOutflowCashAfterDeclaredDividend = $knownOutflowProFormaCash - $decemberDeclaredDividend
$aug1ExcessCash = $cashAug1 - $minimumOperatingCash
$knownOutflowExcessCash = $knownOutflowProFormaCash - $minimumOperatingCash
$knownOutflowExcessAfterDeclaredDividend = $knownOutflowCashAfterDeclaredDividend - $minimumOperatingCash
$aug1DebtPrincipal = D '3632'
$redeemedPrincipal = D '250'
$proFormaDebtPrincipal = $aug1DebtPrincipal - $redeemedPrincipal
Write-Output "`nBalance-sheet bridge"
Write-Output ("August 1 cash {0} - minimum operating cash judgment {1} = excess cash {2}" -f
    (Fmt $cashAug1), (Fmt $minimumOperatingCash), (Fmt $aug1ExcessCash))
Write-Output ("Known-outflow pro forma cash {0} - redemption cash {1} - September dividend {2} = {3}; less minimum = {4}" -f
    (Fmt $cashAug1), (Fmt $redemptionCash), (Fmt $septemberDividend),
    (Fmt $knownOutflowProFormaCash), (Fmt $knownOutflowExcessCash))
Write-Output ("After November 6 declared dividend of {0}, known-outflow cash = {1}; excess over minimum = {2}" -f
    (Fmt $decemberDeclaredDividend 3), (Fmt $knownOutflowCashAfterDeclaredDividend 3),
    (Fmt $knownOutflowExcessAfterDeclaredDividend 3))
Write-Output ("Debt principal {0} - redeemed principal {1} = pro forma principal {2}" -f
    (Fmt $aug1DebtPrincipal), (Fmt $redeemedPrincipal), (Fmt $proFormaDebtPrincipal))

# Capital allocation from fiscal 2022 through the latest YTD interim.
$capitalAllocation = @(
    [ordered]@{ Period='FY2022'; Repurchases=D '1312'; Dividends=D '186'; DebtRepayment=D '0' },
    [ordered]@{ Period='FY2023'; Repurchases=D '148'; Dividends=D '182'; DebtRepayment=D '447' },
    [ordered]@{ Period='FY2024'; Repurchases=D '401'; Dividends=D '177'; DebtRepayment=D '522' },
    [ordered]@{ Period='FY2025'; Repurchases=D '401'; Dividends=D '167'; DebtRepayment=D '0' },
    [ordered]@{ Period='YTD2026'; Repurchases=D '0'; Dividends=D '80'; DebtRepayment=D '289' }
)
$repurchases = D '0'; $dividends = D '0'; $debtRepayments = D '0'
foreach ($row in $capitalAllocation) {
    $repurchases += $row.Repurchases; $dividends += $row.Dividends; $debtRepayments += $row.DebtRepayment
}
$shareReduction = ((D '229') - (D '201')) / (D '229') * (D '100')
Write-Output "`nCapital allocation"
Write-Output ("FY2022-YTD2026 repurchases {0}; dividends {1}; debt repayments {2}" -f
    (Fmt $repurchases), (Fmt $dividends), (Fmt $debtRepayments))
Write-Output ("Approximate share reduction from 229m to 201m = {0}%" -f (Fmt $shareReduction))

# Store-unit disclosure: the company does not disclose four-wall profit, new-store
# cost, or payback. This ratio is only an upper bound because real-estate capex also
# includes remodels and other store work.
$realEstateCapexFy2025 = D '140'; $grossStoreOpeningsFy2025 = D '94'
$capexPerGrossOpeningUpperBound = $realEstateCapexFy2025 / $grossStoreOpeningsFy2025
Write-Output "`nStore-unit disclosure bound"
Write-Output ("FY2025 real-estate capex {0} / {1} gross openings = {2}m per opening upper bound; not actual new-store cost" -f
    (Fmt $realEstateCapexFy2025), (Fmt $grossStoreOpeningsFy2025 0), (Fmt $capexPerGrossOpeningUpperBound 3))

# Latest best-supported diluted count: exact cover-page common shares plus the
# approximately 1.0m incremental effect in the latest diluted EPS reconciliation.
$coverShares = D '201.645313'
$incrementalDilution = D '1.0'
$dilutedShares = $coverShares + $incrementalDilution
Write-Output "`nShares"
Write-Output ("201.645313m cover shares + approximately 1.0m dilutive awards = {0}m best-supported diluted count" -f (Fmt $dilutedShares 3))

# Non-recurring items that remain in the TTM bridge. Signs are economic effects on
# reported income: gains/benefits positive, costs/losses negative. The tariff-interest
# component is approximate because the filing reports an approximately $85m cash receipt
# and approximately $80m reduction of cost of goods sold.
$ttmOneOffs = @(
    [ordered]@{ Item='Business transformation costs'; PretaxEffect=D '-32'; IncomeStatementLine='COGS and G&A/store operating expenses' },
    [ordered]@{ Item='Payment-card interchange settlement'; PretaxEffect=D '88'; IncomeStatementLine='G&A/store operating expenses' },
    [ordered]@{ Item='IEEPA tariff refunds in COGS'; PretaxEffect=D '80'; IncomeStatementLine='COGS, buying and occupancy' },
    [ordered]@{ Item='IEEPA refund interest (approximate)'; PretaxEffect=D '5'; IncomeStatementLine='Other income, net' },
    [ordered]@{ Item='Debt-extinguishment loss'; PretaxEffect=D '-8'; IncomeStatementLine='Other income, net' },
    [ordered]@{ Item='Non-core asset-sale gains'; PretaxEffect=D '11'; IncomeStatementLine='Other income, net' },
    [ordered]@{ Item='Tax-matter resolution benefit'; PretaxEffect=D '62'; IncomeStatementLine='Provision for income taxes (after-tax item)' }
)
Write-Output "`nTTM non-recurring items still included in reported results"
foreach ($item in $ttmOneOffs) {
    Write-Output ("{0}: {1} | {2}" -f $item.Item, (Fmt $item.PretaxEffect), $item.IncomeStatementLine)
}
