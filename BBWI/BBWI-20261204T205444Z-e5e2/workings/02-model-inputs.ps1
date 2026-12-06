$ErrorActionPreference = 'Stop'

# All dollar amounts and shares are in millions. Rates are decimals.
$ValuationDate = [datetime]'2026-12-04'
$Treasury = [decimal]0.0508
$ERP = [decimal]0.0462
$Growth = [decimal]0.025
$Tax = [decimal]0.25
$BasicShares = [decimal]197.824759
$DilutiveAwards = [decimal]1
$DividendPerShare = [decimal]0.20
$Cash = [decimal]318
$OperatingCash = [decimal]250
$ForeignCashIncludedInReserve = [decimal]141
$Easton = @([decimal]81,[decimal]35)
$EastonFactors = @([decimal]0.85,[decimal]0.70)
$BookNotes = [decimal]3367
$LeaseDebt = [decimal]30
$LeaseCurrent = [decimal]12
$LeasePay = @(10,8,6,6,0,0,0,0,0,0)
$LeaseRate = [decimal]0.05
$LeaseOperating = [decimal]1112
$BaseStoreCount = [decimal]1959
$InitialPP = [decimal]1103
$Intangibles = [decimal]793
$Q3WC = @(177,1281,139,916,601)
$JanWC = @(180,699,106,465,579)
$NoteData = @(
    @{ Period = 2; Face = 444; Coupon = .0525 },
    @{ Period = 3; Face = 232; Coupon = .075 },
    @{ Period = 4; Face = 844; Coupon = .06625 },
    @{ Period = 7; Face = 284; Coupon = .06950 },
    @{ Period = 9; Face = 802; Coupon = .06875 },
    @{ Period = 10; Face = 575; Coupon = .06750 },
    @{ Period = 11; Face = 201; Coupon = .07600 }
)
$FY26YTD = @(3363,826,280)
$FY26Q4 = @(1990,520,112)
$ElapsedShareByChannel = @(.32,.35,.32)
$ElapsedCostShare = [decimal]0.32
$ElapsedWeekShare = [decimal]5 / 13
$PreDateWCShare = [decimal]0.32
$FY26Q4EBIT = [decimal]460
$FY26Q4Interest = [decimal]56
$FY26Q4DA = [decimal]61
$FY26Q4Capex = [decimal]60
$StubLeasePaid = [decimal]0
# Latest cover count is below October's balance-sheet count rounded to millions.
# Estimate cash at the filed Q3 realized program cost, with the whole estimate
# running through opening cash so the lower share count is not a free benefit.
$OctoberBasicRounded = [decimal]199
$FiledRepurchasePrice = [decimal]17.60
$PreDateOtherCash = -($OctoberBasicRounded - $BasicShares) * $FiledRepurchasePrice
$CycSales = @(0,-.05,-.022,0,0,0,0,0,0,0)
$CycMerch = @(0,.0185,.008,0,0,0,0,0,0,0)
$CycStock = @(0,55,22,0,0,0,0,0,0,0)
$CycleScale = [decimal]1
$RecoveryPeriod = 3
# Distress realization, claims and costs at resolution, as multiples of the stated assets.
$Liquidation = @{ AR=.85; Inventory=.42; PP=.34; Easton=.75; Brand=100; Cash=200; Trade=0.75; LeaseClaim=300; Costs=105; Other=84 }
$Scenarios = [ordered]@{
    A = @{
        Name='Core Recovery'; Probability=.50; Target=@(8000,9000)
        BridgeYTD=@(1.000,1.04,1.13); BridgeQ4=@(1.018,1.05,1.15)
        Doors=@(1962,1977,1994,2010,2023,2036,2048,2059,2069,2079)
        Traffic=@(0,.006,.018,.018,.014,.010,.008,.007,.006,.006)
        Conversion=@(0,.001,.002,.002,.001,.001,0,0,0,0)
        Items=@(0,-.002,.002,.002,.001,0,0,0,0,0)
        Ticket=@(0,.008,.009,.011,.012,.012,.013,.013,.013,.013)
        DirectOrders=@(0,.026,.036,.044,.035,.032,.030,.027,.025,.024)
        DirectBasket=@(0,.011,.011,.011,.011,.010,.010,.010,.010,.010)
        WholesaleReach=@(0,.033,.041,.042,.035,.031,.025,.023,.020,.017)
        WholesaleSellThrough=@(0,-.004,-.002,0,0,0,0,0,0,0)
        WholesaleNetPrice=@(0,.010,.010,.010,.010,.010,.010,.010,.010,.010)
        RoyaltyGrowth=@(0,.033,.038,.038,.034,.032,.029,.026,.025,.025); RoyaltyShare=.17
        Merch=@(.410,.407,.403,.399,.395,.396,.399,.401,.402,.403)
        Marketing=@(.043,.043,.042,.040,.038,.038,.038,.038,.038,.038)
        Savings=@(5,18,31,43,50,50,50,50,50,50)
        CapexStores=@(159,155,165,170,175,178,181,185,189,193); CapexOther=.0085
        DA27=246; DepRate=.193; OccInfl=.017; WageInfl=.022
        ARIncrement=.12; InventoryFactor=1; VendorFactor=1; Refinance=.074; Leverage=2.75
        CoreVolumeShift=0; PartnerGrowthShift=0; MerchShift=0; CostRetention=1; CapitalScale=1
    }
    B = @{
        Name='Distribution Expansion'; Probability=.20; Target=@(8800,10700)
        BridgeYTD=@(.990,1.05,1.33); BridgeQ4=@(1.000,1.07,1.43)
        Doors=@(1960,1969,1979,1987,1995,2004,2012,2020,2028,2035)
        Traffic=@(0,-.003,.007,.008,.009,.008,.007,.006,.006,.006)
        Conversion=@(0,0,.001,.001,.001,0,0,0,0,0)
        Items=@(0,-.002,0,.001,.001,.001,0,0,0,0)
        Ticket=@(0,.010,.012,.012,.012,.013,.013,.013,.013,.013)
        DirectOrders=@(0,.015,.026,.027,.028,.026,.025,.025,.024,.024)
        DirectBasket=@(0,.010,.011,.010,.010,.010,.010,.010,.010,.010)
        WholesaleReach=@(0,.38,.36,.32,.25,.17,.13,.095,.070,.053)
        WholesaleSellThrough=@(0,.045,.045,.040,.040,.030,.020,.012,.006,0)
        WholesaleNetPrice=@(0,.010,.010,.010,.010,.010,.010,.010,.010,.010)
        RoyaltyGrowth=@(0,.15,.15,.13,.12,.10,.09,.08,.07,.06); RoyaltyShare=.16
        Merch=@(.418,.422,.427,.431,.435,.438,.440,.441,.442,.442)
        Marketing=@(.045,.046,.046,.046,.045,.043,.042,.042,.041,.041)
        Savings=@(5,15,25,34,38,40,40,40,40,40)
        CapexStores=@(158,174,199,207,206,210,217,225,232,238); CapexOther=.0105
        DA27=249; DepRate=.186; OccInfl=.017; WageInfl=.022
        ARIncrement=.13; InventoryFactor=1.02; VendorFactor=.99; Refinance=.071; Leverage=2.75
        CoreVolumeShift=0; PartnerGrowthShift=0; MerchShift=0; CostRetention=1; CapitalScale=1
    }
    C = @{
        Name='Brand Erosion'; Probability=.25; Target=@(5800,4900)
        BridgeYTD=@(.945,.98,.955); BridgeQ4=@(.925,.97,.95)
        Doors=@(1948,1908,1858,1799,1741,1681,1625,1577,1541,1527)
        Traffic=@(0,-.029,-.024,-.022,-.019,-.019,-.015,-.011,-.008,0)
        Conversion=@(0,-.003,-.002,-.002,-.001,-.001,0,0,0,0)
        Items=@(0,-.004,-.004,-.003,-.002,-.002,-.001,0,0,0)
        Ticket=@(0,.004,.003,.004,.005,.006,.007,.009,.011,.014)
        DirectOrders=@(0,-.032,-.026,-.021,-.021,-.019,-.015,-.012,-.008,0)
        DirectBasket=@(0,.002,.003,.003,.004,.006,.007,.009,.012,.014)
        WholesaleReach=@(0,-.009,-.004,0,.003,.002,.002,.003,.004,.005)
        WholesaleSellThrough=@(0,-.010,-.009,-.008,-.007,-.005,-.004,-.003,-.002,-.001)
        WholesaleNetPrice=@(0,.004,.004,.005,.005,.006,.007,.007,.008,.009)
        RoyaltyGrowth=@(0,-.005,-.005,0,0,.005,.005,.005,.008,.010); RoyaltyShare=.20
        Merch=@(.419,.425,.431,.435,.438,.439,.440,.440,.439,.438)
        Marketing=@(.042,.041,.040,.038,.036,.035,.034,.034,.034,.034)
        Savings=@(10,26,44,61,70,74,76,78,80,80)
        CapexStores=@(146,133,118,109,105,104,103,110,119,130); CapexOther=.0068
        DA27=235; DepRate=.201; OccInfl=.012; WageInfl=.016
        ARIncrement=.12; InventoryFactor=1.045; VendorFactor=.965; Refinance=.09; Leverage=2.55
        CoreVolumeShift=0; PartnerGrowthShift=0; MerchShift=0; CostRetention=1; CapitalScale=1
    }
}
$DistressProbability = [decimal]0.05
# Fade sensitivities freeze the actual base-period ratios at period 5.
$PreFadeIndex = 4
$FullBenefitPeriod = [decimal]6
$BenchmarkR = $null # Explicitly absent: M1 is evidenced through P10 only.

# Assumption bands were set before seeking new evidence. Values are changes
# in the native operating driver where the baseline is zero.
$Bands = @(
    @{ Key='MerchShift'; Title='Mature merchandise cost ratio'; IDs=@('A','B','C'); Low=-.020; High=.023; Raise='Evidence of expensive tariff inputs, promotional mix or margin lost to retailer spread raises cost'; Lower='Sustained full-price mix, cheaper domestic replenishment or sourcing savings lower cost' },
    @{ Key='CoreVolumeShift'; Title='Annual repeat traffic and fulfilled-order growth'; IDs=@('A','B','C'); Low=-.016; High=.015; Raise='Sustained positive traffic/order comps with stable basket support more repeat volume'; Lower='Persistent negative traffic with flat or rising selling area supports less volume' },
    @{ Key='Growth'; Title='Terminal nominal growth'; IDs=@('A','B','C'); Low=.015; High=.035; Raise='Long-run inflation and relevant category volumes support durable nominal growth'; Lower='Expected inflation nearer target and stagnant real mature-category volumes support lower growth' },
    @{ Key='PartnerGrowthShift'; Title='Annual B partner reach, first expansion years'; IDs=@('B'); Low=-.11; High=.07; Raise='Multi-retailer rollout, partner shelf expansion or reorder productivity support larger reach'; Lower='Concentration, selective doors or evidence of channel diversion support smaller reach' },
    @{ Key='CostRetention'; Title='Net overhead cost savings retained'; IDs=@('A','B','C'); Low=.35; High=1.65; Raise='Auditable overhead reductions with low reinvestment and durable savings raise retention'; Lower='Payroll, digital and marketing investments consume savings or pace falls short' },
    @{ Key='Refinance'; Title='Incremental and refinanced note coupon'; IDs=@('A','B','C'); Low=-.0125; High=.015; Raise='Recent comparable senior unsecured BB deals price wider and refinancing coverage weakens'; Lower='Comparable coupons come in lower and deals clear with strong coverage' },
    @{ Key='CapitalScale'; Title='Store, system and capacity capital spending scale'; IDs=@('A','B','C'); Low=.85; High=1.20; Raise='More remodel and modernization spending per store or required new capacity raises spending'; Lower='Lower reported replacement capex and partner-funded expansion lower spending' },
    @{ Key='Tax'; Title='Normalized income-tax rate'; IDs=@('A','B','C'); Low=.23; High=.28; Raise='Greater state and international income burden or expiring tax shields raises effective cost'; Lower='Realizable losses or low-tax geographic mix reduce cash tax' },
    @{ Key='InventoryFactor'; Title='Inventory per dollar of merchandise cost'; IDs=@('A','B','C'); Low=-.10; High=.16; Raise='More lead time, markdown lag or partner inventory raises stock'; Lower='Faster turns and smaller buys reduce inventory' },
    @{ Key='OperatingCash'; Title='Minimum operating cash'; IDs=@('A','B','C'); Low=200; High=325; Raise='Larger variation in holiday cash, higher trapped cash or coupon obligations raise reserve'; Lower='Sustained low seasonal cash and ample access to the line reduce reserve' },
    @{ Key='PreDateWCShare'; Title='Holiday inventory and liability unwind by December 4'; IDs=@('A','B','C'); Low=.15; High=.53; Raise='Early promotions and sell-through plus delayed supplier payment speed liquidity'; Lower='Holiday concentration later in December or early payments slow liquidity' },
    @{ Key='Leverage'; Title='Estimated lender debt ceiling in adjusted debt to EBITDAR'; IDs=@('A','B','C'); Low=-.35; High=.35; Raise='Executed debt commitments and resilient fixed-charge coverage support more borrowing'; Lower='Weaker ratings or lower secured coverage reduce loans' },
    @{ Key='EastonScale'; Title='Easton realizable proceeds versus base estimate'; IDs=@('A','B','C'); Low=.65; High=1.20; Raise='Binding offer or nearby closed sales improve realizable value'; Lower='Holding time or poor comparable land proceeds reduce it' },
    @{ Key='DAFactor'; Title='Useful-life depreciation parameter'; IDs=@('A','B','C'); Low=.90; High=1.10; Raise='More short-lived systems and store fixtures raise depreciation on installed assets'; Lower='Long-life refreshes or assets retained longer lower depreciation' },
    @{ Key='CycleScale'; Title='Cyclical amplitude and inventory overhang'; IDs=@('A','B','C'); Low=.80; High=1.35; Raise='Capacity closures, large inventory and weekly spending weakness lift cyclical damage'; Lower='Cleaner inventory and online substitution mitigate the shock' }
)



