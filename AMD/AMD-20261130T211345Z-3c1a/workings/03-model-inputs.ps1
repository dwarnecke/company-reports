# USD millions, except shares in millions, rates as decimal fractions and calendar dates.
$valuationDate = [datetime]'2026-11-30'
$lastBalanceDate = [datetime]'2026-09-26'
$thisFiscalEnd = [datetime]'2026-12-26'
$nextFiscalEnd = [datetime]'2027-12-25'
[decimal]$treasury = 0.0493
[decimal]$erp = 0.0441
[decimal]$shares = 1681.783776
# September 26 AMD 10-Q balance sheet and Notes 7-11, 14-15.
$balance = @{
    Cash=7404; ShortInvestments=8372; Receivables=9209; Inventory=11463; Prepaids=3023
    Payables=7756; Accrued=6231; OtherCurrentLiabilities=499
    PPE=3929; Goodwill=25470; AcquiredIntangibles=15101; OtherAssets=10020
    LongLease=1837; OtherLongLiabilities=2726; DeferredTaxAsset=821; DeferredTaxLiability=295
    BookDebt=7079; BookEquity=68389; MarketableEquity=1348; SaleRestrictedEquity=1100
    PrivateEquity=1900; EquityMethod=306; WarrantsInOtherLiabilities=1179; LegacyTaxReserve=905
    RelatedLoan=100; MinimumCash=4000; TrappedCash=0
}
$originalDebt = @(
    @{Amount=625; Rate=[decimal]0.04319; Maturity=2028}
    @{Amount=1250; Rate=[decimal]0.046; Maturity=2029}
    @{Amount=750; Rate=[decimal]0.02375; Maturity=2030}
    @{Amount=1500; Rate=[decimal]0.050; Maturity=2031}
    @{Amount=500; Rate=[decimal]0.03924; Maturity=2032}
    @{Amount=1000; Rate=[decimal]0.0525; Maturity=2033}
    @{Amount=1000; Rate=[decimal]0.055; Maturity=2036}
    @{Amount=500; Rate=[decimal]0.04393; Maturity=2052}
)
# Financial assets valued independently from operating cash flow, at indicated retention of book or cost.
$investment = @{
    MetaCash=1000; AnthropicCash=2500
    RestrictedRealization=[decimal]0.85; PrivateRealization=[decimal]0.55
    EquityMethodRealization=[decimal]0.85; RelatedLoanRealization=[decimal]0.90
    MetaRealization=[decimal]0.95; AnthropicRealization=[decimal]0.80
    WorldLabs=8200; TaalasUpfront=1500; TaalasCash=1350
    NewFiniteIntangibles=2200; NewAmortYears=8
}
# AMD November 3 management guidance plus modeling estimates, for the full FY2026 fourth quarter.
$fourthQuarter = @{
    CPU=6500; Accelerator=6319; Client=2350; Gaming=533; Embedded=1298
    GrossMargin=[decimal]0.55; ExSbcResearch=2500; ExSbcOverhead=1250; SBC=560
    ExistingAmort=527; Depreciation=270; Capex=850; CoreWorkingInvestment=2500
    OperatingOtherInvestment=300; TaxWithholdingCash=450
}
[decimal]$cashReserveRatio = 0.03
[decimal]$nondeductibleAmort = 0.80
[decimal[]]$taxRate = @(0.175,0.18,0.185,0.19,0.19,0.195,0.195,0.20,0.20,0.20)
[decimal[]]$legacyCredits = @(25,25,20,0,0,0,0,0,0,0)
[decimal[]]$legacyAcquiredAmortFY27to36 = @(2042,1929,1697,1457,1350,1210,1060,910,775,650)
# Gross-margin progression uses linear interpolation between years 1, 3, 5 and 10.
# Organic D&A caps at a fraction of opening PPE plus half current capex, then PP&E is rolled at cost.
[decimal]$maximumDepreciationOfAvailablePPE = 0.50
$scenarios = [ordered]@{
    A = @{
        Name='Qualified Platform'; Probability=[decimal]0.25; Growth=[decimal]0.030; Return=[decimal]0.160; DebtRate=[decimal]0.055; PreFade=5
        FirstFiscal=[decimal[]]@(34500,58500,12200,3500,5800)
        CPU=[decimal[]]@(.46,.30,.23,.17,.12,.085,.060,.045,.037)
        AI=[decimal[]]@(.67,.43,.31,.22,.15,.105,.075,.053,.042)
        Client=[decimal[]]@(.13,.105,.09,.07,.06,.05,.043,.038,.034)
        Gaming=[decimal[]]@(.08,.23,.16,.04,.025,.01,.025,.03,.03)
        Embedded=[decimal[]]@(.23,.19,.155,.13,.10,.08,.06,.05,.042)
        CPUGross=[decimal[]]@(.650,.670,.677,.658); AIGross=[decimal[]]@(.560,.601,.612,.592)
        ClientGross=[decimal[]]@(.490,.503,.510,.500); GamingGross=[decimal[]]@(.350,.365,.372,.365); EmbeddedGross=[decimal[]]@(.675,.695,.705,.692)
        Research=[decimal[]]@(.134,.113,.107,.110); Overhead=[decimal[]]@(.071,.056,.050,.054); SBC=[decimal[]]@(.034,.031,.028,.030)
        Capex=[decimal[]]@(.055,.052,.044,.038); Dep=[decimal[]]@(.023,.028,.029,.026)
        WC=[decimal[]]@(.255,.230,.211,.193); Other=[decimal[]]@(.016,.023,.031,.034)
        Warrant=[decimal[]]@(1250,1500,1100,550,100,0,0,0,0,0)
        Idle=[decimal[]]@(75,60,30,0,0,0,0,0,0,0)
        Support=[decimal[]]@(1600,1510,550,180,0,0,0,0,0,0)
    }
    B = @{
        Name='Merchant Supplier'; Probability=[decimal]0.35; Growth=[decimal]0.0275; Return=[decimal]0.110; DebtRate=[decimal]0.0575; PreFade=5
        FirstFiscal=[decimal[]]@(29000,50000,10900,3200,5400)
        CPU=[decimal[]]@(.42,.255,.175,.12,.085,.065,.050,.038,.032)
        AI=[decimal[]]@(.45,.29,.195,.135,.095,.065,.049,.040,.032)
        Client=[decimal[]]@(.10,.085,.070,.06,.05,.043,.036,.032,.029)
        Gaming=[decimal[]]@(.05,.19,.135,.025,.014,.008,.015,.025,.025)
        Embedded=[decimal[]]@(.19,.153,.125,.10,.082,.065,.055,.043,.037)
        CPUGross=[decimal[]]@(.638,.651,.650,.625); AIGross=[decimal[]]@(.540,.560,.553,.513)
        ClientGross=[decimal[]]@(.475,.490,.495,.477); GamingGross=[decimal[]]@(.338,.353,.358,.345); EmbeddedGross=[decimal[]]@(.666,.686,.692,.677)
        Research=[decimal[]]@(.141,.120,.114,.119); Overhead=[decimal[]]@(.077,.063,.060,.064); SBC=[decimal[]]@(.037,.034,.032,.034)
        Capex=[decimal[]]@(.050,.046,.041,.035); Dep=[decimal[]]@(.023,.027,.027,.024)
        WC=[decimal[]]@(.247,.218,.196,.179); Other=[decimal[]]@(.014,.020,.027,.031)
        Warrant=[decimal[]]@(850,950,750,350,100,0,0,0,0,0)
        Idle=[decimal[]]@(175,150,75,0,0,0,0,0,0,0)
        Support=[decimal[]]@(1100,1150,350,80,0,0,0,0,0,0)
    }
    C = @{
        Name='Financing Bottleneck'; Probability=[decimal]0.15; Growth=[decimal]0.025; Return=[decimal]0.105; DebtRate=[decimal]0.070; PreFade=5
        FirstFiscal=[decimal[]]@(25000,33500,10500,3100,5100)
        CPU=[decimal[]]@(.10,.14,.17,.105,.076,.058,.043,.036,.029)
        AI=[decimal[]]@(-.12,.19,.25,.15,.105,.072,.050,.039,.029)
        Client=[decimal[]]@(.065,.083,.070,.052,.044,.037,.032,.029,.026)
        Gaming=[decimal[]]@(.025,.16,.11,.02,.00,.00,.015,.022,.024)
        Embedded=[decimal[]]@(.14,.155,.132,.096,.080,.065,.05,.04,.033)
        CPUGross=[decimal[]]@(.605,.614,.630,.611); AIGross=[decimal[]]@(.478,.474,.520,.493)
        ClientGross=[decimal[]]@(.459,.473,.484,.471); GamingGross=[decimal[]]@(.318,.334,.345,.338); EmbeddedGross=[decimal[]]@(.648,.668,.679,.667)
        Research=[decimal[]]@(.161,.158,.137,.134); Overhead=[decimal[]]@(.089,.081,.071,.071); SBC=[decimal[]]@(.045,.041,.036,.036)
        Capex=[decimal[]]@(.046,.032,.034,.033); Dep=[decimal[]]@(.029,.031,.027,.024)
        WC=[decimal[]]@(.341,.272,.212,.176); Other=[decimal[]]@(.012,.012,.024,.027)
        Warrant=[decimal[]]@(500,200,350,150,0,0,0,0,0,0)
        Idle=[decimal[]]@(650,1600,850,300,110,0,0,0,0,0)
        Support=[decimal[]]@(450,550,250,90,0,0,0,0,0,0)
    }
    D = @{
        Name='Accelerator Displacement'; Probability=[decimal]0.15; Growth=[decimal]0.025; Return=[decimal]0.120; DebtRate=[decimal]0.060; PreFade=5
        FirstFiscal=[decimal[]]@(29800,34500,10800,3200,5350)
        CPU=[decimal[]]@(.38,.23,.16,.11,.077,.060,.043,.036,.030)
        AI=[decimal[]]@(.22,.06,-.07,-.035,.02,.035,.035,.030,.027)
        Client=[decimal[]]@(.09,.074,.060,.05,.043,.037,.03,.028,.026)
        Gaming=[decimal[]]@(.04,.17,.12,.02,.012,.004,.015,.022,.024)
        Embedded=[decimal[]]@(.17,.14,.115,.09,.072,.060,.047,.039,.034)
        CPUGross=[decimal[]]@(.640,.654,.650,.605); AIGross=[decimal[]]@(.505,.478,.450,.454)
        ClientGross=[decimal[]]@(.474,.482,.489,.472); GamingGross=[decimal[]]@(.336,.348,.353,.343); EmbeddedGross=[decimal[]]@(.663,.681,.693,.677)
        Research=[decimal[]]@(.163,.159,.155,.145); Overhead=[decimal[]]@(.082,.075,.070,.069); SBC=[decimal[]]@(.042,.039,.036,.036)
        Capex=[decimal[]]@(.046,.035,.032,.031); Dep=[decimal[]]@(.025,.026,.025,.023)
        WC=[decimal[]]@(.260,.209,.183,.161); Other=[decimal[]]@(.014,.018,.022,.024)
        Warrant=[decimal[]]@(700,550,250,100,0,0,0,0,0,0)
        Idle=[decimal[]]@(320,480,330,180,55,0,0,0,0,0)
        Support=[decimal[]]@(630,520,310,70,0,0,0,0,0,0)
    }
    E = @{
        Name='Host Migration'; Probability=[decimal]0.08; Growth=[decimal]0.0225; Return=[decimal]0; DebtRate=[decimal]0.0625; PreFade=5
        FirstFiscal=[decimal[]]@(27000,49300,11000,3200,5400)
        CPU=[decimal[]]@(.24,.09,-.06,-.10,-.045,0,.023,.026,.025)
        AI=[decimal[]]@(.40,.245,.185,.12,.085,.061,.045,.035,.028)
        Client=[decimal[]]@(.085,.069,.056,.042,.036,.032,.028,.025,.024)
        Gaming=[decimal[]]@(.04,.17,.12,.02,.012,.005,.016,.022,.024)
        Embedded=[decimal[]]@(.18,.15,.125,.096,.076,.06,.048,.04,.035)
        CPUGross=[decimal[]]@(.628,.601,.553,.527); AIGross=[decimal[]]@(.535,.552,.546,.498)
        ClientGross=[decimal[]]@(.474,.480,.471,.454); GamingGross=[decimal[]]@(.336,.345,.350,.342); EmbeddedGross=[decimal[]]@(.662,.682,.690,.676)
        Research=[decimal[]]@(.148,.144,.146,.141); Overhead=[decimal[]]@(.080,.072,.070,.068); SBC=[decimal[]]@(.040,.037,.036,.036)
        Capex=[decimal[]]@(.050,.043,.037,.033); Dep=[decimal[]]@(.024,.027,.027,.024)
        WC=[decimal[]]@(.248,.217,.193,.176); Other=[decimal[]]@(.015,.019,.023,.029)
        Warrant=[decimal[]]@(850,850,600,300,100,0,0,0,0,0)
        Idle=[decimal[]]@(150,220,180,100,50,0,0,0,0,0)
        Support=[decimal[]]@(950,900,320,130,0,0,0,0,0,0)
    }
}
# Historical return benchmark uses closing book equity plus face debt less cash and short-term investments.
[decimal]$benchmarkOperatingTax = 0.18
$history = @(
    @{Name='FY2023'; EBIT=401; Equity=55892; Debt=2500; Liquid=5773}
    @{Name='FY2024'; EBIT=2086; Equity=57568; Debt=1750; Liquid=5132}
    @{Name='FY2025'; EBIT=4134; Equity=62999; Debt=3250; Liquid=10552}
    @{Name='TTM September 2026'; EBIT=7690; Equity=68389; Debt=7125; Liquid=15776}
)
$peer = @{EBIT=35306; Equity=99690; Debt=61079; Liquid=23975; Tax=[decimal]0.20}
# Distress at end of year 3. Recoverable proceeds, before secured, operating and other senior claims.
$distress = @{
    Probability=[decimal]0.02; Year=3; Cash=3500; WorkingAssetProceeds=4800; PPEAndContracts=2500
    StrategicStakes=2100; ProductLineSales=9000; FundedDebt=12000; LeaseAndGuaranteeClaims=6300
    SupplierAndOtherClaims=4700; TaxesFees=1750
}
