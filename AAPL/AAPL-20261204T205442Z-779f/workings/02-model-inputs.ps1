# USD billions, unless specified. Anchor order P1, P3, P5, P8, P10.
$Treasury = [decimal]0.0508
$ERP = [decimal]0.0462
$Shares = [decimal]14.592305
$BookEquity = [decimal]112.093
$CashAndSecurities = [decimal]136.935
$MinimumCash = [decimal]18
$DebtSept = [decimal]80.111 + [decimal]1.456
$NovemberProceeds = [decimal]7.47
$NovemberRetirement = [decimal]1.4 * [decimal]1.0801
$NovemberDividend = [decimal]0.27 * [decimal]14.532182
$OpeningDebt = $DebtSept + $NovemberProceeds - $NovemberRetirement
$OpeningWC = [decimal]43.817 + [decimal]39.896 + [decimal]14.541 - [decimal]82.252 - [decimal]14.8
$OpeningPPE = [decimal]52.084
$OpeningIntangibles = [decimal]25.7
$OpeningEarnedResearch = [decimal]45.765 + [decimal]34.550*[decimal]0.8 + [decimal]31.370*[decimal]0.6 + [decimal]29.915*[decimal]0.4 + [decimal]26.251*[decimal]0.2
$PriorEarnedResearch = [decimal]34.550 + [decimal]31.370*[decimal]0.8 + [decimal]29.915*[decimal]0.6 + [decimal]26.251*[decimal]0.4 + [decimal]21.914*[decimal]0.2
$PriorDebt = [decimal]98.657 + [decimal]1.230
$PriorEquity = [decimal]73.733
$PriorCashAndSecurities = [decimal]132.420
$OpeningDeductions = [decimal]0
$Options = [ordered]@{
    G=[decimal]0.035; ProductGM=[decimal]0; PhoneASP=[decimal]1; PhoneCycles=[decimal]1
    PaidAttach=[decimal]1; ServicesCost=[decimal]0; RnD=[decimal]0; R=[decimal]0.18
    Tax=[decimal]0.180; Capex=[decimal]1; OtherInvestment=[decimal]1; Inventory=[decimal]1
    App=[decimal]1; Search=[decimal]1; CashStub=[decimal]0; DebtCost=[decimal]0.051
    China=[decimal]1; Recovery=[decimal]1; OtherDeviceASP=[decimal]1
}
# Named ranges will be ranked by weighted per-share value swing, one change per run.
$Tests = [ordered]@{
    G=@(0.025,0.040); ProductGM=@(-0.025,0.018); PhoneASP=@(0.90,1.12); PhoneCycles=@(0.94,1.10)
    PaidAttach=@(0.81,1.23); ServicesCost=@(-0.025,0.045); RnD=@(-0.010,0.018); R=@(0.12,0.26)
    Tax=@(0.165,0.215); Capex=@(0.80,1.35); OtherInvestment=@(0.70,1.45); Inventory=@(0.64,1.24)
    App=@(0.65,1.12); Search=@(0.60,1.18); CashStub=@(-12,16); DebtCost=@(0.043,0.060)
    China=@(0.73,1.16); Recovery=@(0.75,1.2); OtherDeviceASP=@(0.91,1.10)
}
# P1 legs by product: iPhone, Mac, iPad, wearables/home/accessories, services.
$Fiscal26 = @(
    ,[decimal[]]@(85.269,8.386,8.595,11.493,30.013)
    ,[decimal[]]@(56.994,8.399,6.914,7.901,30.976)
    ,[decimal[]]@(54.252,10.352,6.191,7.883,30.739)
    ,[decimal[]]@(57.583,10.792,6.229,8.300,31.573)
)
$Fiscal27Midpoint = [decimal]0.085
$Fiscal27HolidayServices = [decimal]0.085
$Fiscal27HolidayHardwareTilt = [decimal[]]@(1.121,1.02,1.03,0.94)
$Fiscal27Rest = @(
    ,[decimal[]]@(0.97,1.00,0.97,0.97,1.09)
    ,[decimal[]]@(0.96,0.95,0.98,0.98,1.08)
    ,[decimal[]]@(0.95,0.98,0.98,1.01,1.08)
)
# FY28 holiday growth at equal selling weeks, followed by calendar adjustments.
$Fiscal28Holiday = [decimal[]]@(0.973,0.98,1.00,1.01,1.08)
$StubDays = [int[]]@(22,91,91,91,70)
$FiscalDays = [int[]]@(91,91,91,91,98)
# Management holiday margin / expenses, other legs contain model judgments.
$LegGrossMargin = [decimal[]]@(0.455,0.469,0.465,0.461,0.463)
$LegOperatingExpenses = [decimal[]]@(20.6,19.5,20.2,20.2,22.3)
$LegRDShare = [decimal[]]@(0.65,0.63,0.65,0.65,0.65)
$LegServicesMargin = [decimal[]]@(0.754,0.751,0.748,0.749,0.747)
# Geographic allocation weights from FY26 mix, with higher China iPhone and lower China Services.
$RegionShares = @(
    ,[decimal[]]@(0.400,0.250,0.207,0.064,0.079)
    ,[decimal[]]@(0.411,0.272,0.169,0.064,0.084)
    ,[decimal[]]@(0.413,0.274,0.164,0.065,0.084)
    ,[decimal[]]@(0.424,0.268,0.151,0.070,0.087)
    ,[decimal[]]@(0.438,0.289,0.114,0.062,0.097)
)
$RegionSalesCost = [decimal[]]@(0.0543,0.0401,0.0327,0.0341,0.0380)
$GlobalMarket = [decimal[]]@(953,1040,1140,1180,1200)
$Case = [ordered]@{
    A=@{Name='Ecosystem Compounds';P=0.40;Size5=560;Size10=710;Moat=$true
        Phones=@(1280,1350,1415,1495,1530);Years=@(4.85,4.90,4.90,4.93,4.95);NewMix=@(.83,.82,.815,.83,.83);NewBuyer=@(22,21,23,23,23);PhonePrice=@(1050,1075,1110,1195,1240)
        Accounts=@(1.35,1.41,1.48,1.56,1.61);CloudAttach=@(.28,.30,.32,.35,.36);CloudPrice=@(65,68,72,79,83);PaidAttach=@(.30,.32,.34,.375,.39);PaidPrice=@(100,103,107,115,120);OtherARPU=@(14,15,17,20,22);AppSpend=@(85,92,102,115,125);AppTake=@(.20,.195,.19,.185,.18);SearchARPU=@(16.8,17,18,20,22)
        Devices=@(1,1,1,1,1);Market=@(1,1,1,1,1);ChinaMix=@(1,1,1,1,1);HardwareBase=@(.382,.381,.379,.376,.373);RD=@(.105,.108,.102,.100,.098);GA=@(.018,.018,.018,.0175,.0175);SalesScale=@(1,1,1,.98,.98);Compute=@(.008,.014,.014,.012,.011)
        Cap=@(.023,.028,.028,.028,.028);DA=@(.029,.029,.028,.028,.028);License=@(.018,.022,.024,.027,.028);Prepay=@(.005,.008,.007,.006,.006);Stock=@(1.00,1,.92,.91,.90)}
    B=@{Name='Apple Interface Expands';P=0.20;Size5=660;Size10=920;Moat=$true
        Phones=@(1280,1370,1470,1640,1720);Years=@(4.85,4.87,4.78,4.78,4.80);NewMix=@(.83,.83,.84,.845,.845);NewBuyer=@(22,24,26,26,25);PhonePrice=@(1050,1115,1175,1300,1360)
        Accounts=@(1.35,1.46,1.57,1.73,1.81);CloudAttach=@(.28,.32,.35,.39,.40);CloudPrice=@(65,71,79,85,90);PaidAttach=@(.30,.35,.40,.445,.46);PaidPrice=@(100,108,120,128,135);OtherARPU=@(14,16,19,22,24);AppSpend=@(85,95,108,126,137);AppTake=@(.20,.195,.193,.189,.185);SearchARPU=@(16.8,17,18,21,22)
        Devices=@(1,1.04,1.11,1.16,1.18);Market=@(1,1.015,1.035,1.04,1.042);ChinaMix=@(1,1,1,1,1);HardwareBase=@(.382,.391,.401,.397,.391);RD=@(.105,.118,.117,.111,.106);GA=@(.018,.018,.0175,.017,.017);SalesScale=@(1,1.01,1.02,1.01,1);Compute=@(.008,.022,.032,.033,.030)
        Cap=@(.023,.038,.038,.034,.033);DA=@(.029,.031,.031,.030,.030);License=@(.018,.026,.031,.031,.031);Prepay=@(.005,.012,.011,.009,.008);Stock=@(1,1.05,1,.98,.97)}
    C=@{Name='Distribution Opens';P=0.15;Size5=530;Size10=630;Moat=$true
        Phones=@(1280,1340,1400,1465,1500);Years=@(4.85,4.90,4.90,5.00,5.00);NewMix=@(.83,.82,.82,.82,.82);NewBuyer=@(22,21,20,18,17);PhonePrice=@(1050,1069,1090,1155,1190)
        Accounts=@(1.35,1.41,1.46,1.51,1.56);CloudAttach=@(.28,.30,.31,.33,.34);CloudPrice=@(65,68,72,78,83);PaidAttach=@(.30,.31,.32,.34,.36);PaidPrice=@(100,102,106,112,117);OtherARPU=@(14,15,15,17,18);AppSpend=@(85,91,99,110,117);AppTake=@(.20,.156,.102,.086,.083);SearchARPU=@(16.8,17,18,20,21)
        Devices=@(1,1,1,0.98,0.97);Market=@(1,1,1,1,1);ChinaMix=@(1,1,1,1,1);HardwareBase=@(.382,.379,.374,.366,.361);RD=@(.105,.110,.108,.104,.103);GA=@(.018,.020,.021,.019,.0187);SalesScale=@(1,1.01,1.01,1,1);Compute=@(.008,.015,.017,.016,.016)
        Cap=@(.023,.029,.030,.029,.028);DA=@(.029,.029,.029,.028,.028);License=@(.018,.021,.026,.028,.029);Prepay=@(.005,.008,.008,.006,.005);Stock=@(1,.99,.95,.92,.91)}
    D=@{Name='Search Payments End';P=0.08;Size5=540;Size10=680;Moat=$true
        Phones=@(1280,1350,1415,1495,1530);Years=@(4.85,4.90,4.90,4.93,4.95);NewMix=@(.83,.82,.815,.83,.83);NewBuyer=@(22,21,23,23,23);PhonePrice=@(1050,1075,1110,1195,1240)
        Accounts=@(1.35,1.41,1.48,1.56,1.61);CloudAttach=@(.28,.30,.32,.35,.36);CloudPrice=@(65,68,72,79,83);PaidAttach=@(.30,.32,.34,.375,.39);PaidPrice=@(100,103,107,115,119);OtherARPU=@(14,16,19,21,22);AppSpend=@(85,92,102,115,125);AppTake=@(.20,.195,.19,.185,.18);SearchARPU=@(16.8,5.0,0,0,0)
        Devices=@(1,1,1,1,1);Market=@(1,1,1,1,1);ChinaMix=@(1,1,1,1,1);HardwareBase=@(.382,.381,.379,.376,.373);RD=@(.105,.112,.109,.104,.102);GA=@(.018,.019,.019,.018,.018);SalesScale=@(1,1,1,.98,.98);Compute=@(.008,.015,.018,.016,.016)
        Cap=@(.023,.030,.031,.029,.029);DA=@(.029,.029,.029,.028,.028);License=@(.018,.023,.025,.028,.029);Prepay=@(.005,.008,.008,.007,.006);Stock=@(1,1,.92,.91,.90)}
    E=@{Name='Interface Shifts Away';P=0.10;Size5=450;Size10=400;Moat=$false
        Phones=@(1280,1260,1200,1030,1055);Years=@(4.85,4.87,4.95,5.35,5.30);NewMix=@(.83,.83,.84,.78,.80);NewBuyer=@(22,18,15,10,10);PhonePrice=@(1050,1030,1020,985,1030)
        Accounts=@(1.35,1.31,1.26,1.18,1.23);CloudAttach=@(.28,.29,.305,.315,.32);CloudPrice=@(65,67,70,73,78);PaidAttach=@(.30,.32,.335,.35,.35);PaidPrice=@(100,102,104,107,113);OtherARPU=@(14,16,17,18,18);AppSpend=@(85,89,91,94,99);AppTake=@(.20,.183,.16,.148,.143);SearchARPU=@(16.8,14,11,7,8)
        Devices=@(1,0.94,0.90,0.75,0.77);Market=@(1,.99,.96,.90,.867);ChinaMix=@(1,1,1,1,1);HardwareBase=@(.382,.35,.326,.305,.307);RD=@(.105,.124,.133,.131,.120);GA=@(.018,.021,.022,.024,.023);SalesScale=@(1,1.08,1.11,1.13,1.10);Compute=@(.008,.028,.041,.043,.039)
        Cap=@(.023,.034,.035,.030,.027);DA=@(.029,.031,.032,.031,.030);License=@(.018,.025,.027,.027,.028);Prepay=@(.005,.011,.012,.009,.007);Stock=@(1,1.14,1.09,1.01,.98)}
    F=@{Name='China Ecosystem Fractures';P=0.05;Size5=500;Size10=590;Moat=$true
        Phones=@(1280,1270,1290,1330,1370);Years=@(4.85,4.94,5.00,5.05,5.05);NewMix=@(.83,.82,.82,.80,.80);NewBuyer=@(22,17,16,13,12);PhonePrice=@(1050,1060,1090,1145,1170)
        Accounts=@(1.35,1.37,1.40,1.45,1.49);CloudAttach=@(.28,.30,.31,.34,.35);CloudPrice=@(65,68,72,78,82);PaidAttach=@(.30,.31,.33,.35,.37);PaidPrice=@(100,103,106,112,117);OtherARPU=@(14,15,16,19,20);AppSpend=@(85,89,97,108,117);AppTake=@(.20,.19,.185,.18,.175);SearchARPU=@(16.8,16,16,18,19)
        Devices=@(1,.95,.94,.93,.92);Market=@(1,1,1,1,1);ChinaMix=@(1,.77,.60,.51,.49);HardwareBase=@(.382,.369,.364,.364,.362);RD=@(.105,.110,.108,.105,.103);GA=@(.018,.021,.021,.020,.019);SalesScale=@(1,1.04,1.04,1.02,1.02);Compute=@(.008,.016,.016,.015,.015)
        Cap=@(.023,.030,.030,.028,.028);DA=@(.029,.030,.029,.028,.028);License=@(.018,.025,.025,.028,.029);Prepay=@(.005,.009,.008,.007,.006);Stock=@(1,1.08,.99,.98,.97)}
    G=@{Name='Foundry Supply Severed';P=0.02;Size5=420;Size10=590;Moat=$true
        Phones=@(1280,1140,1130,1345,1390);Years=@(4.85,6.15,5.60,5.10,5.05);NewMix=@(.83,.75,.79,.80,.80);NewBuyer=@(22,10,12,12,13);PhonePrice=@(1050,1080,1100,1200,1230)
        Accounts=@(1.35,1.30,1.30,1.46,1.50);CloudAttach=@(.28,.29,.30,.335,.35);CloudPrice=@(65,66,68,74,80);PaidAttach=@(.30,.31,.32,.35,.36);PaidPrice=@(100,101,104,110,117);OtherARPU=@(14,14,15,17,19);AppSpend=@(85,83,89,103,115);AppTake=@(.20,.189,.18,.176,.175);SearchARPU=@(16.8,15.5,16,18,19)
        Devices=@(1,.77,.85,.92,.94);Market=@(1,.82,.88,.92,.933);ChinaMix=@(1,.90,.92,.94,.96);HardwareBase=@(.382,.285,.319,.354,.361);RD=@(.105,.138,.129,.113,.106);GA=@(.018,.024,.022,.020,.019);SalesScale=@(1,1.12,1.08,1.05,1.02);Compute=@(.008,.020,.022,.019,.016)
        Cap=@(.023,.054,.048,.036,.031);DA=@(.029,.034,.035,.034,.031);License=@(.018,.042,.038,.032,.031);Prepay=@(.005,.033,.021,.013,.009);Stock=@(1,1.35,1.22,1.06,1.01)}
}





