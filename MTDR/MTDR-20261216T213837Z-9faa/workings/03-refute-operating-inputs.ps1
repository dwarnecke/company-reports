$cases = @(
    @{
        Id='A'; Name='Shale Replacement'; Prob=0.45d; Deck='WtiCentral'; Wti2027=73d
        Oil=@(143,140,132,142,150,151,151,150,149,148)
        Gas=@(630,626,602,660,720,730,733,731,726,720)
        Third=@(980,1090,1050,1180,1250,1290,1320,1340,1370,1390)
        Marketed=@(300,270,240,255,275,285,291,300,311,320)
        LandScale=1.00d; CostScale=1.00d; DeplScale=1.00d; Productivity=1.00d; JointScale=1.00d
    },
    @{
        Id='B'; Name='Abundant Supply'; Prob=0.20d; Deck='WtiSupply'; Wti2027=70d
        Oil=@(139,125,111,115,120,117,113,109,106,105)
        Gas=@(620,597,560,616,660,649,625,605,589,580)
        Third=@(950,1030,950,1040,1110,1130,1120,1120,1110,1110)
        Marketed=@(300,240,215,265,283,285,290,292,295,295)
        LandScale=0.57d; CostScale=0.93d; DeplScale=0.85d; Productivity=1.06d; JointScale=0.91d
    },
    @{
        Id='C'; Name='Scarce Barrels'; Prob=0.15d; Deck='WtiScarcity'; Wti2027=79d
        Oil=@(145,153,147,157,168,171,172,172,172,172)
        Gas=@(642,686,668,732,800,810,816,813,807,800)
        Third=@(1010,1160,1130,1290,1400,1450,1470,1510,1540,1570)
        Marketed=@(315,305,270,319,330,345,353,365,370,380)
        LandScale=1.35d; CostScale=1.10d; DeplScale=1.04d; Productivity=0.97d; JointScale=1.08d
    },
    @{
        Id='D'; Name='Woodford Repeatability'; Prob=0.10d; Deck='WtiCentral'; Wti2027=73d
        Oil=@(143,141,135,148,162,172,181,186,189,190)
        Gas=@(632,640,626,718,800,850,893,916,932,940)
        Third=@(985,1100,1065,1260,1350,1430,1500,1550,1590,1620)
        Marketed=@(300,270,243,286,320,339,355,369,383,392)
        LandScale=1.22d; CostScale=1.03d; DeplScale=0.95d; Productivity=1.04d; JointScale=1.06d
    },
    @{
        Id='E'; Name='Network Bypass'; Prob=0.05d; Deck='WtiCentral'; Wti2027=73d
        Oil=@(143,139,130,138,145,145,143,141,139,138)
        Gas=@(630,622,593,643,690,688,672,654,645,640)
        Third=@(980,1040,920,895,880,850,825,800,770,755)
        Marketed=@(300,262,208,192,180,170,165,160,158,155)
        LandScale=0.96d; CostScale=1.02d; DeplScale=0.98d; Productivity=1.00d; JointScale=0.92d
    },
    @{
        Id='F'; Name='Permit Bottleneck'; Prob=0.03d; Deck='WtiCentral'; Wti2027=73d
        Oil=@(140,128,115,124,130,123,116,110,106,105)
        Gas=@(623,588,542,601,650,624,592,569,555,550)
        Third=@(975,1060,985,1080,1150,1140,1130,1110,1100,1090)
        Marketed=@(296,260,233,242,251,250,246,242,240,239)
        LandScale=1.05d; CostScale=1.08d; DeplScale=0.98d; Productivity=0.88d; JointScale=0.96d
    }
)
$oilCycle = @(1.00d,0.82d,0.64d,0.88d,1.00d,1.025d,1.035d,0.975d,0.998d,1.00d)
$gasCycle = @(1.00d,0.91d,0.77d,0.92d,1.00d,1.025d,1.04d,0.965d,0.995d,1.01d)
$realCostCycle = @(1.00d,0.97d,0.93d,0.97d,1.00d,1.015d,1.015d,0.99d,1.00d,1.00d)
$realLeaseTrend = @(1.00d,1.01d,1.04d,1.01d,1.00d,1.00d,1.01d,1.01d,1.012d,1.015d)
$landTiming = @(0.52d,0.55d,0.43d,0.74d,0.96d,1.12d,1.10d,1.08d,1.03d,1.00d)
$jointCapex = @(166d,230d,117d,102d,93d,88d,86d,86d,85d,85d)
$taxTiming = @(90d,75d,48d,30d,18d,12d,8d,5d,2d,0d)
$processingCap = @(1040d,1150d,1340d,1340d,1340d,1340d,1340d,1340d,1340d,1340d)


