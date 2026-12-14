# USD millions unless marked otherwise. Population arrays are thousands of paid patient-years.
# Fiscal years 2027 through 2036. All forward operating inputs here are mid-case judgments.
$treasury = 0.0493d
$erp = 0.0462d
$valuationDate = [datetime]'2026-12-11'
$g = 0.025d
$cashSep = 1883.907d
$cashDec = 1680d
$cashMinimum = 150d
$freelyTradableSharesHeld = 1.879d
$openingNote2028 = 575d
$openingNote2030 = 770d
$openingMortgage = 8.4d
$bookDebt = 569.974d + 754.289d + $openingMortgage
$bookCommon = 393.640d
$basicShares = 166.545100d
$employeeAndOtherShares = 9.715393d
$openingNol = 1206.5d
$openingCredits = 285.5d
$cashTaxFloor = 5d
$openingRoyaltyCapRemaining = 550d - 178d
$openingAr = 88.340d
$openingInventory = 73.366d
$openingPrepaid = 303.397d
$openingOperatingCurrentLiab = 238.824d
$openingDeferred = 118.958d
$openingPpe = 162.059d
$leaseAssets = 228.035d
$leaseLiabs = 262.477d
$fixedOtherAssets = 96.391d
$operatingNote = $openingNote2028 + $openingNote2030 + $openingMortgage

$assumptions = [ordered]@{
    LipidVolume = 1.00d
    LipidNet = 1.00d
    HaeVolume = 1.00d
    HaeNet = 1.125d
    RAndD = 1.08d
    CommercialFloor = 1.00d
    Manufacturing = 1.00d
    ReplacementRoyalties = 1.00d
    MilestoneFlow = 1.00d
    SpanSpinraza = 1.00d
    AngelmanVolume = 1.00d
    AlzheimerRate = 0.10d
    Capex = 1.00d
    Inventory = 0.50d
    NOL = 1.00d
    TransitionReinvestment = .85d
    RefiSpread = 0.00d
    Growth = $g
    Assets = $cashDec
}

# December quarter in USD m, prior to time apportionment. The Hibsago approval
# milestone was earned in October and deliberately omitted from the remaining P1 stub.
$q4 = [ordered]@{ Lipid=9d; Dawn=35.8d; Zan=5d; Angel=0d; Spin=45d; Wain=7d; Hib=1d; Neuro=0d; OtherRoyalty=4d; Supply=7d; License=35d; Reimburse=3d; CostOfGoods=8d; Rd=198d; Sga=154d; Sbc=44d }
$q4HibMilestone = 30d

$lipidUSPrice = @(28,27,26,25.5,25.5,25.5,25.5,25,24.5,24)
$lipidExPrice = @(15,15,15,15,15,14,14,13,13,12)
$dawnPatients = @(.73,.93,1.13,1.28,1.40,1.49,1.60,1.65,1.68,1.70)
$dawnPrice = @(235,225,216,210,210,207,203,202,201,200)
$dawnExPatients = @(.15,.25,.38,.51,.66,.80,.96,1.10,1.26,1.40)
$zanPatients = @(.055,.095,.145,.195,.245,.28,.305,.33,.34,.345)
$zanPrice = @(285,280,275,270,260,250,245,240,235,230)
$zanExPatients = @(0,.025,.07,.115,.16,.20,.24,.27,.29,.30)
$angelPatients = @(0,0,.18,.85,2,3.0,3.65,4.05,4.36,4.5)
$angelExPatients = @(0,0,.08,.30,.70,1.1,1.35,1.55,1.70,1.875)
$alzPatients = @(0,0,0,0,0,20,90,190,270,300)
$spinPartner = @(1680,1630,1580,1450,1160,1000,890,790,590,450)
$spinEarly = @(1680,1630,1300,720,510,470,410,380,340,300)
$wainPartner = @(230,265,290,315,330,340,350,348,330,300)
$hibCourses = @(2,4,7,11,17,21,24,26,27,28)
$otherPartner = @(120,145,185,250,360,520,650,820,965,1320)
$supply = @(28,28,29,30,31,32,32,33,34,34)
$services = @(48,37,26,19,17,16,15,15,15,15)
$licenses = @(196,177,153,130,108,103,100,95,90,85)
$publicPassThrough = @(12,10,5,3,0,0,0,0,0,0)
$sbc = @(165,155,145,135,128,124,122,120,119,120)
$otherReinvestment = @(8,10,12,14,16,18,22,25,28,30)
$defContract = @(108,94,83,76,70,66,63,61,60,60)
$leaseRenewal = 20d
$normalizedRate = 0.245d
$statutoryFederal = 0.21d
$stateForeignRate = 0.035d

# Fixed R&D is discovery, clinical and platform before lifecycle cost/SBC.
# Fixed SG&A is corporate & field infrastructure before sales-linked spend/SBC.
$cases = [ordered]@{
 A = @{ Probability=.25d; Target5=2150d; Target10=2750d; Refi=.0625d; Lipid=@(4,10.5,19.5,28,41,50,57,57,55.5,58); Ex=@(1,3,6,11,17,21,25,29,31,33); Rd=@(770,720,660,620,610,615,630,650,670,685); Sga=@(565,550,505,465,455,445,440,435,435,440); Dawn=1.04d; Other=1.00d }
 B = @{ Probability=.35d; Target5=1350d; Target10=1550d; Refi=.0675d; Lipid=@(2.8,5,8.5,12.5,17.5,21,23,23.1,22.8,24); Ex=@(.6,1.3,2.8,5,7,8,9,10,10.3,10.7); Rd=@(770,680,570,490,460,445,440,443,449,459); Sga=@(553,498,435,381,351,332,323,320,320,325); Dawn=1d; Other=1d }
 C = @{ Probability=.15d; Target5=1030d; Target10=1060d; Refi=.08d; Lipid=@(2.5,3.6,5.1,6.7,8,8.2,8.1,8,7.7,7.5); Ex=@(.5,.8,1.2,1.5,2,2.2,2.4,2.4,2.5,2.5); Rd=@(765,615,480,375,310,290,282,285,290,296); Sga=@(542,440,337,278,251,240,231,229,230,234); Dawn=1d; Other=1d }
 D = @{ Probability=.10d; Target5=1850d; Target10=2650d; Refi=.0625d; Lipid=@(2.7,4.8,7.8,11,14.7,16.8,17.8,18.2,18.4,18.2); Ex=@(.6,1.1,2.1,3.5,5.0,5.6,6.2,6.8,7.2,7.5); Rd=@(785,750,716,676,637,612,610,620,632,647); Sga=@(557,512,489,481,457,443,441,444,450,461); Dawn=1d; Other=.82d }
 E = @{ Probability=.05d; Target5=1150d; Target10=1380d; Refi=.0725d; Lipid=@(2.8,5,8.1,11.6,16.3,20,22,22.2,22.1,23.2); Ex=@(.6,1.3,2.6,4.5,6.5,7.6,8.6,9.5,10,10.4); Rd=@(765,663,540,450,421,408,403,407,414,423); Sga=@(550,482,415,351,321,307,298,295,297,302); Dawn=1d; Other=.82d }
 F = @{ Probability=.05d }
 G = @{ Probability=.05d; Target5=1350d; Target10=2170d; Refi=.0675d; Lipid=@(2.8,5,8.5,12.5,17.5,21,23,23.1,22.8,24); Ex=@(.6,1.3,2.8,5,7,8,9,10,10.3,10.7); Rd=@(770,680,570,492,467,456,452,457,465,480); Sga=@(553,498,435,383,354,338,329,328,331,340); Dawn=1d; Other=1d }
}

# $m liquidation proceeds at P2, with royalty rights already carved out of asset sale proceeds.
$distress = @{ Cash=600d; OwnedAndPartnerRights=430d; PpeAndNetOther=65d; SeniorDebt=$operatingNote; OtherPriority=100d; TransactionAndWindDown=100d }
