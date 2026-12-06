# USD billions, billions of shares, annual end-of-period discounting.
$valuation = [datetime]'2026-12-04'
$treasury = [decimal]0.0508  # Treasury Dec 3, latest published at valuation check
$erp = [decimal]0.0462       # Damodaran Dec 1, trailing twelve months adjusted payout
$g = [decimal]0.035
$shares = [decimal]24.186
$days = [decimal]365
$account = @{
    Cash=29.089; DebtSecurities=24.423; EquitySecurities=44.219; Nonmarket=65.528
    Receivable=81.033; Inventory=39.724; Prepaid=3.506; Payable=21.074; Accrued=33.287
    PPE=19.227; Intangible=4.056; ROU=6.383; Goodwill=26.451; DTA=11.383; OtherAssets=17.166
    Debt=32.371; LTLease=5.777; OtherLiabilities=13.013; Equity=266.666; Assets=372.188
}
$publicConvertible = [decimal]3.471
$shortLock = [decimal]21
$longLock = [decimal]4.669
$cashMinimum = [decimal]10
$publicRealization = [decimal]0.90
$privateRealization = [decimal]0.60
$shortLockRecovery = [decimal]0.70
$longLockRecovery = [decimal]0.60
$baseMarketGW = [decimal]100  # 105 before utility and server-life follow-up
$annualCoupon = [decimal]1.41925
$q4 = @{ Revenue=[decimal]130; Days=[decimal]98; GM=[decimal]0.715; RD=[decimal]8.9; SGA=[decimal]2.1
    Graphics=[decimal]7.4; Edge=[decimal]1.5; Fabric=[decimal]0.17 }
$stub = @{ Days=[decimal]40; DandA=[decimal]0.57; Capex=[decimal]2.45
    AR=[decimal]6; Inv=[decimal]3.5; Prepaids=[decimal]0.2; AP=[decimal]2; Accrued=[decimal]1.7
    CashReserve=[decimal]0.2; Support=[decimal]0.5; Tax=[decimal]0.17
    PriorBuyback=[decimal]22.122; PriorDays=[decimal]91 }
$taxRates = [decimal[]]@(0.173,0.178,0.183,0.188,0.192,0.196,0.2,0.2,0.2,0.2)
$taxCredits = [decimal[]]@(0.12,0.08,0.05,0,0,0,0,0,0,0)
$marketTrough = [decimal]0.12
$cohortTrough = [decimal]0.27
$exposed = [decimal]0.70
$inc = @{
    DeficitClaims=[decimal]185; Principal=[decimal]32.50; OtherPriority=[decimal]58
    CashRecovery=[decimal]65; PortfolioRecovery=[decimal]30; OperatingSale=[decimal]170; Costs=[decimal]10
}
# FY28 quarters Q1-Q3 plus the first 34 days of Q4. GS and Other are per-quarter
# Graphics/Edge inputs. Rows after P1 use equivalent units times net unit prices.
# Base market GW sequence is before the P3 cycle. P3 exposed cohort loss replaces broad loss.
# Prices / hardware cost per MW in USD millions. In the standard build the latter equals price
# times the input cost rate. It does not follow an ASP sensitivity. Graphic units in millions
# and ASP in thousands of USD. Other platform equivalents also in millions.
$marketFunded = [decimal[]]@(58,58,61,65,76,87,96,100,105)
$paths = [ordered]@{
    A=@{Name='Platform Standard'; P=[decimal]0.40; Q=@(142,155,167,179); GS=@(7.8,8.2,8.6,9); Edge=@(1.6,1.7,1.8,2)
        Market=$marketFunded; Share=@(.60,.59,.575,.56,.56,.56,.56,.56,.56); ASP=@(18,17.6,17.9,18,18,18,18,18,18)
        GU=@(73,68,72,74,82,90,97,101,107); GP=@(.365,.35,.36,.365,.357,.35,.343,.34,.335); GSub=@(2.4,2.4,2.5,2.6,2.8,3,3.2,3.3,3.6)
        EU=@(10,10,11,12,14,15,17,18,19); EP=@(.48,.47,.47,.47,.48,.48,.49,.49,.50); ESub=@(1.0,1,1.1,1.2,1.3,1.5,1.7,1.8,2)
        FabEnd=.19; DC=@(.262,.265,.273,.285,.297,.31,.317,.322,.326); InvRisk=@(.008,.037,.013,.009,.010,.010,.010,.010,.01)
        RD=@(.079,.088,.082,.079,.081,.083,.084,.085,.086); SGA=@(.019,.023,.020,.020,.021,.021,.022,.022,.023)
        Cap=@(.044,.042,.040,.038,.035,.033,.031,.030,.030); DA=@(.015,.018,.021,.023,.024,.025,.026,.026,.027)
        AR=@(64,62,61,60,59,58,57,57,57); Inv=@(113,147,115,104,105,104,103,103,103); AP=66
        Support=@(8,8,7,7,6,6,6,6,6,6); Loss=@(0,0,2,1,0,0,0,0,0,0)
        QCost=.267; QRD=.073; QSGA=.018; DebtRate=.055; R=.17
    }
    B=@{Name='Substitutable Compute'; P=[decimal]0.30; Q=@(137,147,155,163); GS=@(7.6,8,8.4,8.7); Edge=@(1.6,1.6,1.7,1.8)
        Market=$marketFunded; Share=@(.55,.51,.455,.43,.405,.38,.36,.34,.34); ASP=@(17.7,16.4,16.2,16,15.75,15.5,15.25,15,15)
        GU=@(72,66,68,71,75,79,83,87,90); GP=@(.35,.34,.343,.345,.339,.332,.327,.321,.315); GSub=@(2.2,2.2,2.3,2.4,2.5,2.7,2.9,3,3.1)
        EU=@(10,10,11,12,13,14,15,16,17); EP=@(.43,.42,.43,.43,.43,.44,.44,.44,.45); ESub=@(1,1,1.1,1.2,1.3,1.4,1.4,1.5,1.5)
        FabEnd=.135; DC=@(.293,.322,.37,.397,.428,.448,.465,.476,.483); InvRisk=@(.009,.040,.016,.011,.011,.011,.011,.011,.011)
        RD=@(.085,.105,.107,.104,.106,.107,.108,.109,.109); SGA=@(.021,.027,.028,.027,.028,.029,.030,.031,.031)
        Cap=@(.043,.041,.038,.035,.032,.030,.029,.028,.028); DA=@(.015,.018,.021,.023,.024,.025,.025,.025,.025)
        AR=@(65,64,64,63,63,63,63,63,63); Inv=@(120,155,128,112,110,109,108,108,108); AP=64
        Support=@(8,7,6,5,4,4,4,4,4,4); Loss=@(0,0,3,2,0,0,0,0,0,0)
        QCost=.277; QRD=.076; QSGA=.019; DebtRate=.059; R=0
    }
    C=@{Name='Funding Retrenchment'; P=[decimal]0.15; Q=@(131,137,132,126); GS=@(7.4,7.7,7.8,7.5); Edge=@(1.5,1.5,1.5,1.5)
        Market=@(45,45,43,45,49,53,56,57.5,60); Share=@(.60,.53,.52,.52,.525,.53,.53,.53,.53); ASP=@(16.7,14.2,14.6,15,15,15,15,15,15)
        GU=@(66,60,65,67,70,73,77,80,82); GP=@(.35,.33,.34,.345,.342,.338,.334,.33,.328); GSub=@(2.1,2.1,2.2,2.3,2.45,2.6,2.7,2.8,3)
        EU=@(8,8,9,10,11,11,12,12,13); EP=@(.38,.38,.39,.39,.40,.41,.41,.42,.43); ESub=@(.9,.9,.9,1,1,1.1,1.2,1.3,1.4)
        FabEnd=.16; DC=@(.322,.355,.393,.381,.382,.384,.386,.388,.389); InvRisk=@(.02,.080,.025,.015,.013,.013,.013,.013,.013)
        RD=@(.089,.126,.118,.103,.102,.101,.101,.101,.102); SGA=@(.025,.038,.035,.031,.030,.030,.03,.03,.03)
        Cap=@(.040,.034,.028,.029,.031,.031,.030,.030,.030); DA=@(.015,.019,.024,.025,.026,.026,.026,.027,.027)
        AR=@(70,80,75,69,65,63,62,62,62); Inv=@(130,183,153,125,118,111,109,109,109); AP=62
        Support=@(7,8,5,3,2,2,2,2,2,2); Loss=@(0,4,16,13,6,2,0,0,0,0)
        QCost=.310; QRD=.085; QSGA=.022; DebtRate=.068; R=.14
    }
    D=@{Name='Export Fragmentation'; P=[decimal]0.10; Q=@(134,140,144,146); GS=@(7.5,7.8,8,8.1); Edge=@(1.5,1.6,1.6,1.6)
        Market=$marketFunded; Share=@(.49,.42,.385,.36,.32,.29,.27,.25,.25); ASP=@(17.2,15.7,15.9,16,15.8,15.55,15.3,15,15)
        GU=@(66,60,64,65,65,66,67,67,68); GP=@(.347,.333,.34,.344,.341,.338,.335,.332,.331); GSub=@(2,2,2.1,2.2,2.2,2.3,2.4,2.5,2.5)
        EU=@(7,7,7,8,8,8,8,8,8); EP=@(.30,.30,.30,.30,.31,.31,.33,.34,.35); ESub=@(.7,.7,.75,.8,.8,.85,.9,.9,.95)
        FabEnd=.145; DC=@(.327,.369,.402,.415,.421,.426,.433,.444,.448); InvRisk=@(.023,.072,.036,.021,.018,.016,.016,.015,.015)
        RD=@(.092,.119,.113,.106,.107,.107,.108,.108,.108); SGA=@(.027,.036,.034,.033,.033,.033,.033,.033,.033)
        Cap=@(.042,.039,.035,.034,.033,.032,.031,.031,.031); DA=@(.015,.019,.022,.024,.025,.025,.026,.026,.026)
        AR=@(70,78,73,69,67,66,65,65,65); Inv=@(122,170,145,127,120,118,116,116,116); AP=62
        Support=@(8,8,7,5,4,4,3,3,3,3); Loss=@(0,3,15,7,3,0,0,0,0,0)
        QCost=.294; QRD=.080; QSGA=.022; DebtRate=.066; R=.13
    }
    E=@{Name='Foundry Interruption'; P=[decimal]0.04; Q=@(134,143,151,156); GS=@(7.5,7.9,8.1,8.4); Edge=@(1.5,1.6,1.6,1.7)
        Market=@(51,50,51,55,66,76,86,91,95); Share=@(.32,.23,.24,.26,.275,.29,.30,.31,.31); ASP=@(17.8,17.3,16.8,16,15.7,15.4,15.2,15,15)
        GU=@(51,46,52,54,61,66,71,74,77); GP=@(.35,.344,.335,.336,.336,.332,.329,.325,.32); GSub=@(1.9,1.9,2,2.1,2.2,2.3,2.4,2.5,2.6)
        EU=@(5,6,7,7,8,9,9,10,10); EP=@(.33,.34,.35,.36,.37,.38,.39,.40,.41); ESub=@(.6,.6,.7,.75,.8,.85,.9,.95,1)
        FabEnd=.14; DC=@(.410,.48,.485,.458,.449,.440,.435,.443,.445); InvRisk=@(.034,.098,.046,.038,.028,.020,.016,.015,.015)
        RD=@(.118,.156,.139,.127,.116,.112,.11,.11,.11); SGA=@(.031,.048,.044,.039,.037,.035,.035,.035,.035)
        Cap=@(.061,.074,.058,.047,.039,.036,.034,.032,.032); DA=@(.016,.023,.030,.031,.031,.030,.030,.030,.030)
        AR=@(74,78,75,70,68,67,66,65,65); Inv=@(153,195,155,137,123,115,113,113,113); AP=60
        Support=@(7,12,15,12,8,7,5,4,4,4); Loss=@(0,5,19,9,5,1,0,0,0,0)
        QCost=.284; QRD=.079; QSGA=.021; DebtRate=.074; R=0
    }
}
$edgeCogsStart = [decimal]0.43
$graphicsCogsStart = [decimal]0.40
$graphicsCogsEnd = [decimal]0.46
$unallocatedMin = [decimal]0  # corporate overhead included in consolidated R&D and SG&A
$prefadePeriod = 5

# Historical operating capital book bridge for comparison; cash and nonoperating investment exclusions.
# FY25 and FY26 balance sheet inputs from FY26 10-K. FY24 from FY25 10-K.
$history = @(
    @{Year='FY24'; EBIT=32.972; CashTax=6.549; Pretax=33.818; Equity=42.978; Debt=9.709; Liquid=25.984; Private=1.321; Reserve=1.2},
    @{Year='FY25'; EBIT=81.453; CashTax=15.118; Pretax=84.026; Equity=79.327; Debt=8.463; Liquid=43.210; Private=3.387; Reserve=2.6},
    @{Year='FY26'; EBIT=130.387; CashTax=20.288; Pretax=141.450; Equity=157.293; Debt=8.468; Liquid=62.556; Private=22.251; Reserve=4.3}
)

# Candidate tests, calibrated in input units. Bounds are judgments informed by research.
# Screen once before follow-up search. After analysis, edit the base fields above or apply a named input.
$screen = @(
    @{Key='Ashare'; Low=[decimal]0.45; High=[decimal]0.66; Base=[decimal]0.56},
    @{Key='Bshare'; Low=[decimal]0.25; High=[decimal]0.43; Base=[decimal]0.34},
    @{Key='Cshare'; Low=[decimal]0.44; High=[decimal]0.61; Base=[decimal]0.53},
    @{Key='Dshare'; Low=[decimal]0.17; High=[decimal]0.34; Base=[decimal]0.25},
    @{Key='Eshare'; Low=[decimal]0.23; High=[decimal]0.41; Base=[decimal]0.31},
    @{Key='Market'; Low=[decimal]80; High=[decimal]135; Base=$baseMarketGW},
    @{Key='DCcost'; Low=[decimal]-0.055; High=[decimal]0.075; Base=[decimal]0},
    @{Key='Price'; Low=[decimal]14.5; High=[decimal]22; Base=[decimal]18},
    @{Key='G'; Low=[decimal]0.025; High=[decimal]0.041; Base=[decimal]0.035},
    @{Key='Return'; Low=[decimal]0.125; High=[decimal]0.23; Base=[decimal]0.17},
    @{Key='Creturn'; Low=[decimal]0.105; High=[decimal]0.185; Base=[decimal]0.14},
    @{Key='Dreturn'; Low=[decimal]0.102; High=[decimal]0.165; Base=[decimal]0.13},
    @{Key='Cycle'; Low=[decimal]0.16; High=[decimal]0.38; Base=[decimal]0.27},
    @{Key='Tax'; Low=[decimal]0.17; High=[decimal]0.245; Base=[decimal]0.20},
    @{Key='ARDays'; Low=[decimal]-8; High=[decimal]18; Base=[decimal]0},
    @{Key='Capex'; Low=[decimal]-0.009; High=[decimal]0.016; Base=[decimal]0},
    @{Key='Claims'; Low=[decimal]0.35; High=[decimal]2.3; Base=[decimal]1},
    @{Key='Refi'; Low=[decimal]-0.008; High=[decimal]0.018; Base=[decimal]0},
    @{Key='Private'; Low=[decimal]0.30; High=[decimal]0.85; Base=[decimal]0.60},
    @{Key='CashReserve'; Low=[decimal]6; High=[decimal]16; Base=[decimal]10},
    @{Key='RD'; Low=[decimal]-0.018; High=[decimal]0.027; Base=[decimal]0}
)
