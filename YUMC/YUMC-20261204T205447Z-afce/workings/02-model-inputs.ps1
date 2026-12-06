# Editable inputs. Money is USD millions except unit sales/prices and per-share values.
$Rates = @{ Treasury = [decimal]'0.0508'; ERP = [decimal]'0.0462'; Growth = [decimal]'0.025' }
$Shares = [decimal]'335.321733'
$StartDate = [datetime]'2026-12-04'
$Latest = @{
    Cash = 535; ShortDeposits = 1132; LongDeposits = 670; PpAndE = 2660
    Receivables = 117; Inventory = 434; Prepaid = 390; InterestReceivable = 14
    PayablesAndAccruals = 2234; CurrentRent = 425; CurrentFinanceLease = 6
    CapexAccrual = 133; CurrentDividendPayable = 84
    Debt = 1549; FinanceLeases = 53; BookEquity = 6096; MinorityBook = 735
    Investments = 390; RestrictedDeposit = 21
}
$CashBridge = @{
    MinOperatingCash = 350; PostSeptemberBuybacks = 200; DecemberDividend = 98
    SeptemberDividendPaid = 84; InvestmentRecovery = 247; RemittanceRate = [decimal]'0.04'
}
# Historical invested capital is book equity including minorities plus finance debt
# less nonoperating cash/deposits and unconsolidated investments.
$History = @{
    Fy24 = @{ Equity=6427; Debt=181; DividendPayable=40; CashAndDeposits=2932; OperatingAndRestricted=410; Investments=368 }
    Fy25 = @{ Equity=6099; Debt=87; DividendPayable=51; CashAndDeposits=2062; OperatingAndRestricted=413; Investments=387; Ebit=1290 }
    TtmEbit = 1433
}
# Forecast Q4 2026 is independent of TTM. 9M as filed, Q4 judgment.
$NineMonths = @{ K=7388; P=1913; O=168; Corp=417; Ebit=1246; Capex=417; DA=358 }
$Q4 = @{
    K=2280; P=575; O=60; Corp=125; KProfit=226; PProfit=40; OProfit=0; CorpProfit=-48
    Capex=233; DA=120; WC=85; Other=10; CashInterest=8
}
$Year26Stores = @{ K=14750; P=4840; O=960; A=0; FK=[decimal]'0.19'; FP=[decimal]'0.14' }
# Starting observed-cost proportions before adjustments. Occupancy excludes master royalty.
$Economics = @{
    K = @{ T=[decimal]'152.64'; Ticket=([decimal]36/[decimal]'6.7050'); Food=[decimal]'0.309'; Labor=[decimal]'0.268'; Occ=[decimal]'0.210'; GA=[decimal]'0.027'; FranchiseFee=[decimal]'0.073'; DirectSupply=[decimal]'0.045'; Build=([decimal]'1.1'/[decimal]'6.7050') }
    P = @{ T=[decimal]'63.40'; Ticket=([decimal]65/[decimal]'6.7050'); Food=[decimal]'0.340'; Labor=[decimal]'0.273'; Occ=[decimal]'0.221'; GA=[decimal]'0.043'; FranchiseFee=[decimal]'0.060'; DirectSupply=[decimal]'0.037'; Build=([decimal]'.8'/[decimal]'6.7050') }
    A = @{ T=135; Ticket=[decimal]'4.30'; Food=[decimal]'0.321'; Labor=[decimal]'0.278'; Occ=[decimal]'0.260'; GA=[decimal]'0.035'; FranchiseFee=[decimal]'0.040'; DirectSupply=[decimal]'0.029'; Build=[decimal]'0.145' }
    FranchiseVolume = [decimal]'0.60'; RoyaltyK = [decimal]'0.030'
    DirectSupplyMargin = [decimal]'0.05'; CorpSupplyMargin = [decimal]'0.02'; CorpSupply = [decimal]'0.365'; OtherFranchiseServices = [decimal]'0.020'
    OtherOwnedFraction = [decimal]'0.23'; OtherCompanyAuv = [decimal]'0.24'
    OtherFranchiseAndRetailPerUnit = [decimal]'0.150'; OtherMargin = [decimal]'0.01'
    CorpNetGandA = 178; CorpGrowthElasticity = [decimal]'0.54'
    RentFixedK = [decimal]'0.09'; RentFixedP = [decimal]'0.105'
    KClosure = [decimal]'0.025'; PClosure = [decimal]'0.038'
    CorpCapexSystemRatio = [decimal]'0.0065'; LeaseDepositsPerOwnedSite = [decimal]'0.007'
    Tax = [decimal]'0.27'; Nci = [decimal]'0.0725'; BorrowRate = [decimal]'0.028'
    PayrollFade = [decimal]'0'; FoodFade = [decimal]'0'; OccupancyFade = [decimal]'0'
    MaintainCapex = [decimal]'0.020'; NetWC = [decimal]'-0.040'
    DABeginningCapital = [decimal]'0.170'; DACurrentCapex = [decimal]'0.06'
    AuvDelta = [decimal]'-.003'; NewVenueFactor = [decimal]'1'
    FranchiseMixDelta = [decimal]'0'; BuildCostFactor = [decimal]'1'; ReturnScale = [decimal]'1'
}
# ReturnR is the incremental return benchmark with structural economics, or base r.
# Store arrays are fiscal year-end values 2027 through 2036. Growth inputs are annual
# percentage changes of orders per trading unit and realized midpoint ticket (USD).
$Cases = [ordered]@{
    G1 = @{
        Name='Chain Conversion'; Probability=[decimal]'0.50'; Target5=19200; Target10=25600; ReturnR=[decimal]'0.14'
        K=@(16700,18500,20350,22200,23900,25450,26900,28200,28980,29650)
        P=@(5650,6480,7300,8090,8830,9540,10200,10720,11100,11440)
        O=@(1000,1040,1080,1120,1160,1200,1240,1280,1320,1360)
        KTraffic=@('.004','.006','.006','.006','.005','.005','.004','.004','.004','.004')
        KTicket=@('-.006','.002','.004','.006','.008','.009','.01','.01','.01','.01')
        PTraffic=@('.012','.012','.011','.010','.008','.007','.006','.006','.006','.006')
        PTicket=@('-.018','-.005','.002','.006','.009','.010','.01','.01','.01','.01')
        FK=@('.225','.253','.275','.292','.307','.319','.330','.339','.347','.354')
        FP=@('.181','.212','.239','.261','.282','.299','.312','.322','.332','.339')
        CostK=@('-.002','-.007','-.010','-.013','-.014','-.014','-.011','-.008','-.006','-.004')
        CostP=@('-.002','-.008','-.012','-.015','-.017','-.017','-.014','-.010','-.007','-.005')
    }
    G2 = @{
        Name='Additional Occasions'; Probability=[decimal]'0.15'; Target5=21900; Target10=33600; ReturnR=[decimal]'0.14'
        K=@(16800,19050,21400,23700,25900,28000,30000,32000,32850,33600)
        P=@(5700,6580,7540,8580,9580,10600,11600,12500,13000,13400)
        O=@(1020,1080,1140,1200,1270,1350,1430,1520,1600,1670)
        KTraffic=@('.009','.022','.025','.024','.023','.021','.018','.014','.01','.008')
        KTicket=@('-.008','-.008','-.006','-.003','.001','.004','.006','.008','.009','.009')
        PTraffic=@('.018','.031','.032','.027','.024','.021','.018','.016','.013','.009')
        PTicket=@('-.022','-.012','-.008','-.004','.000','.003','.005','.008','.009','.009')
        FK=@('.225','.254','.278','.297','.313','.327','.338','.348','.357','.365')
        FP=@('.183','.214','.242','.265','.285','.301','.315','.327','.338','.348')
        CostK=@('-.002','-.011','-.019','-.024','-.027','-.027','-.025','-.021','-.018','-.016')
        CostP=@('-.002','-.012','-.019','-.026','-.029','-.031','-.028','-.023','-.019','-.016')
    }
    G3 = @{
        Name='Competitive Convergence'; Probability=[decimal]'0.25'; Target5=13600; Target10=14500; ReturnR=[decimal]'0.115'
        K=@(16300,17600,18500,19200,19800,20200,20600,21000,21400,21800)
        P=@(5520,6100,6580,6990,7310,7520,7740,7950,8150,8350)
        O=@(970,980,990,1000,1010,1020,1030,1040,1050,1060)
        KTraffic=@('-.006','-.010','-.010','-.008','-.004','-.002','.001','.002','.003','.003')
        KTicket=@('-.025','-.030','-.028','-.023','-.016','-.010','-.003','.003','.006','.008')
        PTraffic=@('.000','-.009','-.010','-.007','-.004','-.005','-.002','.001','.002','.003')
        PTicket=@('-.025','-.029','-.026','-.020','-.015','-.010','-.002','.003','.006','.008')
        FK=@('.217','.243','.263','.278','.291','.305','.318','.330','.340','.349')
        FP=@('.173','.204','.228','.248','.264','.280','.292','.303','.315','.325')
        CostK=@('.009','.021','.033','.041','.042','.039','.036','.034','.032','.031')
        CostP=@('.009','.019','.030','.037','.040','.037','.034','.032','.030','.029')
    }
    G4 = @{
        Name='KFC Rights Loss'; Probability=[decimal]'0.04'; Target5=6900; Target10=9400; ReturnR=[decimal]'0.12'
        K=@(16700,9500,0,0,0,0,0,0,0,0)
        P=@(5650,6350,7010,7550,8050,8540,9050,9520,9800,10050)
        O=@(1000,1035,1060,1080,1100,1120,1140,1160,1180,1200)
        A=@(0,2200,4000,4800,5300,5680,6000,6320,6490,6650)
        KTraffic=@('.004','-.04','-.07','0','0','0','0','0','0','0')
        KTicket=@('-.006','-.03','-.04','0','0','0','0','0','0','0')
        PTraffic=@('.012','.004','-.005','.002','.005','.006','.006','.006','.006','.006')
        PTicket=@('-.018','-.009','-.004','.004','.007','.009','.010','.010','.011','.011')
        FK=@('.225','.25','.25','.25','.25','.25','.25','.25','.25','.25')
        FP=@('.181','.205','.223','.241','.257','.272','.285','.298','.308','.318')
        CostK=@('-.002','.020','.034','0','0','0','0','0','0','0')
        CostP=@('-.002','.008','.014','.006','.001','-.002','-.005','-.007','-.007','-.006')
        DisposalPeriod=3; FixedAssetsSold=810; OtherAssetsSold=1810; NciBookSold=420
        Proceeds=1900; Relaunch=@(0,80,125,55,20,0,0,0,0,0); NetFinancingRepayment=525
    }
    G5 = @{ Name='Tax Assessment'; Probability=[decimal]'0.05'; Target5=19200; Target10=25600; ReturnR=[decimal]'0.14'; TaxCharge=650; PaymentYear=2 }
    D1 = @{ Name='Creditor Restructuring'; Probability=[decimal]'0.01'; RecoveryYear=1 }
}
$Recovery = @{
    CashAndDeposits=2337; CashRecovery=[decimal]'0.65'; OtherInvestments=390; InvestmentRecovery=[decimal]'0.55'
    OperatingCurrent=941; CurrentRecovery=[decimal]'0.55'; Fixed=2660; FixedRecovery=[decimal]'0.32'
    Trademarks=1416; BrandRecovery=[decimal]'0.26'; Other=379; OtherRecovery=[decimal]'0.30'
    Debt=1602; TradeAndOtherClaims=1949; LeaseAndExitClaims=720; ProcessCosts=200; TaxAndPriority=280
}
# One-at-a-time screen. Brackets reflect comparable costs, operating history
# and disclosed contract or guidance limits, without probability changes.
$Ranges = [ordered]@{
    Growth=@('.018','.033'); AuvDelta=@('-.012','.012'); NewVenueFactor=@('.89','1.13')
    PayrollFade=@('-.013','.015'); OccupancyFade=@('-.008','.011'); FoodFade=@('-.009','.011')
    MaintainCapex=@('.014','.027'); ReturnScale=@('.65','1.5'); Tax=@('.25','.30')
    NetWC=@('-.075','-.015'); FranchiseMixDelta=@('-.04','.06'); BuildCostFactor=@('.82','1.24')
    CorpSupply=@('.33','.41'); FranchiseVolume=@('.50','.67'); BorrowRate=@('.021','.04'); Nci=@('.055','.10')
    MinOperatingCash=@('250','550'); InvestmentRecovery=@('170','320')
    BridgeBuybacks=@('165','235'); G4Proceeds=@('500','3000'); G5Charge=@('200','1200')
    CorpCapexSystemRatio=@('.0045','.0090'); DABeginningCapital=@('.146','.196')
}

