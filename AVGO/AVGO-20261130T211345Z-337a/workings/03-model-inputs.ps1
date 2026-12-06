# Broadcom Inc. inputs for 30 November 2026. USD billions unless indicated.
# Revenues are fiscal years FY2027 to FY2037, inclusive.
# Expense, working-capital and capex vectors are valuation periods P1 to P10.
$valuationDate = [datetime]'2026-11-30'
[decimal]$treasury = 0.0493            # Treasury par curve, 2026-11-30
[decimal]$erp = 0.0441                 # Damodaran US adjusted payout ERP, 2026-11-01
[decimal]$discountRate = $treasury + $erp
[decimal]$shares = 4.894629865         # Research proxy, billions of common shares

$aug = @{
    Cash=23.975; OperatingCash=6; Equity=99.690; Debt=59.419; InterestPayable=0.622
    Receivables=13.707; Inventory=4.523; OtherCurrentAssets=9.968
    Payables=4.000; EmployeePayables=1.506; OtherCurrentLiabilities=13.080
    PPE=3.144; Intangibles=26.325; Goodwill=97.801; OtherAssets=8.705
    OtherLiabilities=10.453; MinimumTaxPayable=2.186
}
$bridgeQ4 = @{
    Revenue=34.8; AdjustedOperatingMargin=0.66; SBC=2.029; IntangibleAmort=2.008
    OtherOperatingCharge=0.115; Interest=0.778; TaxRate=0.16; Depreciation=0.18
    WorkingCapitalUse=3.3; Capex=1.4; Dividends=3.103; Buybacks=2.8
    PrincipalPaid=2.252; OpeningInterestSettled=0.622; StrategicEquityPurchase=0
}
$bridgeNovember = @{
    Revenue=13.75; AdjustedOperatingMargin=0.64; SBC=0.650; IntangibleAmort=0.0
    OtherOperatingCharge=0.040; Interest=0.225; TaxRate=0.16; Depreciation=0.09
    WorkingCapitalUse=1.2; Capex=0.42; Dividends=0; Buybacks=0.90
    PrincipalPaid=0; OpeningInterestSettled=0; StrategicEquityPurchase=1
}
$novemberRevenue = @{ XPU=6.85; Network=2.35; OtherSemi=1.72; VCF=1.64; OtherSoftware=1.19 }
$existingAmortization = @(6.980,5.833,4.686,3.479,2.200,1.139,0,0,0,0,0)
[decimal]$depreciationOnOpeningPPE = 0.20
[decimal]$depreciationOnNewCapex = 0.10
[decimal]$operatingCashToSales = 0.035
[decimal]$semiSalesOverhead = 0.013
[decimal]$softwareSalesOverhead = 0.048
[decimal]$sbcBase = 8.6
[decimal]$sbcBaseSales = 89.104
[decimal]$sbcSlope = 0.023
[decimal]$fixedResearch = 3.2
[decimal]$fixedResearchStep = 0.11
$tax = @(0.160,0.165,0.170,0.175,0.180,0.185,0.190,0.190,0.190,0.190)
$interest = @(0.047,0.048,0.049,0.050,0.051,0.051,0.052,0.052,0.052,0.052)
$stressInterest = @(0.047,0.052,0.059,0.062,0.060,0.057,0.055,0.053,0.052,0.052)
$taxSettlement = @(1.093,1.093,0,0,0,0,0,0,0,0)
$capitalTransition = @(0,0,0,0,0,0,0,([decimal]1/3),([decimal]2/3),1)
$smallOperatingCharges = @(0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35,0.35)
$defaultAdvances = @(0,0,0,0,0,0,0,0,0,0)
$networkGross = @(0.770,0.770,0.770,0.770,0.765,0.765,0.765,0.758,0.751,0.745)
$xpuGross = @(0.620,0.588,0.580,0.590,0.600,0.610,0.620,0.616,0.612,0.608)
$legacyGross = @(0.620,0.620,0.620,0.620,0.620,0.620,0.620,0.615,0.613,0.610)
$vcfGross = @(0.942,0.944,0.945,0.945,0.945,0.945,0.945,0.943,0.941,0.940)
$otherSoftwareGross = @(0.912,0.914,0.915,0.915,0.915,0.915,0.915,0.914,0.913,0.912)
$softwareResearch = @(0.072,0.071,0.070,0.070,0.070,0.070,0.070,0.071,0.072,0.073)
$rdSemiBase = @(0.030,0.029,0.030,0.032,0.034,0.036,0.037,0.039,0.041,0.043)
$capexBase = @(0.020,0.023,0.022,0.021,0.021,0.020,0.020,0.019,0.018,0.018)
$wcBase = @(0.085,0.094,0.096,0.092,0.088,0.084,0.080,0.079,0.078,0.077)
$xpuBase = @(80,130,164,178,186,192,198,204,210,216,222)
$networkBase = @(28,57,77,89,98,105,112,119,125,130,135)
$legacyBase = @(21,24,26,28,29,30,31,32,33,34,35)
$vcfBase = @(20,23,26,29,32,34,36,38,40,42,44)
$softwareBase = @(14.5,15.2,16,16.7,17.3,17.9,18.5,19.1,19.7,20.3,20.9)

$common = @{
   XPU=$xpuBase; Network=$networkBase; OtherSemi=$legacyBase; VCF=$vcfBase; OtherSoftware=$softwareBase
   XpuGross=$xpuGross; NetworkGross=$networkGross; LegacyGross=$legacyGross
   VcfGross=$vcfGross; OtherSoftwareGross=$otherSoftwareGross
   RDSemi=$rdSemiBase; RDSoftware=$softwareResearch; OperatingCharges=$smallOperatingCharges
   Capex=$capexBase; WC=$wcBase; CreditLoss=$defaultAdvances; Advances=$defaultAdvances
   Interest=$interest; AnthropicStakeRecovery=1
}
$cases = [ordered]@{
 A = @{
    Name='Renewed Designs'; Probability=[decimal]0.50; G=[decimal]0.032; R=[decimal]0.12; Overrides=@{}
 }
 B = @{
    Name='Ethernet Expansion'; Probability=[decimal]0.15; G=[decimal]0.035; R=[decimal]0.14
    Overrides=@{
      XPU=@(80,137,173,188,198,207,216,225,235,244,253)
      Network=@(32,90,117,146,172,193,212,230,246,258,270)
      NetworkGross=@(0.775,0.780,0.785,0.790,0.790,0.790,0.790,0.782,0.774,0.766)
      RDSemi=@(0.032,0.032,0.034,0.036,0.037,0.038,0.040,0.042,0.044,0.046)
      Capex=@(0.022,0.025,0.025,0.024,0.024,0.023,0.023,0.022,0.021,0.020)
      WC=@(0.085,0.090,0.090,0.086,0.084,0.081,0.078,0.075,0.074,0.073)
    }
 }
 C = @{
    Name='Design Displacement'; Probability=[decimal]0.15; G=[decimal]0.025; R=[decimal]0.12
    Overrides=@{
      XPU=@(77,113,125,118,107,101,97,96,97,99,101)
      Network=@(27,50,62,63,61,62,64,66,68,70,72)
      OtherSemi=@(21,24,26,26,26,26,27,28,29,30,31)
      XpuGross=@(0.609,0.565,0.548,0.530,0.525,0.530,0.545,0.542,0.539,0.536)
      NetworkGross=@(0.761,0.751,0.730,0.711,0.697,0.694,0.697,0.697,0.697,0.697)
      RDSemi=@(0.033,0.034,0.037,0.042,0.048,0.050,0.050,0.051,0.052,0.052)
      Capex=@(0.020,0.021,0.020,0.019,0.018,0.018,0.018,0.017,0.017,0.017)
      WC=@(0.091,0.102,0.103,0.101,0.099,0.095,0.090,0.088,0.086,0.085)
      OperatingCharges=@(0.35,0.35,0.55,0.80,0.70,0.55,0.45,0.4,0.35,0.35)
    }
 }
 D = @{
    Name='VMware Migration'; Probability=[decimal]0.10; G=[decimal]0.025; R=$null
    Overrides=@{
      VCF=@(19,19,18,16,14.5,13.5,12.8,12.4,12.2,12.2,12.3)
      VcfGross=@(0.924,0.915,0.902,0.883,0.864,0.851,0.847,0.844,0.842,0.840)
      RDSoftware=@(0.079,0.086,0.093,0.101,0.104,0.106,0.107,0.106,0.105,0.104)
      WC=@(0.095,0.104,0.110,0.108,0.104,0.100,0.096,0.094,0.092,0.090)
      OperatingCharges=@(0.4,0.5,0.7,0.85,0.65,0.55,0.45,0.4,0.35,0.35)
    }
 }
 E = @{
    Name='Lease Losses'; Probability=[decimal]0.08; G=[decimal]0.028; R=[decimal]0.12
    Overrides=@{
      XPU=@(73,94,104,111,130,150,167,177,184,190,196)
      Network=@(25,41,46,54,63,73,84,94,101,106,111)
      XpuGross=@(0.608,0.571,0.560,0.568,0.585,0.597,0.610,0.605,0.601,0.596)
      NetworkGross=@(0.760,0.752,0.746,0.748,0.752,0.759,0.763,0.755,0.748,0.741)
      RDSemi=@(0.032,0.033,0.038,0.040,0.042,0.042,0.042,0.043,0.044,0.045)
      Capex=@(0.022,0.022,0.020,0.018,0.018,0.019,0.020,0.020,0.019,0.018)
      WC=@(0.130,0.145,0.140,0.128,0.118,0.108,0.102,0.098,0.095,0.092)
      CreditLoss=@(0,8,7,4,1,0,0,0,0,0)
      Advances=@(3,8,6,-4,-6,-4,-3,0,0,0)
      OperatingCharges=@(0.35,0.9,1.0,0.75,0.55,0.45,0.4,0.35,0.35,0.35)
      Interest=$stressInterest; AnthropicStakeRecovery=[decimal]0.25
    }
 }
}
$restructuring = @{
    Name='Capital Restructuring'; Probability=[decimal]0.02; Period=2
    CashRecovery=8; SemiEBITDA=9; SemiSaleMultiple=4; SoftwareEBITDA=9; SoftwareSaleMultiple=5
    EmergencyRevolver=7.5; NetGuaranteeClaims=30; OtherContractClaims=8; AdminClaims=3
}
# Debt below includes financing lease claims within the reported debt carrying amount.
# The valuation presentation shows FY2025 and TTM returns.
$history = [ordered]@{
 FY2024=@{ Equity=67.678; Debt=67.566; Cash=9.348; InterestPayable=0.535; EBIT=13.463 }
 FY2025=@{ Equity=81.292; Debt=65.136; Cash=16.178; InterestPayable=0.620; EBIT=25.484 }
 TTM=@{ Equity=99.690; Debt=59.419; Cash=23.975; InterestPayable=0.622; EBIT=42.814 }
}
$aug2025 = @{ Equity=73.277; Debt=64.229; Cash=10.718; InterestPayable=0.644 }
$guideFY26 = @{ NineMonthSemi=48.363; NineMonthSoftware=22.726; Q4Software=8.7; Q4AI=21.7; FullYearAI=58 }
$historicalTax = [ordered]@{
  FY2025=@{ Pretax=22.729; Provision=-0.397; CashTax=2.589 }
  TTM=@{ Pretax=40.469; Provision=2.204; CashTax=2.983 }
  Q3FY2026=@{ Pretax=15.275; Provision=2.187; CashTax=0.347 }
}
[decimal]$ttmInterest = 3.116
[decimal]$ttmDebtExtinguishment = 0.181

