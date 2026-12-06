# Dollars are millions, except ASP and unit costs in thousands. Rates are decimal strings.
$assumptions = [ordered]@{
    Treasury = '0.0508'; ERP = '0.0462'; Growth = '0.025'; Shares = '237.900239'
    Tax = '0.255'; MoatReturn = '0.125'; OperatingCash = '850'
    Q4WipRelease = '800'; Q4DepositIncrease = '280'; Q4NetIncome = '340'
    Q4Capex = '62'; Q4DA = '42'; Q4Dividends = '119'; Q4Buybacks = '250'
    OctoberNotes = '600'; RevolverRepaid = '600'; TermDraw = '40'; NoteIssueCosts = '5.5'
    PublicTech = '58.693'; PrivateTech = '72.657'; OtherSecurities = '38.804'
    PrivateRecovery = '0.50'; SecurityTaxReserve = '0.10'
    Absorption = '1'; Pricing = '1'; BuildCost = '1'; LotCost = '1'; DepositDays = '1'
    WipDays = '1'; Selling = '1'; Capture = '0.83'; GainOnSale = '0.029'
    Capex = '0.0053'; DA = '0.0045'; DealSpend = '1'; DebtRate = '0.058'
    DealCostRate = '0.10'; RecoveryWip = '0.50'; RecoveryDeposits = '0.05'
    SellingErosion = '1.04'; DistressDrawUsed = '1100'
}

$august = [ordered]@{
    Debt='4297.251'; Common='21558.959'; Minority='137.461'; HomeCash='1150.115'
    VIECash='29.600'; Wip='10670.269'; Land='865.134'; ControlInventory='1408.036'
    ControlLiability='1250.439'; Deposits='7327.193'; Receivables='924.858'
    PayablesOther='4244.909'; FinanceAssets='2770.652'; FinanceLiab='1720.568'
    MultifamilyAssets='815.039'; MultifamilyLiab='76.247'; OtherAssets='696.200'
    OtherLiab='92.391'; PPE='642.838'; Assets='33378.225'; Liabilities='11681.805'
    Goodwill='3442.359'; LeaseAsset='237.998'; LeaseLiability='236.991'; RestrictedHomeCash='34.093'
    RestrictedFinanceCash='38.346'
    NonrecourseNotes='6.9'; NonrecourseVIELiabilities='920.8'
    VIEControl='951.6'; VIEWip='16.4'; VIELand='258.9'; VIEDeposits='108.5'; VIEMultifamily='23.9'
}
$season = [ordered]@{
    NineMonthDeliveries = 58222; Q4Orders = 20000; Q4Deliveries = 22500; Q4ASP = 375
    AugustBacklog = 16857; AugustCommunities = 1713; JVShare = '0.003'
}
$regions = @(
    @{Name='East'; Mix='0.239'; Price='1.005'; Cost='1.00'}
    @{Name='Central'; Mix='0.236'; Price='0.970'; Cost='0.96'}
    @{Name='South Central'; Mix='0.297'; Price='0.621'; Cost='0.68'}
    @{Name='West'; Mix='0.228'; Price='1.540'; Cost='1.46'}
)
$narrow = [ordered]@{
    Eligible = '0.83'; ExternalOriginations = '0.04'; LoanToPrice = '0.85'
    TitlePerClose = '1.07'; TitlePrice = '3.3'; TitleCost = '1.74'
    MortgageCost = '0.010'; FinanceFixedCost = '105'; MortgageHoldDays = '35'
    WarehouseAdvance = '0.82'; LoanCarry = '0.059'; WarehouseCost = '0.068'
    CommercialProduction = '1050'; CommercialYield = '0.038'; CommercialCost = '0.62'
    MortgageOtherCapitalFixed = '350'; MortgageOtherCapitalRate = '0.020'
    SellingVariable = '0.042'; CorporateVariable = '0.0065'; CorporateFixed = '270'
    SBC = '0.0043'; FoundationPerHome = '1'; OtherBaseLoss = '46'
    MFUnitPrice = '220'; MFManageFeeRate = '0.055'; MFRentExpense = '0.67'
    MFManagementExpense = '0.74'; MFFixed = '24'; MFCapitalRate = '1.50'
    MFOperatingBase = '300'; OtherNet = '430'; Nci = '0.013'
    HBReceivables = '0.031'; HBPayables = '0.130'; ControlNetRatio = '0.0051'
    WipExpenseFraction = '0.93'; DiscountFadeYear = 8
}
$incomeTaxCredit = 20, 19, 20, 23, 20, 18, 18, 18, 18, 18
$taxLossUse = 15, 12, 6, 0, 0, 0, 0, 0, 0, 0

# Each ten-element series represents fiscal 2027 through fiscal 2036.
$plans = [ordered]@{
    A = @{
        Name='Lot Access Holds'; Probability='0.55'; Moat=$true
        Community=1720,1750,1790,1820,1770,1780,1850,1900,1940,1950
        Pace='3.78','3.94','4.16','4.30','3.29','3.72','4.15','4.25','4.27','4.30'
        BacklogMonths='2.30','2.32','2.35','2.30','1.95','2.12','2.25','2.30','2.32','2.34'
        ListPrice=421,428,448,483,470,473,480,490,500,514
        Incentive=52,47,39,32,60,43,34,30,29,29
        BuildRate=80,81,82,83,83,85,87,89,91,93
        Site=101,104,109,120,112,118,125,131,137,143
        Fee=12,12,12,12,14,13,13,13,13,13
        OtherUnit=38,39,40,42,43,43,44,45,46,49
        SellingFixed=1280,1300,1320,1340,1350,1370,1400,1430,1460,1500
        Days=143,138,135,134,150,141,136,135,135,134
        LandMonths='1.05','1.05','1.02','1.02','1.05','1.03','1.00','1.00','1.00','1.00'
        SitesPerCommunity=261,255,248,240,234,231,229,227,226,225
        DepositPerSite='15.7','15.9','16.2','16.6','15.9','16.2','16.5','17.0','17.4','17.8'
        MFSales=850,900,1000,1250,750,1025,1300,1500,1600,1650
        Deals=0,0,0,0,0,0,0,0,0,0
        LandRevenue=145,149,153,160,190,157,160,165,170,174
        JVCash=42,45,47,49,30,37,48,51,53,55
        SouthShift='0'
    }
    B = @{
        Name='Lot Advantage Erodes'; Probability='0.30'; Moat=$false
        Community=1720,1700,1650,1580,1500,1500,1500,1505,1515,1525
        Pace='3.78','3.70','3.75','3.88','3.20','3.45','3.75','4.03','4.13','4.17'
        BacklogMonths='2.30','2.25','2.23','2.20','1.85','1.98','2.12','2.22','2.25','2.28'
        ListPrice=421,427,445,466,453,452,463,478,486,494
        Incentive=52,53,50,46,66,54,47,40,37,34
        BuildRate=80,81,83,84,84,85,87,89,91,92
        Site=101,104,108,115,105,107,111,117,121,126
        Fee=12,13,14,15,16,15,15,15,15,15
        OtherUnit=38,40,42,44,46,45,45,46,47,48
        SellingFixed=1280,1280,1270,1230,1180,1175,1170,1175,1190,1200
        Days=143,144,149,153,166,159,152,148,146,145
        LandMonths='1.05','1.20','1.45','1.75','2.35','2.38','2.40','2.40','2.40','2.40'
        SitesPerCommunity=261,257,250,241,227,222,219,216,214,212
        DepositPerSite='15.7','16.2','16.5','16.9','16.6','17.0','17.2','17.6','18.0','18.3'
        MFSales=850,850,900,1000,625,775,850,1000,1050,1100
        Deals=0,0,0,0,0,0,0,0,0,0
        LandRevenue=145,150,168,184,229,168,148,144,145,149
        JVCash=42,40,34,29,15,23,30,35,37,38
        SouthShift='0'
    }
    C = @{
        Name='Acquisition-Led Expansion'; Probability='0.10'; Moat=$true
        Community=1720,1790,1870,1975,2010,2080,2150,2260,2320,2350
        Pace='3.78','3.97','4.25','4.39','3.32','3.75','4.15','4.36','4.41','4.46'
        BacklogMonths='2.30','2.34','2.37','2.35','2.00','2.14','2.26','2.32','2.35','2.35'
        ListPrice=421,429,446,481,470,476,490,505,516,525
        Incentive=52,47,36,31,65,47,39,35,32,32
        BuildRate=80,81,82,83,83,84,86,88,90,92
        Site=101,103,108,118,109,115,123,130,137,145
        Fee=12,12,13,13,14,14,13,13,13,13
        OtherUnit=38,39,40,42,43,43,44,45,46,48
        SellingFixed=1280,1340,1400,1460,1490,1540,1600,1670,1730,1780
        Days=143,143,143,139,150,143,139,136,135,134
        LandMonths='1.05','1.08','1.12','1.17','1.18','1.18','1.15','1.13','1.12','1.12'
        SitesPerCommunity=261,255,249,242,237,233,230,227,226,225
        DepositPerSite='15.7','15.8','16.1','16.5','16.1','16.4','16.8','17.2','17.6','18.0'
        MFSales=850,925,1150,1400,850,1200,1550,1850,1930,2000
        Deals=0,350,500,500,300,500,450,350,250,125
        LandRevenue=145,150,160,180,230,185,190,199,205,210
        JVCash=42,47,49,53,32,45,55,58,62,65
        SouthShift='0.04'
    }
}

# Evidence-based screening bounds. The same setting affects all applicable paths once.
$ranges = @(
    @{Key='Pricing'; Low='0.96'; High='1.025'; Driver='Net realized home price from P3'}
    @{Key='LotCost'; Low='0.93'; High='1.08'; Driver='Developed lot and option fee from P3'}
    @{Key='BuildCost'; Low='0.95'; High='1.055'; Driver='Construction cost per square foot from P3'}
    @{Key='Absorption'; Low='0.92'; High='1.075'; Driver='Net orders per community from P3'}
    @{Key='Growth'; Low='0.0175'; High='0.0325'; Driver='Terminal annual nominal growth'}
    @{Key='WipDays'; Low='0.89'; High='1.15'; Driver='Effective construction inventory days from P3'}
    @{Key='DepositDays'; Low='0.85'; High='1.18'; Driver='Rolling option deposit requirement from P3'}
    @{Key='Selling'; Low='0.94'; High='1.08'; Driver='Regional selling expense from P3'}
    @{Key='MoatReturn'; Low='0.105'; High='0.15'; Driver='Terminal incremental return with moat'}
    @{Key='Tax'; Low='0.237'; High='0.267'; Driver='Cash tax rate before scoped credits'}
    @{Key='Capex'; Low='0.0039'; High='0.0066'; Driver='Ongoing PP&E capex to revenue'}
    @{Key='DA'; Low='0.0037'; High='0.0052'; Driver='Ongoing D&A to revenue'}
    @{Key='DebtRate'; Low='0.051'; High='0.067'; Driver='Corporate refinance interest'}
    @{Key='Capture'; Low='0.76'; High='0.87'; Driver='Mortgage capture'}
    @{Key='GainOnSale'; Low='0.024'; High='0.034'; Driver='Mortgage revenue yield'}
    @{Key='DealSpend'; Low='0.72'; High='1.55'; Driver='Acquisition consideration in C'}
    @{Key='Q4WipRelease'; Low='300'; High='1250'; Driver='Pre-valuation fourth-quarter inventory release'}
    @{Key='OperatingCash'; Low='600'; High='1150'; Driver='Minimum unrestricted operating cash'}
    @{Key='RecoveryWip'; Low='0.41'; High='0.60'; Driver='Stressed WIP gross recovery'}
    @{Key='RecoveryDeposits'; Low='0.02'; High='0.17'; Driver='Stressed deposit recovery'}
)
