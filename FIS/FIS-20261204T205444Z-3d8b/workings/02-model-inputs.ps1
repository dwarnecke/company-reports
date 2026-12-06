# All dollar inputs are USD millions unless shown otherwise.
$treasury = [decimal]0.0508  # Treasury nominal par yield, 2026-12-03, latest verified observation.
$erp = [decimal]0.0462
$shares = [decimal]516.470244
$terminalGrowth = [decimal]0.035
$valuationDate = [datetime]'2026-12-04'
$preFade = 5

# FIS September 2026 form 10-Q balance sheet and September earnings materials.
$opening = @{
    Cash=740; Trade=2357; OtherReceivable=247; Prepaid=1294; SettlementAsset=587
    TradeLiabilities=2361; DeferredRevenue=939; SettlementLiability=638
    PPE=1103; Software=5119; Intangibles=4127; ContractAsset=1306; Goodwill=25002
    OtherLongAssets=1840; DeferredTax=832; OtherLongLiabilities=1965; EquityInvestment=13
    Debt=20769; ReportedEquity=16231; Minority=3
    OperatingCash=740; StrategicEquityInvestments=196; SaleDebtSweep=90; FinancingSwaps=246; PensionDeficit=164
    DeferredSoftwareFinance=98; AcquisitionEarnout=110
}

# FY26 guide midpoint. Banking division and aggregate payments YTD are from earnings-deck slide 24.
# Driver pairs are changes in accounts or transactions and in net realized annual fee, or in recurring client count and ACV.
$lines = [ordered]@{
    Core     = @{ FY26=4180; YTD26=3127; Recurring=0.81; Direct=0.38; Commercial=0.13; Fixed=570; NonRecurring=@(-0.05,0.08,0.045,0.040,0.035,0.035,0.035,0.035,0.035,0.035) }
    Legacy   = @{ FY26=3055; YTD26=2358; Recurring=0.90; Direct=0.34; Commercial=0.10; Fixed=360; NonRecurring=@(-0.07,0.05,0.045,0.040,0.035,0.035,0.035,0.035,0.035,0.035) }
    Issuer   = @{ FY26=2570; YTD26=1920; Recurring=0.92; Direct=0.30; Commercial=0.10; Fixed=320; NonRecurring=@(-0.06,0.05,0.045,0.04,0.035,0.035,0.035,0.035,0.035,0.035) }
    Capital  = @{ FY26=3340; YTD26=2456; Recurring=0.73; Direct=0.26; Commercial=0.10; Fixed=350; NonRecurring=@(-0.08,0.08,0.065,0.05,0.04,0.04,0.035,0.035,0.035,0.035) }
    Other    = @{ FY26=330; YTD26=265; Direct=0.25; Commercial=0.00; Fixed=695; Runoff=@(250,200,155,120,100,80,70,60,55,50) }
}
$commonDrivers = @{
    CoreUnits      = @(0.022,0.025,0.026,0.025,0.025,0.024,0.024,0.023,0.022,0.022)
    CoreYield      = @(0.009,0.019,0.018,0.016,0.016,0.015,0.014,0.014,0.014,0.013)
    LegacyUnits    = @(0.036,0.052,0.049,0.048,0.046,0.045,0.044,0.043,0.042,0.040)
    LegacyYield    = @(-0.016,-0.008,-0.008,-0.008,-0.007,-0.007,-0.007,-0.007,-0.007,-0.006)
    IssuerUnits    = @(0.058,0.063,0.064,0.063,0.059,0.057,0.055,0.052,0.049,0.047)
    IssuerYield    = @(-0.020,-0.011,-0.010,-0.011,-0.012,-0.012,-0.012,-0.012,-0.012,-0.012)
    CapitalUnits   = @(0.022,0.031,0.032,0.032,0.030,0.028,0.026,0.025,0.025,0.024)
    CapitalYield   = @(0.008,0.018,0.018,0.018,0.017,0.016,0.016,0.016,0.016,0.015)
}
$outcomes = [ordered]@{
    A = @{ Name='Incumbent Renewal'; Probability=0.55; Target5=16600; Target10=19800; Drivers=@{}; ServiceSavings=0.024; Stress=@(0.006,0.004,0.002,0.001,0,0,0,0,0,0); CapexStart=0.088; CapexEnd=0.084; DebtEnd=0.048; Return=0.138; CoreFixedGrowth=0.024; IssuerFixedGrowth=0.021 }
    B = @{ Name='Integrated Distribution'; Probability=0.20; Target5=18100; Target10=23000; Drivers=@{
        CoreUnits=@(0.022,0.049,0.057,0.057,0.052,0.048,0.044,0.041,0.037,0.035)
        CoreYield=@(0.009,0.024,0.026,0.023,0.022,0.021,0.019,0.016,0.014,0.013)
        LegacyUnits=@(0.036,0.065,0.070,0.069,0.065,0.062,0.059,0.054,0.051,0.048)
        LegacyYield=@(-0.016,-0.002,0.001,0.002,0.001,0,0,0,-0.001,-0.002)
        IssuerUnits=@(0.058,0.085,0.096,0.095,0.090,0.081,0.074,0.068,0.061,0.056)
        IssuerYield=@(-0.020,-0.004,0.001,0,-0.001,-0.002,-0.004,-0.005,-0.006,-0.006)
    }; ServiceSavings=0.037; Stress=@(0.010,0.010,0.008,0.005,0.002,0,0,0,0,0); CapexStart=0.100; CapexEnd=0.086; DebtEnd=0.047; Return=0.145; CoreFixedGrowth=0.037; IssuerFixedGrowth=0.034 }
    C = @{ Name='Modular Displacement'; Probability=0.15; Target5=14300; Target10=15900; Drivers=@{
        CoreUnits=@(0.010,-0.042,-0.067,-0.064,-0.046,-0.022,-0.009,0.001,0.008,0.014)
        CoreYield=@(0,-0.016,-0.021,-0.016,-0.011,-0.007,-0.004,0,0.004,0.009)
        LegacyUnits=@(0.028,0.019,0.008,0.003,0.010,0.018,0.024,0.029,0.031,0.033)
        LegacyYield=@(-0.020,-0.021,-0.023,-0.022,-0.018,-0.016,-0.013,-0.012,-0.011,-0.009)
    }; ServiceSavings=0.017; Stress=@(0.009,0.019,0.028,0.031,0.027,0.022,0.019,0.017,0.015,0.014); CapexStart=0.097; CapexEnd=0.082; DebtEnd=0.053; Return=0.112; CoreFixedGrowth=0.007; IssuerFixedGrowth=0.021 }
    D = @{ Name='Issuer Departures'; Probability=0.08; Target5=15200; Target10=17900; Drivers=@{
        IssuerUnits=@(0.046,-0.072,-0.122,-0.108,-0.035,0.015,0.029,0.032,0.038,0.040)
        IssuerYield=@(-0.028,-0.043,-0.034,-0.030,-0.020,-0.015,-0.016,-0.014,-0.013,-0.011)
    }; ServiceSavings=0.018; Stress=@(0.009,0.015,0.022,0.026,0.024,0.020,0.016,0.013,0.012,0.011); CapexStart=0.090; CapexEnd=0.082; DebtEnd=0.057; Return=0.112; CoreFixedGrowth=0.024; IssuerFixedGrowth=0.003 }
    E = @{ Name='Debt Restructuring'; Probability=0.02 }
}

# D&A separates organic software/equipment, contract amortization and acquired layers.
$plantAmortRate = [decimal]0.070
$financedCapexStart = [decimal]0.013
$financedCapexEnd = [decimal]0.008
$contractAmortRate = [decimal]0.0265
$contractInvestmentRate = [decimal]0.034
$acceleratedOrganicDA = @(0.0185,0.016,0.012,0.008,0.005,0.002,0,0,0,0)
$ppa = @(1200,1010,850,710,555,420,310,230,170,125)
$wcRatio = [decimal]0.053
$wcInitialAbsorption = [decimal]0.55
$tax = @(0.17,0.18,0.19,0.20,0.21,0.22,0.23,0.23,0.235,0.235)
$initialInterest = [decimal]0.044
$noncontrollingIncome = [decimal]3
$fadeWeight = @(0.10,0.23,0.38,0.60,0.73,0.83,0.90,0.95,0.98,1.00)
$capexFade = @(0,0.05,0.15,0.30,0.45,0.62,0.76,0.88,0.95,1.00)
$macroVolume = @(0,0,-0.012,0.010,0.002,0,0,0,0,0)
$reinvestmentFade = @(0,0,0,0,0,0.20,0.40,0.60,0.80,1.00)

# Middle-case recovery judgment in USD millions, modeled as a P3 sale/reorganization.
$distress = @{ EBITDA=2450; Multiple=6.00; Cash=300; Claims=20700; Costs=950; Period=3 }
