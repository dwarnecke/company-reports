# USD millions except USD per user, user counts in millions, and rates.
[decimal]$CnyPerUsd = 6.6710
$ValuationDate = [datetime]'2026-12-04'
[decimal]$TreasuryYield = 0.0508
[decimal]$EquityRiskPremium = 0.0462
[decimal]$StableGrowth = 0.02
[decimal]$Shares = 1552.570984
[decimal]$MinimumCash = 300
[decimal]$UnavailableCash = 550
[decimal]$ListedAvailability = 0.90
[decimal]$AdYieldMultiplier = 0.94
[decimal]$OtherInvestmentAvailability = 0.50
[decimal]$HistoricalPayoutPreDate = 125
[decimal]$CashWithholding = 0.05
[decimal]$PriorNineMonthRevenue = [decimal]25769 / $CnyPerUsd
[decimal]$PriorQuarterRevenue = [decimal]8941 / $CnyPerUsd
[decimal]$MinorityBook = [decimal]2839 / $CnyPerUsd
[decimal]$OtherClaims = [decimal]448 / $CnyPerUsd
$Filed = @{
    Cash=51492; Listed=18608; EquityMethod=2759; OtherInvestments=1074
    Debt=21767; Equity=80581; Assets=122357
    TradeReceivable=3659; Inventory=96; CurrentPrepaid=4132
    TradePayable=7098; DeferredRevenue=4844; CurrentOtherPayable=4232; CurrentPut=218
    Ppe=1645; Land=2236; Intangibles=5550; Goodwill=29773; Rou=296; Lease=329
}
$Notes = @(
    @{Face=[decimal]500; Coupon=[decimal]0.0200; Maturity=2030}
    @{Face=[decimal]500; Coupon=[decimal]0.0505; Maturity=2031}
    @{Face=[decimal]500; Coupon=[decimal]0.0565; Maturity=2036}
)
$FourthQuarter26 = @{
    Music=[decimal]684; Ad=[decimal]175; Events=[decimal]36; Merchandise=[decimal]147
    Licensing=[decimal]33; Audio=[decimal]150; Social=[decimal]179
    CoreMargin=[decimal]0.253; Da=[decimal]62; Capex=[decimal]48; Other=[decimal]12
    Working=[decimal]0; Minority=[decimal]10; Tax=[decimal]0.18
    Royalties=[decimal]284; Delivery=[decimal]74; AdCost=[decimal]59.5
    EventCost=[decimal]29.34; MerchCost=[decimal]108; LicenseCost=[decimal]14.7
    AudioCost=[decimal]88; SocialCost=[decimal]100; Marketing=[decimal]54; Research=[decimal]80; Sbc=[decimal]26
}
# Annual fiscal driver paths. Vectors of length four have knots in FY2027, 2031, 2034 and 2036.
$KnotYears = @(2027,2031,2034,2036)
$Scenario = @{
    A = @{
        Name='Subscription Maturation'; Probability=[decimal]0.50; PreFade=6
        Payers=@(131,137,143,150,156,162,167,173,177,181)
        Standard=@(1.55,1.66,1.76,1.81); Premium=@(3.12,3.37,3.55,3.67)
        PremiumMix=@(.18,.244,.280,.294); LightMix=@(.075,.074,.07,.07); Light=@(.65,.73,.79,.84)
        FreeMusic=@(395,385,376,369); Impressions=@(615,639,663,672); Fill=@(.65,.66,.675,.68); ECPM=@(4.2,4.4,4.55,4.64)
        Shows=@(130,220,270,285); Seats=@(9.0,10.5,11.4,11.8); Ticket=@(76,86,94,97)
        MerchOrders=@(18,24,29,30.7); MerchPrice=@(26,27.8,29.5,30.8)
        LicenseTransactions=@(46,48,49,50); LicenseYield=@(4.85,4.8,4.7,4.65)
        AudioActive=@(118,119,124,126); AudioConversion=@(.119,.125,.131,.135); AudioPrice=@(1.93,1.94,1.97,2.01)
        AudioAdImpressions=@(430,441,452,458); AudioAdFill=@(.57,.60,.62,.63); AudioAdYield=@(4.71,5.03,5.18,5.25)
        AudioLicense=@(39,40,42,43)
        SocialUsers=@(65,47,38,35); SocialConversion=@(.049,.045,.044,.044); GiftYield=@(15.0,14.4,13.4,13.3); SocialOther=@(120,110,100,97)
        MusicRoyalty=@(.398,.387,.398,.416); Marketing=@(.039,.035,.038,.040)
        AudioRights=@(.47,.445,.445,.452); SocialPayout=@(.47,.46,.465,.47)
        Research=@(345,388,456,494); Admin=@(235,260,310,345); Sbc=@(.019,.019,.019,.019)
        Da=@(.046,.035,.032,.033); Capex=@(.034,.035,.038,.042)
        Other=@(.007,.013,.024,.038); Tax=@(.18,.195,.20,.205)
        Ar=@(.109,.109,.109,.11); Prepay=@(.118,.113,.113,.114); Inventory=@(.017,.018,.018,.019)
        Payable=@(.203,.190,.179,.175); Deferred=@(.136,.139,.140,.140); Accrual=@(.118,.109,.103,.100)
        LocalRate=@(.025,.027,.030,.031); RefiSpread=[decimal]0.0095
    }
    B = @{
        Name='Artist Commerce'; Probability=[decimal]0.20; PreFade=7
        Payers=@(132,140,149,157,166,177,188,199,207,211)
        Standard=@(1.55,1.70,1.83,1.88); Premium=@(3.14,3.51,3.96,4.10)
        PremiumMix=@(.184,.261,.323,.346); LightMix=@(.073,.067,.06,.06); Light=@(.65,.75,.82,.88)
        FreeMusic=@(397,417,441,452); Impressions=@(620,665,700,710); Fill=@(.65,.68,.70,.71); ECPM=@(4.25,4.65,5.0,5.08)
        Shows=@(140,330,490,528); Seats=@(9.4,12,15,15.7); Ticket=@(77,90,99,101)
        MerchOrders=@(18.5,30,42,46); MerchPrice=@(26,29,33,34)
        LicenseTransactions=@(46,50,53,54); LicenseYield=@(4.85,4.95,5.15,5.25)
        AudioActive=@(119,131,145,151); AudioConversion=@(.119,.136,.155,.160); AudioPrice=@(1.93,2.07,2.16,2.18)
        AudioAdImpressions=@(435,500,550,567); AudioAdFill=@(.57,.62,.65,.66); AudioAdYield=@(4.71,5.25,5.75,5.85)
        AudioLicense=@(40,50,62,66)
        SocialUsers=@(65,48,38,35); SocialConversion=@(.049,.045,.044,.044); GiftYield=@(15.0,14.5,13.4,13.3); SocialOther=@(120,111,100,97)
        MusicRoyalty=@(.399,.390,.390,.402); Marketing=@(.040,.047,.041,.041)
        AudioRights=@(.47,.463,.446,.450); SocialPayout=@(.47,.46,.465,.47)
        Research=@(355,460,575,630); Admin=@(244,327,426,473); Sbc=@(.019,.021,.021,.021)
        Da=@(.046,.036,.035,.036); Capex=@(.036,.042,.047,.050)
        Other=@(.012,.022,.030,.036); Tax=@(.18,.20,.205,.21)
        Ar=@(.113,.111,.110,.110); Prepay=@(.12,.125,.13,.13); Inventory=@(.019,.023,.026,.026)
        Payable=@(.202,.183,.174,.173); Deferred=@(.135,.14,.145,.145); Accrual=@(.119,.111,.103,.101)
        LocalRate=@(.026,.030,.032,.033); RefiSpread=[decimal]0.0120
    }
    C = @{
        Name='Discovery Migration'; Probability=[decimal]0.25; PreFade=5
        Payers=@(127,122,117,112,107,100,94,88,85,86)
        Standard=@(1.53,1.49,1.45,1.47); Premium=@(3.11,2.98,2.96,3.00)
        PremiumMix=@(.173,.160,.152,.154); LightMix=@(.083,.116,.145,.151); Light=@(.64,.68,.72,.74)
        FreeMusic=@(380,288,217,206); Impressions=@(600,565,551,560); Fill=@(.645,.622,.60,.61); ECPM=@(4.11,3.75,3.65,3.70)
        Shows=@(123,113,105,105); Seats=@(8.9,8.4,8.3,8.4); Ticket=@(76,75,75,77)
        MerchOrders=@(17,15.2,13.4,13.5); MerchPrice=@(25.5,25.5,25.4,26.0)
        LicenseTransactions=@(44,42,38,38); LicenseYield=@(4.82,4.4,4.45,4.53)
        AudioActive=@(116,100,92,93); AudioConversion=@(.115,.11,.108,.109); AudioPrice=@(1.89,1.86,1.91,1.95)
        AudioAdImpressions=@(410,397,390,399); AudioAdFill=@(.57,.55,.55,.56); AudioAdYield=@(4.55,4.50,4.55,4.62)
        AudioLicense=@(35,32,29,29)
        SocialUsers=@(62,39,28,27); SocialConversion=@(.048,.044,.041,.041); GiftYield=@(14.6,13.4,12.9,13.1); SocialOther=@(113,94,72,73)
        MusicRoyalty=@(.410,.458,.447,.443); Marketing=@(.052,.065,.052,.048)
        AudioRights=@(.478,.50,.474,.470); SocialPayout=@(.475,.49,.478,.475)
        Research=@(350,350,269,251); Admin=@(244,246,204,190); Sbc=@(.020,.022,.020,.020)
        Da=@(.047,.046,.042,.039); Capex=@(.033,.028,.030,.034)
        Other=@(.006,.006,.010,.041); Tax=@(.18,.185,.195,.20)
        Ar=@(.111,.116,.116,.115); Prepay=@(.122,.131,.134,.132); Inventory=@(.017,.019,.019,.018)
        Payable=@(.194,.173,.170,.169); Deferred=@(.131,.112,.104,.106); Accrual=@(.116,.109,.108,.107)
        LocalRate=@(.028,.038,.042,.040); RefiSpread=[decimal]0.0230
    }
}
$Recoveries = @(
    @{Id='D'; Name='Contractual Control Loss'; Probability=[decimal]0.04; Year=5; Cash=1150; Securities=2050; Other=100; Senior=1500; OtherClaims=300; Costs=300}
    @{Id='E'; Name='Financial Restructuring'; Probability=[decimal]0.01; Year=5; Cash=1000; Securities=1250; Other=450; Senior=3263; OtherClaims=250; Costs=350}
)
# Each range changes just its named economic input. Absolute G, cash accessibility and tax;
# path multipliers where the alternative is naturally stated as an equivalent unit, share or rate.
$Ranges = @(
    @{Key='Payer'; Low=[decimal]0.84; High=[decimal]1.12}
    @{Key='Price'; Low=[decimal]0.88; High=[decimal]1.13}
    @{Key='Royalty'; Low=[decimal]-0.045; High=[decimal]0.065}
    @{Key='Access'; Low=[decimal]1250; High=[decimal]200}
    @{Key='Fan'; Low=[decimal]0.72; High=[decimal]1.18}
    @{Key='G'; Low=[decimal]0.005; High=[decimal]0.0325}
    @{Key='Listed'; Low=[decimal]0.72; High=[decimal]0.98}
    @{Key='Tax'; Low=[decimal]-0.025; High=[decimal]0.035}
    @{Key='Capital'; Low=[decimal]0.75; High=[decimal]1.35}
    @{Key='Ad'; Low=[decimal]0.76; High=[decimal]1.19}
    @{Key='Audio'; Low=[decimal]0.75; High=[decimal]1.25}
    @{Key='Overhead'; Low=[decimal]0.91; High=[decimal]1.13}
    @{Key='Working'; Low=[decimal]-0.025; High=[decimal]0.035}
    @{Key='Refi'; Low=[decimal]-0.006; High=[decimal]0.012}
    @{Key='Sbc'; Low=[decimal]-0.004; High=[decimal]0.006}
    @{Key='DA'; Low=[decimal]0.86; High=[decimal]1.14}
    @{Key='DebtShare'; Low=[decimal]0.50; High=[decimal]0.78}
    @{Key='Shares'; Low=[decimal]1530; High=[decimal]1580}
    @{Key='RecoveryD'; Low=[decimal]0; High=[decimal]3000}
    @{Key='Buybacks'; Low=[decimal]0; High=[decimal]215}
    @{Key='OtherAssets'; Low=[decimal]0.20; High=[decimal]0.75}
    @{Key='Minority'; Low=[decimal]0.005; High=[decimal]0.012}
)

