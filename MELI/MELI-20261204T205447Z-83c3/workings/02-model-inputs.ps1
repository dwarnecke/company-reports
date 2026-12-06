# USD billions, people/items in billions except buyer/MAU inputs in millions, rates as decimals.
$Model = [ordered]@{
    Date = '2026-12-04'
    Treasury = [decimal]'0.0508'
    ERP = [decimal]'0.0462'
    Growth = [decimal]'0.035'
    ReturnWithMoat = [decimal]'0.125'
    Shares = [decimal]'0.050696914'
    DebtRate = [decimal]'0.0575'
    NormalFX = [decimal]'0.003'
    Fiscal2026TailDays = 27
    Fiscal2027ModelDays = 338
    PreValuationQ4Days = 65
    Q4Days = 92
    OperatingCash = [decimal]'1.8'
    TrappedCash = [decimal]'0.65'
    ExcessShortLiquidityBeforeReserves = [decimal]'6.902'
    SepEquity = [decimal]'8.2'
    SepLoansGross = [decimal]'17.884'
    SepLoansNet = [decimal]'13.040'
    SepFinancing = [decimal]'13.190'
    SepLoanFunding = [decimal]'6.5'
    SepSettlementFunding = [decimal]'2.5'
    SepProductiveAssets = [decimal]'3.09'
    SepCommerceWC = [decimal]'-1.35'
    SepSettlementWC = [decimal]'1.25'
    OpeningLoanGross = [decimal]'19.8'
    OpeningLoanAllowance = [decimal]'0.27'
    Book2024 = [decimal]'4.351'
    Book2025 = [decimal]'6.748'
    Financing2024 = [decimal]'5.715'
    Financing2025 = [decimal]'9.193'
    Matched2024 = [decimal]'4.30'
    Matched2025 = [decimal]'6.00'
    Liquid2024 = [decimal]'3.686'
    Liquid2025 = [decimal]'5.284'
    Reserve2024 = [decimal]'1.50'
    Reserve2025 = [decimal]'1.85'
    FY25EBIT = [decimal]'3.201'
    FY25Tax = [decimal]'0.297'
    FT2026Q4Assets = [decimal]'20.8'
    ReorgYear = 4
    ReorgAssets = [decimal]'57.254'
    ReorgLiabilities = [decimal]'49.054'
    ReorgLoanHaircut = [decimal]'0.38'
    ReorgCardReceivables = [decimal]'9.30'
    ReorgCardHaircut = [decimal]'0.16'
    ReorgOtherAtRiskAssets = [decimal]'9.0'
    ReorgOtherHaircut = [decimal]'0.32'
    ReorgWindDown = [decimal]'1.25'
}
# FY26 Q4 judgment bridge, compared to actual FY26 Q3 and seasonal FY25 Q4.
$Quarter = [ordered]@{
    Products = [decimal]'1.57'; Marketplace = [decimal]'4.13'; Shipping = [decimal]'1.14'; Ads = [decimal]'0.54'
    Subscription = [decimal]'0.07'; Acquiring = [decimal]'1.85'; FinServices = [decimal]'0.48'; Credit = [decimal]'3.02'
    GoodsCost = [decimal]'1.45'; Logistics = [decimal]'2.85'; CommerceServiceCost = [decimal]'0.47'; PaymentCost = [decimal]'1.25'
    FinServiceCost = [decimal]'0.28'; FundingCost = [decimal]'0.55'; Provision = [decimal]'1.50'; SalesTax = [decimal]'0.72'
    Tech = [decimal]'0.93'; Marketing = [decimal]'1.54'; Admin = [decimal]'0.45'; DA = [decimal]'0.28'; Capex = [decimal]'0.54'
    TaxRate = [decimal]'0.27'
}
$SegmentMix = @'
Market,CommerceWeight,PaymentWeight,LoanWeight,BuyerPrice,ParcelCost,RecurringBuyerTrend
Brazil,0.554,0.492,0.535,0.97,0.97,-0.0004
Mexico,0.255,0.206,0.245,1.09,1.02,0.0007
Argentina,0.120,0.236,0.182,0.92,0.96,-0.0005
Other,0.071,0.066,0.038,1.00,1.07,0.0002
'@ | ConvertFrom-Csv
$Scenarios = @'
ID,Name,Probability,Moat,Size5,Size10,FadeYear
A,Ecosystem Compounds,0.40,yes,79,135,10
B,Primary Banking,0.20,yes,90,170,10
C,Rival Density,0.20,no,60,92,10
D,Credit Retrenchment,0.15,yes,65,105,10
E,Funding Failure,0.05,no,0,0,10
'@ | ConvertFrom-Csv
# P1 anchors describe calendar FY27; model blends it with the FY26 Q4 stub.
# Driver levels between anchors are interpolated; annual unit growth fades after P10.
$VolumeAnchors = @'
ID,Period,Buyers,ItemsPerBuyer,ItemPrice,MAU,TPVPerMAU,LoanClose,ServicePerMAU
All,1,155,25,27.60,112,2300,26.30,10.8
A,5,188,28,30.00,145,2950,42.0,19.5
A,10,235,34,32.50,165,4500,80.0,28.8
B,5,187,28,30.00,152,3200,56.0,25.0
B,10,232,34,32.50,220,4800,128.0,36.0
C,5,154,28,28.50,131,2820,34.0,13.7
C,10,163,36,31.50,150,3700,57.0,21.0
D,5,184,28,30.00,141,2800,22.0,16.0
D,10,225,34,32.50,166,3620,38.0,22.3
'@ | ConvertFrom-Csv
$EndingGrowth = @{
    Buyers = [decimal]'0.011'; ItemsPerBuyer = [decimal]'0.013'; ItemPrice = [decimal]'0.018'
    MAU = [decimal]'0.012'; TPVPerMAU = [decimal]'0.030'; LoanClose = [decimal]'0.042'; ServicePerMAU = [decimal]'0.028'
}
# Logistics $ per parcel; other yield/cost ratios as specified in model function.
$CostAnchors = @'
ID,Period,RetailMix,MarketFee,ShipYield,AdsYield,SubShare,AcquireYield,CreditYield,GoodsRatio,ParcelPerItem,ParcelUnit,CommerceService,AcquireCost,ServeMAU,LoanCostRate,SettlementRate,ProvisionYield,LoanAllowance,LoanFundShare,SalesTax,Tech,Marketing,Admin,CapexPerParcel,TechCapex,DAOverAsset,CommerceWC,PaymentWC,CashRatio,TaxRate,SBC
All,1,.063,.166,.046,.022,.068,.029,.630,.920,.79,4.15,.021,.0195,8.4,.158,.093,.310,.260,.605,.055,.072,.114,.035,.45,.012,.29,-.051,.0040,.040,.295,.0075
A,5,.060,.163,.043,.027,.092,.029,.505,.910,.75,4.18,.021,.0185,9.2,.151,.086,.255,.235,.635,.055,.066,.102,.032,.49,.010,.27,-.050,.0042,.040,.306,.0067
A,10,.058,.161,.042,.035,.115,.026,.460,.910,.73,4.53,.019,.0165,11.5,.146,.080,.226,.216,.675,.054,.059,.093,.027,.55,.009,.263,-.048,.0044,.040,.315,.0064
A,20,.058,.157,.041,.038,.130,.024,.422,.915,.70,5.00,.018,.0155,15.0,.137,.077,.205,.208,.680,.054,.056,.088,.025,.64,.008,.254,-.046,.0043,.040,.315,.0062
B,5,.061,.162,.043,.027,.094,.029,.535,.910,.75,4.23,.021,.0185,9.7,.133,.085,.258,.231,.680,.055,.070,.103,.033,.51,.012,.27,-.049,.0046,.041,.304,.0068
B,10,.059,.160,.042,.034,.120,.026,.490,.910,.73,4.60,.019,.0165,12.5,.113,.078,.231,.209,.750,.053,.064,.090,.030,.57,.011,.263,-.047,.0048,.041,.310,.0065
B,20,.059,.156,.041,.038,.135,.024,.430,.915,.70,5.10,.018,.0155,16.5,.109,.075,.208,.206,.755,.053,.059,.085,.028,.66,.009,.255,-.045,.0047,.041,.312,.0063
C,5,.070,.148,.038,.025,.071,.027,.488,.934,.78,4.37,.023,.0184,9.4,.158,.093,.261,.244,.605,.054,.072,.117,.035,.49,.011,.27,-.042,.0043,.042,.304,.0070
C,10,.073,.142,.036,.028,.077,.025,.460,.933,.77,4.77,.023,.0167,11.9,.153,.088,.232,.230,.625,.053,.067,.107,.033,.52,.010,.263,-.036,.0045,.042,.313,.0067
C,20,.073,.138,.035,.030,.085,.023,.420,.931,.74,5.27,.022,.0156,15.5,.146,.081,.211,.220,.630,.053,.063,.098,.030,.63,.008,.254,-.036,.0044,.042,.313,.0065
D,5,.061,.162,.043,.027,.093,.028,.450,.913,.75,4.20,.021,.0185,9.0,.154,.089,.252,.231,.595,.054,.066,.102,.035,.49,.010,.27,-.049,.0043,.040,.305,.0068
D,10,.059,.160,.042,.034,.114,.025,.400,.913,.73,4.56,.020,.0165,10.8,.150,.082,.174,.182,.640,.052,.060,.094,.028,.55,.0085,.262,-.047,.0044,.040,.314,.0065
D,20,.059,.156,.041,.038,.130,.023,.365,.916,.70,5.02,.018,.0152,14.0,.143,.078,.157,.175,.660,.052,.056,.089,.025,.64,.008,.252,-.045,.0043,.040,.314,.0063
'@ | ConvertFrom-Csv
# The evidence ranges and pre-search tests are kept in 02-model-assumptions.md.
$Ranges = [ordered]@{
    ParcelCostChange = @([decimal]'-.28',[decimal]'.43')
    MarketFeeChange = @([decimal]'-.012',[decimal]'.008')
    ProvisionChange = @([decimal]'-.035',[decimal]'.055')
    P10ItemsChange = @([decimal]'-4',[decimal]'5')
    AcquireYieldChange = @([decimal]'-.0035',[decimal]'.0025')
    CentralCostChange = @([decimal]'-.008',[decimal]'.011')
    CapexPerParcelChange = @([decimal]'-.08',[decimal]'.14')
    CommerceWCChange = @([decimal]'-.022',[decimal]'.023')
    LoanFundChange = @([decimal]'-.090',[decimal]'.075')
    LoanYieldChange = @([decimal]'-.055',[decimal]'.035')
    BuyerChange = @([decimal]'-.11',[decimal]'.08')
    ProcessingCostChange = @([decimal]'-.0025',[decimal]'.0030')
    FinServiceChange = @([decimal]'-5',[decimal]'8')
    LoanScaleChange = @([decimal]'-.19',[decimal]'.15')
    TPVChange = @([decimal]'-.13',[decimal]'.16')
    NormalFX = @([decimal]'.0015',[decimal]'.0065')
    TaxRateChange = @([decimal]'-.025',[decimal]'.023')
    LoanFundingCostChange = @([decimal]'-.026',[decimal]'.035')
    AdsYieldChange = @([decimal]'-.008',[decimal]'.006')
    Growth = @([decimal]'.026',[decimal]'.041')
    ReturnWithMoat = @([decimal]'.1075',[decimal]'.150')
}
# Post-evidence changes are applied only here and retained in all scenarios except the matching one-at-a-time test.
$EvidenceChanges = @{}


