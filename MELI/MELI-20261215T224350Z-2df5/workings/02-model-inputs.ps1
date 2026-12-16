# Currency USD billions, except buyers (millions), item prices, and per-share values.
$Treasury = [decimal]0.0484
$ERP = [decimal]0.0462
$Growth = [decimal]0.035
$Shares = [decimal]50.696914 # millions
$ExcessCash = [decimal]2.626
$AvailableCash = [decimal]8.126
$OperatingCashFloor = [decimal]3.500
$CashAccessReserve = [decimal]2.000
$SeptemberDebt = [decimal]13.190
$SeptemberTiedFunding = [decimal]7.283 # 4.164 collateralized + 3.119 financial bills and certificates
$SeptemberEquity = [decimal]8.200
$SeptemberInvested = $SeptemberEquity + $SeptemberDebt - $SeptemberTiedFunding - $ExcessCash
$DebtShare = ($SeptemberDebt - $SeptemberTiedFunding) / $SeptemberInvested
$CorporateRate = [decimal]0.0565
$ReplacementReturn = [decimal]0.14
$BaseTax = [decimal]0.313
$FXExpense = [decimal]0.004
$SeptemberGrossCredit = [decimal]17.884
$SeptemberNetCredit = [decimal]13.040
$SeptemberLiquidAssets = [decimal]8.831 - $ExcessCash # Cash plus short and long investments excluding restricted cash
$SeptemberSettlementAssets = [decimal]23.759
$SeptemberSettlementLiab = [decimal]23.029
$SeptemberCoreAssets = [decimal]2.671
$SeptemberCoreLiab = [decimal]9.050
$SeptemberFixedAssets = [decimal]3.181
$SeptemberLeaseAsset = [decimal]2.932
$SeptemberLeaseLiab = [decimal]2.964
$SeptemberStaticAsset = [decimal]2.840 # deferred taxes and noncurrent other assets
$SeptemberStaticLiab = [decimal]0.821
$SeptemberAcquiringRunRate = [decimal]273.116 # Q3 times four
$SeptemberRevenueRunRate = [decimal]43.000 # Q3 times four
$DecemberCreditFY26 = [decimal]20.2
$DecemberAcquiringRunRate = [decimal]300
$DecemberRevenueRunRate = [decimal]47.4 # modeled Q4 times four
$DecemberCashCapex = [decimal]0.49
$DecemberDA = [decimal]0.31
$QuarterBridgeFraction = [decimal]76 / [decimal]92
$DecemberStub = [decimal]16 / [decimal]92
$Q4History = [decimal[]]@(4.978,1.930,1.851) # FY25 less 9M25, commerce, other fintech, credit
$Q4Forecast = [decimal[]]@(6.970,2.480,2.400)
$FY26NineMonths = [decimal[]]@(16.771,6.283,6.710)
$FY27Q4Weight = [decimal[]]@(0.32,0.30,0.29)
$TaxBenefit = [decimal[]]@(0.045,0.045,0.040,0.030,0.020)
$CideLevyRate = [decimal]0.05
$CideFirstYearFraction = [decimal]0.70
$CideRetainedShare = [decimal]0.50
$SettlementReinvestmentRate = [decimal]0.0025
$ParcelsPerItem = [decimal]0.84
$CommerceQ4GMVRatio = [decimal]0.266
$PaymentsQ4TPVRatio = [decimal]0.0335
$CreditLossWeights = [decimal[]]@(1.04,.96,1.02,.92)
$GeoNames = @('Brazil','Mexico','Argentina','Other')
$GeoFirst = @{
    Commerce = [decimal[]]@(0.590,0.242,0.110,0.058)
    Payments = [decimal[]]@(0.460,0.191,0.295,0.054)
    Credit = [decimal[]]@(0.568,0.247,0.179,0.006)
}
$GeoLater = @{
    Commerce = [decimal[]]@(0.550,0.282,0.103,0.065)
    Payments = [decimal[]]@(0.460,0.250,0.235,0.055)
    Credit = [decimal[]]@(0.520,0.302,0.164,0.014)
}
$GeoItemPrice = [decimal[]]@(0.96,1.12,0.96,1.12)
$GeoServiceYield = [decimal[]]@(1.02,1.03,0.95,0.91)
$GeoPaymentYield = [decimal[]]@(0.97,0.96,1.10,0.93)
$GeoCreditYield = [decimal[]]@(0.96,1.02,1.13,0.90)

# Drivers: period, annual buyers, items per buyer, USD/item, acquiring TPV, ending gross credit, credit gross yield.
$Volumes = @{
 A = @((1,160,26.3,27.2,332,28.8,.545),(5,218,33.1,28.4,660,55,.475),(10,288,37.5,30.55,1125,80,.430),(15,340,41.2,33.0,1570,112,.398),(20,390,44.0,35.6,2030,146,.380))
 B = @((1,162,26.5,27.3,342,30.7,.550),(5,229,34.8,28.36,743,63,.505),(10,307,39.0,30.9,1375,105,.465),(15,373,44.0,33.6,2050,155,.422),(20,421,47.0,36.0,2710,205,.401))
 C = @((1,155,25.5,26.8,323,27.8,.530),(5,181,31.0,28.16,535,40,.450),(8,205,32.95,29.3,720,50,.442),(9,214,33.30,29.9,765,53,.438),(10,221,33.93,30.0,805,55.5,.435))
 D = @((1,157,26.0,27.1,321,25.0,.530),(2,171,27.8,27.4,366,24.2,.505),(3,185,29.5,27.7,423,24.0,.480),(5,210,32.9,28.4,619,28,.448),(10,281,37.2,30.6,960,39,.405),(15,335,40.0,33.0,1360,54,.386),(20,378,43.0,35.6,1780,71,.377))
}

# Period, first party fraction of GMV, third party fee, ads/GMV, shipping receipts/GMV, subscriptions & other/GMV, all-in payments revenue/TPV.
$Prices = @{
 A = @((1,.066,.144,.023,.042,.002,.0338),(5,.065,.143,.028,.0315,.002,.0326),(10,.064,.141,.032,.025,.002,.0333),(15,.063,.139,.035,.022,.002,.0328),(20,.062,.137,.036,.021,.002,.0325))
 B = @((1,.066,.145,.024,.042,.002,.0341),(5,.067,.147,.033,.031,.002,.0338),(10,.069,.148,.037,.029,.002,.0335),(15,.071,.146,.039,.026,.002,.0330),(20,.071,.144,.041,.025,.002,.0328))
 C = @((1,.065,.140,.022,.041,.002,.0335),(5,.063,.121,.024,.028,.002,.0306),(8,.062,.119,.025,.026,.002,.0312),(10,.062,.117,.026,.027,.002,.0315))
 D = @((1,.066,.143,.023,.042,.002,.0335),(5,.065,.143,.027,.032,.002,.0327),(10,.064,.142,.030,.031,.002,.0317),(15,.062,.139,.033,.029,.002,.0312),(20,.061,.138,.034,.028,.002,.0310))
}

# Period, 1P merchandise cost % 1P sales, parcel cost / GMV (implemented per item), other direct cost / commerce, marketing / commerce,
# payment opex / payments, operating credit funding / average gross loan, bad debt / average gross loan, servicing / credit sales.
$Costs = @{
 A = @((1,.900,.101,.166,.119,.785,.090,.299,.075),(5,.895,.080,.164,.103,.765,.080,.215,.070),(10,.895,.073,.155,.098,.755,.073,.192,.069),(15,.896,.072,.151,.097,.752,.069,.173,.067),(20,.897,.071,.150,.096,.748,.067,.163,.066))
 B = @((1,.900,.101,.166,.121,.787,.089,.298,.075),(5,.891,.079,.157,.101,.760,.067,.214,.075),(10,.889,.073,.149,.095,.741,.056,.190,.074),(15,.890,.069,.147,.094,.738,.052,.178,.073),(20,.892,.069,.145,.093,.737,.050,.170,.072))
 C = @((1,.905,.102,.167,.124,.795,.095,.309,.077),(5,.907,.082,.166,.115,.800,.088,.226,.075),(8,.908,.080,.165,.114,.802,.084,.222,.075),(10,.908,.081,.163,.113,.803,.083,.220,.075))
 D = @((1,.901,.101,.167,.120,.790,.098,.326,.080),(2,.902,.096,.167,.117,.790,.110,.380,.082),(3,.902,.090,.167,.114,.786,.106,.354,.080),(5,.899,.082,.163,.106,.782,.093,.244,.078),(10,.896,.076,.156,.101,.774,.083,.205,.074),(15,.897,.074,.154,.099,.771,.080,.189,.073),(20,.897,.073,.152,.098,.770,.078,.181,.072))
}

# Period, cash central cost / revenue, D&A / revenue, capex / revenue, operating core WC / incremental revenue,
# accumulated allowance / end gross loan, tied credit funding / end gross loan, retained liquidity / incremental revenue.
$Capital = @{
 A = @((1,.0650,.027,.042,.026,.262,.415,.016),(5,.0575,.026,.039,.030,.245,.455,.016),(10,.0540,.024,.034,.032,.235,.475,.016),(15,.0525,.022,.030,.030,.228,.480,.015),(20,.0520,.021,.028,.028,.225,.480,.015))
 B = @((1,.0660,.027,.043,.027,.265,.421,.018),(5,.0590,.026,.040,.030,.241,.504,.021),(10,.0540,.025,.035,.033,.218,.554,.020),(15,.0528,.023,.030,.032,.208,.572,.018),(20,.0525,.022,.028,.031,.202,.581,.018))
 C = @((1,.0660,.027,.042,.030,.273,.408,.017),(5,.0610,.024,.033,.036,.258,.412,.016),(8,.0585,.023,.031,.036,.250,.415,.015),(10,.0585,.022,.029,.035,.249,.415,.015))
 D = @((1,.0660,.027,.042,.027,.280,.395,.018),(2,.0680,.027,.041,.029,.317,.360,.022),(3,.0670,.026,.039,.029,.330,.355,.024),(5,.0610,.025,.037,.031,.275,.382,.020),(10,.0560,.023,.032,.031,.245,.395,.017),(15,.0535,.022,.029,.030,.236,.402,.016),(20,.0530,.021,.027,.029,.231,.405,.016))
}

$Cases = @(
    [pscustomobject]@{ ID='A'; Name='Marketplace Lead'; P=[decimal]0.50; Years=20; Freeze=15; Moat=$true; Target5=98; Target10=155 }
    [pscustomobject]@{ ID='B'; Name='Primary Banking'; P=[decimal]0.25; Years=20; Freeze=15; Moat=$true; Target5=115; Target10=195 }
    [pscustomobject]@{ ID='C'; Name='Marketplace Parity'; P=[decimal]0.15; Years=10; Freeze=8; Moat=$false; Target5=69; Target10=100 }
    [pscustomobject]@{ ID='D'; Name='Credit Retrenchment'; P=[decimal]0.08; Years=20; Freeze=15; Moat=$true; Target5=83; Target10=128 }
)
$DefaultProbability = [decimal]0.02
# Restructuring stress on current filed assets and liabilities. Asset / recovery factor pairs.
$RecoveryAssets = @((4.162,.95),(14.559,1),(4.669,.90),(9.2,.75),(13.04,.58),(1.028,.58),(2.998,.55),(2.932,.40),(.439,.75),(4.227,.25))
$DistressCost = [decimal]1.20
$AllowedClaims = [decimal]49.054

# Recorded operating possibilities for one-at-a-time tests. Zero means no spread to the case profile.
$Tests = @(
 @('Parcel',-.010,.008), @('CreditLoss',-.028,.040), @('Growth',.025,.042), @('CommerceFee',-.012,.010),
 @('Central',-.006,.010), @('PaymentCost',-.030,.040), @('Tax',.280,.350), @('TiedFunding',-.065,.075),
 @('Return',.110,.185), @('Capex',-.006,.008), @('CoreWC',-.012,.020), @('Buyers',-.090,.105),
 @('PayVolume',-.10,.12), @('DebtRate',.047,.072), @('Cash',.75,4.25), @('DA',-.003,.003), @('CideRetained',.25,.70),
 @('CreditYield',-.035,.018), @('CreditBalance',-.12,.15), @('PaymentYield',-.003,.002), @('AdsYield',-.005,.007),
 @('ShippingYield',-.0035,.003), @('FirstPartyMix',-.008,.010)
)

$FinalAdjustments = @{ Parcel=[decimal]0.0035; Tax=[decimal]0.325 }
