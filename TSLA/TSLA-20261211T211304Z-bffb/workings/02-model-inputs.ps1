# All model amounts are USD billions except as indicated. Decimal strings preserve input precision.
$treasury = [decimal]'0.0493'
$erp = [decimal]'0.0462'
$baseRate = $treasury + $erp
$shares = [decimal]'3.543585269'
$terminalGrowth = [decimal]'0.0325'
$valuationDate = [datetime]'2026-12-11'
$q4Days = [decimal]92
$q4Elapsed = [decimal]72
$nextYearDays = [decimal]345
$refiRate = [decimal]'0.047'
$refiStart = [decimal]'0.022'
$refiMiddle = [decimal]'0.034'
$normalTax = [decimal]'0.24'
$restrictedFXProxy = [decimal]'5.970'
$minimumCash = [decimal]6
$spaceX = [decimal]'2.865'
$digitalAssets = [decimal]'0.962'
$sepLiquidity = [decimal]'45.447'
$deferredTaxAssets = [decimal]'7.908'
$openingNCI = [decimal]'0.600'
$physicalDArate = [decimal]'0.112'
$sep = [ordered]@{
    Cash=$minimumCash; Receivables=[decimal]'4.636'; Inventory=[decimal]'14.092'; Prepaids=[decimal]'6.227';
    PPE=[decimal]'59.091'; FleetPPE=[decimal]0; RobotPPE=[decimal]0; ROU=[decimal]'6.555'; LongAssets=[decimal]'9.734';
    Payables=[decimal]'17.239'; Accruals=[decimal]'16.130'; CurrentDef=[decimal]'4.661';
    LeaseLiability=[decimal]'6.922'; LongDef=[decimal]'4.126'; Warranty=[decimal]'7.414'; OtherLongLiab=[decimal]'1.613';
    MatchedDebt=[decimal]'3.299'; Debt=[decimal]'6.224'; Equity=[decimal]'38.107'; NCI=$openingNCI
}
$sepAssetTotal = [decimal]'157.517'
$sepLiabilityTotal = [decimal]'67.628'
$annualTaxCredit = @([decimal]'0.29',[decimal]'0.23',[decimal]'0.17',[decimal]'0.13',[decimal]'0.10',[decimal]'0.07',[decimal]'0.04')
$prob = [ordered]@{A=[decimal]'.45'; B=[decimal]'.10'; C=[decimal]'.20'; D=[decimal]'.08'; E=[decimal]'.15'; F=[decimal]'.02'}
$endPeriod = @{A=10; B=10; C=20; D=20; E=10}
$fadeFrom = @{A=8; B=8; C=16; D=16; E=8}
$cycleRevenue = @('0','0','0.18','0.3697','0.23','0.10','0')
$cyclePrice = @('0','0','0.020','0.045','0.025','0.010','0')
$displacementWriteDowns = @([decimal]0,[decimal]0,[decimal]0,[decimal]5,[decimal]4,[decimal]3,[decimal]2)
$baseArpu = [decimal]'0.90' # $ thousand per paying FSD equivalent in FY27
$ordinarySbcEarly = [decimal]'0.032'
$ordinarySbcLate = [decimal]'0.024'
$longOperatingCashRatio = [decimal]'0.040'
$grossSbcShare = [decimal]'0.17'
$matureTaxiCostRevision = [decimal]'0.04'
$seg = @('Auto','FSD','Services','Energy','Taxi','Robot')

# Driver anchors are vehicle/robot units in millions, price and unit cost in $thousands,
# storage in GWh at $/kWh, and robotaxi fleet in millions at thousand paid miles per vehicle.
# Vehicle unit and price anchors already include the cycle at year 5. Year 1 is FY27 before day weighting.
# Other operating anchors: Cash RD and SG&A in $B; remaining ordinary SBC is charged separately.
$driverCsv = @'
ID,Year,Units,ASP,AutoCost,FsdUnits,FsdYield,Services,ServiceCost,GWh,EnergyPrice,EnergyCost,EnergyOther,Fleet,Miles,Fare,TaxiCost,Bots,BotPrice,BotCost,BotService,RD,SGA,Compute,CEO
A,1,1.95,40.0,33.7,1.70,0.90,18.5,0.882,63,222,165,1.8,0,0,0,0,0,0,0,0,7.9,6.0,10,1.10
A,5,2.35,38,31.8,2.9,0.91,17.4,0.855,110,215,156,1.35,0,0,0,0,0,0,0,0,8.0,6.3,5.2,1.10
A,8,2.97,37.1,30.55,4.3,0.91,23.1,0.840,150,191,141,2.65,0,0,0,0,0,0,0,0,8.9,7.2,4.0,0.66
A,9,3.05,37.1,30.6,4.6,0.92,23.9,0.844,169,185,138,4.25,0,0,0,0,0,0,0,0,9.0,7.45,3.7,0
A,10,3.15,37,30.6,5.0,0.92,24.4,0.846,185,184,139,4.96,0,0,0,0,0,0,0,0,9.3,7.6,3.5,0
B,1,1.93,39.8,33.6,1.68,0.90,18.5,0.882,69,225,165,1.85,0,0,0,0,0,0,0,0,8.1,6.1,10.8,1.10
B,5,2.15,37,31.15,2.8,0.88,17.54,0.854,220,200,153,2.0,0,0,0,0,0,0,0,0,8.8,6.7,5.4,1.10
B,8,2.26,36.6,30.8,3.7,0.88,21.1,0.842,418,163,124,7.3,0,0,0,0,0,0,0,0,10.2,8.35,4.6,0.66
B,9,2.32,36.2,30.6,4.0,0.88,21.6,0.843,508,155,120,8.5,0,0,0,0,0,0,0,0,10.6,8.55,4.4,0
B,10,2.35,36,30.4,4.2,0.88,22.3,0.845,560,150,115,10.0,0,0,0,0,0,0,0,0,11.0,8.8,4.2,0
C,1,1.94,39.9,33.7,1.73,0.90,18.5,0.883,64,222,165,1.8,0.005,24,1.70,1.80,0,0,0,0,8.4,6.1,11.2,1.30
C,5,2.15,38,31.7,3.0,0.94,17.18,0.857,120,205,154,2.4,0.220,45,1.45,1.13,0,0,0,0,10.2,8.6,7.9,2.15
C,8,2.28,37.1,30.8,3.9,0.91,20.2,0.844,157,191,143,4.0,0.800,50,1.31,0.96,0,0,0,0,13.1,10.4,6.0,1.4
C,10,2.30,37,30.65,4.6,0.90,21.86,0.846,185,185,140,5.775,1.40,52,1.25,0.89,0,0,0,0,15.5,12.2,5.6,0
C,13,2.51,38,31.3,5.6,0.91,25.8,0.848,228,182,138,7.3,2.00,53,1.21,0.86,0,0,0,0,18.0,15.5,5.4,0
C,16,2.78,39.4,32.6,6.5,0.93,29.8,0.845,280,179,135,9.0,2.48,53,1.20,0.865,0,0,0,0,20.8,18.1,5.0,0
C,19,3.02,41.2,34.2,7.2,0.95,32.9,0.849,315,179,136,11.3,2.69,53.5,1.235,0.900,0,0,0,0,22.8,20.2,4.9,0
C,20,3.10,41.7,34.65,7.45,0.96,33.95,0.850,325,180,137,11.7,2.75,53.5,1.26,0.920,0,0,0,0,23.5,21.0,4.8,0
D,1,1.91,39.8,33.7,1.66,0.90,18.5,0.884,64,222,165,1.8,0.004,22,1.70,1.81,0.010,42,47,0.01,8.7,6.2,12.1,1.30
D,5,2.30,37.5,31.6,2.8,0.91,17.45,0.858,114,207,157,2.4,0.075,40,1.3333,1.23,0.350,36,28.4,1.4,12.1,8.7,8.6,3.40
D,8,2.51,36.4,30.6,3.6,0.90,21.0,0.845,153,189,143,3.35,0.315,47.5,1.24,1.035,1.62,30.8,23.4,5.4,16.0,12.0,7.0,2.7
D,10,2.60,36,30.4,4.4,0.92,21.95,0.845,172,180,137,5.04,0.500,50,1.20,0.995,3.50,29,21.4,12.5,20.0,15.8,6.4,0
D,13,2.79,37.1,31.15,5.3,0.93,25.8,0.846,215,179,136,6.3,0.700,51,1.19,0.97,5.0,28.5,21.3,25.0,24.0,18.8,6.0,0
D,16,3.04,39.0,32.8,6.2,0.94,29.8,0.846,253,179,136,8.6,0.825,51,1.20,0.975,6.1,28.9,22.0,33.0,27.2,22.2,5.7,0
D,19,3.29,40.2,34.1,7.0,0.95,32.5,0.849,284,183,140,10.8,0.915,51,1.24,1.00,6.6,30.2,23.5,39.5,29.5,25.0,5.4,0
D,20,3.36,40.7,34.55,7.2,0.96,33.4,0.850,294,183.6,141,11.1,0.945,51,1.26,1.015,6.75,30.9,24.1,40.3,30.4,25.8,5.3,0
E,1,1.82,38.9,33.5,1.58,0.88,17.9,0.890,60,220,168,1.8,0,0,0,0,0,0,0,0,7.6,6.0,9.1,1.10
E,5,1.35,32,29.7,1.6,0.87,13.61,0.890,87,205,160,2.165,0,0,0,0,0,0,0,0,4.25,3.90,2.1,1.1
E,8,1.24,30.9,28.15,1.45,0.86,14.9,0.868,112,189,146,2.9,0,0,0,0,0,0,0,0,3.45,3.30,1.75,0.66
E,9,1.24,31.0,28.15,1.45,0.86,15.35,0.863,115,188,147,3.10,0,0,0,0,0,0,0,0,3.47,3.35,1.75,0
E,10,1.25,31,28.12,1.45,0.86,15.75,0.860,120,188,147,3.44,0,0,0,0,0,0,0,0,3.50,3.42,1.75,0
'@

$forecastQ4 = [ordered]@{
    Units='0.505'; ASP='41.0'; AutoCost='34.4'; FsdUnits='1.65'; FsdYield='0.22'; Services='4.65'; ServiceCost='0.875';
    GWh='15.5'; EnergyPrice='218'; EnergyCost='167'; EnergyOther='0.45'; Fleet='0.002'; Miles='7'; Fare='1.60'; TaxiCost='1.80';
    Bots='0'; BotPrice='0'; BotCost='0'; BotService='0'; RD='2.14'; SGA='1.71'; Compute='4.7'; CEO='0.30'
}
$q4Credits = [decimal]'0.18'
$q4Capex = [decimal]'7.80'
$q4DA = [decimal]'1.83'
$q4OpNWCInvestment = [decimal]'0.30'
$q4Other = [decimal]'0.05'
$q4ExcessInterest = [decimal]'0.42'
$recovery = [ordered]@{
    Cash=[decimal]5; Receivables=[decimal]3; Inventory=[decimal]5; PlantsAndEquipment=[decimal]14;
    LeasedAssets=[decimal]'3.2'; IPandOther=[decimal]'2.5'; Investments=[decimal]'2.5';
    FundedDebtAndLeases=[decimal]16; TradeWarrantyTaxAndCustomerClaims=[decimal]30; AdministrationAndWindDown=[decimal]4
}

$ranges = @(
    @{Key='AutoSpread'; Low=[decimal]'-2.4'; High=[decimal]'1.6'; Unit='thousand dollars per vehicle from mature base'},
    @{Key='Overhead'; Low=[decimal]'0.87'; High=[decimal]'1.16'; Unit='multiple of mature cash R&D plus SG&A'},
    @{Key='Growth'; Low=[decimal]'0.02'; High=[decimal]'0.042'; Unit='terminal nominal growth'},
    @{Key='AutoUnits'; Low=[decimal]'0.88'; High=[decimal]'1.15'; Unit='multiple of mature automotive units'},
    @{Key='StorageSpread'; Low=[decimal]'-15'; High=[decimal]'10'; Unit='dollars per kWh gross spread from mature base'},
    @{Key='StorageVolume'; Low=[decimal]'0.80'; High=[decimal]'1.14'; Unit='multiple of mature storage deployments'},
    @{Key='TaxiCost'; Low=[decimal]'-0.14'; High=[decimal]'0.20'; Unit='dollars per paid mile from scale base'},
    @{Key='TaxiFleet'; Low=[decimal]'0.68'; High=[decimal]'1.18'; Unit='multiple of active fleet in C and D'},
    @{Key='BotCost'; Low=[decimal]'-3.6'; High=[decimal]'5.0'; Unit='thousand dollars per shipped robot from mature base'},
    @{Key='BotShipments'; Low=[decimal]'0.65'; High=[decimal]'1.20'; Unit='multiple of mature bot shipments'},
    @{Key='Capex'; Low=[decimal]'0.78'; High=[decimal]'1.25'; Unit='multiple of expansion, compute and district capex'},
    @{Key='ServiceCost'; Low=[decimal]'-0.025'; High=[decimal]'0.045'; Unit='change in mature service cost ratio'},
    @{Key='Tax'; Low=[decimal]'0.21'; High=[decimal]'0.277'; Unit='normalized blended tax rate'},
    @{Key='FXcash'; Low=[decimal]0; High=[decimal]'5.97'; Unit='liquid foreign-currency holdings excluded'},
    @{Key='OperatingCash'; Low=[decimal]5; High=[decimal]8; Unit='minimum liquidity floor in USD billion'},
    @{Key='WorkingCapital'; Low=[decimal]'-.020'; High=[decimal]'.027'; Unit='incremental net working capital/revenue'},
    @{Key='Depreciation'; Low=[decimal]'.092'; High=[decimal]'.133'; Unit='annual core depreciation rate on opening net equipment'},
    @{Key='CEOAward'; Low=[decimal]'.60'; High=[decimal]'1.80'; Unit='multiple of phase-specific CEO award cost'},
    @{Key='RefiCost'; Low=[decimal]'.037'; High=[decimal]'.062'; Unit='steady financing debt interest rate'}
)
