$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$equityPremium = [decimal]0.0462
$terminalGrowth = 0.0325
$shares = 1487.1
$basicSharesForDividend = 1486.8
$dividendAlreadyEx = 0.41
$preferredPrincipal = 0.3
$preferredDividend = 0.03
$cashAndInvestments = 7088.0
$minimumCash = 2000.0
$ringFencedCash = 0.0 # No separately quantified restricted or trapped balance was disclosed.
$cashToRevenue = 0.045
$openingDebt = 6863.0
$openingCommonEquity = 15557.0
$opening = @{
    AR=5902.0; Inventory=7473.0; Prepaid=2451.0; AP=3184.0; Accrual=5516.0
    TaxPayable=205.0; PPE=4744.0; ROU=2803.0; Lease=3026.0
    OtherAssets=6417.0; OtherLiabilities=2527.0
}

# Segment order: North America, EMEA, Greater China, APLA, Converse, Global Brand, Corporate.
# Sources: FY2026 Form 10-K Note 15, FY2026 Q3 8-K, and FY2027 Q2 8-K segment exhibits.
$segmentNames = @('NA','EMEA','China','APLA','Converse','Brand','Corp')
$fy26 = @(20511,12572,5847,6243,1174,49,2)
$fy26H1 = @(10653,6723,2935,3157,666,18,-5)
$fy27H1 = @(10337,6151,2194,3077,481,12,-16)
$fy26Q3 = @(5026,2874,1615,1490,264,7,3)
$fy27H2Growth = @(-.060,-.090,-.230,-.010,-.250,-.250,0)
$fy27CorporateH2 = -4.0
$fy27GuideMargin = 0.06
$fy27H1OperatingIncome = 1708.0
$fy27H2GrossMargin = .397
$fy27H2DemandRatio = .105
$daysIntoDecember = 19.0
$daysQuarter27 = 90.0
$daysQuarter28 = 91.0

# Initial net USD price per equivalent unit, wholesale and direct. Volume is an index proxy.
$wholesalePrice = @(58,56,55,49,34)
$directPrice = @(95,91,85,76,60)
$directSalesH127 = @(4150,1974,1084,1155,168)
$baseDirectShare = @(.397,.317,.495,.369,.350)
$launchGrossBeforePace = @(.416,.404,.440,.411,.405)
$launchLocalDemand = @(.084,.100,.081,.068,.082)
$launchOverhead = @(2030,1430,800,780,320,2890,1760)
$launchCentralDemand = @(720,15)
$launchBrandCogs = 620.0
$launchCorporateCogs = -40.0
$fixedCostInflation = .024
$localVariableOverhead = .60
$brandVariableOverhead = .46
$corpVariableOverhead = .32
$openingInventoryWeights = @(3320,2253,793,964,171,166,-166)
$initialDAWeights = @(145,153,44,54,8,231,112)
$tradeDays = @(76,80,75,83,72)
$inventoryDays = @(104,120,107,112,122)
$payableDays = @(53,59,57,61,50)
$otherCapitalWeights = @(.16,.12,.06,.10,.02,.33,.21)
$depreciationRate = .151
$cycleRevenueFactor = .87
$cyclePriceFactor = .97
$cycleGrossCharge = @(0,0,0,0,0,0,.032,.010,0,0)
$cycleInventoryExtraDays = @(0,0,0,0,0,0,20,8,0,0)
$paceFraction = @(0,.08,.22,.57,.86,1,1,1,1,1)
$paceCash = @(260,160,200,210,120,0,0,0,0,0)
$legalCash = @(0,300,0,0,0,0,0,0,0,0) # Unprovided residual claim scenario, no assumed tax shield.
$fixedContractReserve = 0.0

# Ordered case inputs. Revenue milestones are USD millions. Rates are decimals.
# EarlyTiming sets the fraction of P1-to-P5 unit change reached in P2, P3 and P4.
$cases = [ordered]@{
    A = @{
        Name='Performance Rebuild'; Probability=[decimal]0.45
        H128=@(.005,-.025,-.095,.015,-.080,-.015,.0); Asp1to5=.013; Asp5to10=.018; Dtc10=@(.42,.34,.46,.39,.37)
        P5=@(20800,12400,4900,6900,950,50,0); P10=@(25700,15400,6300,9380,1150,70,0)
        EarlyTiming=@(.03,.25,.59); P6Fraction=.23; P10Growth=@(.036,.037,.04,.044,.032,.04,0)
        FY28StubMargins=@(.414,.105,.237)
        Gross10=@(.441,.429,.448,.429,.435); Demand10=@(.086,.102,.085,.071,.084)
        Overhead10=@(1.04,1.045,1.00,1.05,.98,1.09,1.035); Pace=2000; GrowthSpend=660
        WC=@(.97,.95,1.00); Capex=@(.016,.017,.019,.022,.023,.024,.019,.023,.027,.028); OtherRate=.0020
        Tax=@(.245,.235,.225,.220,.225,.247,.252,.252,.252,.252); TaxUse=@(0,0,10,15,15,0,0,0,0,0)
        DebtRate=@(.039,.043,.045,.047,.049,.05,.051,.052,.053,.054)
    }
    B = @{
        Name='Training Category Breakout'; Probability=[decimal]0.20
        H128=@(.018,-.009,-.080,.025,-.075,.00,.0); Asp1to5=.019; Asp5to10=.024; Dtc10=@(.46,.39,.49,.43,.40)
        P5=@(22900,13700,5200,7110,1020,70,0); P10=@(32700,20200,7700,12000,1320,80,0)
        EarlyTiming=@(.07,.31,.62); P6Fraction=.36; P10Growth=@(.043,.045,.046,.049,.035,.04,0)
        FY28StubMargins=@(.418,.106,.237)
        Gross10=@(.460,.449,.455,.446,.444); Demand10=@(.093,.107,.089,.076,.089)
        Overhead10=@(1.09,1.10,1.03,1.09,1.00,1.17,1.08); Pace=2250; GrowthSpend=1225
        WC=@(.94,1.02,1.00); Capex=@(.018,.020,.023,.027,.030,.032,.025,.031,.034,.034); OtherRate=.0032
        Tax=@(.244,.235,.225,.218,.224,.245,.248,.248,.248,.248); TaxUse=@(0,0,10,15,15,0,0,0,0,0)
        DebtRate=@(.039,.042,.044,.046,.048,.049,.050,.051,.052,.053)
    }
    C = @{
        Name='Lifestyle Premium Erosion'; Probability=[decimal]0.25
        H128=@(-.052,-.070,-.110,-.033,-.160,-.070,0); Asp1to5=-.007; Asp5to10=.011; Dtc10=@(.34,.30,.42,.32,.27)
        P5=@(17800,10900,3800,5900,560,40,0); P10=@(19500,12000,4000,6850,600,50,0)
        EarlyTiming=@(.43,.72,.90); P6Fraction=.20; P10Growth=@(.025,.026,.021,.030,.02,.03,0)
        FY28StubMargins=@(.399,.104,.245)
        Gross10=@(.397,.397,.411,.400,.393); Demand10=@(.077,.092,.075,.063,.066)
        Overhead10=@(.90,.92,.91,.92,.83,.92,.91); Pace=1450; GrowthSpend=315
        WC=@(.99,.96,.96); Capex=@(.014,.013,.014,.016,.018,.020,.016,.020,.023,.025); OtherRate=.0015
        Tax=@(.259,.259,.248,.246,.248,.266,.275,.27,.265,.265); TaxUse=@(0,0,5,5,5,0,0,0,0,0)
        DebtRate=@(.039,.046,.052,.057,.060,.061,.064,.064,.063,.062)
    }
    D = @{
        Name='China Access Break'; Probability=[decimal]0.09
        H128=@(.000,-.025,-.300,.018,-.095,-.030,0); Asp1to5=.010; Asp5to10=.016; Dtc10=@(.42,.35,.58,.39,.34)
        P5=@(20200,12100,2000,6820,830,50,0); P10=@(22900,14300,1600,9260,880,60,0)
        EarlyTiming=@(.25,.54,.78); P6Fraction=.22; P10Growth=@(.032,.036,.0,.041,.025,.04,0)
        FY28StubMargins=@(.404,.105,.244)
        Gross10=@(.430,.424,.392,.429,.420); Demand10=@(.085,.101,.067,.070,.077)
        Overhead10=@(1.03,1.04,.67,1.04,.91,1.04,1.00); Pace=1650; GrowthSpend=510
        WC=@(.98,.97,.99); Capex=@(.015,.014,.017,.020,.021,.022,.018,.022,.026,.027); OtherRate=.0019
        Tax=@(.268,.271,.258,.251,.248,.270,.272,.270,.266,.266); TaxUse=@(0,0,5,5,5,0,0,0,0,0)
        DebtRate=@(.039,.045,.049,.053,.055,.056,.058,.058,.057,.057)
    }
}
$default = @{
    Name='Creditor Restructuring'; Probability=[decimal]0.01; Period=4
    Cash=800.0; Receivables=4500.0; ARRecovery=.73; Inventory=6800.0; InventoryRecovery=.42
    PPE=3800.0; PPERecovery=.45; RecoverableOther=350.0
    LicensedNetSales=19000.0; NetRoyalty=.035; RoyaltyTax=.25; RoyaltyYears=9
    FaceDebt=7000.0; DebtDraw=1700.0; TradeEmployeeTaxClaims=6300.0; LeaseDamageClaims=1450.0
    FeesAndWindDown=900.0
}


