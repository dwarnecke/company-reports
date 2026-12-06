# FIS research-stage baseline calculations
# All monetary inputs are USD millions except shares and ratios.
# Sources: FIS 2025 Form 10-K; FIS Q3 2026 Form 10-Q; FIS 2023 Form 10-K.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$Numerator, [decimal]$Denominator) { return ($Numerator / $Denominator) * (D '100') }

# Known-value decimal test required by the analytical policy.
$decimalTest = (D '1.25') + (D '2.75')
if ($decimalTest -ne (D '4.00')) { throw 'Decimal arithmetic self-test failed.' }

# TTM = FY2025 + 9M2026 - 9M2025.
$fy2025 = [ordered]@{
    Revenue = D '10677'; NetIncomeAttributable = D '382'; DepreciationAmortization = D '1883'
    CapexIncludingFinanced = D '1174'; WorkingCapitalInvestment = D '510'; StockCompensation = D '181'
    OperatingIncome = D '1741'; Borrowings = D '55428'; Repayments = D '54348'
}
$ytd2026 = [ordered]@{
    Revenue = D '10126'; NetIncomeAttributable = D '2954'; DepreciationAmortization = D '1969'
    CapexIncludingFinanced = D '1086'; StockCompensation = D '146'; OperatingIncome = D '1590'
    Borrowings = D '86990'; Repayments = D '79313'
    WC_Receivables = D '-76'; WC_RelatedParty = D '39'; WC_Settlement = D '3'; WC_PrepaidsOther = D '-169'
    WC_DeferredContractCosts = D '-292'; WC_DeferredRevenue = D '-88'; WC_PayablesOther = D '-238'
}
$ytd2025 = [ordered]@{
    Revenue = D '7865'; NetIncomeAttributable = D '-128'; DepreciationAmortization = D '1415'
    CapexIncludingFinanced = D '806'; StockCompensation = D '136'; OperatingIncome = D '1212'
    Borrowings = D '38159'; Repayments = D '37155'
    WC_Receivables = D '59'; WC_RelatedParty = D '50'; WC_Settlement = D '4'; WC_PrepaidsOther = D '-1'
    WC_DeferredContractCosts = D '-304'; WC_DeferredRevenue = D '-37'; WC_PayablesOther = D '-101'
}

$wcCashFlow2026 = $ytd2026.WC_Receivables + $ytd2026.WC_RelatedParty + $ytd2026.WC_Settlement + $ytd2026.WC_PrepaidsOther + $ytd2026.WC_DeferredContractCosts + $ytd2026.WC_DeferredRevenue + $ytd2026.WC_PayablesOther
$wcCashFlow2025 = $ytd2025.WC_Receivables + $ytd2025.WC_RelatedParty + $ytd2025.WC_Settlement + $ytd2025.WC_PrepaidsOther + $ytd2025.WC_DeferredContractCosts + $ytd2025.WC_DeferredRevenue + $ytd2025.WC_PayablesOther
$ytd2026.WorkingCapitalInvestment = -$wcCashFlow2026
$ytd2025.WorkingCapitalInvestment = -$wcCashFlow2025

$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncomeAttributable','DepreciationAmortization','CapexIncludingFinanced','WorkingCapitalInvestment','StockCompensation','OperatingIncome')) {
    $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
}
$netBorrowingFY = $fy2025.Borrowings - $fy2025.Repayments
$netBorrowingYTD2026 = $ytd2026.Borrowings - $ytd2026.Repayments
$netBorrowingYTD2025 = $ytd2025.Borrowings - $ytd2025.Repayments
$ttm.NetBorrowing = $netBorrowingFY + $netBorrowingYTD2026 - $netBorrowingYTD2025
$ttm.PreAcquisitionOwnerCashBridge = $ttm.NetIncomeAttributable + $ttm.DepreciationAmortization - $ttm.CapexIncludingFinanced - $ttm.WorkingCapitalInvestment + $ttm.NetBorrowing
$cashAcquisitionsFY2025 = D '573'
$cashAcquisitionsYTD2026 = D '7859'
$cashAcquisitionsYTD2025 = D '574'
$ttm.CashAcquisitionReinvestment = $cashAcquisitionsFY2025 + $cashAcquisitionsYTD2026 - $cashAcquisitionsYTD2025
$ttm.OwnerCashAfterCashAcquisitions = $ttm.PreAcquisitionOwnerCashBridge - $ttm.CashAcquisitionReinvestment
$issuerWorldpayConsideration = D '5762'
$issuerShareConsideration = D '16'
$ttm.OwnerCashAfterKnownIssuerNoncashConsideration = $ttm.OwnerCashAfterCashAcquisitions - $issuerWorldpayConsideration - $issuerShareConsideration

# Five-year continuing-operations history. 2021-22 working-capital data are
# consolidated including discontinued Worldpay, so their WC denominator is also
# consolidated revenue; all other ratios use continuing-operations revenue.
$history = @(
    [ordered]@{Year=2021; Revenue=D '9339'; TotalRevenueForWC=D '13877'; OperatingIncome=D '1040'; NetIncome=D '320'; DA=D '1871'; Capex=D '953'; WCInvestment=D '464'; SBC=D '283'; WCScope='consolidated incl. Worldpay'},
    [ordered]@{Year=2022; Revenue=D '9719'; TotalRevenueForWC=D '14528'; OperatingIncome=D '1218'; NetIncome=D '608'; DA=D '1879'; Capex=D '1059'; WCInvestment=D '557'; SBC=D '189'; WCScope='consolidated incl. Worldpay'},
    [ordered]@{Year=2023; Revenue=D '9831'; TotalRevenueForWC=D '9831'; OperatingIncome=D '1447'; NetIncome=D '502'; DA=D '1744'; Capex=D '833'; WCInvestment=D '115'; SBC=D '120'; WCScope='continuing operations'},
    [ordered]@{Year=2024; Revenue=D '10127'; TotalRevenueForWC=D '10127'; OperatingIncome=D '1709'; NetIncome=D '787'; DA=D '1737'; Capex=D '1004'; WCInvestment=D '787'; SBC=D '186'; WCScope='continuing operations'},
    [ordered]@{Year=2025; Revenue=D '10677'; TotalRevenueForWC=D '10677'; OperatingIncome=D '1741'; NetIncome=D '382'; DA=D '1883'; Capex=D '1174'; WCInvestment=D '510'; SBC=D '181'; WCScope='continuing operations'}
)

Write-Output ('Decimal self-test: 1.25 + 2.75 = {0:N2}' -f $decimalTest)
Write-Output "`nTTM bridge (USD millions)"
Write-Output ('Line                           FY2025   9M2026   9M2025       TTM')
foreach ($line in @('Revenue','NetIncomeAttributable','DepreciationAmortization','CapexIncludingFinanced','WorkingCapitalInvestment','StockCompensation','OperatingIncome')) {
    Write-Output ('{0,-30} {1,8:N0} {2,8:N0} {3,8:N0} {4,9:N0}' -f $line,$fy2025[$line],$ytd2026[$line],$ytd2025[$line],$ttm[$line])
}
Write-Output ('{0,-30} {1,8:N0} {2,8:N0} {3,8:N0} {4,9:N0}' -f 'NetBorrowing',$netBorrowingFY,$netBorrowingYTD2026,$netBorrowingYTD2025,$ttm.NetBorrowing)
Write-Output ('Pre-acquisition owner-cash bridge = NI {0:N0} + D&A {1:N0} - capex {2:N0} - WC investment {3:N0} + net borrowing {4:N0} = {5:N0}' -f $ttm.NetIncomeAttributable,$ttm.DepreciationAmortization,$ttm.CapexIncludingFinanced,$ttm.WorkingCapitalInvestment,$ttm.NetBorrowing,$ttm.PreAcquisitionOwnerCashBridge)
Write-Output ('Cash acquisition reinvestment = FY2025 {0:N0} + 9M2026 {1:N0} - 9M2025 {2:N0} = {3:N0}; owner cash after cash acquisitions = {4:N0}' -f $cashAcquisitionsFY2025,$cashAcquisitionsYTD2026,$cashAcquisitionsYTD2025,$ttm.CashAcquisitionReinvestment,$ttm.OwnerCashAfterCashAcquisitions)
Write-Output ('Known Issuer noncash consideration = Worldpay interest {0:N0} + shares {1:N0} = {2:N0}; owner cash after known economic reinvestment = {3:N0}' -f $issuerWorldpayConsideration,$issuerShareConsideration,($issuerWorldpayConsideration+$issuerShareConsideration),$ttm.OwnerCashAfterKnownIssuerNoncashConsideration)
Write-Output ('Note: this final amount is an upper bound because noncash consideration in two additional 2026 acquisitions is not separately disclosed; the TTM net-income input also contains the Worldpay sale gain and is not normalized.')
Write-Output ('TTM operating margin = {0:N2}%; TTM net margin = {1:N2}%; capex/revenue = {2:N2}%; D&A/revenue = {3:N2}%; WC investment/revenue = {4:N2}%; SBC/revenue = {5:N2}%' -f (Pct $ttm.OperatingIncome $ttm.Revenue),(Pct $ttm.NetIncomeAttributable $ttm.Revenue),(Pct $ttm.CapexIncludingFinanced $ttm.Revenue),(Pct $ttm.DepreciationAmortization $ttm.Revenue),(Pct $ttm.WorkingCapitalInvestment $ttm.Revenue),(Pct $ttm.StockCompensation $ttm.Revenue))

Write-Output "`nFive-year history (USD millions; ratios are percentages)"
Write-Output ('Year Revenue OpMargin NetMargin Capex/Rev D&A/Rev WCInv/Rev SBC/Rev WC scope')
foreach ($row in $history) {
    Write-Output ('{0} {1,7:N0} {2,8:N2} {3,9:N2} {4,9:N2} {5,7:N2} {6,9:N2} {7,7:N2} {8}' -f $row.Year,$row.Revenue,(Pct $row.OperatingIncome $row.Revenue),(Pct $row.NetIncome $row.Revenue),(Pct $row.Capex $row.Revenue),(Pct $row.DA $row.Revenue),(Pct $row.WCInvestment $row.TotalRevenueForWC),(Pct $row.SBC $row.Revenue),$row.WCScope)
}

# Additional reproducible derived figures used in the research report.
$issuerPurchasePrice = D '13473'; $issuer2025Revenue = D '2509'; $issuer2025Ebitda = D '1100'
$minimumOperatingCash = D '600'; $latestCash = D '740'
$dilutedShares = (D '515.470244') + (D '1')
$jackHenryRevenue = D '2544.339'; $jackHenryOperatingIncome = D '635.033'
$broadridgeRevenue = D '7476.8'; $broadridgeOperatingIncome = D '1300.6'
Write-Output "`nAdditional derived figures"
Write-Output ('Issuer purchase price / 2025 revenue = {0:N2}x; / 2025 adjusted EBITDA = {1:N2}x' -f ($issuerPurchasePrice/$issuer2025Revenue),($issuerPurchasePrice/$issuer2025Ebitda))
Write-Output ('Issuer 2025 adjusted EBITDA / purchase price = {0:N2}% (pre-capex, pre-tax acquisition yield; not ROIC)' -f (Pct $issuer2025Ebitda $issuerPurchasePrice))
Write-Output ('Excess cash judgment = latest cash {0:N0} - minimum operating cash {1:N0} = {2:N0}' -f $latestCash,$minimumOperatingCash,($latestCash-$minimumOperatingCash))
Write-Output ('Valuation-date diluted-share proxy = Nov. 2 cover shares 515.470244m + Q3 diluted equivalents 1m = {0:N3}m' -f $dilutedShares)
Write-Output ('Competitor scale proxies: Jack Henry FY2026 operating margin {0:N2}%; Broadridge FY2026 operating margin {1:N2}%' -f (Pct $jackHenryOperatingIncome $jackHenryRevenue),(Pct $broadridgeOperatingIncome $broadridgeRevenue))
