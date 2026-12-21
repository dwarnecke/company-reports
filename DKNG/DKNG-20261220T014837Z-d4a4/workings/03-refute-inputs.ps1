$ErrorActionPreference = 'Stop'

# USD millions unless noted. Rates are decimals. Volume knots are in billions.
# Primary calibration and filing locations are in 02-model-sources.md.
$valuationDate = [datetime]'2026-12-19'
$treasury = 0.0498
$equityPremium = 0.0462
$terminalGrowth = 0.030
$shares = 545.378090
$optionCount = 15.447
$optionStrike = 10.34
$financial = @{
    Cash=1100.921; Restricted=11.402; UserCash=557.020; UserClaims=1029.824
    AR=100.449; Prepaid=121.519; AP=858.953; OtherCurrent=17.997
    PPE=90.734; Intangibles=809.503; Goodwill=1597.647; ROU=76.790
    Affiliate=46.572; Deposits=98.839; BookEquity=179.636
    LeaseCurrent=8.762; LeaseLong=80.965; LegacyIncomeTax=100.079
    OtherLong=141.700; DFSReserve=91.800; EarnoutCurrent=2.903; EarnoutLong=26.090
    Convert=945.0; Term1=591.0; Term2=700.0; CurrentTerm=13.0
    Term1Spot=0.0554; Term2Spot=0.0567; RevolverCommitment=750; RevolverFeeRate=.0030
    '9MRevenue'=4418.374; '9MAdjEBITDA'=-34.449
}
$fiscal26 = @{
    Revenue=6450.0; AdjEBITDA=225.0; Q4Sports=1255.0; Q4Casino=605.0
    Q4Pred=35.0; Q4PlayerYield=5.0; Q4Capex=63.0; Q4VendorAndPlayerCashUse=50.0
    Q4CashTax=8.0; Q4RSUWithholding=24.0
    Q4AdjEBITDAAddbacks=22.0; Q4SBC=88.0; Q4DA=77.0
}
$cutoff = @{
    FY26QuarterDays=92; ElapsedDays=80; FY27TailPct=.041
    OtherOperatingWCMove=50.0; MinimumCashRate=.0675
    AffiliateUnfunded=20.1
}
$tax = @{
    Federal=.21; StateNet=.0395; FederalLegacy=600.0; FederalNew=3700.0
    FederalCap=.80; StateOpening=2200.0; StateCap=.25
    FederalCredit=22.5; StateCredit=7.0; AnnualLegacyExpiry=100.0
    InterestATILimit=.30; CreditUseCap=.25; ForeignAndStateCashFloor=8.0
    StateExpirationYear=2045; StateCreditExpirationYear=2035; FederalCreditExpirationYear=2040
    FiniteShieldMaxYears=30
}
$operations = @{
    TTM=6407.567; ARRate=.0157; PrepaidRate=.0190; APRateStart=.126
    APRateEnd=.122; UserCashRate=.087; PlayerCashYield=.031; FixedRestricted=11.402
    LeaseAnnualGrowth=.020; PropertyCapexRate=.0038
    MaintenanceDA=.022; RecurringSBCStart=.047; RecurringSBCEnd=.029
    CoreTechStart=.061; CoreTechEnd=.052; CorporateStart=.069; CorporateEnd=.058
    SportsDirectStart=.166; SportsDirectEnd=.160; CasinoDirectStart=.231; CasinoDirectEnd=.215
    OtherDirect=.37; PredictionClearingPerContract=.0045; PredictionCashCostRate=.075
    PredictionCollateralPerBillion=.65; CashRefiFeeRate=.01
    AcquisitionDA=@(125,115,105,85,65,40,25,10,5,0)
    Demand=@(1,.914,.940,.970,.990,1,1,1,1,1)
    CostCycle=@(0,.017,.010,.005,.002,0,0,0,.003,.006)
    PromoCycle=@(0,.016,.010,.005,.002,0,0,0,.004,.008)
}
$distress = @{
    DatePeriod=2; UnrestrictedCash=520.0; VentureRecovery=15.0
    TransferableEBITDA=185.0; AppraisedMultiple=5.0; PriorityCost=180.0
    OtherResidualClaims=125.0; NetRevolverDraw=0.0
}

# Volume knots are for periods 1, 3, 5, 7, 9 and 10, before the demand shock.
# Other vectors are periods 1, 5 and 10, except PredSpend (periods 1, 3, 5, 10).
# Sports gross win = handle x hold; casino gross win is before incentives.
# Prediction brokerage/exchange/market-making rates in dollars per contract.
# Capex rates below are cash software, other is licensed assets and investment.
$cases = [ordered]@{
    S=@{
        Name='State-Led Growth'; P=.35; Research5=9400; Research10=12800
        Handle=@(59.3,70,77,84,89,92); Casino=@(2.67,3.6,4.38,5.30,5.96,6.20)
        Volume=@(20,7,7,7.2,7.5,7.8); Other=@(.382,.455,.517)
        Hold=@(.106,.109,.109); SportPromo=@(.305,.272,.270); CasinoPromo=@(.22,.19,.18)
        SportTax=@(.265,.265,.267); CasinoTax=@(.250,.250,.253)
        ExFee=@(.011,.010,.010); BrokerFee=@(.009,.007,.006); Maker=@(.004,.002,.001)
        PredPromo=@(.145,.12,.10); PredSpend=@(475,82,75,80)
        CoreMarketing=@(.184,.175,.173); Software=@(.029,.030,.032); OtherCapital=@(.0035,.0045,.0060)
        Refi=.066; TerminalDebtCost=.060
    }
    C=@{
        Name='Casino Legalization'; P=.15; Research5=12100; Research10=17000
        Handle=@(59.3,72,80,87,93,96); Casino=@(2.67,4.8,6.74,8.71,10.42,10.86)
        Volume=@(20,7.4,7.8,8.0,8.4,8.8); Other=@(.382,.459,.536)
        Hold=@(.106,.109,.109); SportPromo=@(.305,.272,.270); CasinoPromo=@(.22,.205,.18)
        SportTax=@(.265,.266,.267); CasinoTax=@(.250,.282,.272)
        ExFee=@(.011,.010,.010); BrokerFee=@(.009,.007,.006); Maker=@(.004,.002,.001)
        PredPromo=@(.145,.12,.10); PredSpend=@(475,85,78,84)
        CoreMarketing=@(.186,.187,.171); Software=@(.030,.034,.034); OtherCapital=@(.004,.008,.0085)
        Refi=.064; TerminalDebtCost=.058
    }
    E=@{
        Name='Exchange Breakthrough'; P=.20; Research5=12800; Research10=18800
        Handle=@(59.0,70,79,90,99,102); Casino=@(2.67,3.63,4.7,5.75,6.72,6.99)
        Volume=@(32,65,108,145,183,193); Other=@(.381,.457,.511)
        Hold=@(.106,.110,.111); SportPromo=@(.305,.273,.262); CasinoPromo=@(.22,.19,.18)
        SportTax=@(.265,.265,.267); CasinoTax=@(.250,.251,.253)
        ExFee=@(.0115,.011,.010); BrokerFee=@(.010,.009,.0085); Maker=@(.005,.004,.004)
        PredPromo=@(.15,.10,.08); PredSpend=@(688,640,890,1500)
        CoreMarketing=@(.184,.178,.174); Software=@(.033,.036,.037); OtherCapital=@(.005,.008,.0095)
        Refi=.066; TerminalDebtCost=.060
    }
    D=@{
        Name='Exchange Displacement'; P=.15; Research5=6600; Research10=8500
        Handle=@(58.7,55,58,64,66,68); Casino=@(2.65,2.9,3.25,3.55,3.81,3.95)
        Volume=@(24,17,13,13,13.5,14); Other=@(.372,.462,.568)
        Hold=@(.105,.098,.097); SportPromo=@(.310,.315,.300); CasinoPromo=@(.221,.206,.197)
        SportTax=@(.265,.272,.275); CasinoTax=@(.250,.253,.254)
        ExFee=@(.011,.010,.009); BrokerFee=@(.008,.006,.006); Maker=@(.004,.003,.002)
        PredPromo=@(.16,.13,.12); PredSpend=@(655,238,120,108)
        CoreMarketing=@(.190,.195,.178); Software=@(.032,.028,.028); OtherCapital=@(.0045,.004,.0045)
        Refi=.085; TerminalDebtCost=.070
    }
    T=@{
        Name='Tax Squeeze'; P=.08; Research5=7500; Research10=9600
        Handle=@(58.0,61,63,67,70,72); Casino=@(2.66,3.16,3.65,4.39,4.78,4.98)
        Volume=@(18,8,7.4,7.2,7.3,7.6); Other=@(.372,.430,.505)
        Hold=@(.106,.107,.106); SportPromo=@(.307,.339,.335); CasinoPromo=@(.22,.212,.205)
        SportTax=@(.269,.328,.325); CasinoTax=@(.255,.303,.306)
        ExFee=@(.011,.010,.010); BrokerFee=@(.009,.007,.006); Maker=@(.004,.002,.002)
        PredPromo=@(.15,.12,.10); PredSpend=@(455,87,73,74)
        CoreMarketing=@(.183,.178,.163); Software=@(.029,.028,.030); OtherCapital=@(.0035,.0035,.005)
        Refi=.077; TerminalDebtCost=.065
    }
    M=@{
        Name='Concession Reset'; P=.05; Research5=9300; Research10=12700
        Handle=@(59.3,69,76,82.9,87.9,90.8); Casino=@(2.67,3.6,4.38,5.30,5.96,6.20)
        Volume=@(20,7,7,7.2,7.5,7.8); Other=@(.382,.455,.517)
        Hold=@(.106,.109,.109); SportPromo=@(.305,.272,.270); CasinoPromo=@(.22,.19,.18)
        SportTax=@(.265,.265,.267); CasinoTax=@(.250,.250,.253)
        ExFee=@(.011,.010,.010); BrokerFee=@(.009,.007,.006); Maker=@(.004,.002,.001)
        PredPromo=@(.145,.12,.10); PredSpend=@(475,82,75,80)
        CoreMarketing=@(.184,.1745,.1725); Software=@(.029,.030,.032); OtherCapital=@(.0035,.0045,.0060)
        Refi=.066; TerminalDebtCost=.060
    }
}
