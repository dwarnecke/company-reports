# USD billions, except equity shares in millions and prices per stated unit.
$constants = @{
    Treasury=[decimal]0.0484; ERP=[decimal]0.0462; Growth=[decimal]0.0325; MoatReturn=[decimal]0.1126
    Shares=[decimal]266.277066; SepCash=[decimal]16.764; Restricted=[decimal]0.4; OperatingCash=[decimal]6.5
    SepDebt=[decimal]2.826; SepEquity=[decimal]12.538; NCI=[decimal]1.156; LegacyPension=[decimal]1.05
    FY26CFOlessCapex=[decimal]16.5; NineMonthFCF=[decimal]15.307; Q4Days=92; BeforeValuationDays=77; FY27Days=365; RemainingFY27Days=350
    BuybacksAfterQuarter=[decimal]1.3; PaidDividendPerShare=[decimal]0.50; NovDividendShares=[decimal]263.277066
    Tax=[decimal]0.25; AdvanceTaxTiming=[decimal]0.12; OpeningTaxTimingAsset=[decimal]3.50; RefundingRate=[decimal]0.055; ExistingRate=[decimal]0.0495
    FY26Revenue=[decimal]47; NineMonthRevenue=[decimal]33.084; TrenchCost=[decimal]9; TrenchDebt=[decimal]4.5
    TrenchPPE=[decimal]1.25; TrenchIntangible=[decimal]2.75; RegulatoryBreakFee=[decimal]0.20
}
$sep = @{ AR=[decimal]11.587; Inventory=[decimal]13.045; ContractAsset=[decimal]9.791; AP=[decimal]10.786; Advance=[decimal]45.747; PPE=[decimal]7.820; Intangible=[decimal]4.343; Goodwill=[decimal]9.609 }
$stub = @{ Power=[decimal]6.60; Grid=[decimal]4.72; Wind=[decimal]2.74; Elim=[decimal]0.144; EBIT=[decimal]1.93; PowerEbitda=[decimal]1.48; GridEbitda=[decimal]0.94; WindEbitda=[decimal]0.08; DA=[decimal]0.43; Capex=[decimal]0.61; Other=[decimal]0.035; NCI=[decimal]0.012; AR=[decimal]0.75; Inventory=[decimal]0.50; ContractAsset=[decimal]0.18; AP=[decimal]0.25 }

# Equipment prices apply to the indexed package scope shipped. A transformer equivalent
# is an index with 100 equal to the planned FY27 shipment mix, not a physical count.
$base = @{
    GasGW = @(21,25,29,30,29,25,20,20,24.4,25)
    GasPrice = @(0.52,0.56,0.57,0.57,0.55,0.52,0.49,0.50,0.52,0.54)
    FleetUse = @(1,1.015,1.025,1.03,1.025,0.975,0.935,0.95,0.98,1)
    FleetPrice = @(1.025,1.055,1.087,1.12,1.15,1.167,1.18,1.207,1.236,1.265)
    OtherPowerEquipment = @(2.15,2.32,2.55,2.70,2.85,2.91,2.94,3.12,3.22,3.32)
    Transformer = @(100,111,117,128,136,137,132,134,150,150)
    TransformerPrice = @(1,1.04,1.08,1.11,1.14,1.14,1.11,1.12,1.15,1.19)
    GridProjects = @(100,109,120,131,137,139,132,134,154,155)
    ProjectPrice = @(1,1.04,1.075,1.105,1.13,1.13,1.095,1.10,1.13,1.15)
    OtherGrid = @(4.60,4.91,5.24,5.54,5.82,5.91,5.96,6.14,6.53,6.62)
    Trench = @(0,1.90,2.05,2.20,2.35,2.46,2.39,2.48,2.67,2.85)
    USWindGW = @(2.80,2.10,2.00,2.40,2.95,2.80,1.65,0.89,2.50,2.65)
    OtherWindGW = @(2.30,2.40,2.55,2.65,2.75,2.90,2.98,3.03,3.15,3.25)
    WindASP = @(1.06,1.08,1.105,1.13,1.155,1.16,1.145,1.15,1.17,1.20)
    Repowers = @(610,680,700,740,775,820,840,865,885,900)
    WindService = @(2.02,2.15,2.29,2.43,2.57,2.70,2.81,2.92,3.05,3.19)
    Offshore = @(0.36,0.22,0.12,0.10,0.10,0.10,0.10,0.10,0.10,0.10)
    # Segment contribution after parts/materials, direct labor, freight, routine warranty.
    GasCM = @(0.273,0.308,0.334,0.331,0.310,0.273,0.237,0.252,0.280,0.281)
    ServiceCM = @(0.386,0.399,0.414,0.421,0.426,0.417,0.399,0.410,0.422,0.416)
    GridCM = @(0.350,0.361,0.368,0.375,0.372,0.350,0.324,0.338,0.354,0.352)
    WindCM = @(0.141,0.152,0.161,0.171,0.174,0.165,0.145,0.150,0.162,0.161)
    # Plant overhead incl. ramp, SG&A, and engineering share of segment revenue.
    PowerFactory = @(0.038,0.036,0.035,0.035,0.036,0.041,0.052,0.047,0.039,0.042)
    GridFactory = @(0.047,0.047,0.046,0.046,0.045,0.049,0.056,0.053,0.047,0.049)
    WindFactory = @(0.102,0.095,0.084,0.078,0.074,0.082,0.097,0.088,0.077,0.083)
    PowerSGA = @(0.091,0.086,0.084,0.082,0.081,0.082,0.088,0.085,0.081,0.083)
    GridSGA = @(0.101,0.097,0.093,0.090,0.088,0.088,0.094,0.092,0.089,0.090)
    WindSGA = @(0.069,0.068,0.067,0.066,0.065,0.065,0.069,0.067,0.065,0.066)
    PowerRD = @(0.031,0.031,0.030,0.029,0.029,0.030,0.031,0.031,0.030,0.030)
    GridRD = @(0.041,0.040,0.039,0.038,0.037,0.037,0.038,0.037,0.037,0.037)
    WindRD = @(0.023,0.023,0.022,0.022,0.021,0.022,0.023,0.022,0.022,0.022)
    WindProjectLoss = @(0.42,0.28,0.19,0.13,0.09,0.10,0.13,0.13,0.10,0.09)
    CapexPower = @(0.054,0.057,0.051,0.043,0.038,0.031,0.030,0.033,0.034,0.036)
    CapexGrid = @(0.055,0.058,0.053,0.048,0.043,0.042,0.036,0.038,0.040,0.041)
    CapexWind = @(0.030,0.030,0.029,0.028,0.027,0.027,0.025,0.025,0.027,0.027)
    Corporate = @(0.67,0.72,0.78,0.85,0.90,0.94,0.96,0.99,1.00,1.04)
    CentralCapex = @(0.32,0.34,0.36,0.38,0.39,0.39,0.40,0.41,0.42,0.43)
    LegacyAmort = @(0.82,0.76,0.74,0.65,0.53,0.39,0.22,0.13,0.06,0.04)
    AdvanceRatio = @(0.950,0.898,0.837,0.765,0.692,0.605,0.533,0.520,0.545,0.570)
    Receivables = @(0.249,0.240,0.233,0.225,0.223,0.221,0.219,0.219,0.220,0.220)
    Inventory = @(0.268,0.260,0.251,0.249,0.245,0.244,0.253,0.250,0.238,0.233)
    ContractAsset = @(0.218,0.211,0.203,0.195,0.193,0.191,0.195,0.191,0.187,0.187)
    Payable = @(0.225,0.218,0.210,0.202,0.198,0.197,0.190,0.191,0.194,0.194)
    OtherInvested = @(0.10,0.12,0.14,0.14,0.15,0.12,0.10,0.10,0.12,0.13)
    TaxShield = @(0.16,0.14,0.12,0.09,0.07,0.04,0.02,0,0,0)
}
$cases = @(
    @{ ID='A'; Name='Utility Buildout'; Probability=[decimal]0.45; Fade=5; Moat=$true; Research5=67; Research10=78 },
    @{ ID='B'; Name='Dedicated Power'; Probability=[decimal]0.20; Fade=5; Moat=$true; Research5=78; Research10=101
        GasGW=@(21,27,32,35,36,31,26,27,34,35); GasPriceAdd=@(0,0.015,0.025,0.035,0.045,0.047,0.042,0.042,0.045,0.045)
        PowerServices=@(1,1.015,1.035,1.065,1.100,1.115,1.125,1.155,1.18,1.20); OtherPower=@(0,0.15,0.45,0.65,0.90,1.05,1.12,1.25,1.4,1.5)
        GridScale=@(1,1.04,1.10,1.16,1.23,1.24,1.25,1.27,1.328,1.32); WindAdd=@(0,0.08,0.15,0.32,0.47,0.60,0.61,0.68,0.75,0.8); CapexAdd=0.004; AdvanceAdd=0.045 },
    @{ ID='C'; Name='Grid Substitution'; Probability=[decimal]0.15; Fade=3; Moat=$true; Research5=61; Research10=69
        GasGW=@(21,24,27,24,20,15,14,15,16.8,17); GasPriceAdd=@(0,0,-0.015,-0.032,-0.045,-0.05,-0.045,-0.045,-0.042,-0.04)
        PowerServices=@(1,0.995,0.985,0.945,0.92,0.905,0.89,0.91,0.915,0.915); OtherPower=@(0,0,-0.05,-0.1,-0.2,-0.25,-0.25,-0.22,-0.2,-0.18)
        GridScale=@(1,1.017,1.045,1.070,1.085,1.100,1.110,1.125,1.135,1.14); WindAdd=@(0,-0.025,-0.05,-0.17,-0.31,-0.44,-0.49,-0.54,-0.63,-0.75); CapexAdd=-0.0025; AdvanceAdd=-0.06; GasCostAdd=-0.018 },
    @{ ID='D'; Name='Trench Blocked'; Probability=[decimal]0.10; Fade=5; Moat=$true; Research5=65; Research10=75; Block=$true },
    @{ ID='E'; Name='Nuclear Replication'; Probability=[decimal]0.05; Fade=5; Moat=$true; Research5=69; Research10=89
        Nuclear=@(0,0.05,0.17,0.48,1.18,2.16,3.55,5.48,7.40,7.8)
        GridExtra=@(0,0.02,0.05,0.14,0.47,0.76,1.15,1.58,2.08,2.17); CapexAdd=0.0020 },
    @{ ID='F'; Name='Aftermarket Opens'; Probability=[decimal]0.04; Fade=5; Moat=$false; Research5=63; Research10=67
        GasGW=@(21,25,29,30,28,24,19,18,20,20); GasPriceAdd=@(0,0,0,-0.005,-0.015,-0.025,-0.027,-0.035,-0.038,-0.04)
        PowerServices=@(1,1,0.98,0.93,0.855,0.805,0.76,0.755,0.76,0.765); GridScale=@(1,1,1,1,0.995,0.99,0.983,0.98,0.98,0.98); CapexAdd=-0.0010; ServiceCostAdd=-0.040 },
    @{ ID='G'; Name='Financial Restructuring'; Probability=[decimal]0.01 }
)

# Independent one-at-a-time ranges. Equipment unit price is an absolute $B/GW
# terminal level, and service / grid contribution are terminal contribution margins.
$ranges = @(
    @{ Key='GasPrice'; Base=[decimal]0.54; Low=[decimal]0.44; High=[decimal]0.65; Name='Mature gas equipment price, USD B/GW' },
    @{ Key='GasVolume'; Base=[decimal]25; Low=[decimal]18; High=[decimal]30; Name='Mature gas GW, A equivalent' },
    @{ Key='ServiceCM'; Base=[decimal]0.416; Low=[decimal]0.335; High=[decimal]0.465; Name='Mature Power service contribution' },
    @{ Key='GridCM'; Base=[decimal]0.352; Low=[decimal]0.285; High=[decimal]0.389; Name='Mature grid contribution' },
    @{ Key='GridScale'; Base=[decimal]1; Low=[decimal]0.83; High=[decimal]1.16; Name='Mature organic grid shipment index multiplier' },
    @{ Key='Tax'; Base=[decimal]0.25; Low=[decimal]0.21; High=[decimal]0.30; Name='Recurring tax rate' },
    @{ Key='Capex'; Base=[decimal]0.039; Low=[decimal]0.030; High=[decimal]0.050; Name='Mature capex benchmark, share of revenue' },
    @{ Key='Advance'; Base=[decimal]0.570; Low=[decimal]0.48; High=[decimal]0.75; Name='Mature contract-liability to revenue ratio' },
    @{ Key='TaxTiming'; Base=[decimal]0.12; Low=[decimal]0; High=[decimal]0.21; Name='Tax timing per dollar of advance movement' },
    @{ Key='Growth'; Base=[decimal]0.0325; Low=[decimal]0.025; High=[decimal]0.04; Name='Terminal growth rate' },
    @{ Key='MoatReturn'; Base=[decimal]0.1126; Low=[decimal]0.0996; High=[decimal]0.128; Name='Terminal incremental ROIC where service moat persists' },
    @{ Key='Cash'; Base=[decimal]6.5; Low=[decimal]5.5; High=[decimal]8; Name='Minimum starting unrestricted cash' }
)

