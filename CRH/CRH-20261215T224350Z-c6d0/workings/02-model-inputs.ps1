# Model inputs as of 2026-12-15. Dollars and volumes in billions unless noted.
# Change this file and run 02-model-dcf.ps1. Rates are decimals.
[decimal]$Treasury = 0.0484
[decimal]$EquityPremium = 0.0462
[decimal]$DiscountRate = $Treasury+$EquityPremium
[decimal]$Shares = 0.666930751
[decimal]$TerminalGrowth = 0.0325
[decimal]$TaxRate = 0.23
[decimal]$P1TaxBenefit = 0.035
[decimal]$P2TaxBenefit = 0.020
[decimal]$InterestRate = 0.0515
# Existing fixed mix before 2027-29 liabilities roll. Later periods use the refinancing basis.
$InterestTransition = @(0.0040,0.0025,0.0010,0,0,0,0,0,0,0)
[decimal]$MinorityIncomeBase = 0.060
[decimal]$EquityMethodIncomeBase = 0.030
[decimal]$SeptDebt = 19.624
[decimal]$FinanceLeases = 0.633
[decimal]$SeptEquity = 26.018
[decimal]$RedeemableMinority = 0.407
[decimal]$SeptCash = 5.108
[decimal]$OperatingCash = 2.000
[decimal]$TrappedCash = 0.300
[decimal]$OpeningGrossCash = 3.896
[decimal]$OpeningDebt = 26.996+$FinanceLeases
[decimal]$OpeningMinority = 1.021+$RedeemableMinority
[decimal]$OpeningCommonEquity = 24.997
[decimal]$OpeningProductiveAssets = 31.200
[decimal]$OpeningGoodwill = 17.773
[decimal]$OpeningWC = 7.750
[decimal]$DistressEbitda = 4.50
[decimal]$DistressMultiple = 5.0
[decimal]$DistressCosts = 0.85
[decimal]$DealAssetFraction = 0.55
[decimal]$DealWCFraction = 0.05
[decimal]$FiscalStub = [decimal]16/92
[decimal]$SbcRatio = 0.0039
[decimal]$RecurringDealCost = 0.025
[decimal]$PensionCashOverServiceP1 = 0.022
[decimal]$PensionCashOverServiceP2 = 0.012
[decimal]$OtherInitialCostP1 = 0.070
[decimal]$OtherInitialCostP2 = 0.030
[decimal]$MatureCostInflation = 0.023
[decimal]$CycleDepth = 0.15
[decimal]$MaterialsPriceTilt = 0
[decimal]$MediumTermDemandTilt = 0
[decimal]$CostTilt = 0
[decimal]$CapexTilt = 0
[decimal]$WorkingCapitalTilt = 0
[decimal]$AmortizationTilt = 0
[decimal]$DealPriceTilt = 0
[decimal]$MoatROICTilt = 0
# Rows are product, segment, 9M26 GAAP, estimated Q4 2026 GAAP, annualization
# and sold-scope adjustment, price per physical unit (or $1bn per activity-index unit),
# then relative exposure to the industry downturn.
$ProductInputs = @(
    ,@('Americas aggregates','M',2.661,1.035,0.474,19.50,0.84)
    ,@('Americas cement and SCM','M',1.925,0.715,0.426,140.00,1.00)
    ,@('Americas asphalt','M',2.467,0.893,0.040,83.00,0.67)
    ,@('Americas readymix','M',1.614,0.626,0.010,151.00,1.00)
    ,@('Americas paving','M',4.999,1.761,0,1.00,0.48)
    ,@('Americas utility and infrastructure','B',2.197,0.940,0.950,1.00,0.48)
    ,@('Americas outdoor living','B',3.340,0.710,-0.350,1.00,0.85)
    ,@('International aggregates','I',1.575,0.525,0,13.00,0.83)
    ,@('International cement','I',2.795,0.895,0,125.00,0.90)
    ,@('International asphalt','I',0.675,0.225,0,86.00,0.62)
    ,@('International readymix','I',2.110,0.690,0,123.00,0.88)
    ,@('International paving','I',1.174,0.405,0,1.00,0.42)
    ,@('International building products','I',2.011,0.540,-0.550,1.00,0.76)
)
# Labor ex SBC, energy, materials, freight, subcontract, overhead ex SBC.
$BaseCost = @{ M=@(0.213,0.049,0.226,0.082,0.132,0.074)
    B=@(0.192,0.018,0.310,0.080,0.062,0.132)
    I=@(0.196,0.083,0.237,0.089,0.072,0.154) }
$CostNames = @('Labor','Energy','Materials','Freight','Subcontract','Overhead')
$FixedCostShares = @(0.30,0.10,0.03,0.10,0.08,0.75)
$CostInflationDifferential = @(0.005,0.001,0.001,0.002,0.003,0.002)
# Near-term productivity gains shown in dollars at the pre-fade stage.
$CommonProductivity = @(0.04,0.15,0.27,0.31,0.36,0.40,0.43,0.44,0.45,0.46)
$CycleProfile = @(0,0,0.45,1,0.45,0.18,0,0,0,0)
$FadeWeights = @(0,0,0,0,0,0,0,0.333333333333,0.666666666667,1)
$CapexBase = @{M=0.076; B=0.055; I=0.077}
$DepBase = @{M=0.058; B=0.061; I=0.057}
$WCBase = @{M=0.188; B=0.206; I=0.187}
# Segment profiles are volumes before the temporary cycle, in year order.
# Additional volume/price distinctions below map product differences within each segment.
# Steady costs are cycle-average cash cost shares, before separately deducted SBC.
$Cases = [ordered]@{
    A=@{ Name='Local Compounding'; Probability=[decimal]0.60; Size5=52; Size10=65; Return=0.112
        Volume=@{M=@(.024,.022,.021,.020,.019,.018,.017,.014,.012,.010)
                 B=@(.022,.025,.024,.023,.021,.020,.018,.015,.013,.011)
                 I=@(.010,.012,.013,.013,.012,.012,.011,.010,.009,.008)}
        Price=@(.030,.030,.027,.025,.026,.025,.024,.024,.023,.023)
        BoltOn=@(.54,.62,.64,.57,.67,.65,.62,.54,.47,.42)
        DealMultiple=1.90; DealMix=@(.61,.18,.21); CostBenefit=1.00
        CapexShift=@(.001,.002,-.004,-.008,-.001,.002,.001,.001,0,0)
        DepShift=@(.001,.0015,.002,.002,.0015,.0015,.001,0,0,0)
        WCTilt=0; InterestSpread=0
        SteadyCost=@{M=@(.210,.047,.223,.080,.132,.070); B=@(.190,.019,.304,.080,.064,.133); I=@(.192,.082,.236,.088,.074,.146)}
        SteadyCap=@(.076,.056,.077); SteadyDA=@(.057,.056,.058) }
    B=@{ Name='Utility Platform'; Probability=[decimal]0.20; Size5=61; Size10=85; Return=0.120
        Volume=@{M=@(.043,.045,.043,.041,.039,.035,.030,.025,.018,.012)
                 B=@(.059,.069,.068,.066,.061,.056,.048,.039,.028,.017)
                 I=@(.014,.016,.017,.017,.016,.016,.014,.013,.011,.009)}
        Price=@(.033,.033,.030,.028,.029,.028,.027,.026,.025,.023)
        BoltOn=@(.72,.96,1.10,1.06,1.17,1.10,1.02,.87,.71,.56)
        DealMultiple=2.15; DealMix=@(.44,.44,.12); CostBenefit=1.23
        CapexShift=@(.004,.009,.009,.005,.009,.008,.007,.004,.002,.001)
        DepShift=@(.002,.003,.004,.004,.004,.004,.003,.002,.001,0)
        WCTilt=.004; InterestSpread=0
        SteadyCost=@{M=@(.205,.047,.222,.078,.129,.069); B=@(.183,.019,.302,.076,.061,.117); I=@(.192,.082,.236,.088,.074,.146)}
        SteadyCap=@(.077,.066,.077); SteadyDA=@(.057,.058,.058) }
    C=@{ Name='Local Advantage Erodes'; Probability=[decimal]0.08; Size5=44; Size10=50; Return=0
        Volume=@{M=@(.012,.009,.003,-.002,-.003,.002,.005,.007,.008,.009)
                 B=@(.015,.016,.014,.013,.014,.014,.014,.013,.012,.010)
                 I=@(.006,.005,.004,.003,.004,.006,.007,.008,.008,.008)}
        Price=@(.024,.021,.019,.019,.020,.021,.022,.022,.023,.023)
        BoltOn=@(.36,.30,.24,.18,.23,.25,.26,.26,.25,.24)
        DealMultiple=1.70; DealMix=@(.45,.22,.33); CostBenefit=.48
        CapexShift=@(.001,0,-.005,-.012,-.007,-.005,-.004,-.003,-.003,-.002)
        DepShift=@(.001,.0015,.002,.002,.002,.0015,.001,0,0,0)
        WCTilt=.002; InterestSpread=.005
        SteadyCost=@{M=@(.220,.052,.231,.091,.133,.078); B=@(.193,.019,.309,.080,.064,.133); I=@(.201,.084,.242,.096,.074,.149)}
        SteadyCap=@(.071,.055,.073); SteadyDA=@(.057,.056,.058) }
    E=@{ Name='Highway Funding Reset'; Probability=[decimal]0.10; Size5=47; Size10=56; Return=0.108
        Volume=@{M=@(.014,.010,.008,.009,.009,.010,.011,.011,.010,.010)
                 B=@(.019,.021,.022,.021,.020,.019,.018,.015,.012,.010)
                 I=@(.010,.012,.013,.013,.012,.012,.011,.010,.009,.008)}
        Price=@(.028,.027,.025,.023,.025,.025,.024,.024,.023,.023)
        BoltOn=@(.44,.45,.41,.35,.38,.39,.39,.36,.34,.33)
        DealMultiple=1.85; DealMix=@(.49,.25,.26); CostBenefit=.82
        CapexShift=@(0,-.002,-.008,-.012,-.006,-.003,-.001,0,0,0)
        DepShift=@(.001,.0015,.002,.002,.002,.0015,.001,0,0,0)
        WCTilt=-.004; InterestSpread=.002
        SteadyCost=@{M=@(.217,.048,.225,.083,.137,.075); B=@(.190,.019,.306,.080,.064,.132); I=@(.192,.082,.236,.088,.074,.146)}
        SteadyCap=@(.073,.056,.076); SteadyDA=@(.057,.056,.058) }
    D=@{ Name='Creditor Restructuring'; Probability=[decimal]0.02 }
}
# Historical implied Q4 FY26 guidance slice. Q4 net and EBITDA derive from filed midpoint.
[decimal]$FY26EBITDAMid = 7.900
[decimal]$YTD26EBITDA = 5.895
[decimal]$FY26NetMid = 3.200
[decimal]$YTD26Net = 2.515
[decimal]$FY26DAMid = 2.300
[decimal]$YTD26DA = 1.679


