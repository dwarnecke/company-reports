$ErrorActionPreference = 'Stop'

# USD millions except share counts, which are in millions of shares.
# Aurora FY2025 10-K, consolidated statements of operations and cash flows.
$annual = [ordered]@{
    Revenue                 = [decimal[]]@(3, 0, 0)
    CostOfRevenue           = [decimal[]]@(17, 0, 0)
    ResearchAndDevelopment  = [decimal[]]@(745, 676, 716)
    SellingGeneralAdmin     = [decimal[]]@(142, 110, 119)
    OperatingIncome         = [decimal[]]@(-901, -786, -835)
    DerivativeFairValue     = [decimal[]]@(29, -24, -20)
    OtherIncome             = [decimal[]]@(56, 62, 59)
    NetIncome               = [decimal[]]@(-816, -748, -796)
    DepreciationAmortization = [decimal[]]@(30, 21, 21)
    StockBasedCompensation  = [decimal[]]@(188, 144, 160)
    OtherAssetsCashEffect   = [decimal[]]@(-9, -22, 1)
    OtherLiabilitiesCashEffect = [decimal[]]@(67, -3, 22)
    LeaseLiabilitiesCashEffect = [decimal[]]@(-29, -26, -25)
    OperatingCashFlow       = [decimal[]]@(-581, -611, -598)
    CashCapex               = [decimal[]]@(31, 34, 15)
    EquityIssuanceCash      = [decimal[]]@(916, 497, 840)
    AwardTaxSettlementCash  = [decimal[]]@(79, 2, 7)
}

# Aurora Q3 2026 10-Q, consolidated statements, current and prior nine months.
$interim = [ordered]@{
    Revenue                 = [decimal[]]@(6, 2)
    CostOfRevenue           = [decimal[]]@(21, 11)
    ResearchAndDevelopment  = [decimal[]]@(609, 551)
    SellingGeneralAdmin     = [decimal[]]@(143, 103)
    OperatingIncome         = [decimal[]]@(-767, -663)
    DerivativeFairValue     = [decimal[]]@(-4, 12)
    OtherIncome             = [decimal[]]@(44, 41)
    NetIncome               = [decimal[]]@(-727, -610)
    DepreciationAmortization = [decimal[]]@(18, 17)
    StockBasedCompensation  = [decimal[]]@(160, 140)
    OtherAssetsCashEffect   = [decimal[]]@(-2, -6)
    OtherLiabilitiesCashEffect = [decimal[]]@(2, 46)
    LeaseLiabilitiesCashEffect = [decimal[]]@(-19, -21)
    OperatingCashFlow       = [decimal[]]@(-554, -435)
    CashCapex               = [decimal[]]@(92, 23)
    EquityIssuanceCash      = [decimal[]]@(293, 896)
    AwardTaxSettlementCash  = [decimal[]]@(67, 66)
}

# Q3 2026, FY2025, FY2024, FY2023 balance sheets, including FY2023 10-K.
$cash = [decimal[]]@(141, 221, 211, 501)
$shortTermInvestments = [decimal[]]@(893, 1055, 1012, 699)
$longTermInvestments = [decimal[]]@(0, 183, 0, 148)
$endShares = [decimal[]]@(2015, 1943, 1733, 1529)
$fiscalAverageShares = [decimal[]]@(1839, 1618, 1327)
$interimAverageShares = [decimal[]]@(1976, 1807)
$fiscalDays = [decimal]365
$interimDays = [decimal]273

# Aurora FY2023 10-K, FY2022 comparatives and goodwill impairment.
$fiscal2022OperatingIncome = [decimal]-1852
$fiscal2022Impairment = [decimal]1114
$fiscal2022OtherAssetsCashEffect = [decimal]47
$fiscal2022OtherLiabilitiesCashEffect = [decimal]-10

$series = [ordered]@{}
foreach ($line in $annual.Keys) {
    $fiscal = $annual[$line]
    $nineMonths = $interim[$line]
    $series[$line] = [decimal[]]@(($fiscal[0] + $nineMonths[0] - $nineMonths[1]), $fiscal[0], $fiscal[1], $fiscal[2])
}

$derivedLines = @('GrossProfit', 'WorkingCapitalInvestmentProxy', 'OperatingCashFlowLessCapex', 'UnrestrictedCashAndInvestments')
foreach ($line in $derivedLines) {
    $series[$line] = [decimal[]]::new(4)
}
$series['Cash'] = $cash
$series['ShortTermInvestments'] = $shortTermInvestments
$series['LongTermInvestments'] = $longTermInvestments
$series['EndShares'] = $endShares
$ltmAverageShares = ($fiscalAverageShares[0] * $fiscalDays + ($interimAverageShares[0] - $interimAverageShares[1]) * $interimDays) / $fiscalDays
$series['ApproximateAverageShares'] = [decimal[]]@($ltmAverageShares, $fiscalAverageShares[0], $fiscalAverageShares[1], $fiscalAverageShares[2])

for ($period = 0; $period -lt 4; $period++) {
    $series.GrossProfit[$period] = $series.Revenue[$period] - $series.CostOfRevenue[$period]
    $series.WorkingCapitalInvestmentProxy[$period] = -($series.OtherAssetsCashEffect[$period] + $series.OtherLiabilitiesCashEffect[$period])
    $series.OperatingCashFlowLessCapex[$period] = $series.OperatingCashFlow[$period] - $series.CashCapex[$period]
    $series.UnrestrictedCashAndInvestments[$period] = $cash[$period] + $shortTermInvestments[$period] + $longTermInvestments[$period]
}

'Line | LTM Sep-26 | FY25 | FY24 | FY23'
foreach ($line in $series.Keys) {
    '{0} | {1}' -f $line, ($series[$line] -join ' | ')
}

$grossProfitNineMonths = $interim.Revenue[0] - $interim.CostOfRevenue[0]
'9M26 gross profit (USDm): {0}' -f $grossProfitNineMonths
'9M26 gross margin (% from rounded filing): {0:F1}' -f ($grossProfitNineMonths / $interim.Revenue[0] * 100)
'Change in unrestricted cash and investments, FY25 end to Sep-26 (USDm): {0}' -f ($series.UnrestrictedCashAndInvestments[0] - $series.UnrestrictedCashAndInvestments[1])
'9M26 operating cash flow less capex (USDm): {0}' -f ($interim.OperatingCashFlow[0] - $interim.CashCapex[0])
'9M26 operating cash flow less capex and award tax settlement (USDm): {0}' -f ($interim.OperatingCashFlow[0] - $interim.CashCapex[0] - $interim.AwardTaxSettlementCash[0])
'FY22 operating loss excluding goodwill impairment (USDm): {0}' -f ($fiscal2022OperatingIncome + $fiscal2022Impairment)
'FY22 working capital investment proxy (USDm): {0}' -f (-($fiscal2022OtherAssetsCashEffect + $fiscal2022OtherLiabilitiesCashEffect))
'Combined FY23-FY25 cash flow from operations less capex (USDm): {0}' -f ($series.OperatingCashFlowLessCapex[1] + $series.OperatingCashFlowLessCapex[2] + $series.OperatingCashFlowLessCapex[3])
