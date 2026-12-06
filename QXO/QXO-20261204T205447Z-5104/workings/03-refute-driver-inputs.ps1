$groupOrder = @('Roof','Insulation','Lumber','Software')
$lines = @{
    Roof = @{ Q4=[decimal]2.36; FY27=[decimal]9.58; Q4Share=[decimal]0.247; NewBuild=[decimal]0.25
        Mat=[decimal]0.733; Crew=[decimal]0; Freight=[decimal]0.027; Branch=[decimal]0.107; Support=[decimal]0.027
        AR=55; Inv=72; AP=46; Reb=[decimal]0.039; Pre=[decimal]0.010; Acc=[decimal]0.055
        Capex=[decimal]0.017; Dep=[decimal]0.0155; Mix=[decimal]0.48; Lost=[decimal]0.50 }
    Insulation = @{ Q4=[decimal]1.51; FY27=[decimal]6.23; Q4Share=[decimal]0.244; NewBuild=[decimal]0.60
        Mat=[decimal]0.510; Crew=[decimal]0.170; Freight=[decimal]0.020; Branch=[decimal]0.089; Support=[decimal]0.031
        AR=60; Inv=42; AP=44; Reb=[decimal]0.015; Pre=[decimal]0.011; Acc=[decimal]0.050
        Capex=[decimal]0.016; Dep=[decimal]0.0140; Mix=[decimal]0.34; Lost=[decimal]0.25 }
    Lumber = @{ Q4=[decimal]0.56; FY27=[decimal]2.31; Q4Share=[decimal]0.242; NewBuild=[decimal]0.85
        Mat=[decimal]0.745; Crew=[decimal]0.032; Freight=[decimal]0.030; Branch=[decimal]0.076; Support=[decimal]0.035
        AR=49; Inv=75; AP=47; Reb=[decimal]0.023; Pre=[decimal]0.010; Acc=[decimal]0.057
        Capex=[decimal]0.023; Dep=[decimal]0.018; Mix=[decimal]0.18; Lost=[decimal]0.25 }
    Software = @{ Q4=[decimal]0.015; FY27=[decimal]0.060; Q4Share=[decimal]0.25; NewBuild=[decimal]0
        Mat=[decimal]0.300; Crew=[decimal]0.300; Freight=[decimal]0; Branch=[decimal]0.260; Support=[decimal]0.100
        AR=45; Inv=0; AP=25; Reb=[decimal]0; Pre=[decimal]0.015; Acc=[decimal]0.050
        Capex=[decimal]0.020; Dep=[decimal]0.013; Mix=[decimal]0; Lost=[decimal]0 }
}
$cases = [ordered]@{
    A=@{ Name='Repeat Consolidation'; Prob=[decimal]0.30; RoofV=@(0,0.027,0.027,0.025,0.023,0.021,0.018,0.018,0.015,0.014)
        InsV=@(0,0.043,0.042,0.038,0.035,0.033,0.028,0.023,0.018,0.016)
        LumV=@(0,0.033,0.032,0.027,0.024,0.024,0.020,0.018,0.016,0.015)
        Price=@(0,0.021,0.021,0.021,0.021,0.021,0.020,0.020,0.019,0.019)
        Acq=@(0,1.25,1.50,2.00,3.25,4.10,3.20,1.60,0.55,0.15)
        Loss=@(0,0,0,0,0,0,0,0,0,0); MarginWeight=[decimal]1; Erosion=[decimal]0; ExtraRefi=[decimal]0 }
    B=@{ Name='Focused Integration'; Prob=[decimal]0.50; RoofV=@(0,0.016,0.016,0.015,0.014,0.015,0.014,0.013,0.013,0.013)
        InsV=@(0,0.022,0.021,0.020,0.020,0.022,0.018,0.016,0.015,0.014)
        LumV=@(0,0.016,0.016,0.016,0.016,0.015,0.014,0.013,0.013,0.013)
        Price=@(0,0.019,0.019,0.019,0.019,0.019,0.019,0.018,0.018,0.018)
        Acq=@(0,0.15,0.15,0.18,0.48,0.50,0.43,0.36,0.27,0.12)
        Loss=@(0,0,0,0,0,0,0,0,0,0); MarginWeight=[decimal]0.72; Erosion=[decimal]0; ExtraRefi=[decimal]0.0025 }
    C=@{ Name='Network Erosion'; Prob=[decimal]0.15; RoofV=@(0,0.003,0.002,0.001,0.002,0.004,0.005,0.007,0.009,0.011)
        InsV=@(0,0.003,0.002,0.002,0.002,0.004,0.006,0.007,0.009,0.012)
        LumV=@(0,0.000,0.001,0.002,0.002,0.003,0.005,0.007,0.009,0.011)
        Price=@(0,0.011,0.011,0.012,0.012,0.013,0.014,0.015,0.016,0.017)
        Acq=@(0,0,0,0,0,0,0,0,0,0)
        Loss=@(0,0.45,1.10,2.10,2.50,2.50,2.50,2.50,2.50,2.50)
        MarginWeight=[decimal]0; Erosion=[decimal]0.014; ExtraRefi=[decimal]0.017 }
    D=@{ Name='Creditor Restructuring'; Prob=[decimal]0.05 }
}
$synergyRamp = [decimal[]]@(0.08,0.23,0.39,0.57,0.75,0.88,1,1,0.92,0.85)
$erosionRamp = [decimal[]]@(0,0.20,0.43,0.72,1,1,0.96,0.90,0.85,0.82)
$refiRamp = [decimal[]]@(0,0,0,0,0.17,0.50,0.83,1,1,1)
$setupCost = [decimal[]]@(0.0055,0.0040,0.0030,0.0021,0.0015,0.0012,0.0010,0.0009,0.0007,0.0006)
$distress = @{ ExtraCash=[decimal]0.30
    Costs=[decimal]0.45; Debt=[decimal]9.292; PrefA=[decimal]1; PrefB=[decimal]0; PrefC=[decimal]3; Period=5 }


