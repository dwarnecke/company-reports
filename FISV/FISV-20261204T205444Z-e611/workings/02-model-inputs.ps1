# All dollars and transaction values are USD billions. Merchant locations and
# bank accounts are in millions; the issuing and digital activity series use
# FY2026 indices because billable industry units are not disclosed consistently.
@{
    ValuationDate = [datetime]'2026-12-04'
    Treasury = [decimal]0.0508
    TreasuryDate = [datetime]'2026-12-03'
    Premium = [decimal]0.0462
    PremiumDate = [datetime]'2026-12-01'
    Shares = [decimal]0.533847720
    StableGrowth = [decimal]0.0325
    MoatReturn = [decimal]0.12
    PreFade = 7
    Balance = @{
        Cash = 0.545; Minimum = 0.193; Trapped = 0.352; Receivables = 3.826
        Prepaids = 3.030; Advances = 1.354; ContractCosts = 1.056
        CurrentOperatingLiabilities = 5.186; ClientDeposits = 1.015
        ShortDebt = 1.254; LongDebt = 25.809; OperatingLines = 0.641
        PPandE = 3.367; CapitalizedSoftware = 3.450; OtherAmortizing = 6.014
        Goodwill = 30.953; Affiliates = 1.122; OtherAssets = 2.885
        OtherLongLiabilities = 2.915; Settlement = 16.339
        ExcessInvestmentBook = 0.109; ExcessInvestmentValue = 0.080
        CommonBook = 21.060; MinorityBook = 0.024
    }
    Fiscal26 = @{
        CloverLocations = 0.98; CloverSpend = 350; CloverFees = 0.00665
        CloverServices = 0.95; CloverHardwareAndCredit = 0.31
        SmbVolume = 720; SmbYield = 0.00525
        EnterpriseVolume = 2440; EnterpriseYield = 0.00082
        WholesaleVolume = 1260; WholesaleYield = 0.00059
        CoreAccounts = 350; CoreDollars = 6.71
        IssuerIndex = 100; IssuerYield = 0.032; DigitalIndex = 100; DigitalYield = 0.0378
        Postage = 1.380; NineMonthsMerchant = 7.502; NineMonthsFinancial = 6.988
        NineMonthsPostage = 1.025
    }
    Stub = @{
        QuarterEbit = 1.045; QuarterDA = 0.824; QuarterCashCapex = 0.453
        QuarterFundedCapex = 0.177; QuarterWorkingCapital = 0.195
        QuarterOtherReinvestment = 0.080; QuarterMinority = 0.005
        QuarterAffiliate = 0.012; QuarterlyTaxRate = 0.24
    }
    Costs = @{
        # TTM filed cost groups adjusted for amortization already captured in D&A.
        MerchantDirect = 3.58; MerchantPersonnel = 1.40
        MerchantOther = 0.76; MerchantAllocated = 0.748
        FinancialDirect = 0.72; FinancialPersonnel = 2.075
        FinancialOther = 0.445; FinancialAllocated = 1.716
        CorporateCash = 0.57; MerchantSbc = 0.14; FinancialSbc = 0.18
        CorporateSbc = 0.08; SbcSales = 0.01925
        MerchantDAFraction = 0.18; FinancialDAFraction = 0.22
        AdvanceFundingRate = 0.16548; ChargebackRate = 0.0127
        BaseTax = 0.2375; EarlyTaxLoad = 0.0175; InitialInterest = 0.050
        CoreCapexRate = 0.120; EarlyCapexAdd = 0.027
        DAPhysicalRate = 0.275; DAAcquiredRate = 0.19
        NetOtherReinvestment = 0.015; GoodwillFraction = 0.40
        CreditRelief = 0.095; Savings = 0.60
        MinorityShare = 0.003; AffiliateIncome = 0.040
        MerchantUnitCost = 1.00; MerchantTakeRate = 1.00
        CoreRetentionAdjustment = 0.00; WorkingCapitalMultiplier = 1.00
        CreditLossMultiplier = 1.00; RefinancingAdjustment = 0.00
        CloverLocationAdjustment = 0; CloverAttachmentAdjustment = 0
        LegacyVolumeAdjustment = 0; NoncoreActivityAdjustment = 0
    }
    # Percent growth rates by anniversary period, before applying the
    # common demand dip and rebound to payment activity in periods 3 and 4.
    Macro = @(0, 0, -2.3, 1.2, 0.5, 0, 0, 0, 0, 0)
    Outcomes = [ordered]@{
        A = @{
            Name = 'Franchise Repair'; Probability = 0.50; Moat = $true
            Locations = @(8, 8, 8, 8, 7, 7, 6, 5, 4, 4)
            Spend = @(2.5, 2.5, 2.5, 2.5, 2.5, 2.5, 2.5, 2.5, 2, 2)
            Yield = @(0, 0.5, 1, 1, 1, 1, 0.5, 0.5, 0, 0)
            Attach = @(4, 5, 5, 5, 5, 4, 4, 3, 2, 2)
            Smb = @(3, 3, 3, 4, 4, 4, 4, 3.5, 3, 3)
            Enterprise = @(4, 5, 5, 5, 5, 5, 5, 4, 4, 4)
            Wholesale = @(1, 1, 2, 2, 2, 2, 2, 2, 2, 2)
            LegacyYield = @(-0.7, -0.7, -0.7, -0.7, -0.7, -0.7, -0.7, -0.7, -0.7, -0.7)
            CoreAdds = @(5, 5.5, 6, 6, 6, 6, 6, 6, 6, 6)
            CoreLosses = @(3.5, 3, 3, 3, 3, 3, 3.5, 3.5, 3.5, 3.5)
            CorePrice = @(1.2, 1.8, 1.8, 1.8, 1.7, 1.7, 1.5, 1.5, 1.2, 1.2)
            Issuer = @(3, 4, 4, 4, 4, 4, 3.5, 3.5, 3.5, 3.5)
            Digital = @(2, 3.5, 3.5, 4, 4, 4, 4, 3.5, 3.5, 3.5)
            FinYield = @(0.1, 0.7, 0.7, 0.7, 0.7, 0.6, 0.5, 0.5, 0.5, 0.4)
            ServiceFactor = 1.00; PartnerCost = 1.00; CapexAdd = 0
            DebtRate = 0.056; WorkingIntensity = 1.00; InvestScale = 1.00
            Size5 = 26; Size10 = 34
        }
        B = @{
            Name = 'Commerce Breakout'; Probability = 0.20; Moat = $true
            Locations = @(10, 14, 16, 18, 17, 18, 17, 13, 9, 5.5)
            Spend = @(3, 3.5, 3.5, 4, 4, 4, 4, 3, 2.5, 2)
            Yield = @(0.2, 1, 2, 2, 2, 2, 1.5, 1, 0.5, 0)
            Attach = @(6, 8, 10, 10, 9, 9, 8, 6, 4, 2)
            Smb = @(3, 3.5, 3.5, 4, 4, 4, 4, 3.5, 3, 2.5)
            Enterprise = @(6, 7, 8, 8, 8, 8, 7, 6, 5, 4)
            Wholesale = @(1, 0, 0, -1, -1, -1, -1, 0, 0, 1)
            LegacyYield = @(-0.5, -0.5, -0.5, -0.5, -0.5, -0.5, -0.5, -0.5, -0.5, -0.5)
            CoreAdds = @(5, 5.5, 6, 6.5, 7, 7, 7, 7, 6.5, 6)
            CoreLosses = @(3.5, 3, 3, 3, 3, 3, 3, 3.5, 3.5, 3.5)
            CorePrice = @(1.4, 2, 2.5, 2.5, 2.5, 2.4, 2, 1.8, 1.5, 1.2)
            Issuer = @(3, 4.5, 5, 5.5, 6, 6, 5.5, 5, 4.5, 3.5)
            Digital = @(3, 4.5, 5.5, 6, 6, 6, 6, 5, 4, 3.5)
            FinYield = @(0.1, 0.8, 1, 1, 1, 1, 0.8, 0.6, 0.5, 0.5)
            ServiceFactor = 1.20; PartnerCost = 0.97; CapexAdd = 0.007
            DebtRate = 0.055; WorkingIntensity = 1.03; InvestScale = 1.12
            Size5 = 31; Size10 = 47
        }
        C = @{
            Name = 'Core Displacement'; Probability = 0.15; Moat = $false
            Locations = @(7, 7, 6, 6, 6, 6, 6, 5, 4, 4)
            Spend = @(2.5, 2.5, 2, 2, 2, 2.5, 2.5, 2.5, 2, 2)
            Yield = @(0, 0, 0, 0, 0, 0.5, 0.5, 0.5, 0, 0)
            Attach = @(4, 4, 4, 4, 4, 4, 4, 3, 2, 2)
            Smb = @(2, 2, 2, 2, 3, 3, 3, 3, 3, 3)
            Enterprise = @(4, 4, 4, 4, 4, 4, 4, 4, 4, 4)
            Wholesale = @(0, -1, -1, -1, 0, 1, 1, 2, 2, 2)
            LegacyYield = @(-0.9, -0.9, -1, -1, -0.8, -0.8, -0.8, -0.7, -0.7, -0.7)
            CoreAdds = @(4.5, 4.5, 4, 4, 4, 4, 4, 4.5, 5, 5)
            CoreLosses = @(5.5, 7, 8.5, 8.5, 8, 7, 6, 5.5, 5, 5)
            CorePrice = @(-0.5, -1, -1.5, -1.5, -1, -0.5, 0, 0.5, 1, 1)
            Issuer = @(0, 0, -1, -1, 0, 1, 1, 1.5, 1.5, 1.5)
            Digital = @(-1, -2.5, -3.5, -3.5, -2, -1, 0, 1, 1, 1.5)
            FinYield = @(-0.5, -0.8, -1.3, -1.3, -1, -0.5, 0, 0, 0.2, 0.3)
            ServiceFactor = 0.65; PartnerCost = 1.02; CapexAdd = 0
            DebtRate = 0.061; WorkingIntensity = 1.02; InvestScale = 0.90; DebtCap = 3.65
            Size5 = 22; Size10 = 26
        }
        D = @{
            Name = 'Merchant Displacement'; Probability = 0.10; Moat = $false
            Locations = @(5, 2, -1, -1, 0, 1, 2, 2, 2, 2)
            Spend = @(2, 2, 1.5, 1.5, 1.5, 2, 2, 2, 2, 2)
            Yield = @(-1, -2, -3, -2, -1.5, -1, -0.5, 0, 0, 0)
            Attach = @(2, 1, 0, 0, 1, 1, 2, 2, 2, 2)
            Smb = @(1, -1, -2, -2, -1, 0, 1, 1.5, 2, 2)
            Enterprise = @(3, 1, 1, 1, 1, 2, 2, 2, 2.5, 2.5)
            Wholesale = @(1, 1, 1, 1, 1, 1, 2, 2, 2, 2)
            LegacyYield = @(-1, -2, -2, -1.5, -1.5, -1, -1, -0.7, -0.7, -0.7)
            CoreAdds = @(5, 5, 5.5, 5.5, 5.5, 5.5, 5.5, 5.5, 5.5, 5.5)
            CoreLosses = @(3.5, 3.5, 3.5, 3.5, 3.5, 3.5, 3.5, 3.5, 3.5, 3.5)
            CorePrice = @(1, 1, 1.3, 1.3, 1.3, 1.3, 1.3, 1.3, 1.3, 1.3)
            Issuer = @(2.5, 3, 3, 3, 3.5, 3.5, 3.5, 3.5, 3.5, 3.5)
            Digital = @(1.5, 2, 2.5, 2.5, 3, 3, 3, 3, 3, 3)
            FinYield = @(0, 0.2, 0.2, 0.2, 0.3, 0.3, 0.3, 0.3, 0.3, 0.3)
            ServiceFactor = 0.75; PartnerCost = 1.06; CapexAdd = -0.006
            DebtRate = 0.063; WorkingIntensity = 0.98; InvestScale = 0.78
            Size5 = 21; Size10 = 24
        }
        E = @{
            Name = 'Platform Fracture'; Probability = 0.02; Moat = $false
            Locations = @(4, 0, -3, -4, -2, 0, 1, 1, 2, 2)
            Spend = @(1, 1, 1, 1, 1.5, 1.5, 2, 2, 2, 2)
            Yield = @(-1, -2, -3, -3, -2, -1, -0.5, 0, 0, 0)
            Attach = @(1, 0, -1, -1, 0, 1, 1, 1, 2, 2)
            Smb = @(0, -1, -2, -3, -2, -1, 0, 1, 1, 2)
            Enterprise = @(2, 0, -1, -1, -1, 0, 1, 1, 2, 2.5)
            Wholesale = @(0, -1, -2, -2, -1, 0, 0, 1, 1, 2)
            LegacyYield = @(-1, -2, -2, -2, -1, -1, -1, -0.7, -0.7, -0.7)
            CoreAdds = @(4, 4, 3.5, 3.5, 3.5, 4, 4, 4.5, 5, 5)
            CoreLosses = @(6, 8, 10, 10, 8, 7, 6, 5.5, 5, 5)
            CorePrice = @(-1, -1.5, -2, -2, -1, -0.5, 0, 0.5, 1, 1)
            Issuer = @(0, -1, -2, -2, -1, 0.5, 1, 1, 1.5, 2)
            Digital = @(-1, -3, -4, -4, -2, -1, 0, 1, 1.5, 2)
            FinYield = @(-0.4, -0.8, -1.5, -1.5, -1.0, -0.5, 0, 0.2, 0.3, 0.5)
            ServiceFactor = 0.48; PartnerCost = 1.10; CapexAdd = -0.003
            DebtRate = 0.070; WorkingIntensity = 1.04; InvestScale = 0.72; DebtCap = 3.65
            ConsolidationSavings = 1.85
            Size5 = 18; Size10 = 19
        }
        F = @{ Name = 'Financial Restructuring'; Probability = 0.03; Year = 4
            DistressedEbitda = 4.0; SaleMultiple = 5.0; PriorityDrain = 1.2 }
    }
    # Ranges calibrated to disclosed business mix, reset costs, capex
    # swings and the range of sustainable growth and financing terms.
    Ranges = [ordered]@{
        StableGrowth = @(0.0225, 0.040)
        MoatReturn = @(0.100, 0.150)
        MerchantTakeRate = @(0.925, 1.065)
        MerchantUnitCost = @(0.94, 1.075)
        Savings = @(0.30, 0.90)
        CoreCapexRate = @(0.108, 0.145)
        CoreRetentionAdjustment = @(-1.5, 1.5)
        CloverLocationAdjustment = @(-1.3, 1.2)
        CloverAttachmentAdjustment = @(-1.4, 1.0)
        LegacyVolumeAdjustment = @(-1.0, 0.8)
        NoncoreActivityAdjustment = @(-1.2, 1.0)
        DAPhysicalRate = @(0.245, 0.31)
        DAAcquiredRate = @(0.155, 0.22)
        NetOtherReinvestment = @(0.008, 0.025)
        BaseTax = @(0.215, 0.265)
        RefinancingAdjustment = @(-0.006, 0.009)
        WorkingCapitalMultiplier = @(0.80, 1.20)
        CreditRelief = @(0, 0.18)
        CreditLossMultiplier = @(0.80, 1.35)
        ConsolidationSavings = @(1.10, 2.35)
        DistressedSaleMultiple = @(4.0, 6.5)
    }
}
