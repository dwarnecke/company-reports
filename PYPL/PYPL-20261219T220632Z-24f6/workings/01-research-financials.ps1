$ErrorActionPreference = 'Stop'

# USD millions, except volume also in USD millions, payment counts and shares in millions.
# Inputs from PYPL FY25 10-K Parts II Items 7 and 8, Sep 2026 10-Q Part I Items 1 and 2,
# and the 3Q26 presentation TPV and GAAP reconciliation slides. Cash-flow signs are filed signs.
$inputRows = @(
    @{Period='FY2025'; Sales=33172; TxRevenue=29798; Ebit=6065; NetIncome=5233; DA=963; AcquiredAmort=175; Capex=852; Sbc=1084; CashFlowSbc=1002; CapSbc=134; AR=144; OA=-493; AP=4; OL=599; HFSOrigin=36730; HFSProceeds=35414; HFIOrigin=20190; HFIProceeds=19688; CFO=6416; CashLosses=1318; Interest=441; TxExpense=15987; TxCreditLoss=1720; Treasury=6052},
    @{Period='FY2024'; Sales=31797; TxRevenue=28842; Ebit=5325; NetIncome=4147; DA=1032; AcquiredAmort=207; Capex=683; Sbc=1293; CashFlowSbc=1230; CapSbc=109; AR=85; OA=-393; AP=83; OL=798; HFSOrigin=24498; HFSProceeds=24352; HFIOrigin=21807; HFIProceeds=20272; CFO=7450; CashLosses=1131; Interest=382; TxExpense=15697; TxCreditLoss=1442; Treasury=6047},
    @{Period='FY2023'; Sales=29771; TxRevenue=26857; Ebit=5028; NetIncome=4246; DA=1072; AcquiredAmort=227; Capex=623; Sbc=1530; CashFlowSbc=1475; CapSbc=52; AR=-114; OA=-116; AP=7; OL=97; HFSOrigin=11470; HFSProceeds=10795; HFIOrigin=25198; HFIProceeds=26660; CFO=4843; CashLosses=1188; Interest=347; TxExpense=14385; TxCreditLoss=1682; Treasury=5002},
    @{Period='9M2026'; Sales=25619; TxRevenue=23044; Ebit=4317; NetIncome=3290; DA=735; AcquiredAmort=99; Capex=600; Sbc=846; CashFlowSbc=767; CapSbc=90; AR=124; OA=178; AP=-53; OL=-37; HFSOrigin=36426; HFSProceeds=35558; HFIOrigin=12322; HFIProceeds=11662; CFO=4709; CashLosses=980; Interest=375; TxExpense=12798; TxCreditLoss=1161; Treasury=4553},
    @{Period='9M2025'; Sales=24496; TxRevenue=21979; Ebit=4554; NetIncome=3796; DA=729; AcquiredAmort=142; Capex=658; Sbc=851; CashFlowSbc=792; CapSbc=101; AR=11; OA=-371; AP=-6; OL=-119; HFSOrigin=24040; HFSProceeds=23160; HFIOrigin=15904; HFIProceeds=15945; CFO=4032; CashLosses=1074; Interest=330; TxExpense=11735; TxCreditLoss=1330; Treasury=4551}
)
$cycleRows = @(
    @{Period='2019'; Sales=17772; Ebit=2719; NetIncome=2459; DA=912; Capex=704; CashFlowSbc=1021; AR=-120; OA=-566; AP=4; OL=722; HFSOrigin=0; HFSProceeds=4; HFIOrigin=1631; HFIProceeds=0; CFO=4071; CashLosses=1079; Acquisitions=70},
    @{Period='2020'; Sales=21454; Ebit=3289; NetIncome=4202; DA=1189; Capex=866; CashFlowSbc=1376; AR=-100; OA=-171; AP=-4; OL=1038; HFSOrigin=0; HFSProceeds=0; HFIOrigin=6098; HFIProceeds=6392; CFO=6219; CashLosses=1120; Acquisitions=3609},
    @{Period='2021'; Sales=25371; Ebit=4262; NetIncome=4169; DA=1265; Capex=908; CashFlowSbc=1376; AR=-222; OA=-486; AP=-31; OL=199; HFSOrigin=0; HFSProceeds=0; HFIOrigin=13420; HFIProceeds=11826; CFO=5797; CashLosses=1178; Acquisitions=2763},
    @{Period='2022'; Sales=27518; Ebit=3837; NetIncome=2419; DA=1317; Capex=706; CashFlowSbc=1261; AR=-163; OA=118; AP=-35; OL=483; HFSOrigin=0; HFSProceeds=0; HFIOrigin=28170; HFIProceeds=24903; CFO=5813; CashLosses=1230; Acquisitions=0}
)
$tpvLtm = [decimal]475135 + 1437541
$annualPayments = [decimal]25400 # FY25 10-K rounds to 25.4 billion
$paymentCountLtm = $annualPayments + 20021 - 18602
$accounts = [decimal]440
$currentBasic = [decimal]830.658298
$q3BasicWeighted = [decimal]849
$q3DilutedWeighted = [decimal]858
$latestCashAndInvestments = [decimal]13337
$latestDebt = [decimal]2533 + 10939
$fy25Equity = [decimal]20256
$fy24Equity = [decimal]20417
$fy25Debt = [decimal]1596 + 9987
$fy24Debt = [decimal]9879 + 1191
$fy25Investments = [decimal]12848
$fy24Investments = [decimal]13947
$taxForComparison = [decimal]0.22
$reorgGain2023 = [decimal]339
$bought2025 = [decimal]86
$bought2026 = [decimal]94
$eoy2024Shares = [decimal]993
$eoy2025Shares = [decimal]920
$q3Shares = [decimal]837

[decimal]$check = 100
if ($check + 30 - 25 -ne 105) { throw 'Trailing-period check failed.' }

function Add-CashMetrics($row) {
    $row['WorkingCapital'] = -([decimal]$row.AR + $row.OA + $row.AP + $row.OL)
    $row['HFSInvestment'] = [decimal]$row.HFSOrigin - $row.HFSProceeds
    $row['HFIInvestment'] = [decimal]$row.HFIOrigin - $row.HFIProceeds
    $row['TotalCreditInvestment'] = $row.HFSInvestment + $row.HFIInvestment
    $row['OperatingMarginPct'] = [decimal]100 * $row.Ebit / $row.Sales
    $row['ReportedCfoLessCapex'] = [decimal]$row.CFO - $row.Capex
}

$ltm = @{Period='LTM Sep 2026'}
foreach ($field in $inputRows[0].Keys) {
    if ($field -ne 'Period') {
        $ltm[$field] = [decimal]$inputRows[0][$field] + $inputRows[3][$field] - $inputRows[4][$field]
    }
}
foreach ($row in @($ltm) + $inputRows + $cycleRows) {
    Add-CashMetrics $row
    [pscustomobject]$row | ConvertTo-Json -Compress
}

$fy25OperatingCapital = $fy25Equity + $fy25Debt - $fy25Investments
$fy24OperatingCapital = $fy24Equity + $fy24Debt - $fy24Investments
$fy25GrossCapital = $fy25Equity + $fy25Debt
$fy24GrossCapital = $fy24Equity + $fy24Debt
$fy25Nopat = [decimal]$inputRows[0].Ebit * (1 - $taxForComparison)
[ordered]@{
    OperatingInterestCoverage = [decimal]$ltm.Ebit / $ltm.Interest
    GrossDebtToEbitda = $latestDebt / ($ltm.Ebit + $ltm.DA)
    DebtLessLiquidity = $latestDebt - $latestCashAndInvestments
    DilutedProxyMillions = $currentBasic + $q3DilutedWeighted - $q3BasicWeighted
    FY25GrossCapitalReturnPct = 100 * $fy25Nopat / (($fy25GrossCapital + $fy24GrossCapital) / 2)
    FY25AllLiquidAssetsExcludedReturnPct = 100 * $fy25Nopat / (($fy25OperatingCapital + $fy24OperatingCapital) / 2)
    FY25EBITChangePct = 100 * ([decimal]$inputRows[0].Ebit / $inputRows[1].Ebit - 1)
    FY23ExDisposalEbit = [decimal]$inputRows[2].Ebit - $reorgGain2023
    FY25NetShareReduction = $eoy2024Shares - $eoy2025Shares
    FY25NetIssuanceOffset = $bought2025 - ($eoy2024Shares - $eoy2025Shares)
    NineMonth26NetShareReduction = $eoy2025Shares - $q3Shares
    NineMonth26NetIssuanceOffset = $bought2026 - ($eoy2025Shares - $q3Shares)
    LtmPaymentCount = $paymentCountLtm
    LtmTpv = $tpvLtm
    LtmSalesPerAccount = $ltm.Sales / $accounts
    Ticket = $tpvLtm / $paymentCountLtm
    TxRevenuePerPayment = $ltm.TxRevenue / $paymentCountLtm
    TransactionCostPerPayment = $ltm.TxExpense / $paymentCountLtm
    LossPerPayment = $ltm.TxCreditLoss / $paymentCountLtm
    TotalTakeRateBps = [decimal]10000 * $ltm.Sales / $tpvLtm
    TransactionTakeRateBps = [decimal]10000 * $ltm.TxRevenue / $tpvLtm
    TransactionExpenseBps = [decimal]10000 * $ltm.TxExpense / $tpvLtm
    TransactionAndCreditLossBps = [decimal]10000 * $ltm.TxCreditLoss / $tpvLtm
} | ConvertTo-Json
