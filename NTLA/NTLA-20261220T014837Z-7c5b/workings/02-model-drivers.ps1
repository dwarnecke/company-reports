# USD millions, except per-treatment amounts in USD thousands, dates, shares in millions, and rates.
$ValuationDate = [datetime]'2026-12-19'
$BalanceDate = [datetime]'2026-09-30'
$FiscalClose = [datetime]'2026-12-31'
$Treasury = 0.0498d
$EquityPremium = 0.0462d
$LongGrowth = 0.025
$Shares = 152.813941
$MinimumCash = 50.0
$Latest = @{
    CashAndSecurities=614.807; Investments=11.497; RestrictedCash=15.404; OtherAssets=2.204
    Receivables=7.499; Inventory=0.0; Prepaids=24.741; Payables=12.553; Accruals=46.774
    Ppe=13.919; LeaseAsset=212.489; LeaseLiability=156.413; DebtBook=73.731; DebtFace=75.0; Equity=613.089
    DeferredLoanFees=1.700; UnpaidLoanFees=1.500
}
$Q4 = @{
    Collaboration=7.5; Research=72.0; SellingAndAdmin=38.0; Sbc=14.4; PpeDa=2.1; CashRent=6.245
    LeaseRelease=0.9; Capex=2.0; WorkingCapitalUse=4.0; TreasuryIncome=4.5; InterestAndFees=2.4
}
$DebtTerms = @{ OrbiMedRate=0.1065; RefiRate=0.090; InitialCommitments=225.0; UndrawnFee=0.005; ExitFee=0.0475; RefiFee=0.01 }
$TaxTerms = @{
    Fed=0.21; StateNet=0.04; Post2017=1634.4; Pre2018=36.9; StateNol=1678.0; FedCredit=175.5; StateCredit=86.4
    YtdBookLoss=330.350; PriorResearchTaxDeduction2026=170.0; Deduction=@(176.0,115.0,56.2,0,0,0,0,0,0,0)
    FederalNolLimit=0.80; StateNolLimit=0.80; FederalCreditUse=0.75; StateCreditUse=0.50
}
$Historical = [ordered]@{
    FY2023=@{ OperatingLoss=-515.291; Equity=1050.169; Cash=1012.087; OtherInvestment=36.525 }
    FY2024=@{ OperatingLoss=-534.263; Equity=871.956; Cash=861.730; OtherInvestment=26.871 }
    FY2025=@{ OperatingLoss=-440.990; Equity=671.394; Cash=605.134; OtherInvestment=22.458 }
}

# Commercial models use estimated accessible patient stock, new candidates, realized net price,
# and annual infusion throughput. Additional existing patients enter as new markets open.
# The ATTR PN and CM cohorts are disjoint. New eligible patients include new diagnosis and referral.
$PriceH = @(1050,1030,1000,970,920,880,850,830,810,800)
$PriceP = @(650,645,630,610,600,580,565,550,540,530)
$PriceC = @(700,700,690,680,650,625,590,560,535,520)
$HaeEntrants = @(550,650,720,780,820,840,860,880,900,925)
$HaeNewMarkets = @(7000,3400,2600,1400,0,0,0,0,0,0)
$PnEntrants = @(0,0,410,550,650,680,700,730,760,790)
$PnNewMarkets = @(0,0,4300,2500,2000,800,0,0,0,0)
$CmEntrants = @(0,0,0,4500,7800,9600,10600,11400,12100,12900)
$CmNewMarkets = @(0,0,0,28000,25000,9500,6000,0,0,0)
$HaeDropout = 0.045
$PnDropout = 0.075
$CmDropout = 0.14
$MaxAnnualReach = 0.36

# Global product economics. Royalties include ordinary in-license royalties.
$NormalRoyalty = 0.03
$DisruptedRoyalty = 0.09
$PartnerShare = 0.25
$HaeVariableSelling = 0.09
$AttrVariableSelling = 0.08
$HaeCost = @(125,116,107,100,94,92,91,90,90,91)
$PnCost = @(125,124,116,109,103,99,98,96,96,97)
$CmCost = @(136,135,134,126,114,105,99,94,92,93)
$FixedCashRent = @(32.530,25.461,26.221,27.005,27.815,28.650,29.509,30.395,31.306,32.245)
$LeaseRelease = @(5.0,5.0,5.0,5.0,5.0,5.0,5.0,5.0,5.0,5.0)
$RenewalTransition = @(0,0,0,0,0,0,.10,.35,.65,.85)
$LicenseAmortizationYears = 10
$VariableRent = @(9.0,9.2,9.4,9.6,9.8,10.0,10.2,10.4,10.6,10.8)
$NewLeaseRent = @(0,2.5,2.6,2.7,2.8,2.9,3.0,3.1,3.2,3.3)
$OrdinaryTerms = @{ ReceivableDays=35; InventoryDays=115; PayableDays=55; OutsourcedResearch=0.40; PrepaidRatio=0.06; AccruedRatio=0.075 }
$RestrictedTerms = @{ ReceivableDays=55; InventoryDays=145; PayableDays=50; OutsourcedResearch=0.40; PrepaidRatio=0.06; AccruedRatio=0.075 }
$ZeroPath = @(0,0,0,0,0,0,0,0,0,0)
$DcfInputs = [ordered]@{
    A=@{
        Name='Dual Launch'; Probability=0.35; Size5=2500; Size10=3950
        H=@(140,340,670,1000,1200,1130,980,880,810,845); P=@(0,0,75,230,460,575,660,735,810,850); C=@(0,0,0,290,1750,2700,3900,4900,5200,5500)
        PriceH=$PriceH; PriceP=$PriceP; PriceC=$PriceC; Reach=@(1.0,1.0,1.0); UnitCostMultiplier=1.0; Terms=$OrdinaryTerms
        ResearchH=@(80,83,85,85,91,92,93,94,95,96); ResearchT=@(125,138,145,147,135,140,146,151,154,156); ResearchShared=@(105,110,118,140,170,200,227,250,281,292)
        SalesH=@(68,86,101,106,113,112,102,96,96,99); SalesT=@(0,5,32,85,118,139,163,179,191,200); Gna=@(74,79,85,95,110,123,134,143,158,165)
        Sbc=@(59,64,70,78,94,106,119,132,142,146); Capex=@(7,10,15,25,39,46,53,56,58,60)
        Draws=@(75,0,40,0,0); CashReserve=@(50,50,50,50,50,50,50,50,50,50); ReimburseEligible=@(.80,.80,.67,.57,.35,.20,.15,.10,.05,.03)
        LicenseUpfront=$ZeroPath; Royalty=$NormalRoyalty
    }
    B=@{
        Name='Cardiac Setback'; Probability=0.25; Size5=1250; Size10=1000
        H=@(140,340,670,1000,1200,1130,980,880,810,845); P=@(0,0,30,130,250,380,500,580,630,665); C=$ZeroPath
        PriceH=$PriceH; PriceP=$PriceP; PriceC=$PriceC; Reach=@(1.0,0.84,0.0); UnitCostMultiplier=1.03; Terms=$OrdinaryTerms
        ResearchH=@(80,83,85,88,85,76,64,61,62,64); ResearchT=@(125,136,115,69,57,52,50,50,52,55); ResearchShared=@(105,100,90,85,80,75,70,71,72,75)
        SalesH=@(68,86,101,106,108,102,94,90,90,92); SalesT=@(0,3,14,24,32,39,46,49,51,53); Gna=@(74,77,80,83,85,83,81,80,81,84)
        Sbc=@(59,60,62,66,72,72,72,72,73,75); Capex=@(7,9,12,16,19,18,17,17,17,18)
        Draws=@(75,0,40,0,0); CashReserve=@(50,50,50,50,50,50,50,50,50,50); ReimburseEligible=@(.80,.79,.64,.50,.30,.20,.15,.10,.08,.06)
        LicenseUpfront=$ZeroPath; Royalty=$NormalRoyalty
    }
    C=@{
        Name='Restricted Access'; Probability=0.15; Size5=700; Size10=1175
        H=@(55,145,245,360,440,450,451,445,446,460); P=@(0,0,25,80,172,220,270,310,340,355); C=@(0,0,0,80,490,670,970,1240,1480,1590)
        PriceH=@(950,900,850,820,800,770,745,735,715,700); PriceP=@(550,545,530,505,490,475,465,455,445,440); PriceC=@(600,600,590,575,545,520,495,480,465,450)
        Reach=@(.59,.62,.60); UnitCostMultiplier=1.10; Terms=$RestrictedTerms
        ResearchH=@(80,50,42,39,37,38,40,42,43,45); ResearchT=@(126,132,127,95,60,53,50,50,54,57); ResearchShared=@(105,50,36,33,32,34,35,36,38,40)
        SalesH=@(66,48,48,49,52,52,54,56,57,58); SalesT=@(0,3,15,28,39,44,52,59,64,67); Gna=@(73,65,50,51,54,58,59,61,63,65)
        Sbc=@(59,49,47,47,48,49,50,52,54,56); Capex=@(7,8,10,12,15,17,19,21,23,24)
        Draws=@(75,0,0,0,0); CashReserve=@(50,150,150,150,50,50,50,50,50,50); ReimburseEligible=@(.80,.80,.67,.57,.35,.20,.15,.10,.07,.05)
        LicenseUpfront=$ZeroPath; Royalty=$NormalRoyalty
    }
    D=@{
        Name='ATTR Rescue'; Probability=0.10; Size5=1100; Size10=2900
        H=$ZeroPath; P=@(0,0,65,180,350,455,560,610,675,735); C=@(0,0,0,220,1370,2100,2950,3890,4560,4750)
        PriceH=$PriceH; PriceP=$PriceP; PriceC=$PriceC; Reach=@(0.0,.95,.94); UnitCostMultiplier=1.03; Terms=$OrdinaryTerms
        ResearchH=@(48,22,12,6,0,0,0,0,0,0); ResearchT=@(130,140,147,150,142,146,152,153,159,162); ResearchShared=@(92,82,77,88,115,145,175,205,231,245)
        SalesH=@(40,10,3,0,0,0,0,0,0,0); SalesT=@(0,4,30,71,99,119,142,159,172,183); Gna=@(72,69,69,76,90,103,111,123,132,141)
        Sbc=@(55,49,52,55,66,77,88,97,109,114); Capex=@(6,7,11,19,29,35,41,45,48,50)
        Draws=@(0,0,0,0,0); CashReserve=@(50,75,75,75,50,50,50,50,50,50); ReimburseEligible=@(.80,.80,.70,.60,.45,.25,.17,.11,.08,.06)
        LicenseUpfront=$ZeroPath; Royalty=$NormalRoyalty
    }
    E=@{
        Name='Rights Disruption'; Probability=0.05; Size5=1200; Size10=2050
        H=@(0,110,300,560,700,660,530,470,408,420); P=@(0,0,40,135,300,355,430,500,534,550); C=@(0,0,0,140,700,1130,1700,2280,2730,2940)
        PriceH=@(1000,970,930,900,860,820,785,755,725,710); PriceP=@(660,640,620,600,570,550,535,510,495,485); PriceC=@(680,675,665,650,615,590,560,535,515,500)
        Reach=@(.68,.75,.70); UnitCostMultiplier=1.08; Terms=$OrdinaryTerms
        ResearchH=@(78,65,60,55,52,51,50,50,53,55); ResearchT=@(125,133,135,125,121,112,115,117,125,129); ResearchShared=@(100,80,70,70,89,102,116,124,133,143)
        SalesH=@(53,61,73,79,82,79,75,74,74,75); SalesT=@(0,4,25,53,76,94,108,120,129,137); Gna=@(84,81,75,72,75,79,84,90,96,103)
        Sbc=@(58,58,60,65,72,80,89,96,104,108); Capex=@(7,8,11,16,23,28,34,39,43,45)
        Draws=@(0,0,0,0,0); CashReserve=@(50,75,75,75,50,50,50,50,50,50); ReimburseEligible=@(.80,.80,.67,.57,.40,.22,.16,.11,.08,.05)
        LicenseUpfront=@(0,60,0,0,0,0,0,0,0,0); Royalty=$DisruptedRoyalty
    }
}
$Liquidation = @{
    Name='Distressed Winddown'; Probability=0.10; Time=1.0
    OperationsAndInvestment=366.0; TechnologySale=30.0; PublicInvestmentRetention=.65; PrivateInvestmentRetention=.10
    ReceivablesAndPpe=8.0; TrappedCashRecovery=8.0; OtherClaims=39.0; LeaseSettlement=68.0
    WinddownAndPatientCosts=42.0; DebtInterestAndFeesDue=3.0
}
