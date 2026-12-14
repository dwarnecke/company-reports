# USD millions, million shares, USD/unit. Rates are decimals.
$inputs = @{
    Treasury=[decimal]0.0493; ERP=[decimal]0.0462; Growth=[decimal]0.025; PremiumReturn=[decimal]0.12
    Shares=[decimal]133.735987; Cash=[decimal]1209.722; CashMin=[decimal]350; CashExcluded=[decimal]100
    CashMinRatio=[decimal]0.060; RefundOct=[decimal]43.6; BuybackOct=[decimal]15; Tax=[decimal]0.23
    Debt=[decimal]0; DebtRate=[decimal]0.0491; FacilityFee=[decimal]0.6; DaysElapsed=[decimal]72; QuarterDays=[decimal]92
    MarketShock=[decimal]0.1138; WCScale=[decimal]1; CapexScale=[decimal]1; DAScale=[decimal]1; StubWCScale=[decimal]1
    SharedEfficiency=[decimal]0; HokaLanded=[decimal]0; UggLanded=[decimal]0; FailureLanded=[decimal]0
    HokaReach=[decimal]1; UggReach=[decimal]1
}

# The September balance sheet, prior September and prior December seasonal changes.
$sep = @{ AR=675.153; Inventory=860.849; Prepaid=149.903; AP=647.900; Accrual=251.854; PP=341.986; OtherNet=46.778; ROU=502.922; Lease=539.520 }
$priorSep = @{ AR=538.764; Inventory=835.595; Prepaid=174.571; AP=590.316; Accrual=236.581 }
$priorDec = @{ AR=344.325; Inventory=633.485; Prepaid=210.150; AP=598.497; Accrual=332.059 }
$annualFY27 = [decimal[]]@(2790,2805,117.5)
$actualFY27H1 = [decimal[]]@(1380.742,1064.411,54.932)
$estFY27Q3 = [decimal[]]@(688,1328,13)
$FY28Growth = [decimal[]]@(0.08,0.04,0.02)
$q3NormalizedMargin = [decimal]0.285
$fy27H1Caps = [decimal]37.176
$fy27CapsAndCloud = [decimal]150
$fy27Caps = [decimal]125
$stubSBCrate = [decimal]0.008

# Revenue assumptions are changes in full-price, cycle-neutral demand capacity, before prices, mix and cycle.
# The first four entries cover P2-P5, the remaining five cover P6-P10.
# End-state landed costs are forward unit cost targets expressed as a share of an unchanged-channel sales mix.
# Shop growth varies with demand and DTC expansion. Retention weakness is permanent in the specified brands.
$paths = [ordered]@{
    A = @{
        Name='Core franchises'; Probability=[decimal]0.40; Moat=$true; HCost=0.455; UCost=0.434; OCost=0.542
        HReach=[decimal[]]@(0.116,0.095,0.088,0.071,0.059,0.047,0.039,0.032,0.021)
        UReach=[decimal[]]@(0.035,0.031,0.032,0.031,0.028,0.025,0.021,0.018,0.013)
        OReach=[decimal[]]@(0.105,0.075,0.050,0.030,0.025,0.020,0.016,0.015,0.014)
        HPrice=0.020; UPrice=0.020; HPenalty=0; UPenalty=0; Footprint=1.00; Corporate=1.00
        ResearchFive=7700; ResearchTen=10000
    }
    B = @{
        Name='Everyday adoption'; Probability=[decimal]0.20; Moat=$true; HCost=0.475; UCost=0.434; OCost=0.542
        HReach=[decimal[]]@(0.198,0.186,0.154,0.133,0.103,0.089,0.071,0.050,0.025)
        UReach=[decimal[]]@(0.037,0.034,0.035,0.034,0.028,0.025,0.021,0.018,0.013)
        OReach=[decimal[]]@(0.105,0.075,0.050,0.030,0.025,0.020,0.016,0.015,0.014)
        HPrice=0.019; UPrice=0.020; HPenalty=0; UPenalty=0; Footprint=1.15; Corporate=0.98
        ResearchFive=9400; ResearchTen=13400
    }
    C = @{
        Name='Running displacement'; Probability=[decimal]0.20; Moat=$true; HCost=0.485; UCost=0.437; OCost=0.550
        HReach=[decimal[]]@(-0.087,-0.126,-0.111,-0.054,0.023,0.021,0.020,0.016,0.016)
        UReach=[decimal[]]@(0.038,0.035,0.033,0.032,0.021,0.017,0.016,0.015,0.014)
        OReach=[decimal[]]@(0.064,0.049,0.034,0.030,0.023,0.020,0.019,0.016,0.014)
        HPrice=0.017; UPrice=0.020; HPenalty=0.034; UPenalty=0; Footprint=0.92; Corporate=1.01
        ResearchFive=5500; ResearchTen=6400
    }
    D = @{
        Name='UGG substitution'; Probability=[decimal]0.15; Moat=$false; HCost=0.457; UCost=0.489; OCost=0.550
        HReach=[decimal[]]@(0.110,0.091,0.082,0.067,0.055,0.045,0.037,0.031,0.023)
        UReach=[decimal[]]@(-0.082,-0.112,-0.104,-0.080,-0.064,-0.059,-0.055,-0.040,-0.010)
        OReach=[decimal[]]@(0.064,0.049,0.034,0.030,0.023,0.020,0.019,0.016,0.014)
        HPrice=0.020; UPrice=0.017; HPenalty=0; UPenalty=0.030; Footprint=0.94; Corporate=1.01
        ResearchFive=6300; ResearchTen=7200
    }
    E = @{
        Name='Dual brand erosion'; Probability=[decimal]0.05; Moat=$false; HCost=0.459; UCost=0.464; OCost=0.562
        HReach=[decimal[]]@(-0.105,-0.136,-0.112,-0.084,0.019,0.018,0.017,0.017,0.018)
        UReach=[decimal[]]@(-0.135,-0.164,-0.150,-0.127,-0.033,-0.027,-0.017,-0.007,0.003)
        OReach=[decimal[]]@(0.042,0.031,0.025,0.014,0.013,0.013,0.012,0.012,0.012)
        HPrice=0.017; UPrice=0.016; HPenalty=0.041; UPenalty=0.038; Footprint=0.84; Corporate=0.92
        ResearchFive=3600; ResearchTen=3650
    }
}

# Start fixtures by brand. Store and online share, geographic split and ASP are model estimates.
$brands = @(
    @{ Code='H'; Wholesale=0.64; International=0.45; DtcStore=0.38; Doors=5500; Stores=75; WPrice=65; DPrice=120; COGS=0.435; Payroll=0.052; Marketing=0.106; Rent=0.020; Service=0.037; RD=0.015; Dep=0.003 },
    @{ Code='U'; Wholesale=0.54; International=0.43; DtcStore=0.48; Doors=4700; Stores=148; WPrice=63; DPrice=117; COGS=0.414; Payroll=0.056; Marketing=0.082; Rent=0.031; Service=0.033; RD=0.011; Dep=0.0045 },
    @{ Code='O'; Wholesale=0.75; International=0.36; DtcStore=0; Doors=1100; Stores=0; WPrice=34; DPrice=61; COGS=0.535; Payroll=0.126; Marketing=0.116; Rent=0.001; Service=0.071; RD=0.010; Dep=0.001 }
)
