$ErrorActionPreference = 'Stop'

# USD millions. Positive cash-flow movements are sources. Columns are FY25,
# FY24, FY23, 9M26, 9M25. Annual: 20-F F-4, F-8. Interim: 6-K 99.1 pp. 5, 10.
$financials = [ordered]@{
    Revenue                         = [decimal[]]@(3509, 2811, 2276, 3063, 2427)
    OperatingIncome                 = [decimal[]]@(-230, -121, -323, -9, -218)
    NetIncome                       = [decimal[]]@(-273, 21, -244, -55, -246)
    CFDepreciationAmortImpairment    = [decimal[]]@(125, 189, 227, 64, 102)
    CFSBC                           = [decimal[]]@(157, 92, 43, 120, 124)
    PhysicalCapex                   = [decimal[]]@(3, 1, 1, 1, 1)
    IntangibleCapex                 = [decimal[]]@(27, 44, 84, 25, 21)
    SettlementTradeReceivablesFlow   = [decimal[]]@(-32, 197, -172, -141, -32)
    OtherOperatingAssetsLiabsFlow    = [decimal[]]@(-140, -77, 355, 212, -150)
    ConsumerReceivablesACFlow       = [decimal[]]@(-2787, -1373, -1552, -10, -1962)
    ConsumerReceivablesFVPLFlow     = [decimal[]]@(-413, -2, 0, 170, 0)
    ConsumerReceivablesFVOCIFlow    = [decimal[]]@(-378, 0, 0, -930, 0)
    OtherFinancialAssetsACFlow      = [decimal[]]@(0, 0, 0, -568, 0)
    DepositFlow                    = [decimal[]]@(2148, 820, 1516, 700, 3189)
    SecuritiesOver90DaysFlow        = [decimal[]]@(-852, 286, 335, -1266, -969)
    CashFromOperations              = [decimal[]]@(-1032, 587, 808, -383, 2006)
    InterestPaid                    = [decimal[]]@(425, 312, 214, 255, 345)
    CreditLossProvision            = [decimal[]]@(794, 495, 353, 579, 545)
    FundingCost                    = [decimal[]]@(667, 503, 297, 524, 457)
    ReceivablesGains               = [decimal[]]@(73, 0, 0, 179, 0)
    NetBusinessDivestmentCash       = [decimal[]]@(0, 188, 0, 0, 0)
    NetEquityInvestmentCash         = [decimal[]]@(0, 11, 0, 0, 0)
}

foreach ($name in $financials.Keys) {
    $values = $financials[$name]
    "$name | $($values[0] + $values[3] - $values[4]) | $($values[0]) | $($values[1]) | $($values[2])"
}

for ($i = 0; $i -lt 5; $i++) {
    $capex = $financials.PhysicalCapex[$i] + $financials.IntangibleCapex[$i]
    $workingCapital = -($financials.SettlementTradeReceivablesFlow[$i] + $financials.OtherOperatingAssetsLiabsFlow[$i])
    $consumerReceivables = -($financials.ConsumerReceivablesACFlow[$i] + $financials.ConsumerReceivablesFVPLFlow[$i] + $financials.ConsumerReceivablesFVOCIFlow[$i])
    "FY25/FY24/FY23/9M26/9M25 index $i | Total capex $capex | Other working-capital investment $workingCapital | Consumer receivables investment $consumerReceivables"
}
