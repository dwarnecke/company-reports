# Dollar amounts in billions, line counts in millions, monthly yields in dollars.
$Treasury = [decimal]0.0498
$Premium = [decimal]0.0462
$Discount = $Treasury + $Premium
$Growth = 0.02
$Shares = 0.164814320
$ConvertedShares = 0.177382160
$CoxPreference = 6.0
$CoxPreferredBook = 5.852
$CoxPreferredCoupon = 0.06875
$CoxConversionPrice = 477.41
$CoxPreferredDividend = $CoxPreference * $CoxPreferredCoupon
$BookTaxRate = 0.25
$BaseCoupon = 0.053
$ReportedDebt = 107.052
$PrincipalDebt = 108.574
$FinanceLeases = 0.70 # Proxy, Cox FY25 stand-alone 0.737; legacy implicit/immaterial.
$VendorFinancing = 1.180
$RedeemablePreferred = 0.159
$ReportedCash = 0.573
$MinimumCash = 0.60
$RestrictedCash = 0.043
$NonOperatingAsset = 0.0
$ReportedEquity = 29.820
$BookDebt = $ReportedDebt + $FinanceLeases + $VendorFinancing + $RedeemablePreferred
$InvestedCapital = $BookDebt + $ReportedEquity - [math]::Max(0.0,$ReportedCash-$MinimumCash) - $NonOperatingAsset
$L = $BookDebt / $InvestedCapital
$TenderPrincipal = 2.719
$TenderCash = (1.274*0.54371)+(0.917*0.54883)+(0.528*0.57670)
$TenderCoupon = (1.274*0.0385)+(0.917*0.0395)+(0.528*0.037)
$TenderAccruedFees = 0.06
$HedgeLiability = 0.387
$InterestAccrual = 1.455
$PensionDeficit = 0.017
$DeferredTaxOpen = 18.819
$OpAccountsPayable = 14.644 - $InterestAccrual - $VendorFinancing
$OrdinaryReceivables = 4.396 - 1.4
$OperatingCurrentOther = 1.249 - $RestrictedCash
$EipGross = 2.700
$EipDebt = 1.696
$NetEip = $EipGross + $RestrictedCash - $EipDebt
$OtherLongAssets = 5.707 - 1.300
$OtherLongLiabilities = 6.434 - $FinanceLeases - $RedeemablePreferred - $HedgeLiability - $PensionDeficit
$PpeOpen = 62.786
$IntangiblesOpen = 6.091
$GoodwillFranchises = 29.748 + 67.915
$AdTroughYear = 3
$AdTrough = 0.37 * 0.25
$GrowthInflation = 0.02
$EipOperatingCost = 0.0486
$StreamingFundingExpense = 0.22
$OrdinaryRoc = 0.105
$StrongRoc = 0.115
$Maturities = @(2.305,6.516,7.183,16.588,9.383,6.537,6.117,6.001,3.900,2.441)
$StubShare = 12.0 / 92.0
$ElapsedQuarter = 1 - $StubShare
$NormalizedQ4Deductions = 0.18
$DtaCarryforwardPool = 0.24
$Q4NonIncomeDebtCashUse = 0.075
$Q4Revenue = [ordered]@{
    Internet=7.020; Mobile=1.205; Video=3.493; Voice=0.349; Small=1.087
    Enterprise=0.775; Cox=0.866; Ad=0.610; Other=1.110
}
$Q4Costs = [ordered]@{
    Programming=2.277; Direct=2.357; Field=1.633; Care=0.870; Sales=1.150
    Overhead=1.592; Transition=0.19; SBC=0.17; Dep=2.82; Amort=0.225
}
$Q4Capex = [ordered]@{ Equipment=0.69; Scale=0.39; Rebuild=0.74; Support=0.60; Rural=0.29; Extensions=0.478 }
$Q4OperatingWc = -0.13
$Q4OtherOperating = 0.03
$Q4FinancingInterest = 1.41
$Q4ActualAdCore = 0.410
$Q4Political = 0.200
$OpenVolumes = [ordered]@{ Legacy=27.06; Cox=5.00; Mobile=13.50; Video=13.20; Voice=4.73; Small=2.209; Enterprise=1.0; CoxBusiness=1.0; Passings=71.04 }
$ProfileYears = @(1,3,5,8,10)
# Five knots. Use annual interpolation with the Q4 starting point in OpenVolumes and sources in assumptions.
$Cases = [ordered]@{
    A = @{
        Name='Managed Erosion'; Prob=0.40; Research=@(66,72); PremiumR=0.009; Refi=0.0650; LateReplacement=1.00; DebtCap=@(3.90,3.65,3.60,3.60,3.60)
        Legacy=@(26.55,25.95,26,26.15,26.25); Cox=@(4.85,4.70,4.75,4.85,4.95)
        InternetYield=@(72,72.6,75.5,79,82); CoxYield=@(76,75,77,80,83)
        Mobile=@(15.30,18.60,21.40,24.70,26.00); MobileYield=@(29.8,31.0,32.0,33.5,34.7)
        Video=@(12.65,11.42,10.05,8.25,7.32); VideoGross=@(95,96,97,99,101)
        Voice=@(4.19,3.32,2.64,1.88,1.49); VoiceYield=@(25,26,27,28.5,29.6)
        Small=@(2.18,2.16,2.16,2.18,2.22); SmallYield=@(166,172,179,189,197)
        Enterprise=@(1.025,1.085,1.155,1.270,1.345); CoxBusiness=@(1.005,1.045,1.11,1.21,1.28)
        Passings=@(72.2,74.4,76.3,79.0,80.6); Saving=@(0.65,1.55,1.70,1.76,1.80)
        Transition=@(0.53,0.15,0.06,0.04,0.04); MobileUnitCost=@(15.4,15.0,14.9,15.0,15.1)
        Rebuild=@(2.95,1.85,1.80,1.98,2.08); Rural=@(0.91,0.66,0.52,0.50,0.50); Ext=@(1.80,1.55,1.62,1.85,2.02)
        ProgramMix=@(1,0.99,0.96,0.93,0.92); Promo=@(0.22,0.15,0.14,0.14,0.14)
        ServiceInvestment=@(0,0,0,0,0); Consolidation=@(0,0,0,0,0)
    }
    B = @{
        Name='Bundle Adoption'; Prob=0.25; Research=@(75,86); PremiumR=0.019; Refi=0.0610; LateReplacement=0.84; DebtCap=@(3.78,3.50,3.50,3.50,3.50)
        Legacy=@(27.12,28.00,29.00,30.80,31.50); Cox=@(5.02,5.55,6.00,6.45,6.55)
        InternetYield=@(72.7,74.3,76.5,80.2,83); CoxYield=@(75,75.8,77.6,81.4,84.0)
        Mobile=@(15.75,20.65,25.0,29.6,32.0); MobileYield=@(29.7,30.4,31.6,32.7,33.8)
        Video=@(13.00,12.60,12.14,10.90,10.15); VideoGross=@(95,96.5,98.0,101,103)
        Voice=@(4.20,3.34,2.66,1.90,1.54); VoiceYield=@(25,26,27,28.5,29.6)
        Small=@(2.20,2.22,2.28,2.37,2.42); SmallYield=@(166,174,184,194,202)
        Enterprise=@(1.038,1.13,1.23,1.39,1.49); CoxBusiness=@(1.025,1.135,1.24,1.40,1.51)
        Passings=@(72.4,75.0,77.5,80.8,82.7); Saving=@(1.04,2.52,2.70,2.83,2.94)
        Transition=@(0.58,0.13,0.04,0.03,0.03); MobileUnitCost=@(15.1,14.5,14.2,14.2,14.3)
        Rebuild=@(3.05,1.90,1.85,2.06,2.19); Rural=@(0.93,0.72,0.57,0.53,0.53); Ext=@(1.95,1.95,2.02,2.20,2.45)
        ProgramMix=@(1.00,0.99,0.97,0.95,0.94); Promo=@(0.29,0.18,0.22,0.28,0.30)
        ServiceInvestment=@(0.05,0.35,0.65,1.02,1.32); Consolidation=@(0,0,0,0,0)
    }
    C = @{
        Name='Access Parity'; Prob=0.15; Research=@(56,54); PremiumR=0.0; Refi=0.0780; LateReplacement=1.47; DebtCap=@(4.30,4.52,4.50,4.43,4.40)
        Legacy=@(26.18,23.95,21.70,19.98,20.12); Cox=@(4.77,4.30,3.88,3.58,3.64)
        InternetYield=@(69.8,65.2,63.5,64.3,66.7); CoxYield=@(72.0,67.5,65,65.8,68)
        Mobile=@(14.70,17.15,19.1,20.5,21.0); MobileYield=@(29.1,28.6,28.8,29.5,30.5)
        Video=@(12.52,10.60,8.66,6.65,5.65); VideoGross=@(94,94,95,96,98)
        Voice=@(4.11,3.15,2.40,1.59,1.20); VoiceYield=@(25,26,27,28.5,29.6)
        Small=@(2.16,2.02,1.87,1.70,1.69); SmallYield=@(164,165,167,172,178)
        Enterprise=@(1.02,1.055,1.09,1.13,1.16); CoxBusiness=@(1,0.98,0.98,1.015,1.05)
        Passings=@(72,73.5,74.0,74.4,74.6); Saving=@(0.74,1.70,2.65,3.25,3.50)
        Transition=@(0.53,0.22,0.15,0.06,0.04); MobileUnitCost=@(15.6,15.6,15.5,15.6,15.7)
        Rebuild=@(3.05,1.80,1.35,1.55,1.73); Rural=@(0.84,0.50,0.35,0.31,0.32); Ext=@(1.63,0.95,0.80,0.97,1.14)
        ProgramMix=@(0.99,0.94,0.90,0.88,0.88); Promo=@(0.36,0.41,0.35,0.29,0.26)
        ServiceInvestment=@(0,0,0,0,0); Consolidation=@(0.14,0.95,1.80,2.45,2.65)
    }
    D = @{
        Name='Cox Integration Stall'; Prob=0.10; Research=@(62,67); PremiumR=0.009; Refi=0.0715; LateReplacement=0.76; DebtCap=@(4.08,4.12,4.05,3.95,3.85)
        Legacy=@(26.48,25.64,25.51,25.72,25.90); Cox=@(4.49,3.77,3.57,3.50,3.55)
        InternetYield=@(72.1,72.2,74.05,77.5,80.5); CoxYield=@(72,69,70,74,77)
        Mobile=@(14.95,17.4,19.7,22.5,24.0); MobileYield=@(29.7,30.5,31.6,32.8,34)
        Video=@(12.56,11.0,9.49,7.86,7.06); VideoGross=@(94.5,95.2,96.6,98.8,100.5)
        Voice=@(4.14,3.25,2.55,1.80,1.42); VoiceYield=@(25,26,27,28.5,29.6)
        Small=@(2.17,2.12,2.11,2.13,2.16); SmallYield=@(165,170,175,183,190)
        Enterprise=@(1.023,1.074,1.136,1.22,1.29); CoxBusiness=@(0.98,0.945,0.97,1.04,1.10)
        Passings=@(72,74,75.6,77.7,79.0); Saving=@(0.20,0.63,1.18,1.44,1.59)
        Transition=@(0.97,0.73,0.24,0.07,0.04); MobileUnitCost=@(15.55,15.4,15.15,15.15,15.2)
        Rebuild=@(3.0,2.00,1.72,1.88,2.06); Rural=@(0.89,0.62,0.45,0.45,0.46); Ext=@(1.75,1.48,1.45,1.66,1.91)
        ProgramMix=@(1.0,0.99,0.95,0.93,0.92); Promo=@(0.26,0.27,0.20,0.17,0.17)
        ServiceInvestment=@(0,0,0,0,0); Consolidation=@(0,0,0,0,0)
    }
    E = @{
        Name='Wholesale Reset'; Prob=0.04; Research=@(63,69); PremiumR=0.009; Refi=0.0690; LateReplacement=0.84; DebtCap=@(4.0,4.0,3.92,3.80,3.77)
        Legacy=@(26.49,25.77,25.72,25.78,25.97); Cox=@(4.80,4.55,4.55,4.58,4.65)
        InternetYield=@(71.8,72.0,74.7,78.1,81); CoxYield=@(75,73.5,76,79,82)
        Mobile=@(14.60,15.50,17.65,21.0,23.05); MobileYield=@(29.6,29.5,31.0,32.5,34.0)
        Video=@(12.61,11.25,9.94,8.18,7.37); VideoGross=@(94.8,96,97.0,99.0,101)
        Voice=@(4.18,3.30,2.63,1.85,1.47); VoiceYield=@(25,26,27,28.5,29.6)
        Small=@(2.18,2.15,2.15,2.17,2.20); SmallYield=@(166,172,179,187,195)
        Enterprise=@(1.025,1.085,1.155,1.26,1.33); CoxBusiness=@(1.005,1.044,1.095,1.19,1.27)
        Passings=@(72.2,74.4,76.15,78.7,80.2); Saving=@(0.56,1.48,1.63,1.74,1.80)
        Transition=@(0.52,0.18,0.11,0.05,0.04); MobileUnitCost=@(16.35,19.05,18.0,17.05,16.8)
        Rebuild=@(2.95,1.80,1.75,1.97,2.08); Rural=@(0.91,0.65,0.49,0.47,0.48); Ext=@(1.76,1.50,1.55,1.77,1.98)
        ProgramMix=@(1.00,0.99,0.96,0.93,0.92); Promo=@(0.20,0.10,0.10,0.11,0.13)
        ServiceInvestment=@(0,0,0,0,0); Consolidation=@(0,0,0,0,0)
    }
}
$DefaultCase = @{
    Name='Creditor Restructuring'; Prob=0.06; Year=4; Ebitda=19.0; Multiple=5.0
    DebtAtEvent=105.0; Cash=0.60; PriorityCosts=2.4; RecapDebt=66.0; StubFraction=0.0
}
