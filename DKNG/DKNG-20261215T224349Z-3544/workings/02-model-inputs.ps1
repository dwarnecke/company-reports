# USD billions, millions of users/shares, and decimal rates.
$Inputs = [ordered]@{
    Treasury = [decimal]0.0484
    ERP = [decimal]0.0462
    Growth = [decimal]0.035
    Shares = [decimal]545.378090
    OpeningGrossDebt = [decimal]2.236
    Convertible = [decimal]0.945
    TermB1 = [decimal]0.591
    TermB2 = [decimal]0.700
    B1Coupon = [decimal]0.0554
    B2Coupon = [decimal]0.0567
    FiledDebtCarrying = [decimal]2.193480
    FiledEquity = [decimal]0.179636
    FiledCash = [decimal]1.100921
    EquityInvestment = [decimal]0.046572
    UnfundedVentureCommitments = [decimal]0.0201
    MinCash = [decimal]0.400
    UserCash = [decimal]0.557020
    UserLiabilities = [decimal]1.029824
    TradeAssets = [decimal]0.221968
    TradeLiabilities = [decimal]0.876950
    ProductiveAssets = [decimal]0.900237
    Goodwill = [decimal]1.597647
    OtherOpAssets = [decimal]0.187031
    OtherOpLiabilities = [decimal]0.331506
    RevolverAvailable = [decimal]0.7381
    PreQ4Days = [decimal]76
    Q4Days = [decimal]92
    FY26AdjustedEBITDA = [decimal]0.225
    YTD26AdjustedEBITDA = [decimal](-0.034449)
    StubCapex = [decimal]0.059
    StubTax = [decimal]0.003
    StubDebtInterest = [decimal]0.0181
    StubOtherCash = [decimal]0.020
    Q4Product = @([decimal]1.350,[decimal]0.031626,[decimal]0.540,[decimal]0.110)
    Q4Fraction = @([decimal]0.35,[decimal]0.31,[decimal]0.28,[decimal]0.32)
    FederalRate = [decimal]0.21
    StateRate = [decimal]0.045
    OtherTax = [decimal]0.005
    FederalExpireNOL = [decimal]0.60
    FederalIndefNOL = [decimal]3.70
    StateNOL = [decimal]1.50
    FederalNOLCap = [decimal]0.80
    StateNOLCap = [decimal]0.50
    MarketingShift = [decimal]0
    TaxShift = [decimal]0.008
    HoldShift = [decimal]0
    CasinoScale = [decimal]1
    CasinoContentShift = [decimal]0
    ExchangeYieldScale = [decimal]0.90
    ExchangeAdoptionScale = [decimal]1
    SBCShift = [decimal]0
    CapexShift = [decimal]0
    NWCShift = [decimal]0
    TechScale = [decimal]1
    RefiShift = [decimal]0
    Trough = [decimal]0.712
    RecoveryGross = [decimal]1.55
    RecoveryPrior = [decimal]0.52
    RecoveryDebt = [decimal]2.236
    RecoveryPeriod = 2
    # Book invested capital = carrying value of finance debt plus book equity less excess cash and net investments.
    # Operating cash adds to current investment, which excludes financial debt and distributable cash.
    # Productive asset additions include cash PPE, software and rights. SBC is a cash-equivalent input.
    BaseNetTaxGaming = [decimal]0.25
    BaseSportsTax = [decimal]0.242
    BasePayments = [decimal]0.0040
    BaseData = [decimal]0.0018
    BaseAccess = [decimal]0.062
    BaseCasinoContent = [decimal]0.154
    BaseCasinoPayments = [decimal]0.076
    BaseCasinoPromo = [decimal]0.13
    BaseOtherCost = [decimal]0.38
    TradeAssetRate = [decimal]0.035
    AdditionalCashRate = [decimal]0.046
}
# Each array is P1-P10. P1 products initially describe CY2027 and are bridged to valuation-year.
# Sports dollars staked per annual active in USD thousands. Casino monetization is USD/payer-month.
# Exchange flow is settled customer dollars in USD bn. Earning rates are basis points on that volume.
$Cases = [ordered]@{
 A = @{
    Name='State-Led Growth'; P=[decimal]0.45; Ref5=[decimal]8.9; Ref10=[decimal]12.2
    Active=@(3.65,3.88,4.03,4.25,4.55,4.65,4.78,4.92,5.08,5.20)
    Stake=@(14.7,15.1,15.25,15.7,16.25,16.6,16.8,17.05,17.35,17.7)
    Hold=@(7.85,7.75,7.75,7.8,7.9,7.85,7.8,7.72,7.6,7.5)
    Casino=@(.80,.85,.89,.94,1.01,1.065,1.12,1.18,1.235,1.29)
    Win=@(225,232,239,245,254,265,277,287,297,305)
    Flow=@(6.1,4.5,2.85,1.85,1.45,1.42,1.41,1.41,1.42,1.45)
    Yield=@(430,420,405,390,385,380,375,370,365,360)
    MakerFraction=.46; ExternalFraction=.27; ExchangeCapital=.0022; OtherScale=1
    GrossSportsPromo=@(4.40,4.35,4.55,4.32,4.23,4.18,4.05,3.95,3.90,3.85)
    CoreMarketing=@(18.8,18.25,20.0,17.9,17.25,16.6,16.0,15.4,14.8,14.1)
    ExchangeMarketing=@(.32,.20,.12,.07,.047,.038,.034,.031,.030,.030)
    TechFixed=@(.38,.39,.41,.43,.45,.47,.49,.51,.53,.55)
    GnaFixed=@(.31,.32,.33,.34,.35,.36,.37,.38,.39,.40)
    Sbc=@(5.35,5.15,5.4,4.95,4.7,4.5,4.25,4.05,3.85,3.65)
    Capex=@(3.55,3.55,3.70,3.6,3.55,3.5,3.38,3.30,3.20,3.15)
    TaxSports=0; TaxCasino=0; Refi=.061
    TradeLiability=@(13.7,13.8,15.7,14.4,13.9,13.7,13.6,13.5,13.4,13.3)
    DebtCeiling=@(2.80,2.80,2.60,2.72,2.82,2.9,3.0,3.1,3.2,3.3)
 }
 B = @{
    Name='Integrated Exchanges'; P=[decimal]0.25; Ref5=[decimal]12.5; Ref10=[decimal]20
    Active=@(3.70,3.90,4.0,4.15,4.30,4.50,4.65,4.82,4.99,5.15)
    Stake=@(14.65,15.0,15.25,15.6,16.2,16.37,16.6,16.75,16.95,17.1)
    Hold=@(7.8,7.8,7.75,7.75,7.7,7.65,7.6,7.53,7.48,7.39)
    Casino=@(.815,.90,1.0,1.10,1.22,1.34,1.45,1.53,1.60,1.65)
    Win=@(225,236,244,258,271,286,294,302,310,318)
    Flow=@(16,29,43,56,60,66,76,85,91,96)
    Yield=@(440,490,535,565,560,570,570,565,560,557)
    MakerFraction=.53; ExternalFraction=.23; ExchangeCapital=.0036; OtherScale=1.15
    GrossSportsPromo=@(4.42,4.4,4.62,4.4,4.31,4.18,4.05,4.0,3.95,3.9)
    CoreMarketing=@(18.9,18.5,19.8,18.0,17.3,16.7,16.2,15.6,15.1,14.7)
    ExchangeMarketing=@(.49,.68,.77,.76,.73,.73,.76,.78,.79,.80)
    TechFixed=@(.40,.44,.49,.54,.59,.64,.68,.72,.76,.80)
    GnaFixed=@(.32,.34,.37,.40,.43,.46,.49,.51,.53,.55)
    Sbc=@(5.5,5.3,5.6,5.1,4.8,4.55,4.25,4.05,3.85,3.7)
    Capex=@(3.75,3.85,4.05,3.95,3.80,3.68,3.60,3.52,3.45,3.40)
    TaxSports=.002; TaxCasino=.005; Refi=.064
    TradeLiability=@(13.4,13.2,15.1,13.5,13.2,13.0,12.9,12.8,12.7,12.6)
    DebtCeiling=@(2.80,2.85,2.65,2.9,3.15,3.35,3.55,3.75,3.95,4.15)
 }
 C = @{
    Name='Exchange Displacement'; P=[decimal]0.20; Ref5=[decimal]7.7; Ref10=[decimal]9.2
    Active=@(3.65,3.78,3.9,3.84,3.76,3.68,3.67,3.65,3.65,3.67)
    Stake=@(14.55,14.8,14.9,15,15.25,15.3,15.4,15.5,15.55,15.6)
    Hold=@(7.55,7.4,7.1,6.8,6.7,6.6,6.5,6.48,6.48,6.48)
    Casino=@(.80,.84,.87,.93,.965,1.005,1.04,1.075,1.106,1.15)
    Win=@(222,228,236,244,250,257,263,268,276,284)
    Flow=@(14,20,23,25,26,27,28,30,31,32)
    Yield=@(410,410,390,370,355,350,345,338,334,330)
    MakerFraction=.34; ExternalFraction=.34; ExchangeCapital=.0025; OtherScale=.97
    GrossSportsPromo=@(4.60,4.65,5.15,5.18,5.10,5.02,4.95,4.87,4.77,4.69)
    CoreMarketing=@(19.8,20.0,21.3,19.8,18.7,18.0,17.3,16.7,16.2,15.8)
    ExchangeMarketing=@(.45,.55,.50,.37,.27,.23,.21,.20,.20,.20)
    TechFixed=@(.40,.43,.44,.44,.44,.45,.46,.47,.48,.49)
    GnaFixed=@(.32,.34,.35,.35,.35,.35,.36,.36,.37,.38)
    Sbc=@(5.5,5.4,5.9,5.45,5.2,4.9,4.65,4.45,4.25,4.05)
    Capex=@(3.75,3.80,3.80,3.55,3.40,3.30,3.25,3.20,3.10,3.05)
    TaxSports=.004; TaxCasino=.003; Refi=.073
    TradeLiability=@(13.5,13.5,15.8,14.2,13.9,13.6,13.4,13.2,13.1,13.0)
    DebtCeiling=@(2.65,2.65,2.45,2.48,2.52,2.56,2.60,2.64,2.68,2.72)
 }
 D = @{
    Name='Core Retrenchment'; P=[decimal]0.07; Ref5=[decimal]6.8; Ref10=[decimal]8.2
    Active=@(3.52,3.55,3.48,3.46,3.65,3.78,3.87,3.96,4.00,4.02)
    Stake=@(14.5,14.7,14.7,15.1,16.4,16.5,16.6,16.7,16.75,16.8)
    Hold=@(7.4,7.4,7.2,7.1,7.05,7,6.9,6.8,6.6,6.45)
    Casino=@(.79,.81,.82,.84,.86,.89,.91,.94,.966,1.00)
    Win=@(223,229,231,240,247,252,258,265,272,279)
    Flow=@(5.4,3.7,2.2,1.7,1.45,1.44,1.46,1.48,1.50,1.55)
    Yield=@(410,395,380,365,355,350,345,340,335,330)
    MakerFraction=.40; ExternalFraction=.28; ExchangeCapital=.0018; OtherScale=.91
    GrossSportsPromo=@(4.44,4.55,4.47,4.32,4.25,4.20,4.14,4.08,4.0,3.92)
    CoreMarketing=@(19.8,19.5,20.5,18.8,17.7,17.05,16.6,16.1,15.9,15.7)
    ExchangeMarketing=@(.26,.15,.09,.065,.052,.045,.04,.036,.032,.032)
    TechFixed=@(.37,.38,.39,.38,.385,.39,.40,.405,.415,.425)
    GnaFixed=@(.33,.34,.35,.35,.35,.355,.356,.36,.365,.37)
    Sbc=@(5.35,5.3,5.8,5.35,5.15,4.9,4.7,4.55,4.35,4.15)
    Capex=@(3.50,3.48,3.45,3.23,3.15,3.08,3.00,2.95,2.90,2.85)
    TaxSports=.026; TaxCasino=.027; Refi=.084
    TradeLiability=@(13.8,13.8,15.75,14.8,14.0,13.8,13.6,13.4,13.2,13.0)
    DebtCeiling=@(2.23,2.23,2.23,2.23,2.28,2.33,2.37,2.41,2.45,2.50)
 }
}
$ResearchRanges = @(
    @{Key='TaxShift'; Initial=-0.018; End=0.030; Label='Weighted gaming tax on pre-promo win, shift'}
    @{Key='HoldShift'; Initial=-0.006; End=0.005; Label='Sportsbook net hold, shift'}
    @{Key='MarketingShift'; Initial=-0.025; End=0.027; Label='Core cash marketing / core sales, shift'}
    @{Key='CasinoScale'; Initial=0.84; End=1.20; Label='Casino average paying customer multiplier'}
    @{Key='ExchangeYieldScale'; Initial=0.67; End=1.22; Label='Net Predictions monetization multiplier'}
    @{Key='CasinoContentShift'; Initial=-0.035; End=0.040; Label='Direct content royalty burden, shift'}
    @{Key='ExchangeAdoptionScale'; Initial=([decimal]68/96); End=([decimal]119/96); Label='Predictions customer stakes multiplier'}
    @{Key='Growth'; Initial=0.025; End=0.042; Label='Permanent nominal growth'}
    @{Key='SBCShift'; Initial=-0.009; End=0.012; Label='SBC as a share of revenue, shift'}
    @{Key='CapexShift'; Initial=-0.006; End=0.008; Label='Cash capex and licenses as share of revenue, shift'}
    @{Key='NWCShift'; Initial=-0.021; End=0.023; Label='Trade payables share of revenue, shift'}
    @{Key='TechScale'; Initial=0.89; End=1.16; Label='Product and tech fixed cost scale'}
    @{Key='RefiShift'; Initial=-0.010; End=0.018; Label='Refinancing coupon, shift'}
    @{Key='StateRate'; Initial=0.030; End=0.058; Label='State and foreign marginal cash income tax rate'}
    @{Key='MinCash'; Initial=0.30; End=0.55; Label='Minimum operating cash, USD bn'}
    @{Key='FederalIndefNOL'; Initial=2.7; End=4.25; Label='Usable opening indefinite U.S. federal losses'}
    @{Key='Trough'; Initial=0.64; End=0.80; Label='Sports trough relative to previous peak'}
)





