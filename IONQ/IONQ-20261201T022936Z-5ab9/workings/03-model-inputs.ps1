# Amounts in USD millions and millions of common shares. Decimal ratios are unrounded inputs.
# As of November 30, 2026. The ERP was visible during the run, labeled December 1.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$equityPremium = [decimal]'0.0462'
$shares = [decimal]'518.182613'
$operatingCash = [decimal]'150'
$fyGuidanceLow = [decimal]'505'
$fyGuidanceHigh = [decimal]'515'
$ytdRevenue = [decimal]'318.549'
$q3Revenue = [decimal]'173.831'
$q3AcquisitionAndIntegration = [decimal]'42.732'
$q3ReportedOpExpense = [decimal]'606.906'
$q3DA = [decimal]'127.642'
$q3Sbc = [decimal]'146.906'
$octoberOffering = [decimal]'1990'
$publicInvestmentRecovery = [decimal]'0.85'
$privateInvestmentRecovery = [decimal]'0.50'
$elisityConsideration = [decimal]'1150'
$elisityIntangibles = [decimal]'230'
$elisityUsefulLife = [decimal]'14'
$q4CashCapex = [decimal]'31'
$q4CashSoftware = [decimal]'4'
$q4WorkingCapitalUse = [decimal]'40'
$q4OneTimeCash = [decimal]'20'
$q4TaxCreditCollected = [decimal]'0'
$q4YearFraction = [decimal]1 / [decimal]4
$elapsedQuarterFraction = [decimal]2 / [decimal]3
$elapsedTaxDeductibleLossShare = [decimal]'0.50'
$ytdNormalizedOperatingLoss = [decimal]'960.274'
$elapsedInvestmentYield = [decimal]'0.0425'
$offeringMonthsInvested = [decimal]'1.5'
$q4PrincipalDue = [decimal]'1.998'
$q4FinanceLeaseCashDue = [decimal]'1.131'
$noncurrentInvestmentTaxCredit = [decimal]'19.778'
$tax = @{
    Federal = [decimal]'0.21'; Other = [decimal]'0.07'; USProfitShare = [decimal]'0.80'
    FederalLossOpening = [decimal]'500'; CreditOpening = [decimal]'20'
    LossConversion = [decimal]'0.50'; LossUseFraction = [decimal]'0.80'; AnnualLossUseCap = [decimal]'200'
    CreditUseFraction = [decimal]'0.25'; AnnualCreditUseCap = [decimal]'5'
    NearTermCashTaxFloor = [decimal]'1'; CreditLastYear = 2045
}
$minorityProfitShare = [decimal]'0.01'
$cashInterestRates = [decimal[]]@(0.0344, 0.111, 0.094)
$warrants = @(
    @{ Series='A'; Count=[decimal]'36.042530'; Strike=[decimal]'99.88'; Expiry=[datetime]'2032-07-09' },
    @{ Series='B'; Count=[decimal]'43.010800'; Strike=[decimal]'155'; Expiry=[datetime]'2032-10-14' },
    @{ Series='C'; Count=[decimal]'100'; Strike=[decimal]'69.46'; Expiry=[datetime]'2033-10-16' }
)

# September 30, 2026 balance sheet and Notes 5, 9, 13, 18, 20 and 21.
$filed = @{
    Assets=[decimal]'7852.952'; Liabilities=[decimal]'2828.513'; TotalEquity=[decimal]'5024.439'; Minority=[decimal]'34.066'
    Cash=[decimal]'209.454'; ShortInvest=[decimal]'788.458'; LongInvest=[decimal]'664.482'; RestrictedCash=[decimal]'7.554'
    PublicStrategic=[decimal]'71.598'; PrivateStrategic=[decimal]'178.135'; AccruedInterest=[decimal]'14.126'
    Receivables=[decimal]'165.076'; ContractAssets=[decimal]'57.230'; CurrentOtherAssets=[decimal]'317.919'; CurrentResearch=[decimal]'14.175'
    PPE=[decimal]'859.423'; FinanceLeaseAsset=[decimal]'28.185'; Intangibles=[decimal]'1145.061'; Goodwill=[decimal]'3222.103'
    LongOtherAssets=[decimal]'423.746'; LongResearch=[decimal]'117.354'; Materials=[decimal]'100.076'; Inventory=[decimal]'35.281'
    Payables=[decimal]'69.581'; CurrentAccruals=[decimal]'175.268'; CurrentContracts=[decimal]'109.291'; LongContracts=[decimal]'132.519'
    CurrentFinanceLease=[decimal]'2.305'; LongFinanceLease=[decimal]'26.087'; LongOtherLiabilities=[decimal]'152.020'
    CurrentEarnouts=[decimal]'3.142'; LongEarnouts=[decimal]'0.842'; WarrantCarrying=[decimal]'2124.224'
    OperatingLease=[decimal]'60.252'; CurrentOperatingLease=[decimal]'14.034'; Pension=[decimal]'7.269'; DeferredTax=[decimal]'67.522'
    Principal=[decimal]'67.114'; BookDebt=[decimal]'65.610'; ViePrincipal=[decimal]'30.533'; ToolsPrincipal=[decimal]'36.581'
}

# Q4 total is back-solved from the sourced midpoint less 9M sales. Customer acceptance is lumpy.
# Stream order is Platform hardware, Platform legacy services, Elisity, advanced foundry, CMOS.
$q4FirstFourRevenue = [decimal[]]@(49, 37, 10, 32)
$q4GrossRates = [decimal[]]@(0.43, 0.51, 0.67, 0.26, 0.225)
# R&D, selling, G&A, SBC. Gross costs and these cash-expense categories exclude SBC.
$q4Cost = [decimal[]]@(102, 29, 64, 150)
$q4PhysicalDA = [decimal]'88'
$q4ExistingAmort = [decimal]'47'
$q4ResearchRunoff = [decimal]'3.5'

# After period one, growth applies to the November-ending revenue base in each stream.
# Margin anchors and capital ratios apply at periods 1, 4, 7, 10 with straight-line interpolation.
# Periods 8-10 are the transition from the period-7 ratios to steady operation.
# Expense anchors in periods 1, 4 and 7 are cash R&D, selling, G&A, SBC dollars.
# The period-1 expense anchor is calendar 2027, combined with the December 2026 stub.
# At period 10, the four expense anchors are percentages of sales.
# Capex is physical and Software is separate cash software investment. WC is net operating WC/sales.
# Period-10 capex is calculated to match the economic reinvestment rule at steady growth.
$operatingCases = [ordered]@{
    A = @{
        Name='Protected Quantum Scale'; Probability=[decimal]'0.15'; G=[decimal]'0.030'; R=[decimal]'0.16'
        FY27=[decimal[]]@(290,190,68,170,290)
        Hardware=[decimal[]]@(0.45,0.52,0.55,0.44,0.32,0.23,0.15,0.08,0.041)
        Services=[decimal[]]@(0.40,0.47,0.58,0.52,0.37,0.29,0.19,0.10,0.041)
        Security=[decimal[]]@(0.40,0.35,0.30,0.25,0.20,0.15,0.10,0.055,0.035)
        Advanced=[decimal[]]@(0.23,0.29,0.27,0.25,0.22,0.17,0.11,0.07,0.037)
        CMOS=[decimal[]]@(0.03,-0.08,0.02,0.05,0.05,0.045,0.045,0.04,0.037)
        Gross=@((0.47,0.55,0.69,0.29,0.24),(0.57,0.65,0.72,0.33,0.26),(0.64,0.73,0.75,0.35,0.27),(0.65,0.74,0.75,0.35,0.27))
        Spend=@((410,121,239,548),(510,175,234,422),(706,335,312,389),(0.158,0.079,0.055,0.060))
        Capex=[decimal[]]@(0.105,0.135,0.108); Dep=[decimal[]]@(0.205,0.120,0.068,0.065)
        Amort=[decimal[]]@(172,151,80,34); WC=[decimal[]]@(0.12,0.15,0.14,0.12); Software=[decimal[]]@(0.015,0.013,0.011,0.010)
    }
    B = @{
        Name='Competitive Quantum Supply'; Probability=[decimal]'0.20'; G=[decimal]'0.025'; R=$null
        FY27=[decimal[]]@(270,175,63,160,280)
        Hardware=[decimal[]]@(0.34,0.35,0.38,0.30,0.21,0.16,0.10,0.06,0.030)
        Services=[decimal[]]@(0.33,0.37,0.45,0.40,0.28,0.18,0.11,0.06,0.030)
        Security=[decimal[]]@(0.34,0.28,0.24,0.22,0.17,0.13,0.09,0.055,0.030)
        Advanced=[decimal[]]@(0.18,0.22,0.23,0.22,0.16,0.12,0.08,0.05,0.030)
        CMOS=[decimal[]]@(0.02,-0.10,0.00,0.03,0.04,0.04,0.035,0.03,0.030)
        Gross=@((0.46,0.54,0.68,0.28,0.23),(0.51,0.61,0.71,0.31,0.25),(0.55,0.66,0.73,0.34,0.26),(0.53,0.65,0.73,0.33,0.26))
        Spend=@((394,112,229,518),(397,143,192,278),(440,249,224,248),(0.129,0.085,0.061,0.056))
        Capex=[decimal[]]@(0.098,0.105,0.095); Dep=[decimal[]]@(0.210,0.133,0.081,0.071)
        Amort=[decimal[]]@(172,151,80,34); WC=[decimal[]]@(0.13,0.16,0.16,0.14); Software=[decimal[]]@(0.014,0.012,0.010,0.009)
    }
    C = @{
        Name='Merchant Foundry Pivot'; Probability=[decimal]'0.25'; G=[decimal]'0.025'; R=[decimal]'0.1025'
        FY27=[decimal[]]@(210,147,60,196,300)
        Hardware=[decimal[]]@(0.10,0.10,0.06,0.06,0.05,0.045,0.037,0.030,0.025)
        Services=[decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.03,0.025)
        Security=[decimal[]]@(0.28,0.25,0.21,0.18,0.14,0.11,0.08,0.05,0.027)
        Advanced=[decimal[]]@(0.33,0.36,0.30,0.25,0.21,0.16,0.10,0.06,0.032)
        CMOS=[decimal[]]@(0.03,-0.06,0.09,0.13,0.11,0.08,0.06,0.04,0.030)
        Gross=@((0.45,0.53,0.68,0.30,0.24),(0.48,0.56,0.70,0.36,0.27),(0.50,0.58,0.72,0.40,0.29),(0.50,0.58,0.72,0.39,0.29))
        Spend=@((355,103,218,480),(151,78,105,121),(155,111,133,114),(0.072,0.050,0.061,0.052))
        Capex=[decimal[]]@(0.087,0.101,0.096); Dep=[decimal[]]@(0.216,0.146,0.084,0.074)
        Amort=[decimal[]]@(172,144,71,29); WC=[decimal[]]@(0.10,0.11,0.095,0.095); Software=[decimal[]]@(0.012,0.009,0.007,0.007)
    }
    D = @{
        Name='Security-Led Pivot'; Probability=[decimal]'0.15'; G=[decimal]'0.0275'; R=$null
        FY27=[decimal[]]@(206,150,110,155,285)
        Hardware=[decimal[]]@(0.10,0.08,0.065,0.055,0.05,0.04,0.034,0.028,0.025)
        Services=[decimal[]]@(0.12,0.11,0.09,0.08,0.06,0.05,0.04,0.035,0.025)
        Security=[decimal[]]@(0.66,0.53,0.44,0.35,0.28,0.22,0.15,0.08,0.036)
        Advanced=[decimal[]]@(0.12,0.13,0.12,0.10,0.09,0.07,0.055,0.04,0.030)
        CMOS=[decimal[]]@(0.02,-0.10,-0.01,0.025,0.035,0.035,0.03,0.03,0.025)
        Gross=@((0.44,0.53,0.69,0.28,0.235),(0.48,0.58,0.75,0.32,0.25),(0.49,0.59,0.79,0.34,0.265),(0.49,0.59,0.77,0.33,0.26))
        Spend=@((350,124,222,483),(149,154,120,148),(203,278,157,183),(0.093,0.143,0.073,0.064))
        Capex=[decimal[]]@(0.081,0.069,0.064); Dep=[decimal[]]@(0.213,0.142,0.069,0.048)
        Amort=[decimal[]]@(172,150,80,37); WC=[decimal[]]@(0.10,0.085,0.055,0.045); Software=[decimal[]]@(0.016,0.024,0.020,0.018)
    }
    E = @{
        Name='Managed Retrenchment'; Probability=[decimal]'0.20'; G=[decimal]'0.015'; R=$null
        FY27=[decimal[]]@(165,140,55,145,266)
        Hardware=[decimal[]]@(-0.12,-0.18,-0.09,-0.04,0.00,0.013,0.020,0.020,0.018)
        Services=[decimal[]]@(-0.05,-0.04,0.01,0.035,0.035,0.03,0.025,0.025,0.018)
        Security=[decimal[]]@(0.12,0.11,0.08,0.06,0.05,0.04,0.03,0.025,0.020)
        Advanced=[decimal[]]@(0.025,-0.04,0.015,0.03,0.03,0.025,0.02,0.02,0.018)
        CMOS=[decimal[]]@(-0.01,-0.25,-0.07,-0.02,0.012,0.023,0.022,0.02,0.018)
        Gross=@((0.42,0.50,0.67,0.265,0.205),(0.44,0.53,0.69,0.29,0.25),(0.46,0.55,0.70,0.31,0.26),(0.46,0.55,0.70,0.31,0.26))
        Spend=@((319,92,199,438),(83,49,63,72),(57,42,51,46),(0.083,0.065,0.077,0.048))
        Capex=[decimal[]]@(0.071,0.047,0.052); Dep=[decimal[]]@(0.224,0.159,0.075,0.046)
        Amort=[decimal[]]@(172,142,64,29); WC=[decimal[]]@(0.085,0.060,0.060,0.065); Software=[decimal[]]@(0.012,0.009,0.009,0.009)
    }
}
$distress = @{
    Name='Financial Distress'; Probability=[decimal]'0.05'; Year=5; Cash=[decimal]'25'
    ReceivableRate=[decimal]'0.45'; InventoryRate=[decimal]'0.15'; PPESaleRate=[decimal]'0.30'
    LeaseAssetNetProceeds=[decimal]'8'; IntangibleRate=[decimal]'0.08'; StrategicRate=[decimal]'0.20'
    CustomerClaimRate=[decimal]'0.60'; LeaseRejectionRate=[decimal]'0.60'; WindDown=[decimal]'85'; OtherClaims=[decimal]'25'
}

# Historical company adjusted IC from financing side, using filing carrying amounts.
$historical = @{
    Sep25Equity=[decimal]'2287.799'; Sep25Warrants=[decimal]'1768.232'; Sep25CashInvest=[decimal]'1484.968'; Sep25Private=[decimal]'28'
    Sep25InterestReceivable=[decimal]'9.495'; Sep25SellerLiabilities=[decimal]'5.600'
    Dec24Equity=[decimal]'383.862'; Dec24Warrants=[decimal]'70.688'; Dec24CashInvest=[decimal]'363.834'
    Dec24InterestReceivable=[decimal]'2.221'; Dec24SellerLiabilities=[decimal]'6.600'
    Dec25Equity=[decimal]'3813.692'; Dec25Warrants=[decimal]'2471.577'; Dec25CashInvest=[decimal]'3336.799'; Dec25Private=[decimal]'91'
    Dec25InterestReceivable=[decimal]'18.494'; Dec25SellerLiabilities=[decimal]'7.284'; FY25EBIT=[decimal]'-633.715'; TTMEBIT=[decimal]'-1270.456'
}

# Same-currency historical ROIC benchmarks. KLA FY26 10-K and GlobalFoundries FY23 20-F.
$benchmarks = @{
    KlaSales=[decimal]'13579.476'; KlaDirect=[decimal]'5255.060'; KlaRD=[decimal]'1532.118'; KlaSGA=[decimal]'1131.518'
    KlaEquity=[decimal[]]@(4692.453,6349.820); KlaDebt=[decimal[]]@(5884.257,5887.415); KlaCashInvest=[decimal[]]@(4494.623,4902.408)
    GF23EBIT=[decimal]'1129'; GF23PBT=[decimal]'1084'; GF23Tax=[decimal]'66'
    GFEquity=[decimal[]]@(9960,11151); GFDebtWithLeases=[decimal[]]@(2856,2754); GFCashInvest=[decimal[]]@(3346,3888)
    GF25Sales=[decimal]'6791'; GF25Capex=[decimal]'722'; IonQTTMCapex=[decimal]'43.713'; IonQTTMSales=[decimal]'380.439'
}
