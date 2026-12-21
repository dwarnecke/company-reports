# USD millions. Annual inputs are FY 2025, 2024 and 2023. Interim inputs
# are the first nine months of 2026 and 2025, respectively.
$annual = [ordered]@{
    Revenue = @(3509, 2811, 2276)
    TransactionAndServiceRevenue = @(2500, 2136, 1768)
    InterestIncome = @(937, 675, 508)
    ReceivablesGains = @(73, 0, 0)
    OperatingIncome = @(-230, -121, -323)
    NetIncome = @(-273, 21, -244)
    CommonNetIncome = @(-294, 3, -249)
    Processing = @(809, 596, 541)
    CreditProvision = @(794, 495, 353)
    FundingCosts = @(667, 503, 297)
    CashFlowDAAndImpairment = @(125, 189, 227)
    CashFlowSBC = @(157, 92, 43)
    IntangibleCapex = @(27, 44, 84)
    TangibleCapex = @(3, 1, 1)
    SettlementAndTradeReceivablesCashChange = @(-32, 197, -172)
    OtherAssetsAndLiabilitiesCashChange = @(-140, -77, 355)
    LoanReceivablesCashChange = @(-3578, -1375, -1552)
    DepositsCashChange = @(2148, 820, 1516)
    CashFromOperations = @(-1032, 587, 808)
    DivestmentCashNet = @(0, 188, 0)
    LeasePrincipal = @(20, 25, 42)
    InterestPaid = @(425, 312, 214)
    PretaxIncome = @(-241, 33, -304)
}
$interimNew = [ordered]@{
    Revenue=3063; TransactionAndServiceRevenue=2061; InterestIncome=823; ReceivablesGains=179
    OperatingIncome=-9; NetIncome=-55; CommonNetIncome=-72; Processing=754; CreditProvision=579
    FundingCosts=524; CashFlowDAAndImpairment=64; CashFlowSBC=120; IntangibleCapex=25; TangibleCapex=1
    SettlementAndTradeReceivablesCashChange=-141; OtherAssetsAndLiabilitiesCashChange=212
    LoanReceivablesCashChange=-770; DepositsCashChange=700; CashFromOperations=-383
    DivestmentCashNet=0; LeasePrincipal=15; InterestPaid=255; PretaxIncome=-8
}
$interimOld = [ordered]@{
    Revenue=2427; TransactionAndServiceRevenue=1757; InterestIncome=670; ReceivablesGains=0
    OperatingIncome=-218; NetIncome=-246; CommonNetIncome=-247; Processing=559; CreditProvision=545
    FundingCosts=457; CashFlowDAAndImpairment=102; CashFlowSBC=124; IntangibleCapex=21; TangibleCapex=1
    SettlementAndTradeReceivablesCashChange=-32; OtherAssetsAndLiabilitiesCashChange=-150
    LoanReceivablesCashChange=-1962; DepositsCashChange=3189; CashFromOperations=2006
    DivestmentCashNet=0; LeasePrincipal=14; InterestPaid=345; PretaxIncome=-224
}
$commonEquityBeginning = [decimal]2086
$commonEquityEnd = [decimal]2507
$latestOrdinaryShares = [decimal]380844527
$yearEndOrdinaryShares = [decimal]377507910
$priorYearEndOrdinaryShares = [decimal]365296572
$parentRSUs = [decimal]3695727
$subsidiaryRSUsInOrdinaryShares = [decimal]1994972
$parentOptions = [decimal]30663423
$classCOptions = [decimal]27808823
$classCToOrdinary = [decimal]2
$subsidiaryWarrantsInOrdinaryShares = [decimal]24452652
$q3Gmv = [decimal]36053
$q3Revenue = [decimal]1009
$q3Processing = [decimal]255
$q3CreditProvision = [decimal]201
$q3FundingCosts = [decimal]182
$q3TransactionMargin = [decimal]371
$q3OperatingLoss = [decimal]-53

if (([decimal]10 + [decimal]3 - [decimal]2) -ne 11 -or ([decimal]1 / [decimal]8) -ne [decimal]0.125) { throw 'Decimal calculation check failed.' }
$ttm = [ordered]@{}
foreach ($key in $annual.Keys) {
    $ttm[$key] = [decimal]$annual[$key][0] + [decimal]$interimNew[$key] - [decimal]$interimOld[$key]
    [pscustomobject]@{ Line=$key; TTM=$ttm[$key]; FY2025=$annual[$key][0]; FY2024=$annual[$key][1]; FY2023=$annual[$key][2] }
}

$pAndLPeriods = @($ttm)
for ($i = 0; $i -lt 3; $i++) {
    $period = [ordered]@{}
    foreach ($key in $annual.Keys) { $period[$key] = [decimal]$annual[$key][$i] }
    $pAndLPeriods += $period
}
$periodLabels = @('TTM', 'FY2025', 'FY2024', 'FY2023')
for ($i = 0; $i -lt $pAndLPeriods.Count; $i++) {
    $p = $pAndLPeriods[$i]
    $capex = $p.IntangibleCapex + $p.TangibleCapex
    $workingCapitalInvestment = -($p.SettlementAndTradeReceivablesCashChange + $p.OtherAssetsAndLiabilitiesCashChange)
    $transactionMargin = $p.Revenue - $p.Processing - $p.CreditProvision - $p.FundingCosts
    $interestCoverage = ($p.PretaxIncome + $p.InterestPaid) / $p.InterestPaid
    '{0} capex {1}; settlement/other WC investment {2}; transaction margin by rounded components {3}; pretax plus cash interest paid / cash interest paid {4:N2}x' -f $periodLabels[$i], $capex, $workingCapitalInvestment, $transactionMargin, $interestCoverage
}
$reportedRsuDiluted = $latestOrdinaryShares + $parentRSUs + $subsidiaryRSUsInOrdinaryShares
$grossOverhang = $reportedRsuDiluted + $parentOptions + $classCOptions / $classCToOrdinary + $subsidiaryWarrantsInOrdinaryShares
$commonRoe = [decimal]100 * $annual.CommonNetIncome[0] / (($commonEquityBeginning + $commonEquityEnd) / 2)
'FY25 common ROE {0:N2}%; ordinary share growth FY25 {1:N2}%; since FY25 {2:N2}%' -f $commonRoe, (100 * ($yearEndOrdinaryShares / $priorYearEndOrdinaryShares - 1)), (100 * ($latestOrdinaryShares / $yearEndOrdinaryShares - 1))
'Ordinary plus latest disclosed ordinary-equivalent RSUs {0:N0}; theoretical all-award gross count before exercise proceeds {1:N1}' -f $reportedRsuDiluted, $grossOverhang
'Q3 per $100 GMV: revenue {0:N2}, processing {1:N2}, provision {2:N2}, funding {3:N2}, transaction margin {4:N2}, operating result {5:N2}' -f (100*$q3Revenue/$q3Gmv), (100*$q3Processing/$q3Gmv), (100*$q3CreditProvision/$q3Gmv), (100*$q3FundingCosts/$q3Gmv), (100*$q3TransactionMargin/$q3Gmv), (100*$q3OperatingLoss/$q3Gmv)
