# Rates in decimals, Tencent filings in CNY billions, operating assumptions in USD billions.
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]0.0490
$erp = [decimal]0.0462
$fx = [decimal]6.7061
$shares = [decimal]9.120279911
$g = [decimal]0.035
$grossDebtCny = [decimal]539.429
$bookEquityCny = [decimal]1297.944
$liquidCny = [decimal]525.727
$quotedCny = [decimal]505.4
$privateCny = [decimal]397.2
$quotedRealization = [decimal]0.92
$privateRealization = [decimal]0.68
$minimumCash = [decimal]15
$unavailableCash = [decimal]8
$septDebt = $grossDebtCny / $fx
$octDebt = [decimal]1.8 + [decimal]26 / $fx
$octProceeds = [decimal]5.65
$preDateOperations = [decimal]1.5
$preDateDistribution = [decimal]0.3
$septFixedCny = [decimal]288.342
$septIntangibleCny = [decimal]199.993
$septOperatingWorkingCny = [decimal]-54.323
$septCompute = [decimal]17
$preDateFixedNet = [decimal]5
$preDateIntangibleNet = [decimal]0.4
$preDateOrdinaryWCMove = [decimal]-0.8
$preDateComputeMove = [decimal]-2
$nciIncomeFraction = [decimal]0.023
$debtCost = [decimal]0.034
$taxRate = [decimal]0.1875
$taxShieldStock = [decimal]2.840 / $fx
$openingTaxOffsetYears = 4
$moatReturn = [decimal]0.14
$gameCycleDepth = [decimal]0.1033
$adCycleDepth = [decimal]0.118
$q4Capex = [decimal]9.8
$stretchCapex = [decimal]0.012
$defaultCoverage = @{ Cash=26; Listed=39; Private=18; Operations=22; GrossDebt=86.1; PriorClaims=24; Costs=9 }

# The nine segment proxies represent revenue-producing volumes times realized yields.
# FY26 and Q4 2026 are CNY billions. FinTech, cloud, merchant services and direct AI share reported FBS.
# P2/P5/P7/P10 are annual underlying volume growth rates in percent, before cycle and interventions.
$lines = @(
    @{ ID='DG'; FY26=183.3; Q4=43; V=@(7.5,6,5,3.5); Price=@(2.2,1.8,1.0,0.75); StartCost=0.340; EndCost=0.358 },
    @{ ID='IG'; FY26=78.3; Q4=22; V=@(9.5,8.5,7,4); Price=@(2.0,1.8,1.2,0.75); StartCost=0.402; EndCost=0.395 },
    @{ ID='Social'; FY26=128.25; Q4=32; V=@(1.7,2.6,2.2,2.6); Price=@(1.5,1.7,1.35,0.75); StartCost=0.449; EndCost=0.442 },
    @{ ID='Ads'; FY26=171.785; Q4=47; V=@(7.5,6.6,5.5,3.8); Price=@(7.0,5.1,4.0,1.25); StartCost=0.467; EndCost=0.437 },
    @{ ID='FinTech'; FY26=190; Q4=49; V=@(7.0,6.4,5.0,3.6); Price=@(1.25,0.8,0.65,0.45); StartCost=0.480; EndCost=0.466 },
    @{ ID='Cloud'; FY26=52.5; Q4=15.5; V=@(37,25,18,8); Price=@(-6.5,-5.7,-5.0,-2.5); StartCost=0.645; EndCost=0.594 },
    @{ ID='Merchant'; FY26=8.5; Q4=3.3; V=@(21,17,13,6); Price=@(1.5,1.0,0.75,0.5); StartCost=0.398; EndCost=0.355 },
    @{ ID='AI'; FY26=1.326; Q4=0.7; V=@(70,36,20,7); Price=@(-15,-12,-9,-3); StartCost=0.950; EndCost=0.660 },
    @{ ID='Other'; FY26=9.518; Q4=2.4; V=@(3,3,3,3); Price=@(0.3,0.3,0.3,0.3); StartCost=1.05; EndCost=0.95 }
)

# Revenue adjustments are annual percentage points before maturity, and level resets at the event.
# Cost adjustments are added to each segment's share of revenue after the event.
$scenarios = @(
    @{ ID='A'; Name='Core Compounds'; Probability=0.40; Size5=190; Size10=290; Event=0; Moat=$true; Growth=@{}; Level=@{}; Costs=@{}; Central=0; Cycle=2; Finance=1; AssetFactor=1; Capex=0; Rent=0 },
    @{ ID='B'; Name='Paid AI Scale'; Probability=0.20; Size5=230; Size10=410; Event=2; Moat=$true; Growth=@{DG=1.5;IG=3;Ads=3;Cloud=9;Merchant=5;FinTech=1.7}; Level=@{}; Costs=@{Ads=-0.012;Cloud=-0.025;AI=-0.065}; Central=0.004; Cycle=2; Finance=1; AssetFactor=1; Capex=0.032; Rent=0.002 },
    @{ ID='C'; Name='Open Checkout'; Probability=0.10; Size5=160; Size10=220; Event=3; Moat=$false; Growth=@{Ads=-3;Merchant=-7;FinTech=-2;Social=-0.8;DG=-0.6}; Level=@{Ads=0.84;Merchant=0.74;FinTech=0.90}; Costs=@{Ads=0.041;Merchant=0.12;FinTech=0.021}; Central=0.009; Cycle=2; Finance=1; AssetFactor=1; Capex=-0.003; Rent=0 },
    @{ ID='D'; Name='Attention Migrates'; Probability=0.05; Size5=145; Size10=175; Event=3; Moat=$false; Growth=@{Ads=-7;Merchant=-9;Social=-4;FinTech=-4;DG=-2;IG=-0.8}; Level=@{Ads=0.73;Merchant=0.65;Social=0.86;FinTech=0.89}; Costs=@{Ads=0.079;Merchant=0.14;Social=0.05;FinTech=0.027}; Central=0.019; Cycle=2; Finance=1; AssetFactor=1; Capex=-0.010; Rent=0.002 },
    @{ ID='E'; Name='Studio Divestiture'; Probability=0.08; Size5=175; Size10=267; Event=3; Moat=$true; Growth=@{IG=-2}; Level=@{IG=0.55}; Costs=@{IG=0.023}; Central=0.004; Cycle=2; Finance=1; AssetFactor=1; Capex=-0.003; Rent=0; SaleProceeds=13 },
    @{ ID='F'; Name='Compute Rationing'; Probability=0.08; Size5=165; Size10=235; Event=2; Moat=$true; Growth=@{Cloud=-12;AI=-23;Ads=-2.7;Merchant=-2;DG=-0.8;IG=-1.2}; Level=@{Cloud=0.86;AI=0.76}; Costs=@{Cloud=0.055;AI=0.095;Ads=0.012}; Central=0.006; Cycle=2; Finance=1; AssetFactor=1; Capex=-0.012; Rent=0.008; WriteOff=3.2 },
    @{ ID='G'; Name='Contract Rights Break'; Probability=0.03; Size5=65; Size10=85; Event=2; Moat=$false; Growth=@{DG=-3;Ads=-6;FinTech=-3;Cloud=-5;Merchant=-7;Social=-2}; Level=@{DG=0.21;IG=0.96;Social=0.66;Ads=0.12;FinTech=0.51;Cloud=0.47;Merchant=0.17;AI=0.25;Other=0.75}; Costs=@{FinTech=0.055;Cloud=0.082;Social=0.035;Ads=0.09}; Central=0.034; Cycle=2; Finance=0; AssetFactor=0.60; Capex=-0.006; Rent=0.003 },
    @{ ID='H'; Name='Creditor Restructuring'; Probability=0.01 },
    @{ ID='I'; Name='Game Spending Caps'; Probability=0.05; Size5=168; Size10=238; Event=3; Moat=$true; Growth=@{DG=-3.5;IG=0.65;Social=-0.8}; Level=@{DG=0.67}; Costs=@{DG=0.068}; Central=0.006; Cycle=2; Finance=1; AssetFactor=1; Capex=-0.005; Rent=0 }
)

# Value sensitivities use evidence-bounded one-at-a-time ranges. These are the original inputs.
$main = @{
    AdsYield=[decimal]1.0; CentralCost=[decimal]0; GameVolume=[decimal]1.0; Quoted=[decimal]0.92; Private=[decimal]0.68;
    PaidAI=[decimal]1.0; Capex=[decimal]0; Tax=[decimal]0.1875; CashFloor=[decimal]15; G=[decimal]0.035;
    MoatR=[decimal]0.14; AdsUnitCost=[decimal]0; DAndA=[decimal]0; WorkingCapital=[decimal]0; Nci=[decimal]0.023;
    DebtCost=[decimal]0.034; Content=[decimal]0; CloudUnits=[decimal]1; Compute=[decimal]1; OpeningCashChange=[decimal]0;
    StudioSale=[decimal]13; ContractAssetFactor=[decimal]0.60; Cycle=[decimal]1
    ResetC=[decimal]1; ResetD=[decimal]1; ResetE=[decimal]1; ResetF=[decimal]1; ResetG=[decimal]1; ResetI=[decimal]1
    AiUnitCost=[decimal]0
}
$ranges = @(
    @{Key='AdsYield'; Low=0.55; High=1.30}, @{Key='CentralCost'; Low=-0.020; High=0.025},
    @{Key='GameVolume'; Low=0.68; High=1.26}, @{Key='Quoted'; Low=0.84; High=0.976},
    @{Key='Private'; Low=0.45; High=0.88}, @{Key='PaidAI'; Low=0.55; High=1.50},
    @{Key='Capex'; Low=-0.023; High=0.044}, @{Key='Tax'; Low=0.162; High=0.226},
    @{Key='CashFloor'; Low=10; High=22}, @{Key='G'; Low=0.022; High=0.046},
    @{Key='MoatR'; Low=0.108; High=0.182}, @{Key='AdsUnitCost'; Low=-0.036; High=0.047},
    @{Key='DAndA'; Low=-0.020; High=0.030}, @{Key='WorkingCapital'; Low=-0.047; High=0.040},
    @{Key='Nci'; Low=0.017; High=0.035}, @{Key='DebtCost'; Low=0.026; High=0.048},
    @{Key='Content'; Low=-0.008; High=0.012}, @{Key='CloudUnits'; Low=0.72; High=1.24},
    @{Key='Compute'; Low=0.67; High=1.34}, @{Key='OpeningCashChange'; Low=-12; High=8},
    @{Key='StudioSale'; Low=6; High=22}, @{Key='ContractAssetFactor'; Low=0.35; High=0.78},
    @{Key='Cycle'; Low=0.77; High=1.32},
    @{Key='ResetC'; Low=0.65; High=1.55}, @{Key='ResetD'; Low=0.66; High=1.45}, @{Key='ResetE'; Low=0.56; High=1.45},
    @{Key='ResetF'; Low=0.57; High=1.64}, @{Key='ResetG'; Low=0.70; High=1.10}, @{Key='ResetI'; Low=0.55; High=1.45},
    @{Key='AiUnitCost'; Low=-0.092; High=0.16}
)
# Final changes are added after the independent evidence review. The script preserves both vintages.
$evidenceChanges = @{CentralCost=[decimal]0.006}
