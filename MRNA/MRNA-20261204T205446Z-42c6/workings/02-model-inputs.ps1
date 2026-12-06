# USD millions except share prices, dose prices and thousand-dollar prices per course.
# Annual inputs are in December 4 valuation periods. The first year's revenue uses fiscal stubs.
$inputs = @{
    Treasury = [decimal] '.0508'
    ERP = [decimal] '.0462'
    Growth = [decimal] '.025'
    Shares = [decimal] '428.620975'
    SeptemberLiquidity = [decimal] 7976
    YearEndLiquidity = [decimal] 8200
    MinimumCash = [decimal] 500
    UnavailableCash = [decimal] 100
    ReportedEquity = [decimal] 6837
    ReportedDebt = [decimal] 3549
    Ares = [decimal] 600
    Notes = [decimal] 3000
    AresRate = [decimal] '.0848'
    AresDraw = [decimal] 400
    Fiscal25Sales = [decimal] 1944
    Fiscal26Growth = [decimal] '.20'
    NineMonth26Sales = [decimal] 1847
    Fiscal27Q1toQ3 = [decimal] 2100
    Fiscal27Q4 = [decimal] 750
    Q4Days = [decimal] 92
    ElapsedQ4Days = [decimal] 65
    OpeningNWC = [decimal] 145
    OpeningPPE = [decimal] 2036
    OpeningLicense = [decimal] 56
    OtherNetOperatingAssets = [decimal] 168
    FederalNOL = [decimal] 4100
    FederalCredits = [decimal] 300
    StateFiniteNOL = [decimal] 1700
    StateIndefiniteNOL = [decimal] 1600
    USShare = [decimal] '.75'
    FederalTax = [decimal] '.21'
    StateTax = [decimal] '.03'
    ForeignTax = [decimal] '.23'
    ForeignFloor = [decimal] 20
    FedNOLLimit = [decimal] '.80'
    StateNOLLimit = [decimal] '.60'
    CreditUseLimit = [decimal] '.75'
    VaccinePriceChange = [decimal] 0
    VaccineVolumeChange = [decimal] 0
    OncologyPrice = [decimal] 120
    OncologyUnitCost = [decimal] 36
    OncologyLaunchPremium = [decimal] 12
    MelanomaStartsShift = [decimal] 0
    LungStartsShift = [decimal] 0
    MatureRDChange = [decimal] 0
    MatureSGAChange = [decimal] 0
    VaccineUnitCostChange = [decimal] 0
    CapexChange = [decimal] 0
    WCChange = [decimal] 0
    LegalPayment = [decimal] 0
    RefiSpreadChange = [decimal] 0
    PreFadePeriod = 8
}

$portfolios = [ordered] @{
    A = @{
        Name = 'Melanoma Franchise'; Probability = [decimal] '.35'; RefiRate = [decimal] '.0675'; RefiPaydown = 0
        Doses = @(44,43,41,42,43,45,46,48,49,50)
        VaccinePrice = @(55,55,55,56,56,56,56,56,57,57)
        Ready = @(240,260,260,250,240,230,220,210,200,200)
        Other = @(112,120,130,135,150,155,160,170,175,180)
        Melanoma = @(0,3,6,11,16,18,20,21,21,22); Lung = @(0,0,0,0,0,0,0,0,0,0)
        VaccineUnit = @(13,13,13,13,13,13,13,13,13,13)
        VaccineFixed = @(180,180,170,160,155,145,140,135,135,140)
        RD = @(2700,2500,2180,1850,1550,1450,1380,1350,1400,1450)
        SGA = @(1000,1020,945,900,840,800,780,760,790,815)
        Capex = @(255,270,295,315,320,310,300,290,300,310)
        Rights = @(10,15,15,15,15,15,15,15,15,15)
        Retirements = @(0,0,0,0,0,0,0,0,0,0)
    }
    B = @{
        Name = 'Multi-Tumor Adoption'; Probability = [decimal] '.25'; RefiRate = [decimal] '.0625'; RefiPaydown = 0
        Doses = @(44,43,41,42,43,45,46,48,49,50)
        VaccinePrice = @(55,55,55,56,56,56,56,56,57,57)
        Ready = @(240,260,260,250,240,230,220,210,200,200)
        Other = @(112,120,130,135,150,155,160,170,175,180)
        Melanoma = @(0,3,7,13,18,20,21,22,22,22); Lung = @(0,0,0,6,25,48,70,90,99,102)
        VaccineUnit = @(13,13,13,13,13,13,13,13,13,13)
        VaccineFixed = @(180,180,170,160,155,145,140,135,135,140)
        RD = @(2700,2650,2580,2700,2800,2850,2900,2950,3080,3200)
        SGA = @(1000,1040,1120,1250,1450,1550,1690,1800,1910,2000)
        Capex = @(255,325,415,550,650,670,610,550,500,515)
        Rights = @(10,15,20,25,25,25,25,25,25,25)
        Retirements = @(0,0,0,0,0,0,0,0,0,0)
    }
    C = @{
        Name = 'Respiratory Diversification'; Probability = [decimal] '.20'; RefiRate = [decimal] '.0675'; RefiPaydown = 0
        Doses = @(44,49,52,61,65,69,72,77,80,82)
        VaccinePrice = @(55,55,54,55,56,55,55,55,55,55)
        Ready = @(240,270,270,270,250,240,230,220,210,200)
        Other = @(112,100,105,110,120,122,125,127,129,130)
        Melanoma = @(0,0,0,0,0,0,0,0,0,0); Lung = @(0,0,0,0,0,0,0,0,0,0)
        VaccineUnit = @(13,13,13,13,13,13,13,13,13,13)
        VaccineFixed = @(180,190,195,200,205,200,200,195,195,200)
        RD = @(2700,2200,1850,1650,1420,1350,1290,1250,1300,1350)
        SGA = @(1000,935,900,870,843,830,800,815,840,860)
        Capex = @(255,300,330,345,365,375,360,345,340,350)
        Rights = @(10,12,12,12,12,12,12,12,12,12)
        Retirements = @(0,0,0,0,0,0,0,0,0,0)
    }
    D = @{
        Name = 'Seasonal Runoff'; Probability = [decimal] '.15'; RefiRate = [decimal] '.0825'; RefiPaydown = 2700
        Doses = @(44,35,24,18,15,[decimal]'13.5',12,[decimal]'10.6',[decimal]'10.8',11)
        VaccinePrice = @(55,54,54,55,56,55,55,55,55,55)
        Ready = @(240,280,300,300,300,250,190,110,100,100)
        Other = @(112,100,110,110,120,110,105,100,100,100)
        Melanoma = @(0,0,0,0,0,0,0,0,0,0); Lung = @(0,0,0,0,0,0,0,0,0,0)
        VaccineUnit = @(13,14,15,15,15,15,15,15,15,15)
        VaccineFixed = @(180,170,140,105,90,80,70,65,65,65)
        RD = @(2700,1450,650,380,305,245,217,190,192,195)
        SGA = @(1000,760,470,310,250,228,215,201,205,208)
        Capex = @(255,165,105,80,75,70,65,65,66,68)
        Rights = @(10,5,5,4,4,4,4,4,4,4)
        Retirements = @(0,500,300,200,100,0,0,0,0,0)
    }
}

# Each endpoint replaces one input, shared wherever its economics apply.
$tests = @(
    @{ Key = 'VaccinePriceChange'; Low = -10; High = 9 }
    @{ Key = 'VaccineVolumeChange'; Low = -11; High = 12 }
    @{ Key = 'OncologyPrice'; Low = 75; High = 180 }
    @{ Key = 'OncologyUnitCost'; Low = 20; High = 55 }
    @{ Key = 'MelanomaStartsShift'; Low = -8; High = 10 }
    @{ Key = 'LungStartsShift'; Low = -37; High = 33 }
    @{ Key = 'MatureRDChange'; Low = -350; High = 450 }
    @{ Key = 'MatureSGAChange'; Low = -180; High = 200 }
    @{ Key = 'VaccineUnitCostChange'; Low = -4; High = 6 }
    @{ Key = 'CapexChange'; Low = -85; High = 130 }
    @{ Key = 'WCChange'; Low = [decimal]'-.05'; High = [decimal]'.065' }
    @{ Key = 'Growth'; Low = [decimal]'.018'; High = [decimal]'.032' }
    @{ Key = 'FederalNOL'; Low = 2500; High = 5500 }
    @{ Key = 'LegalPayment'; Low = 0; High = 1300 }
    @{ Key = 'YearEndLiquidity'; Low = 8100; High = 8300 }
    @{ Key = 'UnavailableCash'; Low = 0; High = 300 }
    @{ Key = 'RefiSpreadChange'; Low = [decimal]'-.01'; High = [decimal]'.025' }
)
