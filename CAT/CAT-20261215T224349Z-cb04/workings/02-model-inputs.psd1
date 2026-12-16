@{
    # Monetary inputs in USD billions. Whole equity in billions of CAT common shares.
    Treasury = 0.0484
    EquityPremium = 0.0462
    Shares = 0.458994174
    Growth = 0.030
    MoatReturn = 0.135
    CoreMarginDelta = 0.000
    PowerMarginDelta = 0.000
    CoreDemand = 1.000
    PowerDemand = 0.960
    CapexDelta = 0.000
    InventoryDaysDelta = 0
    CashTax = 0.235
    IndustrialInterest = 0.0515
    FinanceCreditDelta = 0.000
    OtherRate = 0.0015
    CashFloor = 3.000
    AdditionalCashUse = 0.000
    Restructuring = @{
        RecoveryPeriod = 3
        Cash = 7.929; CashRecovery = 0.75
        TradeReceivables = 16.788; TradeRecovery = 0.78
        FinancedReceivables = 25.453; FinanceRecovery = 0.76
        Inventory = 22.214; InventoryRecovery = 0.48
        Property = 16.011; PropertyRecovery = 0.60
        OtherAssets = 18.448; OtherRecovery = 0.18
        Debt = 45.201; OtherLiabilities = 40.160; Admin = 2.000
    }
    Balance = @{
        Date = '2026-09-30'
        Cash = 7.102
        LiquidSecurities = 1.572
        TrappedReserve = 0.350
        ClaimsBook = 1.195
        ClaimsPV = 0.850
        Debt = 10.650
        Equity = 21.482
        FabickCash = 1.240
        FabickHoldback = 0.165
        OctoberDividend = 0.747
        SepToDec = 76
        QuarterDays = 92
        YearStubDays = 16
        IndustrialAR = 6.418
        Inventory = 22.214
        Prepaids = 1.294
        Payables = 10.489
        Accruals = 10.235
        Deposits = 5.326
        IndustrialPPE = 11.728
        FinancePPE = 4.237
        EarningLoans = 36.017
        PortfolioDebt = 34.551
        FinanceBookEquity = 5.431
        DiscreteTaxRealizations = @(0.10,0.10,0.08,0.05,0.04,0.03,0.02,0,0,0)
    }
    # 2026 Q4: application revenues less 9M actual, check against enterprise guidance.
    Stub = @{
        Construction = 6.875; Resource = 4.693; PowerGen = 3.864; Oil = 2.497; OtherPower = 1.693
        Finance = 1.048; CorporateRevenue = -0.050
        ConstructionCost = 5.065; ResourceCost = 3.875; PowerCost = 5.960
        ConstructionOverhead = 0.490; ResourceOverhead = 0.415; PowerOverhead = 0.660
        FinanceEBIT = 0.210; Central = 0.315; SBC = 0.083
        Tax = 0.230
        IndustrialDA = 0.490; IndustrialCapex = 1.291
        FinanceDA = 0.215; FinanceCapex = 0.405
        WorkingCapital = -0.550
        OperatingPortfolioInvestment = 0.050
        Other = 0.050
    }
    # Driver bases calibrated to 2026 revenue. Unit bases use constant-mix sales equivalents.
    Drivers = @{
        ConstructionNew = 21.000; ConstructionService = 7.250
        MiningNew = 9.600; ResourceService = 4.550; Rail = 3.350
        Backup = 6.000; Prime = 3.200; PowerService = 4.000
        Oil = 8.200; OtherPower = 6.450
        LeaseRevenueRate = 0.260; LoanYield = 0.0670; InsuranceRate = 0.0045
        FundingRates = @(0.0435,0.045,0.047,0.048,0.047,0.046,0.045,0.044,0.044,0.044)
        FinanceOverhead = 0.0170; FinanceDepRate = 0.183
        # Production and service expense per dollar of 2026 selling price, before period adjustments.
        ConstructionEquipmentCost = 0.748; ConstructionServiceCost = 0.595
        MiningEquipmentCost = 0.805; ResourceServiceCost = 0.617; RailCost = 0.855
        BackupCost = 0.754; PrimeCost = 0.755; PowerServiceCost = 0.590
        OilCost = 0.761; OtherPowerCost = 0.775
        ConstructionOH = 2.210; ResourceOH = 1.470; PowerOH = 2.260
        # Ratio of overhead modeled as indexed fixed manufacturing-support and engineering cost.
        FixedOverheadShare = 0.60
        EmployeeCostIndex = @(1.04,1.08,1.105,1.14,1.18,1.219,1.26,1.302,1.345,1.389)
        HardwareCostIndex = @(1.026,1.055,1.069,1.087,1.118,1.149,1.181,1.213,1.244,1.274)
        HardwarePrice = @(1.030,1.044,1.030,1.053,1.086,1.119,1.149,1.179,1.209,1.240)
        ServicePrice = @(1.031,1.060,1.080,1.110,1.141,1.173,1.205,1.238,1.272,1.307)
        # Uptick in cash period manufacturing expenses near the trough by segment.
        Utilization = @(0.003,0.019,0.052,0.034,0.014,0.004,0.004,0.006,0.008,0.010)
        Tariffs = @(0.020,0.018,0.017,0.015,0.014,0.013,0.012,0.012,0.012,0.012)
        CorporateExpense = @(1.18,1.22,1.36,1.32,1.31,1.35,1.39,1.44,1.49,1.54)
        StockCompRate = 0.00345
        InventoryDays = @(145,151,160,139,130,126,125,127,129,131)
        CollectionDays = @(32,33,36,34,32,32,32,32,32,32)
        SupplierDays = 77
        AccrualRate = 0.136
        PrepaidRate = 0.017
        # Industrial depreciation follows installed net property and converges to a sales basis.
        DepreciationRate = @(0.022,0.024,0.028,0.028,0.027,0.027,0.027,0.028,0.028,0.028)
        # Corporate eliminations remaining after matching external finance revenue.
        ResidualRevenue = -0.0027
    }
    # Annual positions 2027-36. Unit and fleet indices, except for dealer inventory in USD bn.
    Outcomes = @{
        A = @{
            Name = 'Grid Bridge'; Probability = 0.40; Size5 = 98; Size10 = 124
            Construction = @(1.22,1.035,0.755,0.970,1.175,1.260,1.285,1.340,1.382,1.408)
            ConstructionService = @(1.040,1.068,1.045,1.080,1.120,1.158,1.191,1.212,1.238,1.265)
            Dealer = @(0.35,-0.65,-0.90,-0.22,0.20,0.25,0.05,0,0,0)
            Mining = @(1.240,1.070,0.705,0.930,1.124,1.220,1.245,1.281,1.344,1.365)
            MiningService = @(1.060,1.050,0.970,1.040,1.110,1.150,1.192,1.221,1.247,1.267)
            Rail = @(1.04,1.04,0.96,1.02,1.06,1.09,1.11,1.13,1.15,1.17)
            Backup = @(1.23,1.36,1.35,1.43,1.50,1.54,1.61,1.66,1.71,1.75)
            Prime = @(1.45,1.75,1.69,1.73,2.00,2.14,2.23,2.36,2.43,2.48)
            PowerService = @(1.12,1.20,1.28,1.33,1.41,1.52,1.58,1.65,1.72,1.78)
            Oil = @(1.04,0.96,0.84,0.91,0.99,1.01,1.02,1.04,1.05,1.06)
            OtherPower = @(1.03,0.98,0.86,0.95,1.02,1.03,1.04,1.05,1.06,1.07)
            Loans = @(38,38,35,37,40,43,45,47,49,51)
            Credit = @(0.006,0.0075,0.013,0.010,0.0075,0.006,0.006,0.006,0.006,0.006)
            Capex = @(0.050,0.050,0.043,0.041,0.038,0.036,0.035,0.034,0.034,0.034)
            PowerRamp = @(0.005,0.008,0.020,0.013,0.005,0.003,0.003,0.004,0.004,0.004)
            Advances = @(0.16,0.16,0.13,0.13,0.12,0.115,0.11,0.11,0.11,0.11)
            ChannelErosion = @(0,0,0,0,0,0,0,0,0,0)
        }
        B = @{
            Name = 'Dedicated Power'; Probability = 0.30; Size5 = 117; Size10 = 163
            Construction = @(1.27,1.07,0.785,1.055,1.304,1.394,1.455,1.495,1.550,1.575)
            ConstructionService = @(1.06,1.10,1.08,1.13,1.19,1.25,1.28,1.31,1.34,1.37)
            Dealer = @(0.45,-0.55,-0.94,-0.12,0.20,0.32,0.13,0,0,0)
            Mining = @(1.28,1.12,0.746,1.06,1.284,1.41,1.505,1.571,1.656,1.68)
            MiningService = @(1.07,1.08,1.00,1.08,1.16,1.22,1.28,1.32,1.37,1.41)
            Rail = @(1.05,1.05,0.98,1.05,1.09,1.13,1.17,1.20,1.23,1.26)
            Backup = @(1.28,1.43,1.47,1.58,1.69,1.77,1.85,1.93,1.99,2.01)
            Prime = @(1.65,2.35,2.67,3.16,3.96,4.52,4.95,5.42,5.78,5.85)
            PowerService = @(1.16,1.35,1.57,1.82,2.13,2.45,2.74,3.05,3.29,3.43)
            Oil = @(1.09,1.06,0.91,1.02,1.11,1.17,1.21,1.25,1.29,1.32)
            OtherPower = @(1.06,1.02,0.93,1.07,1.13,1.20,1.25,1.30,1.35,1.39)
            Loans = @(39,40,36,41,46,50,54,57,61,64)
            Credit = @(0.006,0.007,0.011,0.009,0.0065,0.006,0.006,0.006,0.006,0.006)
            Capex = @(0.052,0.055,0.052,0.050,0.047,0.043,0.041,0.039,0.037,0.036)
            PowerRamp = @(0.014,0.019,0.024,0.020,0.012,0.008,0.007,0.006,0.006,0.006)
            Advances = @(0.18,0.19,0.19,0.18,0.17,0.16,0.15,0.145,0.14,0.14)
            ChannelErosion = @(0,0,0,0,0,0,0,0,0,0)
        }
        C = @{
            Name = 'Funding Retrenchment'; Probability = 0.20; Size5 = 83; Size10 = 110
            Construction = @(1.19,0.97,0.690,0.880,1.073,1.142,1.185,1.216,1.238,1.263)
            ConstructionService = @(1.04,1.05,0.99,1.01,1.057,1.102,1.14,1.165,1.198,1.226)
            Dealer = @(0.20,-0.83,-1.05,-0.31,0.15,0.15,0,0,0,0)
            Mining = @(1.19,0.99,0.642,0.855,1.032,1.132,1.177,1.243,1.278,1.316)
            MiningService = @(1.035,1.01,0.93,0.98,1.06,1.11,1.16,1.20,1.23,1.26)
            Rail = @(1.03,1.01,0.94,0.99,1.04,1.07,1.09,1.11,1.13,1.15)
            Backup = @(1.17,1.05,0.77,0.80,0.87,0.98,1.08,1.16,1.22,1.24)
            Prime = @(1.30,0.86,0.42,0.42,0.57,0.71,0.84,0.96,1.06,1.10)
            PowerService = @(1.08,1.11,1.05,1.08,1.097,1.17,1.23,1.28,1.33,1.38)
            Oil = @(1.02,0.91,0.76,0.82,0.93,0.96,0.99,1.01,1.035,1.05)
            OtherPower = @(1.02,0.95,0.82,0.90,0.99,1.01,1.04,1.05,1.06,1.07)
            Loans = @(38,36,32,33,36,39,42,44,46,48)
            Credit = @(0.0065,0.012,0.018,0.014,0.009,0.007,0.0065,0.0065,0.0065,0.0065)
            Capex = @(0.049,0.044,0.034,0.029,0.030,0.032,0.033,0.033,0.033,0.033)
            PowerRamp = @(0.009,0.025,0.061,0.045,0.026,0.017,0.012,0.009,0.008,0.007)
            Advances = @(0.15,0.12,0.085,0.080,0.085,0.090,0.095,0.10,0.10,0.10)
            ChannelErosion = @(0,0,0,0,0,0,0,0,0,0)
        }
        D = @{
            Name = 'Aftermarket Opening'; Probability = 0.09; Size5 = 88; Size10 = 101
            Construction = @(1.19,1.00,0.704,0.89,1.073,1.10,1.105,1.12,1.135,1.156)
            ConstructionService = @(1.02,1.01,0.94,0.96,0.98,0.98,0.97,0.97,0.97,0.975)
            Dealer = @(0.28,-0.70,-0.99,-0.30,0.06,0.04,0,0,0,0)
            Mining = @(1.19,1.01,0.671,0.87,0.997,1.04,1.07,1.08,1.095,1.110)
            MiningService = @(1.03,1.01,0.91,0.94,0.98,0.994,1.00,0.995,1.00,1.01)
            Rail = @(1.03,1.01,0.94,1.00,1.04,1.06,1.08,1.10,1.12,1.135)
            Backup = @(1.21,1.32,1.29,1.32,1.40,1.43,1.46,1.49,1.52,1.54)
            Prime = @(1.43,1.67,1.60,1.63,1.71,1.75,1.78,1.81,1.84,1.86)
            PowerService = @(1.10,1.17,1.20,1.24,1.29,1.32,1.34,1.36,1.38,1.40)
            Oil = @(1.04,0.96,0.84,0.91,0.99,1.01,1.02,1.04,1.05,1.06)
            OtherPower = @(1.03,0.98,0.86,0.95,1.02,1.03,1.04,1.05,1.06,1.07)
            Loans = @(38,37,33,35,38,39,40,41,42,43)
            Credit = @(0.0065,0.0085,0.014,0.011,0.008,0.007,0.007,0.007,0.007,0.007)
            Capex = @(0.049,0.047,0.040,0.038,0.037,0.035,0.033,0.032,0.032,0.032)
            PowerRamp = @(0.006,0.009,0.021,0.015,0.008,0.006,0.006,0.007,0.007,0.007)
            Advances = @(0.16,0.155,0.13,0.125,0.115,0.110,0.105,0.105,0.105,0.105)
            ChannelErosion = @(0.000,0.005,0.009,0.014,0.020,0.030,0.040,0.045,0.050,0.052)
        }
        E = @{ Name = 'Credit Restructuring'; Probability = 0.01 }
    }
    # Bounds for one-at-a-time evidence tests. Deltas are absolute percentage points.
    Ranges = @{
        Growth = @(0.020,0.038)
        MoatReturn = @(0.105,0.170)
        CoreMarginDelta = @(-0.040,0.027)
        PowerMarginDelta = @(-0.049,0.037)
        CoreDemand = @(0.90,1.14)
        PowerDemand = @(0.69,1.26)
        CapexDelta = @(-0.008,0.011)
        InventoryDaysDelta = @(-18,27)
        CashTax = @(0.215,0.263)
        IndustrialInterest = @(0.043,0.065)
        FinanceCreditDelta = @(-0.003,0.011)
        OtherRate = @(0.0005,0.005)
        CashFloor = @(2.50,4.50)
        AdditionalCashUse = @(0.00,1.50)
    }
}
