
$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-16'
$firstYear = 2027
[decimal]$treasury = 0.0484D
[decimal]$erp = 0.0462D
[decimal]$r = $treasury + $erp
[decimal]$shares = 1.149748958D
[decimal]$g = 0.035D
[decimal]$reserve = 8
[decimal]$foreignUnavailable = 5.12D
[decimal]$privateInvestments = 1.30D
[decimal]$otherLegacyTax = 4.6D
[decimal]$newDebtRate = 0.0475D
[decimal]$moatReturn = 0.115D
[decimal]$totalReportedEquity = 138.378D
[decimal]$marketable = 73.453D
[decimal]$restricted = 0.027D
[decimal]$reportedDebt = 5.179D
[decimal]$depositBalance = 12.747D
[decimal]$legacyTax = 9.82D + $otherLegacyTax
[decimal]$contributedCapital = $totalReportedEquity + $reportedDebt + $depositBalance - $marketable + $reserve - $privateInvestments - $restricted
[decimal]$leverage = $reportedDebt / $contributedCapital
[decimal]$lastPpe = 63.310D
[decimal]$lastNwc = 31.793D + 10.372D - 3.518D - 4.320D - 4.447D
[decimal]$grantReceivables = 5.441D
[decimal]$legacyPlantDandA = 9.2D
[decimal]$equipmentLife = 7
[decimal]$shellLife = 22
[decimal]$dividendBeforeValuation = 0.15D * 1.131423212D
[decimal]$priorTaxPaidStub = 3
[decimal]$stubTaxStock = 4
[decimal]$transitoryTaxShield = 0.18D
[decimal]$operatingLeaseAsset = 0.721D
[decimal]$initialCashReturn = 0.036D
[decimal]$recoveryCash = 8
[decimal]$recoveryWorkingAssets = 18
[decimal]$recoveryPlants = 20
[decimal]$recoveryProcessCost = 5
[decimal]$recoveryRescueDebt = 20
[decimal]$recoveryOtherClaims = 13.25D
[int]$recoveryPeriod = 3
[decimal]$recovery = 0
[decimal]$priorCapitalizedTech = 0.112D

# A revenue unit is the FY2027/28 P1 shipped product mix at a P1 price of 1.
# Each column is HBM, cloud DRAM, core DRAM, enterprise SSD, mobile/client DRAM,
# mobile/client NAND, automotive/embedded DRAM, automotive/embedded NAND, other.
$quarters = @(
    ,([decimal[]]@(6.2D,12,12,8.5D,11.3D,4.1D,5.6D,1.75D,0.05D))
    ,([decimal[]]@(7.4D,13.4D,13.2D,8.8D,12.4D,4.1D,6.1D,1.95D,0.05D))
    ,([decimal[]]@(8.7D,14.1D,14.1D,8.6D,13,3.9D,6.6D,2.0D,0.05D))
    ,([decimal[]]@(9.8D,14.9D,15.0D,8.5D,13.3D,3.7D,6.8D,2.1D,0.05D))
    ,([decimal[]]@(11.2D,14.8D,14.8D,8.2D,13,3.3D,6.8D,2.0D,0.05D))
    ,([decimal[]]@(12,13.4D,13.2D,7.8D,11.9D,3.1D,6.4D,1.9D,0.05D))
)
# Sep 3 to Dec 16 is 91 days of FQ1 plus 13 of FQ2.
# P1 finishes the other 78 days of FQ2, then 3 full quarters and 14 days of FY28 Q2.
[decimal[]]$stubQuarterFractions = @(1, ([decimal]13/91), 0, 0, 0, 0)
[decimal[]]$p1QuarterFractions = @(0, ([decimal]78/91), 1, 1, 1, ([decimal]14/91))
[decimal[]]$quarterGm = @(0.8595D,0.864D,0.867D,0.868D,0.855D,0.82D)
[decimal[]]$quarterOpex = @(2.31D,2.60D,2.65D,2.80D,2.90D,2.95D)
[decimal[]]$quarterGrossCapex = @(12.5D,14.75D,16.75D,17.75D,16.75D,15.75D)
[decimal[]]$quarterNewGrants = @(1,1.25D,1.25D,1.25D,1.4D,1.4D)
[decimal[]]$quarterDandA = @(2.85D,3.1D,3.3D,3.55D,3.8D,4.1D)
[decimal[]]$quarterSbc = @(0.40D,0.41D,0.42D,0.45D,0.46D,0.46D)
$products = @(
    @{Name='HBM';        Segment=0; Builds=@(1,1.28D,1.25D,1.38D,1.62D,1.80D,1.99D,2.15D,2.3D,2.4D); Content=@(1,1.09D,1.10D,1.16D,1.31D,1.55D,1.78D,2,2.16D,2.29D); Price=@(1,0.94D,0.66D,0.46D,0.40D,0.382D,0.367D,0.351D,0.332D,0.319D); Direct=0.12D; MatureCost=0.78D}
    @{Name='CloudDRAM';  Segment=0; Builds=@(1,1.14D,1.09D,1.17D,1.27D,1.39D,1.54D,1.63D,1.71D,1.78D); Content=@(1,1.12D,1.10D,1.14D,1.26D,1.37D,1.44D,1.53D,1.61D,1.65D); Price=@(1,0.81D,0.51D,0.31D,0.260D,0.249D,0.237D,0.226D,0.213D,0.204D); Direct=0.087D; MatureCost=0.71D}
    @{Name='CoreDRAM';   Segment=1; Builds=@(1,1.10D,1.05D,1.10D,1.19D,1.27D,1.38D,1.45D,1.51D,1.57D); Content=@(1,1.12D,1.10D,1.15D,1.29D,1.41D,1.51D,1.60D,1.69D,1.73D); Price=@(1,0.78D,0.48D,0.29D,0.263D,0.250D,0.238D,0.226D,0.217D,0.208D); Direct=0.083D; MatureCost=0.69D}
    @{Name='EntSSD';     Segment=1; Builds=@(1,1.14D,1.11D,1.24D,1.40D,1.56D,1.79D,2,2.16D,2.30D); Content=@(1,1.11D,1.14D,1.19D,1.41D,1.63D,1.82D,1.93D,2.04D,2.13D); Price=@(1,0.70D,0.44D,0.265D,0.240D,0.221D,0.206D,0.191D,0.177D,0.170D); Direct=0.091D; MatureCost=0.59D}
    @{Name='ClientDRAM'; Segment=2; Builds=@(1,0.99D,0.94D,1.01D,1.04D,1.09D,1.12D,1.15D,1.18D,1.20D); Content=@(1,1.05D,1.05D,1.12D,1.20D,1.31D,1.44D,1.55D,1.62D,1.68D); Price=@(1,0.73D,0.42D,0.235D,0.220D,0.214D,0.204D,0.197D,0.191D,0.187D); Direct=0.065D; MatureCost=0.67D}
    @{Name='ClientNAND'; Segment=2; Builds=@(1,0.99D,0.94D,1.01D,1.04D,1.09D,1.12D,1.15D,1.18D,1.20D); Content=@(1,1.16D,1.16D,1.22D,1.42D,1.68D,1.96D,2.20D,2.42D,2.56D); Price=@(1,0.68D,0.38D,0.235D,0.234D,0.223D,0.215D,0.207D,0.199D,0.194D); Direct=0.077D; MatureCost=0.54D}
    @{Name='AutoDRAM';   Segment=3; Builds=@(1,1.04D,1,1.06D,1.11D,1.15D,1.19D,1.23D,1.27D,1.30D); Content=@(1,1.08D,1.03D,1.10D,1.25D,1.35D,1.47D,1.55D,1.61D,1.64D); Price=@(1,0.82D,0.51D,0.253D,0.208D,0.198D,0.190D,0.183D,0.177D,0.174D); Direct=0.09D; MatureCost=0.78D}
    @{Name='AutoNAND';   Segment=3; Builds=@(1,1.04D,1,1.06D,1.11D,1.15D,1.19D,1.23D,1.27D,1.30D); Content=@(1,1.10D,1.07D,1.14D,1.31D,1.53D,1.71D,1.87D,1.98D,2.05D); Price=@(1,0.77D,0.45D,0.235D,0.190D,0.178D,0.169D,0.157D,0.147D,0.143D); Direct=0.087D; MatureCost=0.64D}
    @{Name='Other';      Segment=4; Builds=@(1,1,1,1,1,1,1,1,1,1); Content=@(1,1,1,1,1,1,1,1,1,1); Price=@(1,1,1,1,1,1,1,1,1,1); Direct=0.64D; MatureCost=0.83D}
)
# Incremental spend is staged by facilities, installed capacity, process and packaging.
[decimal[]]$sustaining = @(10.5D,11,11,11.5D,12,13,14,15,16,17)
[decimal[]]$conversion = @(16.5D,16,14,12,13,14,15,16,17,17)
[decimal[]]$facilities = @(18,19,10,5,4,4,5,5,4,3)
[decimal[]]$packAndTools = @(17,17,8,4,5,7,7,8,9,10)
[decimal[]]$grantCash = @(4.9D,5.1D,4.2D,3.3D,2.5D,2,1.5D,1.1D,0.7D,0.5D)
[decimal[]]$fixedFab = @(4.3D,7.7D,13,16,16.5D,19.4D,22.1D,24.4D,26,27)
[decimal[]]$rd = @(7.3D,8.7D,9.1D,9.3D,10,11.2D,12.5D,13.7D,14.5D,15.3D)
[decimal[]]$sga = @(2.6D,3.3D,3.4D,3.4D,3.5D,3.8D,4.2D,4.6D,4.8D,5.0D)
[decimal[]]$sbcCost = @(1.7D,2,2,2,2.1D,2.2D,2.3D,2.4D,2.5D,2.6D)
[decimal[]]$baseTax = @(0.155D,0.155D,0.16D,0.16D,0.165D,0.17D,0.175D,0.18D,0.18D,0.18D)
[decimal[]]$dso = @(52,54,54,53,49,48,47,46,46,46)
[decimal[]]$dio = @(115,142,163,141,118,111,109,107,107,107)
[decimal[]]$dpo = @(45,47,49,48,48,48,48,48,48,48)
[decimal[]]$oldTaxPayments = @(9,2.42D,0,0,0,0,0,0,0,0)
[decimal[]]$newTaxAccrualRunoff = @(0,2,1,1,0,0,0,0,0,0)
[decimal[]]$oldGrantCollections = @(1.55D,1.50D,1.35D,1.041D,0,0,0,0,0,0)
[decimal[]]$depositRefunds = @(0,0,4.25D,4.25D,4.247D,0,0,0,0,0)
[decimal[]]$caseLateWeight = @(0,0,0,0,0,0.25D,0.45D,0.65D,0.83D,1)
[decimal[]]$preFadeWeight = @(0,0,0,0,0,0,0,0,1,1)

$cases = [ordered]@{
    A=@{Name='Greenfield Economics'; P=0.45D; Size5=120; Size10=200; Moat=$true; Market=@(1,1,1,1,1,1,1,1,1,1); Supply=@(1,1,1,1,1,1,1,1,1,1); Cap=@(1,1,1,1,1,1,1,1,1,1); Fab=@(1,1,1,1,1,1,1,1,1,1); Cost=1; Win=@(1,1,1,1,1,1,1,1,1,1); Tier=0}
    B=@{Name='Packaging Bottleneck'; P=0.20D; Size5=185; Size10=305; Moat=$true; Market=@(1,1.21D,1.54D,1.68D,1.48D,1.46D,1.45D,1.45D,1.45D,1.45D); Supply=@(1,1.01D,1.03D,1.04D,1.04D,1.05D,1.05D,1.05D,1.05D,1.05D); Cap=@(1,1.09D,1.15D,1.20D,1.22D,1.23D,1.24D,1.24D,1.25D,1.25D); Fab=@(1,1.03D,1.11D,1.18D,1.22D,1.25D,1.28D,1.30D,1.30D,1.30D); Cost=1.10D; Win=@(1,1,1,1,1,1,1,1,1,1); Tier=0}
    C=@{Name='Brownfield Abundance'; P=0.15D; Size5=70; Size10=120; Moat=$false; Market=@(1,0.87D,0.73D,0.68D,0.70D,0.70D,0.70D,0.70D,0.70D,0.70D); Supply=@(1,0.98D,0.91D,0.85D,0.84D,0.85D,0.86D,0.86D,0.86D,0.86D); Cap=@(1,0.88D,0.66D,0.69D,0.74D,0.77D,0.77D,0.77D,0.77D,0.77D); Fab=@(1,0.98D,0.87D,0.78D,0.72D,0.70D,0.69D,0.69D,0.69D,0.69D); Cost=0.78D; Win=@(1,1,1,1,1,1,1,1,1,1); Tier=0}
    D=@{Name='Platform Displacement'; P=0.10D; Size5=95; Size10=145; Moat=$false; Market=@(1,1,1,1,1,1,1,1,1,1); Supply=@(1,1,1,1,1,1,1,1,1,1); Cap=@(1,0.99D,0.90D,0.80D,0.80D,0.82D,0.83D,0.84D,0.84D,0.84D); Fab=@(1,1,0.95D,0.91D,0.88D,0.86D,0.86D,0.86D,0.86D,0.86D); Cost=0.92D; Win=@(1,1,0.86D,0.58D,0.35D,0.28D,0.23D,0.20D,0.20D,0.20D); Tier=0}
    E=@{Name='Memory Tiering'; P=0.05D; Size5=80; Size10=130; Moat=$false; Market=@(1,1,1,1,1,1,1,1,1,1); Supply=@(1,1,1,1,1,1,1,1,1,1); Cap=@(1,1,0.94D,0.86D,0.81D,0.80D,0.79D,0.79D,0.79D,0.79D); Fab=@(1,1,0.98D,0.90D,0.84D,0.82D,0.80D,0.80D,0.80D,0.80D); Cost=0.92D; Win=@(1,1,1,1,1,1,1,1,1,1); Tier=1}
    F=@{Name='Taiwan Interruption'; P=0.04D; Size5=70; Size10=170; Moat=$true; Market=@(1,1.10D,1.08D,1.03D,1,1,1,1,1,1); Supply=@(1,0.85D,0.59D,0.55D,0.58D,0.70D,0.77D,0.83D,0.855D,0.855D); Cap=@(1,1.07D,1.08D,1.16D,1.19D,1.17D,1.12D,1.07D,1.04D,1); Fab=@(1,1.02D,1.07D,1.08D,1.06D,1.05D,1.03D,1,1,1); Cost=1.04D; Win=@(1,1,1,1,1,1,1,1,1,1); Tier=0}
}
[decimal]$restructuringP = 0.01D
[decimal[]]$tierPath = @(0,0,0.20D,0.45D,0.72D,0.87D,0.94D,1,1,1)
[decimal[]]$tierProduct = @(0.28D,0.62D,0.74D,1.12D,0.92D,1.03D,0.89D,1.02D,1)

# One-at-a-time tests use independent inputs, not percentage shocks applied to finished values.
# Baseline was saved before targeted evidence research. Changes are in the final-input map.
$initial = [ordered]@{
    TerminalGrowth=0.035D; TerminalPrice=1; WaferCost=1; MatureCapex=1; NearPeakPrice=1
    Depth=0.0D; FixedFab=1; EquipmentLife=7; Dso=46; HbmDesign=0.20D; StackContent=1
    Tax=0.18D; GrantCash=1; MoatReturn=0.115D; DecemberCash=0; EarnedCredit=0.18D
    DepositTiming=0; Substitution=0.28D; TaiwanRecovery=0.855D; Interest=0.0475D
}
$final = [ordered]@{}
foreach ($key in $initial.Keys) { $final[$key] = $initial[$key] }
$final.StackContent = 0.94D
$final.WaferCost = 0.96D
$ranges = [ordered]@{
    TerminalGrowth=@(0.025D,0.045D)
    TerminalPrice=@(0.86D,1.14D)
    WaferCost=@(0.83D,1.12D)
    MatureCapex=@(0.83D,1.17D)
    NearPeakPrice=@(0.94D,1.06D)
    Depth=@(-0.08D,0.09D)
    FixedFab=@(0.83D,1.15D)
    EquipmentLife=@(6,8)
    Dso=@(41,55)
    HbmDesign=@(0.07D,0.40D)
    StackContent=@(0.81D,1.21D)
    Tax=@(0.155D,0.21D)
    GrantCash=@(0.67D,1.19D)
    MoatReturn=@(0.10D,0.145D)
    DecemberCash=@(-6,5)
    EarnedCredit=@(0,0.30D)
    DepositTiming=@(-1,1)
    Substitution=@(0.18D,0.55D)
    TaiwanRecovery=@(0.72D,1.00D)
    Interest=@(0.041D,0.058D)
}




