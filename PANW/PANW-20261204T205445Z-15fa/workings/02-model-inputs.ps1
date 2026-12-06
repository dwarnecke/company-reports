# Dollars and shares in millions. All rates are decimals.
$config = [ordered]@{
    Treasury = [decimal]0.0508
    ERP = [decimal]0.0462
    G = [decimal]0.035
    Shares = [decimal]838
    MinimumCash = [decimal]900
    TrappedCash = [decimal]0
    OpeningFaceDebt = [decimal]1097
    NoteFairValue = [decimal]1930
    CappedCall = [decimal]169
    LitigationClaim = [decimal]153
    QRadarClaim = [decimal]144
    FirstCoupon = [decimal]0.0525
    RefiCoupon = [decimal]0.0625
    OpeningAssets = [decimal]49110
    OpeningLiabilities = [decimal]20445
    OpeningLiquidAssets = [decimal]9135
    OpeningAR = [decimal]2045
    OpeningFinanceAR = [decimal]1397
    OpeningCommissions = [decimal]1161
    OpeningPrepaid = [decimal]1031
    OpeningAccruals = [decimal]1533
    OpeningDeferredRevenue = [decimal]14589
    OpeningPPEAndSoftware = [decimal]882
    OpeningIntangible = [decimal]6869
    OpeningGoodwill = [decimal]22559
    OpeningOtherOA = [decimal]3862
    OpeningOtherOL = [decimal]2096
    CashTax = [decimal]0.255
    TaxCreditBudget = [decimal]360
    FY27Q1 = [decimal]3445
    FY27GuidanceMid = [decimal]14545
    ElapsedStubDays = [decimal]34
    Q2Days = [decimal]92
    LaunchSales = [decimal]110
    ComputeBreakoutSales = [decimal]270
    AppliedCost = [decimal]4500
    AppliedCash = [decimal]250
    AppliedPrepaid = [decimal]250
    AppliedIntangible = [decimal]750
    RegularIntangibleFraction = [decimal]0.35
    RegularIntangibleLife = 7
    ExistingAmort = @(1080,978,908,825,672,510,445,370,305,245,200,150,100,55,26)
    DailySwingCash = [decimal]0
    DefaultYear = 4
    DefaultAssets = @(2000,1200,4100)
    DefaultClaims = @(1100,4800,2000)
}

# Category order matters for the fiscal stub and the scenario matrices.
# Signed price is the initial net price or mix change at P2. Maturity is 0% nominal except usage,
# where deflation is offset by an equal improvement in measured paid coverage in the terminal fade.
$categories = @(
    @{Name='Firewall';    FY27Rest=1640; Q1FY28=550;  Q2FY27=540; Q2FY28Growth=0.08; StartingCOGS=0.30; HistoricBase=2050}
    @{Name='Attach';      FY27Rest=3760; Q1FY28=1290; Q2FY27=1200;Q2FY28Growth=0.10; StartingCOGS=0.15; HistoricBase=4720}
    @{Name='SASE';        FY27Rest=1750; Q1FY28=690;  Q2FY27=570; Q2FY28Growth=0.29; StartingCOGS=0.27; HistoricBase=2220}
    @{Name='AI Security'; FY27Rest=300;  Q1FY28=130;  Q2FY27=80;  Q2FY28Growth=0.65; StartingCOGS=0.36; HistoricBase=350}
    @{Name='Cortex SOC';  FY27Rest=1870; Q1FY28=680;  Q2FY27=570; Q2FY28Growth=0.25; StartingCOGS=0.29; HistoricBase=2330}
    @{Name='Observability';FY27Rest=230; Q1FY28=135;  Q2FY27=80;  Q2FY28Growth=0.38; StartingCOGS=0.42; HistoricBase=260}
    @{Name='Idira';       FY27Rest=1100; Q1FY28=430;  Q2FY27=360; Q2FY28Growth=0.20; StartingCOGS=0.11; HistoricBase=1450}
    @{Name='Services';    FY27Rest=450;  Q1FY28=180;  Q2FY27=140; Q2FY28Growth=0.08; StartingCOGS=0.63; HistoricBase=660}
    @{Name='Compute';     FY27Rest=0;    Q1FY28=0;    Q2FY27=0;   Q2FY28Growth=0.00; StartingCOGS=0.73; HistoricBase=0}
)

# Volumes/paid scope are P2, P5 and P10 rates. Price and mature direct cash cost ratios follow.
# Values include net adds after churn. The annual paths interpolate between these points.
$cases = [ordered]@{
    A = @{
        Name='Independent Platform'; P=0.45; Years=10; R=0.13; Research=26000,45000
        Vol=@((0.10,0.08,0.035),(0.13,0.12,0.047),(0.29,0.23,0.064),(0.54,0.38,0.083),(0.32,0.25,0.064),(0.50,0.38,0.085),(0.26,0.20,0.066),(0.08,0.065,0.035),(0.55,0.30,0.076))
        Price=@(-0.012,-0.005,-0.025,-0.055,-0.020,-0.045,-0.008,0,-0.100)
        COGS=@(0.30,0.13,0.23,0.29,0.24,0.34,0.10,0.62,0.66)
        RD=@(0.177,0.151,0.146); Sales=@(0.254,0.191,0.199); Admin=@(0.050,0.040,0.044); SBC=@(0.160,0.090,0.091)
        Capex=@(0.041,0.031,0.035); PhysicalDA=@(0.019,0.025,0.028); Acq=@(0.012,0.018,0.018); DeferredRate=@(0.63,0.65,0.59)
    }
    B = @{
        Name='Segmented Procurement'; P=0.25; Years=10; R=0.115; Research=21000,32000
        Vol=@((0.08,0.062,0.035),(0.11,0.083,0.046),(0.23,0.17,0.065),(0.42,0.27,0.083),(0.24,0.18,0.065),(0.39,0.29,0.085),(0.19,0.15,0.065),(0.07,0.05,0.035),(0.45,0.23,0.075))
        Price=@(-0.014,-0.011,-0.033,-0.070,-0.025,-0.055,-0.015,0,-0.120)
        COGS=@(0.31,0.145,0.245,0.32,0.26,0.37,0.11,0.63,0.70)
        RD=@(0.177,0.155,0.151); Sales=@(0.254,0.212,0.219); Admin=@(0.050,0.045,0.047); SBC=@(0.160,0.099,0.099)
        Capex=@(0.041,0.034,0.036); PhysicalDA=@(0.019,0.026,0.029); Acq=@(0.012,0.014,0.014); DeferredRate=@(0.63,0.58,0.55)
    }
    C = @{
        Name='Suite Displacement'; P=0.20; Years=10; R=0; Research=17000,21000
        Vol=@((0.045,0.017,0.033),(0.060,0.028,0.047),(0.16,0.095,0.068),(0.28,0.18,0.090),(0.14,0.09,0.069),(0.26,0.16,0.087),(0.128,0.081,0.064),(0.05,0.030,0.035),(0.31,0.16,0.073))
        Price=@(-0.022,-0.028,-0.050,-0.090,-0.043,-0.075,-0.031,0,-0.135)
        COGS=@(0.37,0.19,0.29,0.38,0.31,0.42,0.15,0.64,0.75)
        RD=@(0.177,0.171,0.159); Sales=@(0.254,0.256,0.241); Admin=@(0.050,0.057,0.061); SBC=@(0.160,0.125,0.110)
        Capex=@(0.041,0.034,0.036); PhysicalDA=@(0.019,0.026,0.030); Acq=@(0.012,0.006,0.010); DeferredRate=@(0.63,0.46,0.44)
    }
    D = @{
        Name='Trust Rupture'; P=0.04; Years=10; R=0; Research=12000,16000
        Vol=@((0.075,0.038,0.038),(0.075,0.037,0.049),(0.18,0.12,0.065),(0.30,0.21,0.078),(0.17,0.12,0.064),(0.29,0.21,0.080),(0.14,0.10,0.060),(0.05,0.046,0.035),(0.30,0.17,0.074))
        Price=@(-0.018,-0.020,-0.038,-0.085,-0.039,-0.060,-0.029,0,-0.135)
        COGS=@(0.34,0.17,0.27,0.36,0.285,0.40,0.13,0.64,0.76)
        RD=@(0.177,0.180,0.162); Sales=@(0.254,0.251,0.224); Admin=@(0.050,0.075,0.060); SBC=@(0.160,0.125,0.110)
        Capex=@(0.041,0.046,0.039); PhysicalDA=@(0.019,0.028,0.031); Acq=@(0.012,0,0.007); DeferredRate=@(0.63,0.44,0.49)
        Shock=@{3=0.72;4=0.88;5=0.95}; Incident=@{3=760;4=440;5=175}
    }
    E = @{
        Name='Compute Breakout'; P=0.05; Years=20; R=0; Research=31000,56000
        Vol=@((0.10,0.08,0.045),(0.13,0.12,0.065),(0.30,0.24,0.095),(0.60,0.41,0.142),(0.34,0.26,0.094),(0.52,0.38,0.110),(0.26,0.21,0.095),(0.08,0.065,0.045),(0.98,0.69,0.34))
        Price=@(-0.012,-0.005,-0.027,-0.059,-0.020,-0.047,-0.010,0,-0.13)
        COGS=@(0.30,0.135,0.23,0.29,0.24,0.34,0.10,0.62,0.67)
        RD=@(0.177,0.155,0.148); Sales=@(0.254,0.197,0.200); Admin=@(0.050,0.041,0.045); SBC=@(0.160,0.097,0.095)
        Capex=@(0.048,0.048,0.044); PhysicalDA=@(0.021,0.034,0.036); Acq=@(0.013,0.018,0.020); DeferredRate=@(0.63,0.63,0.54)
    }
    F = @{Name='Financial Restructuring'; P=0.01; Years=0}
}

# Ratios are percentage-point shifts at full phase-in, unless specified as a multiplier.
# Endpoints reflect the industrial mechanisms stated in 02-model-key-setup.md.
$study = [ordered]@{
    G=@(0.025,0.035,0.041)
    Adoption=@(-0.035,0,0.040)
    Pricing=@(-0.030,0,0.014)
    Selling=@(-0.026,0.012,0.036)
    Direct=@(-0.024,0,0.038)
    Compensation=@(-0.024,0,0.025)
    ResearchCost=@(-0.020,0,0.025)
    AdminCost=@(-0.009,0,0.015)
    BorrowCost=@(-0.010,0,0.023)
    Capital=@(-0.008,0,0.014)
    Reinvestment=@(-0.010,0,0.019)
    Deferral=@(-0.17,0,0.13)
    Tax=@(0.215,0.255,0.30)
    TaxCredits=@(150,360,610)
    FirstYearScope=@(0.97,1,1.045)
    MoatReturn=@(-0.013,0,0.045)
    Compute=@(0.65,1,1.55)
    CashReserve=@(600,900,1600)
    TrappedCash=@(0,0,600)
    DealCost=@(4000,4500,4800)
    Incident=@(0.50,1,2.00)
}
