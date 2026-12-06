# USD billions unless otherwise indicated. See 02-model-test-plan.md and final report.
$treasury = [decimal]0.0508
$premium = [decimal]0.0462
$valuationDate = [datetime]'2026-12-04'
$sharesBillions = [decimal]1.20231492
$probabilities = [ordered]@{ A=[decimal]0.45; B=[decimal]0.30; C=[decimal]0.15; D=[decimal]0.09; E=[decimal]0.01 }
$base = @{
    Growth=[decimal]0.03; TerminalMoatA=[decimal]0.126; TerminalMoatC=[decimal]0.137
    SpotPrice=[decimal]0; LateVolume=[decimal]1; LateWafer=[decimal]0
    Renewal=[decimal]0; Trough=[decimal]1; EnterpriseMix=[decimal]0
    Product=[decimal]1; Fixed=[decimal]1; Corporate=[decimal]1
    CashTax=[decimal]0.19; TaxLoss=[decimal]0.10; TaxCredits=[decimal]0.025
    Capex=[decimal]1; DA=[decimal]1; WCDays=[decimal]0
    OpCash=[decimal]2; StubNetCash=[decimal]0; NanyaRealization=[decimal]1
    JVAlternate=[decimal]1; DistressProceeds=[decimal]1
}
$ranges = [ordered]@{
    SpotPrice=@(-11,7); LateVolume=@(0.78,1.16); LateWafer=@(-4,7)
    Renewal=@(-10,6); Trough=@(0.72,1.21); EnterpriseMix=@(-0.12,0.08)
    Product=@(0.74,1.38); Fixed=@(0.81,1.32); Corporate=@(0.88,1.24)
    CashTax=@(0.15,0.25); TaxLoss=@(0,0.3); TaxCredits=@(0,0.095); Capex=@(0.75,1.32)
    DA=@(0.7,1.5); WCDays=@(-15,21); Growth=@(0.0225,0.0375)
    TerminalMoatA=@(0.097,0.16); TerminalMoatC=@(0.097,0.18)
    OpCash=@(1.3,2.8); StubNetCash=@(-1.25,4.5); NanyaRealization=@(0.5,1.1)
    JVAlternate=@(0.6,1.3); DistressProceeds=@(0.65,1.4)
}
$opening = @{
    Cash=[decimal]5.136; TimeDeposits=[decimal]0.070; DivestitureReceivable=[decimal]0.103
    RefundableReserve=[decimal]1.597; NanyaMark=[decimal]2.289; NanyaCost=[decimal]0.970
    NanyaGainsTax=[decimal]0.21; Debt=[decimal]0; DebtCoupon=[decimal]0.06
    AR=[decimal]6.585; Inventory=[decimal]3.016; TradeAP=[decimal]1.285
    Accruals=[decimal]0.753; ContractLiability=[decimal]1.529; OtherCurrent=[decimal]0.330
    PPENet=[decimal]0.705; JVCapital=[decimal]0.827; SiteAdvances=[decimal]0.835
    StrategicOperating=[decimal]0.168; Goodwill=[decimal]4.995
    LeaseAsset=[decimal]0.192; LeaseLiability=[decimal]0.201
    CurrentTaxPayable=[decimal]1.516; NonCurrentTaxPayable=[decimal]0.431
}
$periodRows = @'
ID,P,DcUnits,EdgeBuild,ConsUnits,DcPrice,EdgePrice,ConsPrice,Wafer,Fixed,RD,SG,SBC,Capex,DA,Other,ARDays,InvDays,APDays,Contract
A,2,3.30,385,43.75,148,105,100,24,2.85,1.65,.95,.40,2.15,.22,.28,53,141,72,.043
A,3,3.76,400,51.43,132,95,98,22,2.85,1.80,1.00,.44,2.65,.30,.28,52,132,70,.045
A,4,4.49,461,60,109,77,88,21,2.75,1.95,1.04,.49,3.25,.43,.25,53,117,67,.046
A,5,4.79,567,80,94,62,78,20,2.85,2.10,1.10,.52,3.80,.53,.21,54,111,66,.046
A,6,4.98,540,84,91,59,71,19,3.00,2.17,1.20,.55,4.15,.65,.16,53,108,65,.048
A,7,4.98,529,83.33,79,53,62,20,3.45,2.24,1.22,.61,4.00,.75,.16,54,135,67,.047
A,8,4.85,563,76.67,82,54,67,18.5,3.40,2.40,1.30,.66,5.00,.83,.15,54,113,66,.049
A,9,4.75,576,86.15,80,54,55,17.7,3.40,2.48,1.34,.69,5.15,.96,.15,53,111,65,.049
A,10,4.63,577.33,82.86,78,51,54,17,4.15,2.57,1.40,.73,5.30,1.10,.15,53,110,65,.050
B,2,2.79,364,50,106,88,92,29,3.34,1.59,.89,.36,1.75,.22,.26,56,162,73,.037
B,3,2.89,347,57.14,95,73,82,26,3.00,1.60,.86,.37,1.65,.28,.24,55,148,70,.025
B,4,3.09,440,67.50,79,58,65,23,2.73,1.65,.92,.40,1.86,.36,.17,56,131,67,.011
B,5,3.46,475,84.44,70,51,60,21,2.62,1.70,.95,.43,2.10,.46,.14,56,122,65,.008
B,6,3.70,479,76,66,50,54,20,2.63,1.74,.97,.45,2.35,.55,.10,57,115,64,.008
B,7,3.58,484,74.07,56,42,49,20,3.05,1.78,1.00,.47,2.12,.61,.13,57,145,65,.008
B,8,3.56,521,73.33,60,45,50,17.7,2.72,1.81,1.08,.50,2.78,.70,.10,57,120,64,.008
B,9,3.49,541,73.85,59,42,45,17.2,2.70,1.86,1.11,.52,2.88,.77,.10,57,119,64,.008
B,10,3.44,533,71.43,57,40,43,17,3.15,1.90,1.15,.54,3.00,.83,.10,57,118,64,.008
C,2,4.21,407,50,146,107,96,23,2.90,1.80,1.04,.44,2.55,.25,.35,53,132,71,.048
C,3,5.37,403,57.14,143,100,100,21,3.10,2.05,1.19,.51,3.38,.40,.44,53,122,69,.050
C,4,6.65,451,62.50,122,79,90,20,3.30,2.34,1.34,.57,4.45,.53,.40,52,112,67,.052
C,5,7.65,611,91.11,108,59,57,19,3.55,2.60,1.49,.63,5.48,.70,.34,52,104,65,.054
C,6,7.89,628,92,105,57,56,18,3.80,2.83,1.58,.73,6.20,.87,.28,51,102,64,.055
C,7,7.78,632,90.74,89,49,50,19,4.27,3.00,1.70,.80,5.94,1.04,.26,52,123,66,.054
C,8,7.57,675,93.33,91,53,51,17.6,4.30,3.12,1.82,.87,6.75,1.19,.24,52,103,65,.056
C,9,7.39,689,90.77,87,48,48,16.5,4.50,3.25,1.92,.91,7.15,1.36,.23,52,101,64,.056
C,10,7.32,713,92.86,84,45,41,16,5.45,3.39,2.05,.98,7.50,1.52,.21,52,100,64,.056
D,5,4.69,557,77.78,89,60,82,20,2.90,2.02,1.12,.52,3.35,.53,.23,55,116,66,.040
D,6,4.52,563,80,88,58,70,20,3.15,2.06,1.15,.55,3.50,.62,.30,55,118,66,.034
D,7,4.43,540,81.48,77,52,59,21,3.58,2.04,1.19,.58,3.75,.73,.70,56,144,66,.025
D,8,3.50,480,71.67,78,54,58,23,3.86,2.05,1.27,.60,3.10,.79,1.00,57,153,64,.016
D,9,1.84,272,47.69,57,43,35,29,1.40,1.43,.78,.45,2.00,.75,1.50,60,174,58,.005
D,10,1.78,259,48.57,55,43,38,27,1.18,1.33,.73,.40,.82,.73,.08,59,126,58,.006
'@ | ConvertFrom-Csv
$quarterRows = @'
ID,Q,DcEb,EdgeEb,ConsEb,DcPrice,EdgePrice,ConsPrice,Wafer,Fixed,RD,SG,SBC
All,1,20,24,2,280,262.5,250,16,.7784,.370,.170,.171
A,2,21,23,2.2,280,260,235,18,.65,.40,.20,.14
A,3,23,21,2.2,247,223,200,20,.65,.42,.21,.14
A,4,24,20,2.3,205,190,185,22,.65,.44,.23,.15
A,5,25,20,2.4,181,172,175,23,.68,.46,.25,.15
B,2,21,23,2.2,280,249,224,18,.65,.40,.20,.14
B,3,22,21,2.2,224,208,185,21,.68,.41,.20,.13
B,4,22,21,2.2,185,170,165,24,.71,.42,.21,.13
B,5,22,20,2.2,164,153,150,25,.75,.43,.22,.13
C,2,22,23,2.2,280,261,240,18,.66,.41,.22,.15
C,3,25,23,2.2,260,217,190,20,.67,.45,.23,.15
C,4,27,22,2.3,225,195,188,21,.70,.48,.25,.16
C,5,29,22,2.3,201,181,169,22,.73,.51,.27,.17
'@ | ConvertFrom-Csv
$dcCapacity = @(0,34,38,43,48,54,60,68,75,82)
$edgeCapacity = @(0,.37,.43,.50,.55,.59,.62,.65,.69,.72)
$consCapacity = @(0,.32,.35,.40,.45,.50,.54,.60,.65,.70)
$edgeAttach = [decimal]0.75
$dcBackEnd = @(0,16,14,13,12,11,10,10,9.5,9)
$edgeBackEnd = @(0,8,7,6,5,5,4.5,4.5,4,4)
$consBackEnd = @(0,7.5,6.5,6,5,5,4.5,4,4,4)
$lateRamp = @(0,0,.12,.27,.45,.59,.68,.82,.93,1)
$troughRamp = @(0,1,.55,.2,0,0,.15,0,0,0)
$taxPath = @(.143,.154,.163,.173,.183,.19,.19,.19,.19,.19)
$firstCapex = @{ A=[decimal]2.35; B=[decimal]2.05; C=[decimal]2.62; D=[decimal]2.35 }
$preFade = @{ A=8; B=8; C=8; D=9 }
$recovery = @{
    Year=4; Cash=[decimal]0.75; AR=[decimal]4; ARRate=[decimal]0.65
    Inventory=[decimal]2; InventoryRate=[decimal]0.30
    ToolAssets=[decimal]1.5; ToolRate=[decimal]0.20; NanyaRate=[decimal]0.55
    Other=[decimal]0.15; TradeAndAccruals=[decimal]2; Guarantee=[decimal]0.838
    Deposit=[decimal]1.597; Revolver=[decimal]1.5; PriorityClaims=[decimal]1.7
}
