# USD billions, except units expressly designated in millions, and ASPs in USD thousands.
# Sourced Treasury Dec 18, 2026, and Damodaran Dec 1, 2026. Valuation Dec 21, 2026.
$Treasury = 0.0498d
$Premium = 0.0462d
$LongGrowth = 0.032d
$BaseShares = 1.681783776d
$Principal = 7.125d
$BookDebt = 7.079d
$BookEquity = 68.389d
$WarrantBook = 1.200d
$SepLiquid = 15.776d
$OperatingCashFloor = 4.000d
$RestrictedCashReserve = 0.500d
$MarketableEquity = 1.348d
$RestrictedMarketable = 1.100d
$MarketableReleaseFactor = .80d
$SepToDateOperatingFcf = 2.500d
$SepToDateEmployeeWithholdingNet = .450d
$OctoberEquity = 1.000d
$AnthropicClosing = 2.500d
$TaalasClosingCash = 1.450d
$TaalasExpectedContingentCash = .600d
$ClosingTaalasFutureShares = .0008d
$OpeningDepreciablePpe = 4.700d
$OpeningIntangibles = 17.350d
$OpeningGoodwill = 32.900d
$OpeningOtherStrategic = 7.650d
$OpeningLeaseNet = .070d
$OpeningTaxAssets = .250d
$OpeningOtherOperating = 1.250d
$OpeningWorking = @{ AR=12.40d; Inventory=13.35d; Prepaid=3.50d; AP=9.55d; Accrued=6.45d }
$TaxRate = @(.165d,.175d,.185d,.190d,.190d,.190d,.190d,.190d,.190d,.190d)
$CreditUse = @(.10d,.08d,.05d,.02d,0,0,0,0,0,0)
$IntangibleRunoff = @(2.24d,2.24d,2.08d,1.99d,1.85d,1.71d,1.56d,1.84d,1.84d,0d)
$CouponByMaturity = @(@(2028,.625d,.04319d),@(2029,1.25d,.046d),@(2030,.75d,.02375d),@(2031,1.5d,.05d),@(2032,.5d,.03924d),@(2033,1d,.0525d),@(2036,1d,.055d),@(2052,.5d,.04393d))
$RefinanceCoupon = .0575d
$SpotDaysFY26 = 5d
$QuarterLength = 91d
$FY27Q4Fraction = .30d
$Q4FY26 = @{ Cpu=5.50d; Ai=6.95d; Net=.37d; Client=2.24d; Gaming=.67d; Embedded=1.27d }
$Q4PriorNineMonths = 35.166d
$PCMarketUnits = @(227,238,253,259,267,275,283,291,298,304)
$PCNetPrice = @(.171d,.174d,.177d,.179d,.183d,.185d,.188d,.190d,.193d,.195d)
$ConsoleUnits = @(12,16,23,26,25,24,25,26,26,26)
$ConsoleNetPrice = @(.105d,.107d,.152d,.146d,.140d,.135d,.139d,.142d,.144d,.147d)
$GraphicsUnits = @(6.2d,6.5d,6.7d,7d,7.3d,7.5d,7.7d,7.9d,8.1d,8.3d)
$GraphicsNetPrice = @(.301d,.300d,.297d,.295d,.292d,.291d,.291d,.293d,.295d,.296d)
$EmbeddedLegacy = 2.75d
$EmbeddedRetention = .90d
$EmbeddedCohorts = @(2.10d,2.82d,3.54d,4.15d,4.78d,5.25d,5.68d,6.11d,6.53d,6.92d)
$ScenarioInputs = @(
    @{
        ID='A'; Name='Durable Second Source'; P=.40d; Research=@(170,245); Cycle=4; Warrant=.240d
        Cpu=@(7.00,8.56,9.75,8.96,10.67,11.40,12.10,12.68,13.15,13.65); CpuPrice=@(4.25,4.35,4.46)
        Ai=@(1.78,2.73,3.55,3.10,4.03,4.56,5.08,5.56,5.99,6.29); AiPrice=@(28,25.30,22.75)
        ClientShare=@(.265,.320,.360); ConsoleTake=1.00; AdaptiveTake=1.00; Network=@(.034,.042,.045)
        CpuGross=@(.59,.62,.60); AiGross=@(.49,.53,.51); ResearchRatio=@(.134,.114,.113); SalesRatio=@(.061,.053,.053); SbcRatio=@(.027,.024,.024)
        CapexRatio=@(.045,.042,.040); WorkingProfile=@(61,107,77,.046,.057); CapacityLoss=@(.35,.50,.80,2.50,.50,.30,0,0,0,0); NewStrategic=@(1.60,1.30,.50,0,0,0,0,0,0,0)
    },
    @{
        ID='B'; Name='Open Stack Standard'; P=.20d; Research=@(265,420); Cycle=4; Warrant=.300d
        Cpu=@(7.30,9.20,11.10,10.20,13.55,15.60,17.20,18.40,19.43,20.30); CpuPrice=@(4.38,4.58,4.64)
        Ai=@(1.96,3.45,5.37,4.73,6.95,8.50,9.88,11.03,12.08,12.90); AiPrice=@(28.8,24.7,21.65)
        ClientShare=@(.275,.355,.410); ConsoleTake=1.11; AdaptiveTake=1.26; Network=@(.036,.049,.054)
        CpuGross=@(.60,.64,.63); AiGross=@(.50,.58,.56); ResearchRatio=@(.136,.112,.111); SalesRatio=@(.061,.048,.047); SbcRatio=@(.027,.023,.023)
        CapexRatio=@(.047,.046,.044); WorkingProfile=@(57,102,79,.043,.055); CapacityLoss=@(.30,.45,.65,4.40,.40,.15,0,0,0,0); NewStrategic=@(1.90,1.40,.70,0,0,0,0,0,0,0)
    },
    @{
        ID='C'; Name='Captive ASICs'; P=.15d; Research=@(105,145); Cycle=4; Warrant=.140d
        Cpu=@(6.85,8.10,9.20,8.16,9.46,10.12,10.75,11.29,11.76,12.12); CpuPrice=@(4.17,4.18,4.12)
        Ai=@(1.62,2.21,2.76,2.36,2.33,2.55,2.80,3.03,3.23,3.38); AiPrice=@(27.4,22.6,19.8)
        ClientShare=@(.260,.308,.335); ConsoleTake=.99; AdaptiveTake=1.00; Network=@(.034,.038,.044)
        CpuGross=@(.59,.61,.59); AiGross=@(.48,.455,.445); ResearchRatio=@(.138,.138,.132); SalesRatio=@(.062,.062,.060); SbcRatio=@(.027,.026,.025)
        CapexRatio=@(.043,.038,.035); WorkingProfile=@(59,102,76,.040,.057); CapacityLoss=@(.40,.80,1.10,2.30,.70,.35,.20,0,0,0); NewStrategic=@(1.00,.65,.25,0,0,0,0,0,0,0)
    },
    @{
        ID='D'; Name='Compatibility Erodes'; P=.10d; Research=@(125,155); Cycle=4; Warrant=.225d
        Cpu=@(6.95,8.20,8.80,7.64,8.07,8.02,8.04,8.10,8.18,8.27); CpuPrice=@(4.22,3.97,3.65)
        Ai=@(1.73,2.53,3.21,2.78,3.04,3.40,3.66,3.86,4.03,4.23); AiPrice=@(28.0,25.3,23.0)
        ClientShare=@(.265,.265,.243); ConsoleTake=.88; AdaptiveTake=1.00; Network=@(.035,.043,.046)
        CpuGross=@(.59,.55,.51); AiGross=@(.49,.52,.50); ResearchRatio=@(.139,.130,.124); SalesRatio=@(.063,.059,.058); SbcRatio=@(.028,.025,.025)
        CapexRatio=@(.045,.041,.038); WorkingProfile=@(61,105,77,.043,.058); CapacityLoss=@(.40,.55,.85,2.60,.45,.20,0,0,0,0); NewStrategic=@(1.40,1.10,.45,0,0,0,0,0,0,0)
    },
    @{
        ID='E'; Name='Capacity Retrenchment'; P=.09d; Research=@(85,110); Cycle=3; Warrant=.080d
        Cpu=@(6.60,7.69,6.32,6.78,7.12,7.51,7.88,8.17,8.43,8.65); CpuPrice=@(4.13,4.02,3.95)
        Ai=@(1.48,1.97,1.43,1.67,1.77,2.00,2.17,2.31,2.44,2.57); AiPrice=@(26.6,22.2,19.7)
        ClientShare=@(.255,.285,.312); ConsoleTake=.90; AdaptiveTake=.87; Network=@(.033,.035,.036)
        CpuGross=@(.58,.57,.56); AiGross=@(.47,.44,.435); ResearchRatio=@(.142,.145,.138); SalesRatio=@(.066,.064,.062); SbcRatio=@(.030,.028,.027)
        CapexRatio=@(.041,.034,.033); WorkingProfile=@(73,118,73,.058,.053); CapacityLoss=@(.50,1.40,5.50,2.75,1.25,.70,.30,.15,0,0); NewStrategic=@(.50,.35,0,0,0,0,0,0,0,0)
    },
    @{
        ID='F'; Name='Taiwan Supply Break'; P=.05d; Research=@(65,110); Cycle=7; Warrant=.075d
        Cpu=@(6.95,7.75,4.20,3.40,4.85,6.22,5.90,7.18,7.68,8.10); CpuPrice=@(4.20,4.05,3.88)
        Ai=@(1.72,2.44,1.14,.85,1.40,1.93,1.68,2.16,2.40,2.55); AiPrice=@(27.7,23.5,20.6)
        ClientShare=@(.260,.270,.284); ConsoleTake=.92; AdaptiveTake=.94; Network=@(.034,.035,.041)
        CpuGross=@(.59,.55,.565); AiGross=@(.49,.445,.465); ResearchRatio=@(.138,.164,.143); SalesRatio=@(.064,.067,.062); SbcRatio=@(.029,.030,.027)
        CapexRatio=@(.045,.047,.041); WorkingProfile=@(64,113,72,.052,.053); CapacityLoss=@(.40,.70,3.30,2.50,1.45,.75,2.50,.30,0,0); NewStrategic=@(1.30,.75,.15,0,0,0,0,0,0,0)
    }
)
$WarrantTiming = @(.20d,.25d,.30d,.25d,0,0,0,0,0,0)
$Recovery = @{
    P=.01d; Period=3; Cash=2.20d; AR=12.40d; ArSale=.40d; Inventory=13.35d; InventorySale=.25d
    Property=4.70d; PpeSale=.45d; IPAndGoingConcernSale=5.00d; RestrictedInvestmentRecovery=1.45d
    PriorityAndCosts=2.40d; Notes=7.125d; NewDrawnCredit=2.50d; SupplierAndEmployeeClaims=8.00d
    NetLeaseCapacityGuaranteeClaims=7.50d; OtherClaims=1.50d
}
