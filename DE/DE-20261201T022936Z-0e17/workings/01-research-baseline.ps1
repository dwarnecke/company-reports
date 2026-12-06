$ErrorActionPreference = 'Stop'

# USD millions unless a value represents shares, a percentage, or a price per share.
# Sources are mapped to the corresponding rows in the research report.
$fiscal = [ordered]@{
    '2026' = @{ Revenue=47704; Sales=41292; SegmentProfit=6151; Pretax=6397; Interest=2849; NetIncome=4860; Depreciation=2361; Capex=1144; SalesReceivables=-389; Inventory=-362; Payables=85; SBC=163; Acquisitions=455; LeasePurchases=2684; LeaseProceeds=1977; FinanceOriginations=25989; FinanceCollections=26216; RnD=2360; CFO=5978; Buybacks=796; Dividends=1753; DilutedShares=270.8 }
    '2025' = @{ Revenue=45684; Sales=38917; SegmentProfit=6020; Pretax=6257; Interest=3170; NetIncome=5027; Depreciation=2229; Capex=1360; SalesReceivables=1084; Inventory=-275; Payables=-251; SBC=151; Acquisitions=101; LeasePurchases=2868; LeaseProceeds=1917; FinanceOriginations=26340; FinanceCollections=26480; RnD=2311; CFO=7459; Buybacks=1138; Dividends=1720; DilutedShares=271.7 }
    '2024' = @{ Revenue=51716; Sales=44759; SegmentProfit=9039; Pretax=9206; Interest=3348; NetIncome=7100; Depreciation=2118; Capex=1640; SalesReceivables=421; Inventory=788; Payables=-1040; SBC=208; Acquisitions=0; LeasePurchases=3162; LeaseProceeds=1929; FinanceOriginations=28816; FinanceCollections=25162; RnD=2290; CFO=9231; Buybacks=4007; Dividends=1605; DilutedShares=277.1 }
    '2023' = @{ Revenue=61251; Sales=55565; SegmentProfit=12958; Pretax=13019; Interest=2453; NetIncome=10166; Depreciation=2004; Capex=1498; SalesReceivables=-4253; Inventory=279; Payables=830; SBC=130; Acquisitions=82; LeasePurchases=2970; LeaseProceeds=1981; FinanceOriginations=28772; FinanceCollections=23051; RnD=2177; CFO=8589; Buybacks=7216; Dividends=1427; DilutedShares=293.6 }
    '2022' = @{ Revenue=52577; Sales=47917; SegmentProfit=9508; Pretax=9127; Interest=1062; NetIncome=7131; Depreciation=1895; Capex=1134; SalesReceivables=-2483; Inventory=-2091; Payables=1133; SBC=85; Acquisitions=498; LeasePurchases=2654; LeaseProceeds=2093; FinanceOriginations=26300; FinanceCollections=20907; RnD=1912; CFO=4699; Buybacks=3597; Dividends=1313; DilutedShares=306.3 }
    '2021' = @{ Revenue=44024; Sales=39737; SegmentProfit=8012; Pretax=7602; Interest=993; NetIncome=5963; Depreciation=2050; Capex=848; SalesReceivables=969; Inventory=-2497; Payables=1884; SBC=82; Acquisitions=244; LeasePurchases=1732; LeaseProceeds=2094; FinanceOriginations=23653; FinanceCollections=18959; RnD=1587; CFO=7726; Buybacks=2538; Dividends=1040; DilutedShares=314.0 }
    '2020' = @{ Revenue=35540; Sales=31272; SegmentProfit=4305; Pretax=3883; Interest=1247; NetIncome=2751; Depreciation=2118; Capex=820; SalesReceivables=2009; Inventory=397; Payables=-7; SBC=81; Acquisitions=66; LeasePurchases=1836; LeaseProceeds=1783; FinanceOriginations=19965; FinanceCollections=17381; RnD=1644; CFO=7483; Buybacks=750; Dividends=956; DilutedShares=316.6 }
}
$segments = [ordered]@{
    PPA = @{ Sales26=15682; Sales25=17311; Profit26=1778; Profit25=2671 }
    SAT = @{ Sales26=11739; Sales25=10224; Profit26=1771; Profit25=1207 }
    CF = @{ Sales26=13871; Sales25=11382; Profit26=1473; Profit25=1028 }
    FS = @{ Sales26=5502; Sales25=5821; Profit26=1129; Profit25=1114 }
}
$softwareNet = @{ '2025'=470; '2024'=504; '2023'=450; '2022'=372; '2021'=282 }
$softwareAmortization = [ordered]@{ '2025'=227; '2024'=180; '2023'=144; '2022'=117 }
$equipment = @{
    Current = @{ Debt=@(475,1,8840); Cash=5180; Securities=153; Pretax=5290; Interest=388; CFO=4944; FSDividends=874; Capex=1141; DandA=1365; WorkingCapital=@(-375,-223,216,-273) }
    Prior = @{ Debt=@(414,1,8756); Cash=6340; Securities=217; Pretax=5145; Interest=372; CFO=5100; FSDividends=1368; Capex=1358; DandA=1280; WorkingCapital=@(-91,-138,-617,1161) }
}
$finance = @{
    Current = @{ Debt=@(14627,5502,31772); Cash=2031; Securities=1171; Equity=7077; Pretax=1107; Interest=2650; FinanceIncome=5491; Earnings=885; CreditProvision=259; Book=@(43451,5667,7441) }
    Prior = @{ Debt=@(13382,6595,34788); Cash=1936; Securities=1194; Equity=7069; Pretax=1112; Interest=2923; FinanceIncome=5768; Earnings=890; CreditProvision=278; Book=@(44487,6830,7600) }
}
$consolidatedShortBorrowings = 15102
$consolidatedShortSecuritization = 5503
$unusedCreditAugust = 5201
$earningsRecovery = 383
$tax26 = 1584
$fy25SpecialAfterTax = @(75,49,-32)
$fy25IdentifiedTaxBenefits = @(110,53)
$fy24SpecialAfterTax = @(-45,28,124,59)
$fy26q4Diluted = [decimal]270.6
$fy26q4Basic = [decimal]269.6
$fy26q3ActualBasic = [decimal]269.625412
$fy24q4Shares = @(877,515,651)
$fy24q4Prices = @([decimal]362.97,[decimal]390.00,[decimal]412.74)
$fy26q1Shares = @(352,262)
$fy26q1Prices = @([decimal]471.87,[decimal]505.99)
$fy26q2Shares = @(155,171)
$fy26q2Prices = @([decimal]598.45,[decimal]590.15)
$fy26q3Shares = @(176,157)
$fy26q3Prices = @([decimal]593.97,[decimal]598.96)
$usFarmMachinerySpend = @{ Prior=21000; Current=18700 }

function Sum-Decimal($values) {
    $total = [decimal]0
    foreach ($item in $values) { $total += [decimal]$item }
    return $total
}

function Get-WeightedPrice($shares, $prices) {
    $cost = [decimal]0
    for ($index = 0; $index -lt $shares.Count; $index++) {
        $cost += [decimal]$shares[$index] * $prices[$index]
    }
    return $cost / (Sum-Decimal $shares)
}

$known = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($known, 4) -ne [decimal]82.6446) { throw 'Decimal check failed' }

$baseline = foreach ($year in $fiscal.Keys) {
    $row = $fiscal[$year]
    [pscustomobject]@{
        Year=$year; EBITProxy=([decimal]$row.Pretax + $row.Interest)
        Coverage=[decimal]::Round(([decimal]$row.Pretax + $row.Interest) / $row.Interest, 3)
        WorkingCapitalInvestment= - (Sum-Decimal @($row.SalesReceivables,$row.Inventory,$row.Payables))
        NetLeaseInvestment=([decimal]$row.LeasePurchases - $row.LeaseProceeds)
        NetFinanceInvestment=([decimal]$row.FinanceOriginations - $row.FinanceCollections)
    }
}
$baseline | Format-Table -AutoSize

foreach ($name in $segments.Keys) {
    $row = $segments[$name]
    '{0}: sales growth {1:P2}; FY26 margin {2:P2}; FY25 margin {3:P2}' -f $name, ([decimal]$row.Sales26 / $row.Sales25 - 1), ([decimal]$row.Profit26 / $row.Sales26), ([decimal]$row.Profit25 / $row.Sales25)
}
'Equipment margins FY26 and FY25: {0:P2}, {1:P2}' -f (([decimal]$fiscal['2026'].SegmentProfit - $segments.FS.Profit26) / $fiscal['2026'].Sales), (([decimal]$fiscal['2025'].SegmentProfit - $segments.FS.Profit25) / $fiscal['2025'].Sales)
'FY26 equipment sales growth: {0:P2}; consolidated sales/revenue growth: {1:P2}' -f ([decimal]$fiscal['2026'].Sales / $fiscal['2025'].Sales - 1), ([decimal]$fiscal['2026'].Revenue / $fiscal['2025'].Revenue - 1)

foreach ($year in $softwareAmortization.Keys) {
    $priorYear = ([int]$year - 1).ToString()
    'FY{0} implied software additions before other adjustments: {1}' -f $year, ($softwareNet[$year] - $softwareNet[$priorYear] + [decimal]$softwareAmortization[$year])
}

foreach ($period in @('Current','Prior')) {
    $eq = $equipment[$period]
    $fs = $finance[$period]
    'Equipment {0}: debt {1}; net debt after cash and securities {2}; coverage {3:F2}; working capital investment {4}; CFO less FS dividends and PP&E purchases {5}' -f $period, (Sum-Decimal $eq.Debt), ((Sum-Decimal $eq.Debt) - $eq.Cash - $eq.Securities), (([decimal]$eq.Pretax + $eq.Interest) / $eq.Interest), (-(Sum-Decimal $eq.WorkingCapital)), ([decimal]$eq.CFO - $eq.FSDividends - $eq.Capex)
    'Equipment {0}: D&A {1}; operating cash flow {2}; PP&E purchases {3}' -f $period, $eq.DandA, $eq.CFO, $eq.Capex
    'Financial Services {0}: debt {1}; cash and securities {2}; book {3}; coverage {4:F2}' -f $period, (Sum-Decimal $fs.Debt), ([decimal]$fs.Cash + $fs.Securities), (Sum-Decimal $fs.Book), (([decimal]$fs.Pretax + $fs.Interest) / $fs.Interest)
}

$currentGrossDebt = (Sum-Decimal $equipment.Current.Debt) + (Sum-Decimal $finance.Current.Debt)
$currentCash = [decimal]$equipment.Current.Cash + $finance.Current.Cash
$currentSecurities = [decimal]$equipment.Current.Securities + $finance.Current.Securities
$currentShortDebt = [decimal]$consolidatedShortBorrowings + $consolidatedShortSecuritization
'FY26 consolidated gross debt {0}, net debt less cash and securities {1}, short debt {2}, cash plus securities plus August unused lines {3}' -f $currentGrossDebt, ($currentGrossDebt - $currentCash - $currentSecurities), $currentShortDebt, ($currentCash + $currentSecurities + $unusedCreditAugust)
$meanBook = ((Sum-Decimal $finance.Current.Book) + (Sum-Decimal $finance.Prior.Book)) / 2
$meanDebt = ((Sum-Decimal $finance.Current.Debt) + (Sum-Decimal $finance.Prior.Debt)) / 2
$meanEquity = ([decimal]$finance.Current.Equity + $finance.Prior.Equity) / 2
'FS FY26 average year-end loan and lease book {0}; average debt {1}; financing income/book {2:P2}; interest/debt {3:P2}; net financing income/book {4:P2}; credit provision/book {5:P2}; ROE {6:P2}' -f $meanBook, $meanDebt, ([decimal]$finance.Current.FinanceIncome / $meanBook), ([decimal]$finance.Current.Interest / $meanDebt), (([decimal]$finance.Current.FinanceIncome - $finance.Current.Interest) / $meanBook), ([decimal]$finance.Current.CreditProvision / $meanBook), ([decimal]$finance.Current.Earnings / $meanEquity)

'FY26 effective tax {0:P2}; illustrative earnings excluding tariff recovery {1:F1}' -f ([decimal]$tax26 / $fiscal['2026'].Pretax), ([decimal]$fiscal['2026'].NetIncome - $earningsRecovery * (1 - [decimal]$tax26 / $fiscal['2026'].Pretax))
$fy25BeforeSpecialItems = $fiscal['2025'].NetIncome + (Sum-Decimal $fy25SpecialAfterTax)
'FY25 earnings after identified operating adjustments {0}, after also removing two tax benefits {1}; FY24 earnings after identified adjustments {2}' -f $fy25BeforeSpecialItems, ($fy25BeforeSpecialItems - (Sum-Decimal $fy25IdentifiedTaxBenefits)), ($fiscal['2024'].NetIncome + (Sum-Decimal $fy24SpecialAfterTax))
'Sum FY23-FY26 buyback cash {0}; dividends {1}; FY23-FY26 diluted-share change {2:P2}; FY20-FY26 diluted-share change {3:P2}' -f (Sum-Decimal @($fiscal['2023'].Buybacks,$fiscal['2024'].Buybacks,$fiscal['2025'].Buybacks,$fiscal['2026'].Buybacks)), (Sum-Decimal @($fiscal['2023'].Dividends,$fiscal['2024'].Dividends,$fiscal['2025'].Dividends,$fiscal['2026'].Dividends)), ([decimal]$fiscal['2026'].DilutedShares / [decimal]$fiscal['2023'].DilutedShares - 1), ([decimal]$fiscal['2026'].DilutedShares / [decimal]$fiscal['2020'].DilutedShares - 1)
'Weighted prices paid for shares: FY24 Q4 {0:F2}; FY26 Q1 {1:F2}, Q2 {2:F2}, Q3 {3:F2}' -f (Get-WeightedPrice $fy24q4Shares $fy24q4Prices), (Get-WeightedPrice $fy26q1Shares $fy26q1Prices), (Get-WeightedPrice $fy26q2Shares $fy26q2Prices), (Get-WeightedPrice $fy26q3Shares $fy26q3Prices)
'Share proxy Q4 diluted {0:F1} million; Aug. 2 basic plus Q4 average incremental dilution {1:F3} million' -f $fy26q4Diluted, ($fy26q3ActualBasic + $fy26q4Diluted - $fy26q4Basic)
'US farm spending on tractors and self-propelled equipment change: {0:P2}' -f ([decimal]$usFarmMachinerySpend.Current / $usFarmMachinerySpend.Prior - 1)

$reportedReinvestment = foreach ($year in $fiscal.Keys) {
    $row = $fiscal[$year]
    [pscustomobject]@{
        Year=$year; DandA=$row.Depreciation; Capex=$row.Capex; SBC=$row.SBC
        CashAcquisitions=$row.Acquisitions; RnDExpense=$row.RnD; OperatingCashFlow=$row.CFO
    }
}
$reportedReinvestment | Format-Table -AutoSize
