# USD millions, except per-share rates and production units as marked. Model date 2026-12-19.
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$discount = [double]($treasury + $erp)
$shares = 123.827774
$inflation = 0.02
$nationalTax = 0.21
$bookTax = 0.25
$minimumCash = 12.0
$restricted = 58.357
$excess = 0.0
$sepDebtFace = 5003.0
$financeLease = 2.288
$saleLeaseback = 24.0 - 0.684
$sepEquity = 6415.262
$leverage = ($sepDebtFace + $financeLease + $saleLeaseback) /
    ($sepDebtFace + $financeLease + $saleLeaseback + $sepEquity - $excess)
$parentDebtOpen = 2250 + 900 + 750 + 750 + $financeLease + $saleLeaseback
$midDebtOpen = 1002 - 160 + 850
$parentRate = (2250 * .0575 + 900 * .065 + 750 * .0625 + 750 * .06 +
    ($financeLease + $saleLeaseback) * .07) / $parentDebtOpen
$midRate = (842 * .0691 + 850 * .07125) / $midDebtOpen
$midFinancingShare = .92
$outsideShare = .49

# Reported September PPE and intangible base, Paloma PPA, Ridge Runner proxy, and pre-date organic movement.
$sepNetPPE = 12880.951
$palomaProperties = 640.030 + 615.403
$ridgeProperties = 200.0
$preDateCapexNetDepletion = 90.0
$publishedIntangiblesAndGoodwill = 263.883 + 54.864
$openingFixed = $sepNetPPE + $palomaProperties + $ridgeProperties +
    $preDateCapexNetDepletion + $publishedIntangiblesAndGoodwill
$openingReceivablesInventoryPrepaids = 1110.0
$openingTradeOperatingLiabilities = 1370.0
$openingOtherOperatingNet = -287.0
$openingDeferredTax = 1206.0
$openingNciEquity = 365.0
# December availability is undisclosed; reserve half the latest disclosed usable pools for prior-year usage.
$openingFederalNol = 97.3 * .50
$openingFederalCredit = 10.4 * .50
$openingStateCredit = 4.3 * .50
$openingStateNol = 10.0 * .50

# Latest release and December STEO. Q4 capital guidance midstream included its proportionate share;
# gross this to a consolidated number using 92% of the midstream capital attributable to San Mateo.
$q4 = @{
    Oil=137.0; Gas=618.0; Wti=84.0; Henry=3.40; GasBasis=-.60; Hsc=-.43; Waha=-1.40
    Dc=360.0; MidNet=95.0; GasThrough=715.0; WaterThrough=420.0; OilThrough=39.0
}
$reportedHedges = @{
    Q4OilVolume=6.164; Q4OilFloor=52.75; Q4OilCap=66.36
    Q4CallVolume=6.118; Q4CallStrike=100; Q4CallPremiumProxy=20.884
    Q4GasVolume=13.8; Q4GasFloor=3.50; Q4GasCap=6.70
    Q4WahaVolume=13.8; Q4WahaFixed=-2.52
    Oil2027Volume=3.65; Oil2027Floor=55.0; Oil2027Cap=76.0
    WtiReference2027=78.85; WtiQuarters2027=@(85.32,82.66,77.03,70.94); DaysInP1=@(90,91,92,80)
    HscDaily=0.114; HscFixed=-.37
}

# Unit costs and netbacks in constant December 2026 dollars. Volume pairs are kbbl/day and MMcf/day.
$units = @{
    OilBasis=.50; ResidueShare=.85; NglYield=.045; NglWtiFraction=.28
    LeaseFixed=154.0; LeaseVariable=4.00; Transport=1.00; ProductionTax=.079; Plugging=.23
    UpstreamSga=20.0; CorporateCashSga=94.0; Sbc=40.0; CorpDa=2.0; CorpCapex=5.0
    MarketingGasThrough=272.0; MarketingGrossHenryFraction=.88; MarketingSpread=.62
    MidGasFee=1.68; MidOilFee=1.15; MidWaterFee=.85; MidFeeResidualOpen=110.0; MidFeeResidualEnd=90.0
    MidFixed=158.0; MidVariable=143.0; MidGAndA=25.0
    WellDce=13.5; UpstreamDaPerBoe=15.30; MidDepBase=90.0; MidDepCapitalPct=.045
    GasDecline=.28; OilDecline=.33; NwcAssets=.244; NwcLiab=.310; MidNwc=-.035
}
$commonHenry = @(2.91,2.85,3.20,3.45,3.55,3.55,3.55,3.55,3.55,3.55)
$commonBasis = @(-.39,-.52,-.45,-.40,-.38,-.39,-.40,-.41,-.42,-.42)
$commonHsc = @(-.42,-.46,-.41,-.39,-.38,-.38,-.38,-.38,-.38,-.38)
$cases = [ordered]@{
    B=@{
        Name='Marginal Shale'; Probability=.45; G=.020; Size5=5200; Size10=5000
        Wti=@(78,47,60,68,71,68,64,69,67,67); Wells=@(112,74,111,123,125,123,121,120,120,120)
        OilWell=.40; GasWell=1.83; WellCost=1.00; LeaseAdj=0; DaAdj=0
        MidGas=@(805,810,900,1000,1030,1040,1050,1050,1050,1050); MidCap=@(270,240,175,145,130,130,130,130,130,130)
        Acre=@(105,60,95,100,105,105,105,105,105,105); MidExternal=.34; AdjGas=0
    }
    L=@{
        Name='Abundant Barrels'; Probability=.20; G=.010; Size5=3700; Size10=3000
        FirstYearParentPaydown=700.0
        Wti=@(77,44,51,57,57,53,52,57,55,55); Wells=@(108,67,83,90,89,86,83,82,82,82)
        OilWell=.39; GasWell=1.70; WellCost=.95; LeaseAdj=.15; DaAdj=-.25
        MidGas=@(796,775,811,865,873,864,855,850,846,842); MidCap=@(245,170,115,105,97,95,95,95,95,95)
        Acre=@(80,22,40,48,45,39,35,35,35,35); MidExternal=.38; AdjGas=-.20
    }
    H=@{
        Name='Scarce Replacement'; Probability=.15; G=.020; Size5=6100; Size10=6400
        Wti=@(80,49,64,78,85,84,81,84,83,83); Wells=@(116,80,120,132,137,137,136,135,135,135)
        OilWell=.43; GasWell=1.89; WellCost=1.11; LeaseAdj=.45; DaAdj=.35
        MidGas=@(817,822,930,1070,1125,1150,1170,1180,1180,1180); MidCap=@(280,255,204,170,151,145,145,145,145,145)
        Acre=@(110,75,105,123,130,130,130,130,130,130); MidExternal=.33; AdjGas=.15
    }
    U=@{
        Name='Woodford Repeatability'; Probability=.10; G=.020; Size5=5700; Size10=6200
        Wti=@(78,47,60,68,71,68,64,69,67,67); Wells=@(114,76,116,129,135,139,140,140,140,140)
        OilWell=.40; GasWell=1.83; WellCost=1.00; LeaseAdj=.20; DaAdj=.15; WoodfordExtraDce=5.5
        MidGas=@(810,820,965,1075,1150,1210,1240,1260,1270,1270); MidCap=@(277,250,205,168,160,152,147,147,147,147)
        Acre=@(110,65,105,115,120,120,120,120,120,120); MidExternal=.31; AdjGas=.05
    }
    I=@{
        Name='Core Inventory Loss'; Probability=.05; G=.010; Size5=4300; Size10=3100
        Wti=@(78,47,60,68,71,68,64,69,67,67); Wells=@(112,72,106,103,96,86,81,79,79,79)
        OilWell=.40; GasWell=1.83; WellCost=1.01; LeaseAdj=.60; DaAdj=.85
        MidGas=@(805,800,884,921,922,898,875,853,840,830); MidCap=@(270,230,160,125,111,103,98,96,95,95)
        Acre=@(105,52,70,65,54,45,42,41,40,40); MidExternal=.38; AdjGas=0
    }
    M=@{
        Name='Disposal Bottleneck'; Probability=.03; G=.015; Size5=4600; Size10=4100
        Wti=@(78,47,60,68,71,68,64,69,67,67); Wells=@(112,74,101,104,106,108,108,108,107,107)
        OilWell=.40; GasWell=1.83; WellCost=1.02; LeaseAdj=1.15; DaAdj=.15
        MidGas=@(805,795,838,891,923,942,957,966,980,985); MidCap=@(270,213,136,112,109,105,100,93,87,85)
        Acre=@(105,48,67,70,72,70,65,60,55,55); MidExternal=.35; AdjGas=-.06
    }
}
$defaultInputs = @{
    Probability=.02; Period=2; PdpBoe=422.748; PdpUnit=8.0; NonProducingSale=500.0
    MidEbitda=350.0; MidSaleMultiple=5.5; MidFees=60.0
    WorkingRecovery=70.0; Retirement=275.0; ContractClaims=220.0
    FeesTaxes=225.0; CollarsAndOtherFinancingClaims=100.0
}
# EBIT, year-end debt and year-end total equity, GAAP USD millions. Annual 25% normalized operating tax.
$historicalReturns = @(
    @{Year=2022; Ebit=1759.270; Debt=1160.245; Equity=3317.091}
    @{Year=2023; Ebit=1209.322; Debt=2206.627; Equity=4127.688}
    @{Year=2024; Ebit=1434.698; Debt=3325.408; Equity=5457.432}
    @{Year=2025; Ebit=1226.542; Debt=3402.102; Equity=5996.652}
)
