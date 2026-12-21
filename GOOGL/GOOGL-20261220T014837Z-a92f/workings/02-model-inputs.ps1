# USD billions and billions of shares unless stated. December 19, 2026 valuation.
$ValuationDate = [datetime]'2026-12-19'
$Treasury = 0.0498d
$Premium = 0.0462d
$DiscountRate = $Treasury + $Premium
$Growth = 0.036
$Shares = 12.4550105
$AssumedPreferredPrincipal = 19.25
$PreferredCoupon = 0.0625
$Observed = @{
    Q3 = @{ Search=63.350; Video=11.207; Network=7.455; Consumer=14.290; Cloud=30.709; Bets=0.372 }
    Q4FY25 = @{ Search=63.073; Video=11.383; Network=7.828; Consumer=13.578; Cloud=17.664; Bets=0.370 }
    NineMonths26 = @{ Search=187.020; Video=32.145; Network=21.729; Consumer=39.585; Cloud=75.505; Bets=1.165 }
    Q4FY26 = @{ Search=70.5; Video=12.7; Network=7.95; Consumer=16.1; Core=13.6; AI=15.0; Workspace=4.55; Systems=5.8; Bets=0.44 }
    Fiscal26CapexMidpoint=200.0; CapexNineMonths=131.953; SeptemberCashDebtSecurities=174.698
    SeptemberPrincipal=127.485; SeptemberDebtCarrying=126.118; FinanceLeases=3.705
    NovemberParentProceeds=14.3721578415; WaymoOctoberDebt=5.0; SeptemberNci=6.9
    SeptemberPPe=372.827; SeptemberGoodwill=58.117; SeptemberIntangibles=8.817
    SeptemberReceivables=72.784; SeptemberInventory=13.308; OtherOperatingCurrent=13.0; OtherOperatingNoncurrent=15.0
    SeptemberAP=21.975; SeptemberCompensation=17.729; SeptemberRevenueShare=11.051
    SeptemberOtherOperatingAccrual=17.5; SeptemberDeferredRevenue=12.6; SeptemberCapitalAccrual=21.398
    SeptemberRou=20.273; SeptemberOperatingLease=20.508
}
$Bridge = @{
    MinimumCash=35.0; QuarterOCF=52.0; CommonDividend=2.705; PreferredDividend=0.301
    AnthropicCashInvestment=10.0; AnthropicShares=1.774959745; AnthropicPublicReference=155.07; AnthropicDiscount=0.25; AnthropicTaxBasis=18.0
    SpaceXShares=0.5511895; SpaceXReference=154.00; SpaceXDiscount=0.15; SpaceXTaxBasis=4.0
    OtherPublic=15.2; OtherPublicTaxBasis=8.0; OtherPrivate=32.0; OtherPrivateTaxBasis=22.0; OtherPrivateDiscount=0.25
    RealizationTax=0.23; ExistingLitigation=13.807; NewFtc=1.0; LegacyTaxClaims=7.0; GFiberProceeds=4.5
    EquityFundingCommitmentsReserved=6.0; RestrictedCashReserve=2.0
}
$SegmentNames = 'Services','Cloud','Bets','Shared'
$SeptemberCapitalShares = @{ Services=.51; Cloud=.43; Bets=.025; Shared=.035 }
$SeptemberCipTotal = 145.270
$FastCapitalShare = @{ Services=.65; Cloud=.67; Bets=.87; Shared=.55 }
$CapitalEngine = @{ CompletionOfOpeningCip=.55; ImmediatePlacement=.62; FastRemainingLife=4.4; SlowRemainingLife=17.0; FastNewLife=6.0; SlowNewLife=22.0 }
$RevenueLines = 'Search','Video','Network','Consumer','Core','AI','Workspace','Systems'
# Each four-element driver is P2-5 volume and price/mix, then P6+ volume and price/mix.
$BaseDrivers = @{
    Search=@(.052,.030,.051,.024); Video=@(.079,.030,.064,.025); Network=@(-.040,.006,-.020,.004)
    Consumer=@(.080,.037,.058,.026); Core=@(.112,-.005,.075,-.004); AI=@(.245,-.065,.164,-.043)
    Workspace=@(.074,.033,.062,.027); Systems=@(.055,-.042,.075,-.039)
}
$TerminalDrivers = @{ Search=@(.028,.013); Video=@(.036,.010); Network=@(-.005,.008); Consumer=@(.029,.016); Core=@(.043,.003); AI=@(.060,-.009); Workspace=@(.034,.014); Systems=@(.047,-.010) }
$Scenarios = [ordered]@{
    B01=@{ Name='Integrated Adaptation'; Probability=.40d; Years=10; Target5=800; Target10=1200; PeakCapex=277; P1Search=290; P1Video=51.2; P1Network=29.4; P1Consumer=65.5; P1Core=63; P1AI=72; P1Workspace=17.5; P1Systems=29; EndTac=.159; ServeEnd=.062; MarketingEnd=.087; ResearchEnd=.087; CloudRunEnd=.284; CloudOpexEnd=.209; SharedEnd=.042; SBCEnd=.044; EndServiceCapex=.124; EndCloudCapex=.281; ROIC=.120; Rate=.0475; Tax=.205; Reset=0; GrowthBets=$false }
    B02=@{ Name='Merchant TPU Standard'; Probability=.20d; Years=20; Target5=950; Target10=1550; PeakCapex=299; P1Search=290; P1Video=51.2; P1Network=29.4; P1Consumer=65.5; P1Core=66; P1AI=85; P1Workspace=18.5; P1Systems=37; EndTac=.159; ServeEnd=.058; MarketingEnd=.087; ResearchEnd=.086; CloudRunEnd=.241; CloudOpexEnd=.204; SharedEnd=.042; SBCEnd=.043; EndServiceCapex=.120; EndCloudCapex=.253; ROIC=.120; Rate=.0475; Tax=.205; Reset=0; GrowthBets=$false }
    B03=@{ Name='Intent Migration'; Probability=.15d; Years=10; Target5=610; Target10=800; PeakCapex=261; P1Search=280; P1Video=50.0; P1Network=28.7; P1Consumer=64; P1Core=60; P1AI=67; P1Workspace=17; P1Systems=27; EndTac=.169; ServeEnd=.085; MarketingEnd=.099; ResearchEnd=.093; CloudRunEnd=.310; CloudOpexEnd=.221; SharedEnd=.048; SBCEnd=.048; EndServiceCapex=.117; EndCloudCapex=.287; ROIC=.108; Rate=.054; Tax=.206; Reset=0; GrowthBets=$false }
    B04=@{ Name='Access Opens'; Probability=.10d; Years=10; Target5=700; Target10=955; PeakCapex=270; P1Search=286; P1Video=50.8; P1Network=28.4; P1Consumer=63.5; P1Core=62; P1AI=69; P1Workspace=17; P1Systems=28; EndTac=.119; ServeEnd=.075; MarketingEnd=.108; ResearchEnd=.090; CloudRunEnd=.307; CloudOpexEnd=.218; SharedEnd=.046; SBCEnd=.047; EndServiceCapex=.122; EndCloudCapex=.290; ROIC=.108; Rate=.052; Tax=.211; Reset=0; GrowthBets=$false }
    B05=@{ Name='Capacity Unwind'; Probability=.09d; Years=10; Target5=665; Target10=910; PeakCapex=248; P1Search=287; P1Video=50.5; P1Network=29.1; P1Consumer=64; P1Core=59; P1AI=64; P1Workspace=17.2; P1Systems=24; EndTac=.160; ServeEnd=.071; MarketingEnd=.093; ResearchEnd=.092; CloudRunEnd=.312; CloudOpexEnd=.231; SharedEnd=.046; SBCEnd=.047; EndServiceCapex=.123; EndCloudCapex=.244; ROIC=.110; Rate=.062; Tax=.210; Reset=1; GrowthBets=$false }
    B06=@{ Name='Robotaxi Scale'; Probability=.05d; Years=10; Target5=825; Target10=1275; PeakCapex=280; P1Search=290; P1Video=51.2; P1Network=29.4; P1Consumer=65.5; P1Core=63; P1AI=72; P1Workspace=17.5; P1Systems=29; EndTac=.159; ServeEnd=.062; MarketingEnd=.087; ResearchEnd=.087; CloudRunEnd=.284; CloudOpexEnd=.209; SharedEnd=.042; SBCEnd=.044; EndServiceCapex=.124; EndCloudCapex=.281; ROIC=.120; Rate=.0475; Tax=.207; Reset=0; GrowthBets=$true }
}
$DriverOverrides = @{
    B02=@{ Core=@(.159,-.008,.123,-.007); AI=@(.357,-.065,.257,-.061); Workspace=@(.090,.030,.078,.022); Systems=@(.226,-.036,.169,-.052) }
    B03=@{ Search=@(-.033,-.011,.004,.001); Video=@(.061,.016,.045,.015); Network=@(-.072,.004,-.045,.004); Consumer=@(.068,.032,.049,.020); Core=@(.098,-.006,.069,-.004); AI=@(.202,-.074,.147,-.051); Systems=@(.021,-.060,.063,-.047) }
    B04=@{ Search=@(.006,.003,.032,.015); Video=@(.071,.023,.055,.019); Network=@(-.124,-.027,-.047,-.004); Consumer=@(.074,.015,.052,.014); Core=@(.103,-.006,.071,-.004); AI=@(.215,-.071,.150,-.049); Systems=@(.029,-.056,.063,-.046) }
    B05=@{ Search=@(.049,.026,.047,.020); Video=@(.073,.025,.058,.022); Network=@(-.042,.003,-.024,.004); Consumer=@(.077,.028,.054,.024); Core=@(.064,-.008,.065,-.006); AI=@(.117,-.115,.152,-.069); Workspace=@(.071,.024,.057,.022); Systems=@(-.054,-.079,.034,-.056) }
}
$NormalFleet = @(0.012,0.020,0.032,0.049,0.066,0.085,0.107,0.128,0.155,0.177)
$GrowthFleet = @(0.014,0.030,0.072,0.174,0.430,0.630,0.870,1.140,1.365,1.480)
$Default = @{
    Probability=.01d; Years=3; RetainedLiquid=50; PublicInvestments=45; OtherInvestments=35
    SearchAndVideoProceeds=270; CloudAndHardwareProceeds=70; OtherProceeds=15
    SeniorDebtAndDraws=185; LeaseAndSupplyClaims=117; Backstops=47; TaxLegalAdmin=52
    SubsidiaryAndMinorityClaims=20; Preferred=19.25
}
