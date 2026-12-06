# All model amounts are USD billions unless explicitly designated.
$ValuationDate = [datetime]'2026-12-04'
[decimal]$TreasuryYield = 0.0508
[decimal]$AdjustedPremium = 0.0462
[decimal]$BaseRate = $TreasuryYield + $AdjustedPremium
[decimal]$SharesBillions = 3.543514042
[decimal]$BookDebtAndFinanceLeases = 9.523
[decimal]$AutoABS = 2.655
[decimal]$EnergyABS = 0.644
[decimal]$OpeningDebt = $BookDebtAndFinanceLeases - $AutoABS - $EnergyABS
[decimal]$CashInvestments = 45.447
[decimal]$MinCash = 8.00
[decimal]$TrappedCash = 4.00
[decimal]$Digital = 0.962
[decimal]$SpaceXBookedStake = 2.865
[decimal]$OpeningQuarterPPE = 55.044
[decimal]$OpeningQuarterOther = 4.20
$OpeningQuarterWC = [decimal[]]@(4.636,14.092,3.800,17.239,11.400,8.787)
$Q4 = [ordered]@{
    Units = [decimal]0.480
    VehiclePrice = [decimal]39.60
    VehicleCost = [decimal]33.60
    Storage = [decimal]15.0
    StoragePrice = [decimal]0.225
    StorageCost = [decimal]0.160
    Other = [decimal]5.00
    OtherCosts = [decimal]4.15
    RD = [decimal]2.70
    SGA = [decimal]2.01
    CFO = [decimal]6.00
    Capex = [decimal]7.20
    Dep = [decimal]1.82
    WCDelta = [decimal](-0.75)
    OtherDelta = [decimal]0.10
}
[decimal]$AtDateAnnualFleet = 9.65
[decimal]$FY26Volume = 1.804681
[decimal]$FY26Storage = 51.0
[decimal]$FinanceCostStart = 0.033
[decimal]$FinanceCostMature = 0.051
[decimal]$SMatureFinanceCost = 0.063
[decimal]$FinanceCostB = 0.058
[decimal]$Stax = 0.25
[decimal]$TaxAttributePool = 1.50
[decimal]$TaxAttributeAnnualLimit = 0.48
[decimal]$TeslaNCI = 0.00055
[decimal]$SpaceNCI = 0.001
[decimal]$CapexPerEnergyGWh = 0.033
[decimal]$FleetReplacementAge = 6.0
[decimal]$RideAnnualPaidMiles = 40.0
[decimal]$RideFleetVehiclePrice = 0.025
[decimal]$RideDepotFactor = 0.16
[decimal]$SpaceClosePPE = 125.0
[decimal]$SpaceCloseOther = 5.0
[decimal]$SpaceCloseWC = -24.0
[decimal]$SpaceCloseDebt = 35.0
[decimal]$SpaceOpCash = 10.0
[decimal]$SpaceCloseExcess = 20.0
[decimal]$LeaseFleetCashCost = 0.50
[decimal]$ServiceCoreLeaseYield = 0.01000
[decimal]$SoftwareARR = 0.00108
[decimal]$ServiceRetirement = 0.04
[decimal]$NormalDeployLoss = 0.135
[decimal]$USShockShare = 0.45
[decimal]$USShockRate = 0.48
[decimal]$RegionalShockMonthFraction = 0.25
[decimal]$Growth = 0.035
[decimal]$RecoveryYear = 3
[decimal]$GrossRecovery = 48
[decimal]$PriorClaims = 57

$Knobs = [ordered]@{
    AutoCostAdjustment = [decimal]0
    AutoCapacityCost = [decimal]11.0
    TerminalGrowth = $Growth
    EnergyUnitCostRatio = [decimal]0.74
    TaxiFare = [decimal]1.10
    TaxiMiles = [decimal]90
    TaxiRoadCost = [decimal]0.36
    MergerTeslaClaim = [decimal]0.50
    SpaceCapexMature = [decimal]0.135
    SpaceTerminalReturn = [decimal]0.120
    SpaceComputeMargin = [decimal]0.205
    BotServiceRetention = [decimal]0.85
    LongTax = [decimal]0.25
    WCReleaseScale = [decimal]1.00
    CoreComputeCapex = [decimal]1.00
    EndCashFloor = $MinCash
}

# Knots are periods 1, 2, 3, 4, 5, 10, 15 and 20. The first column
# is the full FY2027 run-rate before weighting it with the 2026 stub.
# The last vehicle cost knot includes a USD 0.36k-per-unit through-cycle
# burden for recurring utilization and discount pressure. The longer
# paths phase in USD 0.15k by period 15.
$CaseData = @{
    A = @{
        Name='Industrial Franchise'; P=0.30; Horizon=10
        Units=@(1.95,2.15,2.34,2.53,2.65,3.80)
        Price=@(38.7,38.2,37.7,36.5,36,34)
        Cost=@(32.7,31.9,31.3,30.1,29.4,28.01)
        Energy=@(59,67,78,90,100,180)
        EnergyPrice=@(0.218,0.207,0.197,0.190,0.180,0.150)
        EnergyCost=@(0.151,0.144,0.139,0.136,0.131,0.111)
        ServicePerFleet=@(1.68,1.55,1.32,1.11,0.92,0.74)
        Attach=@(0.105,0.110,0.114,0.118,0.120,0.130)
        RD=@(7.0,6.7,6.5,6.4,6.3,6.7)
        Compute=@(8.3,7.7,6.9,6.2,5.4,3.8)
    }
    B = @{
        Name='Hardware Convergence'; P=0.20; Horizon=10
        Units=@(1.80,1.86,1.93,1.84,1.75,1.80)
        Price=@(38.0,36.2,34.8,33.8,33,30)
        Cost=@(32.9,32.2,31.75,30.8,29.8,27.21)
        Energy=@(55,61,67,71,75,115)
        EnergyPrice=@(0.212,0.197,0.183,0.172,0.160,0.125)
        EnergyCost=@(0.152,0.150,0.142,0.136,0.127,0.101)
        ServicePerFleet=@(1.65,1.46,1.21,1.01,0.84,0.74)
        Attach=@(0.093,0.095,0.094,0.093,0.094,0.095)
        RD=@(6.8,5.6,4.9,4.35,4.0,3.1)
        Compute=@(7.7,5.5,4.1,3.1,2.2,0.9)
    }
    C = @{
        Name='Urban Autonomy'; P=0.15; Horizon=20
        Units=@(1.91,2.10,2.27,2.47,2.60,3.00,3.55,4.04)
        Price=@(38.7,37.8,36.6,35.8,35,31,33,36.1)
        Cost=@(32.8,32.1,31.15,30.0,28.9,25.5,27.35,30.36)
        Energy=@(59,67,78,90,100,180,240,284)
        EnergyPrice=@(0.218,0.207,0.197,0.190,0.180,0.150,0.146,0.149)
        EnergyCost=@(0.152,0.144,0.139,0.136,0.131,0.113,0.111,0.116)
        ServicePerFleet=@(1.66,1.47,1.24,1.03,0.86,0.69,0.69,0.73)
        Attach=@(0.106,0.111,0.117,0.124,0.132,0.14,0.14,0.14)
        RD=@(7.5,8.5,8.9,9.5,9.9,11.8,14.0,16.0)
        Compute=@(8.5,9.4,9.9,10.5,11.1,10.2,9.0,7.8)
        PaidMiles=@(0.093,0.47,1.35,3.1,6,90,165,212)
        Fare=@(1.45,1.40,1.36,1.30,1.25,1.10,1.12,1.20)
        Occupancy=@(0.48,0.52,0.56,0.60,0.63,0.70,0.71,0.71)
        RoadCost=@(0.56,0.49,0.45,0.41,0.39,0.36,0.36,0.39)
        PaidMileSupport=@(0.75,0.60,0.48,0.36,0.28,0.17,0.17,0.19)
    }
    D = @{
        Name='Storage Leadership'; P=0.10; Horizon=20
        Units=@(1.84,1.93,2.10,2.12,2.00,2.10,2.40,2.72)
        Price=@(38.2,37.2,36.5,35.7,35,32,34,37.3)
        Cost=@(32.8,32.1,31.55,30.7,29.8,27.12,29.45,32.76)
        Energy=@(73,94,119,152,195,520,720,840)
        EnergyPrice=@(0.214,0.204,0.193,0.183,0.170,0.145,0.150,0.155)
        EnergyCost=@(0.149,0.143,0.137,0.130,0.122,0.1073,0.111,0.1147)
        ServicePerFleet=@(1.65,1.45,1.25,1.08,0.98,0.77,0.75,0.81)
        Attach=@(0.092,0.097,0.101,0.105,0.108,0.105,0.103,0.102)
        RD=@(6.9,7.0,7.2,7.4,7.65,8.7,10,11.2)
        Compute=@(7.9,6.4,5.6,4.8,4.1,2.9,3.2,3.6)
    }
    E = @{
        Name='Industrial Robotics'; P=0.04; Horizon=20
        Units=@(1.89,2.02,2.17,2.36,2.40,2.70,3.10,3.50)
        Price=@(38.3,37.8,36.7,35.9,35,32,33.6,37.0)
        Cost=@(32.8,32.0,31.4,30.25,28.9,27.1,28.85,32.51)
        Energy=@(59,67,78,90,100,180,236,280)
        EnergyPrice=@(0.218,0.207,0.197,0.190,0.180,0.150,0.148,0.150)
        EnergyCost=@(0.152,0.144,0.139,0.136,0.131,0.113,0.112,0.115)
        ServicePerFleet=@(1.65,1.46,1.29,1.12,0.98,0.72,0.71,0.75)
        Attach=@(0.094,0.097,0.103,0.108,0.111,0.113,0.113,0.113)
        RD=@(8,9,9.8,10.8,11.5,13.1,15,17.1)
        Compute=@(8.7,9.6,10.7,11.5,12.3,9.5,8.2,7.5)
        Bots=@(0.001,0.015,0.055,0.122,0.25,3,4.7,5.4)
        BotPrice=@(52,43,36,29,25,22,23,26)
        BotHardwareCost=@(54,46,35,25,19.8,16.5,17.7,20.3)
        BotInstalled=@(0.001,0.010,0.055,0.177,0.45,7,14,17.4)
        BotSupport=@(3,4,4.5,4.7,5,6,6.5,7.3)
        BotSupportCost=@(5,5,5,4.9,4.3,3.8,4.2,4.85)
    }
    F = @{
        Name='SpaceX Combination'; P=0.20; Horizon=20
        Units=@(1.95,2.15,2.34,2.53,2.65,3.80,4.4,4.92)
        Price=@(38.7,38.2,37.7,36.5,36,34,35,38.4)
        Cost=@(32.7,31.9,31.3,30.1,29.4,27.65,29.35,32.96)
        Energy=@(59,67,78,90,100,180,240,284)
        EnergyPrice=@(0.218,0.207,0.197,0.190,0.180,0.150,0.148,0.150)
        EnergyCost=@(0.151,0.144,0.139,0.136,0.131,0.111,0.111,0.114)
        ServicePerFleet=@(1.68,1.55,1.32,1.11,0.92,0.74,0.72,0.76)
        Attach=@(0.105,0.110,0.114,0.118,0.120,0.130,0.130,0.130)
        RD=@(7.0,6.7,6.5,6.4,6.3,6.7,7.65,8.65)
        Compute=@(8.3,7.7,6.9,6.2,5.4,3.8,3.9,4.2)
        StarlinkLines=@(20,29,36,45,55,175,258,310)
        StarlinkARPU=@(62,60,58,56,55,55,56,58)
        StarlinkOther=@(5.6,6.9,7.6,8.2,9,24.5,36,46)
        LaunchSales=@(5.9,6.5,7.1,8,9,15,19,24)
        SpaceComputeSales=@(30,33,36,39,42,105,166,209)
        Intercompany=@(1.1,1.2,1.5,1.75,2,5,7.5,9.0)
        SpaceConnectivityMargin=@(0.37,0.33,0.31,0.30,0.30,0.28,0.245,0.22)
        SpaceLaunchMargin=@(-0.08,-0.05,-0.01,0.04,0.08,0.14,0.15,0.15)
        SpaceSIMargin=@(0.02,0.04,0.06,0.085,0.11,0.18,0.196,0.205)
        SpaceCapitalRate=@(0.80,0.59,0.46,0.39,0.34,0.235,0.167,0.135)
    }
    G = @{ Name='Financial Restructuring'; P=0.01 }
}

# Candidate ranges and directional tests fixed before targeted source work.
$Tests = [ordered]@{
    AutoCostAdjustment=@(-2.3,1.7,'Less or more mature vehicle cost in USD thousands. Raise with warranty, underutilization or high component cost. Lower with measured regional manufacturing or battery savings.')
    AutoCapacityCost=@(6.0,18.0,'USD thousands per annual unit of incremental capacity. Raise with greenfield tooling. Lower with reuse of installed capacity and flexible brownfield lines.')
    TerminalGrowth=@(0.025,0.043,'Nominal secular growth. Raise with stronger real output or price persistence. Lower with long-run real deceleration or weaker mature pricing.')
    EnergyUnitCostRatio=@(0.67,0.84,'Energy cost as a fraction of sales for mature D and spillover in other cases. Raise when supplier/integration costs or bids compress returns. Lower when contracted service and scale preserve spread.')
    TaxiFare=@(0.78,1.38,'Mature collected fare per occupied mile. Raise with durable customer willingness to pay. Lower with promotions or competitive post-discount fares.')
    TaxiMiles=@(42,128,'P10 paid vehicle miles in billions. Raise with scaled deployed fleet and high paid utilization. Lower with restricted local operations or slow deployments.')
    TaxiRoadCost=@(0.27,0.57,'Mature USD per total road mile ex depreciation and paid-mile support. Raise with insurance or field costs. Lower with sustained commercial cost reductions.')
    MergerTeslaClaim=@(0.34,0.64,'Economic fraction earned by TSLA shareholders. Raise with better independent contribution or bargained terms. Lower with a richer SpaceX contribution or controller terms.')
    SpaceCapexMature=@(0.092,0.210,'Mature SpaceX PP&E capex/sales. Raise with short compute/satellite lives or persistent builds. Lower with long asset lives and deployment efficiency.')
    SpaceTerminalReturn=@(0.104,0.150,'SpaceX combination incremental capital return. Raise with persistent structural margin and turnover. Lower with broadband capital requirements and rival access.')
    SpaceComputeMargin=@(0.11,0.30,'Mature SpaceX SI EBIT margin. Raise with contracted high utilization and software mix. Lower with GPU depreciation, power, finance and buyer leverage.')
    BotServiceRetention=@(0.61,0.95,'Fraction of the installed fleet retaining paid service. Raise with repeat paid vendor service. Lower with insourcing or short equipment life.')
    LongTax=@(0.21,0.29,'Normalized cash tax rate. Raise with income mix in high-tax jurisdictions and limits to credits. Lower with recurring statutory credits and US deductions.')
    WCReleaseScale=@(0.50,1.23,'Scale of projected negative automotive and energy working capital. Raise with genuine durable project deposits and supplier terms. Lower with inventory buildup and milestones paid late.')
    CoreComputeCapex=@(0.61,1.44,'Capital program intensity vs modeled compute plan. Raise with capacity build and hardware replacement. Lower with deferrals and cheaper hardware per unit of compute.')
    EndCashFloor=@(5,12,'Minimum corporate cash in USD billions. Raise with liquidity at risk and ring-fencing. Lower with fungible cash, stable collections and committed lines.')
}
