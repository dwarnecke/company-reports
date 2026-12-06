# Caterpillar (CAT) research-stage baseline calculations
# Units: USD millions except per-share data, share counts (millions), and percentages.

$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]$value }
function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return 'n/a' }
    return ('{0:N2}%' -f (($numerator / $denominator) * (D '100')))
}
function Ttm([decimal]$fiscalYear, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fiscalYear + $currentYtd - $priorYtd
}

# Decimal arithmetic self-test required by the analytical policy.
$selfTest = (D '100') / (D '4')
if ($selfTest -ne (D '25')) { throw 'Decimal arithmetic self-test failed.' }
"Decimal self-test: 100 / 4 = $selfTest"

# TTM inputs: FY 2025 + nine months ended September 30, 2026 - nine months ended September 30, 2025.
$ttmInput = [ordered]@{
    Revenue = @((D '67589'), (D '58640'), (D '48456'))
    NetIncomeCommon = @((D '8884'), (D '9429'), (D '6482'))
    DepreciationAmortization = @((D '2262'), (D '1826'), (D '1664'))
    CapexExcludingLeasedAssets = @((D '2821'), (D '2012'), (D '1923'))
    LeasedEquipmentCapex = @((D '1465'), (D '1214'), (D '1021'))
}

# Working-capital cash-flow effects. An investment is the negative of the summed cash-flow effects.
$wc2025 = [ordered]@{
    Receivables = D '-2138'; Inventories = D '-1477'; AccountsPayable = D '1179'
    AccruedExpenses = D '438'; AccruedWages = D '187'; CustomerAdvances = D '1933'
    OtherAssets = D '-176'; OtherLiabilities = D '-294'
}
$wc2026Ytd = [ordered]@{
    Receivables = D '-3761'; Inventories = D '-4118'; AccountsPayable = D '1752'
    AccruedExpenses = D '354'; AccruedWages = D '107'; CustomerAdvances = D '4002'
    OtherAssets = D '-251'; OtherLiabilities = D '237'
}
$wc2025Ytd = [ordered]@{
    Receivables = D '-788'; Inventories = D '-2015'; AccountsPayable = D '1086'
    AccruedExpenses = D '51'; AccruedWages = D '-296'; CustomerAdvances = D '1649'
    OtherAssets = D '-138'; OtherLiabilities = D '-355'
}

$wcCash2025 = ($wc2025.Values | Measure-Object -Sum).Sum
$wcCash2026Ytd = ($wc2026Ytd.Values | Measure-Object -Sum).Sum
$wcCash2025Ytd = ($wc2025Ytd.Values | Measure-Object -Sum).Sum
$wcInvestment2025 = -$wcCash2025
$wcInvestment2026Ytd = -$wcCash2026Ytd
$wcInvestment2025Ytd = -$wcCash2025Ytd
$wcInvestmentTtm = Ttm $wcInvestment2025 $wcInvestment2026Ytd $wcInvestment2025Ytd

$revenueTtm = Ttm $ttmInput.Revenue[0] $ttmInput.Revenue[1] $ttmInput.Revenue[2]
$netIncomeTtm = Ttm $ttmInput.NetIncomeCommon[0] $ttmInput.NetIncomeCommon[1] $ttmInput.NetIncomeCommon[2]
$daTtm = Ttm $ttmInput.DepreciationAmortization[0] $ttmInput.DepreciationAmortization[1] $ttmInput.DepreciationAmortization[2]
$capexExLeasedTtm = Ttm $ttmInput.CapexExcludingLeasedAssets[0] $ttmInput.CapexExcludingLeasedAssets[1] $ttmInput.CapexExcludingLeasedAssets[2]
$leasedCapexTtm = Ttm $ttmInput.LeasedEquipmentCapex[0] $ttmInput.LeasedEquipmentCapex[1] $ttmInput.LeasedEquipmentCapex[2]
$capexTtm = $capexExLeasedTtm + $leasedCapexTtm

"`nTTM baseline reconciliation"
"Line | FY2025 | 9M2026 | 9M2025 | TTM"
"Revenue | $($ttmInput.Revenue[0]) | $($ttmInput.Revenue[1]) | $($ttmInput.Revenue[2]) | $revenueTtm"
"Net income attributable to common | $($ttmInput.NetIncomeCommon[0]) | $($ttmInput.NetIncomeCommon[1]) | $($ttmInput.NetIncomeCommon[2]) | $netIncomeTtm"
"D&A | $($ttmInput.DepreciationAmortization[0]) | $($ttmInput.DepreciationAmortization[1]) | $($ttmInput.DepreciationAmortization[2]) | $daTtm"
"Capex excluding leased equipment | $($ttmInput.CapexExcludingLeasedAssets[0]) | $($ttmInput.CapexExcludingLeasedAssets[1]) | $($ttmInput.CapexExcludingLeasedAssets[2]) | $capexExLeasedTtm"
"Leased-equipment capex | $($ttmInput.LeasedEquipmentCapex[0]) | $($ttmInput.LeasedEquipmentCapex[1]) | $($ttmInput.LeasedEquipmentCapex[2]) | $leasedCapexTtm"
"Total capex | 4286 | 3226 | 2944 | $capexTtm"
"Working-capital investment | $wcInvestment2025 | $wcInvestment2026Ytd | $wcInvestment2025Ytd | $wcInvestmentTtm"

"`nWorking-capital cash-flow cross-check"
"Period | Sum of cash-flow effects | Investment (= negative effect)"
"FY2025 | $wcCash2025 | $wcInvestment2025"
"9M2026 | $wcCash2026Ytd | $wcInvestment2026Ytd"
"9M2025 | $wcCash2025Ytd | $wcInvestment2025Ytd"

# Five-year history. Working-capital investment uses the same cash-flow line definition as above.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=D '50971'; OperatingProfit=D '6878'; NetIncome=D '6489'; DA=D '2352'; Capex=D '2472'; WCInvestment=D '647'; SBC=D '200'},
    [pscustomobject]@{Year=2022; Revenue=D '59427'; OperatingProfit=D '7904'; NetIncome=D '6705'; DA=D '2219'; Capex=D '2599'; WCInvestment=D '1800'; SBC=D '193'},
    [pscustomobject]@{Year=2023; Revenue=D '67060'; OperatingProfit=D '12966'; NetIncome=D '10335'; DA=D '2144'; Capex=D '3092'; WCInvestment=D '-151'; SBC=D '208'},
    [pscustomobject]@{Year=2024; Revenue=D '64809'; OperatingProfit=D '13072'; NetIncome=D '10792'; DA=D '2153'; Capex=D '3215'; WCInvestment=D '859'; SBC=D '223'},
    [pscustomobject]@{Year=2025; Revenue=D '67589'; OperatingProfit=D '11151'; NetIncome=D '8884'; DA=D '2262'; Capex=D '4286'; WCInvestment=D '348'; SBC=D '242'}
)

"`nFive-year consolidated history and ratios"
"Year | Revenue | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue"
foreach ($row in $history) {
    "$($row.Year) | $($row.Revenue) | $(Pct $row.OperatingProfit $row.Revenue) | $(Pct $row.NetIncome $row.Revenue) | $(Pct $row.DA $row.Revenue) | $(Pct $row.Capex $row.Revenue) | $(Pct $row.WCInvestment $row.Revenue) | $(Pct $row.SBC $row.Revenue)"
}

# Segment history. 2021-22 uses the then-filed Energy & Transportation definition;
# 2023-25 uses the current/recast Power & Energy definition.
$segments = @(
    [pscustomobject]@{Year=2021; Segment='Construction Industries'; Sales=D '22106'; Profit=D '3732'},
    [pscustomobject]@{Year=2021; Segment='Resource Industries'; Sales=D '9810'; Profit=D '1229'},
    [pscustomobject]@{Year=2021; Segment='Energy & Transportation (old definition)'; Sales=D '20287'; Profit=D '2804'},
    [pscustomobject]@{Year=2021; Segment='Financial Products'; Sales=D '3073'; Profit=D '908'},
    [pscustomobject]@{Year=2022; Segment='Construction Industries'; Sales=D '25269'; Profit=D '4743'},
    [pscustomobject]@{Year=2022; Segment='Resource Industries'; Sales=D '12314'; Profit=D '1827'},
    [pscustomobject]@{Year=2022; Segment='Energy & Transportation (old definition)'; Sales=D '23752'; Profit=D '3309'},
    [pscustomobject]@{Year=2022; Segment='Financial Products'; Sales=D '3253'; Profit=D '864'},
    [pscustomobject]@{Year=2023; Segment='Construction Industries'; Sales=D '27418'; Profit=D '6975'},
    [pscustomobject]@{Year=2023; Segment='Resource Industries (recast)'; Sales=D '13669'; Profit=D '2836'},
    [pscustomobject]@{Year=2023; Segment='Power & Energy (recast)'; Sales=D '28001'; Profit=D '4936'},
    [pscustomobject]@{Year=2023; Segment='Financial Products'; Sales=D '3785'; Profit=D '909'},
    [pscustomobject]@{Year=2024; Segment='Construction Industries'; Sales=D '25455'; Profit=D '6165'},
    [pscustomobject]@{Year=2024; Segment='Resource Industries (recast)'; Sales=D '12471'; Profit=D '2538'},
    [pscustomobject]@{Year=2024; Segment='Power & Energy (recast)'; Sales=D '28854'; Profit=D '5736'},
    [pscustomobject]@{Year=2024; Segment='Financial Products'; Sales=D '4053'; Profit=D '932'},
    [pscustomobject]@{Year=2025; Segment='Construction Industries'; Sales=D '25060'; Profit=D '4675'},
    [pscustomobject]@{Year=2025; Segment='Resource Industries (recast)'; Sales=D '12474'; Profit=D '1988'},
    [pscustomobject]@{Year=2025; Segment='Power & Energy (recast)'; Sales=D '32201'; Profit=D '6418'},
    [pscustomobject]@{Year=2025; Segment='Financial Products'; Sales=D '4220'; Profit=D '966'}
)

"`nSegment sales, profit, and profit margin"
"Year | Segment | Sales/revenue | Segment profit | Margin"
foreach ($row in $segments) {
    "$($row.Year) | $($row.Segment) | $($row.Sales) | $($row.Profit) | $(Pct $row.Profit $row.Sales)"
}

# 2025 segment profit divided by average disclosed segment net assets (industrial) or total assets (Financial Products).
$segmentReturn = @(
    [pscustomobject]@{Segment='Construction Industries'; Profit=D '4675'; Assets2025=D '5442'; Assets2024=D '5546'},
    [pscustomobject]@{Segment='Resource Industries'; Profit=D '1988'; Assets2025=D '6087'; Assets2024=D '6082'},
    [pscustomobject]@{Segment='Power & Energy'; Profit=D '6418'; Assets2025=D '11387'; Assets2024=D '11772'},
    [pscustomobject]@{Segment='Financial Products'; Profit=D '966'; Assets2025=D '41476'; Assets2024=D '36925'}
)
"`n2025 segment capital productivity (not comparable across industrial and finance definitions)"
"Segment | Profit | Average disclosed segment assets | Profit/average assets"
foreach ($row in $segmentReturn) {
    $averageAssets = ($row.Assets2025 + $row.Assets2024) / (D '2')
    "$($row.Segment) | $($row.Profit) | $averageAssets | $(Pct $row.Profit $averageAssets)"
}

# Owner-cash-flow bridge diagnostic. Finance-receivable growth is an identified reinvestment item
# when Financial Products earnings and net borrowing are included in the consolidated bridge.
$financeReceivableReinvestment2025 = (D '15329') - (D '13515') - (D '71')
$financeReceivableReinvestment2026Ytd = (D '13123') - (D '12149') - (D '56')
$financeReceivableReinvestment2025Ytd = (D '10964') - (D '9890') - (D '26')
$financeReceivableReinvestmentTtm = Ttm $financeReceivableReinvestment2025 $financeReceivableReinvestment2026Ytd $financeReceivableReinvestment2025Ytd

# Net cash used for investments and acquisitions is another identified reinvestment item.
$acquisitionReinvestmentTtm = Ttm (D '47') (D '893') (D '26')

$netBorrowing2025 = (D '1976') - (D '51') + (D '9129') - (D '8030') + (D '1106')
$netBorrowing2026Ytd = (D '0') - (D '30') + (D '10490') - (D '7465') - (D '748')
$netBorrowing2025Ytd = (D '1976') - (D '43') + (D '6478') - (D '6162') + (D '106')
$netBorrowingTtm = Ttm $netBorrowing2025 $netBorrowing2026Ytd $netBorrowing2025Ytd

$ownerCashPreBorrowing = $netIncomeTtm + $daTtm - $capexTtm - $wcInvestmentTtm - $financeReceivableReinvestmentTtm - $acquisitionReinvestmentTtm
$ownerCashAfterBorrowing = $ownerCashPreBorrowing + $netBorrowingTtm
$dilutedShares = (D '457.594174') + (D '1.8')

"`nOwner-cash-flow bridge diagnostic"
"Net income + D&A - capex - working-capital investment - finance-receivable reinvestment - acquisition reinvestment + net borrowing"
"$netIncomeTtm + $daTtm - $capexTtm - $wcInvestmentTtm - $financeReceivableReinvestmentTtm - $acquisitionReinvestmentTtm + $netBorrowingTtm = $ownerCashAfterBorrowing"
"Owner cash before net borrowing = $ownerCashPreBorrowing"
"Derived diluted shares = $dilutedShares"
"Owner cash after borrowing per derived diluted share = $('{0:N2}' -f ($ownerCashAfterBorrowing / $dilutedShares))"

# TTM items requiring later normalization review. Restructuring uses the filed accounting
# totals. IEEPA recoveries and the annual pension/OPEB mark-to-market gain are gains.
$restructuringTtm = Ttm (D '448') (D '284') (D '129')
$ieepaRecoveriesTtm = D '520'
$pensionMarkToMarketGainTtm = D '294'
"`nTTM normalization flags"
"Restructuring costs: 448 + 284 - 129 = $restructuringTtm"
"IEEPA tariff recoveries in TTM = $ieepaRecoveriesTtm"
"Pension/OPEB mark-to-market gain in TTM = $pensionMarkToMarketGainTtm"

# Latest balance-sheet and excess-cash inputs.
$consolidatedCash = D '7929'
$mpeCash = D '7102'
$financialProductsCash = D '827'
$mpeLiquidSecuritiesAndDeposits = D '1572'
$restrictedCash = D '6'
$fabickCashAtClose = D '1240'
$fabickHoldback = D '165'
$minimumOperatingCash = D '5000' # Judgment; see research report rationale.
$proFormaMpeLiquid = $mpeCash + $mpeLiquidSecuritiesAndDeposits - $fabickCashAtClose - $fabickHoldback
$excessCash = $proFormaMpeLiquid - $minimumOperatingCash

"`nExcess-cash bridge"
"MP&E cash $mpeCash + liquid securities/deposits $mpeLiquidSecuritiesAndDeposits - Fabick cash paid $fabickCashAtClose - committed holdback $fabickHoldback = pro forma liquid $proFormaMpeLiquid"
"Pro forma liquid $proFormaMpeLiquid - minimum operating cash judgment $minimumOperatingCash = excess cash $excessCash"
"Financial Products cash excluded = $financialProductsCash; restricted cash excluded = $restrictedCash; consolidated cash cross-check = $consolidatedCash"

$mpeDebt = (D '36') + (D '10614')
$financialProductsDebt = (D '4855') + (D '8144') + (D '21552')
$totalDebt = $mpeDebt + $financialProductsDebt
"`nLatest debt"
"MP&E debt = $mpeDebt; Financial Products debt = $financialProductsDebt; consolidated debt = $totalDebt"
"Industrial net debt after excess-cash judgment = $($mpeDebt - $excessCash)"

$debtMaturities = @(
    [pscustomobject]@{Year='2026'; MPE=D '35'; FinancialProducts=D '7085'},
    [pscustomobject]@{Year='2027'; MPE=D '30'; FinancialProducts=D '8890'},
    [pscustomobject]@{Year='2028'; MPE=D '219'; FinancialProducts=D '7528'},
    [pscustomobject]@{Year='2029'; MPE=D '522'; FinancialProducts=D '2590'},
    [pscustomobject]@{Year='2030'; MPE=D '805'; FinancialProducts=D '456'},
    [pscustomobject]@{Year='Thereafter'; MPE=D '9102'; FinancialProducts=D '554'}
)
"`nDecember 31, 2025 long-term debt maturity schedule"
"Year | MP&E | Financial Products | Total"
foreach ($row in $debtMaturities) {
    "$($row.Year) | $($row.MPE) | $($row.FinancialProducts) | $($row.MPE + $row.FinancialProducts)"
}
"Maturity schedule check: MP&E=$(($debtMaturities.MPE | Measure-Object -Sum).Sum); Financial Products=$(($debtMaturities.FinancialProducts | Measure-Object -Sum).Sum)"

$capitalAllocation = @(
    [pscustomobject]@{Period='2021'; Dividends=D '2332'; Buybacks=D '2668'},
    [pscustomobject]@{Period='2022'; Dividends=D '2440'; Buybacks=D '4230'},
    [pscustomobject]@{Period='2023'; Dividends=D '2563'; Buybacks=D '4975'},
    [pscustomobject]@{Period='2024'; Dividends=D '2646'; Buybacks=D '7697'},
    [pscustomobject]@{Period='2025'; Dividends=D '2749'; Buybacks=D '5190'},
    [pscustomobject]@{Period='9M2026'; Dividends=D '2148'; Buybacks=D '7745'}
)
"`nCapital return"
"Period | Dividends | Buybacks | Total"
foreach ($row in $capitalAllocation) { "$($row.Period) | $($row.Dividends) | $($row.Buybacks) | $($row.Dividends + $row.Buybacks)" }
$shareDecline = ((D '535.9') - (D '457.594174')) / (D '535.9') * (D '100')
"Shares outstanding decline: 535.9 at 2021 year-end to 457.594174 at 2026-09-30 = $('{0:N2}%' -f $shareDecline)"

$proxyVotingShares = D '460.592670'
$insiderCommonShares = D '0.791305'
$insiderTotalIncludingNearTermAwards = D '1.508118'
"`nProxy ownership cross-check"
"Insider common ownership = $('{0:N2}%' -f (($insiderCommonShares / $proxyVotingShares) * (D '100')))"
"Insider total including awards exercisable within 60 days = $('{0:N2}%' -f (($insiderTotalIncludingNearTermAwards / $proxyVotingShares) * (D '100')))"
