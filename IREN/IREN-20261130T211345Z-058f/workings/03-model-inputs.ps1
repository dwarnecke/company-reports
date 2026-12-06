# USD billions, except price per IT MW in USD millions and shares in billions.
$TreasuryYield = [decimal]0.0493 # U.S. Treasury daily nominal 10-year par, 2026-11-30
$EquityRiskPremium = [decimal]0.0441 # Damodaran TTM adjusted payout, 2026-11-01
$ValuationDate = [datetime]'2026-11-30'
$DilutedShares = [decimal]0.464564238
$TaxRate = [decimal]0.25
$LossUseLimit = [decimal]0.80
$InterestDeductibilityEbitda = [decimal]0.30
$NewLossUsability = [decimal]0.70
$OperatingCash = [decimal]0.75
$AssetsHeldForSaleValue = [decimal]0.042
$SpareCashSeptember = [decimal]3.522
$RestrictedSeptember = [decimal]2.256
$DebtSeptember = [decimal]10.352 # gross principal + finance lease carrying liability
$EquitySeptember = [decimal]5.116
$ConvertibleSeptember = [decimal]6.7457
$ConvertibleCoupon = [decimal]0.0088
$ConvertibleRefi = [decimal[]](0, 0, 0, 0.4457, 1.000, 1.150, 1.150, 3.000, 0, 0)
$CapexPayableSeptember = [decimal]2.493
$CoreWorkingCapitalSeptember = [decimal]0.266
$AdvanceSeptember = [decimal]2.544
$DepositsSeptember = [decimal]0.569
$OtherOperatingNet = [decimal]-0.042 # reported net tax liabilities, held constant
$Goodwill = [decimal]0.450
$IntangiblesSeptember = [decimal]0.456
$PpeSeptember = [decimal]12.344
$DisclosureBridge = [ordered]@{
    EscrowRelease = [decimal]0.525
    DisclosedDraw = [decimal]0.388
    AtmGross = [decimal]0.630
    AtmFees = [decimal]0.008
    IssuanceReceivable = [decimal]0.050
    EstimatedFurtherDraw = [decimal]0.700
    EstimatedPrincipalRepayment = [decimal]0.180
    CashCapex = [decimal]3.250
    Deposits = [decimal]0.080
    AdvanceCash = [decimal]0.350
    CoreWorkingCapital = [decimal]0.140
    NetIncome = [decimal]-0.450
    Depreciation = [decimal]0.320
}
$GpuInUseAtNovember = [decimal]5.650   # net book at opening, 4.5 years remaining
$BuildingInUseAtNovember = [decimal]1.730 # net book at opening, 18 years remaining
$GpuCipAtNovember = [decimal]4.850
$StartingTaxLoss = [decimal]1.000
$StartingDisallowedInterest = [decimal]0
$CapexPayableRatio = [decimal]0.12
$GpuLife = [decimal]5
$BuildingLife = [decimal]20
$NewSoftwareLife = [decimal]6
$OpeningIntangibleAmortization = [decimal[]](0.023,0.023,0.031,0.031,0.031,0.025,0.022,0.020,0.018,0.016)
$SbcFloor = [decimal[]](0.48,0.43,0.35,0.29,0.23,0.20,0.18,0.18,0.18,0.18)
$HistoricGrossCapital = [decimal[]](1.097471,2.780253,12.022353) # equity + carrying financing debt, FY24 to FY26
$HistoricEbit = [decimal[]](0.017327,-1.046714)
$HistoricAdjustedEbit = [decimal[]](0.020548,-0.383001)
$HostBenchmarkRevenue = [decimal]0.850
$HostBenchmarkMw = [decimal]590
$DigitalRealtyPreTaxYield = [decimal]0.116
$EquinixStabilizedPpe = [decimal]19.965
$EquinixStabilizedCashGrossProfit = [decimal]5.341
$EquinixStabilizedMaintenance = [decimal]0.139
$ComputeOverheadAndObsolescenceHaircut = [decimal]0.12

# P1 amounts are juxtaposed as Dec 2026-Jun 2027 (7 months) and Jul-Nov 2027 (5 months).
# Later years close on November 30. Other Cloud MW is average billable IT capacity, inclusive of re-leased anchors after expiry.
# Scenario cost arrays are direct cloud cost fractions, fixed site/corporate overhead (excluding SBC), and cash capex.
$Paths = [ordered]@{
    A = @{
        Name='Power Advantage'; Probability=[decimal]0.25; Growth=[decimal]0.0275; Return=[decimal]0.105; Fade=6
        P1Ms=[decimal[]](0.80,0.82); P1Nv=[decimal[]](0.18,0.28); P1Mw=[decimal[]](104,202.4); P1Capex=[decimal[]](11.75,7.15)
        Ms=[decimal[]](0,1.94,1.94,1.94,1.85,0.13,0,0,0,0)
        Nv=[decimal[]](0,0.68,0.68,0.68,0.68,0.22,0,0,0,0)
        Mw=[decimal[]](0,420,660,855,1055,1415,1575,1690,1775,1835)
        Price=[decimal[]](18.0,18.7,18.9,18.5,18.1,17.8,17.6,17.5,17.5,17.5)
        Hosting=[decimal[]](0,0,0,0,0,0,0,0,0,0)
        Capex=[decimal[]](0,18.5,17.8,16.0,16.5,18.0,15.8,15.5,16.0,17.0)
        GpuMix=[decimal[]](0.64,0.67,0.69,0.72,0.77,0.80,0.80,0.81,0.81,0.82)
        Direct=[decimal[]](0.145,0.142,0.141,0.142,0.145,0.148,0.150,0.151,0.153,0.155)
        Fixed=[decimal[]](0.53,0.65,0.78,0.89,0.99,1.08,1.14,1.19,1.23,1.27)
        Variable=[decimal]0.027; Rd=[decimal]0.014; Sbc=[decimal]0.035; Software=[decimal]0.004
        CoreWc=[decimal[]](0.080,0.070,0.065,0.061,0.058,0.056,0.055,0.055,0.055,0.055)
        Advances=[decimal[]](4.20,5.30,6.10,6.60,6.50,6.40,6.20,6.00,6.00,6.15)
        Deposits=[decimal[]](0.88,1.05,1.20,1.25,1.25,1.27,1.30,1.34,1.37,1.40)
        CashRelease=[decimal[]](0.95,0.45,0.20,0,0,0,0,0,0,0)
        LoanLimit=[decimal[]](7.25,8,8,8,8,8,8,8,8,8); LoanRate=[decimal]0.070
        CipFirstYear=[decimal]0.85
    }
    B = @{
        Name='Competitive Buildout'; Probability=[decimal]0.35; Growth=[decimal]0.025; Return=[decimal]0; Fade=6
        P1Ms=[decimal[]](0.69,0.81); P1Nv=[decimal[]](0.12,0.25); P1Mw=[decimal[]](90,138); P1Capex=[decimal[]](9.8,5.1)
        Ms=[decimal[]](0,1.94,1.94,1.94,1.85,0.23,0,0,0,0)
        Nv=[decimal[]](0,0.68,0.68,0.68,0.68,0.31,0,0,0,0)
        Mw=[decimal[]](0,300,445,560,665,970,1060,1120,1160,1190)
        Price=[decimal[]](17.0,16.7,16.2,15.7,15.3,15.3,15.2,15.2,15.2,15.2)
        Hosting=[decimal[]](0,0,0,0,0,0,0,0,0,0)
        Capex=[decimal[]](0,12.5,10.3,8.8,9.2,10.1,9.0,8.8,8.8,9.1)
        GpuMix=[decimal[]](0.65,0.69,0.71,0.74,0.79,0.81,0.82,0.82,0.83,0.83)
        Direct=[decimal[]](0.153,0.160,0.169,0.177,0.183,0.188,0.191,0.193,0.193,0.193)
        Fixed=[decimal[]](0.52,0.61,0.69,0.76,0.82,0.88,0.92,0.95,0.98,1.00)
        Variable=[decimal]0.036; Rd=[decimal]0.012; Sbc=[decimal]0.038; Software=[decimal]0.0035
        CoreWc=[decimal[]](0.085,0.078,0.073,0.070,0.068,0.066,0.065,0.065,0.065,0.065)
        Advances=[decimal[]](3.60,3.95,3.90,3.70,3.40,2.95,2.65,2.40,2.32,2.35)
        Deposits=[decimal[]](0.78,0.86,0.91,0.94,0.96,0.97,0.98,0.99,1.00,1.03)
        CashRelease=[decimal[]](0.85,0.50,0.25,0,0,0,0,0,0,0)
        LoanLimit=[decimal[]](5.25,5.5,5,5,5,5,5,5,5,5); LoanRate=[decimal]0.080
        CipFirstYear=[decimal]0.80
    }
    C = @{
        Name='Capital Retrenchment'; Probability=[decimal]0.25; Growth=[decimal]0.020; Return=[decimal]0; Fade=6
        P1Ms=[decimal[]](0.56,0.72); P1Nv=[decimal[]](0.06,0.16); P1Mw=[decimal[]](64,90.4); P1Capex=[decimal[]](6.45,2.70)
        Ms=[decimal[]](0,1.76,1.82,1.82,1.70,0.30,0,0,0,0)
        Nv=[decimal[]](0,0.53,0.57,0.57,0.55,0.19,0,0,0,0)
        Mw=[decimal[]](0,124,140,150,206,310,320,324,330,336)
        Price=[decimal[]](16.0,15.8,15.5,15.0,14.8,14.7,14.6,14.6,14.6,14.6)
        Hosting=[decimal[]](0,0,0,0,0,0,0,0,0,0)
        Capex=[decimal[]](0,3.15,1.80,1.60,2.00,2.25,2.10,2.00,2.05,2.16)
        GpuMix=[decimal[]](0.62,0.75,0.82,0.83,0.85,0.84,0.85,0.85,0.85,0.85)
        Direct=[decimal[]](0.185,0.205,0.220,0.235,0.235,0.225,0.218,0.213,0.208,0.205)
        Fixed=[decimal[]](0.56,0.53,0.45,0.37,0.32,0.30,0.30,0.30,0.30,0.30)
        Variable=[decimal]0.034; Rd=[decimal]0.010; Sbc=[decimal]0.038; Software=[decimal]0.0025
        CoreWc=[decimal[]](0.110,0.102,0.098,0.093,0.088,0.085,0.082,0.081,0.080,0.080)
        Advances=[decimal[]](3.00,2.80,2.40,1.85,1.30,0.75,0.55,0.52,0.52,0.53)
        Deposits=[decimal[]](0.66,0.58,0.48,0.43,0.40,0.39,0.39,0.39,0.40,0.41)
        CashRelease=[decimal[]](0.55,0.45,0.45,0.15,0,0,0,0,0,0)
        LoanLimit=[decimal[]](2.50,1.20,0.50,0.25,0.25,0.30,0.35,0.35,0.35,0.40); LoanRate=[decimal]0.095
        CipFirstYear=[decimal]0.65
    }
    D = @{
        Name='Hosting Pivot'; Probability=[decimal]0.05; Growth=[decimal]0.025; Return=[decimal]0; Fade=6
        P1Ms=[decimal[]](0.69,0.81); P1Nv=[decimal[]](0.12,0.25); P1Mw=[decimal[]](90,138); P1Capex=[decimal[]](9.8,5.1)
        Ms=[decimal[]](0,1.94,1.94,1.94,1.85,0.23,0,0,0,0)
        Nv=[decimal[]](0,0.68,0.68,0.68,0.68,0.31,0,0,0,0)
        Mw=[decimal[]](0,260,340,395,437,645,680,710,730,745)
        Price=[decimal[]](17.0,16.7,16.2,15.7,15.3,15.3,15.2,15.2,15.2,15.2)
        Hosting=[decimal[]](0,110,340,590,800,960,1060,1140,1200,1240)
        Capex=[decimal[]](0,10.0,8.2,7.7,7.2,7.4,6.6,6.3,6.24,6.45)
        GpuMix=[decimal[]](0.65,0.55,0.50,0.49,0.52,0.60,0.64,0.69,0.73,0.74)
        Direct=[decimal[]](0.153,0.161,0.170,0.178,0.184,0.189,0.191,0.192,0.193,0.193)
        Fixed=[decimal[]](0.52,0.61,0.69,0.76,0.80,0.84,0.87,0.90,0.93,0.95)
        Variable=[decimal]0.033; Rd=[decimal]0.010; Sbc=[decimal]0.034; Software=[decimal]0.003
        CoreWc=[decimal[]](0.085,0.075,0.068,0.063,0.060,0.058,0.056,0.055,0.055,0.055)
        Advances=[decimal[]](3.60,3.85,3.85,3.50,3.10,2.80,2.65,2.55,2.60,2.66)
        Deposits=[decimal[]](0.78,0.82,0.89,0.96,1.01,1.05,1.08,1.11,1.14,1.17)
        CashRelease=[decimal[]](0.85,0.50,0.25,0,0,0,0,0,0,0)
        LoanLimit=[decimal[]](5.25,4.75,4.5,4.5,4.5,4.5,4.5,4.5,4.5,4.5); LoanRate=[decimal]0.075
        CipFirstYear=[decimal]0.80
    }
}
$MiningRevenue = [decimal]0.012
$MiningDirectCost = [decimal]0.70
$HostingPrice = [decimal]1.55
$HostingDirectCost = [decimal]0.25
$HostingEscalator = [decimal]0.02
$RecoveryProbability = [decimal]0.10
$RecoveryAssetFactors = [ordered]@{
    UnrestrictedCash=[decimal]0.50; RestrictedCash=[decimal]0.90; InstalledGpu=[decimal]0.55;
    GpuCip=[decimal]0.45; InstalledFacility=[decimal]0.70; FacilityCip=[decimal]0.42;
    OtherWorkingAssets=[decimal]0.40; DevelopmentDeposits=[decimal]0.50; Intangibles=[decimal]0.15
}
$RecoveryAdvanceClaim = [decimal]0.55
$RecoveryOtherClaims = [decimal]0.10
$RecoveryCosts = [decimal]0.35
