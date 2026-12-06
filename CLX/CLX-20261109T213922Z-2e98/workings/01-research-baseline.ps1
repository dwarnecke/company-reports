# CLX research-stage baseline calculations
# Valuation date: 2026-11-09
# All financial statement amounts are USD millions unless stated otherwise.

$ErrorActionPreference = 'Stop'

# A small known test verifies decimal arithmetic before the model calculations.
$knownTest = [decimal]2 + [decimal]3
if ($knownTest -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

# Five latest filed fiscal years.
$years = '2022', '2023', '2024', '2025', '2026'
$revenue = [ordered]@{ '2022'=[decimal]7107; '2023'=[decimal]7389; '2024'=[decimal]7093; '2025'=[decimal]7104; '2026'=[decimal]6720 }
$netIncomeCommon = [ordered]@{ '2022'=[decimal]462; '2023'=[decimal]149; '2024'=[decimal]280; '2025'=[decimal]810; '2026'=[decimal]587 }
$grossMarginPct = [ordered]@{ '2022'=[decimal]35.8; '2023'=[decimal]39.4; '2024'=[decimal]43.0; '2025'=[decimal]45.2; '2026'=[decimal]42.3 }
$depreciationAmortization = [ordered]@{ '2022'=[decimal]224; '2023'=[decimal]236; '2024'=[decimal]235; '2025'=[decimal]219; '2026'=[decimal]247 }
$capitalExpenditures = [ordered]@{ '2022'=[decimal]251; '2023'=[decimal]228; '2024'=[decimal]212; '2025'=[decimal]220; '2026'=[decimal]207 }
$stockCompensation = [ordered]@{ '2022'=[decimal]52; '2023'=[decimal]73; '2024'=[decimal]74; '2025'=[decimal]81; '2026'=[decimal]48 }

# Core operating working-capital investment is the negative of the cash-flow-
# statement source from receivables + inventories + prepaid/other current assets
# + accounts payable/accrued liabilities. Taxes and lease liabilities are excluded.
$workingCapitalInvestment = [ordered]@{ '2022'=[decimal]133; '2023'=[decimal]-201; '2024'=[decimal]94; '2025'=[decimal]215; '2026'=[decimal]-120 }

# Trailing twelve months = FY2026 + Q1 FY2027 - Q1 FY2026.
$ttm = [ordered]@{
    Revenue = @([decimal]6720, [decimal]1905, [decimal]1429)
    NetIncomeCommon = @([decimal]587, [decimal]170, [decimal]80)
    DepreciationAmortization = @([decimal]247, [decimal]74, [decimal]56)
    CapitalExpenditures = @([decimal]207, [decimal]38, [decimal]36)
    WorkingCapitalInvestment = @([decimal]-120, [decimal]74, [decimal]18)
    StockCompensation = @([decimal]48, [decimal]9, [decimal]10)
}

# Acquisition-period owner-cash diagnostic. The Glad payment and GOJO cash
# acquisition are other identified reinvestment, not working capital. Net
# borrowing is new commercial paper/notes/debt less repayments.
$gojoCashAcquisition = [decimal]2104
$gladIpPayment = [decimal]476
$netBorrowingFY26 = [decimal]2565
$netBorrowingQ1FY27 = [decimal]89
$netBorrowingQ1FY26 = [decimal]214

# Point diluted share estimate: latest cover-page common shares outstanding plus
# the latest quarter's average dilutive effect; anti-dilutive awards are excluded.
$coverShares = [decimal]121.147396
$dilutiveEffect = [decimal]0.408
$pointDilutedShares = $coverShares + $dilutiveEffect

# Operating cash judgment and balance-sheet inputs at 2026-09-30.
$unrestrictedCash = [decimal]184
$minimumOperatingCash = [decimal]150
$restrictedCash = [decimal]3
$excessCash = $unrestrictedCash - $minimumOperatingCash
$commercialPaper = [decimal]1175
$currentLongTermDebt = [decimal]1
$longTermDebt = [decimal]3982
$totalDebt = $commercialPaper + $currentLongTermDebt + $longTermDebt

# Capital allocation, FY2022-FY2026.
$dividends = [decimal[]](571,583,595,602,602)
$repurchases = [decimal[]](25,0,0,332,256)
$capexFiveYear = [decimal[]](251,228,212,220,207)
$netIncomeFiveYear = [decimal[]](462,149,280,810,587)
$netBorrowingFiveYear = [decimal[]](-83,-188,-45,0,2565)

# Segment net sales and adjusted EBIT for FY2026.
$segmentSales = [ordered]@{ HealthAndWellness=[decimal]2697; Household=[decimal]1787; Lifestyle=[decimal]1123; International=[decimal]1113 }
$segmentAdjustedEbit = [ordered]@{ HealthAndWellness=[decimal]678; Household=[decimal]192; Lifestyle=[decimal]208; International=[decimal]113 }

# Five-year segment history. Segment adjusted EBIT is company-defined and omits
# interest, tax, corporate/other, and designated unusual items.
$segmentHistory = [ordered]@{
    '2022' = [ordered]@{
        HealthAndWellness=@([decimal]2427,[decimal]381)
        Household=@([decimal]1984,[decimal]234)
        Lifestyle=@([decimal]1253,[decimal]280)
        International=@([decimal]1180,[decimal]97)
    }
    '2023' = [ordered]@{
        HealthAndWellness=@([decimal]2532,[decimal]594)
        Household=@([decimal]2098,[decimal]308)
        Lifestyle=@([decimal]1338,[decimal]284)
        International=@([decimal]1181,[decimal]89)
    }
    '2024' = [ordered]@{
        HealthAndWellness=@([decimal]2485,[decimal]719)
        Household=@([decimal]1950,[decimal]260)
        Lifestyle=@([decimal]1275,[decimal]253)
        International=@([decimal]1162,[decimal]122)
    }
    '2025' = [ordered]@{
        HealthAndWellness=@([decimal]2697,[decimal]840)
        Household=@([decimal]2001,[decimal]325)
        Lifestyle=@([decimal]1303,[decimal]290)
        International=@([decimal]1065,[decimal]110)
    }
    '2026' = [ordered]@{
        HealthAndWellness=@([decimal]2697,[decimal]678)
        Household=@([decimal]1787,[decimal]192)
        Lifestyle=@([decimal]1123,[decimal]208)
        International=@([decimal]1113,[decimal]113)
    }
}

$q1Fy2027Segments = [ordered]@{
    HealthAndWellness=@([decimal]918,[decimal]209)
    Household=@([decimal]423,[decimal]30)
    Lifestyle=@([decimal]283,[decimal]60)
    International=@([decimal]281,[decimal]31)
}

function Get-Ttm([decimal[]]$values) {
    return $values[0] + $values[1] - $values[2]
}

function Get-Sum([decimal[]]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += $value }
    return $total
}

Write-Output ('Known decimal test: 2 + 3 = {0}' -f $knownTest)
Write-Output ''
Write-Output 'TTM reconciliation (FY2026 + Q1 FY2027 - Q1 FY2026):'
foreach ($line in $ttm.Keys) {
    $v = $ttm[$line]
    $result = Get-Ttm $v
    Write-Output ('{0}: {1} + {2} - {3} = {4}' -f $line,$v[0],$v[1],$v[2],$result)
}

Write-Output ''
Write-Output 'Five-year ratios to net sales:'
foreach ($year in $years) {
    $sales = $revenue[$year]
    $netMargin = [decimal]100 * $netIncomeCommon[$year] / $sales
    $daRatio = [decimal]100 * $depreciationAmortization[$year] / $sales
    $capexRatio = [decimal]100 * $capitalExpenditures[$year] / $sales
    $wcRatio = [decimal]100 * $workingCapitalInvestment[$year] / $sales
    $sbcRatio = [decimal]100 * $stockCompensation[$year] / $sales
    Write-Output ('FY{0}: net margin {1:N2}%; gross margin {2:N1}%; D&A {3:N2}%; capex {4:N2}%; WC investment {5:N2}%; SBC {6:N2}%' -f $year,$netMargin,$grossMarginPct[$year],$daRatio,$capexRatio,$wcRatio,$sbcRatio)
}

$ttmRevenue = Get-Ttm $ttm.Revenue
$ttmNetIncome = Get-Ttm $ttm.NetIncomeCommon
$ttmDA = Get-Ttm $ttm.DepreciationAmortization
$ttmCapex = Get-Ttm $ttm.CapitalExpenditures
$ttmWCInvestment = Get-Ttm $ttm.WorkingCapitalInvestment
$ttmNetBorrowing = $netBorrowingFY26 + $netBorrowingQ1FY27 - $netBorrowingQ1FY26
$preAcquisitionOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment
$reportedPeriodOwnerCash = $preAcquisitionOwnerCash - $gojoCashAcquisition - $gladIpPayment + $ttmNetBorrowing

$q1Revenue = [decimal]1905
$q1GrossProfit = [decimal]770
$q1NetIncomeCommon = [decimal]170
$q1DA = [decimal]74
$q1Capex = [decimal]38
$q1WCInvestment = [decimal]74
$q1Sbc = [decimal]9
$ttmGrossProfit = [decimal]2844 + [decimal]770 - [decimal]596
Write-Output ''
Write-Output ('Q1 FY2027 ratios: net margin {0:N2}%; gross margin {1:N2}%; D&A {2:N2}%; capex {3:N2}%; WC investment {4:N2}%; SBC {5:N2}%' -f ([decimal]100*$q1NetIncomeCommon/$q1Revenue),([decimal]100*$q1GrossProfit/$q1Revenue),([decimal]100*$q1DA/$q1Revenue),([decimal]100*$q1Capex/$q1Revenue),([decimal]100*$q1WCInvestment/$q1Revenue),([decimal]100*$q1Sbc/$q1Revenue))
Write-Output ('TTM ratios: net margin {0:N2}%; gross margin {1:N2}%; D&A {2:N2}%; capex {3:N2}%; WC investment {4:N2}%; SBC {5:N2}%' -f ([decimal]100*$ttmNetIncome/$ttmRevenue),([decimal]100*$ttmGrossProfit/$ttmRevenue),([decimal]100*$ttmDA/$ttmRevenue),([decimal]100*$ttmCapex/$ttmRevenue),([decimal]100*$ttmWCInvestment/$ttmRevenue),([decimal]100*(Get-Ttm $ttm.StockCompensation)/$ttmRevenue))

Write-Output ''
Write-Output ('Owner-cash diagnostic before acquisition/IP reinvestment and financing: {0} + {1} - {2} - ({3}) = {4}' -f $ttmNetIncome,$ttmDA,$ttmCapex,$ttmWCInvestment,$preAcquisitionOwnerCash)
Write-Output ('TTM net borrowing: {0} + {1} - {2} = {3}' -f $netBorrowingFY26,$netBorrowingQ1FY27,$netBorrowingQ1FY26,$ttmNetBorrowing)
Write-Output ('Reported-period owner cash after GOJO {0}, Glad {1}, and net borrowing {2}: {3}' -f $gojoCashAcquisition,$gladIpPayment,$ttmNetBorrowing,$reportedPeriodOwnerCash)

Write-Output ''
Write-Output 'FY2026 segment adjusted EBIT per $100 of segment sales:'
foreach ($segment in $segmentSales.Keys) {
    $margin = [decimal]100 * $segmentAdjustedEbit[$segment] / $segmentSales[$segment]
    Write-Output ('{0}: sales {1}; adjusted EBIT {2}; margin {3:N2}%' -f $segment,$segmentSales[$segment],$segmentAdjustedEbit[$segment],$margin)
}

Write-Output ''
Write-Output 'Five-year segment net sales / adjusted EBIT / adjusted EBIT margin:'
foreach ($year in $segmentHistory.Keys) {
    foreach ($segment in $segmentHistory[$year].Keys) {
        $values = $segmentHistory[$year][$segment]
        $margin = [decimal]100 * $values[1] / $values[0]
        Write-Output ('FY{0} {1}: {2} / {3} / {4:N2}%' -f $year,$segment,$values[0],$values[1],$margin)
    }
}

Write-Output ''
Write-Output 'Q1 FY2027 segment net sales / adjusted EBIT / adjusted EBIT margin:'
foreach ($segment in $q1Fy2027Segments.Keys) {
    $values = $q1Fy2027Segments[$segment]
    $margin = [decimal]100 * $values[1] / $values[0]
    Write-Output ('{0}: {1} / {2} / {3:N2}%' -f $segment,$values[0],$values[1],$margin)
}

Write-Output ''
Write-Output ('Point diluted shares: {0:N6} + {1:N3} = {2:N6} million' -f $coverShares,$dilutiveEffect,$pointDilutedShares)
Write-Output ('Excess cash judgment: unrestricted cash {0} - minimum operating cash {1} = {2}; restricted cash {3} excluded' -f $unrestrictedCash,$minimumOperatingCash,$excessCash,$restrictedCash)
Write-Output ('Debt carrying value: commercial paper {0} + current long-term {1} + long-term {2} = {3}' -f $commercialPaper,$currentLongTermDebt,$longTermDebt,$totalDebt)

$fiveYearDividends = Get-Sum $dividends
$fiveYearRepurchases = Get-Sum $repurchases
$fiveYearCapex = Get-Sum $capexFiveYear
$fiveYearNetIncome = Get-Sum $netIncomeFiveYear
$fiveYearNetBorrowing = Get-Sum $netBorrowingFiveYear
Write-Output ''
Write-Output ('FY2022-FY2026 totals: capex {0}; dividends {1}; repurchases {2}; net income common {3}; net borrowing {4}' -f $fiveYearCapex,$fiveYearDividends,$fiveYearRepurchases,$fiveYearNetIncome,$fiveYearNetBorrowing)
Write-Output ('Dividends less net income common: {0} - {1} = {2}' -f $fiveYearDividends,$fiveYearNetIncome,($fiveYearDividends-$fiveYearNetIncome))

# Non-GAAP ROIC diagnostic from company-provided FY2026 adjusted after-tax profit
# attributable to common and average capital employed.
$adjustedAfterTaxProfit = [decimal]775
$averageCapitalEmployed = [decimal]4202
$adjustedRoic = [decimal]100 * $adjustedAfterTaxProfit / $averageCapitalEmployed
Write-Output ('FY2026 company-defined adjusted ROIC diagnostic: {0} / {1} = {2:N2}%' -f $adjustedAfterTaxProfit,$averageCapitalEmployed,$adjustedRoic)
