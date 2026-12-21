# Dollar inputs are billions. Geography order is Brazil, Mexico, Argentina, Other.
$treasury = 0.0498D
$equityPremium = 0.0462D
$valuationDate = [datetime]'2026-12-19'
$shares = 50.696914 # millions of common shares, research estimate
$terminalGrowth = 0.04
$cashFloor = 4.000
$cashExcluded = 1.126
$reportedEligibleCashAndInvestments = 8.126
$excess = $reportedEligibleCashAndInvestments - $cashFloor - $cashExcluded
$excessOperatingYield = .045 # Proxy for the taxable yield embedded in reported finance-income streams.

# FY25 10-K Note 8 and September 2026 10-Q Note 6. Pay includes fintech products.
$fy25 = @(@(6.859,3.432,1.722,.737),@(2.325,.753,.312,.154),@(2.859,.920,2.613,.349),@(3.158,1.370,1.315,.015))
$nine25 = @(@(4.876,2.334,1.272,.505),@(1.536,.485,.217,.091),@(2.019,.615,1.941,.236),@(2.133,.945,.920,.009))
$nine26 = @(@(7.065,3.264,1.590,.751),@(2.750,.834,.318,.199),@(2.688,1.059,2.159,.377),@(3.802,1.585,1.288,.035))
$q4RevenueGrowth = @(@(.43,.33,.28,.46),@(.58,.47,.35,.70),@(.25,.48,.15,.47),@(.58,.60,.28,.90))
$q4GMVGrowth = .34
$q4AcquiringGrowth = .40
$fy25GMV = 65.037
$nine25GMV = 45.131
$nine26GMV = 63.694
$fy25Acquiring = 188.105
$nine25Acquiring = 132.394
$nine26Acquiring = 188.351
$fy26EndingGrossLoans = 20.4
$baseAdsShare = .016
$baseQuarterMargin = .065
$q426Capex = .530
$q426DA = .340
$seasonalQuarterShare = .29
$partOfQ4AfterValuation = 12.0 / 92.0

# September 2026 balance sheet, Notes 3–5 and 10–12.
$sep = @{
    Assets=57.254; Equity=8.200; TotalFinancialDebt=13.190; CollateralizedDebt=4.164
    BankBillsAndDeposits=3.119; SecuredLines=.233; FinanceLeases=.116; NetLoans=13.040; Allowance=4.844
    CashAndInvestments=23.390; CustomerFunds=17.400; SettlementReceivables=9.200; CardPayables=5.629
    AR=.439; Inventory=1.028; TradeAndAccruals=6.231; Salaries=1.034; TaxPayables=1.221
    OtherAssets=1.642; OtherLiabilities=1.000; DeferredTaxAssets=2.402; DeferredTaxLiabilities=.385
    FixedAssets=2.998; GoodwillAndIntangibles=.183; RightOfUseAssets=2.932; OperatingLeases=2.964
}
$operatingDebt = $sep.CollateralizedDebt + $sep.BankBillsAndDeposits + $sep.SecuredLines
$financingDebt = $sep.TotalFinancialDebt - $operatingDebt
$investedCapital = $sep.Equity + $financingDebt - $excess
$leverage = $financingDebt / $investedCapital
$borrowRate = .0575 # blended parent/other corporate rate, including refinance spread

# September through December 19: changes in operating carrying amounts, then no unverified parent borrowing.
$stub = @{Trade=-.250; Settlement=.520; Wallet=-.270; NetCredit=.680; FixedAssets=.200; Other=.020; ParentDebt=0; DeferredTax=0}
$grossLoanAllowanceStart = .270
$netTaxUse = @(.060,.030,.010,0,0,0,0,0,0,0)
$bookTaxBase = @(.285,.292,.297,.303,.307,.310,.310,.310,.310,.310)
$historical = @{FY25CashTax=1.013; FY25Pretax=2.842; FY25ETR=.297; FY25EBIT=3.201; FY25Equity=6.748; FY25Debt=9.193; FY25Collateral=2.852; FY25Bills=2.282; FY25Secured=.240; FY25Eligible=6.710; FY25Minimum=3.000; FY25Excluded=1.126; TTMEBIT=2.859}
$historicalFY24 = @{Equity=4.351; Debt=5.715; Collateral=1.842; Bills=1.348; Secured=.116; Eligible=4.810; Minimum=2.200; Excluded=1.000}

# Physical/transaction volume, annualized before cycle and anniversary adjustments.
# Tuples give P1, P5, P10 in USD bn. Rates give P5 then P10 unless noted.
# Cost rates use group volume/revenue bases, with geography differentials declared below.
$cases = [ordered]@{
    A=@{Name='Scale Converts'; P=.40; Size=@(92,165); GMV=@(116,166,289); Acquire=@(343,562,1120); Loans=@(27,63,105); Core=@(.183,.190); Ads=@(.023,.028); Owned=@(.067,.060); Pay=@(.034,.034); Yield=@(.50,.44); Parcel=@(.123,.111); PayCost=@(.70,.69); Fund=@(.098,.090); Loss=@(.242,.197); Service=@(.043,.038); Capex=@(.039,.028); DA=@(.030,.025); LoanEquity=@(.29,.28); DebtRate=.0575; R=.14; TaxAdd=0; GeoShift=@(1.02,1.15,.78,1.10)}
    B=@{Name='Primary Banking'; P=.20; Size=@(110,215); GMV=@(120,178,313); Acquire=@(355,691,1510); Loans=@(29,78,140); Core=@(.186,.194); Ads=@(.025,.033); Owned=@(.066,.061); Pay=@(.037,.040); Yield=@(.52,.45); Parcel=@(.119,.108); PayCost=@(.69,.66); Fund=@(.089,.074); Loss=@(.247,.208); Service=@(.049,.045); Capex=@(.044,.030); DA=@(.032,.026); LoanEquity=@(.26,.23); DebtRate=.0575; R=.14; TaxAdd=.006; GeoShift=@(1.01,1.15,.95,1.10)}
    C=@{Name='Delivery Parity'; P=.20; Size=@(67,100); GMV=@(109,141,205); Acquire=@(327,468,830); Loans=@(25,43,69); Core=@(.161,.159); Ads=@(.017,.019); Owned=@(.061,.060); Pay=@(.032,.030); Yield=@(.47,.39); Parcel=@(.125,.117); PayCost=@(.73,.72); Fund=@(.105,.095); Loss=@(.239,.178); Service=@(.043,.039); Capex=@(.032,.025); DA=@(.028,.024); LoanEquity=@(.31,.30); DebtRate=.062; R=0; TaxAdd=0; GeoShift=@(.94,1.15,1.00,1.04)}
    D=@{Name='Platform Neutrality'; P=.10; Size=@(81,139); GMV=@(114,155,265); Acquire=@(332,511,1020); Loans=@(26,52,85); Core=@(.165,.175); Ads=@(.017,.020); Owned=@(.064,.060); Pay=@(.033,.032); Yield=@(.48,.43); Parcel=@(.123,.112); PayCost=@(.72,.71); Fund=@(.103,.094); Loss=@(.241,.197); Service=@(.043,.039); Capex=@(.036,.027); DA=@(.029,.024); LoanEquity=@(.31,.31); DebtRate=.060; R=0; TaxAdd=.004; GeoShift=@(.98,1.10,.90,1.13)}
    E=@{Name='Credit Retrenchment'; P=.04; Size=@(76,125); GMV=@(114,159,275); Acquire=@(333,542,1010); Loans=@(23,39,54); Core=@(.181,.177); Ads=@(.021,.023); Owned=@(.063,.059); Pay=@(.034,.033); Yield=@(.47,.39); Parcel=@(.123,.112); PayCost=@(.70,.68); Fund=@(.112,.095); Loss=@(.260,.175); Service=@(.048,.040); Capex=@(.034,.027); DA=@(.029,.025); LoanEquity=@(.35,.34); DebtRate=.0625; R=.13; TaxAdd=.002; GeoShift=@(1.01,1.13,.80,1.14)}
    F=@{Name='Funding Failure'; P=.01}
    G=@{Name='Currency Controls'; P=.05; Size=@(83,145); GMV=@(114,154,270); Acquire=@(328,526,1010); Loans=@(26,54,91); Core=@(.177,.186); Ads=@(.021,.025); Owned=@(.066,.060); Pay=@(.032,.032); Yield=@(.49,.43); Parcel=@(.123,.113); PayCost=@(.72,.70); Fund=@(.106,.097); Loss=@(.251,.202); Service=@(.046,.040); Capex=@(.036,.028); DA=@(.030,.025); LoanEquity=@(.33,.31); DebtRate=.0625; R=.13; TaxAdd=.009; GeoShift=@(1.12,1.25,.46,1.13)}
}
$gmvShock = @(1,1,.900,.960,1,1,1,1,1,1)
$acquireShock = @(1,1,.890,.960,1,1,1,1,1,1)
$loanShock = @(1,1,.84,.91,1,1,1,1,1,1)
$itemPriceShock = @(1,1,.97,.99,1,1,1,1,1,1)
$nominalBasket = @{A=@(26.5,27.3,30.2); B=@(26.6,27.8,31.0); C=@(26.3,26.5,28.0); D=@(26.4,26.9,29.0); E=@(26.5,27.2,29.6); G=@(26.4,26.5,28.8)}
$matureItemPriceGrowth = .022
$coreRebates = @(0,0,.003,.001,0,0,0,0,0,0)
$capacityStressRate = @(0,0,.039,.014,0,0,0,0,0,0)
$fundingStressRate = @(0,0,.009,.004,0,0,0,0,0,0)
$loanLossStress = @(0,0,.050,.022,0,0,0,0,0,0)
$matureRecurringSpend = @(0,0,0,0,0,0,0,0,.004,.024)
$stressCapexReduction = @(0,0,.004,.002,0,0,0,0,0,0)
$extraCreditRetrenchment = @(1,.91,.82,.94,1,1,1,1,1,1)
$argentinaTranslationG = @(1,.91,.79,.83,.89,.94,.97,1,1,1)
$cyclesInMatureMix = @{Parcel=.0020; Loss=.0075; PayCost=.005}
$regionParcel = @(-.001,.007,-.008,.006)
$regionSpread = @(-.002,.005,.013,.007)
$regionLoss = @(-.007,.013,.010,.007)
$regionPayEfficiency = @(.02,.03,-.13,.015)
$regionTerminalGMVGrowth = .050
$regionTerminalPayGrowth = .046
$regionTerminalLoanGrowth = .043
$retailGoodsCost = .88
$localOperationalCost = @(.057,.072,.069) # P1/P5/P10, commerce sales
$centralProductCost = @(.067,.055,.045) # Product / tech, includes D&A and SBC
$centralAdminCost = @(.029,.023,.020)
$equitySBCRate = .00005 # Memo only, included in costs.
$cashRetentionRate = .007 # Memo only, included in costs.
$marketingCost = @(.108,.083,.070) # group sales after separate shipment costs
$cashFloorRatios = @(.092,.082,.075)
$tradeRatios = @(-.154,-.127,-.118)
$settlementRatios = @(.0130,.0110,.0095)
$walletRatios = @(-.0070,-.0055,-.0045)
$longRunAllowance = @{A=.19; B=.19; C=.21; D=.20; E=.18; G=.22}
$fxTrappedG = @(.10,.45,.90,1.30,1.50,1.35,1.00,.65,.45,.40)
$taxEscrowG = @(.02,.07,.19,.16,.06,0,0,0,0,0)

# Restructuring waterfall: filed book amounts reclassified into mutually exclusive pools.
$resolution = @{
    Period=3; FreeLiquidity=8.126; RestrictedAndOtherLiquidity=15.264; TradeAndCardAR=9.639
    Inventory=1.028; NetLoans=13.040; FixedAssets=2.998; OtherRecoverable=1.642
    FreeLiquidityRecovery=.96; RestrictedRecovery=.97; ARRecovery=.82; InventoryRecovery=.55
    LoansRecovery=.62; FixedRecovery=.43; OtherRecovery=.35; Franchise=2.3; Costs=1.5
    OperatingLeaseBook=2.964; LeaseClaimFraction=.55; OtherLiabilities=46.090
}
