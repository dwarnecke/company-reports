$ErrorActionPreference = 'Stop'
# USD billions, billions of shares or jobs, millions of seats; rate inputs as decimals.
$cfg = [ordered]@{
    Date = [datetime]'2026-12-04'
    Treasury = [decimal]0.0508
    ERP = [decimal]0.0462
    G = [decimal]0.035
    SeptemberCash = [decimal]131.845
    IPOAndPlacementNet = [decimal]117
    RSUWithholding = [decimal]4.281
    MinimumCash = [decimal]5
    EconomicDiluted = [decimal]18.345206565
    OptionStrikeProceeds = [decimal]5.16333723663
    FederalTax = [decimal]0.21
    OtherTax = [decimal]0.025
    MinimumCashTaxToSales = [decimal]0.002
    NOL = [decimal]8.2
    Credits = [decimal]0.656
    NOLTaxableLimit = [decimal]0.80
    DiscountPartner = [decimal]0.12
    Shock = [decimal]0.27
    Depreciation = [decimal]0.20
    RunoffYear = 7
    LeaseDebtRate = [decimal]0.066
    CostPerEquivalentTokenUnit = [decimal]0.50
    SeatServingCost = [decimal]0.075
    SepAR = [decimal]7.892
    SepCurrentPrepay = [decimal]1.233
    SepOperatingPayables = [decimal]5.313
    SepDeferred = [decimal]1.971
    SepPPE = [decimal]3.061
    SepGoodwillIntangiblesAndOtherOperating = [decimal]1.373
    SepOperatingROU = [decimal]2.839
    SepOperatingLeaseLiability = [decimal]2.810
    SepFinanceLeaseDebt = [decimal]1.674
    Q4CapexBeforeCutoff = [decimal]5.5
    Q4DABeforeCutoff = [decimal]0.45
    Q4OtherBeforeCutoff = [decimal]2.2
    Q4CashOperatingMargin = [decimal]-0.08
    Q4CashTax = [decimal]0.12
    Q4ARChange = [decimal]0.70
    Q4PrepayChange = [decimal]0.30
    Q4APChange = [decimal]1.20
    Q4DefChange = [decimal]0.30
    Q4Jobs = [decimal]2.60
    Q4Rate = [decimal]7.15
    Q4Channel = [decimal]0.45
    Q4Seats = [decimal]38
    Q4SeatQuarterYield = [decimal]0.110
    TrainingScale = [decimal]1
    ServingScale = [decimal]1
    NonCancelableShare = [decimal]1
    MatureCapexScale = [decimal]1
    WorkflowVolumeAB = [decimal]1
    YieldAB = [decimal]1
    PartnerTakeRate = [decimal]0.25
    SBCMatureShift = [decimal]0
    WCShift = [decimal]0
    OptionTreatAtYears = 2
}
$raw = [ordered]@{
A = @{
    Name='Workflow Ownership'; Probability=[decimal]0.30; CostOfDebt=[decimal]0.073
    FY27=[decimal[]]@(14.5,7.5,0.40,53,0.44)
    Jobs=[decimal[]]@(22,0,22,34,46,57,68,75,79)
    Yield=[decimal[]]@(7.3,0,7.02,6.90,6.75,6.5,6.2,6.0,5.90)
    Partner=[decimal[]]@(.40,0,.39,.36,.34,.32,.30,.28,.27)
    Seats=[decimal[]]@(68,0,70,100,126,152,180,207,221)
    SeatYield=[decimal[]]@(.45,0,.44,.43,.43,.43,.43,.43,.43)
    Cohorts=[decimal[]]@(600,850,800,1200,1450,1700,1900,2075,2200,2300)
    Train=[decimal[]]@(.34,.30,.29,.27,.265,.245,.235,.225,.212,.20)
    UnitServe=[decimal[]]@(1.43,1.36,1.32,1.28,1.24,1.20,1.18,1.16,1.15,1.14)
    Payroll=[decimal[]]@(.058,.060,.062,.060,.061,.060,.060,.059,.059,.059)
    SBC=[decimal[]]@(.10,.092,.093,.082,.075,.068,.064,.061,.058,.055)
    OtherCost=[decimal[]]@(.128,.114,.112,.103,.098,.094,.089,.085,.082,.080)
    Capex=[decimal[]]@(21,30,36,36,48,62,75,87,93,96)
    OtherInvestment=[decimal[]]@(4.2,5.0,4,4,3.9,4,4,4,4,4)
}
B = @{
    Name='Channel Leadership'; Probability=[decimal]0.30; CostOfDebt=[decimal]0.076
    FY27=[decimal[]]@(13.5,7.3,.52,50,.44)
    Jobs=[decimal[]]@(20,0,19.5,26,32,39,45,50,53)
    Yield=[decimal[]]@(7,0,6.8,6.7,6.6,6.4,6.25,6.05,5.98)
    Partner=[decimal[]]@(.63,0,.65,.67,.68,.69,.70,.70,.70)
    Seats=[decimal[]]@(59,0,59,66,73,82,96,106,113)
    SeatYield=[decimal[]]@(.445,0,.44,.435,.435,.435,.435,.435,.435)
    Cohorts=[decimal[]]@(575,780,730,1050,1200,1400,1575,1700,1850,1950)
    Train=[decimal[]]@(.35,.32,.31,.30,.28,.26,.245,.23,.215,.20)
    UnitServe=[decimal[]]@(1.40,1.34,1.29,1.24,1.20,1.16,1.12,1.08,1.05,1.03)
    Payroll=[decimal[]]@(.056,.057,.06,.057,.056,.055,.054,.054,.053,.053)
    SBC=[decimal[]]@(.10,.092,.095,.084,.078,.072,.066,.062,.059,.056)
    OtherCost=[decimal[]]@(.122,.110,.108,.100,.095,.091,.087,.084,.080,.078)
    Capex=[decimal[]]@(20,29,34,32,38,46,54,58,59,60)
    OtherInvestment=[decimal[]]@(4.1,4.7,3.4,3.3,3,3,3,3,3,3)
}
C = @{
    Name='Portable Intelligence'; Probability=[decimal]0.20; CostOfDebt=[decimal]0.086
    FY27=[decimal[]]@(12.8,6.6,.53,48,.43)
    Jobs=[decimal[]]@(17,0,16,21,26,32,38,42,45)
    Yield=[decimal[]]@(5.8,0,4.77,4.0,3.62,3.32,3.03,2.86,2.78)
    Partner=[decimal[]]@(.64,0,.65,.68,.70,.71,.72,.73,.74)
    Seats=[decimal[]]@(49,0,47,45,48,49,52,55,57)
    SeatYield=[decimal[]]@(.42,0,.403,.39,.365,.36,.355,.345,.34)
    Cohorts=[decimal[]]@(560,660,600,800,900,1050,1220,1370,1510,1600)
    Train=[decimal[]]@(.34,.29,.22,.19,.17,.16,.155,.15,.145,.14)
    UnitServe=[decimal[]]@(1.36,1.24,1.13,1.02,.91,.81,.71,.63,.58,.55)
    Payroll=[decimal[]]@(.06,.064,.069,.064,.061,.059,.058,.057,.056,.056)
    SBC=[decimal[]]@(.10,.093,.096,.084,.069,.058,.052,.048,.046,.044)
    OtherCost=[decimal[]]@(.124,.116,.113,.105,.100,.095,.091,.086,.083,.080)
    Capex=[decimal[]]@(19,27,23,19,16,17,19,21,22,23)
    OtherInvestment=[decimal[]]@(3.9,4,2.4,1.6,1.3,1.3,1.2,1.2,1.2,1.2)
}
D = @{
    Name='Frontier Restrictions'; Probability=[decimal]0.10; CostOfDebt=[decimal]0.083
    FY27=[decimal[]]@(11.8,6.9,.47,43,.43)
    Jobs=[decimal[]]@(14,0,13,14.4,17,20,24,26.8,28.2)
    Yield=[decimal[]]@(6.9,0,6.55,6.55,6.35,6.15,6.0,5.9,5.85)
    Partner=[decimal[]]@(.52,0,.53,.54,.55,.55,.56,.56,.56)
    Seats=[decimal[]]@(45,0,43,42,47,53,60,66,70)
    SeatYield=[decimal[]]@(.43,0,.427,.42,.42,.42,.42,.42,.42)
    Cohorts=[decimal[]]@(500,600,540,720,790,900,1020,1130,1250,1320)
    Train=[decimal[]]@(.34,.29,.26,.245,.23,.215,.205,.195,.185,.18)
    UnitServe=[decimal[]]@(1.52,1.45,1.39,1.33,1.25,1.18,1.12,1.08,1.05,1.03)
    Payroll=[decimal[]]@(.070,.073,.081,.079,.075,.073,.071,.070,.069,.069)
    SBC=[decimal[]]@(.10,.095,.097,.091,.083,.077,.071,.067,.063,.061)
    OtherCost=[decimal[]]@(.155,.155,.146,.135,.128,.121,.114,.107,.100,.096)
    Capex=[decimal[]]@(19,25,22,20,20,23,26,28,30,31)
    OtherInvestment=[decimal[]]@(4.2,4.7,4,3.7,3,2.8,2.7,2.6,2.6,2.6)
}
E = @{
    Name='Capacity Shortfall'; Probability=[decimal]0.05; CostOfDebt=[decimal]0.089
    FY27=[decimal[]]@(11.5,7.15,.55,43,.43)
    Jobs=[decimal[]]@(15,0,14,16,20,24,29,32,34)
    Yield=[decimal[]]@(7,0,6.9,6.72,6.6,6.45,6.3,6.18,6.1)
    Partner=[decimal[]]@(.60,0,.60,.59,.60,.60,.61,.61,.61)
    Seats=[decimal[]]@(48,0,43,46,52,58,64,69,72)
    SeatYield=[decimal[]]@(.425,0,.443,.43,.43,.43,.43,.43,.43)
    Cohorts=[decimal[]]@(500,620,560,735,835,950,1060,1220,1330,1420)
    Train=[decimal[]]@(.34,.30,.28,.27,.265,.25,.235,.22,.214,.205)
    UnitServe=[decimal[]]@(1.73,1.68,1.61,1.57,1.49,1.40,1.33,1.28,1.25,1.20)
    Payroll=[decimal[]]@(.065,.069,.077,.075,.072,.065,.064,.063,.062,.061)
    SBC=[decimal[]]@(.10,.094,.096,.088,.081,.073,.068,.064,.060,.058)
    OtherCost=[decimal[]]@(.139,.133,.132,.127,.117,.107,.099,.095,.090,.086)
    Capex=[decimal[]]@(17,21,23,24,29,34,38,41,42,41)
    OtherInvestment=[decimal[]]@(4.2,4.9,4.7,4.2,3.7,3.4,3.2,3,2.9,2.9)
}
}
# Operating portion of commenced pay-or-use commitments. Caps are assumptions, not individual contract disclosures.
$computeFloor = @{
    A=[decimal[]]@(55,70,86,101,96,84,74,66,62,57)
    B=[decimal[]]@(55,70,86,101,96,84,74,66,62,57)
    C=[decimal[]]@(55,69,83,87,70,56,48,44,39,38)
    D=[decimal[]]@(55,68,81,85,73,63,52,47,43,40)
    E=[decimal[]]@(52,62,73,81,78,71,66,60,53,50)
}
# Customer and supplier terms relative to sales. Receivable/accrual days use total revenue as a denominator.
$capitalTerms = @{
    A=[decimal[]]@(41,10,34,17,31,4,42,19)
    B=[decimal[]]@(42,11,38,15,38,6,49,17)
    C=[decimal[]]@(45,12,36,14,40,5,48,13)
    D=[decimal[]]@(42,14,35,14,41,7,49,15)
    E=[decimal[]]@(46,16,38,15,39,7,49,15)
}
$default = [ordered]@{Probability=[decimal]0.05; Horizon=4; Cash=[decimal]12; Collections=[decimal]7; EquipmentAndTransferableIP=[decimal]11; Secured=[decimal]16; Notes=[decimal]5.5903; NetLeaseAndVendorClaims=[decimal]38; CaseCost=[decimal]4}
# Initial evidence-bounded candidates, tested one at a time before key research.
$ranges = [ordered]@{
    YieldAB = [decimal[]]@(.82,1.12)
    WorkflowVolumeAB = [decimal[]]@(.80,1.16)
    TrainingScale = [decimal[]]@(.84,1.22)
    ServingScale = [decimal[]]@(.80,1.27)
    PartnerTakeRate = [decimal[]]@(.18,.35)
    G = [decimal[]]@(.027,.040)
    MatureCapexScale = [decimal[]]@(.85,1.18)
    NonCancelableShare = [decimal[]]@(.85,1.11)
    SBCMatureShift = [decimal[]]@(-.018,.020)
    WCShift = [decimal[]]@(-.025,.035)
    OtherTax = [decimal[]]@(.01,.04)
    NOL = [decimal[]]@(0,13)
    Shock = [decimal[]]@(.20,.36)
    EconomicDiluted = [decimal[]]@(16.244088959,18.345206565)
}


