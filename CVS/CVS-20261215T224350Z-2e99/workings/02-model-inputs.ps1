# USD billions, billions of scripts/shares, millions of members/visits.
$treasury = [decimal]'0.0484'
$erp = [decimal]'0.0462'
$baseRate = $treasury + $erp
$shares = [decimal]'1.288474188'
$openingDebt = [decimal]'60.680'
$filedEquity = [decimal]'80.689'
$retirementClaim = [decimal]'0.338'
$cashParent = [decimal]'5.9'
$cashTotal = [decimal]'11.738'
$quarterCfo = [decimal]'16.0' - [decimal]'15.318'
$quarterCapex = [decimal]'3.20' - [decimal]'2.357'
$novDividend = [decimal]'0.665' * [decimal]'1.279474188'
$capitalizedDividendPayable = $novDividend
$lastQ4Days = [decimal]16/92
$elapsedQ4 = 1 - $lastQ4Days

# FY26 guide floor rounded into a calendar anchor. Sub-business amount allocations
# below are estimates constrained by the reported segment and nine-month totals.
$anchor = [ordered]@{
    Benefits = [decimal]146
    Services = [decimal]'206.6'
    Retail = [decimal]138
    Corp = [decimal]'0.65'
    Eliminations = [decimal]'70.25'
    Revenue = [decimal]421
    BenefitsAdj = [decimal]'5.4'
    ServicesAdj = [decimal]'7.25'
    RetailAdj = [decimal]'6.5'
    CorpAdj = [decimal]'-2.1'
    Dep = [decimal]'2.85'
    Amort = [decimal]'1.75'
    SBC = [decimal]'0.83'
    Capex = [decimal]'3.20'
    Interest = [decimal]'3.08'
}
$reported9M = [ordered]@{
    Benefits=110.364; Services=153.996; Retail=101.303; Corp=0.478; Eliminations=51.220
    Revenue=314.921; BenefitsAdj=6.379; ServicesAdj=5.328; RetailAdj=4.307; CorpAdj=-1.513
    Dep=2.075; Amort=1.298; SBC=0.610; Capex=2.357; Interest=2.278
}

$balance = @{
    Receivables=42.073; Inventory=18.240; TradePayable=17.875; PharmacyPayable=26.296
    CarePayable=16.858; InsuranceCurrent=0.904; InsuranceLong=4.231
    OtherCurrentAsset=4.192; OtherCurrentLiab=25.787
    Portfolio=37.215; Fixed=13.322; Intangibles=24.224; Goodwill=85.478
    LeaseAsset=14.226; LeaseLiab=14.617
    OtherLTAsset=7.367; OtherLTLiab=6.272; DeferredTax=3.866
}
$market = @{ S1=@(530,680); S2=@(575,800); S3=@(465,550); S4=@(515,645); S5=@(485,590) }

# Benefit premiums total $136bn in both calibrations. The final calibration uses
# the investor-day Medicaid revenue benchmark and explicitly models Medigap.
$premiumMix = @{
    Checkpoint=@{MA=78; PDP=20; Medicaid=13; Commercial=25; Supplement=0}
    Final=@{MA=78; PDP=11; Medicaid=19; Commercial=25; Supplement=3}
}

# Every range is run independently. Units for rates are decimal fractions.
# Checkpoint is the pre-research value. Final only changes after source review.
$assumptions = [ordered]@{
    MBR =          @{Checkpoint='0.894';   Final='0.894';   Low='0.882';  High='0.902'}
    PbmUnit =      @{Checkpoint='5.55';    Final='5.45';    Low='4.55';   High='6.45'}
    RetailUnit =   @{Checkpoint='11.55';   Final='11.55';   Low='10.85';  High='12.65'}
    Admin =        @{Checkpoint='0.105';   Final='0.105';   Low='0.100';  High='0.113'}
    Specialty =    @{Checkpoint='0.053';   Final='0.053';   Low='0.036';  High='0.069'}
    DrugPrice =    @{Checkpoint='0.035';   Final='0.035';   Low='0.022';  High='0.048'}
    ContractFills =@{Checkpoint='1.00';    Final='1.00';    Low='0.93';   High='1.09'}
    TerminalG =    @{Checkpoint='0.035';   Final='0.035';   Low='0.0275'; High='0.042'}
    Capex =        @{Checkpoint='0.0078';  Final='0.0078';  Low='0.0068'; High='0.0092'}
    Dep =          @{Checkpoint='0.0070';  Final='0.0070';  Low='0.0064'; High='0.0076'}
    RegCapital =   @{Checkpoint='0.140';   Final='0.140';   Low='0.100';  High='0.175'}
    DaysAR =       @{Checkpoint='36.5';    Final='36.5';    Low='34.0';   High='38.5'}
    Tax =          @{Checkpoint='0.248';   Final='0.248';   Low='0.237';  High='0.260'}
    CarryCash =    @{Checkpoint='0.22';    Final='0.22';    Low='0.00';   High='0.45'}
    Refi =         @{Checkpoint='0.058';   Final='0.058';   Low='0.052';  High='0.067'}
    Standalone =   @{Checkpoint='0.55';    Final='0.55';    Low='0.20';   High='0.95'}
    Transition =   @{Checkpoint='1.40';    Final='1.40';    Low='0.75';   High='2.30'}
    Liquidity =    @{Checkpoint='4.0';     Final='4.0';     Low='3.0';    High='5.5'}
    Reversal =     @{Checkpoint='0.65';    Final='0.65';    Low='0.20';   High='1.45'}
    CareMBR =      @{Checkpoint='0.900';   Final='0.900';   Low='0.865';  High='0.940'}
    MAMembership = @{Checkpoint='1.00';    Final='1.00';    Low='0.90';   High='1.08'}
    PremiumTrend = @{Checkpoint='0.000';   Final='0.000';   Low='-0.008'; High='0.007'}
    PortfolioYield=@{Checkpoint='0.059';   Final='0.059';   Low='0.049';  High='0.064'}
    StoreCosts =   @{Checkpoint='1.000';   Final='1.000';   Low='0.980';  High='1.019'}
    PBMService =   @{Checkpoint='1.55';    Final='1.55';    Low='1.34';   High='1.81'}
    CareVolume =   @{Checkpoint='1.00';    Final='1.00';    Low='0.86';   High='1.12'}
    S3Gross =      @{Checkpoint='0.13';    Final='0.13';    Low='0.06';   High='0.22'}
}

# Unit trajectories are years 1, 5, 10. Year 9 is computed to land softly in year 10.
# MA/PDP/Medicaid/commercial/ASC lives are in millions. Pharmacy/PBM scripts in billions.
$cases = @(
    @{Id='S1'; Name='Orderly Separation'; P='0.40'; MA=@(4.34,4.80,5.30); PDP=@(3.84,3.72,3.60); Medicaid=@(1.94,1.82,1.70); Commercial=@(2.59,2.72,2.90); ASC=@(16.45,17.50,18.80); Claims=@(1.96,2.12,2.35); Fills=@(1.934,2.055,2.20); Care=@(0.51,0.60,0.70); Assess=@(3.75,4.2,4.9); MbrShift=0; PbmFactor=0.91; RetailFactor=0.96; DebtAdd=0; CapexAdd=0.0; SpecialtyAdd=0.0; ElimEnd=0.55}
    @{Id='S2'; Name='Open Network Wins'; P='0.15'; MA=@(4.34,5.15,6.00); PDP=@(3.84,3.78,3.80); Medicaid=@(1.94,1.87,1.78); Commercial=@(2.59,2.80,3.10); ASC=@(16.45,18.35,20.25); Claims=@(1.96,2.30,2.65); Fills=@(1.934,2.25,2.65); Care=@(0.51,0.65,0.83); Assess=@(3.75,4.6,5.5); MbrShift=-0.003; PbmFactor=0.98; RetailFactor=1.03; DebtAdd=0; CapexAdd=0.0006; SpecialtyAdd=0.006; ElimEnd=0.52}
    @{Id='S3'; Name='PBM Unbundling'; P='0.20'; MA=@(4.34,4.70,5.00); PDP=@(3.84,3.63,3.36); Medicaid=@(1.94,1.80,1.67); Commercial=@(2.59,2.65,2.75); ASC=@(16.45,17.20,18.30); Claims=@(1.96,1.61,1.35); Fills=@(1.934,1.82,1.75); Care=@(0.51,0.55,0.64); Assess=@(3.75,4.0,4.7); MbrShift=0.002; PbmFactor=0.60; RetailFactor=0.91; DebtAdd=0.010; CapexAdd=-0.0005; SpecialtyAdd=-0.008; ElimEnd=0.54}
    @{Id='S4'; Name='Separation Abandoned'; P='0.08'; MA=@(4.34,4.72,5.10); PDP=@(3.84,3.67,3.49); Medicaid=@(1.94,1.81,1.69); Commercial=@(2.59,2.66,2.85); ASC=@(16.45,17.40,18.55); Claims=@(1.96,2.07,2.25); Fills=@(1.934,2.035,2.15); Care=@(0.51,0.59,0.68); Assess=@(3.75,4.1,4.8); MbrShift=0.001; PbmFactor=0.93; RetailFactor=0.95; DebtAdd=-0.002; CapexAdd=-0.0002; SpecialtyAdd=-0.002; ElimEnd=0.56}
    @{Id='S5'; Name='Medicare Retrenchment'; P='0.15'; MA=@(4.34,3.68,3.10); PDP=@(3.84,3.47,3.27); Medicaid=@(1.94,1.76,1.64); Commercial=@(2.59,2.66,2.82); ASC=@(16.45,17.55,18.80); Claims=@(1.96,2.06,2.25); Fills=@(1.934,2.055,2.20); Care=@(0.51,0.48,0.44); Assess=@(3.75,3.55,3.35); MbrShift=0.014; PbmFactor=0.90; RetailFactor=0.96; DebtAdd=0.006; CapexAdd=-0.00015; SpecialtyAdd=-0.002; ElimEnd=0.53}
)

# FY22–25 total consolidated equity and debt as filed. TTM September uses
# FY25/Sep26 average capital as a practical trailing proxy.
$historicalDebt = @(52.257,61.610,66.270,64.570,60.680)
$historicalEquity = @(71.769,76.636,75.730,75.382,80.689)
$historicalOpexIncome = @(13.743,8.516,4.660,15.061)
$historicalAdjIncome = @(17.534,11.976,14.443,17.098)

# S6 is pre-distribution compound distress. Sale proceeds are the going-concern
# proceeds after transferred ordinary operating obligations. No reserve cash release.
$recovery = @{ P='0.02'; Period=2; EBITDA=14.0; Multiple=3.75; Costs=2.50; OldDebt=60.680; OldRetirement=0.338 }
